import 'package:assignments_3/input_text_field%20.dart';
import 'package:flutter/material.dart';


class SignIn extends StatefulWidget{
  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  String routeName = 'SignIn';

  final TextEditingController emailController =TextEditingController();

  final TextEditingController passwordController =TextEditingController();

  String emailMessage ='';

  String passwordMessage ='';

  bool isEmailValid = false;

  bool isPasswordValid = false;

  validateEmailCheck(){
    String input = emailController.text;
    if(input.contains('@') &&input.isNotEmpty){
     setState(() {
       emailMessage='Email is valid';
       isEmailValid=true;
     });
    }
    else {
      setState(() {
        emailMessage='Email Must contain @';
        isEmailValid = false;
      });
    }

  }

  validatePasswordCheck(){
    String input = passwordController.text;
    if(input.length >=6 &&input.isNotEmpty){
     setState(() {
       passwordMessage='Password is valid';
       isPasswordValid=true;
     });
    }
    else {setState(() {
      passwordMessage=' Invalid password(at leat 6 letters)';
      isPasswordValid = false;
    });

    }

  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build sign in
    return Scaffold(
      backgroundColor:Colors.deepPurple ,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
      ),
      body: Container(
        margin: EdgeInsets.only(right: 8,left: 8,top: 55),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(16),color: Colors.white,),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('welcome Back',textAlign: TextAlign.center,style: TextStyle(color: Colors.deepPurple,fontSize: 36,fontWeight: FontWeight.w700),),
              Text('Sign in to ShopCraft',textAlign: TextAlign.center,style: TextStyle(color: Colors.black,fontSize: 18,fontWeight: FontWeight.w400),),
              SizedBox(height: 15,),
              Container(//color: Colors.deepPurple,
                  alignment: Alignment.centerLeft,
                  child: Text('Email',style: TextStyle(color: Colors.black,fontSize: 18,fontWeight: FontWeight.bold),textAlign: TextAlign.left,)),
              InputTextField(hintText: 'Enter your Email',controller: emailController,obscureText:false, onChanged: (value) => validateEmailCheck(),),

              Text(emailMessage,style: TextStyle(fontSize:14 ,color: isEmailValid?Colors.green:Colors.red),
              ),
              SizedBox(height: 15,),
              Container(//color: Colors.deepPurple,
                  alignment: Alignment.centerLeft,
                  child: Text('password',style: TextStyle(color: Colors.black,fontSize: 18,fontWeight: FontWeight.bold),textAlign: TextAlign.left,)),
              InputTextField(hintText: 'Enter your Password',obscureText:true,controller: passwordController,onChanged: (value) => validatePasswordCheck(),),
              Text(passwordMessage,style: TextStyle(fontSize:16 ,color: isPasswordValid?Colors.green:Colors.red),
              ),
              ElevatedButton(onPressed: () {
                if(isEmailValid&&isPasswordValid){
                  showDialog(context: context, builder: (context) {
                    return AlertDialog(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(16)),
                      title: Text('Welcome!',style: TextStyle(fontWeight: FontWeight.bold,color: Colors.green),textAlign: TextAlign.center,),
                      actions: [
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 16,right: 16,bottom: 16),
                              child: Text('Account sign-in successfully'),
                            ),
                            ElevatedButton(onPressed: () {
                              Navigator.of(context).pop();
                              Navigator.of(context).pushReplacementNamed('Homescreen');
                            }, child: Text('Close',style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),textAlign: TextAlign.center,),
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.green
                              ),)
                          ],
                        ),

                      ],
                    );
                  },);

                }else{
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(' pls enter email and password')));
                }
              }, child: Text('Sign In',style: TextStyle(color: Colors.white,fontSize: 18,fontWeight: FontWeight.w700),),
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple.withOpacity(0.8)
                ),
              )
            ],
          ),
        ),
      ),


    );
  }
}
