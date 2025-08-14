import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ResetPasswordScreen extends StatefulWidget {
  @override
  _ResetPasswordScreenState createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final newPass = TextEditingController();
  final confirmPass = TextEditingController();
  String? email;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    email = ModalRoute.of(context)!.settings.arguments as String?;
  }

  Future<void> _resetPassword() async {
    final pass = newPass.text.trim();
    final confirm = confirmPass.text.trim();

    if (!RegExp(r'[A-Z]').hasMatch(pass)) {
      _showError("Please add at least one capital letter");
      return;
    }
    if (!RegExp(r'[&@#]').hasMatch(pass)) {
      _showError("Password must include at least one special character: & @ #");
      return;
    }
    if (pass.length < 6) {
      _showError("Password must be at least 6 characters");
      return;
    }
    if (pass != confirm) {
      _showError("Passwords do not match. Please enter correctly");
      return;
    }

    await FirebaseAuth.instance.sendPasswordResetEmail(email: email!);

    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Password reset email sent. Please log in.")));
    Navigator.pushReplacementNamed(context, '/login');
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Reset Password")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(children: [
          TextField(controller: newPass, obscureText: true, decoration: InputDecoration(labelText: 'New Password')),
          TextField(controller: confirmPass, obscureText: true, decoration: InputDecoration(labelText: 'Confirm Password')),
          SizedBox(height: 20),
          ElevatedButton(onPressed: _resetPassword, child: Text('Reset Password')),
        ]),
      ),
    );
  }
}
