import 'dart:convert';

import 'package:faraja/network_utils/api.dart';
import 'package:flutter/material.dart';
import 'package:faraja/screen/login.dart';
import 'package:faraja/screen/home.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final _formKey = GlobalKey<FormState>();

  late final String email;
  late final String fullNames;
  late final String phone;
  late final String password;
  late final String passwordConfirmation;

  final _fullNamesTextController = TextEditingController();
  final _emailTextController = TextEditingController();
  final _phoneTextController = TextEditingController();
  final _passwordTextController = TextEditingController();
  final _passwordConfirmationTextController = TextEditingController();

  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Padding(padding: EdgeInsets.all(30),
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
                  )
                ),
                SizedBox(height: 3,),
                Text(
                  'Register your account',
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
                  keyboardType: TextInputType.text,
                  controller: _fullNamesTextController,
                  validator: (fullNamesValue){
                    if(fullNamesValue!.isEmpty){
                      return 'Please enter your full names';
                    }
                    fullNames = fullNamesValue;
                    return null;
                  },
                  decoration: InputDecoration(
                    labelText: 'Full names',
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.white)
                    ),
                    prefixIcon: Icon(
                      Icons.person,
                      color: Colors.white
                    )
                  ),
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 10,),
                TextFormField(
                  keyboardType: TextInputType.text,
                  controller: _emailTextController,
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
                  keyboardType: TextInputType.text,
                  controller: _phoneTextController,
                  validator: (phoneValue){
                    if(phoneValue!.isEmpty){
                      return 'Please enter your phone number';
                    }
                    phone = phoneValue;
                    return null;
                  },
                  decoration: InputDecoration(
                    labelText: 'Phone',
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.white)
                    ),
                    prefixIcon: Icon(
                      Icons.phone,
                      color: Colors.white
                    )
                  ),
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 10,),
                TextFormField(
                  keyboardType: TextInputType.text,
                  controller: _passwordTextController,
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
                      color: Colors.white,
                    )
                  ),
                  style: TextStyle(
                    color: Colors.white
                  ),
                  obscureText: true,
                ),
                SizedBox(height: 10,),
                TextFormField(
                  keyboardType: TextInputType.text,
                  controller: _passwordConfirmationTextController,
                  validator: (passwordConfirmationValue){
                    if(passwordConfirmationValue!.isEmpty){
                      return 'Please confirm your password';
                    }

                    passwordConfirmation = passwordConfirmationValue;
                    return null;
                  },
                  decoration: InputDecoration(
                    labelText: 'Confirm your password',
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.white)
                    ),
                    prefixIcon: Icon(
                      Icons.vpn_key,
                      color: Colors.white,
                    ),
                  ),
                  style: TextStyle(
                    color: Colors.white
                  ),
                  obscureText: true,
                ),
                SizedBox(height: 70,),
                SizedBox(
                  width: double.infinity,
                  height: 49,
                  child: ElevatedButton(
                    onPressed: (){
                      _register();
                    }, 
                    child: Text(
                      _isLoading ? 'Creating Account' : 'Register',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight(800)
                      ),
                    )
                  ),
                ),
                SizedBox(height: 20,),
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        'Already Have an account?',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          letterSpacing: -0.5,
                        ),
                      ),
                      InkWell(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>Login()));
                        },
                        child: Text(
                          'Log in',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            letterSpacing: -0.5
                          ),
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
          )
        ),
      ),
    );
  }

  void _register() async{
    setState(() {
      _isLoading = true;
    });

    var data = {
      'name': _fullNamesTextController.text.trim(),
      'email': _emailTextController.text.trim(),
      'password': _passwordTextController.text.trim(),
      'password_confirmation': _passwordConfirmationTextController.text.trim()
    };

    var response = await Network().authData(data, '/register');
    var body = jsonDecode(response.body);

    if(body['success']){
        SharedPreferences localStorage = await SharedPreferences.getInstance();

        localStorage.setString('token', jsonEncode(body['token']));
        localStorage.setString('user', jsonEncode(body['user']));

        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => Home())
        );

        setState(() {
          _isLoading = false;
        });
    }
  }
}