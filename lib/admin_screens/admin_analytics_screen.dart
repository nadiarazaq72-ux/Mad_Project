import 'package:flutter/material.dart';

class AdminAnalyticsScreen extends StatelessWidget {
  const AdminAnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF030C1A),
      body: Stack(
        children: [
          // Background Overlay
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/background.jpg"),
                fit: BoxFit.cover,
                opacity: 0.08,
              ),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const Text(
                        "CITY ANALYTICS",
                        style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 1.5),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  // Top Stats Grid
                  Row(
                    children: [
                      _buildMiniStat("Total", "1,240", const Color(0xFF2AB3C6)),
                      const SizedBox(width: 15),
                      _buildMiniStat("Resolved", "980", Colors.greenAccent),
                    ],
                  ),
                  const SizedBox(height: 15),
                  _buildMiniStat("Pending Action", "260", Colors.orangeAccent),

                  const SizedBox(height: 40),

                  // Visual Analytics Section
                  const Text(
                    "COMPLAINTS BY CATEGORY",
                    style: TextStyle(color: Color(0xFF2AB3C6), fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),

                  // Modern Progress Bars (Instead of simple text)
                  _buildCategoryProgress("Street Lights", 0.8, const Color(0xFF2AB3C6)),
                  _buildCategoryProgress("Waste Management", 0.6, Colors.purpleAccent),
                  _buildCategoryProgress("Water Supply", 0.4, Colors.blueAccent),
                  _buildCategoryProgress("Road Repair", 0.2, Colors.orangeAccent),

                  const SizedBox(height: 30),

                  // Report Download Button (Admin feature)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.03),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white10),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.picture_as_pdf_rounded, color: Colors.redAccent),
                        const SizedBox(width: 15),
                        const Text("Download Monthly Report", style: TextStyle(color: Colors.white70)),
                        const Spacer(),
                        const Icon(Icons.download_rounded, color: Colors.white24),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Mini Stat Card
  Widget _buildMiniStat(String title, String count, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color.withOpacity(0.05),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withOpacity(0.2)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(count, style: TextStyle(color: color, fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 5),
            Text(title, style: const TextStyle(color: Colors.white38, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  // Category Progress Bar
  Widget _buildCategoryProgress(String name, double progress, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(name, style: const TextStyle(color: Colors.white70, fontSize: 14)),
              Text("${(progress * 100).toInt()}%", style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: progress,
            backgroundColor: Colors.white.withOpacity(0.05),
            color: color,
            minHeight: 6,
            borderRadius: BorderRadius.circular(10),
          ),
        ],
      ),
    );
  }
}