import 'package:movies/features/watch/domain/entities/dates_entity.dart';

class DatesModel extends DatesEntity {
  const DatesModel({
    required super.maximum,
    required super.minimum,
  });

  factory DatesModel.fromJson(Map<String, dynamic> json) {
    return DatesModel(
      maximum: json['maximum'] as String,
      minimum: json['minimum'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'maximum': maximum,
      'minimum': minimum,
    };
  }
}
