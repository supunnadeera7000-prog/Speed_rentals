import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return Theme(
      // ✅ මේ Theme එක මේ පිටුවට විතරක් බලපානවා
      data: ThemeData(
        brightness: isDarkMode ? Brightness.dark : Brightness.light,
        primarySwatch: Colors.blue,
        // AppBar එකේ පාට වෙනස් කරමු
        appBarTheme: AppBarTheme(
          backgroundColor: isDarkMode 
              ? Colors.grey[900] 
              : const Color.fromRGBO(33, 150, 243, 1),
          foregroundColor: Colors.white,
        ),
        // Card එකේ පාට වෙනස් කරමු
        cardColor: isDarkMode ? Colors.grey[850] : Colors.white,
        // ListTile එකේ text පාට වෙනස් වෙන්න
        textTheme: TextTheme(
          titleMedium: TextStyle(
            color: isDarkMode ? Colors.white : Colors.black,
          ),
          bodyMedium: TextStyle(
            color: isDarkMode ? Colors.white70 : Colors.black54,
          ),
        ),
        // Switch එකේ පාට
        switchTheme: SwitchThemeData(
          thumbColor: WidgetStateProperty.all(
            isDarkMode ? Colors.blue : Colors.blue,
          ),
          trackColor: WidgetStateProperty.all(
            isDarkMode ? Colors.grey[600] : Colors.grey[300],
          ),
        ),
        // Icon 
        iconTheme: IconThemeData(
          color: isDarkMode ? Colors.white : Colors.black,
        ),
      ),
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: 90,
          title: const Text("Settings"),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
        body: Column(
          children: [
            const SizedBox(height: 20),
            //  Dark Mode Switch
            Card(
              margin: const EdgeInsets.all(10),
              child: ListTile(
                leading: const Icon(Icons.dark_mode),
                title: const Text("Dark Mode"),
                subtitle: const Text("Enable dark theme"),
                trailing: Switch(
                  value: isDarkMode,
                  onChanged: (value) {
                    setState(() {
                      isDarkMode = value;
                    });
                  },
                ),
              ),
            ),
            //  Light Mode Switch
            Card(
              margin: const EdgeInsets.all(10),
              child: ListTile(
                leading: const Icon(Icons.light_mode),
                title: const Text("Light Mode"),
                subtitle: const Text("Enable light theme"),
                trailing: Switch(
                  value: !isDarkMode,
                  onChanged: (value) {
                    setState(() {
                      isDarkMode = !value;
                    });
                  },
                ),
              ),
            ),
            const SizedBox(height: 10),
            // ℹ️ App Info
            Card(
              margin: const EdgeInsets.all(10),
              child: ListTile(
                leading: Icon(
                  Icons.info,
                  color: isDarkMode ? Colors.white : Colors.black,
                ),
                title: Text(
                  "App Info",
                  style: TextStyle(
                    color: isDarkMode ? Colors.white : Colors.black,
                  ),
                ),
                subtitle: Text(
                  "Version 1.0.0\nMade with Flutter ❤️",
                  style: TextStyle(
                    color: isDarkMode ? Colors.white70 : Colors.black54,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}