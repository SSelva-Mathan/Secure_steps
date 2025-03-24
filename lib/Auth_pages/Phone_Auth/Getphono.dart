import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class PhoneAuth extends StatefulWidget {
  const PhoneAuth({super.key});

  @override
  State<PhoneAuth> createState() => _PhoneAuthState();
}

class _PhoneAuthState extends State<PhoneAuth> {
  final TextEditingController phonenumcon = TextEditingController();
   
  Future<void> asign_Auth() async {
    String urll =
      "https://identitytoolkit.googleapis.com/v1/accounts:sendVerificationCode?key=AIzaSyA9g38u6p5d4qH4t5g7p0b7m9hVWraZHso";

   var phonenum = phonenumcon.text.trim();

    var data = await http.post(Uri.parse(urll), headers: {"Content-Type": "application/json"},body: jsonEncode({
      'phoneNumber':phonenum,
       'recaptchaToken':'AIzaSyA9g38u6p5d4qH4t5g7p0b7m9hVWraZHso'
    }));
    
    Map responce = jsonDecode(data.body);
    print(responce);
    print(data.statusCode);
    if (data.statusCode==200){
      Future.delayed(Duration(seconds: 3));
      Get.toNamed('/phoneNUM');

    }

     
  }

  @override
  Widget build(BuildContext context) {
    var siz = MediaQuery.of(context).size;
    var h = siz.height;
    var w = siz.width;
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text("Phone Authentication"),
          centerTitle: true,
          backgroundColor: const Color.fromARGB(255, 255, 174, 24),
        ),
        body: Center(
          child: ListView(children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: h * 0.2,
                ),
                Image(
                    image: NetworkImage(
                        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ5KpI3aeamTCXjw8vLGn2_0QRA0lNQsI8mlA&s")),
                SizedBox(
                  height: h * 0.02,
                ),
                SizedBox(
                  height: h * 0.05,
                  child: Text(
                    "Enter Phone Number",
                    style: TextStyle(
                        color: Colors.black, fontWeight: FontWeight.w700),
                  ),
                ),
                SizedBox(
                  width: w * 0.7,
                  height: h * 0.1,
                  child: TextField(
                    keyboardType: TextInputType.phone,
                    controller: phonenumcon,
                    decoration: InputDecoration(
                        hintText: "Phone number",
                        fillColor: Colors.grey.withOpacity(0.4),
                        filled: true,
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide:
                                BorderSide(color: Colors.blue, width: 3)),
                        enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide:
                                BorderSide(color: Colors.black, width: 2))),
                  ),
                ),
                ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15)),
                      backgroundColor: Colors.black,
                    ),
                    onPressed: () {
                      asign_Auth() ;
                    },
                    child: Text(
                      "Sent Code",
                      style: TextStyle(color: Colors.white),
                    ))
              ],
            ),
          ]),
        ));
  }
}
