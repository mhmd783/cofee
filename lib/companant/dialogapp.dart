import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test1/prov/prov.dart';

class Dialogapp {
  dialogCheck(BuildContext context, {required VoidCallback onpresed}) {
    return showDialog(
      context: context,
      builder: (context) {
        return Consumer<Control>(
          builder: (context, val, child) {
            return val.check == null
                ? Center(child: CircularProgressIndicator())
                : AlertDialog(
                    title: Icon(
                      val.check['status'] == true
                          ? Icons.check_circle
                          : Icons.error,
                      color: val.check['status'] == true
                          ? Colors.green
                          : Colors.red,
                      size: 50,
                    ),
                    content: Text(
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      "${val.check['message']} ",
                    ),
                    actions: [
                      InkWell(
                        onTap: () {
                          if (val.check['status'] == true) {
                            onpresed();
                          } else {
                            Navigator.of(context).pop();
                          }
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 30,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.blue,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            "ok",
                            style: TextStyle(color: Colors.white, fontSize: 20),
                          ),
                        ),
                      ),
                    ],
                  );
          },
        );
      },
    );
  }
}
