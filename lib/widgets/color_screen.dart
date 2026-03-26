import 'package:colors/models/html_color.dart';
import 'package:colors/services/color_service.dart';
import 'package:colors/widgets/color_details.dart';
import 'package:flutter/material.dart';

class ColorScreen extends StatefulWidget {
  const ColorScreen({super.key});

  @override
  State<ColorScreen> createState() => _ColorScreenState();
}

class _ColorScreenState extends State<ColorScreen> {
  late ColorService colorService;

  bool _animating = false;
  HtmlColor? backgroundColor;
  HtmlColor? circleColor;
  Offset? _tapPosition;
  Duration? _duration;

  @override
  void initState() {
    super.initState();
    // Initialize the color service
    ColorService.fromFile(context, 'assets/colors.json').then((service) {
      setState(() {
        colorService = service;
        backgroundColor = colorService.getRandomColor();
      });
    });
  }

  void _handleTap(TapDownDetails details) {
    setState(() {
      _tapPosition = details.globalPosition;
      _duration = Duration(
        milliseconds: (_calculateFullScreenRadius().toInt() * .275).ceil(),
      );
    });
  }

  double _calculateFullScreenRadius() {
    if (_tapPosition == null) return 0.0;

    final Size screenSize = MediaQuery.of(context).size;
    final double maxDistance = [
      (_tapPosition! - Offset.zero).distance,
      (_tapPosition! - Offset(screenSize.width, 0)).distance,
      (_tapPosition! - Offset(0, screenSize.height)).distance,
      (_tapPosition! - Offset(screenSize.width, screenSize.height)).distance,
    ].reduce((a, b) => a > b ? a : b);

    // We could use this maxDistance to set the size of the animation
    return maxDistance *
        2; // Multiply by 2 to ensure it covers the whole screen
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          backgroundColor != null
              ? Color(
                int.parse(backgroundColor!.hex.substring(1), radix: 16) +
                    0xFF000000,
              )
              : Colors.white,
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          setState(() {
            circleColor = colorService.getRandomColor();
            _animating = true;
          });
        },
        onTapDown: _handleTap,
        child: Stack(
          children: [
            Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  backgroundColor != null
                      ? ColorDetails(
                        backgroundColor: backgroundColor,
                        showDetails: !_animating,
                      )
                      : const Text('Loading...'),
                ],
              ),
            ),

            Positioned(
              left: _tapPosition != null ? _tapPosition!.dx : 0,
              top: _tapPosition != null ? _tapPosition!.dy : 0,
              child: FractionalTranslation(
                translation: const Offset(-.5, -0.5),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Color(
                      circleColor != null
                          ? int.parse(
                                circleColor!.hex.substring(1),
                                radix: 16,
                              ) |
                              0xFF000000
                          : 0xFF000000,
                    ),
                    shape: BoxShape.circle,
                  ),
                  child: AnimatedSize(
                    duration: _duration ?? Duration.zero,
                    onEnd: () {
                      setState(() {
                        _duration = Duration(microseconds: 1);
                        _animating = false;
                        backgroundColor = circleColor;
                      });
                    },
                    child: SizedBox.square(
                      dimension:
                          _animating ? _calculateFullScreenRadius() : 0.0,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
