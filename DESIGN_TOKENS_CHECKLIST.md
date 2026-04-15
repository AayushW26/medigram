# MediGram: Design Tokens & Developer Checklist

## Complete Design Tokens Reference

### Color Tokens (SCSS/Dart Format)

```dart
// ============================================
// PRIMARY BRAND COLORS
// ============================================
$color-primary-blue:      #1976D2;  // RGB(25, 118, 210)
$color-accent-teal:       #00897B;  // RGB(0, 137, 123)

// ============================================
// TRIAGE COLORS (ALWAYS use these for triage output)
// ============================================
$color-triage-emergency:  #D32F2F;  // Emergency Red - RGB(211, 47, 47)
$color-triage-urgent:     #F57C00;  // Urgent Orange - RGB(245, 124, 0)
$color-triage-normal:     #388E3C;  // Normal Green - RGB(56, 142, 60)

// ============================================
// SEMANTIC COLORS
// ============================================
$color-success:           #4CAF50;  // Success Green
$color-warning:           #FF9800;  // Warning Orange
$color-error:             #F44336;  // Error Red
$color-info:              #2196F3;  // Info Blue

// ============================================
// NEUTRAL/GRAYSCALE
// ============================================
$color-text-primary:      #212121;  // Primary Text (87% opacity black)
$color-text-secondary:    #757575;  // Secondary Text (54% opacity black)
$color-text-disabled:     #BDBDBD;  // Disabled Text (38% opacity black)
$color-border:            #BDBDBD;  // Borders and dividers
$color-bg-light:          #F5F5F5;  // Light backgrounds
$color-bg-lighter:        #FAFAFA;  // Lighter backgrounds
$color-white:             #FFFFFF;  // Pure white

// ============================================
// OVERLAY & TRANSPARENCY
// ============================================
$color-overlay-dark:      rgba(0, 0, 0, 0.5);    // Dark overlay for modals
$color-overlay-light:     rgba(0, 0, 0, 0.12);   // Light overlay for surfaces
$color-ripple:            rgba(0, 0, 0, 0.12);   // Ripple effect
```

---

## Spacing System (8dp Base Unit)

```dart
// ============================================
// SPACING TOKENS (All multiples of 8dp)
// ============================================
$space-xs:                4dp;   // Half unit (micro-spacing)
$space-sm:                8dp;   // 1 unit (tight spacing)
$space-md:                16dp;  // 2 units (comfortable spacing)
$space-lg:                24dp;  // 3 units (relaxed spacing)
$space-xl:                32dp;  // 4 units (loose spacing)
$space-2xl:               48dp;  // 6 units (very loose spacing)

// ============================================
// COMMON SPACING PATTERNS
// ============================================
$padding-button-horizontal:   24dp;
$padding-button-vertical:     16dp;
$padding-card:                16dp;
$padding-screen:              16dp;
$margin-section:              24dp;
$gap-button-row:              16dp;
$gap-form-input:              16dp;
```

---

## Typography Tokens

```dart
// ============================================
// FONT FAMILIES
// ============================================
$font-family-primary:  'Roboto', sans-serif;  // Default
$font-family-mono:     'Roboto Mono', monospace;  // For technical text

// ============================================
// FONT SIZES & SCALES
// Always use 'sp' (scale-independent pixels) NOT 'dp'
// ============================================
$font-size-xs:        12sp;  // Caption/helper text
$font-size-sm:        14sp;  // Small text, labels
$font-size-base:      16sp;  // Body text (default)
$font-size-lg:        18sp;  // Button labels
$font-size-xl:        20sp;  // Section headers
$font-size-2xl:       24sp;  // Screen titles
$font-size-3xl:       32sp;  // Emergency banner title

// ============================================
// FONT WEIGHTS
// ============================================
$font-weight-light:   300;  // Rarely used
$font-weight-regular: 400;  // Default for body text
$font-weight-medium:  500;  // Not typically used in this design
$font-weight-semibold: 600;  // Button labels, headings
$font-weight-bold:    700;  // Screen titles, emphasis

// ============================================
// LINE HEIGHTS (for vertical rhythm)
// ============================================
$line-height-xs:    12sp;  // 12sp font, 12sp height (1.0x)
$line-height-sm:    16sp;  // 14sp font, 16sp height (1.14x)
$line-height-base:  24sp;  // 16sp font, 24sp height (1.5x)
$line-height-lg:    28sp;  // 18sp font, 28sp height (1.56x)
$line-height-xl:    32sp;  // 24sp font, 32sp height (1.33x)

// ============================================
// TEXT STYLES (PRE-COMPOSED)
// ============================================
TEXT STYLE: Screen Title
  Font Size:   24sp
  Font Weight: Bold (700)
  Line Height: 32sp
  Color:       Brand Blue (#1976D2)
  Letter Spacing: 0

TEXT STYLE: Body Text
  Font Size:   16sp
  Font Weight: Regular (400)
  Line Height: 24sp
  Color:       Text Primary (#212121)
  Letter Spacing: 0.5sp

TEXT STYLE: Button Label
  Font Size:   18sp
  Font Weight: SemiBold (600)
  Line Height: 24sp
  Color:       White (on colored backgrounds)
  Letter Spacing: 0.5sp

TEXT STYLE: Caption/Helper
  Font Size:   12sp
  Font Weight: Regular (400)
  Line Height: 16sp
  Color:       Text Secondary (#757575)
  Letter Spacing: 0.4sp

TEXT STYLE: Form Label
  Font Size:   14sp
  Font Weight: Regular (400)
  Line Height: 20sp
  Color:       Text Secondary (#757575)
  Letter Spacing: 0.25sp
```

---

## Component Tokens

### Button Sizes & Spacing

```dart
// ============================================
// PRIMARY BUTTON (Primary CTAs)
// ============================================
Height:             56dp
Padding Horizontal: 24dp
Padding Vertical:   16dp
Corner Radius:      8dp
Font Size:          18sp
Font Weight:        SemiBold (600)
Background:         Brand Blue (#1976D2)
Text Color:         White (#FFFFFF)
State - Pressed:    Darken background 10% + ripple
State - Disabled:   Opacity 50%

// ============================================
// SECONDARY BUTTON (Less critical actions)
// ============================================
Height:             48dp
Padding Horizontal: 24dp
Padding Vertical:   12dp
Corner Radius:      8dp
Border:             2dp solid Brand Blue (#1976D2)
Font Size:          16sp
Font Weight:        SemiBold (600)
Background:         Light Gray (#F5F5F5)
Text Color:         Brand Blue (#1976D2)
State - Pressed:    Background darkens to #EEEEEE + ripple
State - Disabled:   Opacity 50%

// ============================================
// ICON BUTTON (Flexible size)
// ============================================
Min Size:           48dp x 48dp
Background:         Transparent or Light Gray (#F5F5F5)
Icon Size:          24dp to 32dp (centered)
Ripple Effect:      Yes, subtle animation
No text label (unless specified)
```

### Input Component Tokens

```dart
// ============================================
// TEXT INPUT FIELD
// ============================================
Height:             48dp
Padding Horizontal: 12dp
Padding Vertical:   8dp
Border:             1dp solid Light Gray (#BDBDBD)
Corner Radius:      8dp
Font Size:          16sp
Font Weight:        Regular (400)
Background:         White (#FFFFFF)
Text Color:         Text Primary (#212121)

State - Focused:
  Border Color:     Brand Blue (#1976D2)
  Border Width:     2dp
  Shadow:           0 2px 8px rgba(0, 0, 0, 0.12)

State - Error:
  Border Color:     Error Red (#F44336)
  Error Text:       12sp Regular, Error Red

// ============================================
// NUMERIC STEPPER (for vitals entry)
// ============================================
Container Height:      48dp
Container Background:  Light Gray (#F5F5F5)
Container Border:      1dp solid Border Color (#BDBDBD)
Container Radius:      8dp

Increment Button [▲]:
  Width:             48dp
  Height:            24dp
  Background:        White (#FFFFFF)
  Icon Size:         16dp
  Icon Color:        Text Primary (#212121)

Value Display:
  Font Size:         20sp
  Font Weight:       SemiBold (600)
  Color:             Text Primary (#212121)
  Width:             Auto (center)

Decrement Button [▼]:
  Width:             48dp
  Height:            24dp
  Background:        White (#FFFFFF)
  Icon Size:         16dp
  Icon Color:        Text Primary (#212121)

Unit Label:
  Font Size:         12sp
  Font Weight:       Regular (400)
  Color:             Text Secondary (#757575)
  Align:             Right
```

---

## Animation & Motion Tokens

```dart
// ============================================
// ANIMATION TIMING
// ============================================
$duration-micro:      100ms;  // Very quick feedback
$duration-short:      200ms;  // Standard transitions
$duration-medium:     300ms;  // Noticeable but not slow
$duration-long:       500ms;  // Extended interactions
$duration-xl:         1000ms; // Extended feedback (1s+)

// ============================================
// EASING FUNCTIONS
// ============================================
$easing-linear:       cubic-bezier(0.0, 0.0, 1.0, 1.0);
$easing-ease-in:      cubic-bezier(0.4, 0.0, 1.0, 1.0);
$easing-ease-out:     cubic-bezier(0.0, 0.0, 0.2, 1.0);
$easing-ease-in-out:  cubic-bezier(0.4, 0.0, 0.2, 1.0);

// ============================================
// COMMON ANIMATION PATTERNS
// ============================================
PULSE ANIMATION (for microphone icon):
  Duration:  1500ms (1.5s cycle)
  Direction: Scale 1.0 → 1.2 → 1.0
  Easing:    ease-in-out
  Repeat:    Infinite

LOADING ANIMATION (brain icon):
  Duration:  2000ms (2s cycle)
  Direction: Rotate 0° → 360°
  Opacity:   Optional breathing effect (0.7 → 1.0)
  Easing:    linear
  Repeat:    Infinite

TRIAGE BANNER PULSE (RED level only):
  Duration:  1000ms (1s cycle)
  Direction: Opacity 1.0 → 0.8 → 1.0
  Easing:    ease-in-out
  Repeat:    Infinite

BUTTON PRESS FEEDBACK:
  Tap animation:  Scale 1.0 → 0.98
  Duration:       100ms
  Ripple effect:  Expand from tap point over 300ms
  Easing:         ease-out

WAVEFORM ANIMATION (audio visualization):
  Duration:  100ms per update cycle
  Direction: Height changes per audio amplitude
  Type:      Real-time (not pre-composed)
  Update:    Sample every 100ms from audio stream
```

---

## Layout & Grid System

```
// ============================================
// SCREEN LAYOUT (Mobile-First)
// ============================================
Screen Width:          360dp (base), scales to 412dp, 480dp+
Safe Area Padding:     16dp horizontal
Safe Area Padding:     8dp top (status bar)
Safe Area Padding:     24dp bottom (navigation bar)

// ============================================
// COLUMN SYSTEM (4-column grid)
// ============================================
Total Width:     360dp - 32dp (padding) = 328dp
4 columns:       82dp each width
Gutter between:  8dp (half of md spacing)

Usage:
  Full width:    4 columns (328dp)
  Half width:    2 columns (164dp + 8dp gutter + 2 columns)
  Single button: Full width with padding

// ============================================
// COMMON LAYOUT PATTERNS
// ============================================
FULL-WIDTH BUTTON:
  Width:  Screen width - 32dp padding
  Height: 56dp (primary) or 48dp (secondary)

TWO-COLUMN BUTTON ROW:
  Width per button:    (Screen width - 32dp - 16dp gutter) / 2
  Height:              48dp each
  Gap:                 16dp
  Used for:            [Back] [Next] style layouts

THREE-ITEM ROW:
  Item width:          (Available width - gaps) / 3
  Gap between items:   8dp or 16dp
  Total gaps:          16dp or 32dp
  Used for:            Feedback buttons or status indicators
```

---

## Accessibility Specifications

```dart
// ============================================
// CONTRAST RATIOS (WCAG Compliance)
// ============================================
Text Contrast Minimum:        4.5:1 (AA standard)
Large Text (18sp+) Minimum:   3:1 (AA standard)
Component Contrast Minimum:   3:1

// Verify these color combinations:
✓ Brand Blue (#1976D2) on White:     ~7:1 (PASS)
✓ Brand Blue (#1976D2) on Light Gray: ~5:1 (PASS)
✓ Text Primary (#212121) on White:   ~18:1 (PASS)
✓ Text Secondary (#757575) on White:  ~4.5:1 (PASS - borderline)
✗ Text Secondary (#757575) on Light Gray: ~2.1:1 (FAIL - adjust if used as body)

// ============================================
// MINIMUM TOUCH TARGETS
// ============================================
All interactive elements:  48dp x 48dp (minimum)
Buttons:                   56dp height (preferred) or 48dp (minimum)
Icon buttons:              48dp x 48dp (square)
List items:                48dp minimum height
Checkboxes/Radio:          48dp touch target (24dp icon)

// ============================================
// FONT ACCESSIBILITY
// ============================================
Minimum font size:          12sp
Recommended base size:      16sp
Minimum line height:        1.5x font size
Avoid all-caps except:      Emergency triage banner
Support device settings:    Respect system text size scaling (sp, not dp)

// ============================================
// COLOR ACCESSIBILITY
// ============================================
Never use color alone to convey meaning
  ✓ Use color + icon + text (e.g., 🔴 RED EMERGENCY)
  ✓ Use color + pattern/border
  ✗ Use color only (fails for colorblind users)

Avoid problematic color combinations:
  ✗ Red/Green alone (red-green colorblindness)
  ✗ Blue/Yellow alone (blue-yellow colorblindness)
  ✓ Red + Symbol (✓ for green, ✗ for red)
  ✓ Blue + Pattern (solid, striped, dotted)

Icons and symbols must meet 3:1 contrast ratio
```

---

## Component Implementation Checklist

### Before Building Any Component:

- [ ] Read the corresponding section in `UI_UX_DESIGN.md`
- [ ] Review applicable design tokens above
- [ ] Check accessibility requirements
- [ ] Verify animations don't exceed 500ms (unless intentional)
- [ ] Confirm touch targets are 48dp minimum
- [ ] Test contrast ratios

### During Component Development:

- [ ] Use token values (never hardcode colors/sizes)
- [ ] Implement all states (normal, hover, active, disabled, error)
- [ ] Add ripple/feedback effects on tap (100ms animation)
- [ ] Support device accessibility settings (use `sp` for font sizes)
- [ ] Placeholder error handling with user-friendly messages
- [ ] Test on devices with text scaling (1.3x, 1.5x, 1.8x)

### Before Component Submission:

- [ ] Run accessibility testing (contrast, touch targets)
- [ ] Test on 4.7" and 6.5" screen sizes
- [ ] Verify animations are smooth (60fps)
- [ ] Test with device accessibility services enabled
- [ ] Verify all interactive elements are keyboard-accessible
- [ ] Screen reader testing (TalkBack on Android)
- [ ] Test with voice input in noisy environments (for voice-enabled components)

---

## Localization Checklist

All text must support:
- [ ] English (en)
- [ ] Hindi (hi)
- [ ] Marathi (mr)

**Text Expansion Factor:** 30% (Hindi/Marathi typically 30% longer than English)

Example:
```
English: "New Patient Checkup" (20 chars)
Hindi: "नया रोगी जांच" (28 chars, 1.4x longer)
Marathi: "नवीन रोगी तपासणी" (32 chars, 1.6x longer)

Button width must accommodate longest text + padding.
Use flexible widths or test all languages before shipping.
```

---

## Performance Targets

```
App Launch Time:           < 2 seconds
Screen Transition:         200-300ms (smooth)
Voice Recognition:         Real-time (< 500ms latency)
AI Inference (Vision):     < 2 seconds
AI Inference (Triage):     < 500ms
Triage Output display:     Immediate (no lag)
Data Sync (if online):     < 5 seconds for small payload
Database Query (local):    < 100ms
Animations:                60 FPS (16.6ms per frame)
```

---

## Testing Scenarios

### Voice Component Testing
- [ ] Test in quiet environment
- [ ] Test in noisy environment (rural setting, traffic)
- [ ] Test with various accents (North, South, East, West India)
- [ ] Test with regional languages (Hindi variants, Marathi dialects)
- [ ] Test with whisper/soft speech
- [ ] Test with loud speech

### Vitals Entry Testing
- [ ] Enter impossible values (e.g., BP 500/200)
- [ ] Verify error prompt in local language
- [ ] Verify audio alert plays
- [ ] Test rapid stepper changes
- [ ] Test stepper on slow devices

### Camera Testing
- [ ] Test in bright sunlight (outdoor setting)
- [ ] Test in low light (indoors, evening)
- [ ] Test with different phone cameras
- [ ] Verify alignment guides are visible in all lighting
- [ ] Test image capture speed

### Device Testing
- [ ] Samsung Galaxy A series (popular in rural areas)
- [ ] Redmi series (budget models common in India)
- [ ] OnePlus budget models
- [ ] Screen sizes: 5.0" to 6.7"
- [ ] Android versions: 10 through 14

---

## QA Sign-Off Template

Before marking component as "Ready for Integration":

```
Component Name: _______________________
Developer: ____________  Date: _________
Reviewer: ____________   Date: _________

Design Compliance:
  ☐ All spacing uses design tokens (no hardcoded values)
  ☐ All colors use color tokens
  ☐ Typography matches design spec
  ☐ All interactive elements 48dp+ in size
  ☐ Animations smooth and under 500ms duration

Accessibility:
  ☐ Text: 4.5:1 minimum contrast ratio verified
  ☐ Touch targets: 48dp x 48dp minimum confirmed
  ☐ Supports device text scaling (sp units used)
  ☐ Tested with TalkBack or screen reader
  ☐ Keyboard navigation supported

Testing:
  ☐ Tested on 2+ android devices
  ☐ Tested on screen sizes (5.0" and 6.5"+)
  ☐ All states tested (normal, disabled, error, loading)
  ☐ Edge cases handled gracefully
  ☐ Performance meets targets

Localization:
  ☐ Tested with English, Hindi, Marathi text
  ☐ Text expansion accounted for
  ☐ Right-to-left layout tested (if applicable)

Documentation:
  ☐ Component documented in README or docs/
  ☐ Props/parameters clearly documented
  ☐ Usage examples provided

Ready for Integration: ☐ YES  ☐ NO

Notes:
_____________________________________
_____________________________________
```

