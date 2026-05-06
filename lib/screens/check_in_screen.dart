import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:provider/provider.dart';
import '../providers/event_provider.dart';

class CheckInScreen extends StatefulWidget {
  const CheckInScreen({Key? key}) : super(key: key);

  @override
  _CheckInScreenState createState() => _CheckInScreenState();
}

class _CheckInScreenState extends State<CheckInScreen> {
  final _manualIdController = TextEditingController();
  bool _isScanning = false;

  void _handleCheckIn(String id) {
    if (id.isEmpty) return;
    
    final provider = Provider.of<EventProvider>(context, listen: false);
    final error = provider.checkInParticipant(id);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(error == null ? 'Success' : 'Check-in Failed'),
        content: Text(error == null ? 'Participant $id checked in successfully.' : error),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _manualIdController.clear();
              if (provider.remainingCapacity > 0) {
                setState(() => _isScanning = true);
              } else {
                setState(() => _isScanning = false);
              }
            },
            child: const Text('OK'),
          )
        ],
      )
    );
  }

  @override
  Widget build(BuildContext context) {
    final remaining = context.select((EventProvider p) => p.remainingCapacity);
    
    return Scaffold(
      appBar: AppBar(title: const Text('Check-in')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            if (remaining <= 0)
               Container(
                 padding: const EdgeInsets.all(12),
                 color: Colors.red.withOpacity(0.2),
                 child: const Text('Event is at full capacity.', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
               )
            else
              Expanded(
                child: _isScanning
                    ? MobileScanner(
                        onDetect: (capture) {
                          final List<Barcode> barcodes = capture.barcodes;
                          for (final barcode in barcodes) {
                            if (barcode.rawValue != null) {
                              setState(() => _isScanning = false);
                              _handleCheckIn(barcode.rawValue!);
                              break;
                            }
                          }
                        },
                      )
                    : Center(
                        child: ElevatedButton.icon(
                          onPressed: () => setState(() => _isScanning = true),
                          icon: const Icon(Icons.camera_alt),
                          label: const Text('Start QR Scanner'),
                        ),
                      ),
              ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _manualIdController,
                    decoration: const InputDecoration(
                      labelText: 'Manual ID Entry',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                ElevatedButton(
                  onPressed: remaining > 0 ? () => _handleCheckIn(_manualIdController.text) : null,
                  child: const Text('Submit'),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
