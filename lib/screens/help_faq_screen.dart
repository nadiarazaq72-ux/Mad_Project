import 'package:flutter/material.dart';

class HelpFaqScreen extends StatelessWidget {
  const HelpFaqScreen({super.key});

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

          // 2. Content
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
                        "Help & FAQ",
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 20),

                        // Section: How it Works
                        _sectionTitle("HOW TO USE APP"),
                        _stepBox("01", "Create an account or Login securely."),
                        _stepBox("02", "Go to 'Report Issue' to submit a new complaint."),
                        _stepBox("03", "Fill details (Category, Photo & Description)."),
                        _stepBox("04", "Submit and track status in real-time."),
                        _stepBox("05", "Get notified once the issue is resolved."),

                        const SizedBox(height: 30),

                        // Section: Common Questions
                        _sectionTitle("COMMON QUESTIONS"),
                        _faqTile("How long does it take to resolve?"),
                        _faqTile("Can I edit my complaint after submission?"),
                        _faqTile("Is my personal data safe?"),

                        const SizedBox(height: 40),

                        // Support Box
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: const Color(0xFF2AB3C6).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: const Color(0xFF2AB3C6).withOpacity(0.2)),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.headset_mic_outlined, color: Color(0xFF2AB3C6), size: 30),
                              const SizedBox(width: 15),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text("Still need help?", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                                    Text("Contact our support team 24/7", style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 12)),
                                  ],
                                ),
                              ),
                              const Icon(Icons.arrow_forward_ios, color: Colors.white24, size: 14),
                            ],
                          ),
                        ),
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

  // Section Title Helper
  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15, left: 5),
      child: Text(
        title,
        style: const TextStyle(color: Color(0xFF2AB3C6), fontSize: 13, fontWeight: FontWeight.bold, letterSpacing: 1.2),
      ),
    );
  }

  // Step Box Helper
  Widget _stepBox(String num, String text) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Row(
        children: [
          Text(num, style: const TextStyle(color: Color(0xFF2AB3C6), fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(width: 20),
          Expanded(
            child: Text(text, style: const TextStyle(color: Colors.white70, fontSize: 14)),
          ),
        ],
      ),
    );
  }

  // FAQ Tile Helper
  Widget _faqTile(String question) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        title: Text(question, style: const TextStyle(color: Colors.white, fontSize: 14)),
        trailing: const Icon(Icons.add, color: Colors.white38, size: 18),
        onTap: () {},
      ),
    );
  }
}