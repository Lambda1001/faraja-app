import 'dart:convert';
import 'package:faraja/screen/login.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  String name = '';
  
  void initState(){
    _loadUserData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: InkWell(
          onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context) => Login()));
          },
          child: Text(
            'Back to Login',
            style: TextStyle(
              color: Colors.black,
              fontSize: 23,
              fontWeight: FontWeight.w800
            ),
          ),
        ),
      ),
    );
  }

  _loadUserData() async{
    SharedPreferences localStorage = await SharedPreferences.getInstance();
    final Map<String, Object?> user = jsonDecode(localStorage.getString('user')!);

    if(user.isNotEmpty){
      setState(() {
        name = user['name'].toString();
      });
    }
  }
}