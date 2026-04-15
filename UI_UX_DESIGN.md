# MediGram: UI/UX Design System & Specification

## Overview
This document defines the complete UI/UX specification for the MediGram Android application, designed specifically for Accredited Social Health Activists (ASHAs) in rural India. The design prioritizes **voice-first interaction, visual clarity, linear navigation, and accessibility**.

---

## Core UX Design Principles

### 1. Voice and Audio-First Interface
- **Primary Input Method:** Voice input via Vosk offline ASR for Hindi and Marathi
- **Audio Output:** Text-to-Speech (TTS) for all medical recommendations and guidance
- **Why:** Typing is a cognitive barrier for low-literacy workers; voice bridges this gap
- **Implementation:** Large, prominent microphone icons; visual audio waveform feedback; real-time transcription display

### 2. Linear Navigation & Large Targets
- **Navigation Pattern:** Strict step-by-step flow without nested menus or hidden options
- **Touch Targets:** Minimum 48dp x 48dp (per Material Design for accessibility)
- **Screen Progression:** Horizontal swipe or large forward/back buttons
- **Why:** Reduces cognitive load and navigation errors; familiar "wizard" pattern

### 3. Schematic Iconography
- **Icon Style:** Simple, geometric, universally recognizable shapes
- **Colors:** High contrast against backgrounds
- **Cultural Sensitivity:** Avoid region-specific or ambiguous symbols
- **Examples:**
  - Stethoscope for patient checkup
  - Microphone for voice input
  - Plus sign for add/new action
  - Camera icon for image capture
  - Speaker icon for audio playback

### 4. Color-Coded Determinism
- **🔴 RED (Emergency):** Immediate hospital referral required
- **🟠 ORANGE (Urgent):** Consult doctor soon; elevated concern
- **🟢 GREEN (Normal):** Home care and monitoring sufficient
- **Why:** Color transcends literacy; workers instantly recognize urgency
- **Additional:** Use icons + text + audio for triple reinforcement

### 5. Transparent Connectivity State
- **Offline Indicator:** Crossed-out cloud icon in top bar
- **Syncing State:** Animated cloud icon with gentle notification
- **Data Safety Message:** Clear feedback: *"Saved safely on phone. Will send to doctor when internet is available."*
- **Why:** Prevents data loss anxiety; builds trust in offline-first approach

---

## Design Specifications

### Typography & Sizing
| Element | Font Size | Weight | Line Height | Color |
|---------|-----------|--------|-------------|-------|
| **Screen Titles** | 24sp | Bold (700) | 32sp | Primary Color (#1976D2) |
| **Body Text** | 16sp | Regular (400) | 24sp | Text Primary (#212121) |
| **Button Labels** | 18sp | SemiBold (600) | 24sp | White (on colored buttons) |
| **Captions/Helper** | 12sp | Regular (400) | 16sp | Text Secondary (#757575) |
| **Input Fields** | 16sp | Regular (400) | 22sp | Text Primary (#212121) |

### Color Palette
```
PRIMARY COLORS:
  - Brand Blue: #1976D2
  - Accent Teal: #00897B
  
TRIAGE COLORS:
  - Emergency Red: #D32F2F (RGB: 211, 47, 47)
  - Urgent Orange: #F57C00 (RGB: 245, 124, 0)
  - Normal Green: #388E3C (RGB: 56, 142, 60)

NEUTRAL COLORS:
  - Dark Gray (Primary Text): #212121
  - Medium Gray (Secondary Text): #757575
  - Light Gray (Borders): #BDBDBD
  - Very Light Gray (Backgrounds): #F5F5F5
  - White: #FFFFFF

SEMANTIC COLORS:
  - Success: #4CAF50
  - Warning: #FF9800
  - Error: #F44336
  - Info: #2196F3
```

### Spacing System
```
Base Unit: 8dp

Scale:
  xs: 4dp
  sm: 8dp
  md: 16dp
  lg: 24dp
  xl: 32dp
  2xl: 48dp
```

### Button Styles
```
PRIMARY BUTTON:
  - Background: Brand Blue (#1976D2)
  - Text Color: White
  - Height: 56dp
  - Corner Radius: 8dp
  - Padding: 16dp vertical, 24dp horizontal
  - Font: 18sp SemiBold

SECONDARY BUTTON:
  - Background: Light Gray (#F5F5F5)
  - Text Color: Brand Blue (#1976D2)
  - Height: 48dp
  - Border: 2dp Brand Blue
  - Corner Radius: 8dp

ICON BUTTON (for Feedback):
  - Size: 56dp x 56dp
  - Background: Transparent or Light Gray
  - Icon: 32dp
  - Responsive to tap with ripple effect
```

---

## Screen-by-Screen Specifications

### Screen 1: Dashboard (Home)

#### Layout
```
┌─────────────────────────────────────────┐
│  [⛅ OFFLINE MODE]  [Settings ⚙️]       │  Header (Top Bar)
├─────────────────────────────────────────┤
│                                         │
│          🩺 + PADDING (md)              │
│   [NEW PATIENT CHECKUP]                 │  Primary CTA
│          + PADDING (md)                 │
│                                         │
├─────────────────────────────────────────┤
│  SAVED RECORDS (if any)                 │  Secondary Section
│  ┌─────────────────────────────────────┐│
│  │ Patient ID: AS-2026-001             ││
│  │ Status: Waiting to Sync ⏳          ││
│  └─────────────────────────────────────┘│
│  ┌─────────────────────────────────────┐│
│  │ Patient ID: AS-2026-002             ││
│  │ Status: Synced ✓                    ││
│  └─────────────────────────────────────┘│
└─────────────────────────────────────────┘
```

**Components:**
- **Top Bar:**
  - Left: Offline/Online status icon + label (16sp, Secondary Gray)
  - Right: Settings icon (clickable)
  - Height: 56dp
  - Background: White with shadow

- **Primary CTA:**
  - Button: 56dp height, full-width with md padding
  - Icon: Stethoscope (32dp) above text
  - Text: "NEW PATIENT CHECKUP" (18sp SemiBold)
  - Background: Brand Blue (#1976D2)
  - Animation: Subtle pulse effect (1s cycle) to draw attention

- **Secondary Section:**
  - Title: "Saved Records" (16sp Regular, Secondary Gray)
  - List items: Horizontal card layout
  - Each item shows: Patient ID, timestamp, sync status
  - Max height: 40% of screen

---

### Screen 2: Voice Intake (Step 1 of 3)

#### Layout
```
┌─────────────────────────────────────────┐
│  [◀ Back]  Step 1 of 3  [X Close]      │  Header
├─────────────────────────────────────────┤
│                                         │
│  Ask the patient about their symptoms  │  Instructions
│  in their local language.              │  (14sp, Secondary Gray)
│                                         │
│          🎤 (PULSING)                   │  Microphone Icon
│    [LISTENING...]                       │  Status Text
│                                         │
│  ─────────────────────────────────────  │  Audio Waveform
│   ▂ ▄ ▆ █ ▁ ▃ ▅ ▇ █ ▅ ▃ ▁               │
│  ─────────────────────────────────────  │
│                                         │
│  "Fever for 3 days, cough, weakness"   │  Transcribed Text
│                                         │
│  [CLEAR]   [SUBMIT SYMPTOMS]           │  Action Buttons
│                                         │
└─────────────────────────────────────────┘
```

**Components:**
- **Header:**
  - Left: Back button (48dp)
  - Center: Step indicator (14sp Regular)
  - Right: Close button (48dp)

- **Microphone Icon:**
  - Size: 96dp x 96dp
  - Color: Brand Blue (#1976D2)
  - Animation: Pulsing scale (1.2x → 1.0x, 1.5s cycle)
  - Tap action: Toggles recording

- **Status Text:**
  - Below microphone: "LISTENING..." or "PROCESSING..."
  - Size: 16sp SemiBold
  - Color: Brand Blue

- **Audio Waveform:**
  - Real-time animated bars responding to audio input
  - Height: 40dp
  - Colors: Accent Teal (#00897B)
  - Updates at 100ms intervals during recording

- **Transcribed Text:**
  - Background: Light Gray (#F5F5F5)
  - Padding: md
  - Min height: 80dp
  - Corner radius: 8dp
  - Editable: Allow manual correction

- **Action Buttons:**
  - "CLEAR": Secondary button (48dp height)
  - "SUBMIT SYMPTOMS": Primary button (56dp height)
  - Side-by-side layout with md gap

---

### Screen 3: Vitals Entry (Step 2 of 3)

#### Layout
```
┌─────────────────────────────────────────┐
│  [◀ Back]  Step 2 of 3  [X Close]      │
├─────────────────────────────────────────┤
│                                         │
│  Enter Patient Vitals                  │  Title (24sp Bold)
│                                         │
│  Blood Pressure                         │  Label
│  ┌─────────────────────────────────────┐│
│  │ [ ▲ ] 120 / 80 mmHg [ ▼ ]           ││  Stepper
│  └─────────────────────────────────────┘│
│                                         │
│  Heart Rate                             │
│  ┌─────────────────────────────────────┐│
│  │ [ ▲ ] 78 bpm [ ▼ ]                  ││
│  └─────────────────────────────────────┘│
│                                         │
│  Temperature                            │
│  ┌─────────────────────────────────────┐│
│  │ [ ▲ ] 37.2 °C [ ▼ ]                 ││
│  └─────────────────────────────────────┘│
│                                         │
│  Oxygen Saturation (SpO₂)               │
│  ┌─────────────────────────────────────┐│
│  │ [ ▲ ] 98 % [ ▼ ]                    ││
│  └─────────────────────────────────────┘│
│                                         │
│  [BACK]   [NEXT: IMAGE CAPTURE]        │
│                                         │
└─────────────────────────────────────────┘
```

**Components:**
- **Vital Entry Row (repeating):**
  - Label: 14sp Regular, Secondary Gray
  - Stepper container: 48dp height, Light Gray background
  - Increment button [▲]: 48dp x 24dp
  - Value display: 20sp SemiBold, centered
  - Decrement button [▼]: 48dp x 24dp
  - Unit: 12sp Regular, Secondary Gray

- **Input Validation:**
  - If value is impossible (e.g., BP > 300), show gentle error:
    - Message: "Please check this value" (12sp, Error Red)
    - Audio: Brief alert sound + voice prompt in local language
    - Button: "Re-enter" (Secondary button)

- **Navigation Buttons:**
  - [BACK]: Secondary, 48dp height
  - [NEXT: IMAGE CAPTURE]: Primary, 56dp height
  - Full-width layout with md gap

---

### Screen 4: Visual Capture (Step 3 of 3)

#### Layout
```
┌─────────────────────────────────────────┐
│  [◀ Back]  Step 3 of 3  [X Close]      │
├─────────────────────────────────────────┤
│                                         │
│  Capture wound, rash, or other visual  │  Instructions
│  symptoms. Frame within the guides.    │  (14sp, Secondary Gray)
│                                         │
│  ┌───────────────────────────────────┐ │
│  │        📷 CAMERA PREVIEW          │ │  Camera View (80% of screen)
│  │                                   │ │
│  │      ┌─────────────────────┐     │ │  Alignment Guides
│  │      │                     │     │ │
│  │      │   [Align Here]      │     │ │
│  │      │                     │     │ │
│  │      └─────────────────────┘     │ │
│  │                                   │ │
│  └───────────────────────────────────┘ │
│                                         │
│  [CANCEL]   [CAPTURE]                  │
│                                         │
└─────────────────────────────────────────┘
```

**Components:**
- **Camera Preview:**
  - Full-width, 80% of screen
  - Alignment overlay: Dashed rectangle with corner markers
  - Text inside guides: "Align Here" (14sp, Primary Blue, 50% opacity)
  - Corner radius: 12dp overlay

- **Capture Button:**
  - Primary button: 56dp height
  - Icon: Camera (24dp)
  - Text: "CAPTURE"
  - Tap feedback: Shutter animation + brief sound

- **Cancel Button:**
  - Secondary button: 48dp height
  - Positioned below preview

---

### Screen 5: AI Processing & XAI (Explainability)

#### Layout
```
┌─────────────────────────────────────────┐
│                                         │
│                                         │
│          🧠 (ANIMATED)                  │  Loading Animation
│      Thinking...                        │  (16sp, Secondary Gray)
│                                         │
│  Processing voice, vitals, and images  │  Helper Text
│                                         │
│                                         │
└─────────────────────────────────────────┘

[After processing - if image was submitted]

┌─────────────────────────────────────────┐
│                                         │
│    Original Image          Heatmap      │  Image + XAI Overlay
│  ┌─────────────────┐  ┌─────────────────┐│
│  │    [Photo]      │  │  [Photo +       ││
│  │                 │  │   Grad-CAM]     ││
│  └─────────────────┘  └─────────────────┘│
│                                         │
│  AI Focus Area: Highlighted in red      │  Explanation
│                                         │
│        [PROCEED TO RESULTS]             │  Action Button
│                                         │
└─────────────────────────────────────────┘
```

**Components:**
- **Loading State:**
  - Brain icon: 80dp, animated rotation + scale breathing effect
  - Text: "Thinking..." (16sp Regular, Secondary Gray)
  - Helper text: Reassuring message (14sp, Secondary Gray)

- **XAI Display (if image present):**
  - Two-column layout: Original | Heatmap
  - Image height: 240dp each
  - Heatmap overlay: Red/orange gradient for high-attention areas
  - Explanation: 14sp Regular text below, max 100 chars

---

### Screen 6: Triage & Action Output (Critical Screen)

#### Layout
```
┌─────────────────────────────────────────┐
│                                         │
│           🔴 EMERGENCY                  │  Triage Banner (30% of screen)
│    IMMEDIATE HOSPITAL REFERRAL          │
│                                         │
├─────────────────────────────────────────┤
│                                         │
│      🔊 [SPEAK OUT LOUD]                │  Audio Output Button
│                                         │
│  Recommended Actions:                   │  Suggested Actions
│  • Call 108 Ambulance immediately       │
│  • Do not delay treatment               │
│  • Keep patient warm and hydrated       │
│                                         │
├─────────────────────────────────────────┤
│                                         │
│      👍        👎                        │  Feedback Mechanism
│    Helpful   Not Helpful                │
│                                         │
│        [SAVE CASE & CLOSE]              │  Action Button
│                                         │
└─────────────────────────────────────────┘
```

**Components:**
- **Triage Banner (30% of screen):**
  - Background: Solid color based on triage level
    - RED: #D32F2F
    - ORANGE: #F57C00
    - GREEN: #388E3C
  - Text color: White
  - Icon: Large (48dp) relevant emoji or icon
  - Title: 32sp SemiBold (e.g., "EMERGENCY")
  - Subtitle: 18sp Regular (e.g., "IMMEDIATE HOSPITAL REFERRAL")
  - Animation: Subtle pulse in banner background for RED level

- **Speak-Out-Loud Button:**
  - Icon: Speaker (32dp)
  - Size: 56dp x 56dp
  - Background: Accent Teal (#00897B)
  - Tap action: Plays TTS audio in local language

- **Suggested Actions:**
  - Title: "Recommended Actions:" (14sp SemiBold)
  - Bullet points: 16sp Regular, High contrast
  - Max 3 actions
  - Generated from offline RAG system grounded in IMNCI protocols

- **Feedback Mechanism:**
  - Two icon buttons: Thumbs up and thumbs down (56dp each)
  - Icons: 32dp
  - Spacing: lg (24dp) between
  - Tap action: Sends feedback to local database for model improvement

- **Save Button:**
  - Primary button: 56dp height, full-width
  - Text: "SAVE CASE & CLOSE"

---

### Screen 7: SOAP Note Summary & Wrap-Up

#### Layout
```
┌─────────────────────────────────────────┐
│  [◀ Back]  Case Summary  [X Close]     │
├─────────────────────────────────────────┤
│                                         │
│  📋 SOAP NOTE                           │  Title (20sp SemiBold)
│                                         │
│  SUBJECTIVE:                            │  Section Header
│  Patient reports fever for 3 days,      │  (14sp Bold)
│  cough, weakness.                       │  (16sp Regular)
│                                         │
│  OBJECTIVE:                             │
│  BP: 120/80, HR: 78, Temp: 38.5°C,    │
│  SpO2: 98%                              │
│                                         │
│  ASSESSMENT:                            │
│  Possible respiratory infection with    │
│  elevated fever.                        │
│                                         │
│  PLAN:                                  │
│  1. Immediate hospital referral         │
│  2. Monitor vitals every 2 hours        │
│  3. Keep hydrated                       │
│                                         │
│  [SAVE CASE]                            │  Action Button
│                                         │
│  ✓ Saved safely on phone.               │  Confirmation Snackbar
│    Will send to doctor when internet    │  (appears after save)
│    is available.                        │
│                                         │
└─────────────────────────────────────────┘
```

**Components:**
- **SOAP Note Section:**
  - Title: 14sp SemiBold, Secondary Gray
  - Content: 16sp Regular, Text Primary
  - Background: Light Gray (#F5F5F5) for section
  - Padding: md
  - Corner radius: 8dp
  - Spacing: md between sections

- **Save Button:**
  - Primary button: 56dp height, full-width

- **Confirmation Snackbar:**
  - Appears at bottom after save
  - Duration: 4 seconds
  - Background: Success Green (#4CAF50)
  - Text: 14sp Regular, White
  - Message: *"✓ Saved safely on phone. Will send to doctor when internet is available."*

---

## Accessibility Specifications

### Font Scaling
- Minimum font size: 12sp
- Maximum recommended font size: 24sp
- Device accessibility settings should be respected
- Use `sp` (scale-independent pixels) throughout, not `dp`

### Touch Targets
- All interactive elements: Minimum 48dp x 48dp
- Buttons: 56dp height for primary actions
- Icon buttons: 48dp x 48dp minimum

### Color Contrast
- Foreground/background contrast ratio: Minimum 4.5:1 (WCAG AA)
- All text must pass contrast check tools

### Audio Cues
- Provide audio feedback for all critical actions
- Use distinct, non-jarring sounds
- Allow volume control via device settings

### Haptic Feedback
- Subtle vibration on button press (10ms)
- Stronger vibration for error states (20ms)

---

## Interaction Patterns

### Back Navigation
- Physical back button: Returns to previous screen
- Back button in header: Same behavior
- Swipe gesture: Supported for back navigation

### Error Handling
- Invalid vital: Shows gentle prompt with audio/visual feedback
- Network errors: Clear message with retry option
- Data loss prevention: Confirmation dialog before destructive actions

### Loading States
- Skeleton screens: Show placeholder content structure
- Progress indicators: Linear progress for multi-step forms
- Animation: Keep animations under 500ms for responsiveness

### Confirmation Dialogs
- Title: 16sp SemiBold
- Message: 14sp Regular
- Primary button: 48dp, full-width
- Secondary button: 48dp, full-width
- Always include "Cancel" option

---

## Voice & Audio Integration

### Vosk ASR Integration
- **Languages Supported:** Hindi, Marathi (expandable)
- **Recognition Feedback:** Real-time waveform visualization
- **Error Handling:** Prompt user to speak louder or repeat
- **Session Duration:** Up to 30 seconds per recording

### Text-to-Speech (TTS)
- **Engine:** Native Android TTS or offline alternative
- **Languages:** Match ASR languages
- **Playback Control:** Play, pause, speed control (0.75x → 1.5x)
- **All medical advice must be read aloud for accessibility**

---

## Testing & Validation Checklist

- [ ] All buttons are 48dp+ in size
- [ ] All text contrasts meet WCAG AA standards
- [ ] Screens tested on devices with 4.7" to 6.5" displays
- [ ] Tested with device accessibility settings enabled
- [ ] Voice input tested in noisy environments
- [ ] All audio prompts tested with various TTS speeds
- [ ] Linear navigation flow verified (no dead ends)
- [ ] Back button behavior consistent across all screens
- [ ] Offline functionality verified (no cloud API calls during triage)
- [ ] Data persistence tested across app restarts
