import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
class ContainerForGridview extends StatelessWidget {
   String image;
   String text;
   String price;

  ContainerForGridview({
    required this.image,
    required this.text,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.grey.shade200,
      ),
      child: Column(
        children: [
          Expanded(
            flex: 3,
            child: Stack(
              children: [
                Container(
                  decoration: BoxDecoration(borderRadius: BorderRadius.only(topRight: Radius.circular(16),topLeft: Radius.circular(16)),image: DecorationImage(image: AssetImage(image),fit: BoxFit.fill)),
                ) ,
                Positioned(
                  top: 2,
                  left: 123,
                  child: ElevatedButton(onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                 SnackBar(content: Text('Item Added to cart '),
                   duration: Duration(seconds: 2 ),
                 backgroundColor: Colors.deepPurple,)
                  );
                  }, child: Icon(CupertinoIcons.shopping_cart,color: Colors.white,),style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple,shape: CircleBorder(),padding: EdgeInsets.all(0), ),
                  ),
                )
              ],
            )
            ),
          Expanded(
            flex: 2,
            child: Container(
              padding: EdgeInsets.all(8),
              alignment: Alignment.centerLeft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisAlignment: MainAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '$text',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)
                  ),
                  SizedBox(height: 8,),
                  Text(
              ' $price',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500,color: Colors.deepPurple)),


                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
