import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:ui_app/sample_data/address.dart';
import 'package:ui_app/screens/authentication/login_page.dart';
import 'package:ui_app/screens/authentication/sign_up_page.dart';
import 'package:ui_app/screens/home.dart';
import 'package:ui_app/screens/root_screens.dart';
import 'package:ui_app/screens/whatsapp_chat_screen.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(AddressAdapter());
  await Hive.openBox<Address>('addresses');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: RootScreens(),
    );
  }
}

