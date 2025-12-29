import 'package:flutter/material.dart';
import 'admin_dashboard.dart';
import '../repositories/complaint_repository.dart';
import '../models/complaint.dart';

class AdminStatusUpdateScreen extends StatefulWidget {
  final String? complaintId;
  const AdminStatusUpdateScreen({super.key, this.complaintId});

  @override
  State<AdminStatusUpdateScreen> createState() => _AdminStatusUpdateScreenState();
}

class _AdminStatusUpdateScreenState extends State<AdminStatusUpdateScreen> {
  String selectedStatus = 'In Progress';
  final List<String> statusOptions = ['Pending', 'In Progress', 'Resolved', 'Rejected'];
  Complaint? _complaint;

  @override
  void initState() {
    super.initState();
    if (widget.complaintId != null) _loadComplaint();
  }

  Future<void> _loadComplaint() async {
    final repo = await ComplaintRepository.getInstance();
    final c = await repo.getById(widget.complaintId!);
    if (mounted) {
      setState(() => _complaint = c);
      if (c != null) {
        setState(() => selectedStatus = c.status);
      }
    }
  }

  Future<void> _updateStatus() async {
    if (_complaint != null) {
      _complaint!.status = selectedStatus;
      _complaint!.updatedAt = DateTime.now();
      final repo = await ComplaintRepository.getInstance();
      await repo.update(_complaint!);
      if (mounted) _showSuccessDialog();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF030C1A),
      body: Stack(
        children: [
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
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const Text(
                        'Admin: Update Status',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Complaint Details',
                          style: TextStyle(color: Color(0xFF2AB3C6), fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        const SizedBox(height: 15),
                        _infoRow("Ticket ID", _complaint?.id ?? '-'),
                        _infoRow("Category", _complaint?.category ?? '-'),
                        _infoRow("User", _complaint?.userId ?? '-'),
                        _infoRow("Current Status", _complaint?.status ?? 'N/A'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  const Text(
                    "Change Status To:",
                    style: TextStyle(color: Colors.white70, fontSize: 14, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 15),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.white10),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: selectedStatus,
                        dropdownColor: const Color(0xFF030C1A),
                        isExpanded: true,
                        icon: const Icon(Icons.keyboard_arrow_down, color: Color(0xFF2AB3C6)),
                        items: statusOptions.map((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value, style: const TextStyle(color: Colors.white)),
                          );
                        }).toList(),
                        onChanged: (newValue) {
                          if (newValue != null) {
                            setState(() => selectedStatus = newValue);
                          }
                        },
                      ),
                    ),
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: _updateStatus,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF2AB3C6),
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                          ),
                          child: const Text('Confirm Update', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(builder: (context) => const AdminDashboard()),
                              (route) => false,
                            );
                          },
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Colors.white24),
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                          ),
                          child: const Text('Dashboard', style: TextStyle(color: Colors.white70)),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.white38, fontSize: 13)),
          Text(value, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF030C1A),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: Colors.white10),
        ),
        title: const Icon(Icons.check_circle, color: Colors.greenAccent, size: 50),
        content: const Text(
          "Status updated successfully!",
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          Center(
            child: TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("OK", style: TextStyle(color: Color(0xFF2AB3C6), fontWeight: FontWeight.bold)),
            ),
          )
        ],
      ),
    );
  }
}