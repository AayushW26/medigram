import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/dimensions.dart';
import '../constants/strings.dart';
import '../constants/text_styles.dart';
import '../widgets/common/custom_app_bar.dart';
import '../widgets/common/custom_button.dart';
import 'vitals_entry_screen.dart';

class VoiceIntakeScreen extends StatefulWidget {
  const VoiceIntakeScreen({Key? key}) : super(key: key);

  @override
  State<VoiceIntakeScreen> createState() => _VoiceIntakeScreenState();
}

class _VoiceIntakeScreenState extends State<VoiceIntakeScreen>
    with TickerProviderStateMixin {
  late AnimationController _micAnimationController;
  late Animation<double> _micScaleAnimation;
  String _transcribedText = '';
  bool _isListening = false;

  @override
  void initState() {
    super.initState();
    _micAnimationController = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    )..repeat(reverse: true);
    _micScaleAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(parent: _micAnimationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _micAnimationController.dispose();
    super.dispose();
  }

  void _startListening() {
    setState(() => _isListening = true);
    // TODO: Integrate Vosk ASR service
    // For now, simulate with a mock transcription after delay
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _transcribedText =
              'Patient has fever for 3 days, cough, and weakness.';
          _isListening = false;
        });
      }
    });
  }

  void _clearTranscription() {
    setState(() {
      _transcribedText = '';
      _isListening = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CustomAppBar(
        title: '${AppStrings.stepIndicator.replaceAll('%d', '1').replaceAll('%d', '3')}',
        onBackPressed: () => Navigator.pop(context),
        onClosePressed: () => Navigator.pop(context),
        showOfflineIndicator: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.screenPadding),
          child: Column(
            children: [
              const SizedBox(height: AppDimensions.md),
              // Instructions
              Text(
                AppStrings.askSymptoms,
                style: AppTextStyles.formLabel,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppDimensions.lg),
              // Pulsing Microphone Icon
              GestureDetector(
                onTap: _isListening ? null : _startListening,
                child: ScaleTransition(
                  scale: _micScaleAnimation,
                  child: Container(
                    width: AppDimensions.iconXLarge * 1.2,
                    height: AppDimensions.iconXLarge * 1.2,
                    decoration: BoxDecoration(
                      color: AppColors.brandBlue,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.mic,
                      color: AppColors.white,
                      size: AppDimensions.iconXLarge,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppDimensions.md),
              // Status Text
              Text(
                _isListening ? AppStrings.listening : AppStrings.speakNow,
                style: AppTextStyles.bodyText.copyWith(
                  color: AppColors.brandBlue,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: AppDimensions.lg),
              // Audio Waveform Visualization (Mock)
              if (_isListening)
                SizedBox(
                  height: 40,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: List.generate(
                      12,
                      (index) => Padding(
                        padding:
                            const EdgeInsets.symmetric(horizontal: 2.0),
                        child: TweenAnimationBuilder<double>(
                          tween: Tween(begin: 5.0, end: 25.0),
                          duration: Duration(
                              milliseconds: 100 + (index * 50)),
                          curve: Curves.easeInOut,
                          builder: (context, height, child) {
                            return Container(
                              width: 4,
                              height: height,
                              decoration: BoxDecoration(
                                color: AppColors.accentTeal,
                                borderRadius: BorderRadius.circular(2),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ),
              const SizedBox(height: AppDimensions.lg),
              // Transcribed Text Display
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppDimensions.md),
                decoration: BoxDecoration(
                  color: AppColors.lightGray,
                  borderRadius:
                      BorderRadius.circular(AppDimensions.cornerRadiusSmall),
                ),
                constraints: const BoxConstraints(minHeight: 80),
                child: Text(
                  _transcribedText.isEmpty
                      ? AppStrings.noTranscript
                      : _transcribedText,
                  style: AppTextStyles.inputText.copyWith(
                    color: _transcribedText.isEmpty
                        ? AppColors.textSecondary
                        : AppColors.textPrimary,
                  ),
                ),
              ),
              const SizedBox(height: AppDimensions.lg),
              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      label: AppStrings.clearTranscription,
                      onPressed: _clearTranscription,
                      type: CustomButtonType.secondary,
                      height: AppDimensions.buttonHeightSmall,
                    ),
                  ),
                  const SizedBox(width: AppDimensions.md),
                  Expanded(
                    child: CustomButton(
                      label: AppStrings.submitSymptoms,
                      onPressed: _transcribedText.isNotEmpty
                          ? () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const VitalsEntryScreen(),
                                ),
                              );
                            }
                          : () {},
                      type: CustomButtonType.primary,
                      height: AppDimensions.buttonHeightSmall,
                      enabled: _transcribedText.isNotEmpty,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppDimensions.md),
            ],
          ),
        ),
      ),
    );
  }
}
