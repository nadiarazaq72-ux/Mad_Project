import 'package:flutter/material.dart';

class AboutAppScreen extends StatelessWidget {
  const AboutAppScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF030C1A),
      body: Stack(
        children: [
          // 1. Background Image
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/background.jpg"),
                fit: BoxFit.cover,
                opacity: 0.25,
              ),
            ),
          ),

          // 2. Main Content
          SafeArea(
            child: Column(
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const Text(
                        "About App",
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      children: [
                        const SizedBox(height: 30),

                        // 3. App Logo Placeholder
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.1),
                            shape: BoxShape.circle,
                            border: Border.all(color: const Color(0xFF2AB3C6).withOpacity(0.5)),
                          ),
                          child: const Icon(Icons.location_city, size: 60, color: Color(0xFF2AB3C6)),
                        ),

                        const SizedBox(height: 20),
                        const Text(
                          "SmartCity Connect",
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                        const Text(
                          "Making our city better together",
                          style: TextStyle(fontSize: 14, color: Colors.white38),
                        ),

                        const SizedBox(height: 40),

                        // 4. Description in a Glass Box
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.08),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Colors.white.withOpacity(0.05)),
                          ),
                          child: const Text(
                            "Smart City Complain App is designed to empower citizens by providing a direct link to authorities. Report broken streetlights, garbage issues, or water supply problems instantly with real-time tracking.",
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.white70, fontSize: 14, height: 1.6),
                          ),
                        ),

                        const SizedBox(height: 30),

                        // 5. Key Features List
                        _featureRow(Icons.bolt, "Fast Reporting", "Send complaints in seconds"),
                        _featureRow(Icons.track_changes, "Live Tracking", "Follow your report's progress"),
                        _featureRow(Icons.support_agent, "24/7 Support", "Always here for your city"),

                        const SizedBox(height: 40),

                        // 6. Version Info
                        const Text("App Version 1.0.0", style: TextStyle(color: Colors.white24, fontSize: 12)),
                        const SizedBox(height: 10),
                        const Text("© 2025 SmartCity Team", style: TextStyle(color: Colors.white24, fontSize: 12)),
                        const SizedBox(height: 30),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Feature Row Helper
  Widget _featureRow(IconData icon, String title, String sub) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFF2AB3C6).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: const Color(0xFF2AB3C6), size: 24),
          ),
          const SizedBox(width: 20),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
              Text(sub, style: const TextStyle(color: Colors.white38, fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }
}