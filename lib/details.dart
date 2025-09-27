import 'package:flutter/material.dart';
import 'package:wifi_scan/wifi_scan.dart';
class DetailsPage extends StatefulWidget {
  final WiFiAccessPoint? selectedNetwork;

  const DetailsPage({super.key, this.selectedNetwork});

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}
class _DetailsPageState extends State<DetailsPage> {
  @override
  void initState() {
    super.initState();
    if (widget.selectedNetwork != null) {
      print("DetailsPage initState: Received SSID: ${widget.selectedNetwork!
          .ssid}");
    } else {
      print("DetailsPage initState: No network selected.");
    }
  }
  @override
  Widget build(BuildContext context) {
    if (widget.selectedNetwork == null) {
      return Scaffold(
          appBar: AppBar(
            title: const Text("تفاصيل الشبكة"),
            backgroundColor: Colors.teal,
          ),
          body: const Center(
              child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Text(
                      "لم يتم تحديد شبكة.",
                      style: TextStyle(fontSize: 18, color: Colors.grey),
                      textAlign: TextAlign.center