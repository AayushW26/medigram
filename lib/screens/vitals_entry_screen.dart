import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/dimensions.dart';
import '../constants/strings.dart';
import '../constants/text_styles.dart';
import '../widgets/common/custom_app_bar.dart';
import '../widgets/common/custom_button.dart';
import '../widgets/intake/vital_stepper.dart';
import 'image_capture_screen.dart';

class VitalsEntryScreen extends StatefulWidget {
  const VitalsEntryScreen({Key? key}) : super(key: key);

  @override
  State<VitalsEntryScreen> createState() => _VitalsEntryScreenState();
}

class _VitalsEntryScreenState extends State<VitalsEntryScreen> {
  double _bp = 120;
  double _hr = 78;
  double _temp = 37.0;
  double _spo2 = 98;

  bool get _allVitalsValid =>
      _bp > 0 && _hr > 0 && _temp > 35 && _temp < 42 && _spo2 > 0 && _spo2 <= 100;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CustomAppBar(
        title: '${AppStrings.stepIndicator.replaceAll('%d', '2').replaceAll('%d', '3')}',
        onBackPressed: () => Navigator.pop(context),
        onClosePressed: () => Navigator.pop(context),
        showOfflineIndicator: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.screenPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: AppDimensions.md),
              // Title
              Text(
                AppStrings.enterPatientVitals,
                style: AppTextStyles.screenTitle,
              ),
              const SizedBox(height: AppDimensions.lg),
              // Blood Pressure
              VitalStepper(
                label: AppStrings.bloodPressure,
                unit: AppStrings.mmHg,
                value: _bp,
                minValue: 40,
                maxValue: 250,
                warningThreshold: 180,
                onChanged: (value) => setState(() => _bp = value),
                stepSize: 1,
              ),
              const SizedBox(height: AppDimensions.formInputGap),
              // Heart Rate
              VitalStepper(
                label: AppStrings.heartRate,
                unit: AppStrings.bpm,
                value: _hr,
                minValue: 30,
                maxValue: 200,
                warningThreshold: 150,
                onChanged: (value) => setState(() => _hr = value),
                stepSize: 1,
              ),
              const SizedBox(height: AppDimensions.formInputGap),
              // Temperature
              VitalStepper(
                label: AppStrings.temperature,
                unit: AppStrings.celsius,
                value: _temp,
                minValue: 35.0,
                maxValue: 42.0,
                warningThreshold: 39.0,
                onChanged: (value) => setState(() => _temp = value),
                stepSize: 0.1,
              ),
              const SizedBox(height: AppDimensions.formInputGap),
              // Oxygen Saturation
              VitalStepper(
                label: AppStrings.oxygenSaturation,
                unit: AppStrings.percent,
                value: _spo2,
                minValue: 50,
                maxValue: 100,
                warningThreshold: 94,
                onChanged: (value) => setState(() => _spo2 = value),
                stepSize: 1,
              ),
              const SizedBox(height: AppDimensions.x2l),
              // Navigation Buttons
              Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      label: AppStrings.back,
                      onPressed: () => Navigator.pop(context),
                      type: CustomButtonType.secondary,
                      height: AppDimensions.buttonHeightSmall,
                    ),
                  ),
                  const SizedBox(width: AppDimensions.md),
                  Expanded(
                    child: CustomButton(
                      label: AppStrings.nextImageCapture,
                      onPressed: _allVitalsValid
                          ? () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const ImageCaptureScreen(),
                                ),
                              );
                            }
                          : () {},
                      type: CustomButtonType.primary,
                      height: AppDimensions.buttonHeightSmall,
                      enabled: _allVitalsValid,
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
