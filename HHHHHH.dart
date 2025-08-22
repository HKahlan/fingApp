import 'package:flutter/material.dart';

class work extends StatelessWidget {
  const work({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: SafeArea(
          child: Container(
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.start,
              // textDirection: TextDirection.ltr,
              children: [
                Row(
                  textDirection: TextDirection.rtl,
                  // mainAxisSize: MainAxisSize.max,
                  //crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: CircleAvatar(
                        radius: 35.0,

                        ),
                      ),

                    Column(
                      children: [
                        Text(
                          'ون بيس',
                          textDirection: TextDirection.rtl,
                          style: TextStyle(fontSize: 18),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'المنتج ',
                          style: TextStyle(fontSize: 15),
                          textDirection: TextDirection.rtl,
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(
                  height: 20,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'كلمة صورة',
                      textDirection: TextDirection.rtl,
                      style: TextStyle(fontSize: 50),
                    ),
                  ],
                )
                ,Row(
                  textDirection: TextDirection.rtl,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    Row(
                      textDirection: TextDirection.rtl,
                      children: [
                        Icon(Icons.star),
                        Icon(Icons.star),
                        Icon(Icons.star),
                        Text(
                          'تقيم',
                          textDirection: TextDirection.rtl,
                          style: TextStyle(fontSize: 20),
                        ),
                      ],
                    ),
                    Text('100\$')

                  ],
                ),
                Text(
                  'الوصف',
                  textDirection: TextDirection.rtl,
                  style: TextStyle(fontSize: 17),
                ),
                Container(

                  width: double.infinity,
                  child: MaterialButton(onPressed: (){},

                    color: Colors.grey,
                    child: Text('اضافة الى السله'
                      ,style: TextStyle(
                          fontSize: 20
                      ),
                    ),

                  ),
                )


              ],
            ),
          ),
        ),
      ),
    );
  }
}
