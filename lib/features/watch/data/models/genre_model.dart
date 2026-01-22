import 'package:flutter/material.dart';

List<Color> genreColors = [
  Colors.red,
  Colors.blue,
  Colors.green,
  Colors.yellow,
  Colors.purple,
  Colors.orange,
  Colors.pink,
  Colors.teal,
  Colors.indigo,
  Colors.cyan,
  Colors.brown,
  Colors.grey,
];

class GenreModel {
  final int id;
  final String name;
  final Color color;
  final String? imageUrl;

  GenreModel({
    required this.id,
    required this.name,
    required this.color,
    this.imageUrl,
  });

  GenreModel copyWith({
    int? id,
    String? name,
    Color? color,
    String? imageUrl,
  }) {
    return GenreModel(
      id: id ?? this.id,
      name: name ?? this.name,
      color: color ?? this.color,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }

  factory GenreModel.fromMap(Map<String, dynamic> map) {
    return GenreModel(
      id: map['id'] as int,
      name: map['name'] as String,
      color: genreColors[map['id'] % genreColors.length],
    );
  }

  @override
  String toString() => 'Genre(id: $id, name: $name, color: $color)';

  @override
  bool operator ==(covariant GenreModel other) {
    if (identical(this, other)) return true;

    return other.id == id && other.name == name && other.color == color;
  }

  @override
  int get hashCode => id.hashCode ^ name.hashCode ^ color.hashCode;
}
