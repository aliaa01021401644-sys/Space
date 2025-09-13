import 'package:flutter/material.dart';
import 'package:spaceee/SecondScreen.dart';
import 'package:spaceee/routesmanager/routesmanager.dart';

class Firstscreen extends StatelessWidget {
  const Firstscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        alignment: Alignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Image.asset('assets/images/Frame 1 (1).png',width: double.infinity,height: double.infinity,fit: BoxFit.cover,),
          ),
          Text("Explo \n the plant\n earth"),
Positioned(
    left: 5,
    right: 5,
    bottom: 5,
    child: FilledButton(
        style: FilledButton.styleFrom(
backgroundColor: Colors.red,
          foregroundColor: Colors.white,
          padding: EdgeInsets.symmetric(vertical: 16,horizontal: 24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          )
        ),
        onPressed: (){
          Navigator.pushNamed(context, RoutesManager.secondscreen);

        }, child:Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [

    Text('Explorer'),
    Icon(Icons.arrow_back),
    ],
)
    ),


      ),
      ],
    ),
    );
  }
}
