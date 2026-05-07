// import 'package:autism/add%20student.dart';
// import 'package:autism/constants.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'package:shared_preferences/shared_preferences.dart';
//
// void main() {
//   runApp(const ViewStudent());
// }
//
// class ViewStudent extends StatelessWidget {
//   const ViewStudent({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'View Student',
//       theme: ThemeData(
//         colorScheme:
//         ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 18, 82, 98)),
//         useMaterial3: true,
//       ),
//       home: const ViewStudentPage(title: 'View Student'),
//     );
//   }
// }
//
// class ViewStudentPage extends StatefulWidget {
//   const ViewStudentPage({super.key, required this.title});
//
//   final String title;
//
//   @override
//   State<ViewStudentPage> createState() => _ViewStudentPageState();
// }
//
// class _ViewStudentPageState extends State<ViewStudentPage> {
//   _ViewStudentPageState() {
//     viewStudent();
//   }
//
//   List<String> id_ = <String>[];
//   List<String> name_ = <String>[];
//   List<String> age_ = <String>[];
//   List<String> photo_ = <String>[];
//
//   Future<void> viewStudent() async {
//     List<String> id = <String>[];
//     List<String> name = <String>[];
//     List<String> age = <String>[];
//     List<String> photo = <String>[];
//
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String urls = sh.getString('url').toString();
//       String lid = sh.getString('lid').toString();
//       String url = '$urls/myapp/view_student/'; // <-- your API endpoint
//
//       var data = await http.post(Uri.parse(url), body: {'lid': lid});
//       var jsondata = json.decode(data.body);
//       String statuss = jsondata['status'];
//
//       var arr = jsondata["data"];
//
//       for (int i = 0; i < arr.length; i++) {
//         id.add(arr[i]['id'].toString());
//         name.add(arr[i]['name'].toString());
//         age.add(arr[i]['age'].toString());
//         photo.add(urls+arr[i]['photo']); // must be full URL or path
//       }
//
//       setState(() {
//         id_ = id;
//         name_ = name;
//         age_ = age;
//         photo_ = photo;
//       });
//
//       print(statuss);
//     } catch (e) {
//       print("Error ------------------- " + e.toString());
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     double sw = MediaQuery.of(context).size.width;
//     return WillPopScope(
//       onWillPop: () async {
//         return true;
//       },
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
//                 'View Student',
//                 style: GoogleFonts.poppins(
//                   color: kDarkGreenColor,
//                   fontSize: 22.0,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//               const SizedBox(
//                 width: 40.0,
//               ),
//             ],
//           ),
//         ),
//         body: ListView.builder(
//           itemCount: id_.length,
//           itemBuilder: (BuildContext context, int index) {
//             return Column(
//               children: [
//                 Container(
//                   width: sw * 0.9,
//                   child: Card(
//                     elevation: 4,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Container(
//                       color: kGinColor,
//                       padding: const EdgeInsets.all(16),
//                       child: Row(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           // Student Photo
//                           ClipRRect(
//                             borderRadius: BorderRadius.circular(12),
//                             child: Image.network(
//                               photo_[index],
//                               width: 80,
//                               height: 80,
//                               fit: BoxFit.cover,
//                               errorBuilder: (context, error, stackTrace) {
//                                 return const Icon(Icons.person, size: 80);
//                               },
//                             ),
//                           ),
//                           const SizedBox(width: 16),
//
//                           // Student Details
//                           Expanded(
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//
//                                 const SizedBox(height: 8),
//                                 Text(
//                                   "Name: ${name_[index]}",
//                                   style: const TextStyle(fontSize: 16),
//                                 ),
//                                 const SizedBox(height: 8),
//                                 Text(
//                                   "Age: ${age_[index]}",
//                                   style: const TextStyle(fontSize: 16),
//                                 ),
//                                 const SizedBox(height: 8),
//                                 Row(
//                                   children: [
//                                     ElevatedButton(onPressed: (){}, child: Text("Edit")),
//                                     ElevatedButton(onPressed: (){}, child: Text("Delete")),
//
//
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             );
//           },
//         ),
//
//         floatingActionButton: FloatingActionButton(
//           backgroundColor: Colors.blue, // customize color
//           onPressed: () {
//             Navigator.push(context, MaterialPageRoute(builder: (context)=> AddStudentPage()));
//
//           },
//           child: const Icon(Icons.add, color: Colors.white), // 🔹 FAB icon
//         ),
//
//       ),
//     );
//   }
//
//
// }


import 'package:adhd_app/add%20student.dart';
import 'package:adhd_app/constants.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const ViewStudent());
}

class ViewStudent extends StatelessWidget {
  const ViewStudent({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'View Student',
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
      home: const ViewStudentPage(title: 'View Student'),
    );
  }
}

class ViewStudentPage extends StatefulWidget {
  const ViewStudentPage({super.key, required this.title});

  final String title;

  @override
  State<ViewStudentPage> createState() => _ViewStudentPageState();
}

class _ViewStudentPageState extends State<ViewStudentPage> {
  _ViewStudentPageState() {
    viewStudent();
  }

  List<String> id_ = <String>[];
  List<String> name_ = <String>[];
  List<String> age_ = <String>[];
  List<String> photo_ = <String>[];

  Future<void> viewStudent() async {
    List<String> id = <String>[];
    List<String> name = <String>[];
    List<String> age = <String>[];
    List<String> photo = <String>[];

    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url').toString();
      String lid = sh.getString('lid').toString();
      String url = '$urls/myapp/view_student/';

      var data = await http.post(Uri.parse(url), body: {'lid': lid});
      var jsondata = json.decode(data.body);
      String statuss = jsondata['status'];

      var arr = jsondata["data"];

      for (int i = 0; i < arr.length; i++) {
        id.add(arr[i]['id'].toString());
        name.add(arr[i]['name'].toString());
        age.add(arr[i]['age'].toString());
        photo.add(urls + arr[i]['photo']);
      }

      setState(() {
        id_ = id;
        name_ = name;
        age_ = age;
        photo_ = photo;
      });

      print(statuss);
    } catch (e) {
      print("Error ------------------- " + e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    double sw = MediaQuery.of(context).size.width;
    return WillPopScope(
      onWillPop: () async {
        return true;
      },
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
                    color: Colors.white,
                    size: 20.0,
                  ),
                ),
              ),
              Text(
                'View Student',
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
            return Column(
              children: [
                Container(
                  width: sw * 0.9,
                  child: Card(
                    color: Colors.white, // 🔹 card = white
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
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.network(
                              photo_[index],
                              width: 80,
                              height: 80,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return const Icon(Icons.person,
                                    size: 80, color: Colors.black);
                              },
                            ),
                          ),
                          const SizedBox(width: 16),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Name: ${name_[index]}",
                                  style: const TextStyle(
                                      fontSize: 16, color: Colors.black),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  "Age: ${age_[index]}",
                                  style: const TextStyle(
                                      fontSize: 16, color: Colors.black),
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  children: [

                                    OutlinedButton(
                                      style: OutlinedButton.styleFrom(
                                        foregroundColor: Colors.black,
                                        side:
                                        const BorderSide(color: Colors.black),
                                      ),
                                      onPressed: () async {
                                        final sh = await SharedPreferences.getInstance();


                                        String url = sh.getString("url").toString();
                                        String lid = sh.getString("lid").toString();
                                        print(url);
                                        try {
                                          var uri = Uri.parse('$url/myapp/delete_student/');
                                          var request = http.MultipartRequest('POST', uri);

                                        request.fields['sid'] = id_[index];

                                        var response = await request.send();

                                        if (response.statusCode == 200) {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                        backgroundColor: Colors.black87,
                                        content: Text(
                                        'Successfully Deleted',
                                        style: TextStyle(color: Colors.white),
                                        ),
                                        duration: Duration(seconds: 3),
                                        ),
                                        );
                                        Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                        builder: (context) =>
                                        ViewStudentPage(title: 'View Students'),
                                        ),
                                        );
                                        }
                                        } catch (e) {
                                        print(e);
                                        }

                                      },
                                      child: const Text("Delete"),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),

        floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.white,
          onPressed: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => AddStudentPage()));
          },
          child: const Icon(Icons.add, color: Colors.black),
        ),
      ),
    );
  }
}
