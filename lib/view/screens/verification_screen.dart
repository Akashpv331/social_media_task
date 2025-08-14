import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class OtpVerificationScreen extends StatefulWidget {
  @override
  _OtpVerificationScreenState createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final otpController = TextEditingController();
  String? email;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    email = ModalRoute.of(context)!.settings.arguments as String?;
  }

  Future<void> verifyOtp() async {
    final enteredOtp = otpController.text.trim();
    if (enteredOtp.length != 6 || int.tryParse(enteredOtp) == null) {
      _showError("Please enter a valid 6-digit code");
      return;
    }

    final snapshot = await FirebaseFirestore.instance.collection('otps').doc(email).get();
    final storedOtp = snapshot.data()?['otp'];

    if (storedOtp == enteredOtp) {
      Navigator.pushNamed(context, '/reset', arguments: email);
    } else {
      _showError("Incorrect OTP");
    }
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Verify OTP")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(children: [
          TextField(
            controller: otpController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: 'Enter 6-digit OTP'),
          ),
          SizedBox(height: 20),
          ElevatedButton(onPressed: verifyOtp, child: Text('Verify')),
        ]),
      ),
    );
  }
}