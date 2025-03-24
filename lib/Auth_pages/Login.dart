import 'dart:convert';

// import 'package:child_safety/Code_Logics/Auth_model/Login_with.dart'; // Commented out as the file does not exist
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  var url1 =
      "https://imgs.search.brave.com/lQT2owEfy2yxCwUUF4C1iQwnxUJrHenpx89hdzB1k-Y/rs:fit:500:0:0:0/g:ce/aHR0cHM6Ly9yZWdp/c3RyeS5ucG1taXJy/b3IuY29tL0Bsb2Jl/aHViL2ljb25zLXN0/YXRpYy1wbmcvbGF0/ZXN0L2ZpbGVzL2Rh/cmsvZ29vZ2xlLWNv/bG9yLnBuZw";
  var url2 =
      "https://imgs.search.brave.com/_ZXVeCXXBsGPbJeTBgVpe59RA75vprfGnhu7cP81NoM/rs:fit:500:0:0:0/g:ce/aHR0cHM6Ly9mcmVl/cG5nbG9nby5jb20v/aW1hZ2VzL2FsbF9p/bWcvZmFjZWJvb2st/bG9nby5wbmc";

  final emailcontroller = TextEditingController();
  final passcontroller = TextEditingController();
 

  Future<void> asigncontroll() async {
    var email = emailcontroller.text.trim();
    var pass = passcontroller.text.trim();
    var data = await http.post(
        Uri.parse(
            "https://identitytoolkit.googleapis.com/v1/accounts:signInWithPassword?key=AIzaSyA9g38u6p5d4qH4t5g7p0b7m9hVWraZHso"),
        body: jsonEncode({
          'email': email,
          'password': pass,
          'returnSecureToken': true,
        }));
    // Map<String, dynamic> response = jsonDecode(data.body);
    
     Map<String, dynamic> response = jsonDecode(data.body);
     print(response);
    if (data.statusCode == 200) {
      Get.showSnackbar(GetSnackBar(
        duration: Duration(seconds: 2),
        margin: EdgeInsets.all(30),
        padding: EdgeInsets.all(30),
        backgroundColor: Colors.green,
        borderColor: Colors.green,
        borderRadius: 30,
        borderWidth: 5,
        // borderRadius: BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
        message: "Successfully Login completed ",
        title: "Login ✔️ ",
      ),
      );
      await Future.delayed(Duration(seconds: 3));
      Get.toNamed('/homepage');
    }
    else if(data.statusCode==400) {
      var msg=response["error"]["message"] ;
      Get.showSnackbar(GetSnackBar(
        borderRadius: 30,
        backgroundColor: Colors.red,
        borderColor: Colors.red,
        borderWidth:5,
        duration: Duration(seconds: 3),
        margin: EdgeInsets.all(30),
        padding: EdgeInsets.all(30),
        message: " $msg ",
        title: "Login Failed ",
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
                padding: const EdgeInsets.only(top: 20, right: 20, left: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                        onTap: () {
                          Get.toNamed('/welcomepage');
                        },
                        child: Icon(Icons.arrow_back)),
                    // GestureDetector(
                    //   onTap: () {},
                    //   child: Text(
                    //     "Sign Up",
                    //     style: TextStyle(color: Colors.black, fontSize: 18),
                    //   ),
                    // ),
                    ElevatedButton(
                      onPressed: () {
                        Get.toNamed('/newaccount');
                      },
                      style: ElevatedButton.styleFrom(
                          minimumSize: Size(10, 30),
                          backgroundColor: Colors.white,
                          elevation: 1,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20))),
                      child: Text(
                        "Create",
                        style: TextStyle(
                            color: Colors.black, fontWeight: FontWeight.w600),
                      ),
                    )
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 30, right: 0),
                child: Text(
                  "Login",
                  style: TextStyle(
                      color: Colors.black,
                      fontSize: 27,
                      fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(
                height: 40,
              ),
              Container(
                  width: double.infinity,
                  height: h * 0.75857,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(43),
                          topRight: Radius.circular(43))),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        SizedBox(
                          height: 30,
                        ),
                        inputTextfeild(w, h, "UserEmail",
                            emailcontroller,false), // textfeild for username
                        SizedBox(
                          height: 15,
                        ),
                        inputTextfeild(w, h, "Password",
                            passcontroller,true), // textfeild for password
                        SizedBox(
                          height: 15,
                        ),
                        // Text with gesture detector for forgot password
                        Padding(
                          padding: const EdgeInsets.only(left: 200),
                          child: GestureDetector(
                              onTap: () {},
                              child: Text(
                                "Forgot Password?",
                                style: TextStyle(
                                    color: Colors.black, fontSize: 13),
                              )),
                        ),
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
                              minimumSize: Size(w * 0.8, h * 0.079),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              elevation: 3),
                          child: Text(
                            "Login",
                            style: TextStyle(color: Colors.white, fontSize: 15),
                          ),
                        ),
                        SizedBox(
                          height: 30,
                        ),
                        // Container with row for social media icons
                        SingleChildScrollView(
                            child: SizedBox(
                                width: w * 0.8,
                                height: h * 0.9,
                                child: Column(
                                  children: [
                                    listtile_fun(url1, "Google"),
                                    SizedBox(
                                      height: 10,
                                    ),
                                    listtile_fun(url2, "facebook"),
                                    SizedBox(
                                      height: 10,
                                    ),
                                  ],
                                )))
                      ],
                    ),
                  )),
            ],
          ),
        ));
  }

  Card listtile_fun(url1, txt) {
    return Card(
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: Colors.black)),
      child: GestureDetector(
        onTap: () { 
        // LoginWith().Triger();
        },
        child: ListTile(
          leading: Image(width: 40, height: 40, image: NetworkImage(url1)),
          title: Text(
            "Sign In with $txt",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          trailing: Icon(Icons.arrow_forward),
        ),
      ),
    );
  }

  Padding inputTextfeild(double w, double h, txt, contler,t) {
    return Padding(
      padding: const EdgeInsets.only(top: 0),
      child: SizedBox(
        width: w * 0.8,
        height: h * 0.09,
        child: Padding(
          padding: const EdgeInsets.all(0),
          child: TextField(
            obscureText: t,
            controller: contler,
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
