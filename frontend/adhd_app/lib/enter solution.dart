// import 'package:autism/phome.dart';
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
//
// class EnterSolutionPage extends StatefulWidget {
//   const EnterSolutionPage({super.key});
//
//   @override
//   State<EnterSolutionPage> createState() => _EnterSolutionPageState();
// }
//
// // class _EnterSolutionPageState extends State<EnterSolutionPage> {
// //   final _formKey = GlobalKey<FormState>();
// //   final TextEditingController _solutionController = TextEditingController();
// //   bool _isSubmitting = false;
// //
// //   @override
// //   void dispose() {
// //     _solutionController.dispose();
// //     super.dispose();
// //   }
// //
// //   Future<void> _submitSolution() async {
// //     if (!_formKey.currentState!.validate()) return;
// //
// //     setState(() => _isSubmitting = true);
// //
// //     try {
// //       SharedPreferences sh =
// //       await SharedPreferences.getInstance();
// //       String url = sh.getString('url').toString();
// //       String lid = sh.getString('lid').toString();
// //       String qid = sh.getString('qid').toString();
// //
// //       final urls =
// //       Uri.parse('$url/myapp/attend_exam/');
// //       try {
// //         final response = await http.post(urls, body: {
// //           'lid': lid,
// //           'qid': qid,
// //           'solution': _solutionController.text,
// //         });
// //         if (response.statusCode == 200) {
// //           String status =
// //           jsonDecode(response.body)['status'];
// //           if (status == 'ok') {
// //             Fluttertoast.showToast(
// //                 msg: 'Success');
// //
// //             Navigator.push(
// //                 context,
// //                 MaterialPageRoute(
// //                   builder: (context) =>
// //                       HomePage(),
// //                 ));
// //           } else {
// //             Fluttertoast.showToast(msg: 'Not Found');
// //           }
// //         } else {
// //           Fluttertoast.showToast(msg: 'Network Error');
// //         }
// //       } catch (e) {
// //         Fluttertoast.showToast(msg: e.toString());
// //       }
// //     } catch (e) {
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         SnackBar(
// //           content: Text('Error: ${e.toString()}'),
// //           backgroundColor: Colors.red,
// //         ),
// //       );
// //     } finally {
// //       if (mounted) setState(() => _isSubmitting = false);
// //     }
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.white,
// //       appBar: AppBar(
// //         backgroundColor: Colors.black,
// //         elevation: 0,
// //         leading: IconButton(
// //           icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
// //           onPressed: () => Navigator.of(context).pop(),
// //         ),
// //         title: Text(
// //           'Enter Solution',
// //           style: GoogleFonts.poppins(
// //               color: Colors.white, fontWeight: FontWeight.w600),
// //         ),
// //       ),
// //       body: SafeArea(
// //         child: SingleChildScrollView(
// //           padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
// //           child: Form(
// //             key: _formKey,
// //             child: Column(
// //               children: [
// //                 // Text area card
// //                 Card(
// //                   elevation: 6,
// //                   shape: RoundedRectangleBorder(
// //                       borderRadius: BorderRadius.circular(12)),
// //                   child: Padding(
// //                     padding: const EdgeInsets.all(12.0),
// //                     child: TextFormField(
// //                       controller: _solutionController,
// //                       keyboardType: TextInputType.multiline,
// //                       maxLines: 10,
// //                       minLines: 6,
// //                       style: const TextStyle(
// //                           color: Colors.black87, fontSize: 15),
// //                       decoration: const InputDecoration(
// //                         hintText: 'Type your solution here...',
// //                         border: InputBorder.none,
// //                       ),
// //                       validator: (v) {
// //                         if (v == null || v.trim().isEmpty) {
// //                           return 'Please enter a solution';
// //                         }
// //                         if (v.trim().length < 5) {
// //                           return 'Solution is too short';
// //                         }
// //                         return null;
// //                       },
// //                     ),
// //                   ),
// //                 ),
// //                 const SizedBox(height: 20),
// //
// //                 // Submit button
// //                 SizedBox(
// //                   width: double.infinity,
// //                   child: ElevatedButton(
// //                     onPressed: _isSubmitting ? null : _submitSolution,
// //                     style: ElevatedButton.styleFrom(
// //                       backgroundColor: Colors.white,
// //                       foregroundColor: Colors.black,
// //                       padding: const EdgeInsets.symmetric(vertical: 14),
// //                       shape: RoundedRectangleBorder(
// //                           borderRadius: BorderRadius.circular(12)),
// //                       elevation: 2,
// //                     ),
// //                     child: _isSubmitting
// //                         ? const SizedBox(
// //                         height: 16,
// //                         width: 16,
// //                         child:
// //                         CircularProgressIndicator(strokeWidth: 2))
// //                         : Text('Submit Solution',
// //                         style: GoogleFonts.poppins(
// //                             fontWeight: FontWeight.w600)),
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
// class _EnterSolutionPageState extends State<EnterSolutionPage> {
//   final _formKey = GlobalKey<FormState>();
//   final TextEditingController _solutionController = TextEditingController();
//   bool _isSubmitting = false;
//   bool _alreadySubmitted = false;
//   bool _examOver = false;
//
//   @override
//   void initState() {
//     super.initState();
//     _checkSubmissionStatus();
//   }
//
//   Future<void> _checkSubmissionStatus() async {
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String url = sh.getString('url').toString();
//     String lid = sh.getString('lid').toString();
//     String qid = sh.getString('qid').toString();
//
//     final response = await http.get(Uri.parse('$url/myapp/check_submission/?lid=$lid&qid=$qid'));
//     if (response.statusCode == 200) {
//       var data = jsonDecode(response.body);
//       setState(() {
//         _alreadySubmitted = data['submitted'];
//         _examOver = data['exam_over'];
//       });
//     }
//   }
//
//   Future<void> _submitSolution() async {
//     if (!_formKey.currentState!.validate()) return;
//
//     setState(() => _isSubmitting = true);
//
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String url = sh.getString('url').toString();
//       String lid = sh.getString('lid').toString();
//       String qid = sh.getString('qid').toString();
//
//       final response = await http.post(Uri.parse('$url/myapp/attend_exam/'), body: {
//         'lid': lid,
//         'qid': qid,
//         'solution': _solutionController.text,
//       });
//
//       if (response.statusCode == 200) {
//         var status = jsonDecode(response.body)['status'];
//         if (status == 'ok') {
//           Fluttertoast.showToast(msg: 'Solution submitted successfully');
//           setState(() => _alreadySubmitted = true);
//         } else {
//           Fluttertoast.showToast(msg: 'You have already submitted this question');
//         }
//       } else {
//         Fluttertoast.showToast(msg: 'Network error');
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: e.toString());
//     } finally {
//       setState(() => _isSubmitting = false);
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     if (_alreadySubmitted) {
//       return Scaffold(
//         appBar: AppBar(title: Text('Enter Solution')),
//         body: Center(child: Text('You have already submitted the solution.')),
//       );
//     }
//
//     if (_examOver) {
//       return Scaffold(
//         appBar: AppBar(title: Text('Enter Solution')),
//         body: Center(child: Text('Exam time is over.')),
//       );
//     }
//
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.black,
//         elevation: 0,
//         leading: IconButton(
//           onPressed: () {
//             Navigator.pop(context);
//           },
//           splashRadius: 1.0,
//           icon: const Icon(
//             Icons.arrow_back_ios_new,
//             color: Colors.white,
//             size: 20.0,
//           ),
//         ),
//         title: const Text(
//           'Enter Solution',
//           style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
//         ),
//       ),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(16),
//           child: Form(
//             key: _formKey,
//             child: Column(
//               children: [
//                 TextFormField(
//                   controller: _solutionController,
//                   maxLines: 10,
//                   decoration: InputDecoration(
//                     hintText: 'Type your solution here...',
//                     border: OutlineInputBorder(),
//                   ),
//                   validator: (v) {
//                     if (v == null || v.trim().isEmpty) return 'Please enter a solution';
//                     if (v.trim().length < 5) return 'Solution too short';
//                     return null;
//                   },
//                 ),
//                 SizedBox(height: 20),
//                 ElevatedButton(
//                   onPressed: _isSubmitting ? null : _submitSolution,
//                   child: _isSubmitting
//                       ? CircularProgressIndicator()
//                       : Text('Submit Solution'),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:adhd_app/phome.dart';  // ✅ your home page

class EnterSolutionPage extends StatefulWidget {
  const EnterSolutionPage({super.key});

  @override
  State<EnterSolutionPage> createState() => _EnterSolutionPageState();
}

class _EnterSolutionPageState extends State<EnterSolutionPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _solutionController = TextEditingController();
  bool _isSubmitting = false;
  bool _alreadySubmitted = false;

  Future<void> _submitSolution() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);

    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String url = sh.getString('url').toString();
      String lid = sh.getString('lid').toString();
      String qid = sh.getString('qid').toString();

      final response = await http.post(
        Uri.parse('$url/myapp/attend_exam/'),
        body: {
          'lid': lid,
          'qid': qid,
          'solution': _solutionController.text,
        },
      );

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        String status = data['status'];

        if (status == 'ok') {
          Fluttertoast.showToast(msg: data['message']);

          // ✅ Show details
          _showResultDialog(data);

          setState(() => _alreadySubmitted = true);
        } else if (status == 'already_submitted') {
          Fluttertoast.showToast(msg: data['message']);
          setState(() => _alreadySubmitted = true);
        } else {
          Fluttertoast.showToast(msg: data['message'] ?? 'Error occurred');
        }
      } else {
        Fluttertoast.showToast(msg: 'Network Error');
      }
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  void _showResultDialog(dynamic data) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Result"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Similarity: ${data['similarity_percent']}%"),
              Text("Mark: ${data['mark']}"),
              Text("Solving Time: ${data['solving_time']} sec"),
              Text("Prediction: ${data['prediction']}"),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) =>  HomePage()),
                );
              },
              child: const Text("OK"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_alreadySubmitted) {
      return Scaffold(
        appBar: AppBar(title: const Text('Enter Solution')),
        body: const Center(child: Text('You have already submitted this solution.')),
      );
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Enter Solution',
          style: GoogleFonts.poppins(
              color: Colors.white, fontWeight: FontWeight.w600),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Card(
                  elevation: 6,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: TextFormField(
                      controller: _solutionController,
                      keyboardType: TextInputType.multiline,
                      maxLines: 10,
                      minLines: 6,
                      style: const TextStyle(
                          color: Colors.black87, fontSize: 15),
                      decoration: const InputDecoration(
                        hintText: 'Type your solution here...',
                        border: InputBorder.none,
                      ),
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) {
                          return 'Please enter a solution';
                        }
                        if (v.trim().length < 2) {
                          return 'Solution is too short';
                        }
                        return null;
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _isSubmitting ? null : _submitSolution,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      elevation: 2,
                    ),
                    child: _isSubmitting
                        ? const SizedBox(
                        height: 16,
                        width: 16,
                        child: CircularProgressIndicator(strokeWidth: 2))
                        : Text('Submit Solution',
                        style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600)),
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
