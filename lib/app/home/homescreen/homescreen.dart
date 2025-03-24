// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class homescreen1 extends StatefulWidget {
//   const homescreen1({super.key});

//   @override
//   State<homescreen1> createState() => _homescreen1State();
// }

// class _homescreen1State extends State<homescreen1> {
//   @override
//   Widget build(BuildContext context) {
//     var siz = MediaQuery.of(context).size;
//     var h = siz.height;
//     var w = siz.width;
//     return Scaffold(
//       // backgroundColor: Color.fromARGB(255, 255, 174, 24),
//       // backgroundColor: Color(0xFFFFE0B2),
//       // backgroundColor: Color(0xFFE3F2FD),
//       backgroundColor: Colors.white,
//       drawer: Drawer(
//         backgroundColor: Colors.white.withOpacity(0.5),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.end,
//           children: [
//             OutlinedButton(
//                 style: OutlinedButton.styleFrom(
//                     side: BorderSide(width: 2),
//                     backgroundColor: Colors.black,
//                     elevation: 2),
//                 onPressed: () {
//                   Get.toNamed('/welcomepage');
//                 },
//                 child: Text(
//                   "Log out",
//                   style: TextStyle(
//                       fontSize: 15,
//                       fontWeight: FontWeight.w600,
//                       color: Colors.white),
//                 ))
//           ],
//         ),
//       ),

//       appBar: AppBar(
//         elevation: 1,
//         centerTitle: true,
//          backgroundColor: Color.fromARGB(255, 255, 174, 24),
//        // backgroundColor: Colors.white,
//         title: Text("Child safety"),
//       ),
//       body: Container(
//         margin: EdgeInsets.all(20),
//         width: double.infinity,
//         decoration: BoxDecoration(
//             color: Color.fromARGB(255, 255, 174, 24),
//             borderRadius: BorderRadius.only(
//                 topLeft: Radius.circular(30), topRight: Radius.circular(30),
//                 bottomLeft: Radius.circular(30),bottomRight: Radius.circular(30))),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             Container(
//               width: w * 0.45,
//               height: h * 0.15,
//               decoration: BoxDecoration(
//                   color: Colors.white,
//                   boxShadow: [
//                     BoxShadow(
//                         offset: Offset(0, 0),
//                         spreadRadius: 1,
//                         blurRadius: 0.5,
//                         color: Colors.blue),
//                   ],
//                   borderRadius: BorderRadius.circular(30)),
//               child: Stack(
//                 children: [
//                   Positioned(
//                     right: 50,
//                     top: 15,
//                     child: Text(
//                       "Add Child",
//                       style: TextStyle(
//                           color: Colors.blueAccent,
//                           fontSize: 20,
//                           fontWeight: FontWeight.w500),
//                     ),
//                   ),
//                   Positioned(
//                       top: 50,
//                       right: 78,
//                       child: GestureDetector(
//                         onTap: () {
//                           Get.toNamed('/add_details');
//                         },
//                         child: Icon(Icons.add_circle_outline_rounded,
//                             color: Colors.green, size: 30),
//                       ))
//                 ],
//               ),
//             ),
//             SizedBox(
//               height: h * 0.1,
//             ),
//             Container(
//               width: w * 0.45,
//               height: h * 0.15,
//               decoration: BoxDecoration(
//                   color: Colors.white,
//                   boxShadow: [
//                     BoxShadow(
//                         offset: Offset(0, 0),
//                         spreadRadius: 1,
//                         blurRadius: 0.5,
//                         color: Colors.blue),
//                   ],
//                   borderRadius: BorderRadius.circular(30)),
//               child: Stack(
//                 children: [
//                   Positioned(
//                     right: 35,
//                     top: 15,
//                     child: Text(
//                       "Veiw Details",
//                       style: TextStyle(
//                           color: Colors.blueAccent,
//                           fontSize: 20,
//                           fontWeight: FontWeight.w500),
//                     ),
//                   ),
//                   Positioned(
//                       top: 50,
//                       right: 75,
//                       child: GestureDetector(
//                         onTap: () {
//                           Get.toNamed('/viewDetails');
//                         },
//                         child: Icon(Icons.remove_red_eye_sharp,
//                             color: Colors.green, size: 30),
//                       )),
//                 ],
//               ),
//             ),
//             SizedBox(
//               height: h * 0.1,
//             ),
//             Container(
//               width: w * 0.45,
//               height: h * 0.15,
//               decoration: BoxDecoration(
//                   color: Colors.white,
//                   boxShadow: [
//                     BoxShadow(
//                         offset: Offset(0, 0),
//                         spreadRadius: 1,
//                         blurRadius: 0.5,
//                         color: Colors.blue),
//                   ],
//                   borderRadius: BorderRadius.circular(30)),
//               child: Stack(
//                 children: [
//                   Positioned(
//                     right: 63,
//                     top: 15,
//                     child: Text(
//                       "Alerts",
//                       style: TextStyle(
//                           color: Colors.blueAccent,
//                           fontSize: 20,
//                           fontWeight: FontWeight.w500),
//                     ),
//                   ),
//                   Positioned(
//                       top: 50,
//                       right: 75,
//                       child: GestureDetector(
//                         onTap: () {
//                           Get.toNamed('/alert');
//                         },
//                         child: Icon(Icons.notification_add_rounded,
//                             color: Colors.red, size: 30),
//                       )),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
  

  import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen1 extends StatefulWidget {
  const HomeScreen1({super.key});

  @override
  State<HomeScreen1> createState() => _HomeScreen1State();
}

class _HomeScreen1State extends State<HomeScreen1> {
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    var height = size.height;
    var width = size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      drawer: Drawer(
        backgroundColor: Colors.white,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: BorderSide(width: 2, color: Colors.orange[800]!),
                  backgroundColor: Colors.orange[800],
                  elevation: 5,
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                onPressed: () {
                  Get.toNamed('/welcomepage');
                },
                child: Text(
                  "Log out",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: Colors.orange[800],
        title: Text(
          "Child Safety",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
      ),
      body: Container(
        margin: EdgeInsets.all(20),
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.orange[50],
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 5,
              blurRadius: 10,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _buildActionCard(
              context,
              "Add Child",
              Icons.add_circle_outline_rounded,
              Colors.green,
              () {
                Get.toNamed('/add_details');
              },
            ),
            SizedBox(height: height * 0.05),
            _buildActionCard(
              context,
              "View Details",
              Icons.remove_red_eye_sharp,
              Colors.blue,
              () {
                Get.toNamed('/viewDetails');
              },
            ),
            SizedBox(height: height * 0.05),
            _buildActionCard(
              context,
              "Alerts",
              Icons.notification_add_rounded,
              Colors.red,
              () {
                Get.toNamed('/alert');
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionCard(BuildContext context, String title, IconData icon, Color iconColor, VoidCallback onTap) {
    var width = MediaQuery.of(context).size.width;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width * 0.45,
        height: 120,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 2,
              blurRadius: 5,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 40,
              color: iconColor,
            ),
            SizedBox(height: 10),
            Text(
              title,
              style: TextStyle(
                color: Colors.orange[800],
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}