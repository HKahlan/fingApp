
// ==============================
// Flutter Fing Clone – كامل الواجهات والوظائف الأساسية في ملف واحد
// ==============================
// ملاحظات الإعداد (انسخها لبيئة مشروعك):
// 1) أنشئ مشروع:
//    flutter create flutter_fing_clone
// 2) استبدل pubspec.yaml بالمحتوى التالي:
/*
name: flutter_fing_clone
description: Fing-like network tools in Flutter
publish_to: 'none'
version: 1.0.0+1

environment:
  sdk: ">=3.3.0 <4.0.0"

dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.6
  network_info_plus: ^6.1.0
  ping_discover_network2: ^0.0.3
  permission_handler: ^11.3.1
  flutter_animate: ^4.5.0

  intl: ^0.19.0

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^4.0.0

flutter:
  uses-material-design: true
*/
// 3) أذونات أندرويد (android/app/src/main/AndroidManifest.xml):
/*
<manifest ...>
  <uses-permission android:name="android.permission.INTERNET" />
  <uses-permission android:name="android.permission.ACCESS_NETWORK_STATE" />
  <uses-permission android:name="android.permission.ACCESS_WIFI_STATE" />
  <uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />

  <uses-permission android:name="android.permission.NEARBY_WIFI_DEVICES" /> <!-- Android 13+ -->
  <application ...>
    <!-- اختياري إن احتجت HTTP داخل LAN -->
    <!-- <uses-library android:name="org.apache.http.legacy" android:required="false"/> -->
  </application>
</manifest>
*/
// 4) أذونات iOS (ios/Runner/Info.plist):
/*
<key>NSLocationWhenInUseUsageDescription</key>
<string>نحتاج إذن الموقع لقراءة معلومات Wi‑Fi المحلية.</string>
<key>NSLocationAlwaysAndWhenInUseUsageDescription</key>
<string>نحتاج إذن الموقع لقراءة معلومات Wi‑Fi المحلية.</string>
*/

// ==============================
// lib/main.dart (هذا الملف بالكامل)

// ==============================
import 'dart:async';
import 'dart:io';
//
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
// import 'package:flutter_animate/flutter_animate.dart';
// import 'package:intl/intl.dart';
// import 'package:network_info_plus/network_info_plus.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:ping_discover_network2/ping_discover_network2.dart';


class FingCloneApp extends StatelessWidget {
  const FingCloneApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fing Clone',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
        scaffoldBackgroundColor: const Color(0xFFF7F8FA),
      ),
      home: const FingHomePage(),
    );
  }
}

class FingHomePage extends StatefulWidget {
  const FingHomePage({super.key});
  @override
  State<FingHomePage> createState() => _FingHomePageState();
}

class _FingHomePageState extends State<FingHomePage> {
  int _currentIndex = 0;
  final _pages = const [

    DevicesTab(),
    PortScannerTab(),
    WifiTab(),
    SpeedTestTab(),
    AboutTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: NavigationBar(
        height: 68,
        selectedIndex: _currentIndex,
        onDestinationSelected: (i) => setState(() => _currentIndex = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.devices_other), label: 'الأجهزة'),
          NavigationDestination(icon: Icon(Icons.hub), label: 'المنافذ'),
          NavigationDestination(icon: Icon(Icons.wifi), label: 'Wi‑Fi'),
          NavigationDestination(icon: Icon(Icons.speed), label: 'السرعة'),

          NavigationDestination(icon: Icon(Icons.info_outline), label: 'حول'),
        ],
      ),
    );
  }
}

// ==============================
// Page 1: Devices – اكتشاف الأجهزة على الشبكة (Ping sweep بسيط)
// ==============================
class DevicesTab extends StatefulWidget {
  const DevicesTab({super.key});
  @override
  State<DevicesTab> createState() => _DevicesTabState();
}

class _DevicesTabState extends State<DevicesTab> {
  final _info = NetworkInfo();
  String? _subnet;
  String? _gateway;
  bool _scanning = false;

  final List<_HostEntry> _hosts = [];

  @override
  void initState() {
    super.initState();
    _prepare();
  }

  Future<void> _prepare() async {
    // أذونات لازمة لقراءة معلومات Wi‑Fi
    await [Permission.location, Permission.nearbyWifiDevices].request();
    await _loadNetworkInfo();
  }

  Future<void> _loadNetworkInfo() async {
    final ip = await _info.getWifiIP();
    _gateway = await _info.getWifiGatewayIP();
    if (ip != null && ip.contains('.')) {
      final p = ip.split('.');
      setState(() => _subnet = '${p[0]}.${p[1]}.${p[2]}');
    }
  }

  Future<void> _scan() async {

    if (_subnet == null) {
      _toast('تأكد من اتصال Wi‑Fi أولًا');
      return;
    }
    setState(() {
      _scanning = true;
      _hosts.clear();
    });

    final stream = NetworkAnalyzer.discover2(
      _subnet!,
      80, // منفذ شائع؛ يمكن تغييره إلى 53/443 حسب الحاجة
      timeout: const Duration(milliseconds: 300),
    );

    await for (final addr in stream) {
      if (!mounted) break;
      if (addr.exists) {
        _hosts.add(_HostEntry(ip: addr.ip));
        setState(() {});
      }
    }
    if (mounted) setState(() => _scanning = false);
  }

  void _toast(String msg) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الأجهزة')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Subnet: ${_subnet ?? '-'}'),
                      Text('Gateway: ${_gateway ?? '-'}'),
                    ],
                  ),

                ),
                FilledButton.icon(
                  onPressed: _scanning ? null : _scan,
                  icon: _scanning
                      ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                      : const Icon(Icons.search),
                  label: Text(_scanning ? 'جارِ الفحص…' : 'ابدأ الفحص'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Expanded(
              child: _hosts.isEmpty
                  ? const _PlaceholderBox(text: 'اضغط "ابدأ الفحص" لاكتشاف الأجهزة على الشبكة')
                  : ListView.separated(
                itemCount: _hosts.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (_, i) {
                  final h = _hosts[i];
                  return Card(
                    shape:

                    RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    child: ListTile(
                      leading: CircleAvatar(child: Icon(Icons.devices_other)),
                      title: Text(h.ip),
                      subtitle: const Text('جهاز مكتشف'),
                      trailing: IconButton(
                        tooltip: 'فحص المنافذ',
                        icon: const Icon(Icons.hub),
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => PortScannerTab(presetIP: h.ip)),
                        ),
                      ),
                    ),
                  ).animate().fade(duration: 220.ms).slideY(begin: 0.1);
                },
              ),
            ),
          ],
        ),
      ),

    );
  }
}

class _HostEntry {
  final String ip;
  _HostEntry({required this.ip});
}

class _PlaceholderBox extends StatelessWidget {
  final String text;
  const _PlaceholderBox({super.key, required this.text});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      padding: const EdgeInsets.all(16),
      child: Text(text, textAlign: TextAlign.center),
    );

  }
}

// ==============================
// Page 2: Port Scanner – فحص منافذ TCP
// ==============================
class PortScannerTab extends StatefulWidget {
  final String? presetIP;
  const PortScannerTab({super.key, this.presetIP});

  @override
  State<PortScannerTab> createState() => _PortScannerTabState();
}

class _PortScannerTabState extends State<PortScannerTab> {
  final TextEditingController _ipCtrl = TextEditingController();
  final TextEditingController _rangeCtrl = TextEditingController(text: '1-1024');
  bool _scanning = false;
  final List<_PortResult> _open = [];

  @override

  void initState() {
    super.initState();
    if (widget.presetIP != null) _ipCtrl.text = widget.presetIP!;
  }

  Future<void> _scan() async {
    final ip = _ipCtrl.text.trim();
    if (ip.isEmpty) {
      _toast('أدخل عنوان IP');
      return;
    }
    // تحليل نطاق المنافذ
    final parts = _rangeCtrl.text.trim().split('-');
    int start = 1, end = 1024;
    if (parts.length == 2) {
      start = int.tryParse(parts[0]) ?? 1;
      end = int.tryParse(parts[1]) ?? 1024;
    }
    if (start < 1) start = 1; if (end > 65535) end = 65535;

    setState(() { _scanning = true; _open.clear(); });

    // فحص تسلسلي بسيط (يمكن تطويره لاحقًا لتوازي)

    for (int port = start; port <= end; port++) {
      final isOpen = await _checkTcp(ip, port, const Duration(milliseconds: 120));
      if (!mounted) break;
      if (isOpen) {
        _open.add(_PortResult(port: port, service: _commonServices[port]));
        setState(() {});
      }
    }

    if (mounted) setState(() => _scanning = false);
  }

  Future<bool> _checkTcp(String host, int port, Duration timeout) async {
    try {
      final sock = await Socket.connect(host, port, timeout: timeout);
      await sock.close();
      return true;
    } catch (_) {
      return false;
    }
  }


  void _toast(String msg) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('فحص المنافذ')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _ipCtrl,
                    decoration: const InputDecoration(
                      labelText: 'عنوان IP',
                      prefixIcon: Icon(Icons.language),
                      border: OutlineInputBorder(),
                    ),

                    keyboardType: TextInputType.number,
                  ),
                ),
                const SizedBox(width: 8),
                SizedBox(
                  width: 170,
                  child: TextField(
                    controller: _rangeCtrl,
                    decoration: const InputDecoration(
                      labelText: 'نطاق المنافذ (مثل 1-1024)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton.icon(
                  onPressed: _scanning ? null : _scan,
                  icon: _scanning
                      ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                      : const Icon(Icons.play_arrow),
                  label: Text(_scanning ? 'جارِ الفحص…' : 'ابدأ'),
                ),
              ],
            ),

            const SizedBox(height: 12),
            Expanded(
              child: _open.isEmpty
                  ? const _PlaceholderBox(text: 'النتائج ستظهر هنا')
                  : ListView.separated(
                itemCount: _open.length,
                separatorBuilder: (_, __) => const Divider(height: 0),
                itemBuilder: (_, i) {
                  final r = _open[i];
                  return ListTile(
                    leading: const Icon(Icons.check_circle_outline),
                    title: Text('منفذ ${r.port} مفتوح'),
                    subtitle: Text(r.service != null ? 'الخدمة: ${r.service}' : 'خدمة غير معروفة'),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );

  }
}

class _PortResult { final int port; final String? service; _PortResult({required this.port, this.service}); }

const Map<int, String> _commonServices = {
  20: 'FTP Data', 21: 'FTP', 22: 'SSH', 23: 'Telnet', 25: 'SMTP', 53: 'DNS',
  67: 'DHCP Server', 68: 'DHCP Client', 69: 'TFTP', 80: 'HTTP', 110: 'POP3',
  123: 'NTP', 135: 'RPC', 139: 'NetBIOS', 143: 'IMAP', 161: 'SNMP', 389: 'LDAP',
  443: 'HTTPS', 445: 'SMB', 587: 'SMTP Submission', 993: 'IMAPS', 995: 'POP3S',
};

// ==============================
// Page 3: Wi‑Fi Info – معلومات الشبكة
// ==============================
class WifiTab extends StatefulWidget {
  const WifiTab({super.key});
  @override
  State<WifiTab> createState() => _WifiTabState();

}

class _WifiTabState extends State<WifiTab> {
  final _info = NetworkInfo();
  String? _ssid, _bssid, _ip, _mask, _gw, _broadcast, _ipv6;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    await Permission.location.request();
    final ssid = await _info.getWifiName();
    final bssid = await _info.getWifiBSSID();
    final ip = await _info.getWifiIP();
    final mask = await _info.getWifiSubmask();
    final gw = await _info.getWifiGatewayIP();
    final bc = await _info.getWifiBroadcast();
    final ipv6 = await _info.getWifiIPv6();
    if (!mounted) return;
    setState(() { _ssid = ssid; _bssid = bssid; _ip = ip; _mask = mask; _gw = gw; _broadcast = bc; _ipv6 =

        ipv6; });
  }

  @override
  Widget build(BuildContext context) {
    final items = [
      _kv('SSID', _ssid),
      _kv('BSSID', _bssid),
      _kv('IP', _ip),
      _kv('IPv6', _ipv6),
      _kv('Subnet Mask', _mask),
      _kv('Gateway', _gw),
      _kv('Broadcast', _broadcast),
      _kv('Last Update', DateFormat('yyyy/MM/dd – HH:mm').format(DateTime.now())),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Wi‑Fi')),
      body: RefreshIndicator(
        onRefresh: _load,
        child: ListView.separated(
          padding: const EdgeInsets.all(12),
          itemCount: items.length,
          separatorBuilder: (_, __) => const

          Divider(height: 0),
          itemBuilder: (_, i) => items[i],
        ),
      ),
    );
  }

  Widget _kv(String k, String? v) {
    return ListTile(
      title: Text(k),
      subtitle: Text(v ?? '-'),
      trailing: IconButton(
        icon: const Icon(Icons.copy_all),
        onPressed: v == null ? null : () async {
          await Clipboard.setData(ClipboardData(text: v));
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تم النسخ')));
        },
      ),
    );
  }
}


// ==============================
// Page 4: Speed Test – اختبار اتصال مبسط (Latency + Download)
// ==============================
class SpeedTestTab extends StatefulWidget {
  const SpeedTestTab({super.key});
  @override
  State<SpeedTestTab> createState() => _SpeedTestTabState();
}

class _SpeedTestTabState extends State<SpeedTestTab> {
  bool _running = false;
  String? _latencyMs;
  String? _downloadMbps;
  String? _status;

  Future<void> _run() async {
    setState(() { _running = true; _status = 'يجري القياس…'; _latencyMs = null; _downloadMbps = null; });

    try {
      // 1) قياس زمن الاتصال TCP كمؤشر للـ Ping

      final sw = Stopwatch()..start();
      Socket? s;
      try {
        s = await Socket.connect('google.com', 443, timeout: const Duration(seconds: 5));
      } finally {
        await s?.close();
      }
      sw.stop();
      _latencyMs = sw.elapsedMilliseconds.toString();

      // 2) قياس التحميل بتنزيل ~5MB عبر Range
      final client = HttpClient();
      final req = await client.getUrl(Uri.parse('https://speed.hetzner.de/10MB.bin'));
      req.headers.add('range', 'bytes=0-5242879'); // 5MB
      final resp = await req.close();

      int bytes = 0;
      final t = Stopwatch()..start();
      await for (final chunk in resp) {
        bytes += chunk.length;
      }
      t.stop();

      final seconds = t.elapsedMilliseconds / 1000.0;
      final mbits = (bytes * 8) / 1e6; // Megabits
      _downloadMbps = (mbits / seconds).toStringAsFixed(2);

      setState(() { _status = 'انتهى القياس'; });
    } catch (e) {
      setState(() { _status = 'فشل القياس: $e'; });
    } finally {
      setState(() { _running = false; });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('اختبار السرعة')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('اختبار مبسّط: يقيس زمن اتصال TCP ثم سرعة تنزيل تقريبية.'),

            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: _running ? null : _run,
              icon: _running
                  ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                  : const Icon(Icons.speed),
              label: Text(_running ? 'جارِ الاختبار…' : 'ابدأ الاختبار'),
            ),
            const SizedBox(height: 24),
            if (_status != null) Text('الحالة: $_status'),
            const SizedBox(height: 8),
            _metric('Latency (TCP connect)', _latencyMs != null ? '${_latencyMs}ms' : '-'),
            _metric('Download', _downloadMbps != null ? '${_downloadMbps} Mbps' : '-'),
          ],
        ),
      ),
    );
  }

  Widget _metric(String k, String v) {
    return Container(

      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [ Text(k, style: const TextStyle(fontWeight: FontWeight.w600)), Text(v) ],
      ),
    );
  }
}

// ==============================
// Page 5: About – حول
// ==============================
class AboutTab extends StatelessWidget {
  const AboutTab({super.key});
  @override

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('حول')),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Text(
          'تطبيق تجريبي لأدوات الشبكات (Fing‑like) مبني بفلتر.
          '
          'الميزات: اكتشاف الأجهزة، فحص منافذ TCP، معلومات Wi‑Fi، واختبار سرعة مبسّط.
          '
          'الاستخدام للأغراض التعليمية وعلى شبكتك الخاصة فقط.',
        ),
      ),
    );
  }
}