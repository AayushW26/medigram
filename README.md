# MediGram: Offline Multimodal AI Assistant for Rural Healthcare 🩺📱

MediGram is a privacy-first, 100% offline-capable Android application built to empower Accredited Social Health Activists (ASHAs) and rural healthcare workers. Designed for the constraints of rural India (low digital literacy, unreliable internet, high patient volume), this application leverages edge-native Artificial Intelligence to provide real-time clinical triage, multimodal disease classification, and structured patient record generation.

## 🚀 The Problem We Solve

Frontline health workers are the backbone of rural healthcare but face severe challenges:

1. **Paper-Based Bureaucracy:** Heavy reliance on manual registers creates data silos and delays follow-up care.
2. **Cognitive Overload:** High caseloads lead to the dangerous normalization of critical maternal, pediatric, or infectious risks.
3. **Digital & Language Barriers:** Complex English-heavy app interfaces alienate workers whose primary literacy is in regional languages like Hindi and Marathi.
4. **The Connectivity Void:** Cloud-based AI systems fail in rural areas due to non-existent internet access.

**The Solution:** An edge-native application built in Flutter that processes text, spoken local dialects, and clinical images entirely on the smartphone, delivering deterministic clinical triage (Red/Orange/Green) without requiring a single byte of cellular data.

## ✨ Key Features

- **🗣️ Voice-First Multimodal Intake:** Uses offline Automatic Speech Recognition (ASR) to parse spoken symptom descriptions in Hindi and Marathi, bypassing the need for typing.
- **📸 On-Device Visual Diagnostics:** Uses a highly compressed Computer Vision model to analyze photos of skin lesions and wounds locally in milliseconds.
- **🚦 Deterministic Clinical Triage:** Enforces standardized Red (Emergency), Orange (Urgent), and Green (Normal) mass-casualty and primary care triage protocols based on patient vitals (BP, SpO2, HR).
- **🧠 Offline Retrieval-Augmented Generation (RAG):** Uses an embedded vector database to query localized Indian public health manuals (e.g., IMNCI protocols) to ground AI advice in verified medical science.
- **📝 Automated SOAP Notes:** Generates structured clinical summaries (Subjective, Objective, Assessment, Plan) to be synced with central hospital eClinics.
- **🔄 Flaky-Network Auto-Sync:** Queues data locally and seamlessly synchronizes patient records to the cloud the moment a stable connection is detected.

## 🛠️ Technology Stack (100% Free & Open-Source)

### Frontend & Core

- **Framework:** [Flutter](https://flutter.dev/) (Dart) for a highly responsive, cross-platform UI.
- **State Management:** BLoC / Provider.
- **Background Sync:** `workmanager` for scheduled, background API synchronization.

### Edge AI & Machine Learning

- **Acoustic Perception (ASR):** [Vosk-API](https://alphacephei.com/vosk/) integrated via `vosk_flutter_service`. Runs 50MB acoustic models for zero-latency, offline Hindi/Marathi transcription.
- **Visual Diagnostics (CNN):** [TensorFlow Lite](https://www.tensorflow.org/lite). Executes a pre-trained, fine-tuned `MobileNetV2` model for high-accuracy skin disease and wound classification.
- **Clinical Triage Logic:** [ONNX Runtime](https://onnxruntime.ai/docs/tutorials/mobile/). Runs a deterministic XGBoost / Random Forest decision tree model to calculate risk scores based on tabular vitals.
- **Generative AI (High-End Devices):** [MLC-LLM](https://llm.mlc.ai/) running 4-bit quantized versions of `MedGemma 1.5 4B` or `Llama 3 8B` for unstructured text parsing and SOAP note generation.

### Local Storage & Vector Database

- **Database Engine:** [ObjectBox](https://objectbox.io/). An ultra-fast, offline-first NoSQL database.
- **Vector Search:** ObjectBox's native HNSW index feature allows for fully on-device vector embedding storage and nearest-neighbor semantic search (RAG).

## 📐 Application Architecture & UI Flow

MediGram is built around a linear, forgiving, and highly accessible user experience designed for low digital literacy:

1. **Dashboard:** Displays "Offline Mode" status and a large call-to-action to begin a "New Patient Checkup".
2. **Step 1 - Voice Intake:** A pulsing microphone prompts the worker to dictate symptoms colloquially. Vosk processes the audio stream to text in real time.
3. **Step 2 - Vitals Entry:** Custom-built, large-target numeric steppers (+ / -) for BP, Heart Rate, and SpO2 (no complex keyboards).
4. **Step 3 - Visual Capture:** Guided camera overlay to capture physical symptoms, immediately processed by the TFLite MobileNetV2 model.
5. **Synthesis & XAI:** The AI synthesizes the data. Explainable AI (Grad-CAM) overlays a heatmap on the captured image to build trust by showing *why* the AI flagged a specific area.
6. **Triage Output:** A stark, color-coded banner (🔴 Emergency, 🟠 Urgent, 🟢 Normal) dictates the next steps (e.g., "Immediate Hospital Referral" or "Give ORS and Monitor").
7. **Read-Aloud:** A Text-to-Speech button reads the medical advice out loud so the patient and worker can listen together.

## 💻 Installation & Development Setup

### Prerequisites

- Flutter SDK (v3.19.0+)
- Android Studio / Android SDK (Min SDK: 24, Target SDK: 34)
- Python 3.9+ (For compiling/quantizing ML models)

### 1. Clone the Repository

```bash
git clone https://github.com/your-org/MediGram.git
cd MediGram
```

### 2. Download and Link ML Models

Due to GitHub file size limits, the pre-trained offline models must be downloaded and placed in the `assets/models/` directory:

- **Vosk Language Model:** Download `vosk-model-small-hi-0.22` (Hindi) from the official [Vosk Models repository](https://alphacephei.com/vosk/models) and unzip into `assets/models/vosk/`.
- **TFLite Vision Model:** Place your quantized `MobileNetV2.tflite` model into `assets/models/vision/`.
- **ONNX Triage Model:** Place your `xgboost_triage.onnx` file into `assets/models/triage/`.

Update your `pubspec.yaml` to ensure the assets are bundled:

```yaml
flutter:
  assets:
    - assets/models/vosk/
    - assets/models/vision/
    - assets/models/triage/
```

### 3. Install Dependencies & Run

```bash
flutter pub get
flutter run --release
```

*Note: Due to the heavy lifting of the ML inference engines (especially ONNX and Vosk), it is highly recommended to test the application on a physical Android device rather than an emulator.*

## 🔒 Privacy & Compliance

MediGram operates under a strict **Zero-Trust Cloud Policy**.

- No patient identifiable information (PII), audio clips, or medical imagery ever leaves the device during the triage process.
- Background synchronization only uploads anonymized, structured clinical payloads to the designated state or hospital (eClinic) API endpoints over secure TLS connections once authorized.

## 🤝 Contributing

We welcome contributions to improve the models, optimize edge inference, or add new local languages!

1. Fork the Project
2. Create your Feature Branch (`git checkout -b feature/AmazingFeature`)
3. Commit your Changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the Branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

Distributed under the MIT License. See `LICENSE` for more information. This ensures that the application remains freely accessible for NGOs, governments, and rural healthcare clinics worldwide.