import 'dart:convert';
import 'dart:developer' as developer;

import 'package:http/http.dart' as http;

import '../models/user_model.dart';

class UserService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com/users';

  Future<List<UserModel>> fetchUsers() async {
    try {
      final response = await http
          .get(Uri.parse(_baseUrl))
          .timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        final users = data
            .map((json) => UserModel.fromJson(json as Map<String, dynamic>))
            .toList();

        developer.log(
          'Berhasil mengambil ${users.length} pengguna dari API',
          name: 'UserService',
        );
        return users;
      } else {
        developer.log(
          'Gagal mengambil data: status code ${response.statusCode}',
          name: 'UserService',
          level: 1000,
        );
        throw Exception('Gagal memuat data (status ${response.statusCode})');
      }
    } catch (e, stackTrace) {
      developer.log(
        'Terjadi error saat mengambil data pengguna',
        name: 'UserService',
        level: 1000,
        error: e,
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }
}
