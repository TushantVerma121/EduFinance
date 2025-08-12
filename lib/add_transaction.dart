import 'package:flutter/material.dart';

class AddTransactionScreen extends StatefulWidget {
  static const routeName = '/add-transaction';
  @override
  _AddTransactionScreenState createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  final _amountCtrl = TextEditingController();
  String _category = 'Food';
  DateTime _selectedDate = DateTime.now();

  void _presentDatePicker() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  void _save() {
    if (_amountCtrl.text.isEmpty) return;
    final amount = double.tryParse(_amountCtrl.text);
    if (amount == null) return;
    // For demo: just show snackbar
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Saved ₹${amount.toStringAsFixed(2)} ($_category)')));
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Expense / Income'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _amountCtrl,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(labelText: 'Amount (₹)'),
            ),
            SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: _category,
                    items: ['Food', 'Books', 'Rent', 'Transport', 'Other'].map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                    onChanged: (v) => setState(() => _category = v ?? 'Food'),
                    decoration: InputDecoration(labelText: 'Category'),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: TextButton.icon(
                    onPressed: _presentDatePicker,
                    icon: Icon(Icons.calendar_today),
                    label: Text('${_selectedDate.toLocal()}'.split(' ')[0]),
                  ),
                ),
              ],
            ),
            SizedBox(height: 24),
            ElevatedButton(onPressed: _save, child: Text('Save')),
          ],
        ),
     ),
);
}
}