import 'package:flutter/material.dart';

class LogsScreen extends StatefulWidget {
  const LogsScreen({Key? key}) : super(key: key);

  @override
  _LogsScreenState createState() => _LogsScreenState();
}

class _LogsScreenState extends State<LogsScreen> {
  final _searchController = TextEditingController();
  
  // Dummy data for Phase 2
  final List<Map<String, String>> _allLogs = [
    {'id': 'P-101', 'time': '10:00 AM', 'status': 'Checked In'},
    {'id': 'P-102', 'time': '10:05 AM', 'status': 'Checked In'},
    {'id': 'P-103', 'time': '10:15 AM', 'status': 'Checked In'},
  ];
  
  List<Map<String, String>> _filteredLogs = [];

  @override
  void initState() {
    super.initState();
    _filteredLogs = _allLogs;
  }

  void _filterLogs(String query) {
    setState(() {
      _filteredLogs = _allLogs
          .where((log) =>
              log['id']!.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search & Logs')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _searchController,
              decoration: const InputDecoration(
                labelText: 'Search by Participant ID',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: _filterLogs,
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: _filteredLogs.length,
                itemBuilder: (context, index) {
                  final log = _filteredLogs[index];
                  return ListTile(
                    leading: const CircleAvatar(child: Icon(Icons.person)),
                    title: Text('ID: \${log['id']}'),
                    subtitle: Text('Time: \${log['time']}'),
                    trailing: Text(log['status']!, style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
