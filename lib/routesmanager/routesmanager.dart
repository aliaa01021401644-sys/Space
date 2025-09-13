import 'package:flutter/cupertino.dart';

import '../FirstScreen.dart';
import '../SecondScreen.dart';

class RoutesManager{
  static const String firstScreen="/firstScreen";
  static const String secondscreen="/secondScreen";

  static Map<String,WidgetBuilder>routes={

    firstScreen:(context)=>Firstscreen(),
    secondscreen:(context)=>Secondscreen(),


  };


}