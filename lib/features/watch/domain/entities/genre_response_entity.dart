import 'package:equatable/equatable.dart';
import 'genre_entity.dart';

class GenreResponseEntity extends Equatable {
  final List<GenreEntity> genres;

  const GenreResponseEntity({
    required this.genres,
  });

  @override
  List<Object?> get props => [genres];
}