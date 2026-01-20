import 'package:flutter/material.dart';
import '../models/chat_message.dart';
import '../services/api_service.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final controller = TextEditingController();
  final List<ChatMessage> messages = [];
  bool loading = false;

  Future<void> send() async {
    final text = controller.text.trim();
    if (text.isEmpty) return;

    setState(() {
      messages.add(ChatMessage(text: text, isUser: true));
      loading = true;
    });

    controller.clear();

    final reply = await ApiService.sendMessage(text);

    setState(() {
      messages.add(ChatMessage(text: reply, isUser: false));
      loading = false;
    });
  }

  @override
Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: Colors.grey[100],
    appBar: AppBar(
      title: const Text("Local AI Chat"),
      centerTitle: true,
      elevation: 2,
      backgroundColor: Colors.blueAccent,
      shadowColor: Colors.blueAccent.withOpacity(0.5),
    ),
    body: SafeArea(
      child: Column(
        children: [
          // Chat messages
          Expanded(
            child: ListView.builder(
              reverse: true,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              itemCount: messages.length,
              itemBuilder: (_, i) {
                final msg = messages[messages.length - 1 - i]; // newest at bottom
                return Align(
  alignment: msg.isUser
      ? Alignment.centerRight
      : Alignment.centerLeft,
  child: Container(
    margin: const EdgeInsets.symmetric(vertical: 6),
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    constraints: BoxConstraints(
        maxWidth: MediaQuery.of(context).size.width * 0.75),
    decoration: BoxDecoration(
      gradient: msg.isUser
          ? const LinearGradient(
              colors: [Colors.blueAccent, Colors.lightBlueAccent])
          : LinearGradient(
              colors: [Colors.grey.shade300, Colors.grey.shade200]),
      borderRadius: BorderRadius.only(
        topLeft: const Radius.circular(16),
        topRight: const Radius.circular(16),
        bottomLeft: Radius.circular(msg.isUser ? 16 : 0),
        bottomRight: Radius.circular(msg.isUser ? 0 : 16),
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.black12,
          blurRadius: 4,
          offset: const Offset(2, 2),
        ),
      ],
    ),
    child: Text(
      msg.text,
      style: TextStyle(
          color: msg.isUser ? Colors.white : Colors.black87,
          fontSize: 16),
    ),
  ),
);

              },
            ),
          ),

          // Loading indicator
          if (loading)
            const LinearProgressIndicator(
              minHeight: 3,
              color: Colors.blueAccent,
            ),

          // Input bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 8,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: InputDecoration(
                      hintText: "Ask something...",
                      contentPadding:
                          const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: BorderSide.none,
                      ),
                      fillColor: Colors.grey[200],
                      filled: true,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                CircleAvatar(
                  radius: 24,
                  backgroundColor: Colors.blueAccent,
                  child: IconButton(
                    icon: const Icon(Icons.send, color: Colors.white),
                    onPressed: send,
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
}
 