import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class OrderSuccessPage extends StatelessWidget {
  const OrderSuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.only(top: 40),
        child: Stack(
          children: [
            Center(
              child: Column(
                children: [
                  Container(
                    width: 300,
                    height: 200,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        20,
                      ),
                      color: Color(0xffA06839),
                    ),
                    child: Center(
                      child: Text(
                        textAlign: TextAlign.center,
                        'Your order was\n taken\n succesfully',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              // top: 100,
              // left: 120,
              child: Column(
                children: [
                  Image.asset(
                    'assets/imags/finish.png',
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 40),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: Color(0xffE7A025),minimumSize: Size(170, 60),shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(16))),
                      onPressed: () {
                        Navigator.pushNamed(context, 'home');
                      },
                      child: Text('ok',style: TextStyle(fontSize: 22,color: Colors.white,fontWeight: FontWeight.bold),),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}