import 'dart:convert';

import 'package:colors/models/html_color.dart';
import 'package:flutter/material.dart';

class ColorService {
  final List<HtmlColor> colors;

  ColorService({required this.colors});

  // Factory van een JSON string (meerdere items?)
  factory ColorService.fromJson(String json) {
    // Parse de JSON data en maak een ColorService aan
    return ColorService(
      colors:
          (jsonDecode(json) as List<dynamic>)
              .map((color) => HtmlColor.fromJson(color))
              .toList(),
    );
  }

  // Factory van een file!
  static Future<ColorService> fromFile(
    BuildContext context,
    String path,
  ) async {
    // Lees de file in, parse de data en maak een ColorService aan
    final String json = await DefaultAssetBundle.of(context).loadString(path);

    return ColorService.fromJson(json);
  }

  HtmlColor getRandomColor() {
    return colors[DateTime.now().millisecondsSinceEpoch % colors.length];
  }
}
