import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:main_project_ziya/controller/firebase_auth.dart';
import 'package:main_project_ziya/view/components/drowp_down_edu.dart';
import 'package:main_project_ziya/view/components/interest_multiselect.dart';
import 'package:main_project_ziya/view/screens/Signup_After_log.dart';
import 'package:main_project_ziya/view/screens/login_page.dart';
import 'package:permission_handler/permission_handler.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final mobileController = TextEditingController();
  final otpController = TextEditingController();
  final passwordController = TextEditingController();
  final dobController = TextEditingController();
  final occupationController = TextEditingController();
  final pinCodeController = TextEditingController();
  final cityController = TextEditingController();
  final stateController = TextEditingController();
  final referralController = TextEditingController();

  String? verificationId;
  bool otpSent = false;
  bool isChecked = false;
  bool isPasswordVisible = false;
  String gender = "Male";
  String? education;
  int? age;
  List<String> selectedInterests = [];

  List<String> educationOptions = ['10th', '+2', 'UG', 'PG', 'Others'];
  List<String> interests = ['Coding', 'Music', 'Design', 'Sports'];

  Future<void> sendOTP() async {
    final input = mobileController.text.trim();
    if (input.isEmpty ||
        input.length != 10 ||
        !RegExp(r'^\d{10}$').hasMatch(input)) {
      showMsg("Please enter a valid 10-digit mobile number");
      return;
    }

    final phone = '+91$input';

    await FirebaseAuth.instance.verifyPhoneNumber(
      phoneNumber: phone,
      verificationCompleted: (credential) async {
        await FirebaseAuth.instance.signInWithCredential(credential);
        showMsg("Auto login successful");
      },
      verificationFailed: (e) => showMsg("Verification failed: ${e.message}"),
      codeSent: (verId, _) {
        setState(() {
          verificationId = verId;
          otpSent = true;
        });
        showMsg("OTP sent");
      },
      codeAutoRetrievalTimeout: (verId) {
        verificationId = verId;
      },
      timeout: Duration(seconds: 60),
    );
  }

  Future<void> verifyOTP() async {
    if (verificationId == null || otpController.text.trim().length != 6) {
      showMsg("Enter a valid 6-digit OTP");
      return;
    }

    try {
      final credential = PhoneAuthProvider.credential(
        verificationId: verificationId!,
        smsCode: otpController.text.trim(),
      );
      await FirebaseAuth.instance.signInWithCredential(credential);
      showMsg("OTP Verified Successfully");
    } catch (e) {
      showMsg("Invalid OTP or Verification Failed");
    }
  }

  Future<void> fetchLocation() async {
    var permission = await Permission.location.request();
    if (!permission.isGranted) {
      showMsg("Location permission denied");
      return;
    }

    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    List<Placemark> placemarks = await placemarkFromCoordinates(
      position.latitude,
      position.longitude,
    );

    if (placemarks.isNotEmpty) {
      final place = placemarks.first;
      cityController.text = place.locality ?? '';
      stateController.text = place.administrativeArea ?? '';
      pinCodeController.text = place.postalCode ?? '';
    }
  }

  Future<void> pickDOB() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2005),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      dobController.text = "${picked.day}/${picked.month}/${picked.year}";
      age = DateTime.now().year - picked.year;
      setState(() {});
    }
  }

  bool isValidEmail(String email) {
    final emailRegex = RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$");
    return emailRegex.hasMatch(email);
  }

  void submitForm() async {
    if (nameController.text.isEmpty ||
        mobileController.text.length != 10 ||
        emailController.text.isEmpty ||
        passwordController.text.isEmpty ||
        education == null ||
        occupationController.text.isEmpty ||
        dobController.text.isEmpty ||
        cityController.text.isEmpty ||
        stateController.text.isEmpty ||
        pinCodeController.text.isEmpty ||
        !isChecked) {
      showMsg("Please fill all required fields");
      return;
    }

    if (age == null || age! < 16) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Age must be 16 or above')));
      return;
    }

    String result = await AuthserviceHelper.createAccount(
      emailController.text.trim(),
      passwordController.text.trim(),
    );

    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(result)));

    if (result == "Account Created") {
     final user=FirebaseAuth.instance.currentUser;
     if(user!=null){
      await FirebaseFirestore.instance.collection("users").doc(user.uid).set({
        'name': nameController.text.trim(),
      });
     }
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginScreen()),
      );
    }
  }

  void showMsg(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  void initState() {
    super.initState();
    FirebaseAuth.instance.setLanguageCode('en');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Sign Up")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            buildTextField(nameController, "Full Name"),
            buildTextField(emailController, "Email"),
            Row(
              children: [
                Expanded(
                  child: buildTextField(
                    mobileController,
                    "Mobile No",
                    maxLength: 10,
                  ),
                ),
                SizedBox(width: 10),
                ElevatedButton(onPressed: sendOTP, child: Text("Send OTP")),
              ],
            ),
            if (otpSent)
              Row(
                children: [
                  Expanded(child: buildTextField(otpController, "Enter OTP")),
                  SizedBox(width: 10),
                  ElevatedButton(onPressed: verifyOTP, child: Text("Verify")),
                ],
              ),
            buildPasswordField(),
            buildGenderSelector(),
            DropdownWithOthers(
              label: "Select Qualification",
              items: educationOptions,
              value: education,
              onChanged: (val) {
                setState(() {
                  education = val;
                });
              },
            ),
            buildTextField(occupationController, "Occupation"),
            SimpleMultiSelectWithOthers(
              options: ['Coding', 'Music', 'Design', 'Sports', 'Others'],
              onChanged: (vals) => selectedInterests = vals,
            ),

            GestureDetector(
              onTap: pickDOB,
              child: AbsorbPointer(
                child: buildTextField(dobController, "Date of Birth"),
              ),
            ),
            if (age != null)
              Align(alignment: Alignment.centerRight, child: Text("Age: $age")),
            buildTextField(referralController, "Referral Code (Optional)"),
            Row(
              children: [
                Expanded(child: buildTextField(cityController, "City")),
                SizedBox(width: 10),
                Expanded(child: buildTextField(stateController, "State")),
              ],
            ),
            buildTextField(pinCodeController, "Pin Code"),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: fetchLocation,
                icon: Icon(Icons.location_pin),
                label: Text("Use Current Location"),
              ),
            ),
            Row(
              children: [
                Checkbox(
                  value: isChecked,
                  onChanged: (val) => setState(() => isChecked = val!),
                ),
                Expanded(child: Text("I agree to the Terms and Conditions")),
              ],
            ),
            SizedBox(height: 10),
            ElevatedButton(onPressed: submitForm, child: Text("Register")),
            TextButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => AfterSignupLogin()),
              ),
              child: Text("Already have an account? Login"),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildTextField(
    TextEditingController controller,
    String label, {
    int? maxLength,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: TextField(
        controller: controller,
        maxLength: maxLength,
        keyboardType: label.contains("Mobile") || label.contains("Pin")
            ? TextInputType.number
            : null,
        decoration: InputDecoration(
          border: OutlineInputBorder(),
          labelText: label,
          counterText: "",
        ),
      ),
    );
  }

  Widget buildPasswordField() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: TextField(
        controller: passwordController,
        obscureText: !isPasswordVisible,
        decoration: InputDecoration(
          border: OutlineInputBorder(),
          labelText: "Password",
          suffixIcon: IconButton(
            icon: Icon(
              isPasswordVisible ? Icons.visibility : Icons.visibility_off,
            ),
            onPressed: () =>
                setState(() => isPasswordVisible = !isPasswordVisible),
          ),
        ),
      ),
    );
  }

  Widget buildGenderSelector() {
    return Row(
      children: ['Male', 'Female', 'Other'].map((g) {
        return Row(
          children: [
            Radio<String>(
              value: g,
              groupValue: gender,
              onChanged: (val) => setState(() => gender = val!),
            ),
            Text(g),
          ],
        );
      }).toList(),
    );
  }
}
