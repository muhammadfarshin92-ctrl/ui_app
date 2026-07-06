import 'package:hive_flutter/adapters.dart';

part 'address.g.dart';




@HiveType(typeId:0)
class Address {

  @HiveField(0)
  final String name;
  @HiveField(1)
  final String number;
  @HiveField(2)
  final String pincode;
  @HiveField(3)
  final String address;
  @HiveField(4)
  final String city;


  Address ({
    required this.name,
    required this.number,
    required this.pincode,
    required this.address,
    required this.city
}

      );
}
List<Address> addresses=[];