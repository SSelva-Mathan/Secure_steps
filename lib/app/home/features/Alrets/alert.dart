// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class Alert extends StatefulWidget {
//   const Alert({super.key});

//   @override
//   State<Alert> createState() => _AlertState();
// }

// class _AlertState extends State<Alert> {
//   @override
//   Widget build(BuildContext context) {
//     var siz = MediaQuery.of(context).size;
//     var h = siz.height;
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Alerts"),
//         centerTitle: true,
//       ),
//       body: Column(
//         children: [
//           ElevatedButton(onPressed: (){
//             Get.toNamed('/safe_range');
//           }, child: Text("Safe Range")),
//           SizedBox(height: h*0.01,),
//           Card(
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(10), // ✅ Rounded corners
//               side: BorderSide(
//                   color: Colors.red, width: 2), // ✅ Border color & width
//             ),
//             child: ExpansionTile(
//               collapsedBackgroundColor: Colors.blue.withOpacity(0.2),
//               backgroundColor: Colors.green.withOpacity(0.9),
//               leading: CircleAvatar(
//                 radius: 25,
//                 child: Text(
//                   "child img",
//                   style: TextStyle(fontSize: 10, color: Colors.red),
//                 ),
//               ),
//               title: Text("Child Name 1"),
//               children: [
//                 Image.network(
//                     "https://imgs.search.brave.com/TFJAMGi61a1eo00H9fcX-BT2CgaFlbzJ76Rww9hM7-c/rs:fit:500:0:0:0/g:ce/aHR0cHM6Ly9pLnNz/dGF0aWMubmV0L0hJ/TG1yLnBuZw")
//               ],
//             ),
//           ),SizedBox(height: h*0.01,),
//           Card(
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(10), // ✅ Rounded corners
//               side: BorderSide(
//                   color: Colors.red, width: 2), // ✅ Border color & width
//             ),
//             child: ExpansionTile(
//               collapsedBackgroundColor: Colors.blue.withOpacity(0.2),
//               backgroundColor: Colors.green.withOpacity(0.9),
//               leading: CircleAvatar(
//                 radius: 25,
//                 child: Text(
//                   "child img",
//                   style: TextStyle(fontSize: 10, color: Colors.red),
//                 ),
//               ),
//               title: Text("Child Name 2"),
//               children: [
//                 Image.network(
//                     "https://imgs.search.brave.com/TFJAMGi61a1eo00H9fcX-BT2CgaFlbzJ76Rww9hM7-c/rs:fit:500:0:0:0/g:ce/aHR0cHM6Ly9pLnNz/dGF0aWMubmV0L0hJ/TG1yLnBuZw")
//               ],
//             ),
//           )
          
//         ],
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Alert extends StatefulWidget {
  const Alert({super.key});

  @override
  State<Alert> createState() => _AlertState();
}

class _AlertState extends State<Alert> {
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    var height = size.height;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Alerts",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.orange[800],
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // Safe Range Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Get.toNamed('/safe_range');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange[800],
                  padding: EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                child: Text(
                  "Safe Range",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            SizedBox(height: height * 0.03),

            // Alert Cards
            Expanded(
              child: ListView(
                children: [
                  _buildAlertCard("Child Name 1", "https://via.placeholder.com/150"),
                  SizedBox(height: height * 0.02),
                  _buildAlertCard("Child Name 2", "https://via.placeholder.com/150"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAlertCard(String childName, String imageUrl) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
        side: BorderSide(color: Colors.orange[800]!, width: 2),
      ),
      elevation: 5,
      child: ExpansionTile(
        collapsedBackgroundColor: Colors.orange[50],
        backgroundColor: Colors.orange[100],
        leading: CircleAvatar(
          radius: 25,
          backgroundImage: NetworkImage(imageUrl),
        ),
        title: Text(
          childName,
          style: TextStyle(
            color: Colors.orange[800],
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.network(
                imageUrl,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
