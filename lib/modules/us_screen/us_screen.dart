import 'package:flutter/material.dart';

class UsScreen extends StatelessWidget {
  const UsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFDFF5E3),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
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
              Center(
                child: Image.asset(
                  'assets/image/dam.png',
                  width: 100,
                  height: 100,
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 20),
              Center(
                child: Text(
                  '⚡ ECO Charging — Graduation Project',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Project Description:',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.green,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'ECO Charging is a smart application designed as a graduation project by a group of students from the Faculty of Engineering – Department of Electrical Power Engineering. It aims to monitor and display electric vehicle charging data in real-time through an intuitive mobile interface.',
                style: TextStyle(fontSize: 16, color: Colors.black87),
              ),
              const SizedBox(height: 20),
              Text(
                'Team Members:',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.green,
                ),
              ),
              const SizedBox(height: 8),
              const Text('- Mohamed Elkhodary'),
              const Text('- Ahmed Ashraf'),
              const Text('- Moamen Yasser'),
              const Text('- Fares Tamer'),
              const Text('- Ahmed Elkholy'),
              const Text('- Abdelrahman Abdo'),
              const Text('- Mohamed Ebrahim'),
              const Text('- Shorouk Mohamed'),
              const Text('- Yasmin Ahmed'),
              const SizedBox(height: 20),
              Text(
                'About the App:',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.green,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'The app connects to an ESP32 unit wired to a car battery. It retrieves data including State of Charge (SOC), voltage, current, and calculates the real-time power (in kW). It also computes charging cost depending on the selected charger type (DC or AC).',
                style: TextStyle(fontSize: 16, color: Colors.black87),
              ),
              const SizedBox(height: 30),
              Text(
                'under the aristocracy',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.green,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                '- DR/ Abdullah Elsayed',
                style: TextStyle(fontSize: 16, color: Colors.black87),
              ),
              const SizedBox(height: 30),
              Center(
                child: Text(
                  'Thank you for supporting our vision toward a greener future 🌱',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    fontStyle: FontStyle.italic,
                    color: Colors.grey,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
