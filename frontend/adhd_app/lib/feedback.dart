// import 'dart:convert';
// import 'package:autism/phome.dart';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:autism/components/authentication_button.dart';
// import 'package:autism/components/custom_text.dart';
// import 'package:autism/constants.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
//
// void main() {
//   runApp(const MySendComplaint());
// }
//
// class MySendComplaint extends StatelessWidget {
//   const MySendComplaint({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Feedback',
//       theme: ThemeData(
//         colorScheme:
//             ColorScheme.fromSeed(seedColor: Color.fromARGB(255, 18, 82, 98)),
//         useMaterial3: true,
//       ),
//       home: const MyFeedbackPage(title: 'Feedback'),
//     );
//   }
// }
//
// class MyFeedbackPage extends StatefulWidget {
//   const MyFeedbackPage({super.key, required this.title});
//
//   final String title;
//
//   @override
//   State<MyFeedbackPage> createState() => _MyFeedbackPageState();
// }
//
// class _MyFeedbackPageState extends State<MyFeedbackPage> {
//   final _formkey = GlobalKey<FormState>();
//   TextEditingController SendFeedbackController = new TextEditingController();
//
//   @override
//   Widget build(BuildContext context) {
//
//     return WillPopScope(
//       onWillPop: () async {
//         return true;
//       },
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
//             mainAxisAlignment: MainAxisAlignment.center
//             ,
//             children: [
//
//               Text(
//                 'Feedback',
//                 style: GoogleFonts.poppins(
//                   color: Colors.white,
//                   fontSize: 22.0,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//             ],
//           ),
//         ),
//         body: SingleChildScrollView(
//           child: Form(
//             key: _formkey,
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: <Widget>[
//                 Padding(
//                     padding: const EdgeInsets.all(8),
//                     child: CustomText(
//                       controller: SendFeedbackController,
//                       hintText: '',
//                       icon: Icons.send,
//                       keyboardType: TextInputType.name,
//                       validator: (value) {
//                         if (value!.isEmpty) {
//                           return 'Field Empty';
//                         }
//                         return null; // Return null if the input is valid
//                       },
//                     )
//                     // child: TextField(
//                     //   controller: SendFeedbackController,
//                     //   decoration: InputDecoration(border: OutlineInputBorder(),label: Text("SendFeedback")),
//                     // ),
//                     ),
//                 Padding(
//                   padding: const EdgeInsets.all(15),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.stretch,
//                     children: [
//                       AuthenticationButton(
//                           label: 'Send Feedback',
//                           labelColor: Colors.white,
//                           onPressed: () async {
//                             if (_formkey.currentState!.validate()) {
//                               SharedPreferences sh =
//                                   await SharedPreferences.getInstance();
//                               String url = sh.getString('url').toString();
//                               String lid = sh.getString('lid').toString();
//
//                               final urls =
//                                   Uri.parse('$url/myapp/send_feedback/');
//                               try {
//                                 final response = await http.post(urls, body: {
//                                   'lid': lid,
//                                   'feedback': SendFeedbackController.text,
//                                 });
//                                 if (response.statusCode == 200) {
//                                   String status =
//                                       jsonDecode(response.body)['status'];
//                                   if (status == 'ok') {
//                                     Fluttertoast.showToast(
//                                         msg: 'Feedback Send Sussessfully');
//
//                                     Navigator.push(
//                                         context,
//                                         MaterialPageRoute(
//                                           builder: (context) =>
//                                               HomePage(),
//                                         ));
//                                   } else {
//                                     Fluttertoast.showToast(msg: 'Not Found');
//                                   }
//                                 } else {
//                                   Fluttertoast.showToast(msg: 'Network Error');
//                                 }
//                               } catch (e) {
//                                 Fluttertoast.showToast(msg: e.toString());
//                               }
//                             } else {
//                               return null;
//                             }
//                           }),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }


import 'dart:convert';
import 'package:adhd_app/phome.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:adhd_app/components/authentication_button.dart';
import 'package:adhd_app/components/custom_text.dart';
import 'package:adhd_app/constants.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MySendComplaint());
}

class MySendComplaint extends StatelessWidget {
  const MySendComplaint({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Feedback',
      theme: ThemeData(
        colorScheme:
        ColorScheme.fromSeed(seedColor: Color.fromARGB(255, 18, 82, 98)),
        useMaterial3: true,
      ),
      home: const MyFeedbackPage(title: 'Feedback'),
    );
  }
}

class MyFeedbackPage extends StatefulWidget {
  const MyFeedbackPage({super.key, required this.title});

  final String title;

  @override
  State<MyFeedbackPage> createState() => _MyFeedbackPageState();
}

class _MyFeedbackPageState extends State<MyFeedbackPage> {
  final _formkey = GlobalKey<FormState>();
  TextEditingController SendFeedbackController = TextEditingController();

  // Rating state
  int _rating = 0;

  Widget buildStar(int starIndex) {
    return IconButton(
      icon: Icon(
        starIndex <= _rating ? Icons.star : Icons.star_border,
        color: Colors.amber,
        size: 36,
      ),
      onPressed: () {
        setState(() {
          _rating = starIndex;
        });
      },
    );
  }

  @override
  void dispose() {
    SendFeedbackController.dispose();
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
            onPressed: () {
              Navigator.pop(context);
            },
            splashRadius: 1.0,
            icon: const Icon(
              Icons.arrow_back_ios_new,
              color: Colors.white,
              size: 20.0,
            ),
          ),
          title: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Feedback',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 22.0,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        body: SingleChildScrollView(
          child: Form(
            key: _formkey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                // Feedback text input
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: CustomText(
                    controller: SendFeedbackController,
                    hintText: 'Enter your feedback',
                    icon: Icons.send,
                    keyboardType: TextInputType.name,
                    validator: (value) {
                      if (value!.isEmpty) return 'Field Empty';
                      return null;
                    },
                  ),
                ),

                // Star rating
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(5, (index) => buildStar(index + 1)),
                  ),
                ),

                // Submit button
                Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      AuthenticationButton(
                        label: 'Send Feedback',
                        labelColor: Colors.white,
                        onPressed: () async {
                          if (_formkey.currentState!.validate()) {
                            if (_rating == 0) {
                              Fluttertoast.showToast(msg: 'Please select a rating');
                              return;
                            }

                            SharedPreferences sh =
                            await SharedPreferences.getInstance();
                            String url = sh.getString('url').toString();
                            String lid = sh.getString('lid').toString();

                            final urls =
                            Uri.parse('$url/myapp/send_feedback/');

                            try {
                              final response = await http.post(urls, body: {
                                'lid': lid,
                                'feedback': SendFeedbackController.text,
                                'rating': _rating.toString(), // Send rating to backend
                              });

                              if (response.statusCode == 200) {
                                String status =
                                jsonDecode(response.body)['status'];
                                if (status == 'ok') {
                                  Fluttertoast.showToast(
                                      msg: 'Feedback Sent Successfully');

                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => HomePage(),
                                    ),
                                  );
                                } else {
                                  Fluttertoast.showToast(msg: 'Not Found');
                                }
                              } else {
                                Fluttertoast.showToast(msg: 'Network Error');
                              }
                            } catch (e) {
                              Fluttertoast.showToast(msg: e.toString());
                            }
                          }
                        }, backgroundColor: Colors.black,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
