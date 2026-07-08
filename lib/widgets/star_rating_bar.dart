import 'package:flutter/material.dart';

import '../utils.dart';

/// Renders a 5-star bar based on a rating out of 10.
class StarRatingBar extends StatelessWidget {
  final double rating;
  final double size;

  const StarRatingBar({super.key, required this.rating, this.size = 16});

  @override
  Widget build(BuildContext context) {
    final filledStars = (rating / 2).floor().clamp(0, 5);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        return Icon(
          index < filledStars ? Icons.star : Icons.star_border,
          color: index < filledStars ? Colors.amber : kLightGray,
          size: size,
        );
      }),
    );
  }
}
