import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  static const routeName = '/about';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('About EduFinance'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('EduFinance', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('Version: 0.1.0'),
            SizedBox(height: 12),
            Text('Purpose:', style: TextStyle(fontWeight: FontWeight.bold)),
            Text('Helps students track loans, scholarships, and daily expenses. Also lists campus job opportunities and workshops.'),
            SizedBox(height: 12),
            Text('Developed by: Your Name'),
          ],
        ),
     ),
);
}
}