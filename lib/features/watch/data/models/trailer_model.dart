class TrailerModel {
  final String id;
  final String iso6391;
  final String iso31661;
  final String name;
  final String key;
  final String site;
  final int size;
  final String type;
  final bool official;
  final String publishedAt;

  TrailerModel({
    required this.id,
    required this.iso6391,
    required this.iso31661,
    required this.name,
    required this.key,
    required this.site,
    required this.size,
    required this.type,
    required this.official,
    required this.publishedAt,
  });

  factory TrailerModel.fromMap(Map<String, dynamic> map) {
    return TrailerModel(
      id: map['id'] as String,
      iso6391: map['iso_639_1'] as String,
      iso31661: map['iso_3166_1'] as String,
      name: map['name'] as String,
      key: map['key'] as String,
      site: map['site'] as String,
      size: map['size'] as int,
      type: map['type'] as String,
      official: map['official'] as bool,
      publishedAt: map['published_at'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'iso_639_1': iso6391,
      'iso_3166_1': iso31661,
      'name': name,
      'key': key,
      'site': site,
      'size': size,
      'type': type,
      'official': official,
      'published_at': publishedAt,
    };
  }
}

class TrailerResponseModel {
  final int id;
  final List<TrailerModel> results;

  TrailerResponseModel({
    required this.id,
    required this.results,
  });

  factory TrailerResponseModel.fromMap(Map<String, dynamic> map) {
    return TrailerResponseModel(
      id: map['id'] as int,
      results: (map['results'] as List<dynamic>)
          .map((trailer) =>
              TrailerModel.fromMap(trailer as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'results': results.map((trailer) => trailer.toMap()).toList(),
    };
  }
}
