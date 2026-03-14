import 'package:flutter/material.dart';
class Allez extends StatefulWidget {
 const Allez({super.key,this.oncircleTap }); 
 final VoidCallback? oncircleTap;
@override
 State<Allez> createState() => _Allez();
}
class _Allez extends State<Allez> {
  @override
  build(BuildContext context)  {
      final double hauter = MediaQuery.of(context).size.height;
       final double largeur = MediaQuery.of(context).size.width;
 return Positioned( left: (largeur / 2) - 25,bottom: hauter * 0.01, 
  child: 
  Column( 
    children: [
 IconButton( iconSize: 18, icon: Icon(Icons.circle, color: Colors.white,),
  onPressed:   widget.oncircleTap,  
),
Text("verset aléatoire",style: TextStyle( color: Colors.white,fontSize:  7),),
],
  ),
);
    }
}
