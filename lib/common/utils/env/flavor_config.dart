// Flutter imports:
import 'package:flutter/material.dart';

enum Flavor { dev, staging, prod }

class FlavorValues {
  final bool logNetworkInfo;
  final bool showFullErrorMessages;

  const FlavorValues({
    required this.logNetworkInfo,
    required this.showFullErrorMessages,
  });
}

class FlavorConfig {
  final Flavor flavor;
  final String name;
  final Color color;
  final FlavorValues values;
  static FlavorConfig? _instance;

  factory FlavorConfig({
    required Flavor flavor,
    required String name,
    required Color color,
    required FlavorValues values,
  }) => _instance = FlavorConfig._internal(flavor, name, color, values);

  FlavorConfig._internal(this.flavor, this.name, this.color, this.values);

  static FlavorConfig get instance => _instance!;

  static bool get hasInstance => _instance != null;

  static bool get isProd => hasInstance && instance.flavor == Flavor.prod;
}
