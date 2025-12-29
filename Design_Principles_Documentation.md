---
title: "Design Principles App Documentation"
author: "Hedra Nabil"
date: "December 2025"
geometry: margin=2.5cm
colorlinks: true
linkcolor: blue
---

# 📚 Design Principles App

## Complete Documentation

---

## 1. Overview

**Design Principles** is a beautifully crafted Flutter application that showcases essential UI/UX design concepts. The app displays key design principles in an elegant card-based interface, helping developers and designers understand fundamental concepts of creating beautiful interfaces.

### Key Information

| Property | Value |
|----------|-------|
| **App Name** | Design Principles |
| **Version** | 1.0.0 |
| **Platform** | Android, iOS, Web, Windows, macOS, Linux |
| **Min SDK** | Flutter 3.10.3 |
| **Architecture** | Clean Architecture |

---

## 2. Features

### ✨ Main Features

- **📖 Design Principles Display** - Comprehensive cards showing essential design concepts
- **🎨 Beautiful UI** - Modern blue gradient interface with Material Design 3
- **📱 Responsive Layout** - Adapts to all screen sizes
- **💡 Highlighted Insights** - Key insights displayed in special highlighted cards
- **🏗️ Clean Architecture** - Well-organized code structure

### Design Principles Covered

1. **Understanding the Basics** - Foundation of design thinking
2. **Core Principles** - Clarity, consistency, and simplicity
3. **Key Insight** - The invisible interface concept
4. **Visual Hierarchy** - Guiding user attention
5. **Typography Matters** - The voice of design
6. **Whitespace & Balance** - The power of spacing

---

## 3. Architecture

The application follows **Clean Architecture** principles with clear separation of concerns:

### Project Structure

```
lib/
├── main.dart                    # Application entry point
├── core/
│   ├── constants/
│   │   ├── app_colors.dart      # Color palette definitions
│   │   ├── app_dimensions.dart  # Spacing and sizing constants
│   │   └── app_strings.dart     # All text content
│   └── theme/
│       └── app_theme.dart       # Theme configuration
├── data/
│   └── repositories/
│       └── local_design_principles_repository.dart
├── domain/
│   ├── models/
│   │   └── design_principle.dart
│   └── repositories/
│       └── design_principles_repository.dart
└── presentation/
    ├── screens/
    │   ├── screens.dart
    │   └── home/
    │       └── home_screen.dart
    └── widgets/
        ├── widgets.dart
        ├── app_header.dart
        └── principle_card.dart
```

### Layer Descriptions

| Layer | Purpose |
|-------|---------|
| **Core** | Constants, themes, and shared utilities |
| **Domain** | Business logic, entities, and abstract repositories |
| **Data** | Data sources and repository implementations |
| **Presentation** | UI components, screens, and widgets |

---

## 4. Technical Specifications

### Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^6.0.0
  flutter_launcher_icons: ^0.14.3
```

### Color Palette

| Color Name | Hex Code | Usage |
|------------|----------|-------|
| Primary | `#5B6EF5` | Main brand color |
| Primary Light | `#E8EBFF` | Highlighted backgrounds |
| Background | `#F5F7FA` | App background |
| Card Background | `#FFFFFF` | Card surfaces |
| Text Primary | `#1A1D29` | Main text |
| Text Secondary | `#6B7280` | Body text |
| Text Highlight | `#3B4FD4` | Highlighted text |

### Dimensions

| Dimension | Value | Usage |
|-----------|-------|-------|
| Padding Small | 8.0 | Compact spacing |
| Padding Medium | 12.0 | Standard spacing |
| Padding Large | 16.0 | Section spacing |
| Padding XL | 20.0 | Card padding |
| Border Radius | 12.0 | Card corners |
| Max Content Width | 600.0 | Content constraint |

---

## 5. Installation Guide

### Prerequisites

- Flutter SDK ^3.10.3
- Dart SDK ^3.10.3
- Android Studio / VS Code
- Git

### Steps

1. **Clone the Repository**
   ```bash
   git clone https://github.com/Hedra-Nabil/information_display_app.git
   ```

2. **Navigate to Project**
   ```bash
   cd information_display_app
   ```

3. **Install Dependencies**
   ```bash
   flutter pub get
   ```

4. **Run the App**
   ```bash
   flutter run
   ```

---

## 6. Building for Release

### Android APK

```bash
flutter build apk --release
```

Output: `build/app/outputs/flutter-apk/app-release.apk`

### Android App Bundle

```bash
flutter build appbundle --release
```

### iOS

```bash
flutter build ios --release
```

### Web

```bash
flutter build web --release
```

### Windows

```bash
flutter build windows --release
```

---

## 7. Screenshots

The app features a clean, modern interface with:

- **Header Section** - App title with book icon
- **Principle Cards** - White cards with shadow
- **Highlighted Cards** - Blue background for key insights
- **Scrollable Content** - Smooth scrolling experience

---

## 8. License

This project is open source and available under the **MIT License**.

```
MIT License

Copyright (c) 2025 Hedra Nabil

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.
```

---

## 9. Author

**Hedra Nabil**

- 🌐 GitHub: [@Hedra-Nabil](https://github.com/Hedra-Nabil)

---

## 10. Changelog

### Version 1.0.0 (December 2025)

- ✅ Initial release
- ✅ Clean Architecture implementation
- ✅ 6 design principle cards
- ✅ Responsive UI
- ✅ Multi-platform support
- ✅ Custom app icon

---

<center>

**Made with ❤️ using Flutter**

</center>
