import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:spaceee/FirstScreen.dart';
import 'package:spaceee/routesmanager/routesmanager.dart';

void main(){
  runApp(SpaceApp());


}

class SpaceApp extends StatelessWidget {
  const SpaceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: RoutesManager.routes,
      initialRoute: RoutesManager.firstScreen,
    );
  }
}













// import 'package:flutter/material.dart';
//
// void main() {
//   runApp(MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//         debugShowCheckedModeBanner: false,
//         home: FirstScreen());
//   }
// }
// class FirstScreen extends StatelessWidget {
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       body: SafeArea(
//         child:SingleChildScrollView(
//           //padding: EdgeInsets.all(50),
//
//           child: Column(
//
//             //crossAxisAlignment: CrossAxisAlignment.start,
//             mainAxisAlignment: MainAxisAlignment.start,
//             children: [
//               Align(
//                 alignment: Alignment.topLeft,
//
//                 child:   Image.asset('assets/images/img.png',fit: BoxFit.cover),
//               ),
//
//               SizedBox(height: 10),
//               GestureDetector(
//                 onTap: () {
//                   Navigator.push(
//                       context, MaterialPageRoute(builder: (_) => SecondScreen()));
//                 },
//                 child: Container(
//                   width: 400,
//                   height: 50,
//                   margin: EdgeInsets.all(20),
//
//                   // padding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
//                   decoration: BoxDecoration(
//                     color: Colors.red,
//                     borderRadius: BorderRadius.circular(12),
//
//                   ),
//                   child: Row(
//                     mainAxisSize: MainAxisSize.max,
//                     children: [
//                       Text('Explore',
//                           style: TextStyle(color: Colors.white, fontSize: 30)),
//                       SizedBox(width: 10),
//                       Icon(Icons.arrow_forward, color: Colors.white),
//                     ],
//                   ),
//
//                 ),
//
//               ),
//
//
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
// class SecondScreen extends StatefulWidget {
//   State<SecondScreen>createState(){
//     return SecondScreenState();
//
//   }
// }
// class SecondScreenState extends State<SecondScreen>{
//   int currentplant=0;
//   final List<String>plants=[
//     'assets/images/img_2.png',
//     'assets/images/img_3.png',
//     'assets/images/img_4.png'
//   ];
//   void nextplant(){
//     setState(() {
//       currentplant=(currentplant+1)%plants.length;
//
//     });
//   }
//   void prevplant(){
//     setState(() {
//       currentplant = (currentplant - 1 + plants.length) % plants.length;
//     });
//
//   }
//   Widget build(BuildContext context){
//     return Scaffold(
//         backgroundColor: Colors.black,
//         appBar: AppBar(
//           title: Image.asset('assets/images/img_1.png'),
//
//
//         ),
//         body:SafeArea(child: Column(
//
//
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Padding(padding: EdgeInsets.all((8.0)),
//               //  child: Image.asset('assets/images/img_1.png',height: 100),
//             ),
//
//             CircleAvatar(
//               radius: 80,
//               backgroundImage: AssetImage(plants[currentplant]),
//
//             ),
//             SizedBox(height: 20),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 IconButton(onPressed: prevplant, icon: Icon(Icons.arrow_back,color:Colors.red,size: 40),
//
//                 ),
//                 //    Text("Earth",style: TextStyle(color: Colors.white,fontSize: 27),
//                 SizedBox(width: 250),
//                 IconButton(onPressed: nextplant, icon: Icon(Icons.arrow_forward,color: Colors.red,size: 40),
//                 ),
//               ],
//
//             ),
//             SizedBox(width: 40),
//             GestureDetector(
//               onTap: (){
//                 Navigator.push(context,MaterialPageRoute(builder: (_)=>ThirdScreen()));
//
//               },
//               child: Container(
//                 margin: EdgeInsets.all(30),
//                 width: 400,
//                 height: 80,
//                 padding: EdgeInsets.symmetric(vertical:15,horizontal: 20),
//                 decoration: BoxDecoration(
//                   color: Colors.red,
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Row(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     Text('EXplore Earth',style: TextStyle(color: Colors.white,fontSize: 27)),
//                     SizedBox(width: 10),
//                     Icon(Icons.arrow_forward,color: Colors.white),
//                   ],
//                 ),
//
//               ),
//
//
//             ),
//           ],
//         ),
//         )
//     );
//
//   }
// }
//
// class ThirdScreen extends StatelessWidget{
//
//   Widget build(BuildContext context){
//     return Scaffold(
//       backgroundColor: Colors.black45,
//       body:SafeArea(
//
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text("Earth",style: TextStyle(fontSize: 30,color: Colors.white)),
//             Padding(padding: EdgeInsets.all(8.0),
//               //child: Image.asset('assets/images/img_1.png',height: 100),
//             ),
//             SizedBox(height: 20),
//             CircleAvatar(
//               radius: 120,
//               backgroundImage: AssetImage('assets/images/img_2.png'),
//             ),
//             SizedBox(height: 20),
//             Text(
//               "Surely Allah is with those who are patient",style: TextStyle(
//                 fontSize: 50,fontWeight: FontWeight.bold,color: Colors.white),
//             ),
//           ],
//         ),
//       ),
//     );
//
//
//   }
// }