import 'message.dart';
import 'package:hive/hive.dart';

const int CONVERSATION_TYPE_ID = 1;

/// Conversation model represents a thread of messages for a single address.
class Conversation {
  String id; // can be the address or an UUID
  String address; // phone number
  List<Message> messages;

  Conversation({required this.id, required this.address, List<Message>? messages})
      : messages = messages ?? [];
}

/// Manual Hive adapter for Conversation.
class ConversationAdapter extends TypeAdapter<Conversation> {
  @override
  final int typeId = CONVERSATION_TYPE_ID;

  @override
  Conversation read(BinaryReader reader) {
    final id = reader.readString();
    final address = reader.readString();
    final messageCount = reader.readInt();
    final messages = <Message>[];
    for (var i = 0; i < messageCount; i++) {
      final msg = reader.read() as Message;
      messages.add(msg);
    }
    return Conversation(id: id, address: address, messages: messages);
  }

  @override
  void write(BinaryWriter writer, Conversation obj) {
    writer.writeString(obj.id);
    writer.writeString(obj.address);
    writer.writeInt(obj.messages.length);
    for (final m in obj.messages) {
      writer.write(m);
    }
  }
}
