import 'package:flutter/material.dart';

/// A custom widget that provides a fading effect.
/// The fading effect depends on whether the content is scrolled to the bottom or not.
/// When `_atBottom` is `true`, the opacity is set to 1 (fully visible), otherwise it is set to 0 (invisible).
class AppFaderEffect extends StatelessWidget {
  const AppFaderEffect({
    super.key,
    required bool atBottom, // The parameter to control the fading effect.
  }) : _atBottom = atBottom;

  // A boolean that determines if the content is at the bottom of the page.
  final bool _atBottom;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      // Ignore pointer events to prevent interaction with the gradient overlay.
      child: AnimatedOpacity(
        opacity: _atBottom ? 1 : 0, // Animate opacity based on the `_atBottom` value.
        duration: const Duration(milliseconds: 400), // Animation duration.
        child: Container(
          height: 100, // Adjust the height of the fading effect area as needed.
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.bottomCenter, // The starting point of the gradient.
              end: Alignment.topCenter, // The ending point of the gradient.
              colors: [
                // Gradient colors with varying opacity to create the fading effect.
                Color(0xFF4CC3CF).withOpacity(0.2),
                Color(0xFF4CC3CF).withOpacity(0),
                Color(0xFF4CC3CF).withOpacity(0.01),
                Color(0xFF4CC3CF).withOpacity(0.001),
                Colors.transparent,
              ],
              stops: const [0.1, 0.3, 0.5, 0.7, 1.0], // Control the position of each color stop.
            ),
          ),
        ),
      ),
    );
  }
}
