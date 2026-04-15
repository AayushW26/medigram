import 'package:flutter/material.dart';
import '../../constants/colors.dart';
import '../../constants/dimensions.dart';
import '../../constants/strings.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onBackPressed;
  final VoidCallback? onClosePressed;
  final Widget? rightAction;
  final bool showOfflineIndicator;
  final bool showBackButton;

  const CustomAppBar({
    required this.title,
    this.onBackPressed,
    this.onClosePressed,
    this.rightAction,
    this.showOfflineIndicator = false,
    this.showBackButton = true,
    Key? key,
  }) : super(key: key);

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (showOfflineIndicator)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppDimensions.sm),
            color: AppColors.lightGray,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.cloud_off,
                  size: AppDimensions.iconSmall,
                  color: AppColors.textSecondary,
                ),
                const SizedBox(width: AppDimensions.sm),
                Text(
                  AppStrings.offlineMode,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        Container(
          height: 56,
          color: AppColors.white,
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.md,
          ),
          child: Row(
            children: [
              // Left: Back button
              if (showBackButton)
                SizedBox(
                  width: AppDimensions.minTouchTarget,
                  height: AppDimensions.minTouchTarget,
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: onBackPressed ?? () => Navigator.pop(context),
                      child: const Icon(
                        Icons.arrow_back,
                        color: AppColors.textPrimary,
                        size: AppDimensions.iconMedium,
                      ),
                    ),
                  ),
                )
              else
                const SizedBox(width: AppDimensions.minTouchTarget),
              // Center: Title
              Expanded(
                child: Center(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.normal,
                      color: AppColors.textSecondary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              // Right: Close or settings button
              SizedBox(
                width: AppDimensions.minTouchTarget,
                height: AppDimensions.minTouchTarget,
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: onClosePressed,
                    child: rightAction ??
                        const Icon(
                          Icons.close,
                          color: AppColors.textPrimary,
                          size: AppDimensions.iconMedium,
                        ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
