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
// class AutismChecking extends StatefulWidget {
//   const AutismChecking({super.key});
//
//   @override
//   State<AutismChecking> createState() => _AutismCheckingState();
// }
//
// class _AutismCheckingState extends State<AutismChecking> {
//
//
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
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black38, // Dark mode background
//       appBar: AppBar(
//         backgroundColor: Colors.black,
//         title: const Text(
//           "Autism Check",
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
//
//
//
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
//
//                     String url = sh.getString("url").toString();
//                     String lid = sh.getString("lid").toString();
//                     print(url);
//                     try {
//                       var uri = Uri.parse('$url/myapp/user_check/');
//                       var request = http.MultipartRequest('POST', uri);
//
//                       if (_image != null) {
//                         request.files.add(await http.MultipartFile.fromPath(
//                             'photo', _image!.path));
//                       }
//
//                       var response = await request.send();
//
//                       if (response.statusCode == 200) {
//
//                         String msg = jsonDecode(response.body)['msg'];
//
//
//                         showDialog(context: context, builder: (context) {
//                           return AlertDialog(
//                             title: Text("Result"),
//                             content: Container(
//                               height: 100,
//                               alignment: Alignment.center,
//                               child: Text(msg,style: TextStyle(color: Colors.green,fontSize: 20,fontWeight: FontWeight.w700),),
//                             ),
//                             actions: [
//                               TextButton(onPressed: (){Navigator.pop(context);}, child: Text("Close"))
//                             ],
//                           );
//                         },);
//
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           const SnackBar(
//                             backgroundColor: Colors.black87,
//                             content: Text(
//                               'Successfully Checking',
//                               style: TextStyle(color: Colors.white),
//                             ),
//                             duration: Duration(seconds: 3),
//                           ),
//                         );
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) =>
//                                 HomePage(),
//                           ),
//                         );
//                       }
//                     } catch (e) {
//                       print(e);
//                     }
//                   },
//                   child: const Text(
//                     "Check",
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


import 'dart:convert';
import 'dart:io';
import 'package:adhd_app/phome.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

class AutismChecking extends StatefulWidget {
  const AutismChecking({super.key});

  @override
  State<AutismChecking> createState() => _AutismCheckingState();
}

class _AutismCheckingState extends State<AutismChecking> {
  XFile? _image;

  Future<void> _imgFromGallery() async {
    XFile? image = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _image = image;
      });
    }
  }

  void _showPicker(context) {
    showModalBottomSheet(
      backgroundColor: Colors.black87,
      context: context,
      builder: (BuildContext bc) {
        return SafeArea(
          child: Wrap(
            children: <Widget>[
              ListTile(
                leading: const Icon(Icons.photo_library, color: Colors.white),
                title: const Text('Choose from Gallery',
                    style: TextStyle(color: Colors.white)),
                onTap: () {
                  _imgFromGallery();
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _submitCheck() async {
    final sh = await SharedPreferences.getInstance();
    String url = sh.getString("url").toString();
    String lid = sh.getString("lid").toString();

    if (_image == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please upload an image first!"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    try {
      var uri = Uri.parse('$url/myapp/user_check/');
      var request = http.MultipartRequest('POST', uri);

      request.fields['lid'] = lid; // sending lid also
      request.files.add(await http.MultipartFile.fromPath('photo', _image!.path));

      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        String msg = data['msg'];

        showDialog(
          context: context,
          builder: (context) {
            return AlertDialog(
              title: const Text("Result"),
              content: Container(
                height: 100,
                alignment: Alignment.center,
                child: Text(
                  msg,
                  style: const TextStyle(
                    color: Colors.green,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text("Close"),
                )
              ],
            );
          },
        );

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: Colors.black87,
            content: Text(
              'Successfully Checked',
              style: TextStyle(color: Colors.white),
            ),
            duration: Duration(seconds: 3),
          ),
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => HomePage()),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Error: ${response.reasonPhrase}"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      print(e);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e"), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black38,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text("Autism Check", style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
      ),
      body: Form(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () => _showPicker(context),
                child: CircleAvatar(
                  radius: 70,
                  backgroundColor: Colors.white24,
                  child: _image != null
                      ? ClipRRect(
                    borderRadius: BorderRadius.circular(70),
                    child: Image.file(
                      File(_image!.path),
                      width: 140,
                      height: 140,
                      fit: BoxFit.cover,
                    ),
                  )
                      : const Icon(
                    Icons.camera_alt,
                    color: Colors.white,
                    size: 50,
                  ),
                ),
              ),
              const SizedBox(height: 15),
              const Text(
                "Upload a photo for checking",
                style: TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 40),

              // Button
              ElevatedButton.icon(
                icon: const Icon(Icons.check_circle, color: Colors.black),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: _submitCheck,
                label: const Text(
                  "Check",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
