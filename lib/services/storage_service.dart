import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'dart:async';
import '../models/message.dart';
import '../models/conversation.dart';
import 'package:uuid/uuid.dart';

/// StorageService abstracts Hive initialization and CRUD operations.
class StorageService {
  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();

  static const String conversationBox = 'conversations';

  Future<void> init() async {
    // Initialize Hive and register adapters
    await Hive.initFlutter();
    Hive.registerAdapter(MessageAdapter());
    Hive.registerAdapter(ConversationAdapter());
    await Hive.openBox<Conversation>(conversationBox);
    // Seed sample data if empty to support testing on emulators
    await seedSampleDataIfEmpty();
  }

  Box<Conversation> get _box => Hive.box<Conversation>(conversationBox);

  /// Returns all conversations stored locally.
  List<Conversation> getConversations() {
    return _box.values.toList();
  }

  /// Create a new conversation if not exists and return it.
  Future<Conversation> createConversationFor(String address) async {
    // Use address as id for simplicity
    final id = address;
    if (_box.containsKey(id)) return _box.get(id)!;
    final conv = Conversation(id: id, address: address, messages: []);
    await _box.put(id, conv);
    return conv;
  }

  Future<void> deleteConversation(String id) async {
    await _box.delete(id);
  }

  Future<void> addMessage(String convId, Message message) async {
    final conv = _box.get(convId);
    if (conv == null) {
      final newConv = Conversation(id: convId, address: message.address, messages: [message]);
      await _box.put(convId, newConv);
    } else {
      conv.messages.add(message);
      await _box.put(convId, conv);
    }
  }

  /// Delete single message by id within a conversation.
  Future<void> deleteMessage(String convId, String messageId) async {
    final conv = _box.get(convId);
    if (conv == null) return;
    conv.messages.removeWhere((m) => m.id == messageId);
    await _box.put(convId, conv);
  }

  /// Simple helper to create a Message object with uuid
  Message createMessage({required String address, required String body, required bool isSent}) {
    final id = Uuid().v4();
    return Message(id: id, address: address, body: body, isSent: isSent, timestamp: DateTime.now());
  }

  /// Adds sample conversations/messages when the box is empty.
  Future<void> seedSampleDataIfEmpty() async {
    if (_box.isNotEmpty) return;
    final sample1 = Conversation(id: '555-0100', address: '555-0100', messages: [
      createMessage(address: '555-0100', body: 'Welcome to Local SMS!', isSent: false),
      createMessage(address: '555-0100', body: 'This is a seeded reply.', isSent: true),
    ]);
    final sample2 = Conversation(id: '555-0111', address: '555-0111', messages: [
      createMessage(address: '555-0111', body: 'Hello from sample 2', isSent: false),
    ]);
    await _box.put(sample1.id, sample1);
    await _box.put(sample2.id, sample2);
  }
}
