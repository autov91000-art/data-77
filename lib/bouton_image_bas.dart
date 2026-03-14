import 'package:flutter/material.dart';
class InterfaceBoutons extends StatefulWidget{
  // variable ici
  final bool estLike;
  final int compteurPartage;
  final int compteurLike;
  final VoidCallback onLikeTap;
final VoidCallback onShareTap;

  const InterfaceBoutons({
    super.key,
    required this.estLike,
    required this.compteurLike,
    required this.onLikeTap,
    required this.onShareTap, 
     required this.compteurPartage,
  });
  // fin variable
 @override
 State<InterfaceBoutons> createState() => _InterfaceBoutonsState();
 }
    class _InterfaceBoutonsState extends  State<InterfaceBoutons> {
       @override
       Widget  build(BuildContext context){
         final double hauter = MediaQuery.of(context).size.height;
  final double largeur = MediaQuery.of(context).size.width;
        return LayoutBuilder(builder: (context,constraints){
        return Stack(
          children: [
                  // ici bouton like
                  Positioned(top: hauter *0.230,left:  largeur * 0.100,
                     child:                Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
            IconButton(
                iconSize: 20,
                style: IconButton.styleFrom(
                 padding: EdgeInsets.zero,
                 minimumSize: Size.zero,
                 tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                 icon: Icon(
                  widget.estLike ? Icons.favorite : Icons.favorite_border,
                  color: widget.estLike ? Colors.red : Colors.white,
                ), 
                
                             onPressed: widget.onLikeTap,
            ),
                        Text(
              '${widget.compteurLike}',
              style: TextStyle(color: Colors.white, fontSize: 16),
                   ),
                  ],        
                 ),
                  ),
          // fin bouton like 
          Positioned(top: hauter *0.230,right:  largeur * 0,left: 0,
            child: 
         Column(    
  mainAxisSize: MainAxisSize.min,
  children: [
    IconButton(
      iconSize:24,
      style: IconButton.styleFrom(
        padding: EdgeInsets.zero,
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      icon: const Icon(Icons.share, color: Colors.white), 
      onPressed: widget.onShareTap, 
             ),
             Text('${widget.compteurPartage}',style:  TextStyle(color: Colors.white, fontSize: 16),),
           ],
         ),
          ),   
          Positioned(top: hauter *0.220,right: largeur * 0.100,
            child: 
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
            PopupMenuButton<int>(iconSize:34,
              icon:  const Icon(Icons.more_horiz, color: Colors.white,),
              shape: RoundedRectangleBorder(borderRadius:BorderRadius.circular(15)),
              itemBuilder: (context) => [
                const PopupMenuItem(value: 
                1, child: Text("lire le chapitre entier")),
                const PopupMenuItem(value: 2,
                child: Text("Créer une image")),
                const PopupMenuItem(value: 3,
                child: Text("Comparer les versions")),
            const PopupMenuItem(value: 4,
            child: Text("Voir l'historique")),
            ],
            ),
            Transform.translate(offset:const Offset(0,-10),
            child: const
            Text('Plus',style: TextStyle( color: Colors.white,fontSize:  12),)
            ),
            ],
            ),
          ),
          // ici bouton allez a toire 
    ],
  );
  }     
         );       
 }
}