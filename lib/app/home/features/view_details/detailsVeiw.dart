import 'package:flutter/material.dart';
//  import 'package:get/get.dart';

// class DetailsView extends StatefulWidget {
//   const DetailsView({super.key});

//   @override
//   State<DetailsView> createState() => _DetailsViewState();
// }

// class _DetailsViewState extends State<DetailsView> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Child Details"),),
//       body: Column(
//         children: [
//           Text("cvd"),
//           ElevatedButton(
//               onPressed: () {
//                 Get.toNamed('/homepage');
//               },
//               child: Text("back"))
//         ],
//       ),
//     );
//   }
// }

class detailsveiw extends StatefulWidget {
  const detailsveiw({super.key});

  @override
  State<detailsveiw> createState() => _detailsveiwState();
}

class _detailsveiwState extends State<detailsveiw> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 255, 174, 24),
        title: Text("Child Details"),
        centerTitle: true,
      ),
      body: ListView.builder(
              itemCount: 5,
              itemBuilder: (context, index) {
                return Container(
                  decoration: BoxDecoration(),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ListTile(
                      leading: CircleAvatar(
                          // radius: 30, backgroundImage: NetworkImage("")
                          ),
                      
                      title: Text("Name of child ${index+1}"),
                      subtitle: Text("Tap to veiw more..."),
                      trailing: Text("•",style: TextStyle(color:Colors.green,fontSize: 30),),
                    ),
                  ),
                );
              }),
    );
  }
}
