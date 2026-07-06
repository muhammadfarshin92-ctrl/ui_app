import 'package:flutter/material.dart';

class WhatsappChatScreen extends StatelessWidget {
  const WhatsappChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Color(0xff13181e),
      appBar: AppBar(
        title: Text("Whatsapp"),
        backgroundColor: Color(0xff13181e),
        foregroundColor: Colors.white,
        actions: [
          Icon(Icons.qr_code_scanner_rounded),
          SizedBox(width: 10),
          Icon(Icons.camera_alt),
          SizedBox(width: 10),
          Icon(Icons.more_vert)
        ],
      ),
      body:Padding(
        padding: const EdgeInsets.all(9.0),
        child: Column(
          spacing: 16,
          children: [
            TextField(
              decoration: InputDecoration(
                fillColor: Colors.grey,
                  filled: true,
                  hintText: "search or ask meta ai",
                  prefixIcon:Icon(Icons.search_rounded),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20)
            )
            )
              ,),
            Row(
              spacing: 20,
              children: [
                CircleAvatar(
                  radius:22 ,
                  child: Icon(Icons.person,size: 40,),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing:5,
                  children: [
                    Text("name",style: TextStyle(color:Colors.white,fontSize: 21),),
                    Text("your message", style: TextStyle(color:Colors.white ))

                  ],
                ),
                Spacer(),
                Column(
                  children: [
                    Text("4:56 PM",  style: TextStyle(color:Colors.green )),
                    CircleAvatar(
                      backgroundColor: Colors.green,
                      radius: 10,
                      child: Text('73', style: TextStyle(fontSize: 11),),
                    )
                  ],
                ),
              ],
            ),
            Row(
            children: [
              CircleAvatar(
                radius: 25,
                child: Icon(Icons.person,size: 40,),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 5,
                children: [
                  Text("farshin",style: TextStyle(color:Colors.white,fontSize: 21),),

                  Text("")

                ],

              )

            ],
            spacing: 15,
            )
          ],),
      ),
    );
  }
}
