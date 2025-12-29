import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart' as launcher;

class EmergencySOSScreen extends StatelessWidget {
  const EmergencySOSScreen({super.key});

  // 🔹 Call function ko mazeed asaan aur error-free kiya hai
  void _makeCall(String number) async {
    final Uri url = Uri(scheme: 'tel', path: number);
    if (await launcher.canLaunchUrl(url)) {
      await launcher.launchUrl(url, mode: launcher.LaunchMode.externalApplication);
    } else {
      debugPrint("Call nahi ho saki");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const AssetImage("assets/images/background.jpg"),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.black.withOpacity(0.7),
              BlendMode.darken,
            ),
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                  "EMERGENCY SOS",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  )
              ),
              const SizedBox(height: 40),

              // Bara SOS Button
              GestureDetector(
                onTap: () => _makeCall("15"),
                child: Container(
                  padding: const EdgeInsets.all(40),
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.9),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                          color: Colors.red.withOpacity(0.5),
                          blurRadius: 30,
                          spreadRadius: 15
                      )
                    ],
                  ),
                  child: const Icon(Icons.emergency, color: Colors.white, size: 70),
                ),
              ),

              const SizedBox(height: 50),

              // Emergency Numbers List
              _buildEmergencyTile(Icons.local_police, "Police Support", "15"),
              _buildEmergencyTile(Icons.medical_services, "Ambulance Service", "1122"),
              _buildEmergencyTile(Icons.fire_truck, "Fire Brigade", "16"),

              const SizedBox(height: 20),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Go Back", style: TextStyle(color: Colors.white70)),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmergencyTile(IconData icon, String title, String number) {
    return Card(
      color: Colors.white.withOpacity(0.15),
      elevation: 0,
      margin: const EdgeInsets.symmetric(horizontal: 30, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        leading: Icon(icon, color: Colors.white),
        title: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        trailing: const Icon(Icons.call, color: Colors.greenAccent),
        onTap: () => _makeCall(number),
      ),
    );
  }
}