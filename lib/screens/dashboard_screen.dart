import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/dimensions.dart';
import '../constants/strings.dart';
import '../constants/text_styles.dart';
import '../widgets/common/custom_button.dart';
import 'voice_intake_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool _isOnline = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(120),
        child: Column(
          children: [
            // Offline Mode Indicator
            if (!_isOnline)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppDimensions.sm),
                color: AppColors.lightGray,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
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
            // Top AppBar
            AppBar(
              backgroundColor: AppColors.white,
              elevation: 0,
              automaticallyImplyLeading: false,
              centerTitle: false,
              title: const Text(
                'MediGram',
                style: TextStyle(
                  color: AppColors.brandBlue,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              actions: [
                IconButton(
                  icon: const Icon(Icons.settings, color: AppColors.textPrimary),
                  onPressed: () {
                    // TODO: Navigate to settings
                  },
                ),
              ],
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.screenPadding),
          child: Column(
            children: [
              const SizedBox(height: AppDimensions.lg),
              // Primary CTA Button
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const VoiceIntakeScreen(),
                    ),
                  );
                },
                child: Column(
                  children: [
                    // Pulsing microphone icon
                    TweenAnimationBuilder<double>(
                      tween: Tween(begin: 1.0, end: 1.2),
                      duration: const Duration(seconds: 1),
                      curve: Curves.easeInOut,
                      onEnd: () {
                        setState(() {});
                      },
                      builder: (context, scale, child) {
                        return Transform.scale(
                          scale: scale,
                          child: child,
                        );
                      },
                      child: Container(
                        width: AppDimensions.x2l * 1.5,
                        height: AppDimensions.x2l * 1.5,
                        decoration: BoxDecoration(
                          color: AppColors.brandBlue,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.medical_services,
                          color: AppColors.white,
                          size: AppDimensions.iconLarge,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppDimensions.lg),
                    CustomButton(
                      label: AppStrings.newPatientCheckup,
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const VoiceIntakeScreen(),
                          ),
                        );
                      },
                      type: CustomButtonType.primary,
                      height: AppDimensions.buttonHeightPrimary,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppDimensions.x2l),
              // Saved Records Section
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  AppStrings.savedRecords,
                  style: AppTextStyles.screenTitle,
                ),
              ),
              const SizedBox(height: AppDimensions.md),
              // Sample Saved Records
              _buildSavedRecordCard(
                patientId: 'AS-2026-001',
                status: AppStrings.waitingToSync,
                isWaiting: true,
              ),
              const SizedBox(height: AppDimensions.md),
              _buildSavedRecordCard(
                patientId: 'AS-2026-002',
                status: AppStrings.synced,
                isWaiting: false,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSavedRecordCard({
    required String patientId,
    required String status,
    required bool isWaiting,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppDimensions.md),
      decoration: BoxDecoration(
        color: AppColors.lightGray,
        borderRadius: BorderRadius.circular(AppDimensions.cornerRadiusSmall),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Patient ID: $patientId',
                style: AppTextStyles.bodyText,
              ),
              const SizedBox(height: AppDimensions.sm),
              Text(
                'Status: $status',
                style: AppTextStyles.formLabel,
              ),
            ],
          ),
          if (isWaiting)
            const SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor:
                    AlwaysStoppedAnimation<Color>(AppColors.brandBlue),
              ),
            )
          else
            const Icon(
              Icons.check_circle,
              color: AppColors.normalGreen,
              size: AppDimensions.iconMedium,
            ),
        ],
      ),
    );
  }
}
