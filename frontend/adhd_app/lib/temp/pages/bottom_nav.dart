import 'dart:async';
import 'dart:convert';

import 'package:adhd_app/changepassword.dart';
import 'package:adhd_app/feedback.dart';
import 'package:adhd_app/phome.dart';
import 'package:flutter/material.dart';
import 'package:adhd_app/temp/pages/home_page.dart';
import 'package:adhd_app/temp/pages/others/answer_page.dart';
import 'package:adhd_app/temp/pages/others/profile_page.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import '../../autism check.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  Timer? _timer;


  int _selectedIndex = 0;

  void _changeIndex(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Color _iconColor(int index) {
    return _selectedIndex == index
        ? Theme.of(context).colorScheme.secondary
        : Colors.grey;
  }

  List<Widget> _pages = [
    HomePage(),
    autismch(title: 'Check',),
    MyChangePasswordPage(title: "Password"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          // borderRadius: BorderRadius.circular(12),
          color: Theme.of(context).colorScheme.surface,
        ),
        child: BottomNavigationBar(
          selectedItemColor: Theme.of(context).colorScheme.secondary,
          unselectedItemColor: Colors.grey[500],
          // backgroundColor: Colors.transparent,
          currentIndex: _selectedIndex,
          onTap: _changeIndex,
          items: [
            BottomNavigationBarItem(
              icon: Image.asset(
                "assets/icons/ic_home.png",
                color: _iconColor(0),
              ),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon:  Icon(Icons.image),
              label: "Autism",
            ),
            BottomNavigationBarItem(
              icon:  Icon(Icons.password),
              label: "Password",
            ),

          ],
        ),
      ),
    );
  }

}
