// import 'package:autism/temp/auth/auth_page_check.dart';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:autism/components/authentication_button.dart';
// import 'package:autism/components/custom_text_field.dart';
// import 'package:autism/constants.dart';
// import 'package:google_fonts/google_fonts.dart';
//
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'package:shared_preferences/shared_preferences.dart';
//
// final _formkey = GlobalKey<FormState>();
//
//
// void main() {
//   runApp(const MyChangePassword());
// }
//
// class MyChangePassword extends StatelessWidget {
//   const MyChangePassword({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'ChangePassword',
//       theme: ThemeData(
//
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//         useMaterial3: true,
//       ),
//       home: const MyChangePasswordPage(title: 'ChangePassword'),
//     );
//   }
// }
//
// class MyChangePasswordPage extends StatefulWidget {
//   const MyChangePasswordPage({super.key, required this.title});
//
//   final String title;
//
//   @override
//   State<MyChangePasswordPage> createState() => _MyChangePasswordPageState();
// }
//
// class _MyChangePasswordPageState extends State<MyChangePasswordPage> {
//
//
//   @override
//   Widget build(BuildContext context) {
//
//     TextEditingController oldpasswordController= new TextEditingController();
//     TextEditingController newpasswordController= new TextEditingController();
//     TextEditingController confirmpasswordController= new TextEditingController();
//
//     return WillPopScope(
//       onWillPop: () async{ return true; },
//       child: Scaffold(
//         appBar: AppBar(
//           automaticallyImplyLeading: false,
//           backgroundColor: Colors.black,
//           elevation: 0.0,
//           leadingWidth: 0.0,
//           leading: IconButton(
//             onPressed: () {
//               Navigator.pop(context);
//             },
//             splashRadius: 1.0,
//             icon: const Icon(
//               Icons.arrow_back_ios_new,
//               color: Colors.white,
//               size: 20.0,
//             ),
//           ),
//
//           title: Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//
//               Text(
//                 'Change Password',
//                 style: GoogleFonts.poppins(
//                   color: Colors.white,
//                   fontSize: 22.0,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//             ],
//           ),
//         ),
//         // appBar: AppBar(
//         //   backgroundColor: Theme.of(context).colorScheme.primary,
//         //   title: Text(widget.title),
//         // ),
//         body: SingleChildScrollView(
//           child: Padding(
//             padding: const EdgeInsets.only(top: 80),
//             child: Form(
//               key: _formkey,
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: <Widget>[
//
//                   Padding(
//                     padding: const EdgeInsets.all(8),
//                     child:  CustomTextField(
//                       controller: oldpasswordController,
//                       hintText: 'Current Password',
//                       icon: Icons.password,
//                       keyboardType: TextInputType.name,
//                       obscureText: true,
//                       validator: (value) {
//                         if (value!.isEmpty) {
//                           return 'Please Enter Your Current Password';
//                         }
//                         return null; // Return null if the input is valid
//                       },
//                     ),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.all(8),
//                     child: CustomTextField(
//                       controller: newpasswordController,
//                       hintText: 'New Password',
//                       icon: Icons.password,
//                       keyboardType: TextInputType.name,
//                       obscureText: true,
//                       validator: (value) {
//                         if (value!.isEmpty) {
//                           return 'Please Enter Your New Password';
//                         }
//                         return null; // Return null if the input is valid
//                       },
//                     ),
//                   ),      Padding(
//                     padding: const EdgeInsets.all(8),
//                     child: CustomTextField(
//                       controller: confirmpasswordController,
//                       hintText: 'Confirm Password',
//                       icon: Icons.password,
//                       keyboardType: TextInputType.name,
//                       obscureText: true,
//                       validator: (value) {
//                         if (value!.isEmpty) {
//                           return 'Please confirm your password';
//                         } else if (value != newpasswordController.text) {
//                           return 'Passwords do not match';
//                         }
//                         return null;
//                       },
//                     ),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.all(30),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.stretch,
//                       children: [
//                         AuthenticationButton(
//                           label: 'Change',
//                           labelColor: Colors.white,
//                           onPressed: () async {
//                             if (_formkey.currentState!.validate()) {
//                               String oldp= oldpasswordController.text.toString();
//                               String newp= newpasswordController.text.toString();
//                               String cp= confirmpasswordController.text.toString();
//
//
//
//                               SharedPreferences sh = await SharedPreferences.getInstance();
//                               String url = sh.getString('url').toString();
//                               String lid = sh.getString('lid').toString();
//
//                               final urls = Uri.parse('$url/myapp/parent_changepassword/');
//                               try {
//                                 final response = await http.post(urls, body: {
//                                   'old':oldp,
//                                   'new':newp,
//                                   'cp':cp,
//                                   'lid':lid,
//
//
//
//                                 });
//                                 if (response.statusCode == 200) {
//                                   String status = jsonDecode(response.body)['status'];
//                                   if (status=='ok') {
//                                     Fluttertoast.showToast(msg: 'Password Changed Successfully');
//                                     Navigator.push(
//                                       context,
//                                       MaterialPageRoute(
//                                         builder: (context) => const AuthPageCheck(),
//                                       ),
//                                     );
//                                   }else {
//                                     Fluttertoast.showToast(msg: 'Incorrect Password');
//                                   }
//                                 }
//                                 else {
//                                   Fluttertoast.showToast(msg: 'Network Error');
//                                 }
//                               }
//                               catch (e){
//                                 Fluttertoast.showToast(msg: e.toString());
//                               }
//                             } else {
//                               return null;
//                             }
//                           },
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:adhd_app/temp/auth/auth_page_check.dart';
import 'package:adhd_app/components/authentication_button.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

final _formkey = GlobalKey<FormState>();

void main() {
  runApp(const MyChangePassword());
}

class MyChangePassword extends StatelessWidget {
  const MyChangePassword({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Change Password',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyChangePasswordPage(title: 'Change Password'),
    );
  }
}

class MyChangePasswordPage extends StatefulWidget {
  const MyChangePasswordPage({super.key, required this.title});

  final String title;

  @override
  State<MyChangePasswordPage> createState() => _MyChangePasswordPageState();
}

class _MyChangePasswordPageState extends State<MyChangePasswordPage> {
  final TextEditingController oldPasswordController = TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController =
  TextEditingController();

  // Password visibility toggles
  bool _obscureOld = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;

  @override
  void dispose() {
    oldPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => true,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Colors.black,
          elevation: 0.0,
          leadingWidth: 0.0,
          leading: IconButton(
            onPressed: () => Navigator.pop(context),
            splashRadius: 1.0,
            icon: const Icon(
              Icons.arrow_back_ios_new,
              color: Colors.white,
              size: 20.0,
            ),
          ),
          title: Center(
            child: Text(
              'Change Password',
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 22.0,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 50, horizontal: 16),
            child: Form(
              key: _formkey,
              child: Column(
                children: [
                  // Current Password
                  TextFormField(
                    controller: oldPasswordController,
                    obscureText: _obscureOld,
                    decoration: InputDecoration(
                      labelText: 'Current Password',
                      border: const OutlineInputBorder(),
                      prefixIcon: const Icon(Icons.password),
                      suffixIcon: IconButton(
                        icon: Icon(_obscureOld
                            ? Icons.visibility
                            : Icons.visibility_off),
                        onPressed: () {
                          setState(() {
                            _obscureOld = !_obscureOld;
                          });
                        },
                      ),
                    ),
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'Please enter your current password';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  // New Password
                  TextFormField(
                    controller: newPasswordController,
                    obscureText: _obscureNew,
                    decoration: InputDecoration(
                      labelText: 'New Password',
                      border: const OutlineInputBorder(),
                      prefixIcon: const Icon(Icons.password),
                      suffixIcon: IconButton(
                        icon: Icon(_obscureNew
                            ? Icons.visibility
                            : Icons.visibility_off),
                        onPressed: () {
                          setState(() {
                            _obscureNew = !_obscureNew;
                          });
                        },
                      ),
                    ),
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'Please enter your new password';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  // Confirm Password
                  TextFormField(
                    controller: confirmPasswordController,
                    obscureText: _obscureConfirm,
                    decoration: InputDecoration(
                      labelText: 'Confirm Password',
                      border: const OutlineInputBorder(),
                      prefixIcon: const Icon(Icons.password),
                      suffixIcon: IconButton(
                        icon: Icon(_obscureConfirm
                            ? Icons.visibility
                            : Icons.visibility_off),
                        onPressed: () {
                          setState(() {
                            _obscureConfirm = !_obscureConfirm;
                          });
                        },
                      ),
                    ),
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'Please confirm your password';
                      } else if (value != newPasswordController.text) {
                        return 'Passwords do not match';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 30),
                  // Change Button
                  SizedBox(
                    width: double.infinity,
                    child: AuthenticationButton(
                      label: 'Change',

                      labelColor: Colors.white,
                      backgroundColor: Colors.black, // Black button
                      onPressed: () async {
                        if (_formkey.currentState!.validate()) {
                          SharedPreferences sh =
                          await SharedPreferences.getInstance();
                          String url = sh.getString('url').toString();
                          String lid = sh.getString('lid').toString();

                          final urls =
                          Uri.parse('$url/myapp/parent_changepassword/');
                          try {
                            final response = await http.post(urls, body: {
                              'old': oldPasswordController.text,
                              'new': newPasswordController.text,
                              'cp': confirmPasswordController.text,
                              'lid': lid,
                            });

                            if (response.statusCode == 200) {
                              String status =
                              jsonDecode(response.body)['status'];
                              if (status == 'ok') {
                                Fluttertoast.showToast(
                                    msg: 'Password changed successfully');
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const AuthPageCheck(),
                                  ),
                                );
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
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
