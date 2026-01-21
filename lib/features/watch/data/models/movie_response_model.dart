import 'package:movies/features/watch/data/models/dates_model.dart';
import 'package:movies/features/watch/data/models/movie_model.dart';
import 'package:movies/features/watch/domain/entities/movie_response_entity.dart';

class MovieResponseModel extends MovieResponseEntity {
  final DatesModel? datesModel;
  final int page;
  final List<MovieModel> movieModels;
  final int totalPages;
  final int totalResults;

  const MovieResponseModel({
    this.datesModel,
    required this.page,
    required this.movieModels,
    required this.totalPages,
    required this.totalResults,
  }) : super(
          dates: datesModel,
          page: page,
          results: movieModels,
          totalPages: totalPages,
          totalResults: totalResults,
        );

  factory MovieResponseModel.fromJson(Map<String, dynamic> json) {
    return MovieResponseModel(
      datesModel: json['dates'] == null
          ? null
          : DatesModel.fromJson(json['dates'] as Map<String, dynamic>),
      page: json['page'] as int,
      movieModels: (json['results'] as List<dynamic>)
          .map((e) => MovieModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalPages: json['total_pages'] as int,
      totalResults: json['total_results'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'dates': datesModel?.toJson(),
      'page': page,
      'results': movieModels.map((e) => e.toJson()).toList(),
      'total_pages': totalPages,
      'total_results': totalResults,
    };
  }
}
