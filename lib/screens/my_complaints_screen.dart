import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/complaint.dart';
import '../repositories/complaint_repository.dart';
import 'status_update_screen.dart';

class MyComplaintsScreen extends StatefulWidget {
  const MyComplaintsScreen({super.key});

  @override
  State<MyComplaintsScreen> createState() => _MyComplaintsScreenState();
}

class _MyComplaintsScreenState extends State<MyComplaintsScreen> {
  List<Complaint> _complaints = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    final repo = await ComplaintRepository.getInstance();
    final all = await repo.getAll();
    final uid = FirebaseAuth.instance.currentUser?.uid;
    _complaints = all.where((c) => uid == null || c.userId == uid).toList();
    setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF030C1A),
      appBar: AppBar(title: const Text('My Complaints')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _complaints.isEmpty
              ? const Center(child: Text('No complaints found', style: TextStyle(color: Colors.white70)))
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _complaints.length,
                  itemBuilder: (context, index) {
                    final c = _complaints[index];
                    return Card(
                      color: Colors.white10,
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        title: Text(c.category, style: const TextStyle(color: Colors.white)),
                        subtitle: Text(c.description, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white60)),
                        trailing: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                          decoration: BoxDecoration(color: Colors.white12, borderRadius: BorderRadius.circular(6)),
                          child: Text(c.status, style: const TextStyle(color: Colors.white, fontSize: 12)),
                        ),
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => StatusUpdateScreen(complaintId: c.id))),
                      ),
                    );
                  },
                ),
    );
  }
}
