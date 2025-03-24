import 'package:flutter/material.dart';
import 'package:get/get.dart';


class Splachscreen extends StatefulWidget {
  const Splachscreen({super.key});

  @override
  State<Splachscreen> createState() => _SplachscreenState();
}

class _SplachscreenState extends State<Splachscreen> {
  String url =
      "https://imgs.search.brave.com/SWHjavRQMvb_5dzByANke1qU7nz_q_NlTnbLaGuqv6s/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly90My5m/dGNkbi5uZXQvanBn/LzEwLzA5LzU4LzI2/LzM2MF9GXzEwMDk1/ODI2NzNfSmRnNm5F/OXNXcW84bHd6cm45/QzUwQmtSbnJKT0pF/MzEuanBn";
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    nextpage();
  }

  Future<void> nextpage() async {
    await Future.delayed(Duration(seconds: 3));
    Get.toNamed('/welcomepage');
    return;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
                child: Image(
              width: 200,
              height: 200,
              image: NetworkImage(url),
            )),
            Padding(
              padding: const EdgeInsets.only(top: 0),
              child: Text("Protect. Track . Stay Assured.",
                  style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: const Color.fromARGB(255, 251, 82, 70))),
            ),
          ],
        ));
  }
}
