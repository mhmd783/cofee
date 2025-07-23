import 'package:flutter/material.dart';

class Total extends StatefulWidget {
  const Total({super.key});

  @override
  State<Total> createState() => _Total();
}

class _Total extends State<Total> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Colors.black,
      body: Padding(
        padding: const EdgeInsets.only(left: 40,top: 50,right: 40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              child: Row(
                children: [
                  Container(
                    // padding: EdgeInsets.only(top: 10),
                    // alignment: Alignment.center,
                    // width: 400,
                    height: 100,
                    width: 100,
                    child: Image.asset('assets/imags/total.png'),
                  ),
                  Container(
                    child: Column(
                      children: [
                        Text(
                          "Cappucino",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "with Oat Milk",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 20,
                            // fontWeight: FontWeight.bold,
                          ),
                        ),
                        // SizedBox(height: 10),
                        Text(
                          "7.80",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(child: SizedBox(width: 100)),
                  Container(
                    height: 30,
                    width: 30,
                    decoration: BoxDecoration(
                      color: Color.fromARGB(255, 160, 104, 57),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(child: Text("-",style: TextStyle(fontSize: 20,color: Colors.white),)),
                  ),
                  SizedBox(width: 20),
                  Text("1",style: TextStyle(fontSize: 20,color: Colors.black),),
                  SizedBox(width: 20),
                  Container(
                    height: 30,
                    width: 30,
                    decoration: BoxDecoration(
                      color: Color.fromARGB(255, 160, 104, 57),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(child: Text("+",style: TextStyle(fontSize: 20,color: Colors.white),)),
                  ),
                ],
              ),
            ),
            Container(
              child: Row(
                children: [
                  Container(
                    // padding: EdgeInsets.only(top: 10),
                    // alignment: Alignment.center,
                    // width: 400,
                    height: 100,
                    width: 100,
                    child: Image.asset('assets/imags/coffeeblock.png'),
                  ),
                  Container(
                    child: Column(
                      children: [
                        Text(
                          "Cappucino",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "with Oat Milk",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 20,
                            // fontWeight: FontWeight.bold,
                          ),
                        ),
                        // SizedBox(height: 10),
                        Text(
                          "7.80",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(child: SizedBox(width: 100)),
                  Container(
                    height: 30,
                    width: 30,
                    decoration: BoxDecoration(
                      color: Color.fromARGB(255, 160, 104, 57),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(child: Text("-",style: TextStyle(fontSize: 20,color: Colors.white),)),
                  ),
                  SizedBox(width: 20),
                  Text("1",style: TextStyle(fontSize: 20,color: Colors.black),),
                  SizedBox(width: 20),
                  Container(
                    height: 30,
                    width: 30,
                    decoration: BoxDecoration(
                      color: Color.fromARGB(255, 160, 104, 57),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(child: Text("+",style: TextStyle(fontSize: 20,color: Colors.white),)),
                  ),
                ],
              ),
            ),
            SizedBox(height: 50),
            Container(
            width: 450,
            height: 1,
            color: const Color.fromARGB(255, 89, 83, 83),
          ),
          SizedBox(height: 80,),
          Container(
            width: 450,
            height:40 ,
            decoration: BoxDecoration(
              color: Colors.white,
              
                            border: Border.all(color: Colors.black, width: 2),

            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Cart Total",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "15.60",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 30,),
          Container(
            width: 450,
            // height: 40,
            // color: Colors.blue,

            child: Row(
              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Delivery to\n naachi",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(width: 50),

                Text(
                  ":",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(width: 50),
                Text(
                  "2715 Ash Dr. San Jose\n, South Dakota 83475",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),SizedBox(height: 80,),
           InkWell( 
            onTap: () {
              Navigator.of(context).pushNamed("finish");
            },
             child: Container(
              width: 450, 
              height: 60,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 231, 160, 37),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Text(
                  "Buy now",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
                       ),
           )
          ],
        ),
      ),
    );
  }
}
