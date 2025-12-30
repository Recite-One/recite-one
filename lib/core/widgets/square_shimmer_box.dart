import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class SquareShimmerBox extends StatelessWidget {
  final double size;

  const SquareShimmerBox({super.key, this.size = 100});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        height: size,
        width: size,
        decoration: BoxDecoration(
          color: Colors.grey,
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}
