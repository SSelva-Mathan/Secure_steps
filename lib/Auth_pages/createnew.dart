import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class CreateAccount extends StatefulWidget {
  const CreateAccount({super.key});

  @override
  State<CreateAccount> createState() => _CreateAccountState();
}

class _CreateAccountState extends State<CreateAccount> {
  final emailcontroller = TextEditingController();
  final passcontroller = TextEditingController();
  void asigncontroll() async {
    var email = emailcontroller.text;
    var pass = passcontroller.text;

    var data = await http.post(
        Uri.parse(
            "https://identitytoolkit.googleapis.com/v1/accounts:signUp?key=AIzaSyA9g38u6p5d4qH4t5g7p0b7m9hVWraZHso"),
        body: jsonEncode({
          'email': email,
          'password': pass,
          'returnSecureToken': true,
        }));
    //   print(data.body);
    // print(data.statusCode);
    Map<String, dynamic> response = jsonDecode(data.body);

    if (data.statusCode == 200) {
      Get.showSnackbar(GetSnackBar(
        duration: Duration(seconds: 3),
        margin: EdgeInsets.all(30),
        padding: EdgeInsets.all(30),
        backgroundColor: Colors.green,
        borderColor: Colors.green,
        borderRadius: 30,
        borderWidth: 5,
        // borderRadius: BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
        message: "Successfully SignIn completed ",
        title: "SignIn ✔️ ",
      ));
      await Future.delayed(Duration(seconds: 2));
      Get.toNamed('/homepage');
    } else if (data.statusCode == 400) {
      var msg = response["error"]["message"];
      Get.showSnackbar(GetSnackBar(
        borderRadius: 30,
        backgroundColor: Colors.red,
        borderColor: Colors.red,
        borderWidth: 5,
        duration: Duration(seconds: 3),
        margin: EdgeInsets.all(30),
        padding: EdgeInsets.all(30),
        message: "Already $msg ",
        title: "SignIn Failed ",
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    var siz = MediaQuery.of(context).size;
    var h = siz.height;
    var w = siz.width;

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 174, 24),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 22, right: 20, left: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                      onTap: () {
                        Get.toNamed('/welcomepage');
                      },
                      child: Icon(Icons.arrow_back)),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 20, right: 0),
              child: Text(
                "Create account",
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(
              height: 8,
            ),
            Container(
              width: double.infinity,
              height: h * 0.75857,
              margin: EdgeInsets.all(25),
              decoration: BoxDecoration(
                  color: Colors.white, borderRadius: BorderRadius.circular(43)),
              child: Column(
                children: [
                  SizedBox(
                    height: 30,
                  ),
                  // textfeild for username
                  inputtextfeild(w, h, "userEmail", emailcontroller,false),
                  SizedBox(
                    height: h * 0.02,
                  ),
                  // textfeild for password
                  inputtextfeild(w, h, "password", passcontroller,true),
                  SizedBox(
                    height: h * 0.02,
                  ),
                  //textfeild for conform password
                  inputtextfeild(w, h, "conform password", passcontroller,true),

                  SizedBox(
                    height: 30,
                  ),
                  // Elevated button for sign in
                  ElevatedButton(
                    onPressed: () {
                      asigncontroll();
                    },
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        minimumSize: Size(w * 0.75, h * 0.079),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        elevation: 3),
                    child: Text(
                      "Create",
                      style: TextStyle(color: Colors.white, fontSize: 15),
                    ),
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  Text("Or signup with ",textAlign: TextAlign.center,),
                  SizedBox(
                    height: 15,
                  ),
                  // container for signup with phone
                  TextButton(
                    // icon: Icon(Icons.phone_android_sharp),
                    // iconAlignment: IconAlignment.values[0],
                    onPressed: () {
                      Get.toNamed('/phonepage');
                    },
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        fixedSize: Size(w * 0.75, h * 0.079),
                        side: BorderSide(color: Colors.black, width: 2.5),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        elevation: 3),
                    
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.phone_android_rounded,size:25,),
                        SizedBox(width: w*0.03,),
                        Text(
                          "Phone Number",
                          style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.black),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 25,
                  ),
                  // Text for go to login

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Already have a accout?"),
                      SizedBox(
                        width: w * 0.007,
                      ),
                      GestureDetector(
                        onTap: () {
                          Get.toNamed('/signin');
                        },
                        child: Text(
                          "Login",
                          style: TextStyle(
                            color: Color.fromARGB(255, 255, 174, 24),
                          ),
                        ),
                      )
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Padding inputtextfeild(double w, double h, txt, controler,t) {
    return Padding(
      padding: const EdgeInsets.only(top: 0),
      child: SizedBox(
        width: w * 0.75,
        height: h * 0.09,
        child: Padding(
          padding: const EdgeInsets.all(0),
          child: TextField(
            obscureText: t,
            controller: controler,
            decoration: InputDecoration(
              hintText: txt,
              enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.white)),
              focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(color: Colors.white)),
              fillColor: Colors.grey[200],
              filled: true,
            ),
          ),
        ),
      ),
    );
  }
}
