import 'package:flutter/material.dart';

class ScholarshipScreen extends StatefulWidget {
  static const routeName = '/scholarships';
  @override
  _ScholarshipScreenState createState() => _ScholarshipScreenState();
}

class _ScholarshipScreenState extends State<ScholarshipScreen> {
  final List<Map<String, dynamic>> _items = [
    {'name': 'Merit Scholarship', 'amount': 2000.0, 'date': '2024-12-01'},
    {'name': 'Book Grant', 'amount': 500.0, 'date': '2025-01-10'},
  ];

  void _addDummy() {
    setState(() {
      _items.add({'name': 'New Grant', 'amount': 1000.0, 'date': '2025-02-01'});
    });
  }

  void _delete(int i) {
    setState(() {
      _items.removeAt(i);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Scholarships & Loans'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(12),
        child: DataTable(
          columns: [
            DataColumn(label: Text('Name')),
            DataColumn(label: Text('Amount')),
            DataColumn(label: Text('Date')),
            DataColumn(label: Text('Actions')),
          ],
          rows: _items.asMap().entries.map((entry) {
            final i = entry.key;
            final item = entry.value;
            return DataRow(
              cells: [
                DataCell(Text(item['name'])),
                DataCell(Text('₹${(item['amount'] as double).toStringAsFixed(2)}')),
                DataCell(Text(item['date'])),
                DataCell(Row(
                  children: [
                    IconButton(icon: Icon(Icons.edit), onPressed: () {}),
                    IconButton(icon: Icon(Icons.delete), onPressed: () => _delete(i)),
                  ],
                )),
              ],
            );
          }).toList(),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addDummy,
        child: Icon(Icons.add),
     ),
);
}
}