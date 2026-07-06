import 'package:flutter/material.dart';
import 'package:ui_app/screens/authentication/login_page.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {

  bool isObscure = true;
  bool isVisible = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Padding(padding: EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 15,
        children: [
          TextFormField(
            decoration: InputDecoration(
              hintText: "Enter your name",
              prefixIcon: Icon(Icons.person),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20)
              )
            ),
          ),
          TextFormField(
            decoration: InputDecoration(
              hintText: "Email",
              prefixIcon: Icon(Icons.email),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20)
              )
            ) ,
          ),
          TextFormField(
            decoration: InputDecoration(
              hintText:'phone number',
              prefixIcon: Icon(Icons.phone),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20)
              )
            ),
          ),
          TextFormField(
            obscureText: isObscure,
            decoration: InputDecoration(
              hintText: 'password',
              prefixIcon: Icon(Icons.password),
                suffixIcon: IconButton(onPressed:  (){
                  setState(() {
                    isObscure= !isObscure;
                  });
                }, icon:Icon(isObscure ? Icons.visibility : Icons.visibility_off) ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20)
              )
            ),
          ),
          TextFormField(
            obscureText: isVisible,
            decoration: InputDecoration(
                hintText: 'conform password',
                prefixIcon: Icon(Icons.password),
                suffixIcon: IconButton(onPressed:  (){
                  setState(() {
                    isVisible= !isVisible;
                  });
                }, icon:Icon(isVisible ? Icons.visibility : Icons.visibility_off) ),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20)
                )
            ),
          ),

          SizedBox(
              height: 52,
              width: double.infinity,
              child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),
                  onPressed: (){}, child: Text('sign Up',style: TextStyle(fontSize: 16),)
              ),
          ),
          Row(

            children: [
              Text('Already have a account',),
              TextButton(onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=> LoginPage()));
              }, child: Text('Log in'))
            ],
          ),
          Row(
            spacing: 20,
            children: [
              Expanded(
                child: Divider(
                  thickness: 3,
                ),
              ),
              Text("OR"),
              Expanded(
                child: Divider(
                  thickness: 3,
                ),
              ),

            ],
          ),
          Text('Continue with'),
          Row(
            spacing: 12,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image(image: AssetImage('assets/icons/google.png')),
              Image(image: AssetImage('assets/icons/fb.png')),
              Image(image: AssetImage('assets/icons/apple.png'))
            ],
          )
        ],
      ),
      )
    );
  }
}

