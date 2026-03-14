import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'dart:math';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'allez.dart';
import 'package:share_plus/share_plus.dart';
import 'dart:ui' as ui;
import 'dart:typed_data';
import 'package:flutter/rendering.dart';
import 'bouton_image_bas.dart';
import 'bonton_bas_stack.dart';
class MyApp extends StatefulWidget {
  const MyApp({super.key});
   @override State<MyApp> createState() => _MyAppState();}
   class _MyAppState extends State<MyApp> {
@override
void initState() {
  super.initState();
  calculerImageDuJour(); 
  calculerVersetAuHasard(); 
}
   final supabase = Supabase.instance.client;
   List<FileObject> bocalImages = []; 
    int nJour = 0;
   int nHasard = 0;
   String urlJour ="";
   String urlHasard = "";
    void calculerImageDuJour() {
  DateTime maintenant = DateTime.now();
  nJour = maintenant.day % 4;
  urlJour = "https://ufwowzhdvhjjjxtwvrih.supabase.co/storage/v1/object/public/images_verset/$nJour.jpg";
}
  Future<void> calculerVersetAuHasard() async {
  try {
    // 1. Si le bocal est vide, on va chercher la liste sur le serveur UNE SEULE FOIS
    if (bocalImages.isEmpty) {bocalImages = await supabase.storage.from('images_2').list();
    }

    // 2. Maintenant que la liste est dans le téléphone, choisir est instantané !
    if (bocalImages.isNotEmpty) {
      int randomIndex = Random().nextInt(bocalImages.length);
      String fileName = bocalImages[randomIndex].name;
      
      setState(() {
        urlHasard = supabase.storage.from('images_2').getPublicUrl(fileName);
      });
    }
  } catch (e) {
    // Gestion d'erreur...
  }
}
      
     
      

 
      bool estLike = false;
  int compteurLike = 0;
    int compteurPartage = 0; 
  bool estEnTrainDePartager = false; // Le verrou est ouvert au début
  final GlobalKey _globalKey = GlobalKey();
  
  
     Future<ShareResult> capturer() async {
    // 1. On cherche le cadre photo
    RenderRepaintBoundary boundary = _globalKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
     if (estEnTrainDePartager) return  ShareResult('', ShareResultStatus.dismissed);
    estEnTrainDePartager = true; 
    // 2. On prend la photo (pixelRatio 3.0 pour que ce soit net)
    ui.Image image = await boundary.toImage(pixelRatio: 3.0);
    
    // 3. On convertit en format PNG
    ByteData? byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    Uint8List pngBytes = byteData!.buffer.asUint8List();

    // 4. ON ENVOIE L'IMAGE (C'est cette ligne qui change tout)
                       
      return await Share.shareXFiles([XFile.fromData(pngBytes, name: 'verset.png', mimeType: 'image/png')]);
   
       // On attend 2 secondes avant de libérer le bouton
    
  }
 // fin des varible
  @override
  Widget build(BuildContext context) {
  return   Scaffold( 
  
    bottomNavigationBar: SafeArea(child: FittedBox(fit: BoxFit.contain,child:  Container(
            width: MediaQuery.of(context).size.width, 

      height: 70,
      color: Colors.white,
      child: BoutonBasStack(
         onHomeTap: () { try { 
          }
          catch (e){
              if (mounted){
                ScaffoldMessenger.of(context).showSnackBar(const
                 SnackBar(content: Text('Erreur de connexion')),
                );
              }
          }
          },
          onBookTap: () { try{ 
           } 
           catch(e){
            if (mounted){
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Erreur de connexion')),
              );
            }
           }
          },
          onsearchTap:() { try{ 
            }
            catch (e){
              if (mounted){
             ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Erreur de connexion')),
             );
              } 
            }
          },
      ),
    ),
    ),
    ),
    // comencement appbar
    
    appBar:
     AppBar(title: const Text("la sainte bible",style: TextStyle(fontSize: 15),),                      
  ),
    // fin appbar
    // ici body:  ListView
body: SafeArea(  child:      ListView(
  // fin body:  ListView
  //  children: SizedBox ici
  children: [
         Padding(
       padding: const EdgeInsets.only(left: 20, right: 20, top: 20, ),
       child:
     SizedBox(
      height: 250, width: double.infinity,
      // fin SizedBox
      // child: Container ici
      child: Container(
        //fin
        //decoration: BoxDecoration ici
          decoration: BoxDecoration(
               color: const Color(0xFFFFFFFF),
               borderRadius: BorderRadius.circular(5),
              ),
              child:  ClipRRect( borderRadius: BorderRadius.circular(5),
              // decoration: BoxDecoration fin
              child: Stack( 
                children:[ 
                  //  Image.asset ici
                RepaintBoundary(
                   key: _globalKey,
               child: Stack(children: [
                CachedNetworkImage( imageUrl: urlJour,
                  fit: BoxFit.cover,
                   width: double.infinity,
                    height: double.infinity,
                     placeholder: (context, url) => const Center(child: CircularProgressIndicator()),
                      errorWidget: (context,url, error) => const  Icon(Icons.error),
                ),
                //  Image.asset fin
                //  Positioned.fill(child: ici image
                Positioned.fill(child: 
                 Center(
                  // ici text image
                 child: Padding(padding: EdgeInsets.all(40.0),
                  child: 
                    Text( ''' a '''
                     ,textAlign: TextAlign.center, style: TextStyle(fontSize: 18,
                     ),
                       ),
                       // fin text image
                  ), 
                 ),
                  ),
                   ],
                 ),
                ), 

              // Padding fin image
                   InterfaceBoutons(
                  estLike: estLike,
                  compteurLike: compteurLike,
                  compteurPartage: compteurPartage,
                  onLikeTap: () { try { 
                    setState(() {
                      estLike = !estLike;
                      if (estLike) {
                        compteurLike++;
                      } else {
                        compteurLike--;
                      }
                    });
                     } catch (e) {
                        if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                     const SnackBar(content: Text('Erreur de connexion')),
                       );
                     } 
                    }
                  },
                  // 2 bouton ici
                   onShareTap: () async { try { 
                     final result = await capturer();  
                      if (result.status ==  ShareResultStatus.success){ compteurPartage++;}
                     
                     setState(() {
                  });
                
      setState(() { estEnTrainDePartager = false; });
    
                   } catch (e) {
                    if (mounted)  { 
                       setState((){ estEnTrainDePartager =false; });
  }
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Erreur de connexion')),
                    );
                    }
                   }
                    ),
              ] ,
            
            ),
              ),
      ),
         )
             ),
             Padding(padding:const EdgeInsets.only( left:40,right:  40,top: 100,bottom: 40),
             child: SizedBox(height: 200, width: double.infinity,
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFFFF),
                  borderRadius: BorderRadius.circular(150),
                ),
                child: ClipRRect( borderRadius: BorderRadius.circular(5),
                child: Stack(
                  children: [
                     RepaintBoundary(
                      
                      child: Stack(
                        children: [
                          CachedNetworkImage (imageUrl: urlHasard,
                             fit: BoxFit.cover,
                            width: double.infinity,
                            height: double.infinity,
                            placeholder: (context, url) => const Center(child: CircularProgressIndicator()),
                            errorWidget: (context, url, error) => const Icon(Icons.error),
                           ),
                           Positioned.fill(child: 
                           Center(
                           child: Padding(padding: 
                           EdgeInsets.all(10.0),
                           child: Text('''a''',textAlign: TextAlign.center,style: TextStyle(fontSize: 20),),
                           ),
                           ),
                           ),
                        ],
                      ),
                     ),
                     Allez(
                      oncircleTap: calculerVersetAuHasard,
                     )
                  ],
                ),
                ),
              )
             )
             ),
        ],
      ),
  ),
  );
  
   }
 } 
                    

