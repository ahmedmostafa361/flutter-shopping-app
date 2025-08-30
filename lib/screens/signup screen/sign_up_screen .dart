import 'package:flutter/material.dart';
import '../../input_text_field .dart';

class SignUpScreen  extends StatefulWidget {
  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  String routeName = 'SignUp';

   TextEditingController nameController =TextEditingController();

   TextEditingController emailController =TextEditingController();

   TextEditingController passwordController =TextEditingController();
  TextEditingController passwordConfirmController =TextEditingController();

  String emailMessage ='';

  String nameMessage ='';

  String passwordMessage ='';

  String passwordConfirmMessage ='';

  bool isNameValid = false;

  bool isEmailValid = false;

  bool isPasswordValid = false;

  bool isConfirmPasswordValid=false;

  void nameChecker(){
    String input = nameController.text;
    if(input.isNotEmpty && input[0]==input[0].toUpperCase()){
      setState(() {
        nameMessage='Name valid';
        isNameValid=true;
      });
    }else{
      setState(() {
        nameMessage='First Letter must have uppercase';
        isNameValid=false;
      });

    }
  }

  void emailChecker(){
    String input = emailController.text;
    if(input.isNotEmpty && input.contains('@')){
     setState(() {
       emailMessage='Email valid';
       isEmailValid=true;
     });
    }else{
      setState(() {
        emailMessage='Email must have @';
        isEmailValid=false;
      });

    }
  }

  void passwordChecker(){
    String input = passwordController.text;
    if(input.isNotEmpty && input.length>=6){
      setState(() {
        passwordMessage='Password valid';
        isPasswordValid=true;
      });
    }else{setState(() {
      passwordMessage='Password must be at least 6 characters';
      isPasswordValid=false;
    });

    }
  }

  void passwordConfirmChecker(){
    String input = passwordConfirmController.text;
    if(input.isNotEmpty && input==passwordController.text){
      setState(() {
        passwordConfirmMessage='Password valid';
        isConfirmPasswordValid=true;
      });

    }else{setState(() {
      passwordConfirmMessage='Passwords do not match';
      isConfirmPasswordValid=false;
    });

    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Colors.deepPurple ,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
      ),
      body: Container(
        margin: EdgeInsets.only(right: 8,left: 8,top: 10),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(16),color: Colors.white,),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Create Account',textAlign: TextAlign.center,style: TextStyle(color: Colors.deepPurple,fontSize: 36,fontWeight: FontWeight.w700),),
              Text('Join ShopCraft today',textAlign: TextAlign.center,style: TextStyle(color: Colors.black,fontSize: 18,fontWeight: FontWeight.w400),),
              SizedBox(height: 15,),
              Container(//color: Colors.deepPurple,
                  alignment: Alignment.centerLeft,
                  child: Text('Full name',style: TextStyle(color: Colors.black,fontSize: 18,fontWeight: FontWeight.bold),textAlign: TextAlign.left,)),
              InputTextField(hintText: 'Enter your Full name',controller: nameController, onChanged: (value) => nameChecker(),),

              Text(nameMessage,style: TextStyle(fontSize:14 ,color: isNameValid?Colors.green:Colors.red),
              ),
              SizedBox(height: 15,),
              Container(//color: Colors.deepPurple,
                  alignment: Alignment.centerLeft,
                  child: Text('Email',style: TextStyle(color: Colors.black,fontSize: 18,fontWeight: FontWeight.bold),textAlign: TextAlign.left,)),
              InputTextField(hintText: 'Enter your Email',controller: emailController, onChanged: (value) => emailChecker(),),

              Text(emailMessage,style: TextStyle(fontSize:14 ,color: isEmailValid?Colors.green:Colors.red),
              ),
              SizedBox(height: 15,),
              Container(//color: Colors.deepPurple,
                  alignment: Alignment.centerLeft,
                  child: Text('Password',style: TextStyle(color: Colors.black,fontSize: 18,fontWeight: FontWeight.bold),textAlign: TextAlign.left,)),
              InputTextField(hintText: 'Enter your Password',obscureText: true,controller: passwordController, onChanged: (value) => passwordChecker(),),

              Text(passwordMessage,style: TextStyle(fontSize:14 ,color: isPasswordValid?Colors.green:Colors.red),
              ),
              SizedBox(height: 15,),
              Container(//color: Colors.deepPurple,
                  alignment: Alignment.centerLeft,
                  child: Text('Confirm password',style: TextStyle(color: Colors.black,fontSize: 18,fontWeight: FontWeight.bold),textAlign: TextAlign.left,)),
              InputTextField(hintText: 'Confirm your Password',obscureText:true,controller: passwordConfirmController,onChanged: (value) => passwordConfirmChecker(),),
              Text(passwordConfirmMessage,style: TextStyle(fontSize:16 ,color: isConfirmPasswordValid?Colors.green:Colors.red),
              ),
              ElevatedButton(onPressed: () {
                if(isEmailValid&&isPasswordValid&&isConfirmPasswordValid&&isPasswordValid){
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
                              child: Text('Account created successfully'),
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
