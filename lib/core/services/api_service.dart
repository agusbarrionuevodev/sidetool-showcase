import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:pinapp/core/services/models/post.dart';
import 'package:pinapp/core/constants/constants.dart';

class ApiService {
  
  static const String _baseUrl = AppConstants.baseUrl;

  late final Dio _dio;

  ApiService() {
    _dio = Dio(BaseOptions(
      baseUrl: _baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      contentType: Headers.jsonContentType,
      headers: {
        'Accept': 'application/json',
      },
    ));

    _dio.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
      logPrint: (obj) => log(obj.toString()),
    ));
  }

  Future<List<Post>> getPosts() async {
    try {
      final response = await _dio.get(AppConstants.postsEndpoint);
      
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => Post.fromJson(json)).toList();
      } else {
        throw Exception('${AppConstants.failedToLoadPostsMessage}${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('${AppConstants.networkErrorMessage}${e.message}');
    } catch (e) {
      throw Exception('${AppConstants.unexpectedErrorMessage}$e');
    }
  }
} 