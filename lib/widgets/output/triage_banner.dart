import 'package:flutter/material.dart';
import '../../constants/colors.dart';
import '../../constants/dimensions.dart';
import '../../constants/text_styles.dart';

enum TriageLevel { red, orange, green }

class TriageBanner extends StatefulWidget {
  final TriageLevel level;
  final String mainText;
  final String subtitle;

  const TriageBanner({
    required this.level,
    required this.mainText,
    required this.subtitle,
    Key? key,
  }) : super(key: key);

  @override
  State<TriageBanner> createState() => _TriageBannerState();
}

class _TriageBannerState extends State<TriageBanner>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    if (widget.level == TriageLevel.red) {
      _pulseController = AnimationController(
        duration: const Duration(seconds: 1),
        vsync: this,
      )..repeat(reverse: true);
      _pulseAnimation = Tween<double>(begin: 1.0, end: 0.8).animate(
        CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
      );
    }
  }

  @override
  void dispose() {
    if (widget.level == TriageLevel.red) {
      _pulseController.dispose();
    }
    super.dispose();
  }

  Color _getBannerColor() {
    switch (widget.level) {
      case TriageLevel.red:
        return AppColors.emergencyRed;
      case TriageLevel.orange:
        return AppColors.urgentOrange;
      case TriageLevel.green:
        return AppColors.normalGreen;
    }
  }

  String _getEmojiIcon() {
    switch (widget.level) {
      case TriageLevel.red:
        return '🔴';
      case TriageLevel.orange:
        return '🟠';
      case TriageLevel.green:
        return '🟢';
    }
  }

  @override
  Widget build(BuildContext context) {
    final bannerColor = _getBannerColor();
    final emoji = _getEmojiIcon();

    Widget banner = Container(
      width: double.infinity,
      color: bannerColor,
      padding: const EdgeInsets.all(AppDimensions.lg),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            emoji,
            style: const TextStyle(fontSize: 48),
          ),
          const SizedBox(height: AppDimensions.md),
          Text(
            widget.mainText,
            style: AppTextStyles.alertTitle,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppDimensions.sm),
          Text(
            widget.subtitle,
            style: AppTextStyles.alertSubtitle,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );

    // Add pulsing animation for RED level only
    if (widget.level == TriageLevel.red) {
      return FadeTransition(
        opacity: _pulseAnimation,
        child: banner,
      );
    }

    return banner;
  }
}
