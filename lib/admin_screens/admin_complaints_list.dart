import 'package:flutter/material.dart';
import 'admin_status_update_screen.dart'; // Import ka naam sahi hai

class AdminComplaintsList extends StatelessWidget {
  const AdminComplaintsList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF030C1A),
      body: Stack(
        children: [
          // Background Theme Image
          Positioned.fill(
            child: Opacity(
              opacity: 0.1,
              child: Image.asset(
                "assets/images/background.jpg",
                fit: BoxFit.cover,
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 10),

                // --- Header ---
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const Expanded(
                        child: Text(
                          'Complaints Database',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              letterSpacing: 1
                          ),
                        ),
                      ),
                      const SizedBox(width: 48),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // --- Search Bar ---
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.white10),
                    ),
                    child: const TextField(
                      style: TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: 'Search ID, Name or Area...',
                        hintStyle: TextStyle(color: Colors.white24, fontSize: 14),
                        prefixIcon: Icon(Icons.search_rounded, color: Color(0xFF2AB3C6), size: 20),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(vertical: 15),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                // --- Filter Chips ---
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      _filterChip("All", true),
                      _filterChip("Pending", false),
                      _filterChip("In Progress", false),
                      _filterChip("Resolved", false),
                    ],
                  ),
                ),

                const SizedBox(height: 15),

                // --- Complaints List View ---
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    physics: const BouncingScrollPhysics(),
                    children: [
                      _buildAdminCard(context, "#SC-9821", "Zeeshan Khan", "Street Light", "Pending", Colors.orangeAccent),
                      _buildAdminCard(context, "#SC-8712", "Sana Ahmed", "Waste Disposal", "In Progress", const Color(0xFF2AB3C6)),
                      _buildAdminCard(context, "#SC-4421", "Ali Raza", "Water Leak", "Resolved", Colors.greenAccent),
                      _buildAdminCard(context, "#SC-3301", "Mehak Roy", "Broken Road", "Pending", Colors.orangeAccent),
                      _buildAdminCard(context, "#SC-1102", "Umar Butt", "Electricity Issue", "In Progress", const Color(0xFF2AB3C6)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _filterChip(String label, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF2AB3C6) : Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isSelected ? Colors.transparent : Colors.white10),
      ),
      child: Text(
          label,
          style: TextStyle(
              color: isSelected ? Colors.black : Colors.white60,
              fontSize: 12,
              fontWeight: FontWeight.bold
          )
      ),
    );
  }

  Widget _buildAdminCard(BuildContext context, String id, String name, String category, String status, Color statusColor) {
    return InkWell(
      onTap: () {
        // FIXED: Yahan pehle 'StatusUpdateScreen' tha, ab 'AdminStatusUpdateScreen' hai
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const AdminStatusUpdateScreen()),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.03),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white.withOpacity(0.08)),
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Ticket ID: $id", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.white)),
                    const SizedBox(height: 4),
                    Text(category, style: const TextStyle(color: Colors.white38, fontSize: 12)),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: statusColor.withOpacity(0.3)),
                  ),
                  child: Text(
                    status.toUpperCase(),
                    style: TextStyle(fontWeight: FontWeight.bold, color: statusColor, fontSize: 10),
                  ),
                ),
              ],
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 12),
              child: Divider(color: Colors.white10, height: 1),
            ),
            Row(
              children: [
                const Icon(Icons.person_outline, color: Colors.white24, size: 16),
                const SizedBox(width: 8),
                Text(name, style: const TextStyle(color: Colors.white70, fontSize: 13)),
                const Spacer(),
                const Text("Update", style: TextStyle(color: Color(0xFF2AB3C6), fontSize: 12, fontWeight: FontWeight.bold)),
                const Icon(Icons.arrow_forward_ios, color: Color(0xFF2AB3C6), size: 10),
              ],
            ),
          ],
        ),
      ),
    );
  }
}