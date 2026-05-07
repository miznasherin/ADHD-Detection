//
//
// import 'dart:convert';
//
// import 'package:autism/phome.dart';
// import 'package:autism/view%20student.dart';
// import 'package:flutter/material.dart';
//
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
// import 'dart:io';
// import 'package:image_picker/image_picker.dart';
//
// class EditStudentPage extends StatefulWidget {
//   const EditStudentPage({super.key});
//
//   @override
//   State<EditStudentPage> createState() => _EditStudentPageState();
// }
//
// class _EditStudentPageState extends State<EditStudentPage> {
//   TextEditingController firstnameController = TextEditingController();
//   TextEditingController ageController = TextEditingController();
//
//   final RegExp nameRegExp = RegExp(r'^[A-Za-z ]{2,25}$');
//   final RegExp pinRegExp = RegExp(r'^[0-9]{1,2}$');
//
//   XFile? _image;
//   XFile? _image;
//
//   _imgFromGallery() async {
//     XFile? image = await ImagePicker().pickImage(
//       source: ImageSource.gallery,
//     );
//     if (image != null) {
//       setState(() {
//         _image = image;
//       });
//     }
//   }
//
//   void _showPicker(context) {
//     showModalBottomSheet(
//       backgroundColor: Colors.black87,
//       context: context,
//       builder: (BuildContext bc) {
//         return SafeArea(
//           child: Wrap(
//             children: <Widget>[
//               ListTile(
//                 leading: const Icon(Icons.photo_library, color: Colors.white),
//                 title: const Text('Photo Library',
//                     style: TextStyle(color: Colors.white)),
//                 onTap: () {
//                   _imgFromGallery();
//                   Navigator.of(context).pop();
//                 },
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
//
//
//
//   void view_data() async {
//     SharedPreferences sh = await SharedPreferences.getInstance();
//     String url = sh.getString('url').toString();
//     String lid = sh.getString('lid').toString();
//
//     final urls = Uri.parse('$url/myapp/edit_child/');
//     try {
//       final response = await http.post(urls, body: {'lid': lid});
//       if (response.statusCode == 200) {
//         String status = jsonDecode(response.body)['status'];
//         if (status == 'ok') {
//           String name = jsonDecode(response.body)['name'];
//           String age = jsonDecode(response.body)['age'].toString();
//           String image = sh.getString("url").toString() +
//               jsonDecode(response.body)['photo'];
//
//           setState(() {
//             firstnameController.text = name;
//             ageController.text = age;
//
//             photo = image;
//           });
//         } else {
//           Fluttertoast.showToast(msg: 'Not Found');
//         }
//       } else {
//         Fluttertoast.showToast(msg: 'Network Error');
//       }
//     } catch (e) {
//       Fluttertoast.showToast(msg: e.toString());
//     }
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black38, // Dark mode background
//       appBar: AppBar(
//         backgroundColor: Colors.black,
//         title: const Text(
//           "Add Student",
//           style: TextStyle(color: Colors.white),
//         ),
//         iconTheme: const IconThemeData(color: Colors.white),
//         elevation: 0,
//       ),
//       body: Form(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(30.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Avatar
//               Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: Center(
//                   child: GestureDetector(
//                     onTap: () {
//                       _showPicker(context);
//                     },
//                     child: CircleAvatar(
//                       radius: 55,
//                       backgroundColor: Colors.white24,
//                       child: _image != null
//                           ? ClipRRect(
//                         borderRadius: BorderRadius.circular(50),
//                         child: Image.file(
//                           File(_image!.path),
//                           width: 100,
//                           height: 100,
//                           fit: BoxFit.cover,
//                         ),
//                       )
//                           : const Icon(
//                         Icons.camera_alt,
//                         color: Colors.white,
//                         size: 40,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//
//               const SizedBox(height: 30),
//
//               // First Name Field
//               _buildTextField(
//                 controller: firstnameController,
//                 label: "First Name",
//                 icon: Icons.person_outline,
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'Please enter your firstname';
//                   } else if (!nameRegExp.hasMatch(value)) {
//                     return 'Name must be between 2 and 25 characters';
//                   }
//                   return null;
//                 },
//               ),
//
//               const SizedBox(height: 20),
//
//               // Age Field
//               _buildTextField(
//                 controller: ageController,
//                 label: "Age",
//                 icon: Icons.cake,
//                 keyboardType: TextInputType.number,
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'Please enter age';
//                   }
//                   return null;
//                 },
//               ),
//
//               const SizedBox(height: 40),
//
//               // Submit Button
//               Center(
//                 child: ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.white,
//                     foregroundColor: Colors.black,
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 40, vertical: 14),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                   onPressed: () async {
//                     final sh = await SharedPreferences.getInstance();
//                     String firstname = firstnameController.text;
//                     String age = ageController.text;
//
//                     String url = sh.getString("url").toString();
//                     String lid = sh.getString("lid").toString();
//                     print(url);
//                     try {
//                       var uri = Uri.parse('$url/myapp/edit_children/');
//                       var request = http.MultipartRequest('POST', uri);
//
//                       if (_image != null) {
//                         request.files.add(await http.MultipartFile.fromPath(
//                             'photo', _image!.path));
//                       }
//                       request.fields['name'] = firstname;
//                       request.fields['age'] = age;
//                       request.fields['lid'] = lid;
//
//                       var response = await request.send();
//
//                       if (response.statusCode == 200) {
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           const SnackBar(
//                             backgroundColor: Colors.black87,
//                             content: Text(
//                               'Successfully Edited',
//                               style: TextStyle(color: Colors.white),
//                             ),
//                             duration: Duration(seconds: 3),
//                           ),
//                         );
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) =>
//                                 ViewStudentPage(title: 'View Students'),
//                           ),
//                         );
//                       }
//                     } catch (e) {
//                       print(e);
//                     }
//                   },
//                   child: const Text(
//                     "Add",
//                     style:
//                     TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   // Custom TextField
//   Widget _buildTextField({
//     required TextEditingController controller,
//     required String label,
//     required IconData icon,
//     bool obscureText = false,
//     TextInputType keyboardType = TextInputType.text,
//     Widget? suffixIcon,
//     FormFieldValidator<String>? validator,
//   }) {
//     return TextFormField(
//       controller: controller,
//       keyboardType: keyboardType,
//       obscureText: obscureText,
//       style: const TextStyle(color: Colors.white),
//       decoration: InputDecoration(
//         filled: true,
//         fillColor: Colors.white10, // card effect
//         labelText: label,
//         labelStyle: const TextStyle(color: Colors.white70),
//         prefixIcon: Icon(icon, color: Colors.white70),
//         suffixIcon: suffixIcon,
//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: const BorderSide(color: Colors.white38),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: const BorderSide(color: Colors.white),
//         ),
//       ),
//       validator: validator,
//     );
//   }
// }
//
//
