import 'package:flutter/material.dart';
import '../models/conversation.dart';
import '../widgets/message_bubble.dart';
import '../services/sms_service.dart';
import '../services/storage_service.dart';

/// ChatScreen displays messages for a conversation and allows sending new messages.
class ChatScreen extends StatefulWidget {
  final Conversation conversation;
  ChatScreen({required this.conversation});

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _controller = TextEditingController();
  final SmsService _sms = SmsService();
  final StorageService _storage = StorageService();

  void _send() async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    await _sms.sendSms(widget.conversation.address, text);
    setState(() {
      _controller.clear();
      // reload from storage
      final conv = _storage.createConversationFor(widget.conversation.address);
    });
  }

  @override
  Widget build(BuildContext context) {
    final conv = _storage.createConversationFor(widget.conversation.address);
    // For simplicity we read messages from the passed conversation. In a production app
    // we'd listen to box updates and rebuild automatically.
    final messages = widget.conversation.messages;

    return Scaffold(
      appBar: AppBar(title: Text(widget.conversation.address)),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              reverse: true,
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final msg = messages[messages.length - 1 - index];
                return MessageBubble(message: msg);
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(child: TextField(controller: _controller, decoration: InputDecoration(hintText: 'Message'))),
                IconButton(icon: Icon(Icons.send), onPressed: _send)
              ],
            ),
          )
        ],
      ),
    );
  }
}
