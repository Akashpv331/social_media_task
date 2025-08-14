
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'dart:math';

class ForgotPasswordOtp extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();

  Future<void> sendOtp(String email) async {
    final otp = (Random().nextInt(900000) + 100000).toString();
    await FirebaseFirestore.instance.collection('otps').doc(email).set({
      'otp': otp,
      'timestamp': DateTime.now(),
    });
    print("OTP for $email: $otp");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Forgot Password')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: emailController,
              decoration: InputDecoration(labelText: 'Enter registered email'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                final email = emailController.text.trim();
                try {
                  await sendOtp(email);
                
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    Navigator.pushNamed(context, '/otp', arguments: email);
                  });
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Failed to send OTP: $e")),
                  );
                }
              },
              child: Text('Send OTP'),
            ),
          ],
        ),
      ),
    );
  }
}
