import 'package:flutter/material.dart';
import 'submit_complaint_screen.dart'; // Iska naam dhyan se check karein

class ComplaintCategoryScreen extends StatefulWidget {
  const ComplaintCategoryScreen({super.key});

  @override
  State<ComplaintCategoryScreen> createState() => _ComplaintCategoryScreenState();
}

class _ComplaintCategoryScreenState extends State<ComplaintCategoryScreen> {
  String selectedCategory = "";

  final List<Map<String, dynamic>> categories = [
    {'name': 'Sewerage', 'icon': Icons.waves, 'color': Colors.brown},
    {'name': 'Street Light', 'icon': Icons.lightbulb, 'color': Colors.amber},
    {'name': 'Water Supply', 'icon': Icons.water_drop, 'color': Colors.blue},
    {'name': 'Waste/Garbage', 'icon': Icons.delete_outline, 'color': Colors.green},
    {'name': 'Electricity', 'icon': Icons.bolt, 'color': Colors.orange},
    {'name': 'Road Repair', 'icon': Icons.construction, 'color': Colors.grey},
    {'name': 'Gas Leakage', 'icon': Icons.gas_meter, 'color': Colors.redAccent},
    {'name': 'Others', 'icon': Icons.more_horiz, 'color': Colors.purple},
  ];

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
            colorFilter: ColorFilter.mode(Colors.black.withOpacity(0.8), BlendMode.darken),
          ),
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 25, vertical: 10),
                child: Text('Select Category', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
              ),
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(20),
                  itemCount: categories.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, crossAxisSpacing: 15, mainAxisSpacing: 15, childAspectRatio: 1.2,
                  ),
                  itemBuilder: (context, index) {
                    bool isSelected = selectedCategory == categories[index]['name'];
                    return GestureDetector(
                      onTap: () => setState(() => selectedCategory = categories[index]['name']),
                      child: Container(
                        decoration: BoxDecoration(
                          color: isSelected ? Colors.blue.withOpacity(0.5) : Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: isSelected ? Colors.white : Colors.white12),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(categories[index]['icon'], color: isSelected ? Colors.white : categories[index]['color'], size: 40),
                            const SizedBox(height: 10),
                            Text(categories[index]['name'], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(25),
                child: SizedBox(
                  width: double.infinity, height: 55,
                  child: ElevatedButton(
                    onPressed: () {
                      if (selectedCategory.isNotEmpty) {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => SubmitComplaintScreen(category: selectedCategory)));
                      }
                    },
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.blueAccent, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
                    child: const Text('CONTINUE', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}