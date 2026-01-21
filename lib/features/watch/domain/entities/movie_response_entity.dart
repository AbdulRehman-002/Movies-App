import 'package:equatable/equatable.dart';
import 'package:movies/features/watch/domain/entities/dates_entity.dart';
import 'package:movies/features/watch/domain/entities/movie_entity.dart';

class MovieResponseEntity extends Equatable {
  final DatesEntity? dates;
  final int page;
  final List<MovieEntity> results;
  final int totalPages;
  final int totalResults;

  const MovieResponseEntity({
    this.dates,
    required this.page,
    required this.results,
    required this.totalPages,
    required this.totalResults,
  });

  @override
  List<Object?> get props => [dates, page, results, totalPages, totalResults];
}
