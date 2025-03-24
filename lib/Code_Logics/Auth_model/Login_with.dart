// import 'package:flutter/material.dart';
// import 'package:google_sign_in/google_sign_in.dart';
// import 'package:http/http.dart' as http;
// import 'package:get/get.dart';
// import 'dart:convert';

// // Web API key
// // AIzaSyA9g38u6p5d4qH4t5g7p0b7m9hVWraZHso

// class LoginWith {
//   Future<String?> GoogleSignWith() async {
//     final GoogleSignIn googlesignin = GoogleSignIn(

//       clientId: "738347300585-0shm2urgqovd5h08mb28bd17o1k95cms.apps.googleusercontent.com", 
//     );
//     final GoogleSignInAccount? googleuser = await googlesignin.signIn();

  
//     if (googleuser == null) {
//       return null;
//     }

//     final GoogleSignInAuthentication googleAuth =
//         await googleuser.authentication;
//     final String? token = googleAuth.idToken;
//     return token;
//   }
  
//   Future<void> Firebase_Auth_token(String token) async {
//     final String url =
//         "https://identitytoolkit.googleapis.com/v1/accounts:signInWithIdp?key=AIzaSyA9g38u6p5d4qH4t5g7p0b7m9hVWraZHso";

//     final data = await http.post(Uri.parse(url),
//         body: jsonEncode({
//           'requestUri': 'http://localhost',
//           'postBody': 'id_token=$token&providerId=google.com',
//           'returnSecureToken': true,
//         }));
    
//     Map res = jsonDecode(data.body);
//     if (data.statusCode == 200 ) {
//       // final content = Text('Sign in failed');
//       Get.showSnackbar(GetSnackBar(
//         duration: Duration(seconds: 2),
//         backgroundColor: Colors.white,
//         titleText: Text(
//           "Sucessful Login!",
//           style: TextStyle(
//               color: Colors.red, fontSize: 30, fontWeight: FontWeight.bold),
//         ),
//         messageText: Text(
//           "Welcome ${res['displayName']}",
//           style: TextStyle(
//               color: Colors.red.withOpacity(0.5),
//               fontSize: 25,
//               fontWeight: FontWeight.bold),
//         ),
//       ));
//     }
//     else if (data.statusCode==400){
//       Get.showSnackbar(GetSnackBar(
//         duration: Duration(seconds: 2),
//         backgroundColor: Colors.white,
//         titleText: Text(
//           "Failed Login!",
//           style: TextStyle(
//               color: Colors.red, fontSize: 30, fontWeight: FontWeight.bold),
//         ),
//         messageText: Text(
//           "Please try again",
//           style: TextStyle(
//               color: Colors.red.withOpacity(0.5),
//               fontSize: 25,
//               fontWeight: FontWeight.bold),
//         ),
//       ));
//     }
//   }

//   Future<void> Triger() async{
//     final  String? token = await GoogleSignWith();
//     // if(token == null){
//     //   return;
//     // }
//     if (token != null) {
//       await Firebase_Auth_token(token);
//     }
//   }
// }
