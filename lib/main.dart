import 'package:assignments_3/screens/loginscreen/login_screen%20.dart';
import 'package:assignments_3/screens/signup%20screen/sign_up_screen%20.dart';
import 'package:flutter/material.dart';
import 'screens/homescreen/home_screen .dart';
import 'screens/sign in screen/sign_in .dart';
void main() {
  runApp( MyApp());
}

class MyApp extends StatelessWidget {

@override
  Widget build(BuildContext context) {
   return MaterialApp(
     debugShowCheckedModeBanner: false,
     initialRoute: 'Login' ,
     routes: {
       'Login' :(context) => LoginScreen(),
       'SignIn': (context) => SignIn(),
       'Homescreen': (context) => HomeScreen(),
       'SignUp': (context) => SignUpScreen(),

     },


   );
  }

}