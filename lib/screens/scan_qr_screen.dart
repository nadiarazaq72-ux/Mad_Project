import 'package:flutter/material.dart';

class ScanQRScreen extends StatelessWidget {
  const ScanQRScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF030C1A),
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/background.jpg"),
                fit: BoxFit.cover,
                opacity: 0.2,
              ),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView( // Overflow fix karne ke liye scroll add kiya
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    child: Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
                          onPressed: () => Navigator.pop(context),
                        ),
                        const Text(
                          "Scan QR Code",
                          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20), // Height thori kam ki

                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 40),
                    child: Text(
                      "Align the QR code within the frame to login securely to your dashboard.",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white60, fontSize: 13, height: 1.5),
                    ),
                  ),

                  const SizedBox(height: 40), // Spacing fix

                  Center(
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Icon(Icons.qr_code_scanner, size: 150, color: Colors.white.withOpacity(0.1)),
                        Container(
                          width: 220,
                          height: 220,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.white10, width: 2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        _buildScannerCorners(),
                      ],
                    ),
                  ),

                  const SizedBox(height: 40),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _scannerTool(Icons.flashlight_on_outlined, "Flash"),
                      const SizedBox(width: 40),
                      _scannerTool(Icons.image_outlined, "Gallery"),
                    ],
                  ),

                  const SizedBox(height: 40),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                    child: Container(
                      width: double.infinity,
                      height: 50, // Height 55 se 50 ki
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        gradient: const LinearGradient(
                          colors: [Color(0xFF2AB3C6), Color(0xFF11A6CF)],
                        ),
                      ),
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                        ),
                        child: const Text(
                          "SCAN NOW",
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10), // Bottom space kam kiya
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScannerCorners() {
    return SizedBox(
      width: 220,
      height: 220,
      child: Stack(
        children: [
          _corner(top: 0, left: 0, angle: 0),
          _corner(top: 0, right: 0, angle: 1.57),
          _corner(bottom: 0, left: 0, angle: 4.71),
          _corner(bottom: 0, right: 0, angle: 3.14),
        ],
      ),
    );
  }

  Widget _corner({double? top, double? left, double? right, double? bottom, required double angle}) {
    return Positioned(
      top: top, left: left, right: right, bottom: bottom,
      child: Transform.rotate(
        angle: angle,
        child: Container(
          width: 25,
          height: 25,
          decoration: const BoxDecoration(
            border: Border(
              top: BorderSide(color: Color(0xFF2AB3C6), width: 4),
              left: BorderSide(color: Color(0xFF2AB3C6), width: 4),
            ),
          ),
        ),
      ),
    );
  }

  Widget _scannerTool(IconData icon, String label) {
    return Column(
      children: [
        CircleAvatar(
          radius: 22,
          backgroundColor: Colors.white.withOpacity(0.05),
          child: Icon(icon, color: Colors.white, size: 20),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(color: Colors.white38, fontSize: 11)),
      ],
    );
  }
}