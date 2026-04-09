# Oura E-Commerce App

A premium, state-of-the-art Flutter application built with a focus on clean architecture, robust offline capabilities, and high-performance state management.

---

## 🏗️ Architecture

The project follows **Clean Architecture** principles to ensure the business logic (Domain) remains pure and independent of the framework or external APIs.

### Folder Structure
- `lib/core/`: Core utilities (Router, Theme, Database, Networking, Sync Queue).
- `lib/features/`: Feature-based modules (Auth, Cart, Home, Profile, Search).
  - Each feature contains:
    - `data/`: Models, Repositories implementations, Data Sources.
    - `domain/`: Entities, Use Cases, Repository interfaces.
    - `presentation/`: Pages, Widgets, Providers (Notifiers).
- `lib/l10n/`: Localization resources (.arb files) and generated code.
- `lib/shared/`: Shared widgets (Atoms, Molecules, Organisms).

### State Management Flow
```mermaid
graph TD
    UI[Presentation / Widgets] --> Controllers[Riverpod Notifiers]
    Controllers --> UseCases[Domain / Use Cases]
    UseCases --> Repositories[Domain / Repository Interfaces]
    Repositories --> RepoImpl[Data / Repository Implementation]
    RepoImpl --> Local[Data / Local Database - SQLite]
    RepoImpl --> Remote[Data / Remote API - Chopper]
```

---

## 📱 Screenshots

<div align="center">
  <table>
    <tr>
      <td><img src="assets/images/screenshot_1.png" width="180"></td>
      <td><img src="assets/images/screenshot_2.png" width="180"></td>
      <td><img src="assets/images/screenshot_3.png" width="180"></td>
      <td><img src="assets/images/screenshot_4.png" width="180"></td>
      <td><img src="assets/images/screenshot_5.png" width="180"></td>
    </tr>
  </table>
</div>

---

## 🛠️ Tech Stack & Packages

### Core
- **Framework**: [Flutter SDK](https://flutter.dev)
- **State Management**: [Riverpod 3](https://riverpod.dev) (`flutter_riverpod`, `riverpod_annotation`)
- **Navigation**: [GoRouter](https://pub.dev/packages/go_router)
- **Networking**: [Chopper](https://hadrien-lepretre.gitbook.io/chopper/) (HTTP client generator)

### Data & Persistence
- **Local DB**: [SQFlite](https://pub.dev/packages/sqflite) (for caching and sync queue)
- **Secure Storage**: [Flutter Secure Storage](https://pub.dev/packages/flutter_secure_storage) (for tokens)
- **Connectivity**: [Connectivity Plus](https://pub.dev/packages/connectivity_plus) (for offline detection)

### UI
- **Imaging**: [Cached Network Image](https://pub.dev/packages/cached_network_image), [Flutter SVG](https://pub.dev/packages/flutter_svg)
- **Animations**: [Shimmer](https://pub.dev/packages/shimmer) (for loading states)
- **Icons**: [Cupertino Icons](https://pub.dev/packages/cupertino_icons)

### Code Generation (Dev Dependencies)
- **Build Runner**: `build_runner`
- **Serialization**: `freezed`, `json_annotation`
- **Riverpod**: `riverpod_generator`
- **API**: `chopper_generator`

---

## ⚙️ Setup Instructions

### 1. Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (latest stable)
- [Dart SDK](https://dart.dev/get-dart)

### 2. Installation
Clone the repository and install dependencies:
```bash
git clone https://github.com/zenaani/oura.git
cd oura
flutter pub get
```

### 3. Code Generation
The project relies on code generation for models, providers, and APIs. Run the following command:
```bash
dart run build_runner build --delete-conflicting-outputs
```

### 4. Running the App
```bash
flutter run
```

### 🔐 Test Credentials
Use the following credentials to explore the app's features:
- **Username**: `emilys`
- **Password**: `emilyspass`

---

## 🌐 Localization

This project uses the `.arb` format for localization.
- **English**: `lib/l10n/app_en.arb`
- **Arabic**: `lib/l10n/app_ar.arb`


---
Built with Flutter ❤️
