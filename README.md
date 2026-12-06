# Noor-e-Hidayat — Android Flutter starter

A trilingual (Urdu, English and Arabic interface starter) Flutter project.

## Included in this first milestone
- Android-ready Flutter project structure
- Three-language interface cycle: Urdu, English and Arabic
- Home dashboard with feature cards
- Offline digital tasbih counter
- Starter screens for Quran, prayer times, duas, hadith, Hijri calendar, Hajj/Umrah and settings
- Clear content-safety notes: no fabricated Quran text, hadith references, prayer times or Hijri dates

## Requirements
- Flutter SDK 3.3 or newer
- Android Studio or Flutter-compatible IDE
- Android SDK / emulator or Android phone with USB debugging

## Run
```bash
flutter pub get
flutter run
```

## Build an APK
```bash
flutter build apk --release
```
APK output:
`build/app/outputs/flutter-apk/app-release.apk`

## Important before public release
This is a starter project, not a finished religious reference app. Add carefully reviewed Quran text and translations, hadith with exact collection/reference, dua sources, prayer-time calculation method and location permissions, and a verified Hijri calendar provider. Test Arabic/Urdu shaping and right-to-left layout on real Android devices. Online/offline content synchronization and persistent tasbih storage are future milestones.
