import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/event_provider.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: Consumer<EventProvider>(
        builder: (context, eventProvider, child) {
          final event = eventProvider.currentEvent;
          if (event == null) {
            return const Center(child: Text('No event set up.'));
          }

          final int maxCapacity = event.maxCapacity;
          final int checkedIn = eventProvider.checkedInCount;
          final int remaining = eventProvider.remainingCapacity;
          
          double fillPercentage = maxCapacity > 0 ? checkedIn / maxCapacity : 0;
          Color statusColor = Colors.green;
          String statusText = "Safe";
          if (fillPercentage >= 0.9) {
            statusColor = Colors.red;
            statusText = "Full";
          } else if (fillPercentage >= 0.6) {
            statusColor = Colors.orange;
            statusText = "Moderate";
          }

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Text(
                  event.name,
                  style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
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
                      onPressed: remaining > 0 ? () => Navigator.pushNamed(context, '/checkin') : null,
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
          );
        },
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
