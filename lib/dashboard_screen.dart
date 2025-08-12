import 'package:flutter/material.dart';
import 'add_transaction.dart';
import 'scholarship_screen.dart';
import 'jobs_screen.dart';
import 'settings_screen.dart';
import 'about_screen.dart';

class DashboardScreen extends StatefulWidget {
  static const routeName = '/dashboard';
  final void Function(bool) onToggleTheme;
  DashboardScreen({required this.onToggleTheme});

  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedBottom = 0;

  final List<Map<String, dynamic>> _transactions = [
    {'title': 'Books', 'amount': 1200.0, 'date': '2025-01-12'},
    {'title': 'Cafeteria', 'amount': 200.0, 'date': '2025-01-13'},
    {'title': 'Rent', 'amount': 5000.0, 'date': '2025-01-01'},
  ];

  void _openAddTransaction() {
    Navigator.of(context).pushNamed(AddTransactionScreen.routeName);
  }

  Widget _buildDrawer() {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(child: Text('EduFinance', style: TextStyle(fontSize: 22))),
          ListTile(
            leading: Icon(Icons.dashboard),
            title: Text('Dashboard'),
            onTap: () => Navigator.of(context).pop(),
          ),
          ListTile(
            leading: Icon(Icons.school),
            title: Text('Scholarships & Loans'),
            onTap: () => Navigator.of(context).pushNamed(ScholarshipScreen.routeName),
          ),
          ListTile(
            leading: Icon(Icons.work),
            title: Text('Jobs & Workshops'),
            onTap: () => Navigator.of(context).pushNamed(JobsScreen.routeName),
          ),
          ListTile(
            leading: Icon(Icons.settings),
            title: Text('Settings'),
            onTap: () => Navigator.of(context).pushNamed(SettingsScreen.routeName),
          ),
          ListTile(
            leading: Icon(Icons.info),
            title: Text('About'),
            onTap: () => Navigator.of(context).pushNamed(AboutScreen.routeName),
          ),
        ],
      ),
    );
  }

  Widget _dashboardBody() {
    double totalExpenses = _transactions.fold(0.0, (t, e) => t + (e['amount'] as double));
    double scholarships = 2500.0; // dummy
    double balance = scholarships - totalExpenses;

    return SingleChildScrollView(
      padding: EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Summary cards
          Row(
            children: [
              Expanded(
                child: Card(
                  child: Padding(
                    padding: EdgeInsets.all(12),
                    child: Column(
                      children: [Text('Total Expenses'), SizedBox(height: 6), Text('₹${totalExpenses.toStringAsFixed(2)}', style: TextStyle(fontWeight: FontWeight.bold))],
                    ),
                  ),
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: Card(
                  child: Padding(
                    padding: EdgeInsets.all(12),
                    child: Column(
                      children: [Text('Scholarships'), SizedBox(height: 6), Text('₹${scholarships.toStringAsFixed(2)}', style: TextStyle(fontWeight: FontWeight.bold))],
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          Card(
            child: ListTile(
              title: Text('Current Balance'),
              subtitle: Text(balance >= 0 ? 'You are positive' : 'Budget shortfall'),
              trailing: Text('₹${balance.toStringAsFixed(2)}', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
          SizedBox(height: 12),
          // Placeholder for chart
          Card(
            child: Container(
              height: 160,
              alignment: Alignment.center,
              child: Text('Expense Distribution Chart (placeholder)'),
            ),
          ),
          SizedBox(height: 12),
          Text('Recent Transactions', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ..._transactions.map((tx) => Card(
            child: ListTile(
              title: Text(tx['title']),
              subtitle: Text(tx['date']),
              trailing: Text('₹${(tx['amount'] as double).toStringAsFixed(2)}'),
            ),
          )).toList(),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _dashboardBody(),
      Center(child: Text('Expenses (Tab)')),
      Center(child: Text('Scholarships (Tab)')),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('EduFinance'),
      ),
      drawer: _buildDrawer(),
      body: pages[_selectedBottom],
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddTransaction,
        child: Icon(Icons.add),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedBottom,
        onTap: (i) => setState(() => _selectedBottom = i),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Expenses'),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: 'Scholarships'),
        ],
     ),
);
}
}