import 'package:flutter/material.dart';
import 'BottuomNavigation.dart';

class First extends StatefulWidget {
  const First({super.key});

  @override
  State<First> createState() => _FirstState();
}

class _FirstState extends State<First> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 4), () {
      Navigator.pushReplacement(
        // ignore: use_build_context_synchronously
        context,
        MaterialPageRoute(builder: (context) => const BottuomNavigation()),
      );
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromRGBO(33, 150, 243, 1),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.only(top: 150),
          child: Column(
            children: [
              Image.asset("assets/WhatsApp_Image_2026-05-24_at_20.16.40-removebg-preview.png",
              height: 500,
              width: 600,),
               Text("Fast & Easy Car Rental",
              style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold),
              ),
             SizedBox (height: 20),
             SizedBox(
               width: 200,
               child: LinearProgressIndicator(
                 color: Colors.white,
                 minHeight: 5,
               ),
             ),
            ],
          ),
        ),

       
        
      ),
    );
  }
}
