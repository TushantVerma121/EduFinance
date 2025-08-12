import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  static const routeName = '/settings';
  final void Function(bool) onToggleTheme;
  SettingsScreen({required this.onToggleTheme});

  @override
  _SettingsScreenState createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _dark = false;
  String _currency = 'INR';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Settings'),
      ),
      body: ListView(
        children: [
          SwitchListTile(
            title: Text('Dark Mode'),
            value: _dark,
            onChanged: (v) {
              setState(() => _dark = v);
              widget.onToggleTheme(v);
            },
          ),
          ListTile(
            title: Text('Currency'),
            trailing: DropdownButton<String>(
              value: _currency,
              items: ['INR','USD','EUR'].map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
              onChanged: (v) => setState(() => _currency = v ?? 'INR'),
            ),
          ),
          ListTile(
            title: Text('Clear All Data'),
            trailing: TextButton(onPressed: () {
              showDialog(context: context, builder: (ctx) => AlertDialog(
                title: Text('Clear data?'),
                content: Text('This will clear demo data only.'),
                actions: [
                  TextButton(onPressed: () => Navigator.of(ctx).pop(), child: Text('Cancel')),
                  TextButton(onPressed: () {
                    Navigator.of(ctx).pop();
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Data cleared (demo)')));
                  }, child: Text('Clear')),
                ],
              ));
            }, child: Text('Clear')),
          ),
        ],
     ),
);
}
}