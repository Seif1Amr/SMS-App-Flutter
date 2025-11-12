import 'package:flutter/material.dart';
import '../services/storage_service.dart';
import '../models/conversation.dart';
import '../widgets/conversation_tile.dart';
import 'new_message_screen.dart';
import 'chat_screen.dart';

/// HomeScreen shows a list of conversations and allows composing a new message.
class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final StorageService storage = StorageService();
  List<Conversation> _conversations = [];

  @override
  void initState() {
    super.initState();
    _loadConversations();
  }

  void _loadConversations() {
    setState(() {
      _conversations = storage.getConversations();
      // sort by last message timestamp
      _conversations.sort((a, b) {
        final at = a.messages.isNotEmpty ? a.messages.last.timestamp : DateTime.fromMillisecondsSinceEpoch(0);
        final bt = b.messages.isNotEmpty ? b.messages.last.timestamp : DateTime.fromMillisecondsSinceEpoch(0);
        return bt.compareTo(at);
      });
    });
  }

  Future<void> _onCompose() async {
    await Navigator.of(context).push(MaterialPageRoute(builder: (_) => NewMessageScreen()));
    _loadConversations();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Messages')),
      body: RefreshIndicator(
        onRefresh: () async => _loadConversations(),
        child: ListView.builder(
          itemCount: _conversations.length,
          itemBuilder: (context, index) {
            final conv = _conversations[index];
            return ConversationTile(
              conversation: conv,
              onTap: () async {
                await Navigator.of(context).push(MaterialPageRoute(builder: (_) => ChatScreen(conversation: conv)));
                _loadConversations();
              },
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _onCompose,
        child: Icon(Icons.message),
      ),
    );
  }
}
