


// import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';

// class ForgotPasswordOtp extends StatefulWidget {
//   const ForgotPasswordOtp({super.key});

//   @override
//   State<ForgotPasswordOtp> createState() => _ForgotPasswordOtpState();
// }

// class _ForgotPasswordOtpState extends State<ForgotPasswordOtp> {
//   final mobileController = TextEditingController();
//   final otpController = TextEditingController();
//   final passwordController = TextEditingController();
//   final confirmPasswordController = TextEditingController();

//   String? verificationId;
//   bool otpSent = false;
//   bool otpVerified = false;
//   bool loading = false;

//   void showMsg(String msg) {
//     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
//   }

//   Future<void> sendOTP() async {
//     final input = mobileController.text.trim();
//     if (input.isEmpty || input.length != 10 || !RegExp(r'^\d{10}$').hasMatch(input)) {
//       showMsg("Please enter a valid 10-digit mobile number");
//       return;
//     }

//     final phone = '+91$input';

//     setState(() => loading = true);

//     await FirebaseAuth.instance.verifyPhoneNumber(
//       phoneNumber: phone,
//       verificationCompleted: (credential) async {
//         await FirebaseAuth.instance.signInWithCredential(credential);
//         setState(() => otpVerified = true);
//         showMsg("Auto login successful");
//       },
//       verificationFailed: (e) {
//         showMsg("Verification failed: ${e.message}");
//         setState(() => loading = false);
//       },
//       codeSent: (verId, _) {
//         setState(() {
//           verificationId = verId;
//           otpSent = true;
//           loading = false;
//         });
//         showMsg("OTP sent");
//       },
//       codeAutoRetrievalTimeout: (verId) {
//         verificationId = verId;
//       },
//       timeout: const Duration(seconds: 60),
//     );
//   }

//   Future<void> verifyOTP() async {
//     if (verificationId == null || otpController.text.trim().length != 6) {
//       showMsg("Enter a valid 6-digit OTP");
//       return;
//     }

//     try {
//       setState(() => loading = true);
//       final credential = PhoneAuthProvider.credential(
//         verificationId: verificationId!,
//         smsCode: otpController.text.trim(),
//       );
//       await FirebaseAuth.instance.signInWithCredential(credential);
//       setState(() => otpVerified = true);
//       showMsg("OTP Verified Successfully");
//     } catch (e) {
//       showMsg("Invalid OTP or Verification Failed");
//     } finally {
//       setState(() => loading = false);
//     }
//   }

//   Future<void> resetPassword() async {
//     final password = passwordController.text.trim();
//     final confirm = confirmPasswordController.text.trim();

//     if (password.isEmpty || confirm.isEmpty) {
//       showMsg("Please fill all fields");
//       return;
//     }
//     if (password != confirm) {
//       showMsg("Passwords do not match");
//       return;
//     }
//     if (password.length < 6) {
//       showMsg("Password must be at least 6 characters");
//       return;
//     }

//     try {
//       setState(() => loading = true);
//       await FirebaseAuth.instance.currentUser?.updatePassword(password);
//       showMsg("Password updated successfully");

//       // Optional: Navigate to login or home
//       // Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => LoginScreen()));

//     } catch (e) {
//       showMsg("Password update failed");
//     } finally {
//       setState(() => loading = false);
//     }
//   }

//   Widget buildTextField(TextEditingController controller, String label,
//       {int? maxLength, bool obscureText = false}) {
//     return TextField(
//       controller: controller,
//       maxLength: maxLength,
//       obscureText: obscureText,
//       keyboardType: obscureText ? TextInputType.text : TextInputType.number,
//       decoration: InputDecoration(
//         labelText: label,
//         border: const OutlineInputBorder(),
//         counterText: '',
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Forgot Password")),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: loading
//             ? const Center(child: CircularProgressIndicator())
//             : Column(
//                 crossAxisAlignment: CrossAxisAlignment.stretch,
//                 children: [
//                   Row(
//                     children: [
//                       Expanded(
//                         child: buildTextField(mobileController, "Mobile No", maxLength: 10),
//                       ),
//                       const SizedBox(width: 10),
//                       ElevatedButton(
//                         onPressed: sendOTP,
//                         child: const Text("Send OTP"),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 16),
//                   if (otpSent)
//                     Row(
//                       children: [
//                         Expanded(
//                           child: buildTextField(otpController, "Enter OTP", maxLength: 6),
//                         ),
//                         const SizedBox(width: 10),
//                         ElevatedButton(
//                           onPressed: verifyOTP,
//                           child: const Text("Verify"),
//                         ),
//                       ],
//                     ),
//                   const SizedBox(height: 16),
//                   if (otpVerified) ...[
//                     buildTextField(passwordController, "New Password", obscureText: true),
//                     const SizedBox(height: 10),
//                     buildTextField(confirmPasswordController, "Confirm Password", obscureText: true),
//                     const SizedBox(height: 16),
//                     ElevatedButton(
//                       onPressed: resetPassword,
//                       child: const Text("Reset Password"),
//                     ),
//                   ]
//                 ],
//               ),
//       ),
//     );
//   }
// }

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
