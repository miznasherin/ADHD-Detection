// import 'package:autism/constants.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'package:shared_preferences/shared_preferences.dart';
//
// void main() {
//   runApp(const ViewTest());
// }
//
// class ViewTest extends StatelessWidget {
//   const ViewTest({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'View Test',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Color.fromARGB(255, 18, 82, 98)),
//         useMaterial3: true,
//       ),
//       home: const ViewTestPage(title: 'View Test'),
//     );
//   }
// }
//
// class ViewTestPage extends StatefulWidget {
//   const ViewTestPage({super.key, required this.title});
//   final String title;
//
//   @override
//   State<ViewTestPage> createState() => _ViewTestPageState();
// }
//
// class _ViewTestPageState extends State<ViewTestPage> {
//   _ViewTestPageState() {
//     viewTest();
//   }
//
//   List<String> id_ = <String>[];
//   List<String> date_ = <String>[];
//   List<String> level_ = <String>[];
//   List<String> title_ = <String>[];
//   List<String> details_ = <String>[];
//
//   Future<void> viewTest() async {
//     List<String> id = <String>[];
//     List<String> date = <String>[];
//     List<String> level = <String>[];
//     List<String> title = <String>[];
//     List<String> details = <String>[];
//
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String urls = sh.getString('url').toString();
//       String lid = sh.getString('lid').toString();
//       String tid = sh.getString('tid').toString();
//       String url = '$urls/myapp/view_test/'; // <-- backend endpoint
//
//       var resp = await http.post(Uri.parse(url), body: {'lid': lid,'eid':tid,});
//       var jsondata = json.decode(resp.body);
//       String statuss = jsondata['status'];
//
//       var arr = jsondata["data"];
//
//       for (int i = 0; i < arr.length; i++) {
//         id.add(arr[i]['id'].toString());
//         date.add(arr[i]['date']);
//         level.add(arr[i]['level']);
//         title.add(arr[i]['title']);
//         details.add(arr[i]['details']);
//       }
//
//       setState(() {
//         id_ = id;
//         date_ = date;
//         level_ = level;
//         title_ = title;
//         details_ = details;
//       });
//
//       print(statuss);
//     } catch (e) {
//       print("Error ------------------- ${e.toString()}");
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
//                 'View Test',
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
//                   color: kGinColor,
//                   padding: const EdgeInsets.all(16),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//
//                       Text("Date: ${date_[index]}",
//                           style: const TextStyle(fontSize: 14)),
//                       const SizedBox(height: 8),
//                       Text("Level: ${level_[index]}",
//                           style: const TextStyle(
//                               fontSize: 15, fontWeight: FontWeight.w500)),
//                       const SizedBox(height: 8),
//                       Text("Title: ${title_[index]}",
//                           style: const TextStyle(fontSize: 15)),
//                       const SizedBox(height: 8),
//                       Text("Details: ${details_[index]}",
//                           style: const TextStyle(fontSize: 14)),
//
//                       OutlinedButton(
//                         style: OutlinedButton.styleFrom(
//                           foregroundColor: Colors.black,
//                           side: const BorderSide(color: Colors.black),
//                         ),
//                         onPressed: () async {
//                           SharedPreferences sh =
//                           await SharedPreferences.getInstance();
//                           sh.setString("tid", id_[index]);
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                                 builder: (context) =>
//                                     ViewTestPage(title: 'Test')),
//                           );
//                         },
//                         child: const Text("Test"),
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


import 'package:adhd_app/constants.dart';
import 'package:adhd_app/phome.dart';
import 'package:adhd_app/view%20questions.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const ViewTest());
}

class ViewTest extends StatelessWidget {
  const ViewTest({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'View Test',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
            seedColor: const Color.fromARGB(255, 18, 82, 98)),
        useMaterial3: true,
      ),
      home: const ViewTestPage(title: 'View Test'),
    );
  }
}

class ViewTestPage extends StatefulWidget {
  const ViewTestPage({super.key, required this.title});
  final String title;

  @override
  State<ViewTestPage> createState() => _ViewTestPageState();
}

class _ViewTestPageState extends State<ViewTestPage> {
  _ViewTestPageState() {
    viewTest();
  }

  List<String> id_ = <String>[];
  List<String> date_ = <String>[];
  List<String> level_ = <String>[];
  List<String> title_ = <String>[];
  List<String> details_ = <String>[];

  Future<void> viewTest() async {
    List<String> id = <String>[];
    List<String> date = <String>[];
    List<String> level = <String>[];
    List<String> title = <String>[];
    List<String> details = <String>[];

    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url').toString();
      String lid = sh.getString('lid').toString();
      String tid = sh.getString('tid').toString();
      String url = '$urls/myapp/view_test/';

      var resp = await http.post(Uri.parse(url), body: {
        'lid': lid,
        'eid': tid,
      });
      var jsondata = json.decode(resp.body);
      String statuss = jsondata['status'];

      var arr = jsondata["data"];

      for (int i = 0; i < arr.length; i++) {
        id.add(arr[i]['id'].toString());
        date.add(arr[i]['date']);
        level.add(arr[i]['level']);
        title.add(arr[i]['title']);
        details.add(arr[i]['details']);
      }

      setState(() {
        id_ = id;
        date_ = date;
        level_ = level;
        title_ = title;
        details_ = details;
      });

      print(statuss);
    } catch (e) {
      print("Error ------------------- ${e.toString()}");
    }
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

                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => HomePage(),
                      ),
                    );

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
                'View Test',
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
            return Container(
              width: sw * 0.9,
              margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
              child: Card(
                color: Colors.white,
                elevation: 6,
                shadowColor: Colors.black38,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title
                      Text(
                        title_[index],
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 8),

                      // Level + Date row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Level: ${level_[index]}",
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.black54,
                            ),
                          ),
                          Text(
                            "📅 ${date_[index]}",
                            style: const TextStyle(
                              fontSize: 13,
                              color: Colors.black45,
                            ),
                          ),
                        ],
                      ),
                      const Divider(height: 20, thickness: 1),

                      // Details
                      Text(
                        details_[index],
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Button aligned right
                      Align(
                        alignment: Alignment.centerRight,
                        child: OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.black,
                            side: const BorderSide(color: Colors.black),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: () async {
                            SharedPreferences sh =
                            await SharedPreferences.getInstance();
                            sh.setString("tid", id_[index]);
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    ViewQuestionPage(title: 'Question'),
                              ),
                            );
                          },
                          icon: const Icon(Icons.assignment_outlined),
                          label: const Text("Open Question"),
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
