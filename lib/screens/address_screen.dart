import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:ui_app/sample_data/address.dart';

import 'package:ui_app/screens/add_address_screens.dart';

class AddressScreen extends StatefulWidget {
  const AddressScreen({super.key});

  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {
  @override
  Widget build(BuildContext context) {
    final box=Hive.box<Address>("addresses");
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "MY ADDRESS",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
        ),
      ),
      body: ValueListenableBuilder(valueListenable: box.listenable(),

          builder: (context ,Box<Address>box, _){
                  if(box.isEmpty){
                    return Center(child: Text("Addresses not available"),);
                  }
                  return ListView.builder(
                      itemCount: box.length,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index){
                        final address = box.getAt(index)!;
                        return Card(
                          child:ListTile(

                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Text(address.name),
                              Text(address.number),
                              Text(address.address),
                              Text(address.city),
                              Text(address.pincode),
                            ],

                          ),
                            trailing: IconButton(
                              icon: Icon(Icons.delete,color: Colors.red,),
                              onPressed: (){
                                box.deleteAt(index);
                              },
                            ),
                          ));
                      });
          }),
      floatingActionButton: InkWell(
        onTap: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddAddressScreen()),
          );
          setState(() {});
        },
        child: Container(
          padding: EdgeInsets.all(15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Colors.blueAccent,
          ),
          child: Text(
            "+Add Address",
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}