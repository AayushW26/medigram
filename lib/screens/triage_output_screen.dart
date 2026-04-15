import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/dimensions.dart';
import '../constants/strings.dart';
import '../constants/text_styles.dart';
import '../widgets/common/custom_button.dart';
import '../widgets/output/triage_banner.dart';
import 'soap_summary_screen.dart';

class TriageOutputScreen extends StatefulWidget {
  const TriageOutputScreen({Key? key}) : super(key: key);

  @override
  State<TriageOutputScreen> createState() => _TriageOutputScreenState();
}

class _TriageOutputScreenState extends State<TriageOutputScreen> {
  // Mock triage result - in real app, this would come from AI model
  final TriageLevel triageLevel = TriageLevel.red;
  final String mainText = AppStrings.emergency;
  final String subtitle = AppStrings.immediateHospitalReferral;
  final List<String> recommendedActions = [
    'Call 108 Ambulance immediately',
    'Do not delay treatment',
    'Keep patient warm and hydrated',
  ];

  bool _helpfulSelected = false;
  bool _notHelpfulSelected = false;

  void _providePositiveFeedback() {
    setState(() {
      _helpfulSelected = true;
      _notHelpfulSelected = false;
    });
    // TODO: Send feedback to backend for model improvement
  }

  void _provideNegativeFeedback() {
    setState(() {
      _helpfulSelected = false;
      _notHelpfulSelected = true;
    });
    // TODO: Send feedback to backend for model improvement
  }

  void _speakOutLoud() {
    // TODO: Integrate TTS service
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Playing audio recommendations...'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Triage Banner
            TriageBanner(
              level: triageLevel,
              mainText: mainText,
              subtitle: subtitle,
            ),
            // Rest of the content
            Padding(
              padding: const EdgeInsets.all(AppDimensions.screenPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: AppDimensions.lg),
                  // Speak Out Loud Button
                  CustomButton(
                    label: AppStrings.speakOutLoud,
                    icon: Icons.volume_up,
                    onPressed: _speakOutLoud,
                    type: CustomButtonType.secondary,
                    height: AppDimensions.buttonHeightSmall,
                  ),
                  const SizedBox(height: AppDimensions.lg),
                  // Recommended Actions
                  Text(
                    AppStrings.recommendedActions,
                    style: AppTextStyles.screenTitle.copyWith(fontSize: 18),
                  ),
                  const SizedBox(height: AppDimensions.md),
                  ...recommendedActions.map(
                    (action) => Padding(
                      padding:
                          const EdgeInsets.only(bottom: AppDimensions.md),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            '•',
                            style: TextStyle(
                              fontSize: 20,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(width: AppDimensions.md),
                          Expanded(
                            child: Text(
                              action,
                              style: AppTextStyles.bodyText,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: AppDimensions.x2l),
                  // Feedback Mechanism
                  Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Helpful Button
                        GestureDetector(
                          onTap: _providePositiveFeedback,
                          child: Column(
                            children: [
                              Container(
                                width: AppDimensions.x2l,
                                height: AppDimensions.x2l,
                                decoration: BoxDecoration(
                                  color: _helpfulSelected
                                      ? AppColors.normalGreen
                                      : AppColors.lightGray,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.thumb_up,
                                  color: _helpfulSelected
                                      ? AppColors.white
                                      : AppColors.textPrimary,
                                  size: AppDimensions.iconMedium,
                                ),
                              ),
                              const SizedBox(height: AppDimensions.sm),
                              Text(
                                AppStrings.helpful,
                                style: AppTextStyles.caption,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: AppDimensions.lg),
                        // Not Helpful Button
                        GestureDetector(
                          onTap: _provideNegativeFeedback,
                          child: Column(
                            children: [
                              Container(
                                width: AppDimensions.x2l,
                                height: AppDimensions.x2l,
                                decoration: BoxDecoration(
                                  color: _notHelpfulSelected
                                      ? AppColors.errorRed
                                      : AppColors.lightGray,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.thumb_down,
                                  color: _notHelpfulSelected
                                      ? AppColors.white
                                      : AppColors.textPrimary,
                                  size: AppDimensions.iconMedium,
                                ),
                              ),
                              const SizedBox(height: AppDimensions.sm),
                              Text(
                                AppStrings.notHelpful,
                                style: AppTextStyles.caption,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppDimensions.x2l),
                  // Save Button
                  CustomButton(
                    label: AppStrings.saveCaseAndClose,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SOAPSummaryScreen(),
                        ),
                      );
                    },
                    type: CustomButtonType.primary,
                    height: AppDimensions.buttonHeightPrimary,
                  ),
                  const SizedBox(height: AppDimensions.md),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
