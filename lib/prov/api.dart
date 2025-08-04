import 'dart:convert';

import 'package:http/http.dart' as http;

class Api {
  Future postApi1(String url, Object body) async {
    Uri uri = Uri.parse(url);
    var response = await http.post(uri, body: body);
    var responseBody = null;
    if (response != null) {
      responseBody = jsonDecode(response.body);
      // if (responseBody['status'] == false) {
      //   responseBody = {"status": false, "message": "هناك خطاء"};

      // }

      return responseBody;
    }
  }

  Future getApi1(String url, String token) async {
    Uri uri = Uri.parse(url);

    try {
      var response = await http.get(
        uri,
        headers: {"authorization": token, "Accept": "application/json"},
      );
      var responsBody = jsonDecode(response.body);
      if (response.statusCode == 200) {
        return responsBody;
      } else {
        return {"status": false, "message": "هناك خطاء"};
      }
    } catch (e) {
      print("error: $e");
    }
  }


  
}
