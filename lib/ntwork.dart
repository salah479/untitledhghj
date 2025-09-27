import 'package:flutter/material.dart';
import 'package:wifi_scan/wifi_scan.dart';
// import 'package:permission_handler/permission_handler.dart'; // تم التعليق لإزالة شروط الأذونات المعقدة
<<<<<<< HEAD
import 'details.dart';
=======
import 'details.dart';

class NetworksPage extends StatefulWidget {
  const NetworksPage({super.key});

  @override
  State<NetworksPage> createState() => _NetworksPageState();
}
class _NetworksPageState extends State<NetworksPage> {
  List<WiFiAccessPoint> networks = [];
  bool _isLoading = false;
  String _scanError = "";

  @override
  void initState() {
    super.initState();
    _scanNetworks();
  }
>>>>>>> ntwork
