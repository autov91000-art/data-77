import 'package:flutter/material.dart';
class BoutonBasStack extends StatefulWidget {
 const BoutonBasStack({super.key, this.onHomeTap,this.onBookTap,this.onsearchTap,
 this.onradioTap });
 final VoidCallback? onHomeTap;
 final VoidCallback? onBookTap;
 final VoidCallback? onsearchTap;
 final VoidCallback? onradioTap;
 @override 
 State<BoutonBasStack> createState() => _BoutonBasStackState(); 
  }
class _BoutonBasStackState extends State<BoutonBasStack> {
  @override 
  Widget build(BuildContext context) {
     final double largeur = MediaQuery.of(context).size.width;
  return  LayoutBuilder(builder: (context,constraints){
   return  Stack(
      children: [
      Positioned(left:   largeur * 0.11,
        child: 
        Column(
           mainAxisSize: MainAxisSize.min,
        children: [
        IconButton( iconSize: 24, icon: Icon(Icons.home, color: Colors.black), 
             onPressed: widget.onHomeTap ??  () {

             },
            ),
      
              Text("accueil", style:TextStyle(fontSize: 10) ,),
              ],
        ),
      ),
          Positioned(left: (largeur / 2) - 25,
            child: 
          Column(
             mainAxisSize: MainAxisSize.min,
            children: [
          IconButton(
            iconSize: 22, icon: Icon(Icons.auto_stories_outlined, color: Colors.black),
             onPressed: widget.onBookTap ??  () {
              },
            ),
          
          
           
           Text("BIBLE", style: TextStyle(fontSize: 10),),
          ],
          ),
          ),
          Positioned(right:  largeur * 0.11,
            child: 
          Column(
             mainAxisSize: MainAxisSize.min,
            children: [
            IconButton(
              iconSize: 24, icon: Icon(Icons.search_rounded,color: Colors.black,),
              onPressed: widget.onsearchTap ?? () {

              },
            ),
          
          
            Text('recherche', style:TextStyle(fontSize: 10) ,),
            ]
          ),
          ),
          ],
         );
         }
         );
       }
       }
     