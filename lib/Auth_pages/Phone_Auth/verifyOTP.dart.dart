import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';

class GetphoNum extends StatefulWidget {
  const GetphoNum({super.key});

  @override
  State<GetphoNum> createState() => _GetphoNumState();
}

class _GetphoNumState extends State<GetphoNum> {
  var otp;
  @override
  Widget build(BuildContext context) {
    var siz = MediaQuery.of(context).size;
    var h = siz.height;
    // var w = siz.width;
    return Scaffold(
        appBar: AppBar(
          title: Text("OTP Verification"),
          backgroundColor: const Color.fromARGB(255, 255, 174, 24),
          centerTitle: true,
        ),
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  height: h * 0.18,
                ),
                Image(
                    image: NetworkImage(
                        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQuXO2va5yBdrRWxrwMXK8ytIErRGZ1o1MSfA&s")),
                SizedBox(
                  height: h * 0.05,
                ),
                SizedBox(
                  height: h * 0.08,
                  child: Text("Enter OTP"),
                ),
                OtpTextField(
                  numberOfFields: 6,
                  textStyle: TextStyle(color: Colors.white),
                  filled: true,
                  fillColor: Colors.black,
                  borderColor: Colors.black,
                  onSubmit: (code) {
                    setState(() {
                      otp = code;
                      print(otp);
                    });
                  },
                ),
                // button to verify
                 SizedBox(height: h*0.04,),
                ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15),side: BorderSide(color:Colors.black)),
                      backgroundColor: Colors.white
                    ),
                    child: Text(
                      "Verify",
                      style: TextStyle(color: Colors.black,fontSize: 15),
                    ))
              ],
            ),
          ),
        ));
  }
}
