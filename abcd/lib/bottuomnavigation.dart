 import 'package:flutter/material.dart';
 import 'Bottom.dart';
 import 'loginbtn.dart';
 import 'se.dart';
 import 'profile.dart';
 import 'package:firebase_auth/firebase_auth.dart';
 import 'mybooking.dart';
void main() {
  runApp(const BottuomNavigation());}


class BottuomNavigation extends StatefulWidget {
  const BottuomNavigation({super.key});

  @override
  State<BottuomNavigation> createState() => BottuomNavigationState();
}

class BottuomNavigationState extends State<BottuomNavigation> {
  int index = 0;
  final List<Widget> pages = [
    const Bottom(),
    const CarSearchScreen(),
    const Mybooking(),
    if (FirebaseAuth.instance.currentUser == null) const LoginBtn() else const ProfilePage(),
    
    
    
  ];

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
            body: pages[index],
            
            bottomNavigationBar: BottomNavigationBar(

              currentIndex: index,

              onTap: (int newIndex) {
                setState(() {
                  index = newIndex;
                });
              },
              type: BottomNavigationBarType.fixed,
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home",
                  activeIcon: Icon(Icons.home_outlined), ),
                BottomNavigationBarItem(icon: Icon(Icons.search_off_rounded), label: "Search",
                  activeIcon: Icon(Icons.search_outlined),),
                BottomNavigationBarItem(icon: Icon(Icons.history), label: "History",
                  activeIcon: Icon(Icons.history_outlined),),
                BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile",
                  activeIcon: Icon(Icons.person_outlined),),
              ],
            ),
          
    );
  }
}