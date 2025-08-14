


import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:main_project_ziya/view/screens/socialmedia_page.dart'; 
import 'package:main_project_ziya/view/screens/signup.dart';

class MobileOtpLoginScreen extends StatefulWidget {
  const MobileOtpLoginScreen({super.key});

  @override
  State<MobileOtpLoginScreen> createState() => _MobileOtpLoginScreenState();
}

class _MobileOtpLoginScreenState extends State<MobileOtpLoginScreen> {
  final phoneController = TextEditingController();
  final otpController = TextEditingController();
  String? verificationId;
  bool codeSent = false;
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("OTP Login")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: "Mobile Number",
                prefixIcon: Icon(Icons.phone),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            if (codeSent)
              TextField(
                controller: otpController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "OTP",
                  prefixIcon: Icon(Icons.lock),
                  border: OutlineInputBorder(),
                ),
              ),
            const SizedBox(height: 24),

            ElevatedButton(
              onPressed: isLoading ? null : (codeSent ? verifyOtp : sendOtp),
              child: isLoading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : Text(codeSent ? "Verify OTP" : "Send OTP"),
            ),
            const SizedBox(height: 16),

            if (!codeSent)
              TextButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const SignUpScreen()));
                },
                child: const Text("Don't have an account? Sign Up"),
              ),
          ],
        ),
      ),
    );
  }

  void sendOtp() async {
    final phone = phoneController.text.trim();
    if (phone.length != 10) {
      showError("Enter a valid 10-digit number");
      return;
    }

    setState(() => isLoading = true);

    await FirebaseAuth.instance.verifyPhoneNumber(
      phoneNumber: "+91$phone",
      verificationCompleted: (credential) async {
        await FirebaseAuth.instance.signInWithCredential(credential);
        goToNextScreen();
      },
      verificationFailed: (e) {
        showError("OTP Failed: ${e.message}");
        setState(() => isLoading = false);
      },
      codeSent: (verId, _) {
        setState(() {
          verificationId = verId;
          codeSent = true;
          isLoading = false;
        });
        showSuccess("OTP sent");
      },
      codeAutoRetrievalTimeout: (verId) {
        verificationId = verId;
        setState(() => isLoading = false);
      },
    );
  }

  void verifyOtp() async {
    final otp = otpController.text.trim();
    if (otp.length != 6) {
      showError("Enter 6-digit OTP");
      return;
    }

    setState(() => isLoading = true);

    try {
      final credential = PhoneAuthProvider.credential(
        verificationId: verificationId!,
        smsCode: otp,
      );
      await FirebaseAuth.instance.signInWithCredential(credential);
      goToNextScreen();
    } catch (e) {
      showError("Verification failed");
    }

    setState(() => isLoading = false);
  }

  void goToNextScreen() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const HomePage()),
      (route) => false,
    );
  }

  void showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  void showSuccess(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.green),
    );
  }
}
