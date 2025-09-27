import 'package:flutter/material.dart';
import 'home.dart';
import 'package:flutter/material.dart';
import 'networks.dart';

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
