import 'package:flutter/material.dart';
class LoginScreen extends StatelessWidget {
  String routeName = 'Login';

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
       backgroundColor:Colors.deepPurple ,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          centerTitle: true,
          title: Text('ShopCraft',style: TextStyle(color: Colors.white,fontSize: 35,fontWeight: FontWeight.bold),),
        ),
        body:Center(
          child: Column(
            children: [
              SizedBox(height:150 ,),
              Text('Your Premium Shopping Experience',style: TextStyle(fontSize: 20,fontWeight: FontWeight.w500,color: Colors.white),),
              Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        height:150,
                        decoration: BoxDecoration(
                            color: Colors.grey,
                          image: DecorationImage(image: AssetImage('assets/comp2.png'),fit: BoxFit.fill)
                            ,borderRadius: BorderRadius.circular(16)
                        ),
                      ),
                    ),

                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        height:150,
                        decoration: BoxDecoration(
                            color: Colors.grey,
                            image: DecorationImage(image: AssetImage('assets/comp1.png'),fit: BoxFit.fill)
                            ,borderRadius: BorderRadius.circular(16)
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // SizedBox(width: 100,),

                  ElevatedButton(onPressed: () {
                     Navigator.of(context).pushNamed('SignIn');
                    }, child: Text('Sign in')
                  ),
                   // SizedBox(width: 10,),
                   ElevatedButton(onPressed: () {
                     Navigator.of(context).pushNamed('SignUp');
                    }, child: Text('Sign up')
                   ,style: ElevatedButton.styleFrom(

                     ),),
                ],
              )

            ],
          ),
        ) ,
      ),
    );
  }
}
