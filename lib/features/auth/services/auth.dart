import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_starter/app/constants/api_constants.dart';
import 'package:flutter_starter/features/auth/dto/login_response.dart';
// http
import 'package:http/http.dart' as http;

class AuthService {
  final Dio dio;
  AuthService({required this.dio});
  Future<LoginResponse?> login(String username, String password) async {
    final payload = {"email": username, "password": password};
    final response = await dio.post(
      '/users/login',
      data: payload,
    );
    if (response.statusCode == 200) {
      final data = response.data;
      return LoginResponse.fromJson(data);
    } else {
      throw Exception("Failed to login");
    }
  }

  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 500));
  }

  Future<UserResponse?> getCurrentUser(String jwt) async {
    final response = await dio.get(
      '/user/me',
      options: Options(headers: {'Authorization': "Bearer $jwt"}),
    );
    return UserResponse.fromJson(response.data);
  }
}
