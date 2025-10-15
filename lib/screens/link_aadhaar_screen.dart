import 'package:flutter/material.dart';
import '../api/api_service.dart';

class LinkAadhaarScreen extends StatefulWidget {
  const LinkAadhaarScreen({super.key});

  @override
  _LinkAadhaarScreenState createState() => _LinkAadhaarScreenState();
}

class _LinkAadhaarScreenState extends State<LinkAadhaarScreen> {
  final _aadhaarController = TextEditingController();
  final ApiService _apiService = ApiService();
  bool _isLoading = false;

  Future<void> _handleAadhaarSubmit() async {
    if (_aadhaarController.text.isEmpty) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final otpSent = await _apiService.sendAadhaarOtp(_aadhaarController.text);
      if (otpSent && mounted) {
        _showOtpDialog();
      }
    } catch (e) {
      // Handle error, e.g., show a snackbar
    } finally {
       if(mounted) {
          setState(() {
            _isLoading = false;
          });
      }
    }
  }

  void _showOtpDialog() {
    final otpController = TextEditingController();
    showDialog(
      context: context,
      builder: (BuildContext context) {
        bool isVerifying = false;
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('OTP Verification'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('An OTP has been sent to your registered mobile number.'),
                  const SizedBox(height: 16),
                  TextField(
                    controller: otpController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Enter OTP',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: isVerifying ? null : () async {
                    setDialogState(() {
                      isVerifying = true;
                    });
                    final success = await _apiService.verifyAadhaarOtp(otpController.text);
                    if (mounted) {
                       Navigator.of(context).pop(); // Close the dialog
                       ScaffoldMessenger.of(context).showSnackBar(
                         SnackBar(
                           content: Text(success ? 'Aadhaar linked successfully!' : 'Invalid OTP. Please try again.'),
                           backgroundColor: success ? Colors.green : Colors.red,
                         ),
                       );
                    }
                  },
                  child: isVerifying ? const CircularProgressIndicator(strokeWidth: 2) : const Text('Verify'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Link Aadhaar Card'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              'Please enter your Aadhaar number to link it with your profile for faster verification and benefit disbursal.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _aadhaarController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Aadhaar Number',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _isLoading ? null : _handleAadhaarSubmit,
              child: _isLoading ? const CircularProgressIndicator() : const Text('Send OTP'),
            ),
          ],
        ),
      ),
    );
  }
}
