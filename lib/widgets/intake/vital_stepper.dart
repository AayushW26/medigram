import 'package:flutter/material.dart';
import '../../constants/colors.dart';
import '../../constants/dimensions.dart';
import '../../constants/text_styles.dart';

class VitalStepper extends StatefulWidget {
  final String label;
  final String unit;
  final double value;
  final double minValue;
  final double maxValue;
  final double warningThreshold; // Value above which to show warning
  final Function(double) onChanged;
  final double stepSize;

  const VitalStepper({
    required this.label,
    required this.unit,
    required this.value,
    this.minValue = 0,
    this.maxValue = 999,
    this.warningThreshold = 0,
    required this.onChanged,
    this.stepSize = 1.0,
    Key? key,
  }) : super(key: key);

  @override
  State<VitalStepper> createState() => _VitalStepperState();
}

class _VitalStepperState extends State<VitalStepper> {
  bool _showWarning = false;

  @override
  void initState() {
    super.initState();
    _checkValue();
  }

  void _checkValue() {
    setState(() {
      _showWarning = widget.warningThreshold > 0 &&
          widget.value > widget.warningThreshold;
    });
  }

  void _increment() {
    final newValue = (widget.value + widget.stepSize).clamp(
      widget.minValue,
      widget.maxValue,
    );
    widget.onChanged(newValue);
    _checkValue();
  }

  void _decrement() {
    final newValue = (widget.value - widget.stepSize).clamp(
      widget.minValue,
      widget.maxValue,
    );
    widget.onChanged(newValue);
    _checkValue();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label
        Text(
          widget.label,
          style: AppTextStyles.formLabel,
        ),
        const SizedBox(height: AppDimensions.sm),
        // Stepper Container
        Container(
          height: AppDimensions.buttonHeightSmall,
          decoration: BoxDecoration(
            color: AppColors.white,
            border: Border.all(
              color: _showWarning ? AppColors.errorRed : AppColors.borderColor,
              width: _showWarning ? 2 : 1,
            ),
            borderRadius: BorderRadius.circular(AppDimensions.cornerRadiusSmall),
          ),
          child: Row(
            children: [
              // Decrement Button
              Flexible(
                flex: 1,
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: _decrement,
                    splashColor: AppColors.ripple,
                    child: Container(
                      height: double.infinity,
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.remove,
                        color: AppColors.textPrimary,
                        size: AppDimensions.iconMedium,
                      ),
                    ),
                  ),
                ),
              ),
              // Divider
              Container(
                width: 1,
                color: AppColors.borderColor,
              ),
              // Value Display
              Flexible(
                flex: 2,
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        widget.value.toStringAsFixed(
                          widget.stepSize < 1 ? 1 : 0,
                        ),
                        style: AppTextStyles.vitalValue,
                      ),
                      Text(
                        widget.unit,
                        style: AppTextStyles.vitalUnit,
                      ),
                    ],
                  ),
                ),
              ),
              // Divider
              Container(
                width: 1,
                color: AppColors.borderColor,
              ),
              // Increment Button
              Flexible(
                flex: 1,
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: _increment,
                    splashColor: AppColors.ripple,
                    child: Container(
                      height: double.infinity,
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.add,
                        color: AppColors.textPrimary,
                        size: AppDimensions.iconMedium,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        // Warning Message
        if (_showWarning) ...[
          const SizedBox(height: AppDimensions.sm),
          Row(
            children: [
              const Icon(
                Icons.warning,
                color: AppColors.errorRed,
                size: AppDimensions.iconSmall,
              ),
              const SizedBox(width: AppDimensions.sm),
              Expanded(
                child: Text(
                  'Please verify this value',
                  style: AppTextStyles.caption.copyWith(
                    color: AppColors.errorRed,
                  ),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}
