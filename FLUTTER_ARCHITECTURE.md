# MediGram: Flutter Component Architecture & Screen Navigation

## Project Structure Overview

```
lib/
├── main.dart
├── constants/
│   ├── colors.dart         # Color palette definitions
│   ├── dimensions.dart     # Spacing and sizing constants
│   ├── strings.dart        # Localized strings (Hindi/Marathi/English)
│   └── assets.dart         # Asset paths
├── models/
│   ├── patient.dart        # Patient data model
│   ├── vital_signs.dart    # Vitals data model
│   ├── triage_result.dart  # Triage output model
│   └── ai_analysis.dart    # AI processing results
├── providers/              # BLoC/Provider state management
│   ├── patient_provider.dart
│   ├── voice_provider.dart
│   ├── camera_provider.dart
│   ├── ai_processing_provider.dart
│   └── sync_provider.dart
├── screens/
│   ├── dashboard_screen.dart
│   ├── voice_intake_screen.dart
│   ├── vitals_entry_screen.dart
│   ├── image_capture_screen.dart
│   ├── ai_processing_screen.dart
│   ├── triage_output_screen.dart
│   └── soap_summary_screen.dart
├── widgets/
│   ├── common/
│   │   ├── custom_app_bar.dart
│   │   ├── custom_button.dart
│   │   ├── status_indicator.dart
│   │   └── confirmation_dialog.dart
│   ├── intake/
│   │   ├── microphone_widget.dart
│   │   ├── audio_waveform.dart
│   │   ├── vital_stepper.dart
│   │   └── camera_overlay.dart
│   ├── output/
│   │   ├── triage_banner.dart
│   │   ├── action_card.dart
│   │   ├── feedback_buttons.dart
│   │   └── soap_note_display.dart
│   └── animations/
│       ├── pulse_animation.dart
│       ├── loading_animation.dart
│       └── triage_Banner_animation.dart
├── services/
│   ├── vosk_service.dart        # Voice recognition
│   ├── tts_service.dart         # Text-to-speech
│   ├── ai_inference_service.dart # ML model execution
│   ├── storage_service.dart     # Local database (ObjectBox)
│   ├── camera_service.dart      # Camera & image processing
│   └── sync_service.dart        # Cloud synchronization
├── utils/
│   ├── validators.dart
│   ├── formatters.dart
│   └── logger.dart
└── theme/
    ├── app_theme.dart           # Material theme configuration
    └── text_styles.dart         # Typography system
```

---

## Screen Navigation Flow

```
┌─────────────────┐
│   Dashboard     │ (Home)
└────────┬────────┘
         │
         ├─→ [New Patient Checkup]
         │        ↓
         ├─────────────────────────────────────┐
         │                                    │
    ┌────►┌─────────────────────────────────┐  │
    │     │ Voice Intake (Step 1)          │  │
    │     │ [Microphone + Transcription]   │  │
    │     └────────────┬────────────────────┘  │
    │                  │                       │
    │     ┌────────────┴─────────────────┐    │
    │     │ Vitals Entry (Step 2)        │    │
    │     │ [BP, HR, Temp, SpO2]         │    │
    │     └────────────┬─────────────────┘    │
    │                  │                       │
    │     ┌────────────┴──────────────────┐   │
    │     │ Image Capture (Step 3)        │   │
    │     │ [Camera + Alignment Guides]   │   │
    │     └────────────┬──────────────────┘   │
    │                  │                       │
    │     ┌────────────┴──────────────────┐   │
    │     │ AI Processing (Loading)      │   │
    │     │ [Thinking Animation + XAI]   │   │
    │     └────────────┬──────────────────┘   │
    │                  │                       │
    │     ┌────────────┴──────────────────┐   │
    │     │ Triage Output (CRITICAL)      │   │
    │     │ [Color-coded Banner + Actions]│   │
    │     └────────────┬──────────────────┘   │
    │                  │                       │
    │     ┌────────────┴──────────────────┐   │
    │     │ SOAP Summary                  │   │
    │     │ [Structured Notes]            │   │
    │     └────────────┬──────────────────┘   │
    │               [SAVE]                    │
    │                  │                       │
    └──────────────────┴───────────────────────┘
         
    ↓ (Back to Dashboard or New Checkup)
```

---

## Component Specifications

### 1. Custom App Bar (`custom_app_bar.dart`)

```dart
class CustomAppBar extends StatelessWidget {
  final String title;
  final VoidCallback? onBackPressed;
  final VoidCallback? onClosePressed;
  final Widget? rightAction;
  final bool showOfflineIndicator;
  
  const CustomAppBar({...});
  
  @override
  Widget build(BuildContext context) {
    // Left: Back button (48dp)
    // Center: Title (24sp Bold) or Step indicator (14sp)
    // Right: Settings icon or Close button (48dp)
    // Top: Offline status bar with crossed-out cloud icon
  }
}
```

**Usage:**
```dart
CustomAppBar(
  title: "Step 1 of 3",
  onBackPressed: () => Navigator.pop(context),
  showOfflineIndicator: !isOnline,
)
```

---

### 2. Custom Button (`custom_button.dart`)

```dart
class CustomButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final CustomButtonType type; // PRIMARY, SECONDARY, ICON
  final double height;
  final double width;
  final IconData? icon;
  final bool enabled;
  
  enum CustomButtonType { PRIMARY, SECONDARY, ICON }
  
  const CustomButton({...});
  
  @override
  Widget build(BuildContext context) {
    // Implement based on type
    // PRIMARY: Blue background, white text, 56dp height
    // SECONDARY: Gray background, blue text, 48dp height
    // ICON: Transparent, with ripple effect
  }
}
```

**Usage:**
```dart
CustomButton(
  label: "NEW PATIENT CHECKUP",
  type: CustomButtonType.PRIMARY,
  icon: Icons.add_circle_outline,
  onPressed: () => startNewCheckup(),
)
```

---

### 3. Microphone Widget (`microphone_widget.dart`)

```dart
class MicrophoneWidget extends StatefulWidget {
  final Function(String) onTranscriptionComplete;
  final String language; // 'hi', 'mr', 'en'
  
  const MicrophoneWidget({...});
  
  @override
  State<MicrophoneWidget> createState() => _MicrophoneWidgetState();
}

class _MicrophoneWidgetState extends State<MicrophoneWidget> 
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late AnimationController _waveformController;
  
  // Implement pulse animation (1.2x → 1.0x scale, 1.5s cycle)
  // Implement real-time audio waveform visualization
  // Integrate Vosk ASR service
  // Display transcribed text in real-time
  
  void _startListening() { /* ... */ }
  void _stopListening() { /* ... */ }
  void _clearTranscription() { /* ... */ }
}
```

---

### 4. Audio Waveform (`audio_waveform.dart`)

```dart
class AudioWaveform extends StatefulWidget {
  final AudioStream audioStream;
  final Duration duration;
  
  const AudioWaveform({...});
  
  @override
  State<AudioWaveform> createState() => _AudioWaveformState();
}

class _AudioWaveformState extends State<AudioWaveform> {
  // Render real-time animated bars
  // Update at ~100ms intervals
  // Use gradient colors: Teal (#00897B) to accent colors
  // Height: 40dp max
}
```

---

### 5. Vital Stepper (`vital_stepper.dart`)

```dart
class VitalStepper extends StatefulWidget {
  final String label;
  final String unit;
  final double value;
  final double minValue;
  final double maxValue;
  final ValueChanged<double> onChanged;
  final double stepSize;
  
  const VitalStepper({
    required this.label,
    required this.unit,
    required this.value,
    this.minValue = 0,
    this.maxValue = 999,
    required this.onChanged,
    this.stepSize = 1.0,
  });
  
  @override
  State<VitalStepper> createState() => _VitalStepperState();
}

class _VitalStepperState extends State<VitalStepper> {
  // Display label (14sp Regular)
  // Render stepper with [▲] and [▼] buttons (48dp + 24dp height)
  // Display value in center (20sp SemiBold)
  // Show unit (12sp Regular)
  // Validate against min/max and show error if invalid
  
  void _validateVital() {
    if (widget.value > widget.maxValue) {
      // Show gentle error prompt
      // Play audio alert in local language
      // Suggest re-entry
    }
  }
}
```

**Usage:**
```dart
VitalStepper(
  label: "Blood Pressure",
  unit: "mmHg",
  value: bp,
  minValue: 50,
  maxValue: 250,
  onChanged: (newValue) => setState(() => bp = newValue),
)
```

---

### 6. Triage Banner (`triage_banner.dart`)

```dart
class TriageBanner extends StatefulWidget {
  final TriageLevel level; // RED, ORANGE, GREEN
  final String mainText;
  final String subtitle;
  
  enum TriageLevel { RED, ORANGE, GREEN }
  
  const TriageBanner({...});
  
  @override
  State<TriageBanner> createState() => _TriageBannerState();
}

class _TriageBannerState extends State<TriageBanner> 
    with TickerProviderStateMixin {
  // Render color block (30% of screen)
  // RED: #D32F2F | ORANGE: #F57C00 | GREEN: #388E3C
  // Display large icon/emoji (48dp)
  // Main text: 32sp SemiBold (e.g., "EMERGENCY")
  // Subtitle: 18sp Regular (e.g., "IMMEDIATE HOSPITAL REFERRAL")
  // For RED level: Add subtle pulse animation in background
  
  void _addPulseAnimation() {
    if (widget.level == TriageLevel.RED) {
      // Animate opacity: 1.0 → 0.8 → 1.0 (1s cycle)
    }
  }
}
```

---

### 7. Action Card (`action_card.dart`)

```dart
class ActionCard extends StatelessWidget {
  final String action;
  final IconData icon;
  
  const ActionCard({
    required this.action,
    required this.icon,
  });
  
  @override
  Widget build(BuildContext context) {
    // Render as bullet point with icon
    // Text: 16sp Regular
    // High contrast against background
    // Padding: md
  }
}
```

---

### 8. Feedback Buttons (`feedback_buttons.dart`)

```dart
class FeedbackButtons extends StatefulWidget {
  final Function(bool) onFeedback; // true for thumbs up, false for down
  
  const FeedbackButtons({required this.onFeedback});
  
  @override
  State<FeedbackButtons> createState() => _FeedbackButtonsState();
}

class _FeedbackButtonsState extends State<FeedbackButtons> {
  // Render two icon buttons: 👍 and 👎
  // Each 56dp x 56dp, centered horizontally
  // Spacing: lg (24dp) between
  // Tap action: Record feedback and disable buttons after selection
}
```

---

### 9. SOAP Note Display (`soap_note_display.dart`)

```dart
class SoapNoteDisplay extends StatelessWidget {
  final SOAPNote soapNote;
  
  const SoapNoteDisplay({required this.soapNote});
  
  @override
  Widget build(BuildContext context) {
    // Render four sections: Subjective, Objective, Assessment, Plan
    // Each section:
    //   - Title: 14sp Bold, Secondary Gray
    //   - Content: 16sp Regular, Text Primary
    //   - Background: Light Gray (#F5F5F5)
    //   - Padding: md
    //   - Corner radius: 8dp
    //   - Spacing: md between sections
  }
}
```

---

### 10. Confirmation Snackbar

```dart
class ConfirmationSnackbar {
  static void showSaved(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '✓ Saved safely on phone. Will send to doctor when internet is available.',
          style: TextStyle(fontSize: 14, color: Colors.white),
        ),
        backgroundColor: AppColors.successGreen, // #4CAF50
        duration: Duration(seconds: 4),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
```

---

## Color Constants (`constants/colors.dart`)

```dart
class AppColors {
  // Primary
  static const Color brandBlue = Color(0xFF1976D2);
  static const Color accentTeal = Color(0xFF00897B);
  
  // Triage
  static const Color emergencyRed = Color(0xFFD32F2F);
  static const Color urgentOrange = Color(0xFFF57C00);
  static const Color normalGreen = Color(0xFF388E3C);
  
  // Neutral
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color borderColor = Color(0xFFBDBDBD);
  static const Color lightGray = Color(0xFFF5F5F5);
  static const Color white = Color(0xFFFFFFFF);
  
  // Semantic
  static const Color successGreen = Color(0xFF4CAF50);
  static const Color warningOrange = Color(0xFFFF9800);
  static const Color errorRed = Color(0xFFF44336);
  static const Color infoBlue = Color(0xFF2196F3);
}
```

---

## Dimension Constants (`constants/dimensions.dart`)

```dart
class AppDimensions {
  // Base unit
  static const double baseUnit = 8.0;
  
  // Scale
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static double x2l = 48.0;
  
  // Button heights
  static const double buttonHeightSmall = 48.0;
  static const double buttonHeightPrimary = 56.0;
  
  // Icon sizes
  static const double iconSmall = 24.0;
  static const double iconMedium = 32.0;
  static const double iconLarge = 48.0;
  static const double iconXLarge = 96.0;
  
  // Touch targets
  static const double minTouchTarget = 48.0;
  
  // Border radius
  static const double cornerRadiusSmall = 8.0;
  static const double cornerRadiusMedium = 12.0;
}
```

---

## Typography System (`theme/text_styles.dart`)

```dart
class AppTextStyles {
  static const TextStyle screenTitle = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.brandBlue,
    height: 1.33, // 32sp line height
  );
  
  static const TextStyle bodyText = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: AppColors.textPrimary,
    height: 1.5, // 24sp line height
  );
  
  static const TextStyle buttonLabel = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
    height: 1.33, // 24sp line height
  );
  
  static const TextStyle caption = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: AppColors.textSecondary,
    height: 1.33, // 16sp line height
  );
  
  static const TextStyle inputText = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: AppColors.textPrimary,
    height: 1.375, // 22sp line height
  );
}
```

---

## State Management Pattern (BLoC/Provider)

### Patient Provider Example

```dart
class PatientProvider extends ChangeNotifier {
  Patient? _currentPatient;
  List<String> _symptoms = [];
  Map<String, double> _vitals = {};
  List<String> _imagePaths = [];
  
  Patient? get currentPatient => _currentPatient;
  List<String> get symptoms => _symptoms;
  Map<String, double> get vitals => _vitals;
  
  void addSymptom(String symptom) {
    _symptoms.add(symptom);
    notifyListeners();
  }
  
  void setVital(String name, double value) {
    _vitals[name] = value;
    notifyListeners();
  }
  
  void addImage(String imagePath) {
    _imagePaths.add(imagePath);
    notifyListeners();
  }
  
  Future<void> submitCheckup() async {
    // Save to local database
    // Mark for sync if offline
    // Generate SOAP note
    notifyListeners();
  }
}
```

### Usage in Screen

```dart
class VitalsEntryScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<PatientProvider>(
      builder: (context, patientProvider, _) {
        return ListView(
          children: [
            VitalStepper(
              label: "Blood Pressure",
              unit: "mmHg",
              value: patientProvider.vitals['bp'] ?? 120,
              onChanged: (value) {
                patientProvider.setVital('bp', value);
              },
            ),
            // More vitals...
          ],
        );
      },
    );
  }
}
```

---

## Implementation Roadmap

### Phase 1: Foundation (Week 1)
- [ ] Set up Flutter project structure
- [ ] Implement color system and typography
- [ ] Create custom app bar, buttons, and common widgets
- [ ] Implement Dashboard screen

### Phase 2: Intake Flow (Week 2)
- [ ] Implement Voice Intake with Vosk integration
- [ ] Implement Vitals Entry with steppers
- [ ] Implement Image Capture with camera alignment guides

### Phase 3: AI Processing (Week 3)
- [ ] Integrate TensorFlow Lite for vision models
- [ ] Integrate ONNX Runtime for triage logic
- [ ] Create AI Processing screen with XAI visualization
- [ ] Implement MobileNetV2 heatmap overlay

### Phase 4: Output & UX Refinement (Week 4)
- [ ] Implement Triage Output screen with banner and animations
- [ ] Implement SOAP Note display
- [ ] Add Text-to-Speech for medical advice
- [ ] Implement feedback mechanism

### Phase 5: Sync & Testing (Week 5)
- [ ] Integrate ObjectBox for local storage
- [ ] Implement background sync with workmanager
- [ ] Comprehensive testing on physical devices
- [ ] Accessibility testing and refinement

