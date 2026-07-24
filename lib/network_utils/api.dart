import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:shared_preferences/shared_preferences.dart';

class Network{
  final String _base_url = 'http://192.168.100.13:8000/api/v1';
  var token;

  Future<String?> _getToken() async{
    SharedPreferences localStorage = await SharedPreferences.getInstance();

    final String? token = jsonDecode(localStorage.getString('token')!)['token'];

    return token;
  }

  authData(Object data, String apiUrl) async{
    var fullUrl = _base_url + apiUrl;
    final response = await http.post(
      Uri.parse(fullUrl),
      body: jsonEncode(data),
      headers: _setHeaders()
    );

    return response;
  }

  getData(apiUrl) async{
    var fullUrl = _base_url + apiUrl;

    await _getToken();
    return await http.get(
      Uri.parse(fullUrl),
      headers: _setHeaders()
    );
  }

  Map<String, String> _setHeaders()=>{
    'Content-type':'application/json',
    'Accept': 'application/json',
    'Authorization':'Bearer $token'
  };

}