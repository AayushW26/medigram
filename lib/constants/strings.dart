class AppStrings {
  // ========== Dashboard ==========
  static const String offlineMode = 'Offline Mode';
  static const String onlineMode = 'Online';
  static const String syncing = 'Syncing...';
  static const String newPatientCheckup = 'New Patient Checkup';
  static const String savedRecords = 'Saved Records';
  static const String waitingToSync = 'Waiting to Sync';
  static const String synced = 'Synced';

  // ========== Navigation ==========
  static const String stepIndicator = 'Step %d of %d';
  static const String back = 'Back';
  static const String next = 'Next';
  static const String submit = 'Submit';
  static const String saveCase = 'Save Case';
  static const String saveCaseAndClose = 'Save Case & Close';
  static const String cancel = 'Cancel';

  // ========== Voice Intake (Step 1) ==========
  static const String askSymptoms = 'Ask the patient about their symptoms\nin their local language.';
  static const String listening = 'Listening...';
  static const String processing = 'Processing...';
  static const String speakNow = 'Speak Now';
  static const String tapToRecord = 'Tap the microphone to record';
  static const String clearTranscription = 'Clear';
  static const String submitSymptoms = 'Submit Symptoms';
  static const String noTranscript = 'No transcription yet...';

  // ========== Vitals Entry (Step 2) ==========
  static const String enterPatientVitals = 'Enter Patient Vitals';
  static const String bloodPressure = 'Blood Pressure';
  static const String heartRate = 'Heart Rate';
  static const String temperature = 'Temperature';
  static const String oxygenSaturation = 'Oxygen Saturation (SpO₂)';
  static const String mmHg = 'mmHg';
  static const String bpm = 'bpm';
  static const String celsius = '°C';
  static const String percent = '%';
  static const String checkValuePrompt = 'Please check this value';

  // ========== Image Capture (Step 3) ==========
  static const String captureWound = 'Capture wound, rash, or other visual\nsymptoms. Frame within the guides.';
  static const String cameraPreview = 'Camera Preview';
  static const String alignHere = 'Align Here';
  static const String capture = 'Capture';
  static const String nextImageCapture = 'Next: Image Capture';

  // ========== Processing Screen ==========
  static const String thinking = 'Thinking...';
  static const String processingData = 'Processing voice, vitals, and images...';
  static const String proceedToResults = 'Proceed to Results';

  // ========== Triage Output ==========
  static const String emergency = 'Emergency';
  static const String immediateHospitalReferral = 'Immediate Hospital Referral';
  static const String urgent = 'Urgent';
  static const String consultDoctorSoon = 'Consult Doctor Soon';
  static const String normal = 'Normal';
  static const String homeCareBond = 'Home Care & Monitor';
  static const String recommendedActions = 'Recommended Actions:';
  static const String speakOutLoud = 'Speak Out Loud';
  static const String helpful = 'Helpful';
  static const String notHelpful = 'Not Helpful';

  // ========== SOAP Note ==========
  static const String soapNote = 'SOAP Note';
  static const String subjective = 'Subjective:';
  static const String objective = 'Objective:';
  static const String assessment = 'Assessment:';
  static const String plan = 'Plan:';

  // ========== Data Sync ==========
  static const String savedSafely = '✓ Saved safely on phone.';
  static const String willSendToDoctor = 'Will send to doctor when internet is available.';
  static const String syncMessage = '✓ Saved safely on phone. Will send to doctor when internet is available.';

  // ========== Errors & Validation ==========
  static const String invalidInput = 'Invalid input';
  static const String required = 'This field is required';
  static const String retryCapture = 'Retry';

  // ========== Settings ==========
  static const String settings = 'Settings';
  static const String language = 'Language';
  static const String english = 'English';
  static const String hindi = 'हिंदी';
  static const String marathi = 'मराठी';
}
