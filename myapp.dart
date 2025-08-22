
import 'package:flutter/material.dart';

void main() {
  runApp(const FingCloneApp());
}

class FingCloneApp extends StatelessWidget {
  const FingCloneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fing Clone',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens =  [
    DevicesScreen(),
    PortScannerScreen(),
    WifiInfoScreen(),
    SpeedTestScreen(),
    AboutScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {

            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.devices), label: "Devices"),
          BottomNavigationBarItem(icon: Icon(Icons.security), label: "Ports"),
          BottomNavigationBarItem(icon: Icon(Icons.wifi), label: "Wi-Fi"),
          BottomNavigationBarItem(icon: Icon(Icons.speed), label: "Speed"),
          BottomNavigationBarItem(icon: Icon(Icons.info), label: "About"),
        ],
      ),
    );
  }
}

//  تبويب الأجهزة
class DevicesScreen extends StatelessWidget {

  const DevicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:  Text("Devices")),
      body: ListView.builder(
        itemCount: 5, // حالياً أجهزة وهمية
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              leading:  Icon(Icons.computer),
              title: Text("Device ${index + 1}"),
              subtitle: Text("192.168.1.${index + 2}"),
              trailing:  Icon(Icons.arrow_forward_ios),
            ),
          );
        },
      ),
    );
  }
}

// تبويب فحص المنافذ

class PortScannerScreen extends StatelessWidget {
  const PortScannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // final ipController = TextEditingController();
    // final portRangeController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text("Port Scanner")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              // controller: ipController,
              decoration: const InputDecoration(
                labelText: "Target IP",
                border: OutlineInputBorder(),
              ),
            ),
             SizedBox(height: 12),
            TextField(
              // controller: portRangeController,
              decoration:  InputDecoration(

                labelText: "Port Range (e.g. 1-1024)",
                border: OutlineInputBorder(),
              ),
            ),
             SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {},
              child:  Text("Scan"),
            ),
             SizedBox(height: 20),
            Text("Results will appear here..."),
          ],
        ),
      ),
    );
  }
}

// 📌 تبويب Wi-Fi
class WifiInfoScreen extends StatelessWidget {
  const WifiInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(title:  Text("Wi-Fi Info")),
      body: ListView(
        children:  [
          ListTile(title: Text("SSID"), subtitle: Text("MyNetwork")),
          ListTile(title: Text("BSSID"), subtitle: Text("00:11:22:33:44:55")),
          ListTile(title: Text("IP Address"), subtitle: Text("192.168.1.100")),
          ListTile(title: Text("Subnet Mask"), subtitle: Text("255.255.255.0")),
          ListTile(title: Text("Gateway"), subtitle: Text("192.168.1.1")),
        ],
      ),
    );
  }
}

//  تبويب اختبار السرعة
class SpeedTestScreen extends StatelessWidget {
  const SpeedTestScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title:  Text("Speed Test")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children:  [
            Icon(Icons.speed, size: 80, color: Colors.blue),

            Text("Download: -- Mbps"),
            Text("Upload: -- Mbps"),

            Text("Press start to begin test."),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.play_arrow),
      ),
    );
  }
}

// 📌 تبويب حول

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:  Text("About")),
      body:  Center(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(
            "Fing Clone App\n\n"
                "This is a demo app built with Flutter to simulate "
                "a simple network scanner UI like Fing.\n\n"
                "For educational purposes only.",
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}