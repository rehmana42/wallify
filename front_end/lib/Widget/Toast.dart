import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/material.dart';

class Toast {
  void show(String title, Icon icon, Color color, BuildContext context) {
    Flushbar(
      message: title,
      icon: icon,
      duration: Duration(seconds: 3),
      borderRadius: BorderRadius.circular(20),
      backgroundGradient: LinearGradient(
        colors: [color.withOpacity(0.7), color],
      ),
      margin: EdgeInsets.all(20),
      boxShadows: [
        BoxShadow(color: Colors.black45, spreadRadius: 5, blurRadius: 5),
      ],
    ).show(context);
  }
}
