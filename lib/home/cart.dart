import 'package:flutter/material.dart';

class Cart1 extends StatefulWidget {
  const Cart1({super.key});

  @override
  State<Cart1> createState() => _Cart1();
}

class _Cart1 extends State<Cart1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Colors.black,
      body: Container(
        width: double.infinity,
        child:Column(
          
          // mainAxisAlignment: MainAxisAlignment.start,
          children: [
          Container(
            padding: EdgeInsets.only(top: 10),
            alignment: Alignment.center,
            width: 300,
            height: 200,
            child: Image.asset('assets/imags/Rectangle.png'),
          ),
          SizedBox(height: 20,),
          Padding(
            padding: const EdgeInsets.only(left: 120),
            child: Row(
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    
                    Text(
                      "Cappucino ",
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
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "3.90",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                
              ],
            ),
          ),
          SizedBox(height: 20),
          Container(
            width: 400,
            height: 1,
            color: const Color.fromARGB(255, 89, 83, 83),
          ),
          Container(
            padding: EdgeInsets.only(left: 60, top: 20),
            width: double.infinity,
            
            child: Text("Description",
            style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,),)
            
          ),Container(
            padding: EdgeInsets.only(left: 60, top: 2),
            width: double.infinity,
            
            child: Text("Type of Milk",
            style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold,),)
            
          ),
          Container(
            padding: EdgeInsets.only(left: 60, top: 20),
            width: double.infinity,
            
            child: Row(
              children: [
                Container(
                  height: 20,
                  width:30,
                  decoration: BoxDecoration(
                    color: Color.fromARGB(255, 160, 104, 57),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                SizedBox(width: 20),
                Text("Organic Whole Milk")
              ],
            ),
            
          ),
          Container(
            padding: EdgeInsets.only(left: 60, top: 20),
            width: double.infinity,
            
            child: Row(
              children: [
                Container(
                  height: 20,
                  width:30,
                  decoration: BoxDecoration(
                    color: Color.fromARGB(255, 160, 104, 57),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                SizedBox(width: 20),
                Text("Almond Milk")
              ],
            ),
            
          ),
          Container(
            padding: EdgeInsets.only(left: 60, top: 20),
            width: double.infinity,
            
            child: Row(
              children: [
                Container(
                  height: 20,
                  width:30,
                  decoration: BoxDecoration(
                    color: Color.fromARGB(255, 160, 104, 57),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                SizedBox(width: 20),
                Text("Oat Milk")
              ],
            ),
            
          ),
          Container(
            padding: EdgeInsets.only(left: 60, top: 4),
            width: double.infinity,
            
            child: Text("Size",
            style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold,),)
            
          ),
          Container(
            padding: EdgeInsets.only(left: 60, top: 2),
            width: double.infinity,
            
            child: Row(
              children: [
                Container(
                  height: 20,
                  width:30,
                  decoration: BoxDecoration(
                    color: Color.fromARGB(255, 160, 104, 57),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                SizedBox(width: 20),
                Text("S")
              ],
            ),
            
          ),
          Container(
            padding: EdgeInsets.only(left: 60, top: 20),
            width: double.infinity,
            
            child: Row(
              children: [
                Container(
                  height: 20,
                  width:30,
                  decoration: BoxDecoration(
                    color: Color.fromARGB(255, 160, 104, 57),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                SizedBox(width: 20),
                Text("M")
              ],
            ),
            
          ),
          Container(
            padding: EdgeInsets.only(left: 60, top: 20),
            width: double.infinity,
            
            child: Row(
              children: [
                Container(
                  height: 20,
                  width:30,
                  decoration: BoxDecoration(
                    color: Color.fromARGB(255, 160, 104, 57),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                SizedBox(width: 20),
                Text("L")
              ],
            ),
            
          ),
          SizedBox(height: 10),
          InkWell( 
            onTap: (){
              Navigator.of(context).pushNamed("total");
            },

            child: Container(
              width: 310,
              height: 60,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 231, 160, 37),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Text(
                  "Add to Cart",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          )
        ],)
      )
    );
  }
}
