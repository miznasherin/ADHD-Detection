import 'package:adhd_app/temp/auth/auth_page_check.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:adhd_app/temp/auth/auth_check.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main(){
  runApp(Myapp());
}

class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: IntroScreen(),
    );
  }
}



class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  TextEditingController ipController = new TextEditingController();
  final _formkey = GlobalKey<FormState>();
  _IntroScreenState(){setIp();}
  void setIp() async {
    SharedPreferences sh = await SharedPreferences.getInstance();
    setState(() {
      ipController.text = sh.getString("ip").toString();
      print(sh.getString('ip'));
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Container(
        width: double.maxFinite,
        height: double.maxFinite,
        decoration: const BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.fill,
            image: AssetImage('assets/images/intro_img1.png'),
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Stack(
              //   children: [

              //     Padding(
              //       padding: const EdgeInsets.fromLTRB(37, 32, 0, 0),
              //       child: Image.asset(
              //         'assets/images/intro_img1.png',
              //       ),
              //     ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 300, 0, 0),
                child: Text(
                  " AUTISM DETECTOR\n \n \n",
                  style: GoogleFonts.inter(
                    fontSize: 50,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.1,
                    height: 1.1,
                  ),
                ),
              ),
              const SizedBox(
                height: 20,
              ),

              const SizedBox(
                height: 110,
              ),

              GestureDetector(
                onTap: () {
                  showDialog(context: context, builder: (context) {
                    return AlertDialog(
                      title: Text("IP ADDRESS"),
                      content: Form(
                        key: _formkey,
                        child: Container(
                          child:Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 15),
                            child: TextFormField(
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return 'Please Enter Your ipv4 Address';
                                }
                                return null; // Return null if the input is valid
                              },
                              cursorColor: Colors.white,
                              controller: ipController,
                              decoration: InputDecoration(
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: const BorderSide(
                                    color: Colors.grey,
                                    width: 0.8,
                                  ),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: const BorderSide(
                                    color: Colors.red,
                                    width: 0.8,
                                  ),
                                ),
                                 focusedErrorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: const BorderSide(
                                    color: Colors.red,
                                    width: 0.8,
                                  ),
                                ),

                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: const BorderSide(
                                    color: Colors.purpleAccent,
                                    width: 0.8,
                                  ),
                                ),
                                labelText: " IpV4 Address ",
                                labelStyle: TextStyle(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .secondary),
                              ),
                            ),
                          ),

                        ),
                      ),
                      actions: [
                        TextButton(onPressed: (){
                          Navigator.pop(context);
                        }, child: Text('Cancel')),
                        TextButton(onPressed: () async {
                          if (_formkey.currentState!.validate()) {
                            String ipv = ipController.text;
                            final pref =
                                await SharedPreferences.getInstance();
                            pref.setString("ip", ipv.toString());
                            pref.setString(
                                "url", "http://" + ipv.toString() + ":8000");
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const AuthPageCheck(),
                              ),
                            );
                          }
                        }, child: Text('Connect')),
                      ],
                    );
                  },);

                },
                child: Container(
                  height: 60,
                  width: double.maxFinite,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage("assets/icons/ic_button.png"),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Get Started -> ",
                        style: GoogleFonts.inter(
                          fontSize: 22,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Image.asset("assets/icons/ic_intro_hand.png"),
                    ],
                  ),
                ),
              )

//****** This is the old way of mine to make the UI but the issue with this is if i try with different device then i have alignment issues ******//
              //     //button
              //     Positioned(
              //       bottom: MediaQuery.of(context).size.height * 0.05,
              //       left: MediaQuery.of(context).size.width * 0.1,
              //       right: MediaQuery.of(context).size.width * 0.1,
              //       child: GestureDetector(
              //         onTap: () {
              //           Navigator.push(
              //             context,
              //             MaterialPageRoute(
              //               builder: (context) => AuthCheckMain(),
              //             ),
              //           );
              //         },
              //         child: Image.asset("assets/icons/ic_button.png"),
              //       ),
              //     ),
              //     Positioned(
              //       bottom: MediaQuery.of(context).size.height * 0.065,
              //       left: 120,
              //       child: GestureDetector(
              //         onTap: () {
              //           Navigator.push(
              //             context,
              //             MaterialPageRoute(
              //               builder: (context) => AuthCheckMain(),
              //             ),
              //           );
              //         },
              //         child: Text(
              //           "Get Started ->",
              //           style: GoogleFonts.inter(
              //             fontSize: 22,
              //             fontWeight: FontWeight.w500,
              //           ),
              //         ),
              //       ),
              //     ),
              //     Positioned(
              //       bottom: MediaQuery.of(context).size.height * 0.060,
              //       right: 90,
              //       child: GestureDetector(
              //         onTap: () {
              //           Navigator.push(
              //             context,
              //             MaterialPageRoute(
              //               builder: (context) => AuthCheckMain(),
              //             ),
              //           );
              //         },
              //         child: Image.asset("assets/icons/ic_intro_hand.png"),
              //       ),
              //     ),
              //   ],
              // )
            ],
          ),
        ),
      ),
    );
  }
}



