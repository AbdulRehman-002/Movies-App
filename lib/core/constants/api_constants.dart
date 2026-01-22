import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConstants {
  String apiKey = dotenv.get('API_KEY', fallback: '');
  static String baseUrl = dotenv.get('BASE_URL', fallback: '');
  static const String upcomingMovies = "/movie/upcoming";
  static const String genreListApi = "/genre/movie/list";
  static const String discoverApi = "/discover/movie";
  static const String searchApi = "/search/movie";

  static String movieDetails(String movieId) => '$baseUrl/movie/$movieId';
  static String movieImagesApi(String movieId) =>
      '$baseUrl/movie/$movieId/images';

  static String movieTrailerVideosApi(String movieId) =>
      '$baseUrl/movie/$movieId/videos';

  static const String imagesBaseUrl = "https://image.tmdb.org/t/p/original";
}
