// lib/presentation/widgets/common/shimmer_loader.dart
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:rashd1/core/constants/app_colors.dart';

class ShimmerLoader extends StatelessWidget {
  final double height;
  final double borderRadius;

  const ShimmerLoader({super.key, required this.height, this.borderRadius = 12});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.surfaceVariant,
      highlightColor: AppColors.divider,
      child: Container(
        height: height,
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(borderRadius)),
      ),
    );
  }
}