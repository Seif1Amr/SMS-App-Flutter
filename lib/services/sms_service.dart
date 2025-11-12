import 'dart:async';
import 'package:permission_handler/permission_handler.dart';
import 'package:telephony/telephony.dart';
import '../services/storage_service.dart';
import '../models/message.dart';

/// SmsService handles sending and receiving SMS messages.
class SmsService {
  final Telephony telephony = Telephony.instance;
  final StorageService storage = StorageService();

  Future<bool> requestPermissions() async {
    final status = await Permission.sms.request();
    return status.isGranted;
  }

  /// Initialize listeners for incoming SMS.
  Future<void> init() async {
    final granted = await requestPermissions();
    if (!granted) return;

    telephony.listenIncomingSms(onNewMessage: _onMessage, listenInBackground: true);
  }

  void _onMessage(SmsMessage message) async {
    // Convert SmsMessage to local Message model and store it
    final msg = storage.createMessage(address: message.address ?? 'unknown', body: message.body ?? '', isSent: false);
    await storage.addMessage(message.address ?? message.address ?? 'unknown', msg);
  }

  Future<void> sendSms(String address, String body) async {
    try {
      await telephony.sendSms(to: address, message: body);
      final msg = storage.createMessage(address: address, body: body, isSent: true);
      await storage.addMessage(address, msg);
    } catch (e) {
      // In production, surface an error to UI
      print('sendSms error: $e');
      rethrow;
    }
  }
}
