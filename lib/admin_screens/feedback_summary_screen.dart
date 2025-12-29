import 'package:flutter/material.dart';

class FeedbackSummaryScreen extends StatelessWidget {
  const FeedbackSummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF030C1A),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  IconButton(icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20), onPressed: () => Navigator.pop(context)),
                  const Text("USER FEEDBACK", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                ],
              ),
            ),

            // Average Rating Card
            Container(
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFF2AB3C6), Color(0xFF11A6CF)]),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("4.8", style: TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.bold)),
                      Text("Overall Rating", style: TextStyle(color: Colors.white70, fontSize: 14)),
                    ],
                  ),
                  Icon(Icons.star_rounded, color: Colors.white, size: 60),
                ],
              ),
            ),

            const Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("RECENT COMMENTS", style: TextStyle(color: Colors.white38, fontSize: 12, fontWeight: FontWeight.bold)),
                    SizedBox(height: 20),
                    // Dummy Feedback List
                    _FeedbackTile("Ali Khan", "The app interface is very smooth!", 5),
                    _FeedbackTile("Sana Ahmed", "Street light issue resolved quickly.", 4),
                    _FeedbackTile("Zeeshan", "Very helpful for city complaints.", 5),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeedbackTile extends StatelessWidget {
  final String name, comment;
  final int rating;
  const _FeedbackTile(this.name, this.comment, this.rating);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.05), borderRadius: BorderRadius.circular(15)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(name, style: const TextStyle(color: Color(0xFF2AB3C6), fontWeight: FontWeight.bold)),
              Row(children: List.generate(5, (i) => Icon(Icons.star, size: 12, color: i < rating ? Colors.amber : Colors.white12))),
            ],
          ),
          const SizedBox(height: 8),
          Text(comment, style: const TextStyle(color: Colors.white70, fontSize: 13)),
        ],
      ),
    );
  }
}