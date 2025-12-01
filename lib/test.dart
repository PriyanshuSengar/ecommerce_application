import 'package:flutter/material.dart';

class ChatInput extends StatefulWidget {
  const ChatInput({super.key});

  @override
  State<ChatInput> createState() => _ChatInputState();
}

class _ChatInputState extends State<ChatInput> {
  final TextEditingController _controller = TextEditingController();
  bool isTyping = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      setState(() {
        isTyping = _controller.text.trim().isNotEmpty;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _controller,
            decoration: const InputDecoration(
              hintText: "Type a message...",
            ),
          ),
        ),

        // 👇 Show only when user types something
        isTyping
            ? IconButton(
                icon: const Icon(Icons.send),
                onPressed: () {
                  // your sending logic here
                  print("Message Sent: ${_controller.text}");
                  _controller.clear();
                  setState(() {
                    isTyping = false;
                  });
                },
              )
            : const SizedBox(), // remains empty when not typing
      ],
    );
  }
}
