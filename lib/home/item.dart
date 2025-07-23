import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
class buildCoffeeCard extends StatelessWidget {
  const buildCoffeeCard({super.key, required this.image, required this.title, required this.subtitle, required this.price, required this.pagePath});
  final String image;
  final String title;
  final String subtitle;
  final String price;
final String pagePath;
  @override
  Widget build(BuildContext context) {


    return Container(
      width: 160,
      margin: EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Color(0xffA06839),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
            child: Stack(
              children: [
                Image.asset(
                  image,
                  height: 110,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding: EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Color(0xffA06839),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.favorite,
                      size: 14,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            child: Text(
              title,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              subtitle,
              style: TextStyle(
                fontSize: 12,
                color: Colors.white,

              ),
            ),
          ),
          Spacer(),
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                  child: Text(
                    price,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                Spacer(),
                Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: Container(
                    height: 32,
                    width: 32,
                    decoration: BoxDecoration(

                      color: Color(0xffE7A025),
                      borderRadius:BorderRadius.circular(8) ,
                    ),
                    child: IconButton(
                      icon: Icon(
                        Icons.add,
                        size: 16,
                        color:Colors.white,
                      ),
                      onPressed: () {
                        // Navigator.pushNamed(context, pagePath);
                        Navigator.of(context).pushNamed("cart1");
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),


        ],
      ),
    );
  }
}