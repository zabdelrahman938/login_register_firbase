
import 'package:flutter/material.dart';

class Welcome extends StatelessWidget {
  const Welcome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("WelcomeScreen"),backgroundColor: Colors.blue,),
      body: Center(child: Text("Welcome!",style: TextStyle(fontSize: 30),)),
    );
  }
}
