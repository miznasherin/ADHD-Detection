import 'package:date_picker_plus/date_picker_plus.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:adhd_app/constants.dart';
import 'package:intl/intl.dart';

class CustomDateTextField extends StatelessWidget {
  const CustomDateTextField({
    required this.hintText,
    required this.icon,
    this.obscureText = false,
    required this.keyboardType,
    required this.controller,
    this.validator,
    Key? key,
  }) : super(key: key);

  final String hintText;
  final IconData icon;
  final bool obscureText;
  final TextInputType keyboardType;
  final TextEditingController controller;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20.0, right: 20.0, bottom: 15.0),
      child: TextFormField(
        onTap: (){
showDialog(context: context, builder: (context) {
  return AlertDialog(
    actions: [
    SizedBox(
    width: 300,
    height: 400,
    child: DatePicker(
      minDate: DateTime(1888, 1, 1),
      maxDate: DateTime(2023, 12, 31),
      onDateSelected: (value) {
        print(value);
        String formattedDate = DateFormat('yyyy-MM-dd').format(value);

        DateTime today = DateTime.now();
        int age = today.year - value.year;
        if (today.month < value.month || (today.month == value.month && today.day < value.day)) {
          age--;
        }

        if (age >= 18) {
          print('The person is 18 years or older.');
          controller.text=formattedDate;
        } else {
          print('The person is under 18 years old.');
          controller.text="";
          Fluttertoast.showToast(msg: "The person is under 18 years old.");
        }

        Navigator.pop(context);

        // Handle selected date
      },
    ),
  ),
    ],
  );
},);
        },
        cursorColor: kDarkGreenColor,
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        style: GoogleFonts.poppins(
          color: kDarkGreenColor,
          fontWeight: FontWeight.w600,
          fontSize: 15.0,
        ),
        validator: validator,
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.all(18.0),
          filled: true,
          fillColor: kGinColor,
          prefixIcon: Icon(
            icon,
            size: 24.0,
            color: kDarkGreenColor,
          ),
          hintText: hintText,
          hintStyle: GoogleFonts.poppins(
            color: kDarkGreenColor,
            fontWeight: FontWeight.w600,
            fontSize: 15.0,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.0),
            borderSide: BorderSide(color: kGinColor),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.0),
            borderSide: BorderSide(color: kDarkGreenColor),
          ),
        ),
      ),
    );
  }
}
