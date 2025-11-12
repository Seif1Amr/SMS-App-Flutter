import 'package:flutter/material.dart';
import '../models/conversation.dart';

/// ConversationTile shows a single conversation entry with preview.
class ConversationTile extends StatelessWidget {
  final Conversation conversation;
  final VoidCallback? onTap;
  ConversationTile({required this.conversation, this.onTap});

  @override
  Widget build(BuildContext context) {
    final preview = conversation.messages.isNotEmpty ? conversation.messages.last.body : '';
    final subtitle = preview.length > 40 ? preview.substring(0, 40) + '…' : preview;
    return ListTile(
      title: Text(conversation.address),
      subtitle: Text(subtitle),
      onTap: onTap,
    );
  }
}
