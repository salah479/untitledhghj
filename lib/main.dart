import 'package:flutter/material.dart';
import 'home.dart';
import 'package:flutter/material.dart';
import 'networks.dart';
import 'package:flutter/material.dart';
import 'package:wifi_scan/wifi_scan.dart';
// import 'package:permission_handler/permission_handler.dart'; // تم التعليق لإزالة شروط الأذونات المعقدة
import 'details.dart';

main() => runApp(const MyApp());
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: HomePage(),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // ThemeData theme = Theme.of(context); // TODO: You'll need to manage theme state
    // bool isDarkMode = theme.brightness == Brightness.dark; // TODO: Connect to your theme state

    return Scaffold(
        drawer: Drawer(
            child: ListView( // Using ListView to easily add more items later
              padding: EdgeInsets.zero,
              children: <Widget>[
            const DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.deepPurpleAccent,
            ),
            child: Text(
              'Settings',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
              ),
            ),
            ),
                ListTile(
                  leading: Icon(Icons.brightness_6),
                  title: const Text('theam',style: TextStyle(fontSize: 17,),),
                  trailing: Switch(
                    value: true,
                    onChanged: (bool value) {

                    },
                  ),
                ),
                // You can add other Drawer items here
              ],
            ),
        ),


      appBar: AppBar(
        title: const Text("  فحص الشبكات اللاسلكية", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25,color: Colors.white)),
        backgroundColor: Colors.deepPurpleAccent,
        centerTitle: true,
      ),
      body: Stack( // <--- استخدام Stack هنا
          children: <Widget>[
      // الطبقة الخلفية: الصورة
      Container(
      decoration: BoxDecoration(
          image: DecorationImage(
          image: AssetImage("assets/img.png"), // <-- مسار الصورة
      fit: BoxFit.cover, // لجعل الصورة تملأ المساحة
    ),
    ),
    ),
    Padding(
    padding: const EdgeInsets.all(20),
    child: Column(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: [
    Container( // هذا الـ Container قد يكون غير ضروري إذا لم يكن له تنسيق خاص
    child: Stack(
    children: [

    Container(
    width: 300,
    child: Icon(Icons.wifi, color: Colors.white, size: 60),
    )
    ],
    ),
    ),
      ElevatedButton.icon(
        icon: const Icon(Icons.wifi),
        label: const Text("عرض الشبكات القريبة", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => const NetworksPage()));
        },
        style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 60), backgroundColor: Colors.black45),
      ),
      // ...
      SizedBox(height: 20),
      ClipRRect(
        borderRadius: BorderRadius.circular(12.0), // يمكنك تعديل هذا الرقم
        child: Image.asset('assets/img_1.png'),
      ),
// ...
    ],
    ),
    ),
          ],
      ),
    );
  }
}