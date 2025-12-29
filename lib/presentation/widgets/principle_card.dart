import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../domain/models/design_principle.dart';

/// A card widget that displays a design principle
class PrincipleCard extends StatelessWidget {
  final DesignPrinciple principle;

  const PrincipleCard({super.key, required this.principle});

  @override
  Widget build(BuildContext context) {
    final isHighlighted = principle.cardType == PrincipleCardType.highlighted;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: isHighlighted
            ? AppColors.highlightCardBackground
            : AppColors.cardBackground,
        borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        boxShadow: isHighlighted
            ? null
            : [
                BoxShadow(
                  color: AppColors.shadow,
                  blurRadius: AppDimensions.cardShadowBlur,
                  offset: const Offset(0, AppDimensions.cardShadowOffset),
                ),
              ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.paddingXL),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTitle(context, isHighlighted),
            const SizedBox(height: AppDimensions.paddingM),
            _buildContent(context, isHighlighted),
          ],
        ),
      ),
    );
  }

  Widget _buildTitle(BuildContext context, bool isHighlighted) {
    return Text(
      principle.title,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
        color: isHighlighted ? AppColors.textHighlight : AppColors.textPrimary,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _buildContent(BuildContext context, bool isHighlighted) {
    return Text(
      principle.content,
      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
        color: isHighlighted
            ? AppColors.textHighlight.withValues(alpha: 0.85)
            : AppColors.textSecondary,
        height: 1.6,
      ),
    );
  }
}
