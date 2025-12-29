import 'package:flutter/material.dart';
import '../models/complaint.dart';
import '../repositories/complaint_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';

class StatusUpdateScreen extends StatefulWidget {
  final String? complaintId;
  const StatusUpdateScreen({super.key, this.complaintId});

  @override
  State<StatusUpdateScreen> createState() => _StatusUpdateScreenState();
}

class _StatusUpdateScreenState extends State<StatusUpdateScreen> {
  Complaint? _complaint;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadComplaint();
  }

  Future<void> _loadComplaint() async {
    setState(() => _isLoading = true);
    final repo = await ComplaintRepository.getInstance();
    if (widget.complaintId != null) {
      final c = await repo.getById(widget.complaintId!);
      setState(() {
        _complaint = c;
        _isLoading = false;
      });
    } else {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _updateStatus(String newStatus) async {
    if (_complaint == null) return;
    final repo = await ComplaintRepository.getInstance();
    _complaint!.status = newStatus;
    _complaint!.updatedAt = DateTime.now();
    await repo.update(_complaint!);
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Status updated to $newStatus')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF030C1A),
      body: Stack(
        children: [
          // Background Decor
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/background.jpg"),
                fit: BoxFit.cover,
                opacity: 0.1,
              ),
            ),
          ),

          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Custom Back Button & Title
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const Text(
                        "Tracking Status",
                        style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),

                // Complaint Info Card
                if (_isLoading)
                  const Center(child: CircularProgressIndicator())
                else
                  _buildInfoCard(),

                const SizedBox(height: 30),

                // --- Timeline Tracking ---
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 30),
                  child: Text("PROGRESS TIMELINE", style: TextStyle(color: Color(0xFF2AB3C6), fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                ),

                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                    children: [
                      if (_complaint != null) ...[
                        _timelineStep("Submitted", _complaint!.description, _complaint!.createdAt.toIso8601String(), true, true),
                        _timelineStep(_complaint!.status, "Last updated: ${_complaint!.updatedAt.toIso8601String()}", "", true, true),
                      ] else ...[
                        _timelineStep("Complaint not found", "No details available.", "", false, false),
                      ],
                      const SizedBox(height: 12),
                      // Admin actions (simple email-based gating)
                      if ((FirebaseAuth.instance.currentUser?.email ?? '') == 'admin@example.com') ...[
                        const SizedBox(height: 10),
                        ElevatedButton(
                          onPressed: () => _updateStatus('In Progress'),
                          child: const Text('Mark In Progress'),
                        ),
                        const SizedBox(height: 8),
                        ElevatedButton(
                          onPressed: () => _updateStatus('Resolved'),
                          child: const Text('Mark Resolved'),
                        ),
                      ],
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

  // Info Card (Ticket ID, Category etc)
  Widget _buildInfoCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 25),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Ticket ID: ${_complaint?.id ?? '-'}", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              const SizedBox(height: 5),
              Text("Category: ${_complaint?.category ?? '-'}", style: const TextStyle(color: Colors.white38, fontSize: 12)),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(color: _statusColor(_complaint?.status ?? '').withOpacity(0.12), borderRadius: BorderRadius.circular(10)),
            child: Text(_complaint?.status ?? '-', style: TextStyle(color: _statusColor(_complaint?.status ?? ''), fontSize: 10, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Color _statusColor(String status) {
    switch (status.toLowerCase()) {
      case 'resolved':
        return Colors.greenAccent;
      case 'in progress':
      case 'in_progress':
        return Colors.orangeAccent;
      default:
        return Colors.blueAccent;
    }
  }

  // Timeline Step Helper
  Widget _timelineStep(String title, String desc, String time, bool isDone, bool showLine) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Icon(
              isDone ? Icons.check_circle_rounded : Icons.radio_button_unchecked,
              color: isDone ? const Color(0xFF2AB3C6) : Colors.white24,
              size: 22,
            ),
            if (showLine)
              Container(width: 2, height: 60, color: isDone ? const Color(0xFF2AB3C6).withOpacity(0.5) : Colors.white10),
          ],
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(color: isDone ? Colors.white : Colors.white38, fontWeight: FontWeight.bold, fontSize: 15)),
              const SizedBox(height: 5),
              Text(desc, style: const TextStyle(color: Colors.white24, fontSize: 12)),
              const SizedBox(height: 5),
              Text(time, style: TextStyle(color: isDone ? const Color(0xFF2AB3C6) : Colors.white10, fontSize: 10, fontWeight: FontWeight.bold)),
              const SizedBox(height: 15),
            ],
          ),
        ),
      ],
    );
  }
}