import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:movies/core/constants/api_constants.dart';
import 'package:movies/core/constants/error_messages.dart';
import 'package:movies/core/constants/http_status_codes.dart';
import 'package:movies/core/errors/exceptions.dart';
import 'package:movies/core/network/network_helper.dart';
import 'package:movies/features/watch/data/models/genre_response_model.dart';
import 'package:movies/features/watch/data/models/movie_images_model.dart';
import 'package:movies/features/watch/data/models/movie_response_model.dart';
import 'package:movies/features/watch/data/models/trailer_model.dart';

class Repository {
  static Repository instance = Repository._();

  Repository._() : super();
  final NetworkHelper _netWorkHelper = NetworkHelper.instance;

  /// LOGIN
  Future<MovieResponseModel?> getUpcomingMovies({
    required int page,
  }) async {
    try {
      final response = await _netWorkHelper.get(
        url: ApiConstants.upcomingMovies,
        queryParam: {'page': page, 'api_key': ApiConstants().apiKey},
      );
      if (response.statusCode == 200) {
        return compute(upcomingMoviesResponseData, response.data);
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
    return null;
  }

  /// Get Genres
  Future<GenreResponseModel?> getGenres() async {
    try {
      final response = await _netWorkHelper.get(
        url: ApiConstants.genreListApi,
        queryParam: {'api_key': ApiConstants().apiKey},
      );
      if (response.statusCode == 200) {
        return compute(genreResponseData, response.data);
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
    return null;
  }

  /// Get Movie Trailers
  Future<TrailerResponseModel?> getMovieTrailers(int movieId) async {
    try {
      final response = await _netWorkHelper.get(
        url: ApiConstants.movieTrailerVideosApi(movieId.toString()),
        queryParam: {'api_key': ApiConstants().apiKey},
      );
      if (response.statusCode == 200) {
        return compute(trailerResponseData, response.data);
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
    return null;
  }

  /// Get Movie Images
  Future<MovieImagesResponse?> getMovieImages(int movieId) async {
    try {
      final response = await _netWorkHelper.get(
        url: ApiConstants.movieImagesApi(movieId.toString()),
        queryParam: {'api_key': ApiConstants().apiKey},
      );
      if (response.statusCode == 200) {
        return compute(movieImagesResponseData, response.data);
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
    return null;
  }

  /// Get Genre Image (random movie backdrop from genre)
  Future<MovieResponseModel?> getGenreImage(int genreId) async {
    try {
      final response = await _netWorkHelper.get(
        url: ApiConstants.discoverApi,
        queryParam: {
          'api_key': ApiConstants().apiKey,
          'with_genres': genreId.toString(),
          'sort_by': 'popularity.desc',
          'page': '1',
        },
      );
      if (response.statusCode == 200) {
        return compute(upcomingMoviesResponseData, response.data);
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
    return null;
  }

  /// Search Movies
  Future<MovieResponseModel?> searchMovies(String query, {int page = 1}) async {
    try {
      final response = await _netWorkHelper.get(
        url: ApiConstants.searchApi,
        queryParam: {
          'api_key': ApiConstants().apiKey,
          'query': query,
          'page': page.toString(),
          'language': 'en-US',
        },
      );
      if (response.statusCode == 200) {
        return compute(upcomingMoviesResponseData, response.data);
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
    return null;
  }

  ///
  MovieResponseModel upcomingMoviesResponseData(dynamic data) {
    final MovieResponseModel res = MovieResponseModel.fromJson(data);
    return res;
  }

  ///
  GenreResponseModel genreResponseData(dynamic data) {
    final GenreResponseModel res = GenreResponseModel.fromJson(data);
    return res;
  }

  ///
  TrailerResponseModel trailerResponseData(dynamic data) {
    final TrailerResponseModel res = TrailerResponseModel.fromMap(data);
    return res;
  }

  ///
  MovieImagesResponse movieImagesResponseData(dynamic data) {
    final MovieImagesResponse res = MovieImagesResponse.fromMap(data);
    return res;
  }

  AppException _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return NetworkException(ErrorMessages.connectionTimeout);

      case DioExceptionType.badResponse:
        return _handleBadResponse(error);

      case DioExceptionType.cancel:
        return NetworkException(ErrorMessages.requestCancelled);

      case DioExceptionType.unknown:
        return _handleUnknownError(error);

      default:
        return NetworkException(ErrorMessages.networkError);
    }
  }

  /// Handles bad response errors using status code helpers
  AppException _handleBadResponse(DioException error) {
    final statusCode = error.response?.statusCode;
    final responseData = error.response?.data;

    // Extract error message from response
    final message = _extractErrorMessage(responseData);

    // Use helper methods instead of direct status code checks
    if (HttpStatusCodes.isAuthenticationError(statusCode)) {
      return AuthenticationException(message);
    }

    if (HttpStatusCodes.isServerError(statusCode)) {
      return ServerException(ErrorMessages.serverError);
    }

    if (HttpStatusCodes.isClientError(statusCode)) {
      return ServerException(message);
    }

    return ServerException(message);
  }

  /// Handles unknown errors by checking error message patterns
  AppException _handleUnknownError(DioException error) {
    final errorMessage = error.message?.toLowerCase() ?? '';

    if (errorMessage.contains('socketexception') ||
        errorMessage.contains('failed host lookup') ||
        errorMessage.contains('network is unreachable')) {
      return NetworkException(ErrorMessages.noInternetConnection);
    }

    return NetworkException(ErrorMessages.unexpectedError);
  }

  /// Extracts error message from response data
  String _extractErrorMessage(dynamic responseData) {
    if (responseData is Map<String, dynamic>) {
      // Try top-level message first
      if (responseData['message'] != null) {
        final message = responseData['message'];
        if (message is String) {
          // Clean HTML tags from message if present
          return _cleanHtmlMessage(message);
        }
      }

      // Try nested error structure: data.error.message
      if (responseData['data'] is Map<String, dynamic>) {
        final data = responseData['data'] as Map<String, dynamic>;
        if (data['error'] is Map<String, dynamic>) {
          final error = data['error'] as Map<String, dynamic>;
          if (error['message'] != null && error['message'] is String) {
            return _cleanHtmlMessage(error['message'] as String);
          }
        }
      }

      // Try other common error fields
      return responseData['error'] as String? ??
          responseData['msg'] as String? ??
          responseData['error_message'] as String? ??
          ErrorMessages.defaultError;
    }

    if (responseData is String) {
      return _cleanHtmlMessage(responseData);
    }

    return ErrorMessages.defaultError;
  }

  /// Cleans HTML tags from error messages
  String _cleanHtmlMessage(String message) {
    // Remove HTML tags
    String cleaned = message.replaceAll(RegExp(r'<[^>]*>'), '');
    // Decode HTML entities
    cleaned = cleaned
        .replaceAll('&nbsp;', ' ')
        .replaceAll('&amp;', '&')
        .replaceAll('&lt;', '<')
        .replaceAll('&gt;', '>')
        .replaceAll('&quot;', '"')
        .replaceAll('&#39;', "'");
    // Trim and return
    return cleaned.trim().isEmpty ? ErrorMessages.defaultError : cleaned.trim();
  }
}
