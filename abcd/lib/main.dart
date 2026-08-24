


import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'p1st.dart';
//import 'bottom.dart';
//import 'serch.dart';
//import 'vachical.dart';
//import 'confrom.dart';
 Future<void> main() async {
  

  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  debugPrint("Firebase initialized successfully");
  
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

 


class _MyAppState extends State<MyApp> {
   bool isDarkMode = false;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: isDarkMode
          ? ThemeData.dark().copyWith(primaryColor: Colors.blue,textTheme: const TextTheme(bodyMedium: TextStyle(color: Colors.white)))
          : ThemeData.light(), // Use system theme (light/dark)
      //theme: ThemeData.dark(), // Use system theme (light/dark)
      // Use system theme (light/dark)
      home: First(),

    );
  }
}


