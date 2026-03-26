import 'package:flutter/material.dart';

class HtmlColor {
  final String name;
  final String hex;
  final String rgb;

  HtmlColor(this.name, this.hex, this.rgb);

  Color get contrastColor =>
      Color(int.parse('0xFF${hex.substring(1)}')).computeLuminance() > 0.5
          ? Colors.black
          : Colors.white;

  // Factory constructors?
  factory HtmlColor.fromJson(Map<String, dynamic> json) {
    return HtmlColor(json['name'], json['hex'], json['rgb']);
  }
}
