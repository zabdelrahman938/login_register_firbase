
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:login_register_firebase/login.dart';

import 'helper/custom_function.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  var nameController = TextEditingController();
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var confirmPasswordController = TextEditingController();
  bool isbsecure=true;
  String? confirmPassword;
  var formkey=GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("SignUp",style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),backgroundColor: Colors.blue,),
      body: Container(
        margin: EdgeInsets.all(13),
        child: Form(
          key:formkey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Create Account",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 25),),
                SizedBox(height: 20,),
                TextFormField(
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  controller: nameController,
                  keyboardType: TextInputType.name,
                  decoration: InputDecoration(
                    label:Text("Name",style: TextStyle(color: Colors.black),) ,
                    prefixIcon: Icon(Icons.person),
                    border:OutlineInputBorder(borderSide: BorderSide(color: Colors.black),),
                    focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black)),
                  ),
                  validator: (value){
                    if(value==null||value.isEmpty){
                      return "Name must not be empty";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 17,),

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
                SizedBox(height: 17,),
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
                    confirmPassword=value;
                    if(value==null||value.isEmpty){
                      return "Password must not be empty";
                    }else if(value.length<6){
                      return 'Password must be at least 6 characters';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 15,),
                TextFormField(
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  controller: confirmPasswordController,
                  obscureText: isbsecure,
                  keyboardType: TextInputType.visiblePassword,
                  decoration: InputDecoration(
                      label:Text("Confirm Password",style: TextStyle(color: Colors.black),) ,
                      prefixIcon: Icon(Icons.lock_outline),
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
                    }else if(value != confirmPassword){
                      return 'Confirmed password not equal password';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20,),
                MaterialButton(
                  color: Colors.blue,
                  textColor: Colors.white,
                  minWidth: double.infinity,
                  height: 50,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  child: Text("Register",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                  onPressed: ()async{
                    if(formkey.currentState!.validate()){
                      try {
                        await createAccount(
                          context,
                        email:emailController.text ,
                        password:passwordController.text
                    );

                      } on FirebaseAuthException catch (e) {
                        if (e.code == 'weak-password') {
                          snackshow(context,"This password is weak");
                        } else if (e.code == 'email-already-in-use') {
                          snackshow(context,"This email is already in use");
                        }
                      } catch (e) {
                        print(e);
                      }
                    }
                  },
                ),
                SizedBox(height: 20,),
                Row(
                  mainAxisAlignment:MainAxisAlignment.center ,
                  children: [
                    Text("Already have an accout?",style: TextStyle(fontSize: 18),),
                    SizedBox(width: 15,),
                    TextButton(
                        onPressed:(){
                          Navigator.push(context,MaterialPageRoute(builder: (context)=>LoginScreen()));
                        },
                        child: Text("Login",style: TextStyle(color: Colors.blue,fontSize: 18),))
                  ],
                ),
              ],
            )
        ),
      ),
    );
  }
}
