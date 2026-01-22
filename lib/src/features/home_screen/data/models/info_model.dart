import 'package:rick_and_morty_explorer/src/features/home_screen/domain/entities/info_entity.dart';

class InfoModel extends InfoEntity {
  const InfoModel({
    required super.count,
    required super.pages,
    super.next,
    super.prev,
  });

  factory InfoModel.fromJson(Map<String, dynamic> json) {
    return InfoModel(
      count: json['count'] as int? ?? 0,
      pages: json['pages'] as int? ?? 0,
      next: json['next'] as String?,
      prev: json['prev'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'count': count,
      'pages': pages,
      'next': next,
      'prev': prev,
    };
  }
}
