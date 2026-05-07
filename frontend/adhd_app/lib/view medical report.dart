import 'package:adhd_app/constants.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const ViewMedicalReport());
}

class ViewMedicalReport extends StatelessWidget {
  const ViewMedicalReport({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'View Medical Report',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Color.fromARGB(255, 18, 82, 98)),
        useMaterial3: true,
      ),
      home: const ViewMedicalReportPage(title: 'View Medical Report'),
    );
  }
}

class ViewMedicalReportPage extends StatefulWidget {
  const ViewMedicalReportPage({super.key, required this.title});
  final String title;

  @override
  State<ViewMedicalReportPage> createState() => _ViewMedicalReportPageState();
}

class _ViewMedicalReportPageState extends State<ViewMedicalReportPage> {
  _ViewMedicalReportPageState() {
    viewMedicalReport();
  }

  List<String> id_ = <String>[];
  List<String> date_ = <String>[];
  List<String> file_ = <String>[];
  List<String> details_ = <String>[];

  Future<void> viewMedicalReport() async {
    List<String> id = <String>[];
    List<String> date = <String>[];
    List<String> file = <String>[];
    List<String> details = <String>[];

    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url').toString();
      String lid = sh.getString('lid').toString();
      String url = '$urls/myapp/view_medical_report/'; // <-- backend API endpoint

      var resp = await http.post(Uri.parse(url), body: {'lid': lid});
      var jsondata = json.decode(resp.body);
      String statuss = jsondata['status'];

      var arr = jsondata["data"];

      for (int i = 0; i < arr.length; i++) {
        id.add(arr[i]['id'].toString());
        date.add(arr[i]['date']);
        file.add(arr[i]['file']);
        details.add(arr[i]['details']);
      }

      setState(() {
        id_ = id;
        date_ = date;
        file_ = file;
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
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Colors.white,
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
                'View Medical Report',
                style: GoogleFonts.poppins(
                  color: kDarkGreenColor,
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
              margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Container(
                  color: kGinColor,
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("ID: ${id_[index]}",
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Text("Date: ${date_[index]}",
                          style: const TextStyle(fontSize: 14)),
                      const SizedBox(height: 8),
                      Text("Details: ${details_[index]}",
                          style: const TextStyle(fontSize: 15)),
                      const SizedBox(height: 8),
                      GestureDetector(
                        onTap: () {
                          // TODO: open file (PDF/Image) viewer
                          print("Open file: ${file_[index]}");
                        },
                        child: Text(
                          "File: ${file_[index]}",
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.blue,
                            decoration: TextDecoration.underline,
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
