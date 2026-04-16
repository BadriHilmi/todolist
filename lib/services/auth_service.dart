import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter/material.dart';
import 'package:todolist/model/Users.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

late User user;
 const storage = FlutterSecureStorage();

Future<void> saveToken(String token) async {
  await storage.write(key: 'jwt_token', value: token);
}

Future<void> deleteToken() async {
  await storage.deleteAll();
}

Future<String?> readToken() async {
  return await storage.read(key: 'jwt_token');
}



  // Future register(String name, String email, String password) async {

  //   final request = {'name': name, 'email': email, 'password': password};

  //   final response = await http.post(
  //       Uri.parse('${Environment.apiUrl}/login/new'),
  //       body: jsonEncode(request),
  //       headers: {'Content-Type': 'application/json'});

  //   if (response.statusCode == 200) {
  //     final data = loginResponseFromJson(response.body);
  //     user = data.user;
  //     await _saveToken(data.token);
  //     return true;
  //   } else {
  //     return jsonDecode(response.body)['msg'];
  //   }
  // }