import 'package:flutter/material.dart';
import '../models/message.dart';

/// MessageBubble shows a single message UI (sent or received).
class MessageBubble extends StatelessWidget {
  final Message message;
  MessageBubble({required this.message});

  @override
  Widget build(BuildContext context) {
    final align = message.isSent ? CrossAxisAlignment.end : CrossAxisAlignment.start;
    final color = message.isSent ? Theme.of(context).colorScheme.primary : Colors.grey[300];
    final textColor = message.isSent ? Colors.white : Colors.black87;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
      child: Column(
        crossAxisAlignment: align,
        children: [
          Container(
            decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(8)),
            padding: EdgeInsets.all(12),
            child: Text(message.body, style: TextStyle(color: textColor)),
          ),
          SizedBox(height: 4),
          Text(_formatTime(message.timestamp), style: TextStyle(fontSize: 11, color: Colors.grey)),
        ],
      ),
    );
  }

  String _formatTime(DateTime dt) {
    final h = dt.hour.toString().padLeft(2, '0');
    final m = dt.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }
}
