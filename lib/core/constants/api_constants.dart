import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConstants {
  String apiKey = dotenv.get('API_KEY', fallback: '');
  static String baseUrl = dotenv.get('BASE_URL', fallback: '');
  static const String upcomingMovies = "/movie/upcoming";
  static const String genreList = "/genre/movie/list";
  static const String discover = "/discover/movie";
  static const String search = "/search/movie";

  static String movieDetails(String movieId) => '$baseUrl/$movieId';

  static String movieTrailerVideos(String movieId) =>
      '$baseUrl/$movieId/videos';

  static const String imagesBaseUrl = "https://image.tmdb.org/t/p/original";
}
