import 'package:flutter/material.dart';

class SnackbarUtil {

  /// show snackbar with message
  static void showSnackbar(BuildContext context, String message) {
    //clear all snackbar first
    ScaffoldMessenger.of(context).clearSnackBars();
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );

  }
}