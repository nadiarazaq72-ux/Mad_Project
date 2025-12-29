import 'package:flutter/material.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _messageController = TextEditingController();

  // 🔹 Chat History: Ye list messages ko save rakhegi (Mam ke history wale sawal ka jawab)
  final List<Map<String, dynamic>> _messages = [
    {"text": "Hello! Welcome to SmartCity Support.", "isMe": false, "time": "10:00 AM"},
    {"text": "How can we assist you today?", "isMe": false, "time": "10:01 AM"},
  ];

  void _sendMessage() {
    if (_messageController.text.trim().isEmpty) return;

    // Current time nikalne ke liye
    String currentTime = "${DateTime.now().hour}:${DateTime.now().minute}";

    setState(() {
      // User ka message add karna
      _messages.add({
        "text": _messageController.text,
        "isMe": true,
        "time": currentTime,
      });
    });

    _messageController.clear();

    // Auto-Reply simulation (Taake lage ke koi reply kar raha hai)
    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        _messages.add({
          "text": "Our agent is checking your complaint status. Please wait.",
          "isMe": false,
          "time": currentTime,
        });
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF030C1A), // Dark Background
      body: Stack(
        children: [
          // 1. Background Image (Opacity kam rakhi hai taake chat nazar aaye)
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/background.jpg"),
                fit: BoxFit.cover,
                opacity: 0.15,
              ),
            ),
          ),

          // 2. Main Content
          SafeArea(
            child: Column(
              children: [
                // --- Custom Header (Support Profile) ---
                _buildChatHeader(context),

                // --- Messages Area ---
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(20),
                    itemCount: _messages.length,
                    itemBuilder: (context, index) {
                      return _chatBubble(
                        _messages[index]['text'],
                        _messages[index]['isMe'],
                        _messages[index]['time'],
                      );
                    },
                  ),
                ),

                // --- Input Field Area ---
                _buildInputArea(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Header Widget
  Widget _buildChatHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.05)),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
            onPressed: () => Navigator.pop(context),
          ),
          const CircleAvatar(
            radius: 20,
            backgroundColor: Color(0xFF2AB3C6),
            child: Icon(Icons.support_agent, color: Colors.white),
          ),
          const SizedBox(width: 12),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Support Center", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
              Text("Online (Ahmed Ali)", style: TextStyle(color: Colors.greenAccent, fontSize: 11)),
            ],
          ),
        ],
      ),
    );
  }

  // Chat Bubble Widget
  Widget _chatBubble(String message, bool isMe, String time) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.symmetric(vertical: 5),
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
            decoration: BoxDecoration(
              color: isMe ? const Color(0xFF2AB3C6) : Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.only(
                topLeft: const Radius.circular(15),
                topRight: const Radius.circular(15),
                bottomLeft: isMe ? const Radius.circular(15) : Radius.zero,
                bottomRight: isMe ? Radius.zero : const Radius.circular(15),
              ),
            ),
            child: Text(
              message,
              style: TextStyle(color: isMe ? Colors.white : Colors.white70, fontSize: 14),
            ),
          ),
          Text(time, style: const TextStyle(color: Colors.white24, fontSize: 9)),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  // Input Field Area Widget
  Widget _buildInputArea() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(color: Colors.black.withOpacity(0.3)),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.08),
                borderRadius: BorderRadius.circular(25),
              ),
              child: TextField(
                controller: _messageController,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  hintText: 'Type your message...',
                  hintStyle: TextStyle(color: Colors.white24, fontSize: 14),
                  border: InputBorder.none,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          CircleAvatar(
            backgroundColor: const Color(0xFF2AB3C6),
            child: IconButton(
              icon: const Icon(Icons.send, color: Colors.white, size: 20),
              onPressed: _sendMessage,
            ),
          ),
        ],
      ),
    );
  }
}