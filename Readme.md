<div align="center">

<img src="assets/img/logo.svg" alt="Go Public Logo" width="120" height="120" />

# Go Public — الإعلان بذكاء

### Multi-Channel Advertising Management Platform

**A production-ready Flutter application for booking and managing advertising campaigns across TV, Radio, Outdoor, Indoor, and Digital channels — powered by a scalable BLoC architecture.**

---

[![Flutter](https://img.shields.io/badge/Flutter-2.x-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-≥2.15.1-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![flutter_bloc](https://img.shields.io/badge/flutter__bloc-8.0.1-13B9FD?style=for-the-badge)](https://bloclibrary.dev)
[![Android](https://img.shields.io/badge/Android-AndroidX-3DDC84?style=for-the-badge&logo=android&logoColor=white)](https://developer.android.com)
[![iOS](https://img.shields.io/badge/iOS-✓-000000?style=for-the-badge&logo=apple&logoColor=white)](https://developer.apple.com)
[![PRs Welcome](https://img.shields.io/badge/PRs-Welcome-brightgreen?style=for-the-badge)](CONTRIBUTING.md)

<br/>

> *"Go Public transforms how businesses place ads — from TV spots to outdoor billboards — all in one seamless, wizard-driven mobile experience."*

</div>

---

## 📋 Table of Contents

- [✨ Overview](#-overview)
- [📱 Screenshots](#-screenshots)
- [🎯 Features](#-features)
- [🏗️ Architecture](#️-architecture)
- [📂 Project Structure](#-project-structure)
- [🚀 Getting Started](#-getting-started)
- [📦 Dependencies](#-dependencies)
- [🌐 Localization](#-localization)
- [🔐 Authentication Flow](#-authentication-flow)
- [📺 Ad Channel Wizards](#-ad-channel-wizards)
- [🧩 BLoC State Management](#-bloc-state-management)
- [🛠️ Build & Release](#️-build--release)
- [🤝 Contributing](#-contributing)

---

## ✨ Overview

**Go Public** (`gopublic`) is a comprehensive mobile advertising management platform that empowers businesses to plan, book, and track campaigns across every major channel — all from a single, intuitive Flutter application.

The app is architected around the **BLoC pattern** (`flutter_bloc ^8.0.1`) for predictable, testable, and scalable state management. Every screen, form, and wizard is driven by a dedicated BLoC with strict separation between events, states, and business logic.

---

## 📱 Screenshots

### 🔐 Authentication

<p align="center">
  <img src="assets/screenshots/auth-login.jpg" width="220" alt="Login screen" />
  <img src="assets/screenshots/auth-register.jpg" width="220" alt="Register screen" />
</p>

### 🏠 Home & Discovery

<p align="center">
  <img src="assets/screenshots/home-main.jpg" width="220" alt="Home screen" />
  <img src="assets/screenshots/drawer.jpg" width="220" alt="Navigation drawer" />
  <img src="assets/screenshots/notifications.jpg" width="220" alt="Notifications screen" />
</p>

### 🛒 Cart, Orders & Profile

<p align="center">
  <img src="assets/screenshots/cart.jpg" width="220" alt="Cart screen" />
  <img src="assets/screenshots/orders-current.jpg" width="220" alt="Current orders" />
  <img src="assets/screenshots/orders-history.jpg" width="220" alt="Previous orders" />
  <img src="assets/screenshots/profile.jpg" width="220" alt="Profile screen" />
</p>

### 📅 Campaigns & Settings

<p align="center">
  <img src="assets/screenshots/campaigns-calendar.jpg" width="220" alt="Campaign calendar" />
  <img src="assets/screenshots/settings.jpg" width="220" alt="Settings screen" />
</p>

---

## 🎯 Features

### 🔐 Authentication & Onboarding

| Feature | Description | Status |
|---|---|---|
| Phone-based Sign In | Login via phone number + password | ✅ |
| Registration | Full-form with name, email, phone, password — validated via `formz` | ✅ |
| OTP Verification | Code-based account verification | ✅ |
| Forgot Password | Phone-based recovery initiation | ✅ |
| Reset Password | Secure new password submission | ✅ |
| Session Persistence | Auto-login via `shared_preferences ^2.0.12` | ✅ |

### 📢 Advertising Channels

| Channel | Sub-Types |
|---|---|
| 📺 **TV** | Ad Tape · Hosting · Narrations · Outdoor Streaming · Show · Sponsorship |
| 📻 **Radio** | Quick News · Recording · Sponsorship · Hosting · Narrations · Outdoor Streaming · TV Programs |
| 🏙️ **Outdoor** | Grid Multi-Panel Wizard · Single-Panel Wizard with date scheduling |
| 🏢 **Indoor** | Campaign Places & Items selection |
| 📱 **Digital** | Facebook · Instagram · Web (e-Marketing) · SMS Packages |

### 🛒 Commerce & Orders

- Shopping cart supporting items from all ad channels simultaneously
- Multiple payment methods: Cash / Bill
- Order history split into current and archived orders
- Granular order detail views per channel type

### 🎨 UI/UX Highlights

- Custom **AwanZaman** Arabic font family — 9 weight variants (100–900)
- RTL-first Arabic + LTR English full localization via `flutter_intl`
- Banner & category carousels (`carousel_slider ^4.0.0`)
- Full SVG icon system (`flutter_svg ^1.0.3`)
- Campaign date picker (`table_calendar ^3.0.3`)
- Cached network images (`cached_network_image ^3.2.0`)
- Toast feedback (`fluttertoast ^8.0.8`)
- Toggle switches (`flutter_switch ^0.3.2`)
- Custom stepper widget for wizard navigation
- Province & area location filtering

---

## 🏗️ Architecture

Go Public follows **Clean Architecture** principles with **BLoC** as the exclusive state management layer. There is no global mutable state — every piece of UI reactivity is driven by a BLoC stream.

### Layer Diagram

```mermaid
graph TD
    subgraph Presentation["🖥️ Presentation Layer"]
        S[Screens & Widgets]
        E[BLoC Events]
        ST[BLoC States]
    end

    subgraph BusinessLogic["⚙️ Business Logic Layer"]
        B[Feature BLoCs]
        AUTH[AuthenticationBloc]
    end

    subgraph Data["📦 Data Layer"]
        R[Repositories]
        M[Formz Models]
    end

    subgraph Infrastructure["🔧 Infrastructure Layer"]
        SP[SharedPreferences]
        HTTP[HTTP / REST API]
        CFG[GlobalConfiguration]
        ASSETS[Assets / SVG / Fonts]
    end

    S -->|dispatches| E
    E --> B
    B -->|emits| ST
    ST --> S
    B --> R
    AUTH --> B
    R --> SP
    R --> HTTP
    CFG --> HTTP
```

### Feature BLoC File Pattern

Every feature follows this strict layout:

```
feature_name/
├── bloc/
│   ├── feature_bloc.dart       ← business logic & event handlers
│   ├── feature_event.dart      ← immutable input events
│   └── feature_state.dart      ← immutable output states
├── widgets/
│   ├── feature_screen.dart     ← root screen widget
│   ├── sub_widget.dart         ← atomic UI components
│   └── widgets.dart            ← barrel export
└── feature.dart                ← public-facing barrel export
```

### BLoC Catalogue

| BLoC | Location | Responsibility |
|---|---|---|
| `AuthenticationBloc` | `src/authentication/bloc/` | Global auth state — session in/out |
| `SplashScreenBloc` | `view/splash_screen/bloc/` | App init & routing decision |
| `SignInBloc` | `view/auth_screens/sign_in/bloc/` | Login form validation & API call |
| `SignInPasswordVisibilityBloc` | `view/auth_screens/sign_in/bloc/` | Password reveal toggle |
| `RegisterBloc` | `view/auth_screens/register/bloc/` | Multi-field registration |
| `RegisterPasswordVisibilityBloc` | `view/auth_screens/register/bloc/` | Password visibility |
| `RegisterConfirmPasswordVisibilityBloc` | `view/auth_screens/register/bloc/` | Confirm password visibility |
| `VerificationBloc` | `view/auth_screens/verification/bloc/` | OTP submission & validation |
| `ForgetPasswordBloc` | `view/auth_screens/forget_password/bloc/` | Recovery initiation |
| `ResetPasswordBloc` | `view/auth_screens/reset_password/bloc/` | Password reset submission |
| `ResetPasswordVisibilityBloc` | `view/auth_screens/reset_password/bloc/` | New password visibility |
| `HomePageBloc` | `view/home_page/bloc/` | Bottom nav tab management |
| `MainScreenBloc` | `view/home_page/main_screen/bloc/` | Home feed — banners, categories, offers |
| `CartScreenBloc` | `view/home_page/cart_screen/bloc/` | Cart item management & checkout |
| `OrdersScreenBloc` | `view/home_page/orders_screen/bloc/` | Orders list & filtering |
| `MyProfileScreenBloc` | `view/home_page/my_profile_screen/bloc/` | Profile editing |
| `IndoorWizardBloc` | `view/indoor_wizard/bloc/` | Indoor campaign wizard flow |
| `GridOutdoorWizardBloc` | `view/outdoor_wizard/grid_outdoor_wizard/bloc/` | Grid billboard wizard |
| `OneAdOutdoorWizardBloc` | `view/outdoor_wizard/one_ad_outdoor_wizard/bloc/` | Single billboard wizard |
| `SettingsBloc` | `view/drawer_screens/settings_screen/bloc/` | Language & app settings |

---

## 📂 Project Structure

```
gopublic/
├── lib/
│   ├── main.dart                        # Entry point — initializes GlobalConfiguration
│   ├── my_app.dart                      # MaterialApp + global BlocProviders + localization
│   ├── app_router.dart                  # Named route definitions
│   ├── my_bloc_observer.dart            # Global BLoC transition logger
│   ├── theme/
│   │   └── theme.dart                   # AppTheme — colors, typography, AwanZaman font
│   ├── generated/                       # ⚠️ Auto-generated by flutter_intl — do not edit
│   │   ├── l10n.dart
│   │   └── intl/
│   │       ├── messages_all.dart
│   │       ├── messages_ar.dart
│   │       └── messages_en.dart
│   ├── l10n/                            # Localization source files (edit these)
│   │   ├── intl_ar.arb
│   │   └── intl_en.arb
│   └── src/
│       ├── authentication/              # Global AuthenticationBloc
│       ├── blocs/blocs.dart             # BLoC barrel export
│       ├── models/                      # Formz validated field models
│       │   ├── email.dart
│       │   ├── name.dart
│       │   ├── password.dart
│       │   ├── confirm_password.dart
│       │   └── phone_number.dart
│       ├── repositories/               # Data access abstractions
│       │   └── preferences_repository.dart
│       ├── utils/                       # App-wide utilities
│       │   ├── constant.dart
│       │   ├── custom_trace.dart
│       │   ├── device_config.dart
│       │   └── helper.dart
│       └── view/
│           ├── auth_screens/           # sign_in / register / verification
│           │                           # forget_password / reset_password
│           ├── splash_screen/
│           ├── home_page/
│           │   ├── main_screen/        # Banners · categories · offers feed
│           │   ├── cart_screen/        # Multi-channel shopping cart
│           │   ├── orders_screen/      # Current + history + granular details
│           │   └── my_profile_screen/
│           ├── categories_screen/
│           ├── offers_screen/
│           ├── tv_wizard/
│           ├── radio_wizard/           # 7 sub-wizards
│           ├── outdoor_wizard/         # grid_outdoor_wizard / one_ad_outdoor_wizard
│           ├── indoor_wizard/
│           ├── drawer_screens/         # settings / about_us / notifications
│           │                           # advertising_plan / usage_policy
│           └── widgets/                # Shared: stepper, datepicker, counter,
│                                       # area, province, dialog, carousels...
├── assets/
│   ├── cfg/configurations.json         # Runtime API config (GlobalConfiguration)
│   ├── fonts/                          # AwanZaman — Th, XLt, Lt, Regular, Md, Bold, Hv
│   ├── icons/                          # SVG sets: categories, nav-bar, drawer,
│   │                                   # stepper, radio, ad-details (one & grid)
│   └── img/                            # PNGs: main-screen, radio, tv, outdoor,
│                                       # wizard, narrations, recording, radios
├── android/
│   ├── app/cert/                       # Keystore files (⚠️ gitignored)
│   └── key.properties                  # Signing config   (⚠️ gitignored)
├── ios/
├── test/
│   └── widget_test.dart
├── build.sh                            # Release build automation script
├── pubspec.yaml
└── pubspec.lock
```

---

## 🚀 Getting Started

### Prerequisites

| Tool | Required Version |
|---|---|
| Flutter SDK | `>=2.15.1` (stable channel) |
| Dart SDK | `>=2.15.1 <3.0.0` |
| Android Studio | Latest (Android SDK + emulator) |
| Xcode | Latest (macOS only, for iOS) |

### Clone & Run

```bash
# 1. Clone the repository
git clone https://github.com/YOUR_USERNAME/gopublic-flutter.git
cd gopublic-flutter

# 2. Install all dependencies
flutter pub get

# 3. Generate localization files
flutter gen-l10n

# 4. Verify your environment
flutter doctor -v

# 5. Run in debug mode
flutter run
```

### Runtime Configuration

The app uses `global_configuration` to load `assets/cfg/configurations.json` at startup. Populate it with your backend details:

```json
{
  "baseUrl": "https://your-api.example.com",
  "apiVersion": "v1",
  "timeout": 30000
}
```

> ⚠️ **Never commit API keys or secrets.** Use environment variables or a CI/CD secrets manager for production builds.

---

## 📦 Dependencies

### Runtime Dependencies

| Package | Version | Purpose |
|---|---|---|
| `flutter_bloc` | `^8.0.1` | BLoC state management widgets (`BlocProvider`, `BlocBuilder`, etc.) |
| `bloc` | `^8.0.2` | Core BLoC / Cubit library |
| `equatable` | `^2.0.3` | Value equality for immutable states & events |
| `formz` | `^0.4.1` | Type-safe validated form field models |
| `shared_preferences` | `^2.0.12` | Local key-value persistence (session tokens) |
| `global_configuration` | `^2.0.0-nullsafety.1` | JSON-based runtime config loader |
| `cached_network_image` | `^3.2.0` | Network image caching & placeholders |
| `carousel_slider` | `^4.0.0` | Banner, category & offer carousels |
| `flutter_svg` | `^1.0.3` | SVG asset rendering |
| `table_calendar` | `^3.0.3` | Campaign date range picker |
| `flutter_switch` | `^0.3.2` | Animated toggle switch |
| `fluttertoast` | `^8.0.8` | Native toast notifications |
| `intl` | `^0.17.0` | Internationalization & date formatting |
| `flutter_localizations` | SDK | Material & Cupertino locale delegates |
| `cupertino_icons` | `^1.0.4` | iOS-style icon set |

### Dev Dependencies

| Package | Version | Purpose |
|---|---|---|
| `flutter_lints` | `^1.0.4` | Official Dart/Flutter lint rules |
| `flutter_launcher_icons` | `^0.9.2` | App icon generation for Android & iOS |
| `flutter_test` | SDK | Widget & unit testing framework |

---

## 🌐 Localization

Go Public uses **`flutter_intl`** (configured in `pubspec.yaml`) for full AR/EN localization.

```
lib/l10n/
├── intl_ar.arb    ← Arabic  (RTL — primary language)
└── intl_en.arb    ← English (LTR)
```

The `lib/generated/` folder is auto-generated — **do not edit those files directly**.

**Regenerate after editing `.arb` files:**
```bash
flutter gen-l10n
```

**Adding a new language:**
1. Create `lib/l10n/intl_XX.arb` with your translated strings
2. Run `flutter gen-l10n`
3. Register the new locale in `supportedLocales` inside `my_app.dart`

---

## 🔐 Authentication Flow

```mermaid
flowchart TD
    A([App Launch]) --> B["SplashScreen\n(SplashScreenBloc)"]
    B --> C{Saved session\nfound?}

    C -->|Yes| D["HomePage\n(HomePageBloc)"]
    C -->|No| E["SignIn\n(SignInBloc)"]

    E --> F["Register\n(RegisterBloc)"]
    E --> G["ForgotPassword\n(ForgetPasswordBloc)"]

    F --> H["Verification\n(VerificationBloc)"]
    G --> H

    H --> I{OTP\nvalid?}
    I -->|No| H
    I -->|From register| E
    I -->|From forgot| J["ResetPassword\n(ResetPasswordBloc)"]
    J --> E

    E -->|Auth success| D

    D --> K[MainScreen]
    D --> L[CartScreen]
    D --> M[OrdersScreen]
    D --> N[MyProfileScreen]
```

---

## 📺 Ad Channel Wizards

Each advertising channel has a dedicated multi-step **wizard flow** driven by its own BLoC.

```mermaid
flowchart LR
    CAT[Categories Screen] --> TV[📺 TV Wizard]
    CAT --> RW[📻 Radio Wizard]
    CAT --> OW[🏙️ Outdoor Wizard]
    CAT --> IW[🏢 Indoor Wizard]

    TV --> TV1[Ad Tape]
    TV --> TV2[Hosting]
    TV --> TV3[Narrations]
    TV --> TV4[Outdoor Streaming]
    TV --> TV5[Show]
    TV --> TV6[Sponsorship]

    RW --> RW1[Quick News]
    RW --> RW2[Recording]
    RW --> RW3[Sponsorship]
    RW --> RW4[Hosting]
    RW --> RW5[Narrations]
    RW --> RW6[Outdoor Streaming]
    RW --> RW7[TV Programs]

    OW --> OW1["Single Panel\n(OneAdOutdoorWizardBloc)"]
    OW --> OW2["Grid Multi-Panel\n(GridOutdoorWizardBloc)"]

    OW1 --> S1[Select Location] --> S2[Set Dates] --> S3[Review] --> CART
    OW2 --> G1[Browse Panels] --> G2[Select Multiple] --> G3[Set Dates] --> CART

    IW --> I1[Select Places] --> I2[Choose Items] --> CART

    CART[(🛒 Cart\nCartScreenBloc)]
```

---

## 🧩 BLoC State Management

All BLoC classes extend `Bloc<Event, State>` from `flutter_bloc ^8.0.1`. States and events are **immutable** and extend `Equatable` for value-based comparison, preventing unnecessary rebuilds.

```mermaid
sequenceDiagram
    participant UI as Widget / Screen
    participant B as Feature BLoC
    participant R as Repository
    participant API as Backend API

    UI->>B: context.read<FeatureBloc>().add(SomeEvent())
    B->>R: repository.doSomething()
    R->>API: HTTP request
    API-->>R: JSON response
    R-->>B: parsed model / result
    B-->>UI: emit(NewState(...))
    UI->>UI: BlocBuilder rebuilds
```

The global `MyBlocObserver` (`my_bloc_observer.dart`) logs all transitions in debug mode — invaluable for tracing state changes across the 20+ active BLoC instances.

---

## 🛠️ Build & Release

### Android

```bash
# Debug APK
flutter build apk --debug

# Release APK
flutter build apk --release

# Release App Bundle (Google Play)
flutter build appbundle --release

# Using the project build script
chmod +x build.sh && ./build.sh
```

**Regenerate app icons** (after updating `assets/img/icon.png`):
```bash
flutter pub run flutter_launcher_icons:main
```

### Keystore Configuration

The release signing config reads from `android/key.properties`:

```properties
storePassword=<your-store-password>
keyPassword=<your-key-password>
keyAlias=upload
storeFile=cert/upload-keystore.jks
```

> ⚠️ Both `key.properties` and `*.jks` files must remain in `.gitignore`. **Never commit them.**

### iOS

```bash
flutter build ios --release
# Then archive and upload via Xcode
open ios/Runner.xcworkspace
# Xcode → Product → Archive → Distribute App
```

---

## 🤝 Contributing

Contributions, issues, and feature requests are welcome!

1. **Fork** the repository
2. **Create** your feature branch: `git checkout -b feat/your-feature`
3. **Commit** following Conventional Commits: `git commit -m 'feat: describe your change'`
4. **Push** and open a **Pull Request**

Please ensure `flutter analyze` passes with zero warnings before submitting.

---

<div align="center">

**Built with ❤️ using Flutter & BLoC**

[![Flutter](https://img.shields.io/badge/Made%20with-Flutter-02569B?style=flat-square&logo=flutter)](https://flutter.dev)
[![BLoC](https://img.shields.io/badge/State-BLoC%20Pattern-13B9FD?style=flat-square)](https://bloclibrary.dev)

*Go Public — Advertise smarter. Reach further.*

</div>