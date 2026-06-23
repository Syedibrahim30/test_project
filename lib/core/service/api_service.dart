import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../features/users/data/models/user_details_model.dart';

class ApiService {
  static Future<List<UserDetailsModel>> getUsers() async {
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/posts'),
    );

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);

      return data.map((e) => UserDetailsModel.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load users');
    }
  }
}
