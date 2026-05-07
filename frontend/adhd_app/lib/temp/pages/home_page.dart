// import 'dart:async';
// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:provider/provider.dart';
// import 'package:autism/temp/pages/folder_page.dart';
// import 'package:autism/temp/services/providers/storage_provider.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import '../../indexviewprofile.dart';
// import '../../viewactivity.dart';
// import '../../viewreply.dart';
// import '../auth/auth_page_check.dart';
// import 'bottom_nav.dart';
//
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:workmanager/workmanager.dart';
//
// void main() {
//   // needed if you intend to initialize in the `main` function
//   WidgetsFlutterBinding.ensureInitialized();
//   Workmanager().initialize(
//
//     // The top level function, aka callbackDispatcher
//       callbackDispatcher,
//
//       // If enabled it will post a notification whenever
//       // the task is running. Handy for debugging tasks
//       isInDebugMode: true);
// // Periodic task registration
//   Workmanager().registerPeriodicTask(
//     "2",
//
//     //This is the value that will be
//     // returned in the callbackDispatcher
//     "simplePeriodicTask",
//
//     // When no frequency is provided
//     // the default 15 minutes is set.
//     // Minimum frequency is 15 min.
//     // Android will automatically change
//     // your frequency to 15 min
//     // if you have configured a lower frequency.
//     frequency: Duration(seconds: 15),
//   );
//   runApp(const HomeNew());
// }
// void callbackDispatcher(String message, String date) {
//   print("hiii");
//
//   // Workmanager().executeTask((task, inputData) {
//   // initialise the plugin of flutterlocalnotifications.
//   FlutterLocalNotificationsPlugin flip =
//   new FlutterLocalNotificationsPlugin();
//
//   // app_icon needs to be a added as a drawable
//   // resource to the Android head project.
//   var android = new AndroidInitializationSettings('@mipmap/ic_launcher');
//   // var IOS = new IOSInitializationSettings();
//
//   // initialise settings for both Android and iOS device.
//   var settings = new InitializationSettings(android: android);
//   flip.initialize(settings);
//   _showNotificationWithDefaultSound(flip, message,date);
//   // return Future.value(true);
//   // });
// }
//
// Future _showNotificationWithDefaultSound(flip,String message,String date) async {
// // Show a notification after every 15 minute with the first
// // appearance happening a minute after invoking the method
//   var androidPlatformChannelSpecifics = AndroidNotificationDetails(
//       'your channel id', 'your channel name',
//       importance: Importance.max, priority: Priority.high);
//
// // initialise channel platform for both Android and iOS device.
//   var platformChannelSpecifics =
//   new NotificationDetails(android: androidPlatformChannelSpecifics);
//   await flip.show(
//       0,
//       'Notification',
//       date+"\n"+message,
//       platformChannelSpecifics,
//       payload: 'Default_Sound');
// }
//
// class HomeNew extends StatelessWidget {
//   const HomeNew({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Home',
//       theme: ThemeData(
//         colorScheme:
//         ColorScheme.fromSeed(seedColor: Color.fromARGB(255, 18, 82, 98)),
//         useMaterial3: true,
//       ),
//       home: HomePage(),
//     );
//   }
// }
//
// class HomePage extends StatefulWidget {
//   @override
//   State<HomePage> createState() => _HomePageState();
// }
//
// class _HomePageState extends State<HomePage> {
//   @override
//   void initState() {
//     a();
//     _timer=Timer.periodic(Duration(seconds: 15), (timer) {
//       getdata();
//     });
//     super.initState();
//   }
//   List images = [
//     'assets/grid/a.png',
//     'assets/grid/b.png',
//     'assets/grid/c.png',
//     'assets/grid/d.png',
//     'assets/grid/e.png',
//     'assets/grid/f.png',
//     'assets/grid/g.png',
//     'assets/grid/h.png',
//     'assets/grid/i.png',
//   ];
//   String uname_ = "";
//   String email_ = "";
//   String uphoto_ = "";
//   Timer? _timer;
//
//   a() async {
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String name = sh.getString('name').toString();
//     String email = sh.getString('email').toString();
//     String photo = sh.getString('photo').toString();
//
//     setState(() {
//       uname_ = name;
//       email_ = email;
//       uphoto_ = photo;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       // appBar: AppBar(
//       //   // title: Text('Home'),
//       //   automaticallyImplyLeading: false,
//       // ),
//       body: Column(
//         children: [
//           // header
//           Padding(
//             padding: const EdgeInsets.fromLTRB(10, 40, 10, 0),
//             child: Container(
//               height: 200,
//               width: double.maxFinite,
//               decoration: const BoxDecoration(
//                 color: Color.fromARGB(255, 73, 111, 235),
//                 borderRadius: BorderRadius.vertical(
//                   bottom: Radius.circular(22),
//                   top: Radius.circular(22),
//                 ),
//               ),
//               child: Stack(
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.fromLTRB(15, 32, 0, 0),
//                     child: Text(
//                       "Hello!",
//                       style: GoogleFonts.inter(
//                         fontSize: 28,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.white,
//                       ),
//                     ),
//                   ),
//                   Image.asset('assets/images/cont1.png'),
//                   Positioned(
//                     top: 10,
//                     left: 10,
//                     child: Image.asset('assets/images/cont2.png'),
//                   ),
//                   Positioned(
//                     top: 10,
//                     left: 10,
//                     child: Image.asset('assets/images/cont3.png'),
//                   ),
//                   Positioned(
//                     top: 30,
//                     left: 260,
//                     right: 0,
//                     child: ClipRRect(
//                         borderRadius: BorderRadius.circular(20),
//                         child: CircleAvatar(
//                           radius: 40,
//                           backgroundImage: NetworkImage(uphoto_),
//                         )),
//                   ),
//                   Positioned(
//                     bottom: 1,
//                     right: 293,
//                     child: Image.asset('assets/images/block.png'),
//                   ),
//                   Positioned(
//                     bottom: 1,
//                     left: 330,
//                     child: Image.asset('assets/images/box1.png'),
//                   ),
//                   Padding(
//                       padding: const EdgeInsets.fromLTRB(
//                         15,
//                         80,
//                         20,
//                         0,
//                       ),
//                       child: Text(
//                         uname_ + "\n \n" + email_,
//                         style: GoogleFonts.inter(
//                           fontSize: 23,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.white,
//                         ),
//                       )),
//                 ],
//               ),
//             ),
//           ),
//
//           //grid view
//           Expanded(
//             child: GridView(
//               padding: const EdgeInsets.only(
//                 top: 10,
//               ),
//               gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                 crossAxisCount: 2,
//                 childAspectRatio: 3 / 3.8,
//               ),
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.fromLTRB(10, 10, 10, 12),
//                   child: GestureDetector(
//                     onTap: () {
//                       Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => ViewProfilePage(title: 'Profile'),
//                           ));
//                     },
//                     child: Container(
//                       alignment: Alignment.center,
//                       height: 60,
//                       width: 100,
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(12),
//                         color: const Color.fromARGB(40, 158, 158, 158),
//                       ),
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           ClipRRect(
//                             borderRadius: BorderRadius.circular(12),
//                             child: Image.asset(
//                               'assets/images/profile_person.png',
//                               scale: 0.7,
//                             ),
//                           ),
//                           // SizedBox(
//                           //   height: 15,
//                           // ),
//                           Padding(
//                             padding: const EdgeInsets.symmetric(
//                               horizontal: 5,
//                               vertical: 0,
//                             ),
//                             child: Text(
//                               "Profile".toUpperCase(),
//                               style: GoogleFonts.inter(
//                                 fontSize: 18,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                               textAlign: TextAlign.center,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.fromLTRB(10, 10, 10, 12),
//                   child: GestureDetector(
//                     onTap: () {
//                       Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => ViewActivity(
//                               title: "Activity",
//                             ),
//                           ));
//                     },
//                     child: Container(
//                       alignment: Alignment.center,
//                       height: 60,
//                       width: 100,
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(12),
//                         color: const Color.fromARGB(40, 158, 158, 158),
//                       ),
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           ClipRRect(
//                             borderRadius: BorderRadius.circular(12),
//                             child: Image.asset(
//                               'assets/images/activity.png',
//                               scale: 0.7,
//                             ),
//                           ),
//                           // SizedBox(
//                           //   height: 15,
//                           // ),
//                           Padding(
//                             padding: const EdgeInsets.symmetric(
//                               horizontal: 5,
//                               vertical: 0,
//                             ),
//                             child: Text(
//                               "activity".toUpperCase(),
//                               style: GoogleFonts.inter(
//                                 fontSize: 18,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                               textAlign: TextAlign.center,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.fromLTRB(10, 10, 10, 12),
//                   child: GestureDetector(
//                     onTap: () {
//                       Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => ViewReplyPage(
//                               title: "View Complaint",
//                             ),
//                           ));
//                     },
//                     child: Container(
//                       alignment: Alignment.center,
//                       height: 60,
//                       width: 100,
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(12),
//                         color: const Color.fromARGB(40, 158, 158, 158),
//                       ),
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           ClipRRect(
//                             borderRadius: BorderRadius.circular(12),
//                             child: Image.asset(
//                               'assets/images/comp.png',
//                               scale: 0.7,
//                             ),
//                           ),
//                           // SizedBox(
//                           //   height: 15,
//                           // ),
//                           Padding(
//                             padding: const EdgeInsets.symmetric(
//                               horizontal: 5,
//                               vertical: 0,
//                             ),
//                             child: Text(
//                               "Complaints".toUpperCase(),
//                               style: GoogleFonts.inter(
//                                 fontSize: 18,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                               textAlign: TextAlign.center,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.fromLTRB(10, 10, 10, 12),
//                   child: GestureDetector(
//                     onTap: () {
//                       _timer!.cancel();
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (context) => const AuthPageCheck(),
//                         ),
//                       );
//                     },
//                     child: Container(
//                       alignment: Alignment.center,
//                       height: 60,
//                       width: 100,
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(12),
//                         color: const Color.fromARGB(40, 158, 158, 158),
//                       ),
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           ClipRRect(
//                             borderRadius: BorderRadius.circular(12),
//                             child: Image.asset(
//                               'assets/images/log.png',
//                               scale: 0.7,
//                             ),
//                           ),
//                           // SizedBox(
//                           //   height: 15,
//                           // ),
//                           Padding(
//                             padding: const EdgeInsets.symmetric(
//                               horizontal: 5,
//                               vertical: 0,
//                             ),
//                             child: Text(
//                               "Logout".toUpperCase(),
//                               style: GoogleFonts.inter(
//                                 fontSize: 18,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                               textAlign: TextAlign.center,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//   String Reminer = "", id = "", Date = "", Time = "";
//
//   Future<void> getdata() async {
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     try {
//       // String url = "${sh.getString("url").toString()}/viewNotification/";
//
//
//       String url = sh.getString('url').toString();
//
//       final urls = Uri.parse('$url/myapp/user_viewnotifalert/');
//
//       String nid="0";
//       if(sh.containsKey("nid")==false) {}
//       else{
//         nid=sh.getString('nid').toString();
//       }
//       // Fluttertoast.showToast(msg:nid);
//
//       var datas = await http.post(urls, body: {'nid': nid });
//       var jsondata = json.decode(datas.body);
//       String status = jsondata['status'];
//       print(status);
//       if (status == "ok") {
//         String nid = jsondata['nid'].toString();
//         String message = jsondata['message'];
//         String date = jsondata['date'].toString();
//         sh.setString('nid',nid);
//         callbackDispatcher(message,date);
//
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: e.toString());
//       print("Error ------------------- " + e.toString());
//       //there is error during converting file image to base64 encoding.
//     }
//   }
// }
