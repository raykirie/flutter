import 'package:flutter/material.dart';

class RatingWidget extends StatelessWidget {
  final String rating;

  const RatingWidget({super.key, required this.rating});

  double _parseRating() {
    try {
      return double.tryParse(rating) ?? 0.0;
    } catch (e) {
      return 0.0;
    }
  }

  @override
  Widget build(BuildContext context) {
    final double numericRating = _parseRating();
    final int filledStars = (numericRating / 2).floor();
    final bool hasHalfStar = (numericRating / 2) - filledStars >= 0.5;

    return Row(
      children: [
        const Icon(Icons.star, color: Colors.amber, size: 20),
        const SizedBox(width: 4),
        Text(
          rating,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          '/10',
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[600],
          ),
        ),
        const SizedBox(width: 16),
        Row(
          children: List.generate(5, (index) {
            if (index < filledStars) {
              return const Icon(Icons.star, color: Colors.amber, size: 20);
            } else if (index == filledStars && hasHalfStar) {
              return const Icon(Icons.star_half, color: Colors.amber, size: 20);
            } else {
              return Icon(Icons.star_border, color: Colors.grey[400], size: 20);
            }
          }),
        ),
      ],
    );
  }
}