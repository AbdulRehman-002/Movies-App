import 'genre_model.dart';

class GenreResponseModel {
  final List<GenreModel> genres;

  const GenreResponseModel({
    required this.genres,
  });

  factory GenreResponseModel.fromJson(Map<String, dynamic> json) {
    return GenreResponseModel(
      genres: (json['genres'] as List<dynamic>)
          .map((genre) => GenreModel.fromMap(genre as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'genres':
          genres.map((genre) => {'id': genre.id, 'name': genre.name}).toList(),
    };
  }
}
