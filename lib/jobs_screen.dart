import 'package:flutter/material.dart';

class JobsScreen extends StatelessWidget {
  static const routeName = '/jobs';
  final List<Map<String, String>> _jobs = [
    {'title': 'Library Assistant', 'date': '2025-02-10', 'location': 'Campus Library'},
    {'title': 'Tutor - Math', 'date': '2025-02-12', 'location': 'Dept. Noticeboard'},
    {'title': 'Cafeteria Staff', 'date': '2025-02-15', 'location': 'Main Canteen'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Jobs & Workshops'),
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(12),
        itemCount: _jobs.length,
        itemBuilder: (ctx, i) {
          final j = _jobs[i];
          return Card(
            child: ListTile(
              title: Text(j['title']!),
              subtitle: Text('${j['date']} • ${j['location']}'),
              trailing: ElevatedButton(onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Applied (demo)')));
              }, child: Text('Apply')),
            ),
          );
        },
     ),
);
}
}