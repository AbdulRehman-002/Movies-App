// ignore_for_file: unused_catch_clause

import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:movies/core/network/base_service.dart';

class NetworkHelper extends BaseService {
  NetworkHelper() : super();

  static NetworkHelper instance = NetworkHelper._();

  NetworkHelper._();

  ///  GET REQUEST
  Future<Response> get({
    required String url,
    Map<String, dynamic>? queryParam,
    Map<String, dynamic>? formData,
    Map<String, dynamic>? headers,
  }) async {
    try {
      Response response = await dio.get(
        url,
        data: formData,
        queryParameters: queryParam,
      );

      return response;
    } catch (e) {
      rethrow;
    }
  }

  ///  MULTIPART REQUEST
  Future<Map<String, dynamic>> multipart({
    required String url,
    Map<String, dynamic>? queryParam,
    Map<String, dynamic>? formData,
    Map<String, dynamic>? headers,
  }) async {
    try {
      Response response = await dio.get(
        url,
        queryParameters: queryParam,
        data: formData,
        options: Options(
          headers: headers ?? {'content-type': 'application/json'},
        ),
      );
      final data = Map<String, dynamic>.from(json.decode(response.data));

      return data;
    } catch (e) {
      rethrow;
    }
  }

  ///  POST REQUEST
  Future<Response> post({
    required String url,
    Map<String, dynamic>? param,
    formData,
    Map<String, dynamic>? headers,
    Duration? sendTimeout,
    Duration? receiveTimeout,
  }) async {
    try {
      Response response = await dio.post(
        url,
        queryParameters: param,
        data: formData,
        options: Options(
          headers: headers ?? {'content-type': 'application/json'},
          sendTimeout: sendTimeout,
          receiveTimeout: receiveTimeout,
        ),
      );
      return response;
    } on DioException catch (e) {
      rethrow;
    }
  }

  ///  MULTIPART REQUEST
  Future<Response> multiPart({
    required String url,
    Map<String, dynamic>? param,
    required FormData formData,
    Map<String, dynamic>? headers,
  }) async {
    try {
      Response response = await dio.post(
        url,
        queryParameters: param,
        data: formData,
        options: Options(
          // headers: headers ?? {'content-type': 'application/json'},
          headers: headers ??
              {
                'Accept': 'application/json',
                'Content-Type': 'multipart/form-data',
              },
        ),
      );
      return response;
    } on DioException catch (e) {
      rethrow;
    }
  }

  ///  DELETE REQUEST
  Future<Response> delete({
    required String url,
    Map<String, dynamic>? param,
    Map<String, dynamic>? formData,
    Map<String, dynamic>? headers,
  }) async {
    try {
      Response response = await dio.delete(
        url,
        queryParameters: param,
        data: formData,
      );

      return response;
    } catch (e) {
      rethrow;
    }
  }

  ///  PUT REQUEST
  Future<Response> put({
    required String url,
    Map<String, dynamic>? param,
    formData,
    Map<String, dynamic>? headers,
  }) async {
    try {
      Response response = await dio.put(
        url,
        queryParameters: param,
        data: formData,
      );

      return response;
    } catch (e) {
      rethrow;
    }
  }
}
