
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:login_register_firebase/helper/custom_function.dart';
import 'package:login_register_firebase/register.dart';
import 'package:login_register_firebase/welcome.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  bool isbsecure=true;
  var formkey=GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),backgroundColor: Colors.blue,),
      body: Container(
        margin: EdgeInsets.all(13),
        child: Form(
          key:formkey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Login",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),
              SizedBox(height: 10,),
              TextFormField(
                autovalidateMode: AutovalidateMode.onUserInteraction,
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  label:Text("Email",style: TextStyle(color: Colors.black),) ,
                  prefixIcon: Icon(Icons.email),
                  border:OutlineInputBorder(borderSide: BorderSide(color: Colors.black),),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.black)),
                ),
                validator: (value){
                  if(value==null||value.isEmpty){
                    return "Email must not be empty";
                  }
                  return null;
                },
              ),
              SizedBox(height: 15,),
              TextFormField(
                autovalidateMode: AutovalidateMode.onUserInteraction,
                controller: passwordController,
                obscureText: isbsecure,
                keyboardType: TextInputType.visiblePassword,
                decoration: InputDecoration(
                  label:Text("Password",style: TextStyle(color: Colors.black),) ,
                  prefixIcon: Icon(Icons.lock),
                  border:OutlineInputBorder(borderSide: BorderSide(color: Colors.black),),
                  focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.black)),
                  suffixIcon: IconButton(
                      icon:Icon(isbsecure?Icons.visibility_off:Icons.visibility),
                        onPressed: (){
                        setState(() {
                          isbsecure=!isbsecure;
                        });
                        },
                  )
                ),
                validator: (value){
                  if(value==null||value.isEmpty){
                    return "Password must not be empty";
                  }else if(value.length<6){
                    return 'Password must be at least 6 characters';
                  }
                  return null;
                },
              ),
              SizedBox(height: 30,),
              MaterialButton(
                color: Colors.blue,
                textColor: Colors.white,
                minWidth: double.infinity,
                height: 50,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                child: Text("Login",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                onPressed: ()async{
                  if(formkey.currentState!.validate()){
                    try {
                      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
                          email: emailController.text,
                          password: passwordController.text
                      );
                    } on FirebaseAuthException catch (e) {
                      if (e.code == 'user-not-found') {
                       snackshow(context, "No user found for that email");
                      } else if (e.code == 'wrong-password') {
                       snackshow(context, 'Wrong password provided for that user.');
                      }
                    }
                    Navigator.push(context,MaterialPageRoute(builder: (context)=>Welcome()));
                  }
                },
              ),
              SizedBox(height: 20,),
              Row(
                mainAxisAlignment:MainAxisAlignment.center ,
                  children: [
                    Text("Don't have an accout?",style: TextStyle(fontSize: 18),),
                    SizedBox(width: 15,),
                    TextButton(
                        onPressed:(){
                          Navigator.push(context,MaterialPageRoute(builder: (context)=>SignupScreen()));
                        },
                        child: Text("create account",style: TextStyle(color: Colors.blue,fontSize: 18),))
                  ],
                ),

            ],
          ),
        ),
      ),
    );
  }
}
