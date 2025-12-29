import 'package:flutter/material.dart';
import 'complaint_success_screen.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'package:uuid/uuid.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/complaint.dart';
import '../repositories/complaint_repository.dart';

class SubmitComplaintScreen extends StatefulWidget {
  final String category; // Category pichli screen se aaye gi
  const SubmitComplaintScreen({super.key, required this.category});

  @override
  State<SubmitComplaintScreen> createState() => _SubmitComplaintScreenState();
}

class _SubmitComplaintScreenState extends State<SubmitComplaintScreen> {
  final TextEditingController _complaintController = TextEditingController();
  final List<String> _images = [];
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    try {
      final picked = await _picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
      if (picked == null) return;
      final appDir = await getApplicationDocumentsDirectory();
      final fileName = '${const Uuid().v4()}.${picked.path.split('.').last}';
      final saved = await File(picked.path).copy('${appDir.path}/$fileName');
      setState(() => _images.add(saved.path));
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Failed to pick image')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const AssetImage("assets/images/background.jpg"),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(Colors.black.withOpacity(0.85), BlendMode.darken),
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Custom Header
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const Text('File Complaint',
                          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
                    ],
                  ),
                  const SizedBox(height: 30),

                  // Display Selected Category
                  const Text("Selected Issue", style: TextStyle(color: Colors.white70, fontSize: 14)),
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.blueAccent.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.blueAccent.withOpacity(0.5)),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.info_outline, color: Colors.blueAccent),
                        const SizedBox(width: 12),
                        Text(widget.category,
                            style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Description Text Field
                  const Text("Describe your problem", style: TextStyle(color: Colors.white70, fontSize: 14)),
                  const SizedBox(height: 10),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white12),
                    ),
                    child: TextField(
                      controller: _complaintController,
                      maxLines: 6,
                      style: const TextStyle(color: Colors.white),
                      decoration: const InputDecoration(
                        hintText: "Type your complaint here...",
                        hintStyle: TextStyle(color: Colors.white24),
                        contentPadding: EdgeInsets.all(20),
                        border: InputBorder.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Attachments Section
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildActionButton(Icons.camera_alt_outlined, "Add Photo", onTap: _pickImage),
                      _buildActionButton(Icons.location_on_outlined, "Location", onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Location capture not implemented')));
                      }),
                    ],
                  ),

                  const SizedBox(height: 50),

                  // Attachments preview
                  if (_images.isNotEmpty)
                    SizedBox(
                      height: 80,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (c, i) => Padding(
                          padding: const EdgeInsets.only(right: 8.0),
                          child: Image.file(File(_images[i]), width: 80, height: 80, fit: BoxFit.cover),
                        ),
                        separatorBuilder: (_, __) => const SizedBox(width: 8),
                        itemCount: _images.length,
                      ),
                    ),
                  const SizedBox(height: 20),

                  // Submit Button
                  SizedBox(
                    width: double.infinity,
                    height: 60,
                    child: ElevatedButton(
                      onPressed: () async {
                        if (_complaintController.text.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Please describe the issue.")),
                          );
                          return;
                        }

                        final repo = await ComplaintRepository.getInstance();
                        final id = const Uuid().v4();
                        final userId = (FirebaseAuth.instance.currentUser?.uid) ?? 'anonymous';
                        final complaint = Complaint(
                          id: id,
                          category: widget.category,
                          description: _complaintController.text.trim(),
                          images: _images,
                          userId: userId,
                        );

                        await repo.save(complaint);

                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => ComplaintSuccessScreen(complaintId: id)),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent.shade700,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                        elevation: 5,
                      ),
                      child: const Text('SUBMIT COMPLAINT',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Helper Widget for Buttons
  Widget _buildActionButton(IconData icon, String label, {required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white24),
            ),
            child: Icon(icon, color: Colors.blueAccent, size: 28),
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
        ],
      ),
    );
  }
}