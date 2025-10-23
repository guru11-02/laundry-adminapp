import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class Message{
  static void show({
    String meassage = "Done!",
    ToastGravity gravity = ToastGravity.BOTTOM,
    int timeInEcForIosweb = 1,
    Color backgroundColor=const Color.fromARGB(255, 4, 182, 50),
    Color textcolor = Colors.white,
    double fontSize = 16,


  })
  {
    Fluttertoast.showToast(
        msg: meassage,
        toastLength: Toast.LENGTH_SHORT,
        gravity: gravity,
        timeInSecForIosWeb: 1,
        backgroundColor: backgroundColor,
        textColor: textcolor,
        fontSize: 16.0
    );

  }
}