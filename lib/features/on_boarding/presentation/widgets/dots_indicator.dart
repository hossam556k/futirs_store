import 'package:flutter/material.dart';

class DotsIndicator extends StatelessWidget {
  final int numberOfDots;
  final int currentIndex;
  final Color activeColor;
  final Color inactiveColor;
  final double activeDotSize;
  final double inactiveDotSize;
  final double spacing;

  const DotsIndicator({
    super.key,
    required this.numberOfDots,
    required this.currentIndex,
    this.activeColor = Colors.green,
    this.inactiveColor = const Color(0xFFE0E0E0),
    this.activeDotSize = 12,
    this.inactiveDotSize = 8,
    this.spacing = 8.0,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        numberOfDots,
        (index) => Container(
          margin: EdgeInsets.symmetric(horizontal: spacing / 2),
          width: currentIndex == index ? activeDotSize : inactiveDotSize,
          height: inactiveDotSize,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: currentIndex == index ? activeColor : inactiveColor,
          ),
        ),
      ),
    );
  }
}
