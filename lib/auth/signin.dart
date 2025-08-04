import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test1/companant/dialogapp.dart';
import 'package:test1/prov/prov.dart';

class Signin extends StatefulWidget {
  const Signin({super.key});

  @override
  State<Signin> createState() => _signin();
}

class _signin extends State<Signin> {
  Dialogapp dialogapp = new Dialogapp();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Colors.black,
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/imags/sigin.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 322,
              height: 57,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Color.fromARGB(255, 160, 104, 57),
              ),
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Center(
                child: Consumer<Control>(
                  builder: (context, val, child) {
                    return TextField(
                      controller: val.userNamesignin,

                      textAlign: TextAlign.start,
                      style: TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        labelText: "Enter username",
                        labelStyle: TextStyle(color: Colors.white),

                        prefixIcon: Icon(Icons.person, color: Colors.white),

                        border: InputBorder.none,
                      ),
                    );
                  },
                ),
              ),
            ),
            SizedBox(height: 20),
            Container(
              width: 322,
              height: 57,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Color.fromARGB(255, 160, 104, 57),
              ),
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Center(
                child: Consumer<Control>(
                  builder: (context, val, child) {
                    return TextField(
                      controller: val.passwordsignin,
                      textAlign: TextAlign.start,
                      obscureText: val.isHidden,
                      style: TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        labelText: "Enter Password",
                        labelStyle: TextStyle(color: Colors.white),

                        prefixIcon: Icon(Icons.lock, color: Colors.white),
                        suffixIcon: IconButton(
                          onPressed: () {
                            val.hidenPass();
                          },
                          icon: Icon(
                            val.isHidden
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: Colors.white,
                          ),
                        ),
                        border: InputBorder.none,
                      ),
                    );
                  },
                ),
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.only(left: 250),
              child: Text(
                "Forgot Password?",
                style: TextStyle(color: Colors.white),
              ),
            ),
            SizedBox(height: 100),

            Consumer<Control>(
              builder: (context, val, child) {
                return InkWell(
                  onTap: () {
                    val.changemes();
                    // Navigator.of(context).pushNamed("home");
                    val.signIn();
                    dialogapp.dialogCheck(
                      context,
                      onpresed: () {
                        Navigator.of(context).pushNamed("home");
                      },
                    );
                  },
                  child: Stack(
                    children: [
                      Container(
                        width: 240,
                        height: 50,
                        decoration: BoxDecoration(
                          // color: const Color.fromARGB(255, 231, 160, 37),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Stack(
                          children: [
                            Positioned(
                              child: Container(
                                width: 153,
                                height: 54,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: const Color.fromARGB(
                                    255,
                                    231,
                                    160,
                                    37,
                                  ),
                                  border: Border.all(
                                    color: Colors.white,
                                    width: 2,
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    "Sign In",
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              right: 70,
                              // top: 7,
                              child: Container(
                                height: 80,
                                // color: Colors.black38,
                                child: Stack(
                                  children: [
                                    Positioned(
                                      top: 5,
                                      child: Container(
                                        width: 39,
                                        height: 39,

                                        decoration: BoxDecoration(
                                          color: const Color.fromARGB(
                                            255,
                                            160,
                                            104,
                                            57,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            15,
                                          ),
                                          border: Border.all(
                                            color: Colors.white,
                                            width: 2,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      // left: 5,
                                      // bottom: 10,
                                      child: Container(
                                        width: 40,
                                        height: 40,

                                        child: Image.asset(
                                          'assets/imags/Coffee.png',
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            Consumer<Control>(
              builder: (context, val, child) {
                return Text(
                  "${val.mes}",
                  style: TextStyle(color: Colors.white, fontSize: 23),
                );
              },
            ),
            SizedBox(height: 100),
            Row(
              children: [
                Container(
                  margin: EdgeInsets.only(left: 100),
                  child: Text(
                    "not regesterd",
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                ),
                SizedBox(width: 20),

                Icon(Icons.arrow_forward, color: Colors.white, size: 40),

                InkWell(
                  onTap: () {
                    Navigator.of(context).pushNamed("signup");
                  },
                  child: Container(
                    width: 100,
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: const Color.fromARGB(255, 104, 57, 1),
                    ),
                    child: Center(
                      child: Text(
                        "Sign Up",
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
