import 'package:assignments_3/screens/homescreen/button_in_horizontal%20.dart';
import 'package:assignments_3/screens/homescreen/container_for_gridView%20.dart';
import 'package:assignments_3/screens/homescreen/list_view_offers%20.dart';
import 'package:flutter/material.dart';
class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> {
  String routeName = 'Homescreen';
  int index=0;
  List<Map<String,String>> list=[
    {
      'image':'assets/dev.png',
      'text' :'Premium Laptop Collection'
    },
    {
      'image':'assets/comp2.png'
      ,'text' : 'Professional Workspace'
    },
    {
      'image':'assets/dev2.jpg'
      ,'text' : ' Premium Apple Collection'
    }
  ];
  List<Map<String,String>> listGridView=[
    {'image':'assets/monitor.jpg', 'text' :'Apple monitor', 'price' : '5300EGP'},
    {'image':'assets/laptop.jpg','text' : 'Laptop', 'price' : '13200EGP'},
    {'image':'assets/cam.jpg','text' : ' Camera', 'price' : '6300EGP'},
    {'image':'assets/mobile.jpg', 'text' :'Iphone 7 plus', 'price' : '9000EGP'},
    {'image':'assets/mobile1.jpg','text' : 'Iphone 8 plus', 'price' : '23450EGP'},
    {'image':'assets/headphone.jpg','text' : 'Apple headphone', 'price' : '21800EGP'}
  ];
  List<Map<String, String>> listOffers = [
    {"title": "50% Off Electronics", "subtitle": "Limited time offer on all tech gadgets", "tag": "50% OFF",},
    {"title": "Free Shipping Weekend", "subtitle": "No delivery charges on orders above \$50", "tag": "FREE SHIP",},
    {"title": "Buy 2 Get 1 Free", "subtitle": "On selected accessories and peripherals", "tag": "B2G1",},
    {"title": "Student Discount", "subtitle": "Extra 20% off with valid student ID", "tag": "20% OFF",},
    {"title": "Bundle Deals", "subtitle": "Save more when you buy complete setups", "tag": "BUNDLE",},
  ];
void backPage(){
  setState(() {
    index=(index-1+list.length)%list.length;
  });
}
  void nextPage(){
    setState(() {
      index=(index+1)%list.length;
    });
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
        title: Text('Our Product',style: TextStyle(color: Colors.white,fontSize: 24,fontWeight: FontWeight.bold),),
      ),
   body:ListView(
     children: [
        Container(alignment: Alignment.center,margin: EdgeInsetsGeometry.all(16),
            child: Text('Featured Products',style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),)),
       Column(
         mainAxisSize: MainAxisSize.min,
         children: [
           Container(margin: EdgeInsetsGeometry.only(right: 16,left: 16), height: 250,width: double.infinity,
             decoration: BoxDecoration(borderRadius: BorderRadiusGeometry.circular(18),
                 image: DecorationImage(image: AssetImage(list[index]['image']!),fit: BoxFit.fill),
                 // color:Colors.green,
             ),child: Stack(
               children: [
                 Container(margin: EdgeInsets.only(bottom: 15,left: 15),
                   alignment: Alignment.bottomLeft,
                   child: Text(list[index]['text']!,style: TextStyle(fontSize: 18,color: Colors.white,fontWeight: FontWeight.bold),),
                 ),
                SwitchButton(alignment: Alignment.centerRight, function:nextPage , icons: Icons.arrow_forward),
                 SwitchButton(alignment: Alignment.centerLeft, function:backPage, icons: Icons.arrow_back)
               ],
             ),
      ),
           Container(alignment: Alignment.center,margin: EdgeInsetsGeometry.all(16),
               child: Text('Shop Our Collection',style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),)),
            GridView.builder(padding: EdgeInsetsGeometry.all(0),gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,childAspectRatio: 0.75),shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(), itemCount: listGridView.length,itemBuilder: (context, index) {
            return ContainerForGridview(
              image: listGridView[index]['image']!,
              text: listGridView[index]['text']!,
              price: listGridView[index]['price']!,
            );
            },),
           Padding(
             padding: const EdgeInsets.only(top: 16),
             child: Text('Hot Offers 🔥',style: TextStyle(color: Colors.black,fontSize: 24,fontWeight: FontWeight.bold,),),
           ),
           ListView.builder(itemBuilder: (context, index) {
              return OffersScreen(title: listOffers[index]['title']!, subtitle:listOffers[index]['subtitle']!, tag:listOffers[index]['tag']!);

           },
               itemCount: listOffers.length,padding: EdgeInsets.all(5),physics: NeverScrollableScrollPhysics(),shrinkWrap: true)
         
         ],
       )
     ],
   ) ,
    );
  }
}
