// import 'package:child_safety/Auth_pages/Login.dart';
// import 'package:child_safety/Auth_pages/Phone_Auth/Getphono.dart';
// import 'package:child_safety/Auth_pages/Phone_Auth/verifyOTP.dart.dart';
// import 'package:child_safety/app/home/features/Alrets/alert.dart';
// import 'package:child_safety/app/home/features/add_details/child_detail_add.dart';
// import 'package:child_safety/Auth_pages/createnew.dart';
// import 'package:child_safety/app/home/features/view_details/detailsVeiw.dart';
// import 'package:child_safety/app/home/homescreen/homescreen.dart';
// import 'package:child_safety/opening_screen/splachscreen.dart';
// import 'package:child_safety/opening_screen/welcome_screen.dart';
// import 'package:your_app_name/ble_scanner_page.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:secure_steps/Auth_pages/Login.dart';
import 'package:secure_steps/Auth_pages/Phone_Auth/Getphono.dart';
import 'package:secure_steps/Auth_pages/Phone_Auth/verifyOTP.dart.dart';
import 'package:secure_steps/Auth_pages/createnew.dart';
import 'package:secure_steps/app/home/features/Alrets/alert.dart';
import 'package:secure_steps/app/home/features/add_details/child_detail_add.dart';
import 'package:secure_steps/app/home/features/view_details/detailsVeiw.dart';
import 'package:secure_steps/app/home/homescreen/homescreen.dart';
import 'package:secure_steps/app/saferange/sent_details.dart';
import 'package:secure_steps/opening_screen/splachscreen.dart';
import 'package:secure_steps/opening_screen/welcome_screen.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const Myapp());
}

class Myapp extends StatefulWidget {
  const Myapp({super.key});

  @override
  State<Myapp> createState() => _MyappState();
}

class _MyappState extends State<Myapp> {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/splashscreen',
      getPages: [
        GetPage(
            name: '/splashscreen',
            page: () => Splachscreen(),
            transition: Transition.cupertino),
        GetPage(name: '/welcomepage', page: () => WelcomeHomepage()),
        GetPage(name: '/signin', page: () => SignIn()),
        GetPage(name: '/newaccount', page: () => CreateAccount()),
        GetPage(name: '/homepage', page: () => HomeScreen1()),
        GetPage(name: '/add_details', page: () => ChildAdd()),
        GetPage(name: '/viewDetails', page: () => detailsveiw()),
        GetPage(name: '/alert', page: () => Alert()),
        GetPage(name: '/phonepage', page: () => PhoneAuth()),
        GetPage(name:'/safe_range',page:()=>BLEScannerPage()),
        GetPage(
          name: '/phoneNUM',
          page: () => GetphoNum(),

        ),
        
      ],
    );
  }
}
