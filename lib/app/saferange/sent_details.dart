import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';

class BLEScannerPage extends StatefulWidget {
  @override
  _BLEScannerPageState createState() => _BLEScannerPageState();
}

class _BLEScannerPageState extends State<BLEScannerPage> {
  FlutterBluePlus flutterBlue = FlutterBluePlus();
  List<ScanResult> scanResults = [];
  String targetDeviceName = "Child_Tracker"; // ESP32 BLE name
  int rssiThreshold = -75; // RSSI threshold for alert

  @override
  void initState() {
    super.initState();
    startScan();
  }

  void startScan() {
    scanResults.clear();
    FlutterBluePlus.startScan(timeout: Duration(seconds: 5));

    FlutterBluePlus.scanResults.listen((results) {
      setState(() {
        scanResults = results;
      });

      for (ScanResult r in results) {
        if (r.device.name == targetDeviceName) {
          checkRSSI(r.rssi);
        }
      }
    });
  }

  void checkRSSI(int rssi) {
    if (rssi < rssiThreshold) {
      showAlert(rssi);
    }
  }

  void showAlert(int rssi) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("⚠ Alert!"),
          content: Text("Child moved out of safe range! RSSI: $rssi"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("OK"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("BLE Child Tracker")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(
              onPressed: startScan,
              child: Text("Scan for Devices"),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: scanResults.length,
              itemBuilder: (context, index) {
                ScanResult result = scanResults[index];
                return ListTile(
                  title: Text(result.device.name.isEmpty ? "Unknown Device" : result.device.name),
                  subtitle: Text("RSSI: ${result.rssi}"),
                  trailing: result.device.name == targetDeviceName
                      ? Icon(Icons.check_circle, color: Colors.green)
                      : null,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
