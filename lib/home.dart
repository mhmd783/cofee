import 'package:flutter/material.dart';
import 'package:provider/provider.dart%20';
import 'package:test1/checkout.dart';
import 'package:test1/model/cart.dart';
// import 'package:test1/model/crat.dart';
// import 'package:provider/provider.dart ';
import './model/item.dart';

class Home extends StatefulWidget {
  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<Item> items = [
    Item(name: 'Item 1', price: 10.0),
    Item(name: 'Item 2', price: 20.0),
    Item(name: 'Item 3', price: 30.0),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blueAccent, title: Text('Home Page'),
      actions: [
        Row(children: [
          IconButton(
          icon: Icon(Icons.shopping_cart),
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (context) {
                return Checkout();
              }),
            );
          },
        ),
        Padding(
          padding: const EdgeInsets.only(right: 8.0),
          child: Consumer<cart>(builder:(context,cart,child ){
            return Text("${cart.totalPrice} items");
          })
        )
        ],)
        
      ],
      ),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, i) {
          return Card(child: Consumer<cart>(builder:(context, cart, child){
            return ListTile(title: Text("${items[i].name}"),
          trailing: IconButton(icon: Icon(Icons.add), onPressed: () {
            cart.add(items[i]);
          },
          ));
          })
          );
        },
      ),
    );
  }
}
