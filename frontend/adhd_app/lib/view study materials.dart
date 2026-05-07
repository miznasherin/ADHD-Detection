// import 'package:autism/constants.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:url_launcher/url_launcher.dart'; // for opening files/links
//
// void main() {
//   runApp(const ViewStudyMaterial());
// }
//
// class ViewStudyMaterial extends StatelessWidget {
//   const ViewStudyMaterial({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'View Study Material',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Color.fromARGB(255, 18, 82, 98)),
//         useMaterial3: true,
//       ),
//       home: const ViewStudyMaterialPage(title: 'View Study Material'),
//     );
//   }
// }
//
// class ViewStudyMaterialPage extends StatefulWidget {
//   const ViewStudyMaterialPage({super.key, required this.title});
//   final String title;
//
//   @override
//   State<ViewStudyMaterialPage> createState() => _ViewStudyMaterialPageState();
// }
//
// class _ViewStudyMaterialPageState extends State<ViewStudyMaterialPage> {
//   _ViewStudyMaterialPageState() {
//     viewStudyMaterial();
//   }
//
//   List<String> id_ = <String>[];
//   List<String> date_ = <String>[];
//   List<String> file_ = <String>[];
//   List<String> title_ = <String>[];
//   List<String> expert_ = <String>[];
//
//   Future<void> viewStudyMaterial() async {
//     List<String> id = <String>[];
//     List<String> date = <String>[];
//     List<String> file = <String>[];
//     List<String> title = <String>[];
//     List<String> expert = <String>[];
//
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String urls = sh.getString('url').toString();
//       String lid = sh.getString('lid').toString();
//       String url = '$urls/myapp/view_study_material/'; // <-- backend API endpoint
//
//       var resp = await http.post(Uri.parse(url), body: {'lid': lid});
//       var jsondata = json.decode(resp.body);
//       String statuss = jsondata['status'];
//
//       var arr = jsondata["data"];
//
//       for (int i = 0; i < arr.length; i++) {
//         id.add(arr[i]['id'].toString());
//         date.add(arr[i]['date']);
//         file.add(arr[i]['file']); // file should be a URL or path
//         title.add(arr[i]['title']);
//         expert.add(arr[i]['expert']);
//       }
//
//       setState(() {
//         id_ = id;
//         date_ = date;
//         file_ = file;
//         title_ = title;
//         expert_ = expert;
//       });
//
//       print(statuss);
//     } catch (e) {
//       print("Error ------------------- ${e.toString()}");
//     }
//   }
//
//   // Function to open file links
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
//           automaticallyImplyLeading: false,
//           backgroundColor: Colors.white,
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
//                 'View Study Material',
//                 style: GoogleFonts.poppins(
//                   color: kDarkGreenColor,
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
//                       Text("ID: ${id_[index]}",
//                           style: const TextStyle(
//                               fontSize: 16, fontWeight: FontWeight.bold)),
//                       const SizedBox(height: 8),
//                       Text("Date: ${date_[index]}",
//                           style: const TextStyle(fontSize: 14)),
//                       const SizedBox(height: 8),
//                       Text("Title: ${title_[index]}",
//                           style: const TextStyle(
//                               fontSize: 15, fontWeight: FontWeight.w500)),
//                       const SizedBox(height: 8),
//                       Text("Expert: ${expert_[index]}",
//                           style: const TextStyle(fontSize: 15)),
//                       const SizedBox(height: 12),
//                       ElevatedButton.icon(
//                         onPressed: () {
//                           openFile(file_[index]);
//                         },
//                         icon: const Icon(Icons.picture_as_pdf, color: Colors.white),
//                         label: const Text("Open File"),
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: kDarkGreenColor,
//                           foregroundColor: Colors.white,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(8),
//                           ),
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
import 'package:adhd_app/constants.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const ViewStudyMaterial());
}

class ViewStudyMaterial extends StatelessWidget {
  const ViewStudyMaterial({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'View Study Material',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black, // 🔹 body = black
        colorScheme: const ColorScheme.dark(
          primary: Colors.black,
          secondary: Colors.white,
        ),
        textTheme: GoogleFonts.poppinsTextTheme(
          ThemeData.dark().textTheme,
        ),
        useMaterial3: true,
      ),
      home: const ViewStudyMaterialPage(title: 'View Study Material'),
    );
  }
}

class ViewStudyMaterialPage extends StatefulWidget {
  const ViewStudyMaterialPage({super.key, required this.title});
  final String title;

  @override
  State<ViewStudyMaterialPage> createState() => _ViewStudyMaterialPageState();
}

class _ViewStudyMaterialPageState extends State<ViewStudyMaterialPage> {
  _ViewStudyMaterialPageState() {
    viewStudyMaterial();
  }

  List<String> id_ = <String>[];
  List<String> date_ = <String>[];
  List<String> file_ = <String>[];
  List<String> title_ = <String>[];
  List<String> expert_ = <String>[];

  Future<void> viewStudyMaterial() async {
    List<String> id = <String>[];
    List<String> date = <String>[];
    List<String> file = <String>[];
    List<String> title = <String>[];
    List<String> expert = <String>[];

    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url').toString();
      String lid = sh.getString('lid').toString();
      String url = '$urls/myapp/view_study_material/';

      var resp = await http.post(Uri.parse(url), body: {'lid': lid});
      var jsondata = json.decode(resp.body);
      String statuss = jsondata['status'];

      var arr = jsondata["data"];

      for (int i = 0; i < arr.length; i++) {
        id.add(arr[i]['id'].toString());
        date.add(arr[i]['date']);
        file.add(urls+arr[i]['file']);
        title.add(arr[i]['title']);
        expert.add(arr[i]['expert']);
      }

      setState(() {
        id_ = id;
        date_ = date;
        file_ = file;
        title_ = title;
        expert_ = expert;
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

  @override
  Widget build(BuildContext context) {
    double sw = MediaQuery.of(context).size.width;
    return WillPopScope(
      onWillPop: () async => true,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Colors.black,
          elevation: 0.0,
          leadingWidth: 0.0,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CircleAvatar(
                backgroundColor: Colors.white,
                radius: 20.0,
                child: IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  splashRadius: 1.0,
                  icon: const Icon(
                    Icons.arrow_back_ios_new,
                    color: Colors.black,
                    size: 20.0,
                  ),
                ),
              ),
              Text(
                'View Study Material',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 20.0,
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
              margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
              child: Card(
                color: Colors.white, // 🔹 card white
                elevation: 6,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: const BorderSide(color: Colors.black26),
                ),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      const SizedBox(height: 8),
                      Text("Date: ${date_[index]}",
                          style: const TextStyle(fontSize: 14, color: Colors.black)),
                      const SizedBox(height: 8),
                      Text("Title: ${title_[index]}",
                          style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: Colors.black)),
                      const SizedBox(height: 8),
                      Text("Expert: ${expert_[index]}",
                          style: const TextStyle(fontSize: 15, color: Colors.black)),
                      const SizedBox(height: 12),
                      OutlinedButton.icon(
                        onPressed: () {
                          openFile(file_[index]);
                        },
                        icon: const Icon(Icons.picture_as_pdf, color: Colors.black),
                        label: const Text("Open File",
                            style: TextStyle(color: Colors.black)),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Colors.black),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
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
