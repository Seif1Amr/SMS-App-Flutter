import 'package:hive/hive.dart';

// Hive TypeId for Message. Keep stable across releases.
const int MESSAGE_TYPE_ID = 0;

/// Message model representing a single SMS message.
class Message {
  String id;
  String address; // phone number
  String body;
  bool isSent; // true if message was sent by the device
  DateTime timestamp;

  Message({
    required this.id,
    required this.address,
    required this.body,
    required this.isSent,
    required this.timestamp,
  });
}

/// Manual Hive TypeAdapter for Message to avoid code generation.
class MessageAdapter extends TypeAdapter<Message> {
  @override
  final int typeId = MESSAGE_TYPE_ID;

  @override
  Message read(BinaryReader reader) {
    final id = reader.readString();
    final address = reader.readString();
    final body = reader.readString();
    final isSent = reader.readBool();
    final timestamp = DateTime.fromMillisecondsSinceEpoch(reader.readInt());
    return Message(
      id: id,
      address: address,
      body: body,
      isSent: isSent,
      timestamp: timestamp,
    );
  }

  @override
  void write(BinaryWriter writer, Message obj) {
    writer.writeString(obj.id);
    writer.writeString(obj.address);
    writer.writeString(obj.body);
    writer.writeBool(obj.isSent);
    writer.writeInt(obj.timestamp.millisecondsSinceEpoch);
  }
}
