# Interactive Pixel Fish

**A colorful Flutter UI experiment by Shahariar Fahim**

[![Live demo](https://img.shields.io/badge/Live%20Demo-Launch-2563eb)](https://shahariarfahimdev.github.io/Interactive-Pixel-Fish/) ![Flutter](https://img.shields.io/badge/Flutter-3.38.7-02569B?logo=flutter) ![Dart](https://img.shields.io/badge/Dart-3.10.7-0175C2?logo=dart) [![Deployment](https://github.com/shahariarfahimdev/Interactive-Pixel-Fish/actions/workflows/pages.yml/badge.svg)](https://github.com/shahariarfahimdev/Interactive-Pixel-Fish/actions/workflows/pages.yml)

## [Try the interactive application](https://shahariarfahimdev.github.io/Interactive-Pixel-Fish/)

A pixel-art fish constructed entirely from Flutter layout widgets, with real-time body and eye color customization. Originally developed in Android Studio, with a responsive browser edition.

![Source-derived pixel fish illustration](screenshots/fish.svg)

*Illustration reconstructed from the application's pixel geometry; not a runtime screenshot.*

## Features

- Four body colors: red, blue, green and purple.
- Independent eye color: select a body color, then press **Set eye color** to retain that color in the eye.
- Responsive scaling, scrolling and wrapping controls.
- Stateful widgets and immediate UI updates through `setState`.
- Automated Flutter web builds and GitHub Pages deployment.

## Run locally

Use Flutter 3.38.7 and Dart 3.10.7 for the tested build environment.

```powershell
git clone https://github.com/shahariarfahimdev/Interactive-Pixel-Fish.git
cd Interactive-Pixel-Fish
flutter pub get
flutter analyze
flutter run -d chrome
```

For an Android emulator, select an available device using `flutter devices`, then run `flutter run`. Android compilation has not been verified.

## Build for GitHub Pages

```powershell
flutter build web --release --base-href "/Interactive-Pixel-Fish/"
```

The web output is generated in `build/web`. GitHub Actions builds and publishes changes to main.

## Project structure

| Path | Purpose |
| --- | --- |
| `lib/main.dart` | Pixel geometry, UI and color state |
| `android/` | Android platform configuration |
| `web/` | Browser entry point and icons |
| `.github/workflows/pages.yml` | Automated web deployment |

## Developer

**Shahariar Fahim** · [GitHub](https://github.com/shahariarfahimdev) · [Portfolio](https://shahariarfahimdev.github.io/ShahariarFahimDev-Studio/) · [Flutter Android UI Lab](https://github.com/shahariarfahimdev/Flutter-Android-UI-Lab)
