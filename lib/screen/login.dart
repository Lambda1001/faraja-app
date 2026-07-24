import 'dart:convert';

import 'package:faraja/network_utils/api.dart';
import 'package:flutter/material.dart';
import 'package:faraja/screen/register.dart';
import 'package:faraja/screen/home.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  late String email;
  late String password;

  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Colors.black,
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(30),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'Faraja',
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w900,
                    fontSize: 56,
                    letterSpacing: -0.9
                  ),
                ),
                SizedBox(height: 3,),
                Text(
                  'Log in to continue',
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w100,
                    fontSize: 16,
                    letterSpacing: -0.5
                  ),
                ),
                SizedBox(height: 70,),
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.text,
                  validator: (emailValue){
                    if(emailValue!.isEmpty){
                      return 'Please enter your email';
                    }
                    email = emailValue;
                    return null;
                  },
                  decoration: InputDecoration(
                    labelText: 'Email',
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.white)
                    ),
                    prefixIcon: Icon(
                      Icons.email,
                      color: Colors.white
                    )
                  ),
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 10,),
                TextFormField(
                  controller: _passwordController,
                  keyboardType: TextInputType.text,
                  validator: (passwordValue){
                    if(passwordValue!.isEmpty){
                      return 'Please enter a password';
                    }
                    password = passwordValue;
                    return null;
                  },
                  decoration: InputDecoration(
                    labelText: 'Password',
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.white)
                    ),
                    prefixIcon: Icon(
                      Icons.vpn_key,
                      color: Colors.white
                    )
                  ),
                  style: TextStyle(
                    color: Colors.white,
                  ),
                  obscureText: true,
                ),
                SizedBox(height: 26),
                SizedBox(
                  width: double.infinity,
                  height: 49,
                  child: ElevatedButton(
                    onPressed: (){
                      if(_formKey.currentState!.validate()){
                        _login();
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.zero
                      )
                    ),
                    child: Text(
                      _isLoading ? 'Processing' : 'Login',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w800
                      ),
                    )
                  ),
                ),
                SizedBox(height: 30,),
                Center(
                  child: Text(
                    'Forgot Password?',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white,
                      letterSpacing: -0.5,
                    ),
                  ),
                ),
                SizedBox(height: 5,),
                Text(
                  'or',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    letterSpacing: -0.5,
                  ),
                ),
                SizedBox(height: 5,),
                Center(
                  child: InkWell(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => Register()));
                    },
                    child: Text(
                      'Create an Account',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white,
                        letterSpacing: -0.5,
                      ),
                    ),
                  )
                )
              ],
            ),
          )
        ),
      ),
    );
  }

  void _login() async{
    setState(() {
      _isLoading = true;
    });

    var data = {
      'email': email,
      'password': password
    };

    var response = await Network().authData(data, '/login');
    var body = jsonDecode(response.body);

    if(body['success']){
      SharedPreferences localStorage = await SharedPreferences.getInstance();
      localStorage.setString('token', jsonEncode(body['token']));
      localStorage.setString('user', jsonEncode(body['user']));

      if(context.mounted){
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => Home())
        );
      }
    }else{
      _showMessage(body['message']);
    }

    setState(() {
      _isLoading = false;
    });
  }

    void _showMessage(String message){
      final snackBar = SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        margin: EdgeInsets.all(8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.zero
        ),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }
}