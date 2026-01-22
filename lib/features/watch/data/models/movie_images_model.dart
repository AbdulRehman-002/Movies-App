class MovieImage {
  final double aspectRatio;
  final int height;
  final String? iso31661;
  final String? iso6391;
  final String filePath;
  final double voteAverage;
  final int voteCount;
  final int width;

  MovieImage({
    required this.aspectRatio,
    required this.height,
    required this.iso31661,
    required this.iso6391,
    required this.filePath,
    required this.voteAverage,
    required this.voteCount,
    required this.width,
  });

  factory MovieImage.fromMap(Map<String, dynamic> map) {
    return MovieImage(
      aspectRatio: (map['aspect_ratio'] as num).toDouble(),
      height: map['height'] as int,
      iso31661: map['iso_3166_1'] as String?,
      iso6391: map['iso_639_1'] as String?,
      filePath: map['file_path'] as String,
      voteAverage: (map['vote_average'] as num).toDouble(),
      voteCount: map['vote_count'] as int,
      width: map['width'] as int,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'aspect_ratio': aspectRatio,
      'height': height,
      'iso_3166_1': iso31661,
      'iso_639_1': iso6391,
      'file_path': filePath,
      'vote_average': voteAverage,
      'vote_count': voteCount,
      'width': width,
    };
  }

  // Get full image URL
  String get fullImageUrl => 'https://image.tmdb.org/t/p/original$filePath';
}

class MovieImagesResponse {
  final List<MovieImage> backdrops;
  final int id;
  final List<MovieImage> logos;
  final List<MovieImage> posters;

  MovieImagesResponse({
    required this.backdrops,
    required this.id,
    required this.logos,
    required this.posters,
  });

  factory MovieImagesResponse.fromMap(Map<String, dynamic> map) {
    return MovieImagesResponse(
      backdrops: (map['backdrops'] as List<dynamic>?)
              ?.map((backdrop) => MovieImage.fromMap(backdrop as Map<String, dynamic>))
              .toList() ??
          [],
      id: map['id'] as int,
      logos: (map['logos'] as List<dynamic>?)
              ?.map((logo) => MovieImage.fromMap(logo as Map<String, dynamic>))
              .toList() ??
          [],
      posters: (map['posters'] as List<dynamic>?)
              ?.map((poster) => MovieImage.fromMap(poster as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'backdrops': backdrops.map((backdrop) => backdrop.toMap()).toList(),
      'id': id,
      'logos': logos.map((logo) => logo.toMap()).toList(),
      'posters': posters.map((poster) => poster.toMap()).toList(),
    };
  }

  // Get combined images for gallery (backdrops + posters)
  List<MovieImage> get allImages => [...backdrops, ...posters];
}