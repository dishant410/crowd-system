import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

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
    // Show a dummy success dialog for Phase 2
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Check-in Attempt'),
        content: Text('ID: $id'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() => _isScanning = true);
            },
            child: const Text('OK'),
          )
        ],
      )
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Check-in')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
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
                  onPressed: () => _handleCheckIn(_manualIdController.text),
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
