import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
class OtpVerificationPage extends StatefulWidget {
  const OtpVerificationPage({super.key});

  @override
  State<OtpVerificationPage> createState() => _OtpVerificationPageState();
}

class _OtpVerificationPageState extends State<OtpVerificationPage> {


  final List<TextEditingController> _otpControllers =
  List.generate(6, (index) => TextEditingController());
  final _formkey = GlobalKey<FormState>();

  @override
  void dispose() {
    for (var controller in _otpControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _verifyOtp() async {
    if (_formkey.currentState!.validate()) {
      SharedPreferences sh =
          await SharedPreferences.getInstance();
      String url = sh.getString('url').toString();
      String lid = sh.getString('lid').toString();
      String email = sh.getString('email').toString();

      final urls =
      Uri.parse('$url/myapp/verifyOtpflutterPost/');
      try {
        final response = await http.post(urls, body: {
          'email': email,
          'otp': _otpControllers,

          'lid': lid,
        });

        if (response.statusCode == 200) {
          String status =
          jsonDecode(response.body)['status'];
          if (status == 'ok') {
            Fluttertoast.showToast(
                msg: 'Send OTP in Email');
            Navigator.push(context, MaterialPageRoute(builder: (context)=> OtpVerificationPage()));

          } else {
            Fluttertoast.showToast(
                msg: 'Incorrect password');
          }
        } else {
          Fluttertoast.showToast(msg: 'Network error');
        }
      } catch (e) {
        Fluttertoast.showToast(msg: e.toString());
      }
    }

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("OTP Verification",style: TextStyle(color: Colors.white),),
        centerTitle: true,
        elevation: 0,backgroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 40),

            const Text(
              "Enter Verification Code",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 12),
            const Text(
              "We have sent a 6-digit verification code to your email/phone.",
              style: TextStyle(fontSize: 14, color: Colors.black54),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 40),

            // OTP input fields
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(6, (index) {
                return SizedBox(
                  width: 45,
                  child: TextField(
                    controller: _otpControllers[index],
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    maxLength: 1,
                    decoration: InputDecoration(
                      counterText: "",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onChanged: (value) {
                      if (value.isNotEmpty && index < 5) {
                        FocusScope.of(context).nextFocus();
                      }
                    },
                  ),
                );
              }),
            ),

            const SizedBox(height: 30),

            // Verify button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _verifyOtp,
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  "Verify",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Resend OTP
            TextButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("OTP Resent!")),
                );
              },
              child: const Text("Resend OTP"),
            ),
          ],
        ),
      ),
    );
  }
}
