import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/dimensions.dart';
import '../constants/strings.dart';
import '../constants/text_styles.dart';
import 'triage_output_screen.dart';

class AIProcessingScreen extends StatefulWidget {
  const AIProcessingScreen({Key? key}) : super(key: key);

  @override
  State<AIProcessingScreen> createState() => _AIProcessingScreenState();
}

class _AIProcessingScreenState extends State<AIProcessingScreen>
    with TickerProviderStateMixin {
  late AnimationController _brainController;
  late Animation<double> _brainRotation;
  late AnimationController _delayController;

  @override
  void initState() {
    super.initState();
    _brainController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat();

    _brainRotation = Tween<double>(begin: 0.0, end: 2 * 3.14159).animate(
      CurvedAnimation(parent: _brainController, curve: Curves.linear),
    );

    // Simulate processing for 3 seconds
    _delayController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    );

    _delayController.forward().then((_) {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const TriageOutputScreen(),
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _brainController.dispose();
    _delayController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Animated Brain Icon
            RotationTransition(
              turns: _brainRotation,
              child: Container(
                width: AppDimensions.iconXLarge * 1.5,
                height: AppDimensions.iconXLarge * 1.5,
                decoration: BoxDecoration(
                  color: AppColors.brandBlue,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.psychology,
                  color: AppColors.white,
                  size: AppDimensions.iconXLarge,
                ),
              ),
            ),
            const SizedBox(height: AppDimensions.lg),
            // Thinking Text
            Text(
              AppStrings.thinking,
              style: AppTextStyles.bodyText.copyWith(
                fontSize: 16,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: AppDimensions.md),
            // Processing Message
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppDimensions.lg),
              child: Text(
                AppStrings.processingData,
                style: AppTextStyles.formLabel,
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: AppDimensions.x2l),
            // Linear Progress Indicator
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppDimensions.lg),
              child: LinearProgressIndicator(
                backgroundColor: AppColors.lightGray,
                valueColor: const AlwaysStoppedAnimation<Color>(
                  AppColors.brandBlue,
                ),
                minHeight: 4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
