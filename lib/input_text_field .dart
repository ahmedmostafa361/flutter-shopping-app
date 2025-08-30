import 'screens/sign in screen/sign_in .dart';
import 'package:flutter/material.dart';

class InputTextField extends StatelessWidget {
  String hintText;
   TextEditingController controller;
  Function(String)? onChanged;
  bool obscureText;

 InputTextField({this.hintText ='Enter your Email',required this.controller, this.onChanged,this.obscureText=false});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: TextField(decoration: InputDecoration(
          hintText: hintText,
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey,width: 3)),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.deepPurple,width: 3)
          )
      ),
        style: TextStyle(color: Colors.black),
        controller: controller ,onChanged: onChanged,
        obscureText: obscureText,
      ),
    );
  }
}
