import 'package:flutter/material.dart';

class t2 extends StatelessWidget {
  const t2({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(),
        body:
        Container(
          width: double.infinity,
          child: Column(
            textDirection: TextDirection.rtl,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                textDirection: TextDirection.rtl,
                children: [
                  CircleAvatar(radius: 40,),
                  Column(
                    children: [
                      Text("اسم", style: TextStyle(fontSize: 25),),
                      Text("المنتج", style: TextStyle(fontSize: 20),)
                    ],
                  )
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: Container(
                  
                  child: Column(

                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(" صورة", style: TextStyle(fontSize: 50),)
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Row(
                textDirection: TextDirection.rtl,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                   textDirection: TextDirection.rtl,
                    children: [
                      Icon(Icons.star),
                      Icon(Icons.star),
                      Icon(Icons.star),
                      Text("تقيم"),
                      
                    ],
                  ),
                  Text("100\$")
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
              ),
            ],
          ),
        ),

      ),
    );
  }
}
