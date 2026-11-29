# PayLater - Buy Now Pay Later & Savings Goals Mobile App

[![Platform: Android](https://img.shields.io/badge/Platform-Android-green.svg)](https://flutter.dev)
[![Framework: Flutter](https://img.shields.io/badge/Framework-Flutter%203.x-blue.svg)](https://flutter.dev)
[![Architecture: Clean Architecture](https://img.shields.io/badge/Architecture-Clean%20%2B%20State%20Notifier-purple.svg)]()
[![Offline First](https://img.shields.io/badge/Mode-100%25%20Offline%20First-success.svg)]()

> Designed and built strictly adhering to the **PayLater Product Requirements Document (PRD v1.0)**.

---

## 🎨 Brand Identity & Logo Design

### Logo Concept & Rationale
The **PayLater** identity was engineered specifically for a modern, high-trust fintech and personal savings platform:
- **Primary Brand Color**: Vibrant Royal Purple (`#6C2BD9` / `#7C3AED`) representing financial empowerment, modern digital payments, and luxury rewards, paired with electric violet (`#A855F7`) and midnight violet (`#4C1D95`).
- **Surface & Backgrounds**: Pure White (`#FFFFFF`) in light mode and deep Slate (`#0F172A`) in dark mode with high-contrast typography (`#0F172A` / `#F8FAFC`).
- **Logo Symbolism**:
  1. **The Dynamic 'P' Mark**: The vertical spine symbolizes stability, ledger security, and trust.
  2. **Split Repayment Loops**: Curving ribbons represent fluid time progression and flexible installment payments (Pay in 4).
  3. **Milestone Accent Badges**: Cyan (`#38BDF8`), Mint (`#34D399`), and Gold (`#FBBF24`) dots along the arc represent the milestone achievements for savings goals (25%, 50%, 75%, 100%) and split payments.

### Generated Logo Assets
Located in [`assets/icons/`](file:///c:/Users/Sahil/Downloads/paylater/assets/icons/):
- **`app_icon_512.png`**: Master 512×512 HD Android Play Store launcher icon
- **`app_icon_192.png`**: 192×192 mobile launcher icon
- **`favicon.png`**: 64×64 browser & taskbar icon
- **`app_icon.svg`**: Scalable vector squircle icon with gradient ribbon geometry
- **`app_logo_horizontal.svg`**: Master horizontal brand logo for light mode
- **`app_logo_white.svg`**: Master horizontal brand logo for dark mode & splash screens

---

## 📱 Features & PRD Coverage

| PRD Section | Module | Capabilities Implemented |
|---|---|---|
| **Sec 6** | **Payment Options Engine** | **Pay in 4** (25% down, 3 bi-weekly splits @ 0% APR), **Pay in 30 Days** (0% APR), **Monthly Installments** (3-36 months amortized EMI), and **Pay in Full (Pay Now)**. |
| **Sec 7** | **Savings Goals** | Dubai Trip (₹1.5L), Swiss Vacation (₹2.5L), Thailand Getaway (₹80k), New Car (₹5L), Superbike (₹1.2L). Milestones at 25%, 50%, 75%, 100%. Manual & recurring ledger deposits. |
| **Sec 9.1** | **Splash Screen** | 1.5s brand intro, auto-session validation, routing to Home. |
| **Sec 9.3** | **Home Screen** | Persistent search bar, Purchasing Power limit card with mask/unmask toggle, Cashback rewards badge, Virtual Card widget, Stores for you carousel, Goals tracker. |
| **Sec 9.3.3** | **Virtual PayLater Card** | Masked 16-digit card number, Reveal with 4-digit PIN (`1234`), 1-tap Freeze/Unfreeze toggle, Copy card number. |
| **Sec 9.4** | **Payments Tab** | Status filtering (All, Active, Upcoming, Overdue, Paid), full installment schedule timelines, Pay Early with 0 fees, Resell a Product, Refunds & returns. |
| **Sec 9.5** | **Digital Wallet** | Virtual card management, Loyalty cards with barcode viewer & delete, Stored Gift Cards with redeem codes, Camera QR scanner simulation. |
| **Sec 9.6** | **AI Assistant** | Natural finance chatbot with quick-action prompt chips, on-device FAQ matcher, repayment dates, limit inquiries, and local history management. |
| **Sec 9.7** | **More & Settings** | Profile info, Travel eSIM data plans (Dubai, Switzerland, Thailand), Mobile recharge plans (Jio 5G, Airtel 5G), Insights & spending analytics, Light/Dark mode toggle, Autopay toggle. |

---

## 🏗️ Project Architecture

```
paylater/
├── assets/
│   ├── data/                 # Bundled JSON Catalogs (Stores, Products, Gift Cards, FAQs)
│   ├── icons/                # PNG & SVG Brand Logos & Icons
│   └── images/               # App Banners & Graphics
├── lib/
│   ├── main.dart             # App Entry Point & InheritedWidget State Scope
│   ├── core/
│   │   ├── constants/        # AppColors, AppConstants
│   │   ├── theme/            # Material 3 Light & Dark Themes
│   │   └── utils/            # CurrencyFormatter (INR), AppDateUtils
│   ├── data/
│   │   ├── models/           # User, Store, Product, Purchase, Installment, SavingsGoal
│   │   └── repositories/     # MockDatabase, Seed Data
│   ├── logic/
│   │   ├── payment_engine.dart      # BNPL rules, Pay in 4, Pay in 30, EMI calculator
│   │   ├── savings_engine.dart      # Savings presets & milestone triggers
│   │   ├── ai_assistant_engine.dart # Intelligent on-device financial assistant
│   │   └── app_state.dart           # Reactive State Manager
│   └── presentation/
│       ├── main_scaffold.dart       # 5-Tab persistent navigation bar
│       ├── screens/                 # Splash, Home, Payments, Wallet, AI, More
│       └── widgets/                 # PayLater Card, Stores Carousel, Goals Cards
├── web/                      # Interactive Web Emulator (Run with any browser)
│   ├── index.html
│   ├── styles.css
│   └── app.js
├── test/
│   └── payment_engine_test.dart     # Dart unit test specifications
├── test_suite.py             # Automated test runner (100% Passing)
├── generate_icons.py         # Pure-Python HD icon generator
└── pubspec.yaml              # Flutter dependencies and assets
```

---

## 🚀 How to Run

### 1. Interactive Web Emulator (Instant Preview)
You can immediately experience and interact with the live PayLater app inside your browser:
```bash
# In the project directory:
python -m http.server 8080
```
Then open: **`http://localhost:8080/web/`** in your browser.
- **PIN for demo**: `1234`
- Test shopping at Amazon, Flipkart, Zomato, Swiggy, or Airbnb
- Test Pay in 4, Pay in 30, and Monthly EMI
- Reveal Virtual Card details or Freeze/Unfreeze
- Chat with the AI Assistant
- Create and fund savings goals
- Toggle Light & Dark themes

### 2. Flutter Mobile Build (Android)
When Flutter SDK is installed on your machine:
```bash
# Install packages
flutter pub get

# Run tests
flutter test

# Run on Android device or emulator
flutter run
```
