import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test1/home/item.dart';
import 'package:test1/prov/prov.dart';

class Home1 extends StatefulWidget {
  const Home1({super.key});

  @override
  State<Home1> createState() => _Home();
}

class _Home extends State<Home1> {
  List items = [(name: 'Item 1'), (name: 'Item 2'), (name: 'Item 3')];
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      Provider.of<Control>(context, listen: false).Banner();
      Provider.of<Control>(context, listen: false).Catogery();
    });
    super.initState();
  }

  String getImageUrl(String originalUrl) {
    return 'https://cors-anywhere.herokuapp.com/$originalUrl';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(20),
                child: Container(
                  child: Column(
                    children: [
                      SizedBox(height: 30),
                      Container(
                        width: 500,
                        height: 57,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Color.fromARGB(255, 160, 104, 57),
                        ),
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: Center(
                          child: TextField(
                            textAlign: TextAlign.center,
                            obscureText: true,
                            style: TextStyle(color: Colors.white),
                            decoration: InputDecoration(
                              labelText: "Search coffee",
                              labelStyle: TextStyle(color: Colors.white),

                              prefixIcon: Icon(
                                Icons.person,
                                color: Colors.white,
                              ),

                              border: InputBorder.none,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 30),
                      Container(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "hi , naachi",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 32,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  "Turpis dui amet amet vel diam\n eget magna tellus.",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 16,
                                    // fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            Expanded(child: SizedBox(width: 140)),
                            Container(
                              width: 56,
                              height: 56,
                              child: Image.asset(
                                'assets/imags/profile.png',
                                fit: BoxFit.cover,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                child: Container(
                  height: 250,
                  width: double.infinity,
                  child: Stack(
                    children: [
                      Consumer<Control>(
                        builder: (context, val, child) {
                          return val.banner == null
                              ? CircularProgressIndicator()
                              : Positioned(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 80,
                                      vertical: 25,
                                    ),
                                    child: Container(
                                      height: 390,
                                      width: 300,
                                      child: Image.network(
                                        getImageUrl(
                                          "${val.baseUrl}/${val.banner['data'][0]['image']}",
                                        ),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                );
                        },
                      ),
                      Positioned(
                        top: 40,
                        left: 110,
                        child: Container(
                          width: 73,
                          height: 29,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: const Color.fromARGB(255, 200, 153, 115),
                          ),
                          child: Center(
                            child: Text(
                              "promo",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        top: 50,
                        left: 80,
                        child: Container(
                          margin: EdgeInsets.only(left: 40, top: 80),
                          child: Text(
                            "Buy one get one\n            free",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                height: 240,
                width: double.infinity,
                color: const Color.fromARGB(255, 200, 153, 115),
              ),
              Consumer<Control>(
                builder: (context, val, child) {
                  return val.catogery == null
                      ? SizedBox()
                      : Container(
                          child: ListView.builder(
                            itemCount: val.catogery['data'].length,
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (context, i) {
                              return Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  "${val.catogery['data'][i]['name']} ",
                                  style: TextStyle(fontSize: 16),
                                ),
                              );
                            },
                          ),
                          height: 50,
                        );
                },
              ),
              Consumer<Control>(
                builder: (context, val, child) {
                  return GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                    ),
                    itemBuilder: (context, i) {
                      return buildCoffeeCard(
                        image: getImageUrl(
                          '${val.baseUrl}/${val.prodects['data'][i]['image']}',),
                        title: '${val.prodects['data'][i]['name']}',
                        subtitle: '${val.prodects['data'][i]['description']}',
                        price: '\$ ${val.prodects['data'][i]['price']}',
                        pagePath: 'detail',
                      );
                    },
                    itemCount: val.prodects['data'].length,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                  );
                },
              ),
              // SizedBox(
              //   height: 230,
              //   child: ListView(
              //     scrollDirection: Axis.horizontal,
              //     padding: const EdgeInsets.only(left: 24, right: 24),
              //     children: [
              //       buildCoffeeCard(
              //         image: 'assets/imags/coffeeblock.png',
              //         title: 'Cappucino',
              //         subtitle: 'with Oat Milk',
              //         price: '\$3.90',
              //         pagePath: 'detail',
              //       ),
              //       const SizedBox(width: 16),
              //       buildCoffeeCard(
              //         image: 'assets/imags/Rectangle.png',
              //         title: 'Latte',
              //         subtitle: 'Sweet and smooth',
              //         price: '\$4.00',
              //         pagePath: 'detail2',
              //       ),
              //     ],
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
