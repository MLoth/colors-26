import 'package:colors/models/html_color.dart';
import 'package:flutter/material.dart';

class ColorDetails extends StatelessWidget {
  const ColorDetails({
    super.key,
    required this.backgroundColor,
    required this.showDetails,
  });

  final HtmlColor? backgroundColor;
  final bool showDetails;

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: showDetails ? 1.0 : 0.0,
      duration: const Duration(milliseconds: 500),
      child: Column(
        children: [
          Text(
            backgroundColor!.name,
            style: TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.bold,
              color: backgroundColor!.contrastColor,
            ),
          ),
          Text(
            backgroundColor!.rgb,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: backgroundColor!.contrastColor,
            ),
          ),
          Text(
            backgroundColor!.hex,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: backgroundColor!.contrastColor,
            ),
          ),
        ],
      ),
    );
  }
}
