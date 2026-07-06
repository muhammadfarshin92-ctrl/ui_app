import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:ui_app/sample_data/address.dart';

class AddAddressScreen extends StatefulWidget {
  const AddAddressScreen({super.key});

  @override
  State<AddAddressScreen> createState() => _AddAddressScreenState();
}

class _AddAddressScreenState extends State<AddAddressScreen> {
  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();
  final cityController = TextEditingController();
  final pincodeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    void saveAddress() {
      final box = Hive.box<Address>('addresses');
      box.add(Address(name: nameController.text,
          number: phoneController.text,
          pincode: pincodeController.text,
          address: addressController.text,
          city: cityController.text));
      nameController.clear();
      phoneController.clear();
      addressController.clear();
      cityController.clear();
      pincodeController.clear();


      Navigator.pop(context);
    }


    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "My Addresses",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
            children: [
        Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Form(
          key: formKey,
          child: Column(
            children: [
            TextFormField(
            controller: nameController,
            decoration: InputDecoration(
              hintText: "Full Name",
              prefixIcon: Icon(Icons.person_outline),
              filled: true,
              fillColor: Colors.grey.shade100,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none,
              ),
            ),
          ),

          SizedBox(height: 12),

          TextFormField(
            controller: phoneController,
            keyboardType: TextInputType.phone,
            decoration: InputDecoration(
              hintText: "Phone Number",
              prefixIcon: Icon(Icons.phone_outlined),
              filled: true,
              fillColor: Colors.grey.shade100,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none,
              ),
            ),
          ),

          SizedBox(height: 12),

          TextFormField(
            controller: addressController,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: "Address",
              prefixIcon: Icon(Icons.location_on_outlined),
              filled: true,
              fillColor: Colors.grey.shade100,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none,
              ),
            ),
          ),

          SizedBox(height: 12),

          TextFormField(
            controller: cityController,
            decoration: InputDecoration(
              hintText: "City",
              prefixIcon: Icon(Icons.location_city_outlined),
              filled: true,
              fillColor: Colors.grey.shade100,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none,
              ),
            ),
          ),

          SizedBox(height: 12),

          TextFormField(
            controller: pincodeController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              hintText: "Pincode",
              prefixIcon: Icon(Icons.pin_drop_outlined),
              filled: true,
              fillColor: Colors.grey.shade100,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none,
              ),
            ),
          ),

          SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              onPressed:saveAddress,
              child: Text(
              "Save Address",
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
          ),
        ),
        ],
      ),
    ),
    ),

    SizedBox(height: 20),
    ],
    )
    ,
    )
    ,
    );
  }
}