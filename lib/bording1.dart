import 'package:flutter/material.dart';

class boarding1 extends StatefulWidget{
  const boarding1({super.key});

  @override
  State<boarding1> createState() => _boarding1();
}

class _boarding1 extends State<boarding1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Colors.black,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color.fromARGB(255, 8, 5, 0),
              const Color.fromARGB(255, 8, 5, 1),
            ],
          ),
        ),
        child: Stack(
          children: [
             Positioned(
              child: Container(
              width: double.infinity,
              child: Image.asset(
                'assets/imags/bording1.png',
                fit: BoxFit.cover,
              ),
                        ),
            ),
            Positioned(
              top: 570,
              left: 40,
              child:  Container(
              width: 400,
              height: 400,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Lets , get some\n       coffee",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 40),
                  Text(
                    "The best grain, the finest roast, the\n powerful flavor.",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 60),
                  Container(
                    alignment: Alignment.center,
                    width: 280,
                    height: 70,
                    decoration: BoxDecoration(
                      color: Colors.orangeAccent,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      "Get Started",
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),
                  ),
                ],
              ),
            )),
          ],
        ),
      )
    );
  }
}