import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:praktikum_mobile_13/user_model.dart';

class HttpController {
  final String baseUrl =
      'https://6b0e70cb9c7de9cee40636ae.mockapi.io/RajaIblis-api/user';

  Future<List<User>> getUsers() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body) as List<dynamic>;
      return data
          .map((item) => User.fromJson(item as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception('Gagal mengambil data users');
    }
  }

  Future<void> createUsers(String title, String description) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'title': title,
        'description': description,
      }),
    );

    if (response.statusCode != 201 && response.statusCode != 200) {
      throw Exception('Gagal menambahkan data user');
    }
  }

  Future<void> updateUser(String id, String title, String description) async {
    final response = await http.put(
      Uri.parse('$baseUrl/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'title': title,
        'description': description,
      }),
    );

    if (response.statusCode != 200) {
      throw Exception('Gagal mengubah data user');
    }
  }

  Future<void> deleteUser(String id) async {
    final response = await http.delete(Uri.parse('$baseUrl/$id'));

    if (response.statusCode != 200) {
      throw Exception('Gagal menghapus data user');
    }
  }
}

// Alias untuk memenuhi penamaan pada Jurnal Modul 12.
class Helper extends HttpController {}
