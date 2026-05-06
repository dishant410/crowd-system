import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Dummy values for Phase 2 (UI Implementation)
    const int maxCapacity = 100;
    const int checkedIn = 45;
    const int remaining = maxCapacity - checkedIn;
    
    // Status color calculation
    final double fillPercentage = checkedIn / maxCapacity;
    Color statusColor = Colors.green;
    String statusText = "Safe";
    if (fillPercentage >= 0.9) {
      statusColor = Colors.red;
      statusText = "Full";
    } else if (fillPercentage >= 0.6) {
      statusColor = Colors.orange;
      statusText = "Moderate";
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    const Text('Live Attendance', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildStatBox('Total', checkedIn.toString()),
                        _buildStatBox('Capacity', maxCapacity.toString()),
                        _buildStatBox('Remaining', remaining.toString()),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: statusColor.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        'Status: $statusText',
                        style: TextStyle(color: statusColor, fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: () => Navigator.pushNamed(context, '/checkin'),
                  icon: const Icon(Icons.qr_code_scanner),
                  label: const Text('Check-in'),
                ),
                ElevatedButton.icon(
                  onPressed: () => Navigator.pushNamed(context, '/logs'),
                  icon: const Icon(Icons.list_alt),
                  label: const Text('Logs'),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildStatBox(String label, String value) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }
}
