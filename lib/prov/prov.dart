import 'package:flutter/material.dart';
import 'package:test1/prov/api.dart';

class Control extends ChangeNotifier {
  String mes = "success";
  Api api = new Api();
  String baseUrl =
      "https://lightcoral-giraffe-475787.hostingersite.com/Coffee-Shop/public";
  changemes() {
    mes = "error";
    notifyListeners();
  }

  var check;

  TextEditingController userName = new TextEditingController();
  TextEditingController password = new TextEditingController();
  TextEditingController email = new TextEditingController();
  var regist = null;
  Future register() async {
    check = null;
    Object body = {
      "username": userName.text,
      "email": email.text,
      "password": password.text,
      "password_confirmation": password.text,
    };

    regist = await api.postApi1("$baseUrl/api/register", body);
    check = regist;
    print("regist: $regist");
    notifyListeners();
  }

  bool isHidden = true;
  hidenPass() {
    isHidden = !isHidden;

    notifyListeners();
  }

  TextEditingController passwordsignin = new TextEditingController();
  TextEditingController userNamesignin = new TextEditingController();
  var signin = null;
  String token = "";
  Future signIn() async {
    check = null;
    Object body = {
      "username": userNamesignin.text,
      "password": passwordsignin.text,
    };
    signin = await api.postApi1("$baseUrl/api/login", body);
    print("signin: $signin");
    check = signin;
    if (signin != null) {
      if (signin['status'] == true) {
        token = "Bearer ${signin['data']['token']}";
        print("token: $token");
        // Save token to secure storage or shared preferences if needed
      } else {
        token = "";
      }
    }
    notifyListeners();
  }

  var banner = null;
  Future Banner() async {
    banner = await api.getApi1("$baseUrl/api/banners", token);
    print("banner: $banner");
    notifyListeners();
  }

  var catogery = null;
  Future Catogery() async {
    catogery = await api.getApi1("$baseUrl/api/categories", token);
    print("catogery: $catogery");
    Prodects(catogery['data'][1]['name']);
    notifyListeners();
  }

  var prodects = null;
  Future Prodects(String name) async {
    prodects = await api.getApi1("$baseUrl/api/products", token);
    print("prodects: $prodects");
    notifyListeners();
  }
}
