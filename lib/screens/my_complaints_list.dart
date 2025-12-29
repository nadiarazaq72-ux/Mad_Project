import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/complaint.dart';
import '../repositories/complaint_repository.dart';
import 'status_update_screen.dart';
import 'dart:io';

class MyComplaintsList extends StatefulWidget {
  const MyComplaintsList({super.key});

  @override
  State<MyComplaintsList> createState() => _MyComplaintsListState();
}

class _MyComplaintsListState extends State<MyComplaintsList> {
  List<Complaint> _items = [];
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
    final uid = FirebaseAuth.instance.currentUser?.uid ?? 'anonymous';
    setState(() {
      _items = all.where((c) => c.userId == uid).toList();
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Complaints')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _items.isEmpty
              ? const Center(child: Text('No complaints yet'))
              : ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemBuilder: (c, i) {
                    final cm = _items[i];
                    return ListTile(
                      leading: cm.images.isNotEmpty ? Image.file(File(cm.images.first), width: 56, height: 56, fit: BoxFit.cover) : const Icon(Icons.report, size: 40),
                      title: Text(cm.category),
                      subtitle: Text('${cm.status} • ${cm.createdAt.toLocal().toString().split('.').first}'),
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => StatusUpdateScreen(complaintId: cm.id))).then((_) => _load()),
                    );
                  },
                  separatorBuilder: (_, __) => const Divider(),
                  itemCount: _items.length,
                ),
    );
  }
}
