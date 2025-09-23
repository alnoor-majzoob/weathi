import 'package:flutter/material.dart';

class DotInicator extends StatelessWidget {
  final double size;
  final double space;
  final ShapeBorder shape;
  final Color? selectedColor;
  final Color? unSelectedColor;
  final int dotsCount;
  final int selectedIndex;
  final Duration duration;

  const DotInicator({
    super.key,
    required this.size,
    this.space = 3,
    this.shape = const CircleBorder(),
    this.selectedColor,
    this.unSelectedColor,
    required this.dotsCount,
    this.selectedIndex = 0,
    this.duration = const Duration(milliseconds: 400),
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(dotsCount, (index) => _buildDot(index, context))
          .toList(),
    );
  }

  Widget _buildDot(int index, BuildContext context) {
    Color color;
    final colorScheme = Theme.of(context).colorScheme;

    if (index == selectedIndex) {
      color = selectedColor ?? colorScheme.primary;
    } else {
      color = unSelectedColor ?? colorScheme.primary.withOpacity(0.5);
    }

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: space,
      ),
      child: SizedBox.square(
        dimension: size,
        child: AnimatedContainer(
          duration: duration,
          decoration: ShapeDecoration(
            shape: shape,
            color: color,
          ),
        ),
      ),
    );
  }
}
