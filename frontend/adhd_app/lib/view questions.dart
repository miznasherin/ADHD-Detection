// import 'package:autism/constants.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:url_launcher/url_launcher.dart';
//
// void main() {
//   runApp(const ViewQuestion());
// }
//
// class ViewQuestion extends StatelessWidget {
//   const ViewQuestion({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'View Question',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Color.fromARGB(255, 18, 82, 98)),
//         useMaterial3: true,
//       ),
//       home: const ViewQuestionPage(title: 'View Question'),
//     );
//   }
// }
//
// class ViewQuestionPage extends StatefulWidget {
//   const ViewQuestionPage({super.key, required this.title});
//   final String title;
//
//   @override
//   State<ViewQuestionPage> createState() => _ViewQuestionPageState();
// }
//
// class _ViewQuestionPageState extends State<ViewQuestionPage> {
//   _ViewQuestionPageState() {
//     viewQuestion();
//   }
//
//   List<String> id_ = <String>[];
//   List<String> date_ = <String>[];
//   List<String> question_ = <String>[];
//   List<String> type_ = <String>[];
//   List<String> file_ = <String>[];
//
//   Future<void> viewQuestion() async {
//     List<String> id = <String>[];
//     List<String> date = <String>[];
//     List<String> question = <String>[];
//     List<String> type = <String>[];
//     List<String> file = <String>[];
//
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String urls = sh.getString('url').toString();
//       String lid = sh.getString('lid').toString();
//       String tid = sh.getString('tid').toString();
//       String url = '$urls/myapp/view_questions/'; // <-- backend endpoint
//
//       var resp = await http.post(Uri.parse(url), body: {'lid': lid,'tid':tid});
//       var jsondata = json.decode(resp.body);
//       String statuss = jsondata['status'];
//
//       var arr = jsondata["data"];
//
//       for (int i = 0; i < arr.length; i++) {
//         id.add(arr[i]['id'].toString());
//         date.add(arr[i]['date']);
//         question.add(arr[i]['question']);
//         type.add(arr[i]['type']);
//         file.add(urls+arr[i]['file']);
//       }
//
//       setState(() {
//         id_ = id;
//         date_ = date;
//         question_ = question;
//         type_ = type;
//         file_ = file;
//       });
//
//       print(statuss);
//     } catch (e) {
//       print("Error ------------------- ${e.toString()}");
//     }
//   }
//
//   Future<void> openFile(String url) async {
//     if (await canLaunchUrl(Uri.parse(url))) {
//       await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
//     } else {
//       throw 'Could not open $url';
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     double sw = MediaQuery.of(context).size.width;
//     return WillPopScope(
//       onWillPop: () async => true,
//       child: Scaffold(
//         appBar: AppBar(
//
//           automaticallyImplyLeading: false,
//           backgroundColor: Colors.black,
//           elevation: 0.0,
//           leadingWidth: 0.0,
//           title: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               CircleAvatar(
//                 backgroundColor: Colors.grey.shade300,
//                 radius: 20.0,
//                 child: IconButton(
//                   onPressed: () {
//                     Navigator.pop(context);
//                   },
//                   splashRadius: 1.0,
//                   icon: const Icon(
//                     Icons.arrow_back_ios_new,
//                     color: Colors.black,
//                     size: 24.0,
//                   ),
//                 ),
//               ),
//               Text(
//                 'View Question',
//                 style: GoogleFonts.poppins(
//                   color: Colors.white,
//                   fontSize: 22.0,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//               const SizedBox(width: 40.0),
//             ],
//           ),
//         ),
//         body: ListView.builder(
//           itemCount: id_.length,
//           itemBuilder: (BuildContext context, int index) {
//             return Container(
//               width: sw * 0.9,
//               margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
//               child: Card(
//                 elevation: 4,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Container(
//                   color: Colors.white,
//                   padding: const EdgeInsets.all(16),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//
//                       const SizedBox(height: 8),
//                       Text("Date: ${date_[index]}",
//                           style: const TextStyle(fontSize: 14)),
//                       const SizedBox(height: 8),
//                       Text("Question: ${question_[index]}",
//                           style: const TextStyle(
//                               fontSize: 15, fontWeight: FontWeight.w500)),
//                       const SizedBox(height: 8),
//                       Text("Type: ${type_[index]}",
//                           style: const TextStyle(fontSize: 15)),
//                       const SizedBox(height: 12),
//                       ElevatedButton.icon(
//                         onPressed: () {
//                           openFile(file_[index]);
//                         },
//                         icon: const Icon(Icons.attach_file, color: Colors.white),
//                         label: const Text("Open File"),
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: kDarkGreenColor,
//                           foregroundColor: Colors.white,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(8),
//                           ),
//                         ),
//                       ),
//
//                       const SizedBox(height: 16),
//
//                       // Button aligned right
//                       Align(
//                         alignment: Alignment.centerRight,
//                         child: OutlinedButton.icon(
//                           style: OutlinedButton.styleFrom(
//                             foregroundColor: Colors.black,
//                             side: const BorderSide(color: Colors.black),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(8),
//                             ),
//                           ),
//                           onPressed: () async {
//                             SharedPreferences sh =
//                             await SharedPreferences.getInstance();
//                             sh.setString("tid", id_[index]);
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (context) =>
//                                     ViewQuestionPage(title: 'Attend'),
//                               ),
//                             );
//                           },
//                           icon: const Icon(Icons.assignment_outlined),
//                           label: const Text("Attend"),
//                         ),
//                       ),
//
//                     ],
//                   ),
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }
// import 'package:autism/constants.dart';
// import 'package:autism/enter%20solution.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:url_launcher/url_launcher.dart';
//
// void main() {
//   runApp(const ViewQuestion());
// }
//
// class ViewQuestion extends StatelessWidget {
//   const ViewQuestion({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'View Question',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(
//             seedColor: const Color.fromARGB(255, 18, 82, 98)),
//         useMaterial3: true,
//       ),
//       home: const ViewQuestionPage(title: 'View Question'),
//     );
//   }
// }
//
// class ViewQuestionPage extends StatefulWidget {
//   const ViewQuestionPage({super.key, required this.title});
//   final String title;
//
//   @override
//   State<ViewQuestionPage> createState() => _ViewQuestionPageState();
// }
//
// class _ViewQuestionPageState extends State<ViewQuestionPage> {
//   _ViewQuestionPageState() {
//     viewQuestion();
//   }
//
//   List<String> id_ = <String>[];
//   List<String> date_ = <String>[];
//   List<String> question_ = <String>[];
//   List<String> type_ = <String>[];
//   List<String> file_ = <String>[];
//   List<String> starttime_ = <String>[];
//   List<String> endtime_ = <String>[];
//
//   Future<void> viewQuestion() async {
//     List<String> id = <String>[];
//     List<String> date = <String>[];
//     List<String> question = <String>[];
//     List<String> type = <String>[];
//     List<String> file = <String>[];
//     List<String> starttime = <String>[];
//     List<String> endtime = <String>[];
//
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String urls = sh.getString('url').toString();
//       String lid = sh.getString('lid').toString();
//       String tid = sh.getString('tid').toString();
//       String url = '$urls/myapp/view_questions/';
//
//       var resp = await http.post(Uri.parse(url), body: {'lid': lid, 'tid': tid});
//       var jsondata = json.decode(resp.body);
//       String statuss = jsondata['status'];
//
//       var arr = jsondata["data"];
//
//       for (int i = 0; i < arr.length; i++) {
//         id.add(arr[i]['id'].toString());
//         date.add(arr[i]['date']);
//         question.add(arr[i]['question']);
//         type.add(arr[i]['type']);
//         starttime.add(arr[i]['stime']);
//         endtime.add(arr[i]['etime']);
//         file.add(urls + arr[i]['file']);
//       }
//
//       setState(() {
//         id_ = id;
//         date_ = date;
//         question_ = question;
//         type_ = type;
//         file_ = file;
//         starttime_=starttime;
//         endtime_=endtime;
//       });
//
//       print(statuss);
//     } catch (e) {
//       print("Error ------------------- ${e.toString()}");
//     }
//   }
//
//   Future<void> openFile(String url) async {
//     if (await canLaunchUrl(Uri.parse(url))) {
//       await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
//     } else {
//       throw 'Could not open $url';
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     double sw = MediaQuery.of(context).size.width;
//     return WillPopScope(
//       onWillPop: () async => true,
//       child: Scaffold(
//         backgroundColor: Colors.white,
//         appBar: AppBar(
//           automaticallyImplyLeading: false,
//           backgroundColor: Colors.black,
//           elevation: 0.0,
//           leadingWidth: 0.0,
//           title: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               CircleAvatar(
//                 backgroundColor: Colors.grey.shade300,
//                 radius: 20.0,
//                 child: IconButton(
//                   onPressed: () {
//                     Navigator.pop(context);
//                   },
//                   splashRadius: 1.0,
//                   icon: const Icon(
//                     Icons.arrow_back_ios_new,
//                     color: Colors.black,
//                     size: 24.0,
//                   ),
//                 ),
//               ),
//               Text(
//                 'View Question',
//                 style: GoogleFonts.poppins(
//                   color: Colors.white,
//                   fontSize: 22.0,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//               const SizedBox(width: 40.0),
//             ],
//           ),
//         ),
//         body: ListView.builder(
//           itemCount: id_.length,
//           itemBuilder: (BuildContext context, int index) {
//             return Container(
//               width: sw * 0.9,
//               margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
//               child: Card(
//                 elevation: 6,
//                 shadowColor: Colors.black26,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(16),
//                 ),
//                 child: Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//
//                       Text(
//                         starttime_[index]+"To"+endtime_[index],
//                         style: const TextStyle(
//                           fontSize: 17,
//                           fontWeight: FontWeight.w600,
//                           color: Colors.black87,
//                         ),
//                       ),
//
//                       const SizedBox(height: 10),
//                       // Question Title
//                       Text(
//                         question_[index],
//                         style: const TextStyle(
//                           fontSize: 17,
//                           fontWeight: FontWeight.w600,
//                           color: Colors.black87,
//                         ),
//                       ),
//                       const SizedBox(height: 10),
//
//                       // Date + Type row
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Text(
//                             "📅 ${date_[index]}",
//                             style: const TextStyle(
//                               fontSize: 13,
//                               color: Colors.black54,
//                             ),
//                           ),
//                           Text(
//                             "Type: ${type_[index]}",
//                             style: const TextStyle(
//                               fontSize: 13,
//                               fontWeight: FontWeight.w500,
//                               color: Colors.black54,
//                             ),
//                           ),
//                         ],
//                       ),
//
//                       const Divider(height: 20, thickness: 1),
//
//                       // File button
//                       if (file_[index].isNotEmpty)
//                         ElevatedButton.icon(
//                           onPressed: () {
//                             openFile(file_[index]);
//                           },
//                           icon:
//                           const Icon(Icons.attach_file, color: Colors.white),
//                           label: const Text("Open Attachment"),
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: kDarkGreenColor,
//                             foregroundColor: Colors.white,
//                             padding: const EdgeInsets.symmetric(
//                                 vertical: 10, horizontal: 16),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(10),
//                             ),
//                           ),
//                         ),
//
//                       const SizedBox(height: 16),
//
//                       // Attend button aligned right
//                       Align(
//                         alignment: Alignment.centerRight,
//                         child: OutlinedButton.icon(
//                           style: OutlinedButton.styleFrom(
//                             foregroundColor: Colors.black,
//                             side: const BorderSide(color: Colors.black),
//                             padding: const EdgeInsets.symmetric(
//                                 vertical: 10, horizontal: 16),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(8),
//                             ),
//                           ),
//                           onPressed: () async {
//                             SharedPreferences sh =
//                             await SharedPreferences.getInstance();
//                             sh.setString("qid", id_[index]);
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (context) =>
//                                     EnterSolutionPage(),
//                               ),
//                             );
//                           },
//                           icon: const Icon(Icons.edit_note),
//                           label: const Text("Attend"),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }
//
import 'package:adhd_app/constants.dart';
import 'package:adhd_app/enter%20solution.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const ViewQuestion());
}

class ViewQuestion extends StatelessWidget {
  const ViewQuestion({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'View Question',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
            seedColor: const Color.fromARGB(255, 18, 82, 98)),
        useMaterial3: true,
      ),
      home: const ViewQuestionPage(title: 'View Question'),
    );
  }
}

class ViewQuestionPage extends StatefulWidget {
  const ViewQuestionPage({super.key, required this.title});
  final String title;

  @override
  State<ViewQuestionPage> createState() => _ViewQuestionPageState();
}

class _ViewQuestionPageState extends State<ViewQuestionPage> {
  _ViewQuestionPageState() {
    viewQuestion();
  }

  List<String> id_ = <String>[];
  List<String> date_ = <String>[];
  List<String> question_ = <String>[];
  List<String> type_ = <String>[];
  List<String> file_ = <String>[];
  List<String> starttime_ = <String>[];
  List<String> endtime_ = <String>[];

  Future<void> viewQuestion() async {
    List<String> id = <String>[];
    List<String> date = <String>[];
    List<String> question = <String>[];
    List<String> type = <String>[];
    List<String> file = <String>[];
    List<String> starttime = <String>[];
    List<String> endtime = <String>[];

    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url').toString();
      String lid = sh.getString('lid').toString();
      String tid = sh.getString('tid').toString();
      String url = '$urls/myapp/view_questions/';

      var resp = await http.post(Uri.parse(url), body: {'lid': lid, 'tid': tid});
      var jsondata = json.decode(resp.body);
      String statuss = jsondata['status'];

      var arr = jsondata["data"];

      for (int i = 0; i < arr.length; i++) {
        id.add(arr[i]['id'].toString());
        date.add(arr[i]['date']); // yyyy-MM-dd
        question.add(arr[i]['question']);
        type.add(arr[i]['type']);
        starttime.add(arr[i]['stime']); // "1:08 PM" or "6 PM"
        endtime.add(arr[i]['etime']);   // "2:08 PM"
        file.add(urls + arr[i]['file']);
      }

      setState(() {
        id_ = id;
        date_ = date;
        question_ = question;
        type_ = type;
        file_ = file;
        starttime_ = starttime;
        endtime_ = endtime;
      });

      print(statuss);
    } catch (e) {
      print("Error ------------------- ${e.toString()}");
    }
  }

  Future<void> openFile(String url) async {
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not open $url';
    }
  }

  // Convert date + AM/PM time to DateTime
  DateTime parseDateTime12h(String date, String time12h) {
    final dateParts = date.split('-'); // yyyy-MM-dd
    String hourStr = "0";
    String minuteStr = "0";
    String ampm = "AM";

    if (time12h.contains("AM") || time12h.contains("PM")) {
      final parts = time12h.split(' ');
      ampm = parts[1];
      final hm = parts[0].split(':');
      hourStr = hm[0];
      minuteStr = hm.length > 1 ? hm[1] : "0";
    } else {
      final hm = time12h.split(':');
      hourStr = hm[0];
      minuteStr = hm.length > 1 ? hm[1] : "0";
    }

    int hour = int.parse(hourStr);
    int minute = int.parse(minuteStr);

    if (ampm == "PM" && hour != 12) hour += 12;
    if (ampm == "AM" && hour == 12) hour = 0;

    return DateTime(
      int.parse(dateParts[0]),
      int.parse(dateParts[1]),
      int.parse(dateParts[2]),
      hour,
      minute,
    );
  }

  @override
  Widget build(BuildContext context) {
    double sw = MediaQuery.of(context).size.width;
    return WillPopScope(
      onWillPop: () async => true,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Colors.black,
          elevation: 0.0,
          leadingWidth: 0.0,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CircleAvatar(
                backgroundColor: Colors.grey.shade300,
                radius: 20.0,
                child: IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  splashRadius: 1.0,
                  icon: const Icon(
                    Icons.arrow_back_ios_new,
                    color: Colors.black,
                    size: 24.0,
                  ),
                ),
              ),
              Text(
                'View Question',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 22.0,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 40.0),
            ],
          ),
        ),
        body: ListView.builder(
          itemCount: id_.length,
          itemBuilder: (BuildContext context, int index) {
            DateTime now = DateTime.now();
            DateTime start = parseDateTime12h(date_[index], starttime_[index]);
            DateTime end = parseDateTime12h(date_[index], endtime_[index]);

            // Only show question during exam time
            bool showQuestion = now.isAfter(start) && now.isBefore(end);

            return Container(
              width: sw * 0.9,
              margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
              child: Card(
                elevation: 6,
                shadowColor: Colors.black26,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "StartTime: ${starttime_[index]}",
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                          color: Colors.redAccent,
                        ),
                      ),
                      Text(
                        "EndTime: ${endtime_[index]}",
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                          color: Colors.redAccent,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "📅 ${date_[index]}",
                            style: const TextStyle(
                              fontSize: 15,
                              color: Colors.black54,
                            ),
                          ),
                          Text(
                            "Type: ${type_[index]}",
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),

                      // Show question only after start time
                      if (showQuestion) ...[
                        Text(
                          question_[index],
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                        const Divider(height: 20, thickness: 1),
                        if (file_[index].isNotEmpty)
                          ElevatedButton.icon(
                            onPressed: () {
                              openFile(file_[index]);
                            },
                            icon: const Icon(Icons.attach_file, color: Colors.white),
                            label: const Text("Open Attachment"),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: kDarkGreenColor,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                        const SizedBox(height: 16),
                      ],

                      Align(
                        alignment: Alignment.centerRight,
                        child: Builder(
                          builder: (context) {
                            if (now.isBefore(start)) {
                              return const Text(
                                "Wait for exam start time",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.orange,
                                ),
                              );
                            } else if (now.isAfter(end)) {
                              return const Text(
                                "Exam Time Over",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.red,
                                ),
                              );
                            } else {
                              return OutlinedButton.icon(
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: Colors.black,
                                  side: const BorderSide(color: Colors.black),
                                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                onPressed: () async {
                                  SharedPreferences sh = await SharedPreferences.getInstance();
                                  sh.setString("qid", id_[index]);
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => EnterSolutionPage(),
                                    ),
                                  );
                                },
                                icon: const Icon(Icons.edit_note),
                                label: const Text("Attend"),
                              );
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
