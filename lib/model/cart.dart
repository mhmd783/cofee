import 'package:flutter/material.dart';
import 'item.dart';
class cart with ChangeNotifier {
  List<Item> _items = [];
  double _Price = 0.0;
  void add(Item item){
    _items.add(item);
    _Price += item.price;
    notifyListeners();
  }
  void remove(Item item){
    _items.remove(item);
    _Price -= item.price;
    notifyListeners();
  }
  int get count {
    return _items.length;
  }
  double get totalPrice {
    return _Price;
  }
  List<Item> get basketitems {
    return _items;
  }
}