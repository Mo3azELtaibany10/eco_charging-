import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:percent_indicator/percent_indicator.dart';

class HomeScreen extends StatefulWidget {
  final Function(double) onPowerUpdated;

  const HomeScreen({super.key, required this.onPowerUpdated});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double soc = 0;
  double voltage = 0;
  double current = 0;
  double power = 0;

  Future<void> fetchData() async {
    try {
      final response = await http.get(Uri.parse('http://192.168.4.1/data'));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          soc = (data['soc'] ?? 0).toDouble();
          voltage = (data['voltage'] ?? 0).toDouble();
          current = (data['current'] ?? 0).toDouble();
          power = (voltage * current) / 1000;
        });
        widget.onPowerUpdated(power);
      } else {
        print("HTTP Error: ${response.statusCode}");
      }
    } catch (e) {
      print("Connection error: $e");
    }
  }

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  Color getColor(double value) {
    if (value < 30) return Colors.redAccent;
    if (value < 60) return Colors.orangeAccent;
    return Colors.green;
  }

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
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircularPercentIndicator(
                  radius: 110.0,
                  lineWidth: 16.0,
                  percent: soc / 100,
                  animation: true,
                  circularStrokeCap: CircularStrokeCap.round,
                  center: Text(
                    "${soc.toStringAsFixed(1)}%",
                    style: const TextStyle(
                      fontSize: 30.0,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  progressColor: getColor(soc),
                  backgroundColor: Colors.grey[200]!,
                ),
                const SizedBox(height: 30),
                Text(
                  "Power: ${power.toStringAsFixed(3)} kW",
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF2E7D32),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  "Voltage: ${voltage.toStringAsFixed(2)} V\nCurrent: ${current.toStringAsFixed(2)} A",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.grey[800],
                  ),
                ),
                const SizedBox(height: 30),
                ElevatedButton.icon(
                  onPressed: fetchData,
                  icon: const Icon(Icons.refresh, size: 20),
                  label: const Text("Refresh"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF388E3C),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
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