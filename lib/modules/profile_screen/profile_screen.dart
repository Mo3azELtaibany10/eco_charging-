import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFDFF5E3),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
          child: Container(
            width: double.infinity,
            height: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.9),
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 30),
                Row(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.grey[300],
                      child: Icon(
                        Icons.person,
                        size: 50,
                        color: Colors.grey[700],
                      ),
                    ),
                    const SizedBox(width: 20),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "Mohamed Elkhodary",
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF2E7D32),
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          "Electrical Engineering",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.black54,
                          ),
                        ),
                        Text(
                          "Graduation Year: 2025",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                const Divider(height: 1, thickness: 1),
                const SizedBox(height: 20),
                const ListTile(
                  leading: Icon(Icons.email, color: Color(0xFF388E3C)),
                  title: Text(
                    "mohamedelkhodary@gmail.com",
                    style: TextStyle(fontSize: 15),
                  ),
                ),
                const ListTile(
                  leading: Icon(Icons.language, color: Color(0xFF388E3C)),
                  title: Text("App Language"),
                  trailing: Text("English",
                  style: TextStyle(
                    fontSize: 15
                  ),),
                ),
                const ListTile(
                  leading: Icon(Icons.dark_mode, color: Color(0xFF388E3C)),
                  title: Text("Dark Mode"),
                  trailing: Icon(Icons.toggle_off, color: Colors.grey,size: 40,),
                ),
                const ListTile(
                  leading: Icon(Icons.info_outline, color: Color(0xFF388E3C)),
                  title: Text("About Us"),
                  subtitle: Text(
                    "ECO Charging is a graduation project to monitor and calculate EV charging stats using ESP32 and Flutter.",
                    style: TextStyle(fontSize: 14),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
