import 'package:flutter/material.dart';

class ContactDetailsPage extends StatelessWidget {
  final String contactName;
  const ContactDetailsPage({super.key, required this.contactName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Contact Details')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              backgroundColor: Color.fromARGB(255, 26, 71, 150),
              child: Text(
                contactName[0],
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            SizedBox(height: 12),
            Text(
              contactName,
              style: TextStyle(color: Colors.grey[800], fontSize: 16),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Back to Contacts from $contactName'),
            ),
          ],
        ),
      ),
    );
  }
}
