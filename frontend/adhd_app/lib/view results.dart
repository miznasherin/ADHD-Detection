// import 'package:autism/constants.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'package:shared_preferences/shared_preferences.dart';
//
// void main() {
//   runApp(const ViewResult());
// }
//
// class ViewResult extends StatelessWidget {
//   const ViewResult({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'View Result',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: Color.fromARGB(255, 18, 82, 98)),
//         useMaterial3: true,
//       ),
//       home: const ViewResultPage(title: 'View Result'),
//     );
//   }
// }
//
// class ViewResultPage extends StatefulWidget {
//   const ViewResultPage({super.key, required this.title});
//   final String title;
//
//   @override
//   State<ViewResultPage> createState() => _ViewResultPageState();
// }
//
// class _ViewResultPageState extends State<ViewResultPage> {
//   _ViewResultPageState() {
//     viewResult();
//   }
//
//   List<String> id_ = <String>[];
//   List<String> mark_ = <String>[];
//   List<String> question_ = <String>[];
//   List<String> solution_ = <String>[];
//   List<String> date_ = <String>[];
//   List<String> time_ = <String>[];
//   List<String> sname_ = <String>[];
//
//   Future<void> viewResult() async {
//     List<String> id = <String>[];
//     List<String> mark = <String>[];
//     List<String> question = <String>[];
//     List<String> solution = <String>[];
//     List<String> date = <String>[];
//     List<String> time = <String>[];
//     List<String> sname = <String>[];
//
//     try {
//       SharedPreferences sh = await SharedPreferences.getInstance();
//       String urls = sh.getString('url').toString();
//       String lid = sh.getString('lid').toString();
//       String url = '$urls/myapp/view_result/'; // <-- API endpoint
//
//       var data = await http.post(Uri.parse(url), body: {'lid': lid});
//       var jsondata = json.decode(data.body);
//       String statuss = jsondata['status'];
//
//       var arr = jsondata["data"];
//
//       for (int i = 0; i < arr.length; i++) {
//         id.add(arr[i]['id'].toString());
//         mark.add(arr[i]['mark'].toString());
//         question.add(arr[i]['question']);
//         solution.add(arr[i]['solution']);
//         date.add(arr[i]['date']);
//         time.add(arr[i]['time']);
//         sname.add(arr[i]['sname']);
//       }
//
//       setState(() {
//         id_ = id;
//         mark_ = mark;
//         question_ = question;
//         solution_ = solution;
//         date_ = date;
//         time_ = time;
//         sname_ = sname;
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
//                 'View Result',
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
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//
//                           const SizedBox(height: 8),
//                           Text("Date: ${date_[index]}",
//                               style: const TextStyle(fontSize: 14)),
//                           Text("Time: ${time_[index]}",
//                               style: const TextStyle(fontSize: 14)),
//                           const SizedBox(height: 8),
//                           Text("Name: ${sname_[index]}",
//                               style: const TextStyle(fontSize: 15)),
//                           const SizedBox(height: 8),
//                           Text("Question: ${question_[index]}",
//                               style: const TextStyle(fontSize: 15)),
//                           const SizedBox(height: 8),
//                           Text("Mark: ${mark_[index]}",
//                               style: const TextStyle(
//                                   fontSize: 15,
//                                   color: Colors.green,
//                                   fontWeight: FontWeight.w600)),
//                           const SizedBox(height: 8),
//                           Text("Solution: ${solution_[index]}",
//                               style: const TextStyle(fontSize: 14)),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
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

void main() {
  runApp(const ViewResult());
}

class ViewResult extends StatelessWidget {
  const ViewResult({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'View Result',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 18, 82, 98)),
        useMaterial3: true,
      ),
      home: const ViewResultPage(title: 'View Result'),
    );
  }
}

class ViewResultPage extends StatefulWidget {
  const ViewResultPage({super.key, required this.title});
  final String title;

  @override
  State<ViewResultPage> createState() => _ViewResultPageState();
}

class _ViewResultPageState extends State<ViewResultPage> {
  List<ResultItem> results = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    viewResult();
  }

  Future<void> viewResult() async {
    try {
      SharedPreferences sh = await SharedPreferences.getInstance();
      String urls = sh.getString('url') ?? '';
      String lid = sh.getString('lid') ?? '';
      String url = '$urls/myapp/view_result/';

      var response = await http.post(Uri.parse(url), body: {'lid': lid});
      var jsondata = json.decode(response.body);

      if (jsondata['status'] == 'ok') {
        List<ResultItem> fetchedResults = [];

        for (var item in jsondata['data']) {
          fetchedResults.add(ResultItem.fromJson(item));
        }

        setState(() {
          results = fetchedResults;
          _isLoading = false;
        });
      } else {
        setState(() {
          _isLoading = false;
        });
      }
    } catch (e) {
      print("Error fetching results: $e");
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    double sw = MediaQuery.of(context).size.width;

    return WillPopScope(
      onWillPop: () async => true,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.black,
          elevation: 2.0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            widget.title,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 22.0,
              fontWeight: FontWeight.w600,
            ),
          ),
          centerTitle: true,
        ),
        body: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : results.isEmpty
            ? const Center(
          child: Text(
            "No results available.",
            style: TextStyle(fontSize: 18, color: Colors.grey),
          ),
        )
            : ListView.builder(
          itemCount: results.length,
          itemBuilder: (BuildContext context, int index) {
            return _buildResultCard(results[index], sw);
          },
        ),
      ),
    );
  }

  Widget _buildResultCard(ResultItem item, double sw) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Container(
          color: Colors.white,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildRow("Date", item.date),
              _buildRow("Time", item.time),
              _buildRow("Name", item.sname),
              _buildRow("Question", item.question),
              _buildRow("Mark", item.mark, textColor: Colors.green, isBold: true),
              _buildRow("Solution", item.solution),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRow(String label, String value, {Color textColor = Colors.black, bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6.0),
      child: RichText(
        text: TextSpan(
          style: TextStyle(
            fontSize: 15,
            fontWeight: isBold ? FontWeight.w600 : FontWeight.normal,
            color: textColor,
          ),
          children: [
            TextSpan(text: "$label: ", style: const TextStyle(fontWeight: FontWeight.w600)),
            TextSpan(text: value),
          ],
        ),
      ),
    );
  }
}

class ResultItem {
  final String id;
  final String mark;
  final String question;
  final String solution;
  final String date;
  final String time;
  final String sname;

  ResultItem({
    required this.id,
    required this.mark,
    required this.question,
    required this.solution,
    required this.date,
    required this.time,
    required this.sname,
  });

  factory ResultItem.fromJson(Map<String, dynamic> json) {
    return ResultItem(
      id: json['id'].toString(),
      mark: json['mark'].toString(),
      question: json['question'],
      solution: json['solution'],
      date: json['date'],
      time: json['time'],
      sname: json['sname'],
    );
  }
}
