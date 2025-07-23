import 'package:flutter/material.dart';

import 'package:provider/provider.dart';
import 'package:test1/auth/signin.dart';
import 'package:test1/auth/signup.dart';
import 'package:test1/bording1.dart';
import 'package:test1/home.dart';
// import 'package:test1/auth/signup.dart';
import 'package:test1/home/cart.dart';
import 'package:test1/home/cart2.dart';
import 'package:test1/home/finish.dart';
import 'package:test1/home/home.dart';
import 'package:test1/home/total.dart';
// import 'package:test1/home/home.dart';
// import 'package:test1/home.dart';
// import 'package:test1/home/home.dart';

// import 'package:test1/bording1.dart';
// import 'package:test1/home.dart';
import 'package:test1/model/cart.dart';
import 'package:test1/prov/prov.dart';
// import 'package:test1/auth/signin.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return  ChangeNotifierProvider(
      create: (context) {
        return Control();
      },
            child: MaterialApp(
        debugShowMaterialGrid: false,
        debugShowCheckedModeBanner: false,
        title: 'smart_home',
        routes: {
          "signin":(context)=>Signin(),
          "signup":(context)=>Signup(),
          "home":(context)=>Home1(),
          "bording":(context)=>boarding1(),
          "cart1":(context)=> Cart1(),
          "cart2":(context)=> cart2(),
          "total":(context)=>Total(),
          "finish":(context)=>OrderSuccessPage(),
        },
       
        home: Signin(),
      
      ),
    );
  }
}


