import 'package:flutter/material.dart';

class Control extends ChangeNotifier{
  String mes= "success";
  changemes(){
    mes = "error";
    notifyListeners();
  }
}