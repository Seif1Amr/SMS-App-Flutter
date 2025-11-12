import 'package:flutter/material.dart';
import '../services/sms_service.dart';
import '../services/storage_service.dart';

/// NewMessageScreen allows composing a message to a number and sending it.
class NewMessageScreen extends StatefulWidget {
  @override
  _NewMessageScreenState createState() => _NewMessageScreenState();
}

class _NewMessageScreenState extends State<NewMessageScreen> {
  final _addressController = TextEditingController();
  final _bodyController = TextEditingController();
  final SmsService _sms = SmsService();
  final StorageService _storage = StorageService();
  bool _sending = false;

  Future<void> _send() async {
    final address = _addressController.text.trim();
    final body = _bodyController.text.trim();
    if (address.isEmpty || body.isEmpty) return;
    setState(() => _sending = true);
    try {
      await _sms.sendSms(address, body);
      Navigator.of(context).pop();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Send failed: $e')));
    } finally {
      setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('New Message')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: _addressController, decoration: InputDecoration(labelText: 'Phone number')),
            SizedBox(height: 8),
            Expanded(child: TextField(controller: _bodyController, maxLines: null, expands: true, decoration: InputDecoration(labelText: 'Message'))),
            SizedBox(height: 8),
            ElevatedButton(onPressed: _sending ? null : _send, child: _sending ? CircularProgressIndicator() : Text('Send'))
          ],
        ),
      ),
    );
  }
}
