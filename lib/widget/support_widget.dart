
import 'dart:ui';

import 'package:flutter/material.dart';

class AppWidget {
  static  TextStyle boldTextStyle(){
    return TextStyle(
      fontSize: 28,
      fontWeight: FontWeight.bold,
      color: Colors.black,
    );
  }
  static  TextStyle normalTextStyle(){
    return TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w500,
      color: Colors.black45,
    );
  }
  static TextStyle semiTextStyle(){
    return TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.bold,
      color: Colors.black,
    );
  }
}