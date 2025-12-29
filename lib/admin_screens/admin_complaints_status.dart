import 'package:flutter/material.dart';
import 'admin_status_update_screen.dart'; // Admin update screen
import '../repositories/complaint_repository.dart';
import '../models/complaint.dart';

class AdminComplaintsStatusScreen extends StatefulWidget {
  const AdminComplaintsStatusScreen({super.key});

  @override
  State<AdminComplaintsStatusScreen> createState() => _AdminComplaintsStatusScreenState();
}

class _AdminComplaintsStatusScreenState extends State<AdminComplaintsStatusScreen> {
  bool _loading = true;
  List<Complaint> _complaints = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final repo = await ComplaintRepository.getInstance();
    final all = await repo.getAll();
    setState(() {
      _complaints = all;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF030C1A), // Dark Theme
      body: Stack(
        children: [
          // Background Overlay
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
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    itemCount: _complaints.length + 1,
                    itemBuilder: (context, index) {
                      if (index == 0) return _header(context);
                      final c = _complaints[index - 1];
                      return Card(
                        color: Colors.white10,
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ListTile(
                          title: Text(c.category, style: const TextStyle(color: Colors.white)),
                          subtitle: Text(c.description, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white60)),
                          trailing: Text(c.status, style: const TextStyle(color: Colors.white70)),
                          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => AdminStatusUpdateScreen(complaintId: c.id))),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _header(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 10),
    child: Row(
      children: [
        IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
            onPressed: () => Navigator.pop(context)),
        const Text('Admin: Complaints List',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
      ],
    ),
  );
}