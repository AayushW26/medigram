import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/dimensions.dart';
import '../constants/strings.dart';
import '../constants/text_styles.dart';
import '../widgets/common/custom_app_bar.dart';
import '../widgets/common/custom_button.dart';
import 'dashboard_screen.dart';

class SOAPSummaryScreen extends StatefulWidget {
  const SOAPSummaryScreen({Key? key}) : super(key: key);

  @override
  State<SOAPSummaryScreen> createState() => _SOAPSummaryScreenState();
}

class _SOAPSummaryScreenState extends State<SOAPSummaryScreen> {
  bool _saved = false;

  void _saveCase() {
    setState(() => _saved = true);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text(AppStrings.syncMessage),
        backgroundColor: AppColors.normalGreen,
        duration: const Duration(seconds: 3),
      ),
    );

    // Navigate back to dashboard after 2 seconds
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const DashboardScreen()),
          (route) => false,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CustomAppBar(
        title: AppStrings.soapNote,
        onBackPressed: () => Navigator.pop(context),
        onClosePressed: () {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => const DashboardScreen()),
            (route) => false,
          );
        },
        showOfflineIndicator: true,
        showBackButton: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.screenPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: AppDimensions.md),
              // SOAP Note Sections
              _buildSOAPSection(
                title: AppStrings.subjective,
                content:
                    'Patient reports fever for 3 days, cough, weakness, and loss of appetite.',
              ),
              const SizedBox(height: AppDimensions.formInputGap),
              _buildSOAPSection(
                title: AppStrings.objective,
                content:
                    'BP: 120/80 mmHg\nHR: 78 bpm\nTemp: 38.5°C\nSpO₂: 98%\n\nPhysical findings: Alert and oriented, mild respiratory distress noted.',
              ),
              const SizedBox(height: AppDimensions.formInputGap),
              _buildSOAPSection(
                title: AppStrings.assessment,
                content:
                    'Possible respiratory infection with fever. Elevated temperature and respiratory rate indicate need for immediate medical evaluation.',
              ),
              const SizedBox(height: AppDimensions.formInputGap),
              _buildSOAPSection(
                title: AppStrings.plan,
                content:
                    '1. Immediate hospital referral\n2. Obtain chest X-ray if available\n3. Blood tests for confirmation\n4. Start empirical antibiotics\n5. Monitor vitals closely',
              ),
              const SizedBox(height: AppDimensions.x2l),
              // Save Button
              CustomButton(
                label: AppStrings.saveCase,
                onPressed: _saved ? () {} : _saveCase,
                type: CustomButtonType.primary,
                height: AppDimensions.buttonHeightPrimary,
                enabled: !_saved,
              ),
              const SizedBox(height: AppDimensions.md),
              // Saved Confirmation
              if (_saved)
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.check_circle,
                        color: AppColors.normalGreen,
                        size: AppDimensions.iconMedium,
                      ),
                      const SizedBox(width: AppDimensions.sm),
                      Expanded(
                        child: Text(
                          AppStrings.syncMessage,
                          style: AppTextStyles.caption.copyWith(
                            color: AppColors.normalGreen,
                            fontWeight: FontWeight.w600,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: AppDimensions.md),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSOAPSection({
    required String title,
    required String content,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppDimensions.md),
      decoration: BoxDecoration(
        color: AppColors.lightGray,
        borderRadius: BorderRadius.circular(AppDimensions.cornerRadiusSmall),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTextStyles.bodyText.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: AppDimensions.md),
          Text(
            content,
            style: AppTextStyles.bodyText,
          ),
        ],
      ),
    );
  }
}
