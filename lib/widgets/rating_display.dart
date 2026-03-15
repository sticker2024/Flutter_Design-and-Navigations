// widgets/rating_display.dart
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class RatingDisplay extends StatelessWidget {
  final double rating;
  final int reviews;
  final String size; // 'small', 'medium', 'large'

  const RatingDisplay({
    super.key,
    required this.rating,
    required this.reviews,
    this.size = 'medium',
  });

  @override
  Widget build(BuildContext context) {
    double starSize = size == 'large' ? 24 : size == 'medium' ? 20 : 16;
    double fontSize = size == 'large' ? 18 : size == 'medium' ? 16 : 14;
    
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: size == 'large' ? 16 : 12,
        vertical: size == 'large' ? 10 : 8,
      ),
      decoration: BoxDecoration(
        color: Colors.amber.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.amber.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.star,
            color: Colors.amber,
            size: starSize,
          ),
          const SizedBox(width: 4),
          Text(
            rating.toString(),
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.bold,
              color: AppTheme.textColor,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            '($reviews)',
            style: TextStyle(
              fontSize: fontSize - 2,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }
}