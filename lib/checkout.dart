import 'package:flutter/material.dart';
import 'package:provider/provider.dart%20';
import 'package:test1/model/cart.dart';

// import './model/item.dart';

class Checkout extends StatefulWidget {
  const Checkout({Key? key}) : super(key: key);

  @override
  State<Checkout> createState() => _checkout();
}

class _checkout extends State<Checkout> {
  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(
        title: Text('Checkout'),
        backgroundColor: Colors.blueAccent,
      ),
      body:Consumer<cart>(builder: (context , cart , child){
        return ListView.builder(
        itemCount:cart.basketitems.length ,
        itemBuilder: (context, i){
        return Card(
          child: ListTile(title: Text("${cart.basketitems[i].name}"),trailing: IconButton(
            icon: Icon(Icons.remove),
            onPressed: () {
              cart.remove(cart.basketitems[i]); 
            },
          )),
        );
      });
      }
    ));
  }
}

