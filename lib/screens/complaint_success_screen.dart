import 'package:flutter/material.dart';
import 'dashboard_screen.dart';
import 'status_update_screen.dart';

class ComplaintSuccessScreen extends StatelessWidget {
  final String? complaintId;
  const ComplaintSuccessScreen({super.key, this.complaintId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF030C1A), // Dark Theme Background
      body: Stack(
        children: [
          // 1. Background Image with very low opacity
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/background.jpg"),
                fit: BoxFit.cover,
                opacity: 0.12,
              ),
            ),
          ),

          SafeArea(
            child: Center(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 30),
                padding: const EdgeInsets.symmetric(vertical: 35, horizontal: 25),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.06), // Transparent Glass Look
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(color: Colors.white10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    )
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // --- Animated-style Check Icon ---
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2AB3C6).withOpacity(0.15),
                        shape: BoxShape.circle,
                        border: Border.all(color: const Color(0xFF2AB3C6).withOpacity(0.4), width: 2),
                      ),
                      child: const Icon(
                          Icons.done_all_rounded,
                          color: Color(0xFF2AB3C6),
                          size: 45
                      ),
                    ),
                    const SizedBox(height: 25),

                    const Text(
                      'Complaint Filed!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 0.8,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Your request has been submitted successfully.\nWe will notify you once the review starts.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 13,
                          color: Colors.white54,
                          height: 1.5
                      ),
                    ),

                    const SizedBox(height: 35),

                    // --- Compact Action Buttons ---
                    Row(
                      children: [
                        // Home Button
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(builder: (context) => const DashboardScreen()),
                                    (route) => false,
                              );
                            },
                            child: Container(
                              height: 44,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.05),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Colors.white10),
                              ),
                              child: const Text(
                                  'DASHBOARD',
                                  style: TextStyle(color: Colors.white60, fontSize: 12, fontWeight: FontWeight.w600)
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        // View Status Button
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => StatusUpdateScreen(complaintId: complaintId)),
                              );
                            },
                            child: Container(
                              height: 44,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                gradient: const LinearGradient(
                                  colors: [Color(0xFF2AB3C6), Color(0xFF11A6CF)],
                                ),
                              ),
                              child: const Text(
                                  'VIEW STATUS',
                                  style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}