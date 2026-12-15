// Package imports:
import 'package:froom/froom.dart';

@Entity(
  tableName: 'ussd_codes',
  indices: [
    Index(value: ['code'], unique: true),
  ],
)
class UssdCode {
  @PrimaryKey(autoGenerate: true)
  int? id;
  String name;
  String code;
  String? description;
  String? operator;
  bool isFavorite;
  bool isDefault;
  int createdAt;
  int updatedAt;

  UssdCode({
    this.id,
    required this.name,
    required this.code,
    this.description,
    this.operator,
    this.isFavorite = false,
    this.isDefault = false,
    required this.createdAt,
    required this.updatedAt,
  });

  UssdCode copyWith({
    String? name,
    String? description,
    String? operator,
    bool? isFavorite,
    bool? isDefault,
    int? updatedAt,
  }) {
    return UssdCode(
      id: id,
      name: name ?? this.name,
      code: code,
      description: description ?? this.description,
      operator: operator ?? this.operator,
      isFavorite: isFavorite ?? this.isFavorite,
      isDefault: isDefault ?? this.isDefault,
      createdAt: createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  // Column map used by the first-run seeding
  Map<String, Object?> toMap() {
    return {
      'name': name,
      'code': code,
      'description': description,
      'operator': operator,
      'isFavorite': isFavorite ? 1 : 0,
      'isDefault': isDefault ? 1 : 0,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }
}
