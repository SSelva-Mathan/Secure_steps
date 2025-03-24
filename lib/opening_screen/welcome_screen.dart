import 'package:flutter/material.dart';
import 'package:get/get.dart';



class WelcomeHomepage extends StatefulWidget {
  const WelcomeHomepage({super.key});

  @override
  State<WelcomeHomepage> createState() => _WelcomeHomepageState();
}

class _WelcomeHomepageState extends State<WelcomeHomepage> {
  // String url =
  //     "https://img.freepik.com/free-vector/vintage-coffee-house-vector-logo-design_47987-24738.jpg?ga=GA1.1.1783618029.1739388843&semt=ais_hybrid";
  String url_img =
      "https://ouch-cdn2.icons8.com/szWIN3W1TgKxx_pN8BVeeW4JwJH_OFtB-NyQ24iHz2E/rs:fit:368:368/extend:false/wm:1:re:0:0:0.8/wmid:ouch2/czM6Ly9pY29uczgu/b3VjaC1wcm9kLmFz/c2V0cy9zdmcvNjAz/LzJkM2E4NWJhLWUx/OTEtNDBhMy1hMzg1/LTI1NjcxMTE5MDg5/OC5zdmc.png";
  @override
  Widget build(BuildContext context) {
    var siz = MediaQuery.of(context).size;
    var h = siz.height;
    var w = siz.width;
    return Scaffold(
        // created a column for hold the logo , welcome
        body: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Container 1 for logo
        // Container(
        //     width: w * 1,
        //     height: h * 0.6,
        //     decoration: BoxDecoration(color: Colors.white),
        //     child: Center(
        //       child: Image(
        //         image: NetworkImage(url),
        //         width: w * 0.7,
        //         height: h * 0.5,
        //       ),
        //     )),
        // Container 2 for welcome
        Container(
          margin: EdgeInsets.symmetric(horizontal: 30),
          width: w * 1,
          height: h * 0.75,
          decoration: BoxDecoration(
              color: const Color.fromARGB(255, 255, 174, 24),
              borderRadius: BorderRadius.circular(30)),
          // created column to hold info text , and row - to hold signIn , SignUp buttons
          child: Column(
            children: [
              // widget1 as Text
              Padding(
                padding: const EdgeInsets.only(top: 15),
                child: Text(
                  "Welcome",
                  style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.values[7],
                      color: Colors.black),
                ),
              ),
              SizedBox(height: h * 0.01),
              // image
              Container(
                width: w * 0.7,
                height: h * 0.4,
                decoration: BoxDecoration(
                    image: DecorationImage(image: NetworkImage(url_img))),
              ),
              SizedBox(height: h * 0.02),
              SizedBox(
                width: w * 0.8,
                child: Text(
                    textAlign: TextAlign.center,
                    """ Sign in to monitor your child’s real-time location, receive instant alerts, and ensure their safety—all in one secure app""",
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        fontStyle: FontStyle.italic,
                        color: Colors.black)),
              ),
              SizedBox(
                height: 30,
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      Get.toNamed('/signin');
                    },
                    style: ElevatedButton.styleFrom(
                        elevation: 7,
                        shadowColor: Colors.black,
                        backgroundColor: Colors.black,
                        minimumSize: Size(150, 50)),
                    child: Text(
                      "Login",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Get.toNamed('/newaccount');
                    },
                    style: ElevatedButton.styleFrom(
                        elevation: 7,
                        shadowColor: Colors.black,
                        backgroundColor: Colors.white,
                        minimumSize: Size(120, 50)),
                    child: Text(
                      "Create Account",
                      style: TextStyle(color: Colors.black),
                    ),
                  )
                ],
              )
            ],
          ),
        )
      ],
    ));
  }
}
