import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

Future<void> createAccount(
    BuildContext context,
    {required String email,required String password}) async {
  final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
    email: email,
    password:password,
  );
  snackshow(context, "Created Account Successfully");
}

void snackshow(BuildContext context,String text) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("$text")));
}
