// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:autism/otpverification.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// class ForgetPassPage extends StatefulWidget {
//   const ForgetPassPage({super.key});
//
//   @override
//   State<ForgetPassPage> createState() => _ForgetPassPageState();
// }
//
// class _ForgetPassPageState extends State<ForgetPassPage> {
//   final _emailControllerResetLink = TextEditingController();
//   final _formkey = GlobalKey<FormState>();
//
//   Future sentResetLink() async {
//     try {
//       await FirebaseAuth.instance.sendPasswordResetEmail(
//         email: _emailControllerResetLink.text.trim(),
//       );
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: const Text("Password Reset Link Sent Succesfully!"),
//           duration: const Duration(seconds: 3),
//           backgroundColor: Colors.green[200],
//           shape: const RoundedRectangleBorder(
//             borderRadius: BorderRadius.vertical(
//               top: Radius.circular(12),
//             ),
//           ),
//         ),
//       );
//     } on FirebaseException catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(
//             e.message.toString(),
//           ),
//           duration: const Duration(seconds: 3),
//           backgroundColor: Colors.red[200],
//           shape: const RoundedRectangleBorder(
//             borderRadius: BorderRadius.vertical(
//               top: Radius.circular(12),
//             ),
//           ),
//         ),
//       );
//     }
//   }
//
//   @override
//   void dispose() {
//     _emailControllerResetLink.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Theme.of(context).colorScheme.surface,
//       body: SingleChildScrollView(
//         child: Form(
//           key: _formkey,
//           child: Column(
//             children: [
//               Stack(
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.fromLTRB(90, 20, 0, 0),
//                     child: Image.asset('assets/images/grad2.png'),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.fromLTRB(0, 0, 100, 0),
//                     child: Image.asset('assets/images/grad1.png'),
//                   ),
//                   // Positioned(
//                   //   top: 70,
//                   //   left: 150,
//                   //   child: Image.asset('assets/images/intro_logo.png'),
//                   // ),
//
//                   //container
//                   Positioned(
//                     top: 130,
//                     left: 10,
//                     right: 10,
//                     bottom: 0,
//                     child: Padding(
//                       padding:
//                           const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
//                       child: Container(
//                         height: 900,
//                         width: 350,
//                         decoration: BoxDecoration(
//                           color: Theme.of(context).colorScheme.surface,
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.center,
//                           children: [
//                             Padding(
//                               padding: const EdgeInsets.fromLTRB(0, 30, 0, 0),
//                               child: Image.asset('assets/images/forget_pass.png'),
//                             ),
//                             const SizedBox(
//                               height: 20,
//                             ),
//                             Text(
//                               "Provide you account email \nfor which we wont to sent reset password Link!",
//                               style: GoogleFonts.lato(
//                                 fontSize: 17,
//                                 fontWeight: FontWeight.w400,
//                                 color: Colors.grey[600],
//                               ),
//                               textAlign: TextAlign.center,
//                             ),
//                             const SizedBox(
//                               height: 40,
//                             ),
//                             //email textfield
//                             Padding(
//                               padding: const EdgeInsets.symmetric(horizontal: 20),
//                               child: TextFormField(
//                                 controller: _emailControllerResetLink,
//                                 cursorColor: Colors.purpleAccent,
//                                 keyboardType: TextInputType.emailAddress,
//                                 decoration: InputDecoration(
//                                   enabledBorder: OutlineInputBorder(
//                                     borderRadius: BorderRadius.circular(12),
//                                     borderSide: const BorderSide(
//                                       color: Colors.grey,
//                                       width: 0.8,
//                                     ),
//                                   ),
//                                   focusedBorder: OutlineInputBorder(
//                                     borderRadius: BorderRadius.circular(12),
//                                     borderSide: const BorderSide(
//                                       color: Colors.purpleAccent,
//                                       width: 0.8,
//                                     ),
//                                   ),
//                                   labelText: " Email ",
//                                   labelStyle: TextStyle(
//                                     color: Theme.of(context).colorScheme.secondary,
//                                   ),
//                                 ),
//                                 validator: (value) {
//                                   if (value == null || value.isEmpty) {
//                                     return "Please enter your email";
//                                   }
//                                   // Simple email regex
//                                   final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
//                                   if (!emailRegex.hasMatch(value)) {
//                                     return "Please enter a valid email";
//                                   }
//                                   return null; // valid
//                                 },
//                               ),
//                             ),
//                             const SizedBox(
//                               height: 40,
//                             ),
//
//                             //login Button
//                             Padding(
//                               padding: const EdgeInsets.symmetric(horizontal: 20),
//                               child: GestureDetector(
//                                 onTap: () async {
//
//
//                                   if (_formkey.currentState!.validate()) {
//                                     SharedPreferences sh =
//                                         await SharedPreferences.getInstance();
//                                     String url = sh.getString('url').toString();
//                                     String lid = sh.getString('lid').toString();
//
//                                     final urls =
//                                     Uri.parse('$url/myapp/forgotpasswordflutter/');
//                                     try {
//                                       final response = await http.post(urls, body: {
//                                         'email': _emailControllerResetLink.text,
//
//                                         'lid': lid,
//                                       });
//
//                                       if (response.statusCode == 200) {
//                                         String status =
//                                         jsonDecode(response.body)['status'];
//                                         if (status == 'ok') {
//                                           sh.setString('email', _emailControllerResetLink.toString());
//
//                                           Fluttertoast.showToast(
//                                               msg: 'Send OTP in Email');
//                                           Navigator.push(context, MaterialPageRoute(builder: (context)=> OtpVerificationPage()));
//
//                                         } else {
//                                           Fluttertoast.showToast(
//                                               msg: 'Incorrect ');
//                                         }
//                                       } else {
//                                         Fluttertoast.showToast(msg: 'Network error');
//                                       }
//                                     } catch (e) {
//                                       Fluttertoast.showToast(msg: e.toString());
//                                     }
//                                   }
//
//
//
//
//
//                                 },
//                                 child: Stack(
//                                   alignment: Alignment.center,
//                                   children: [
//                                     Image.asset(
//                                       'assets/icons/ic_button.png',
//                                     ),
//                                     Text(
//                                       "Reset Password",
//                                       style: GoogleFonts.inter(
//                                         fontSize: 17,
//                                         fontWeight: FontWeight.w500,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'dart:convert';
import 'package:adhd_app/phome.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;


void main() {
  runApp(forgot());
}

class forgot extends StatelessWidget {
  const forgot({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: forgotpage(),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blueAccent,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 14),
          ),
        ),
      ),
    );
  }
}

class forgotpage extends StatefulWidget {
  const forgotpage({super.key});

  @override
  State<forgotpage> createState() => _forgotpageState();
}

class _forgotpageState extends State<forgotpage> {
  TextEditingController emailcontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Forgot Password?'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              const Icon(Icons.lock_reset, size: 80, color: Colors.blueAccent),
              const SizedBox(height: 20),
              TextFormField(
                controller: emailcontroller,
                decoration: const InputDecoration(
                  labelText: 'Enter Email',
                  prefixIcon: Icon(Icons.email_outlined),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: () async {
                  String email = emailcontroller.text.trim();
                  SharedPreferences sh = await SharedPreferences.getInstance();

                  String? url = sh.getString('url');
                  if (url == null) {
                    Fluttertoast.showToast(msg: 'Base URL not set');
                    return;
                  }

                  final urls = Uri.parse('$url/myapp/forgotpasswordflutter/');

                  try {
                    final response = await http.post(urls, body: {'email': email});
                    if (response.statusCode == 200) {
                      var data = jsonDecode(response.body);
                      if (data['status'] == 'ok') {
                        Fluttertoast.showToast(msg: 'OTP sent to your email');
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => OtpPage(email: email)),
                        );
                      } else {
                        Fluttertoast.showToast(msg: data['message']);
                      }
                    } else {
                      Fluttertoast.showToast(msg: 'Network error');
                    }
                  } catch (e) {
                    Fluttertoast.showToast(msg: e.toString());
                  }
                },
                icon: const Icon(Icons.verified_user),
                label: const Text('Verify Email'),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class OtpPage extends StatefulWidget {
  final String email;
  const OtpPage({super.key, required this.email});

  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  TextEditingController otpController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Enter OTP'), backgroundColor: Colors.blueAccent),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Icon(Icons.sms, size: 80, color: Colors.blueAccent),
              const SizedBox(height: 20),
              TextFormField(
                controller: otpController,
                decoration: const InputDecoration(
                  labelText: "Enter OTP",
                  prefixIcon: Icon(Icons.numbers),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: () async {
                  SharedPreferences sh = await SharedPreferences.getInstance();
                  String? url = sh.getString('url');
                  if (url == null) return;

                  final urls = Uri.parse('$url/myapp/verifyOtpflutterPost/');
                  final response = await http.post(urls, body: {
                    'entered_otp': otpController.text.trim(),
                    'email': widget.email,
                  });

                  if (response.statusCode == 200) {
                    var data = jsonDecode(response.body);
                    if (data['status'] == 'ok') {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => NewPasswordPage(email: widget.email)),
                      );
                    } else {
                      Fluttertoast.showToast(msg: 'Invalid OTP');
                    }
                  } else {
                    Fluttertoast.showToast(msg: 'Network Error');
                  }
                },
                icon: const Icon(Icons.check_circle_outline),
                label: const Text("Verify OTP"),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class NewPasswordPage extends StatefulWidget {
  final String email;
  const NewPasswordPage({super.key, required this.email});

  @override
  State<NewPasswordPage> createState() => _NewPasswordPageState();
}

class _NewPasswordPageState extends State<NewPasswordPage> {
  TextEditingController passController = TextEditingController();
  TextEditingController confirmController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reset Password'), backgroundColor: Colors.blueAccent),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Icon(Icons.lock_outline, size: 80, color: Colors.blueAccent),
              const SizedBox(height: 20),
              TextFormField(
                controller: passController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: "New Password",
                  prefixIcon: Icon(Icons.password),
                ),
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: confirmController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: "Confirm Password",
                  prefixIcon: Icon(Icons.password_outlined),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: () async {
                  SharedPreferences sh = await SharedPreferences.getInstance();
                  String? url = sh.getString('url');
                  if (url == null) return;

                  final urls = Uri.parse('$url/myapp/changePasswordflutter/');
                  final response = await http.post(urls, body: {
                    'newPassword': passController.text.trim(),
                    'confirmPassword': confirmController.text.trim(),
                    'email': widget.email,
                  });

                  if (response.statusCode == 200) {
                    var data = jsonDecode(response.body);
                    if (data['status'] == 'ok') {
                      Fluttertoast.showToast(msg: 'Password changed successfully');
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => HomePage()),
                      );
                    } else {
                      Fluttertoast.showToast(msg: data['message']);
                    }
                  }
                },
                icon: const Icon(Icons.save),
                label: const Text("Change Password"),
              )
            ],
          ),
        ),
      ),
    );
  }
}