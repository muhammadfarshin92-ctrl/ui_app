import 'package:flutter/material.dart';
import 'package:ui_app/screens/address_screen.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: SafeArea(
          child: Padding(
              padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: 
              CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: 
                  MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "PROFILE",
                      style: TextStyle(fontSize: 35,
                      fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      children: const [
                        Icon(Icons.notifications_none, size: 30),
                        SizedBox(width: 15),
                        Icon(Icons.shopping_cart_outlined,size: 30),
                        ],
                                         
                      
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                Row(
                  children: [
                    const CircleAvatar(
                      radius: 40,
                      backgroundImage: 
                      AssetImage("assets/image/images.jpg"),
                    ),
                    const SizedBox(width: 20),
                    Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: const [
                        Text("Akmal",
                        style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,
                        ),
                        ),
                        SizedBox(height: 5),
                        Text("8882826821",
                      style: TextStyle(fontSize: 16),),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 40),
                const Text(
                  "Order history",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 15),
                ListTile(
                  leading: const
                  Icon(Icons.inventory_2_outlined),
                  title: const Text("My orders"),
                  trailing: const
                  Icon(Icons.arrow_forward_ios),
                  onTap:(){},

                ),
                const Text(
                  "My Account",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 28,
                  ),
                ),
                const SizedBox(height: 15),
                ListTile(
                  leading: const
                      Icon(Icons.person_2_outlined),
                  title: const Text("Edit profile"),
                  trailing: const
                  Icon(Icons.arrow_forward_ios),
                  onTap: (){},
                ),
                ListTile(
                  leading: const
                  Icon(Icons.location_on_outlined),
                  title: const Text("My address"),
                  trailing: const
                  Icon(Icons.arrow_forward_ios),
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> AddressScreen()));
                  },

                ),
                const SizedBox(height: 20),
                const Text(
                  "Help",
                  style: TextStyle(fontSize: 28,
                  fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 15),
                ListTile(
                  leading: const
                  Icon(Icons.info_outline),
                  title: const Text(
                    "About"
                  ),
                  trailing: const
                  Icon(Icons.arrow_forward_ios),
                  onTap: (){},
                ),
                ListTile(
                  leading: const
                  Icon(Icons.delete_outline),
                  title: const Text("Request Delete Account"),
                  trailing: const
                  Icon(Icons.arrow_forward_ios),
                  onTap: (){},
                ),

              ],
            ),
          )),
      
    );
    
  }
}
