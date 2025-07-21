import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:test1/auth/signin.dart';
// import 'package:test1/auth/signup.dart';
import 'package:test1/home/cart.dart';
import 'package:test1/home/cart2.dart';
import 'package:test1/home/home.dart';
import 'package:test1/home/total.dart';
// import 'package:test1/home/home.dart';
// import 'package:test1/home.dart';
// import 'package:test1/home/home.dart';

// import 'package:test1/bording1.dart';
// import 'package:test1/home.dart';
import 'package:test1/model/cart.dart';
// import 'package:test1/auth/signin.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) {
        return cart();
      },
      child :MaterialApp(
      debugShowMaterialGrid: false,
      debugShowCheckedModeBanner: false,
      title: 'smart_home',
     
      home: cart2(),
    ),
    );
  }
}


