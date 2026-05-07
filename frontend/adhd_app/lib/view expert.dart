// import 'package:autism/chat.dart';
// import 'package:autism/constants.dart';
// import 'package:autism/view%20test.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'package:shared_preferences/shared_preferences.dart';
//
// void main() {
//   runApp(const ViewExpert());
// }
//
// class ViewExpert extends StatelessWidget {
//   const ViewExpert({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'View Expert',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Color.fromARGB(255, 18, 82, 98)),
//         useMaterial3: true,
//       ),
//       home: const ViewExpertPage(title: 'View Expert'),
//     );
//   }
// }
//
// class ViewExpertPage extends StatefulWidget {
//   const ViewExpertPage({super.key, required this.title});
//   final String title;
//
//   @override
//   State<ViewExpertPage> createState() => _ViewExpertPageState();
// }
//
// class _ViewExpertPageState extends State<ViewExpertPage> {
//   _ViewExpertPageState() {
//     viewExpert();
//   }
//
//   List<String> id_ = <String>[];
//   List<String> name_ = <String>[];
//   List<String> email_ = <String>[];
//   List<String> phone_ = <String>[];
//   List<String> qualification_ = <String>[];
//   List<String> place_ = <String>[];
//   List<String> LOGIN_ = <String>[];
//   List<String> photo_ = <String>[]; // <-- added photo
//
//   Future<void> viewExpert() async {
//     List<String> id = <String>[];
//     List<String> name = <String>[];
//     List<String> email = <String>[];
//     List<String> phone = <String>[];
//     List<String> LOGIN = <String>[];
//     List<String> qualification = <String>[];
//     List<String> place = <String>[];
//     List<String> photo = <String>[]; // <-- added
//
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String urls = sh.getString('url').toString();
//       String lid = sh.getString('lid').toString();
//       String url = '$urls/myapp/view_experts/';
//
//       var resp = await http.post(Uri.parse(url), body: {'lid': lid});
//       var jsondata = json.decode(resp.body);
//       String statuss = jsondata['status'];
//
//       var arr = jsondata["data"];
//
//       for (int i = 0; i < arr.length; i++) {
//         id.add(arr[i]['id'].toString());
//         name.add(arr[i]['name'].toString());
//         email.add(arr[i]['email'].toString());
//         phone.add(arr[i]['phone'].toString());
//         LOGIN.add(arr[i]['LOGIN'].toString());
//         qualification.add(arr[i]['qualification'].toString());
//         place.add(arr[i]['place'].toString());
//         photo.add(arr[i]['photo']); // <-- assign photo
//       }
//
//       setState(() {
//         id_ = id;
//         name_ = name;
//         email_ = email;
//         phone_ = phone;
//         qualification_ = qualification;
//         place_ = place;
//         photo_ = photo;
//         LOGIN_=LOGIN;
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
//                 'View Expert',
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
//                   child: Row(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // Show photo
//                       ClipRRect(
//                         borderRadius: BorderRadius.circular(12),
//                         child: Image.network(
//                           photo_[index],
//                           height: 80,
//                           width: 80,
//                           fit: BoxFit.cover,
//                           errorBuilder: (context, error, stackTrace) {
//                             return Container(
//                               height: 80,
//                               width: 80,
//                               color: Colors.grey.shade300,
//                               child: const Icon(Icons.person, size: 40, color: Colors.grey),
//                             );
//                           },
//                         ),
//                       ),
//                       const SizedBox(width: 16),
//                       // Details
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//
//                             Text("Name: ${name_[index]}",
//                                 style: const TextStyle(fontSize: 15)),
//                             Text("Email: ${email_[index]}",
//                                 style: const TextStyle(fontSize: 14)),
//                             Text("Phone: ${phone_[index]}",
//                                 style: const TextStyle(fontSize: 14)),
//                             Text("Qualification: ${qualification_[index]}",
//                                 style: const TextStyle(fontSize: 14)),
//                             Text("Place: ${place_[index]}",
//                                 style: const TextStyle(fontSize: 14)),
//
//                             ElevatedButton(onPressed: () async {
//                               SharedPreferences sh = await SharedPreferences.getInstance();
//                               sh.setString("aid", LOGIN_[index].toString());
//                               sh.setString("name", name_[index].toString());
//
//                               Navigator.push(context, MaterialPageRoute(builder: (context)=> MyChatPage(title: 'Chat')));
//
//
//
//
//                             }, child: Text("Chat")),
//                             ElevatedButton(onPressed: () async {
//                               SharedPreferences sh = await SharedPreferences.getInstance();
//                               sh.setString("tid", id_[index].toString());
//
//                               Navigator.push(context, MaterialPageRoute(builder: (context)=> ViewTestPage(title: 'Chat')));
//
//
//
//
//                             }, child: Text("Test")),
//
//
//
//
//                           ],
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
import 'package:adhd_app/chat.dart';
import 'package:adhd_app/constants.dart';
import 'package:adhd_app/view%20test.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const ViewExpert());
}

class ViewExpert extends StatelessWidget {
  const ViewExpert({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'View Expert',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
            seedColor: const Color.fromARGB(255, 18, 82, 98)),
        useMaterial3: true,
      ),
      home: const ViewExpertPage(title: 'View Expert'),
    );
  }
}

class ViewExpertPage extends StatefulWidget {
  const ViewExpertPage({super.key, required this.title});
  final String title;

  @override
  State<ViewExpertPage> createState() => _ViewExpertPageState();
}

class _ViewExpertPageState extends State<ViewExpertPage> {
  _ViewExpertPageState() {
    viewExpert();
  }

  List<String> id_ = <String>[];
  List<String> name_ = <String>[];
  List<String> email_ = <String>[];
  List<String> phone_ = <String>[];
  List<String> qualification_ = <String>[];
  List<String> place_ = <String>[];
  List<String> LOGIN_ = <String>[];
  List<String> photo_ = <String>[];

  Future<void> viewExpert() async {
    List<String> id = <String>[];
    List<String> name = <String>[];
    List<String> email = <String>[];
    List<String> phone = <String>[];
    List<String> LOGIN = <String>[];
    List<String> qualification = <String>[];
    List<String> place = <String>[];
    List<String> photo = <String>[];

    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url').toString();
      String lid = sh.getString('lid').toString();
      String url = '$urls/myapp/view_experts/';

      var resp = await http.post(Uri.parse(url), body: {'lid': lid});
      var jsondata = json.decode(resp.body);
      String statuss = jsondata['status'];

      var arr = jsondata["data"];
      for (int i = 0; i < arr.length; i++) {
        id.add(arr[i]['id'].toString());
        name.add(arr[i]['name'].toString());
        email.add(arr[i]['email'].toString());
        phone.add(arr[i]['phone'].toString());
        LOGIN.add(arr[i]['LOGIN'].toString());
        qualification.add(arr[i]['qualification'].toString());
        place.add(arr[i]['place'].toString());
        photo.add(urls+arr[i]['photo']);
      }

      setState(() {
        id_ = id;
        name_ = name;
        email_ = email;
        phone_ = phone;
        qualification_ = qualification;
        place_ = place;
        photo_ = photo;
        LOGIN_ = LOGIN;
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
        backgroundColor: const Color(0xFFFFFFFF), // 🔹 dark background
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: const Color(0xFF171717),
          elevation: 0.0,
          leadingWidth: 0.0,
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CircleAvatar(
                backgroundColor: Colors.white24,
                radius: 20.0,
                child: IconButton(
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
              ),
              Text(
                'View Expert',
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
                color: Colors.white, // 🔹 white card
                elevation: 6,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: const BorderSide(color: Colors.black26),
                ),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Profile photo
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          photo_[index],
                          height: 80,
                          width: 80,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              height: 80,
                              width: 80,
                              color: Colors.grey.shade300,
                              child: const Icon(Icons.person,
                                  size: 40, color: Colors.grey),
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 16),

                      // Details + buttons
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Name: ${name_[index]}",
                                style: const TextStyle(
                                    fontSize: 15, color: Colors.black)),
                            Text("Email: ${email_[index]}",
                                style: const TextStyle(
                                    fontSize: 14, color: Colors.black87)),
                            Text("Phone: ${phone_[index]}",
                                style: const TextStyle(
                                    fontSize: 14, color: Colors.black87)),
                            Text("Qualification: ${qualification_[index]}",
                                style: const TextStyle(
                                    fontSize: 14, color: Colors.black87)),
                            Text("Place: ${place_[index]}",
                                style: const TextStyle(
                                    fontSize: 14, color: Colors.black87)),
                            const SizedBox(height: 10),

                            // Action buttons
                            Row(
                              children: [
                                OutlinedButton(
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: Colors.black,
                                    side: const BorderSide(color: Colors.black),
                                  ),
                                  onPressed: () async {
                                    SharedPreferences sh =
                                    await SharedPreferences.getInstance();
                                    sh.setString("aid", LOGIN_[index]);
                                    sh.setString("name", name_[index]);
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => MyChatPage(
                                              title: 'Chat')),
                                    );
                                  },
                                  child: const Text("Chat"),
                                ),
                                const SizedBox(width: 8),
                                OutlinedButton(
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: Colors.black,
                                    side: const BorderSide(color: Colors.black),
                                  ),
                                  onPressed: () async {
                                    SharedPreferences sh =
                                    await SharedPreferences.getInstance();
                                    sh.setString("tid", id_[index]);
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              ViewTestPage(title: 'Test')),
                                    );
                                  },
                                  child: const Text("Test"),
                                ),
                              ],
                            )
                          ],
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
