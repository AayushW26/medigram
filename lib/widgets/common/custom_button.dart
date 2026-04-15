import 'package:flutter/material.dart';
import '../../constants/colors.dart';
import '../../constants/dimensions.dart';
import '../../constants/text_styles.dart';

enum CustomButtonType { primary, secondary, icon }

class CustomButton extends StatefulWidget {
  final String label;
  final VoidCallback onPressed;
  final CustomButtonType type;
  final double? width;
  final double? height;
  final IconData? icon;
  final bool enabled;
  final bool isLoading;

  const CustomButton({
    required this.label,
    required this.onPressed,
    this.type = CustomButtonType.primary,
    this.width,
    this.height,
    this.icon,
    this.enabled = true,
    this.isLoading = false,
    Key? key,
  }) : super(key: key);

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 100),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.98).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) {
    _animationController.forward();
  }

  void _onTapUp(TapUpDetails details) {
    _animationController.reverse();
  }

  void _onTapCancel() {
    _animationController.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: widget.enabled ? _onTapDown : null,
      onTapUp: widget.enabled ? _onTapUp : null,
      onTapCancel: widget.enabled ? _onTapCancel : null,
      onTap: widget.enabled && !widget.isLoading ? widget.onPressed : null,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: _buildButton(),
      ),
    );
  }

  Widget _buildButton() {
    switch (widget.type) {
      case CustomButtonType.primary:
        return _buildPrimaryButton();
      case CustomButtonType.secondary:
        return _buildSecondaryButton();
      case CustomButtonType.icon:
        return _buildIconButton();
    }
  }

  Widget _buildPrimaryButton() {
    return Container(
      width: widget.width ?? double.infinity,
      height: widget.height ?? AppDimensions.buttonHeightPrimary,
      decoration: BoxDecoration(
        color: widget.enabled ? AppColors.brandBlue : AppColors.lightGray,
        borderRadius: BorderRadius.circular(AppDimensions.cornerRadiusSmall),
      ),
      child: Center(
        child: widget.isLoading
            ? SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    widget.enabled ? AppColors.white : AppColors.textSecondary,
                  ),
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (widget.icon != null) ...[
                    Icon(
                      widget.icon,
                      color: AppColors.white,
                      size: AppDimensions.iconMedium,
                    ),
                    const SizedBox(width: AppDimensions.md),
                  ],
                  Text(
                    widget.label,
                    style: AppTextStyles.buttonLabel.copyWith(
                      color: widget.enabled
                          ? AppColors.white
                          : AppColors.textSecondary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildSecondaryButton() {
    return Container(
      width: widget.width ?? double.infinity,
      height: widget.height ?? AppDimensions.buttonHeightSmall,
      decoration: BoxDecoration(
        color: AppColors.lightGray,
        border: Border.all(
          color: widget.enabled ? AppColors.brandBlue : AppColors.borderColor,
          width: 2,
        ),
        borderRadius: BorderRadius.circular(AppDimensions.cornerRadiusSmall),
      ),
      child: Center(
        child: Text(
          widget.label,
          style: AppTextStyles.buttonLabelSecondary.copyWith(
            color: widget.enabled
                ? AppColors.brandBlue
                : AppColors.textDisabled,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  Widget _buildIconButton() {
    return SizedBox(
      width: widget.width ?? AppDimensions.minTouchTarget,
      height: widget.height ?? AppDimensions.minTouchTarget,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: widget.enabled && !widget.isLoading ? widget.onPressed : null,
          splashColor: AppColors.ripple,
          child: Center(
            child: Icon(
              widget.icon ?? Icons.add,
              color: widget.enabled ? AppColors.brandBlue : AppColors.textDisabled,
              size: AppDimensions.iconMedium,
            ),
          ),
        ),
      ),
    );
  }
}
