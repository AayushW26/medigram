import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/dimensions.dart';
import '../constants/strings.dart';
import '../constants/text_styles.dart';
import '../widgets/common/custom_app_bar.dart';
import '../widgets/common/custom_button.dart';
import 'ai_processing_screen.dart';

class ImageCaptureScreen extends StatefulWidget {
  const ImageCaptureScreen({Key? key}) : super(key: key);

  @override
  State<ImageCaptureScreen> createState() => _ImageCaptureScreenState();
}

class _ImageCaptureScreenState extends State<ImageCaptureScreen> {
  bool _imageCaptured = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: CustomAppBar(
        title: '${AppStrings.stepIndicator.replaceAll('%d', '3').replaceAll('%d', '3')}',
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
                AppStrings.captureWound,
                style: AppTextStyles.formLabel,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppDimensions.lg),
              // Camera Preview (Mock)
              Container(
                width: double.infinity,
                height: 300,
                decoration: BoxDecoration(
                  color: AppColors.lightGray,
                  border: Border.all(color: AppColors.borderColor),
                  borderRadius:
                      BorderRadius.circular(AppDimensions.cornerRadiusSmall),
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Mock camera background
                    Container(
                      color: AppColors.lighterGray,
                      child: const Icon(
                        Icons.camera_alt,
                        size: AppDimensions.iconXLarge,
                        color: AppColors.borderColor,
                      ),
                    ),
                    // Alignment Guides
                    CustomPaint(
                      painter: AlignmentGuidePainter(),
                      size: const Size(double.infinity, 300),
                    ),
                    // If image captured, show placeholder
                    if (_imageCaptured)
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.accentTeal.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(
                              AppDimensions.cornerRadiusMedium),
                        ),
                        child: const Icon(
                          Icons.check_circle,
                          color: AppColors.normalGreen,
                          size: AppDimensions.iconLarge,
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: AppDimensions.lg),
              // Capture Button
              CustomButton(
                label: AppStrings.capture,
                icon: Icons.camera_alt,
                onPressed: () {
                  setState(() => _imageCaptured = true);
                  // TODO: Integrate camera service
                },
                type: CustomButtonType.primary,
                height: AppDimensions.buttonHeightPrimary,
              ),
              const SizedBox(height: AppDimensions.md),
              // Cancel Button
              CustomButton(
                label: AppStrings.cancel,
                onPressed: () => Navigator.pop(context),
                type: CustomButtonType.secondary,
                height: AppDimensions.buttonHeightSmall,
              ),
              const SizedBox(height: AppDimensions.lg),
              // Proceed Button (visible if image captured)
              if (_imageCaptured)
                CustomButton(
                  label: AppStrings.proceedToResults,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AIProcessingScreen(),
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
      ),
    );
  }
}

class AlignmentGuidePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.brandBlue
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    const dashWidth = 10.0;
    const dashSpace = 5.0;
    const inset = 40.0;

    final left = inset;
    final top = inset;
    final right = size.width - inset;
    final bottom = size.height - inset;

    // Draw dashed rectangle
    _drawDashedRect(
      canvas,
      Rect.fromLTRB(left, top, right, bottom),
      dashWidth,
      dashSpace,
      paint,
    );

    // Draw corner markers (circles)
    const cornerRadius = 3.0;
    canvas.drawCircle(Offset(left, top), cornerRadius, paint);
    canvas.drawCircle(Offset(right, top), cornerRadius, paint);
    canvas.drawCircle(Offset(left, bottom), cornerRadius, paint);
    canvas.drawCircle(Offset(right, bottom), cornerRadius, paint);

    // Draw center text
    final textPainter = TextPainter(
      text: const TextSpan(
        text: AppStrings.alignHere,
        style: TextStyle(
          color: AppColors.brandBlue,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(
        size.width / 2 - textPainter.width / 2,
        size.height / 2 - textPainter.height / 2,
      ),
    );
  }

  void _drawDashedRect(Canvas canvas, Rect rect, double dashWidth,
      double dashSpace, Paint paint) {
    const quarterTurns = 4;
    final rects = [
      Rect.fromLTWH(rect.left, rect.top, rect.width, 0),
      Rect.fromLTWH(rect.right, rect.top, 0, rect.height),
      Rect.fromLTWH(rect.right, rect.bottom, -rect.width, 0),
      Rect.fromLTWH(rect.left, rect.bottom, 0, -rect.height),
    ];

    for (int i = 0; i < quarterTurns; i++) {
      _drawDashedLine(
        canvas,
        rects[i].topLeft,
        rects[i].bottomRight,
        dashWidth,
        dashSpace,
        paint,
      );
    }
  }

  void _drawDashedLine(Canvas canvas, Offset from, Offset to, double dashWidth,
      double dashSpace, Paint paint) {
    final distance = (to - from).distance;
    final direction = (to - from) / distance;
    var currentDistance = 0.0;

    while (currentDistance < distance) {
      final start = from + direction * currentDistance;
      final end = from +
          direction *
              (currentDistance + dashWidth).clamp(0.0, distance);
      canvas.drawLine(start, end, paint);
      currentDistance += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
