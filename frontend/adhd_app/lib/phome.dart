// import 'package:flutter/material.dart';
//
// void main() {
//   runApp(MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'School App',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//       ),
//       home: HomePage(),
//     );
//   }
// }
//
// class HomePage extends StatefulWidget {
//   @override
//   _HomePageState createState() => _HomePageState();
// }
//
// class _HomePageState extends State<HomePage> {
//   int _currentIndex = 0;
//
//   final List<String> _titles = [
//     "Home",
//     "Feedback",
//     "Assessment",
//     "Password",
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           _titles[_currentIndex],
//           style: const TextStyle(color: Colors.white),
//         ),
//         centerTitle: true,
//         backgroundColor: Colors.black,
//         actions: [
//           IconButton(
//             onPressed: () {
//               // 👉 Add your logout logic here
//               print("Logout pressed");
//             },
//             icon: const Icon(Icons.logout, color: Colors.white),
//           ),
//         ],
//       ),
//
//       body: Container(
//         color: Colors.black, // 🔹 set background color
//         child: SingleChildScrollView(
//           child: Column(
//             children: [
//               // Top image
//               Image.asset(
//                 "assets/aut.jpg", // add your image in assets folder
//                 height: 200,
//                 width: double.infinity,
//                 fit: BoxFit.cover,
//               ),
//
//               const SizedBox(height: 20),
//
//               // Manage Student
//               _buildOptionCard("Manage Student", Icons.people, Colors.teal),
//
//               // View Test
//               _buildOptionCard("View Test", Icons.assignment, Colors.blue),
//
//               // View Study Material
//               _buildOptionCard("View Study Material", Icons.menu_book, Colors.deepPurple),
//
//               // Result
//               _buildOptionCard("Result", Icons.bar_chart, Colors.orange),
//             ],
//           ),
//         ),
//       ),
//
//       // Bottom Navigation
//       bottomNavigationBar: BottomNavigationBar(
//         backgroundColor: Colors.black54,
//         currentIndex: _currentIndex,
//         type: BottomNavigationBarType.fixed,
//         selectedItemColor: Colors.white,
//         unselectedItemColor: Colors.grey,
//         onTap: (index) {
//           setState(() {
//             _currentIndex = index;
//           });
//         },
//         items: const [
//           BottomNavigationBarItem(
//             icon: Icon(Icons.home),
//             label: "Home",
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.feedback),
//             label: "Feedback",
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.check_circle),
//             label: "Assessment",
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.lock),
//             label: "Password",
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildOptionCard(String title, IconData icon, Color color) {
//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: color.withOpacity(0.1),
//         borderRadius: BorderRadius.circular(15),
//         border: Border.all(color: color, width: 2),
//       ),
//       child: Row(
//         children: [
//           Icon(icon, size: 40, color: color),
//           const SizedBox(width: 20),
//           Text(
//             title,
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:adhd_app/autism%20check.dart';
import 'package:adhd_app/changepassword.dart';
import 'package:adhd_app/check%20autism.dart';
import 'package:adhd_app/feedback.dart';
import 'package:adhd_app/temp/auth/auth_page_check.dart';
import 'package:adhd_app/view%20expert.dart';
import 'package:adhd_app/view%20guidline.dart';
import 'package:adhd_app/view%20results.dart';
import 'package:adhd_app/view%20student.dart';
import 'package:adhd_app/view%20study%20materials.dart';
import 'package:adhd_app/view%20test.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'School App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  final List<String> _titles = [
    "Home",
    "Expert",
    "Feedback",
    // "Check",
    // "Assessment",
    "Password",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _titles[_currentIndex],
          style: const TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.black,
        actions: [
          IconButton(
            onPressed: () {

              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const AuthPageCheck(),
                ),
              );



              print("Logout pressed");
            },
            icon: const Icon(Icons.logout, color: Colors.white),
          ),
        ],
      ),

      body: Container(
        color: Colors.black, // 🔹 background color
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Top image
              Image.asset(
                "assets/aut.jpg",
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),

              const SizedBox(height: 20),

              // Manage Student
              _buildOptionCard("Manage Child", Icons.people, Colors.teal, ViewStudentPage(title: 'View Students',)),

              // View Test
              _buildOptionCard("Autism Check", Icons.check_circle, Colors.blue, AutismChecking()),

              // View Study Material
              _buildOptionCard("View Study Material", Icons.menu_book, Colors.deepPurple, ViewStudyMaterialPage(title: 'View Study Materials')),

              // Result
              _buildOptionCard("Result", Icons.bar_chart, Colors.orange, ViewResultPage(title: 'View Result')),
            ],
          ),
        ),
      ),

      // Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black54,
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
            if(_currentIndex == 0){
              Navigator.push(context, MaterialPageRoute(builder: (context)=> HomePage()));
            }


            else if(_currentIndex == 1){
              Navigator.push(context, MaterialPageRoute(builder: (context)=> ViewExpertPage(title: 'View Expert')));
            }


            else if(_currentIndex == 2){
              Navigator.push(context, MaterialPageRoute(builder: (context)=> MyFeedbackPage(title: 'Send Feedback')));
            }

            else{
              Navigator.push(context, MaterialPageRoute(builder: (context)=> MyChangePasswordPage(title: 'Change Password')));
            }

          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Expert"),
          BottomNavigationBarItem(icon: Icon(Icons.feedback), label: "Feedback"),
          // BottomNavigationBarItem(icon: Icon(Icons.upload), label: "Check"),
          // BottomNavigationBarItem(icon: Icon(Icons.check_circle), label: "Assessment"),
          BottomNavigationBarItem(icon: Icon(Icons.lock), label: "Password"),
        ],
      ),
    );
  }

  Widget _buildOptionCard(String title, IconData icon, Color color, Widget nextPage) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => nextPage),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: color, width: 2),
        ),
        child: Row(
          children: [
            Icon(icon, size: 40, color: color),
            const SizedBox(width: 20),
            Text(
              title,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color),
            ),
          ],
        ),
      ),
    );
  }
}
