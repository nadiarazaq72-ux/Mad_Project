import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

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
                opacity: 0.35,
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
                        "Notifications",
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                      const Spacer(),
                      // Mark all as read button
                      TextButton(
                        onPressed: () {},
                        child: const Text("Mark all read", style: TextStyle(color: Color(0xFF2AB3C6), fontSize: 12)),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                // Notifications List
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    children: [
                      _sectionTitle("Today"),
                      const NotificationTile(
                        icon: Icons.check_circle_outline,
                        iconColor: Color(0xFF2AB3C6),
                        title: "Complaint #1245 submitted",
                        subtitle: "Your complaint about street lights has been received.",
                        time: "2 mins ago",
                        isUnread: true, // Nayi notification
                      ),
                      const NotificationTile(
                        icon: Icons.sync,
                        iconColor: Colors.orangeAccent,
                        title: "Status Updated",
                        subtitle: "Maintenance team is on the way to your location.",
                        time: "10 mins ago",
                        isUnread: true,
                      ),

                      const SizedBox(height: 15),
                      _sectionTitle("Yesterday"),
                      const NotificationTile(
                        icon: Icons.verified_user_outlined,
                        iconColor: Colors.greenAccent,
                        title: "Work Completed",
                        subtitle: "The plumbing issue in Block B has been resolved.",
                        time: "1 day ago",
                        isUnread: false,
                      ),
                      const NotificationTile(
                        icon: Icons.engineering_outlined,
                        iconColor: Colors.blueGrey,
                        title: "Team Assigned",
                        subtitle: "Engr. Ahmed has been assigned to your request.",
                        time: "1 day ago",
                        isUnread: false,
                      ),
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

  // Section Title (Today, Yesterday)
  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15, top: 10),
      child: Text(
        title,
        style: const TextStyle(color: Colors.white54, fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 1.1),
      ),
    );
  }
}

class NotificationTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final String time;
  final bool isUnread;

  const NotificationTile({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.time,
    required this.isUnread,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isUnread ? Colors.white.withOpacity(0.12) : Colors.white.withOpacity(0.06),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isUnread ? const Color(0xFF2AB3C6).withOpacity(0.3) : Colors.white.withOpacity(0.05),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon Container
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor, size: 22),
          ),
          const SizedBox(width: 15),
          // Text Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    if (isUnread)
                      const CircleAvatar(radius: 4, backgroundColor: Color(0xFF2AB3C6)),
                  ],
                ),
                const SizedBox(height: 5),
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(0.6), height: 1.4),
                ),
                const SizedBox(height: 8),
                Text(
                  time,
                  style: TextStyle(fontSize: 10, color: Colors.white.withOpacity(0.3), fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}