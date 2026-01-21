// ignore_for_file: unnecessary_null_comparison, unused_element, deprecated_member_use

import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:movies/core/constants/api_constants.dart';
import 'package:movies/core/network/pretty_logger.dart';

abstract class BaseService {
  ///========== logger
  final _logger = PrettyDioLogger(
      requestHeader: true,
      requestBody: true,
      responseBody: true,
      responseHeader: false,
      error: true,
      compact: true,
      maxWidth: 90);

  /// ========dio
  Dio get dio {
    return Dio(
      BaseOptions(
        headers: {'Content-Type': 'application/json'},
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        sendTimeout: const Duration(seconds: 30),
      ),
    )
      ..interceptors.add(_logger)
      ..interceptors.add(InterceptorsWrapper(
        onRequest: (options, handler) async {
          String accessToken = dotenv.get('ACCESS_TOKEN', fallback: '');
          log('Token = $accessToken');
          options.headers = {
            "Authorization": "Bearer $accessToken",
            'content-type': 'application/json',
            'Accept': 'application/json',
          };

          return handler.next(options);
        },
      ));
  }

  BaseService() {
    // dio.interceptors.
  }

  Future<Response<dynamic>> retry(RequestOptions requestOptions) async {
    final options = Options(
      method: requestOptions.method,
      headers: requestOptions.headers,
    );
    return dio.request<dynamic>(requestOptions.path,
        data: requestOptions.data,
        queryParameters: requestOptions.queryParameters,
        options: options);
  }
}
