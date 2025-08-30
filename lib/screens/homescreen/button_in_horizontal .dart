import 'package:flutter/material.dart';

class SwitchButton extends StatelessWidget{
  Alignment alignment;
  Function function;
  IconData icons;
  SwitchButton({required this.alignment,required this.function,required this.icons});
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Container(
      margin: EdgeInsets.all(1),
      alignment: alignment,
      child: ElevatedButton(onPressed: () {
        function();
        }, child:Icon(
        icons,color: Colors.white,
      )
      ,style: ElevatedButton.styleFrom(
          backgroundColor: Colors.grey.withOpacity(0.7),
padding:EdgeInsets.all(0) ,
shape:CircleBorder()
        ),),
    );
  }

}