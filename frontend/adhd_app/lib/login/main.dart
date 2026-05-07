import 'dart:convert';
import 'package:adhd_app/login/Animation/FadeAnimation.dart';
import 'package:adhd_app/temp/auth/register_page.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
void main() => runApp(NewLogScreen());

class NewLogScreen extends StatelessWidget {
  const NewLogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
			home: NewLogScreenPages(),
		);
  }
}
class NewLogScreenPages extends StatefulWidget {
  const NewLogScreenPages({super.key});

  @override
  State<NewLogScreenPages> createState() => _NewLogScreenPagesState();
}

class _NewLogScreenPagesState extends State<NewLogScreenPages> {
	final _formkey = GlobalKey<FormState>();
	TextEditingController unamecontroller= new TextEditingController();
	TextEditingController passcontroller=new TextEditingController();
	bool sho=true;
  @override
  Widget build(BuildContext context) {

    return 	Scaffold(
				backgroundColor: Colors.white,
				body: SingleChildScrollView(
					child: Container(
						child: Column(
							children: <Widget>[
								Container(
									height: 400,
									decoration: BoxDecoration(
											image: DecorationImage(
													image: AssetImage('assets/Images/background.png'),
													fit: BoxFit.fill
											)
									),
									child: Stack(
										children: <Widget>[
											Positioned(
												left: 30,
												width: 80,
												height: 200,
												child: FadeAnimation(1, Container(
													decoration: BoxDecoration(
															image: DecorationImage(
																	image: AssetImage('assets/Images/light-1.png')
															)
													),
												)),
											),
											Positioned(
												left: 140,
												width: 80,
												height: 150,
												child: FadeAnimation(1.3, Container(
													decoration: BoxDecoration(
															image: DecorationImage(
																	image: AssetImage('assets/Images/light-2.png')
															)
													),
												)),
											),
											Positioned(
												right: 40,
												top: 40,
												width: 80,
												height: 150,
												child: FadeAnimation(1.5, Container(
													decoration: BoxDecoration(
															image: DecorationImage(
																	image: AssetImage('assets/Images/clock.png')
															)
													),
												)),
											),
											Positioned(
												child: FadeAnimation(1.6, Container(
													margin: EdgeInsets.only(top: 50),
													child: Center(
														child: Text("Login", style: TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.bold),),
													),
												)),
											)
										],
									),
								),
								Padding(
									padding: EdgeInsets.all(30.0),
									child: Column(
										children: <Widget>[
											FadeAnimation(1.8, Container(
												padding: EdgeInsets.all(5),
												decoration: BoxDecoration(
														color: Colors.white,
														borderRadius: BorderRadius.circular(10),
														boxShadow: [
															BoxShadow(
																	color: Color.fromRGBO(143, 148, 251, .2),
																	blurRadius: 20.0,
																	offset: Offset(0, 10)
															)
														]
												),
												child: Form(
													key: _formkey,
													autovalidateMode: AutovalidateMode.onUserInteraction,
												  child: Column(
												  	children: <Widget>[
												  		Container(
												  			padding: EdgeInsets.all(8.0),
												  			decoration: BoxDecoration(
												  					border: Border(bottom: BorderSide(color: Colors.white30))
												  			),
												  			child: TextFormField(
																	validator: (value) {
																		if (value!.isEmpty) {
																			return 'Please Enter Your Username';
																		}
																		return null; // Return null if the input is valid
																	},
												  				controller: unamecontroller,
												  				decoration: InputDecoration(
												  						border: InputBorder.none,
												  						hintText: "Email or Phone number",
												  						hintStyle: TextStyle(color: Colors.grey[400])
												  				),
												  			),
												  		),
												  		Container(
												  			padding: EdgeInsets.all(8.0),
												  			child: TextFormField(
																	validator: (value) {
																		if (value!.isEmpty) {
																			return 'Please Enter Your Password';
																		}
																		return null; // Return null if the input is valid
																	},
																	obscureText: sho,
												  				controller: passcontroller,
												  				decoration: InputDecoration(
																		suffixIcon: sho?IconButton(onPressed: (){
																			setState(() {
																			  if(sho){
																					sho=false;
																				}
																				else{
																					sho=true;
																				}
																			});
																		}, icon: Icon(Icons.visibility_off_outlined)):IconButton(onPressed: (){
																			setState(() {
																				if(sho){
																					sho=false;
																				}
																				else{
																					sho=true;
																				}
																			});
																		}, icon: Icon(Icons.remove_red_eye_outlined)),
												  						border: InputBorder.none,
												  						hintText: "Password",
												  						hintStyle: TextStyle(color: Colors.grey[400])
												  				),
												  			),
												  		)
												  	],
												  ),
												),
											)),
											SizedBox(height: 30,),
											FadeAnimation(2, InkWell(
												onTap: (){
													if (_formkey.currentState!.validate()) {
														_send_data();
													}
												},
											  child: Container(
											  	height: 50,
											  	decoration: BoxDecoration(
											  			borderRadius: BorderRadius.circular(10),
											  			gradient: LinearGradient(
											  					colors: [
											  						Color.fromRGBO(143, 148, 251, 1),
											  						Color.fromRGBO(143, 148, 251, .6),
											  					]
											  			)
											  	),
											  	child: Center(
											  		child: Text("Login", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),),
											  	),
											  ),
											)),
											SizedBox(height: 70,),
											InkWell(
													onTap: (){
														// Navigator.push(context, MaterialPageRoute(builder: (context)=>RegisterPage()));

													},
													child: FadeAnimation(1.5, Text("Sign up? Click Here", style: TextStyle(color: Color.fromRGBO(143, 148, 251, 1)),))),
										],
									),
								)
							],
						),
					),
				)
		);
  }

	void _send_data() async{


		String uname=unamecontroller.text;
		String password=passcontroller.text;

		if (uname.isEmpty || password.isEmpty) {
			Fluttertoast.showToast(msg: 'Please fill in all fields');
		}
		else{
			SharedPreferences sh = await SharedPreferences.getInstance();
			String url = sh.getString('url').toString();

			final urls = Uri.parse('$url/myapp/userlogin/');
			try {
				final response = await http.post(urls, body: {
					'name':uname,
					'password':password,


				});
				if (response.statusCode == 200) {
					String status = jsonDecode(response.body)['status'];
					if (status=='ok') {
						String lid=jsonDecode(response.body)['lid'].toString();
						String name=jsonDecode(response.body)['name'].toString();
						String email=jsonDecode(response.body)['email'].toString();
						String photo=url+jsonDecode(response.body)['photo'].toString();
						sh.setString("lid", lid);
						sh.setString('name', name);
						sh.setString('email', email);
						sh.setString('photo', photo);

						// Navigator.push(context, MaterialPageRoute(
						// 		builder: (context) => HomeNewPage(title: "home"),));


					}
				}
				else {
					Fluttertoast.showToast(msg: 'Network Error');
				}
			}
			catch (e){
				Fluttertoast.showToast(msg: e.toString());
			}
		}
	}

}


