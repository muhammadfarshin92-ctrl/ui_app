import 'package:flutter/material.dart';
import 'package:ui_app/screens/authentication/sign_up_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {


   bool isObscure = true;
   final loginkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Padding(padding: EdgeInsets.all(20),
        child: Form(
            key: loginkey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 15,
              children: [

                TextFormField(
                  validator: (String? value){
                    if(value  == null || value.isEmpty){
                      return 'Enter password to continue';
        }
        },
          decoration: InputDecoration(
              hintText: "Email",
              prefixIcon: Icon(Icons.email),
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20)
              )
          ) ,
                ),

                TextFormField(
                  validator: (String? value){
                    if(value  == null || value.isEmpty){
                      return 'Enter password to continue';
                    }
                    if(value.length <6){
                      return 'Password should be atleast 6 characters';
                    }
                    return null;
                  },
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
                 Row(
           mainAxisAlignment: MainAxisAlignment.end,
           children: [
             TextButton(onPressed: (){}, child: Text('forgot password ?'))
           ],
                 ),
                SizedBox(
          height: 52,
          width: double.infinity,
          child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
              ),
              onPressed: (){
                if(loginkey.currentState!.validate()){
                  print('Loin success');
                }
              }, child: Text('Login',style: TextStyle(fontSize: 16),)
          ),
                ),
          Row(
             mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('''Don't have a account''',),
              TextButton(onPressed: (){
               Navigator.push(context, MaterialPageRoute(builder: (context)=> SignUpPage()));
              }, child: Text('Sign Up'))
            ],
              ),Row(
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
              ]),
        )));
  }
}
