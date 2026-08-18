# NEON RUSH

A complete, polished, production-ready casual mobile game built with Flutter and Flame.

## Features
- **Endless Arcade Gameplay**: Dodge procedural obstacles in a neon tunnel.
- **Power-ups & Coins**: Collect coins and unlock special abilities (Shield, Magnet, Slow-Mo).
- **In-Game Shop**: Use collected coins to unlock futuristic spaceship skins.
- **Achievements**: Local achievement system to track milestones.
- **Daily Rewards**: Claim coins every day you return.
- **Offline First**: Fully playable offline with local persistence.

## Tech Stack
- **Framework**: Flutter 3.x
- **Engine**: Flame (for 60fps rendering and game loop)
- **State Management**: Riverpod (for UI state, settings, shop)
- **Storage**: SharedPreferences

## Project Architecture
```
lib/
├── main.dart             (Entry point)
├── app/                  (App theme, MaterialApp wrapper)
├── core/                 (Constants, Riverpod storage providers)
├── features/             (UI overlays: Menus, Shop, Settings, Game Over)
└── game/                 (Flame engine logic, Player, Obstacles, Collectibles)
```

## Running the Project

1. Clone or open the repository.
2. Run `flutter pub get`
3. Run `flutter run` on an Android emulator or physical device.

## Release Build & Signing

To publish to the Play Store, you must sign the app.

### 1. Generate a Keystore
Run the following command in your terminal (macOS/Linux):
```bash
keytool -genkey -v -keystore android/app/upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```
(On Windows, use the `keytool` provided in the JDK bin directory).

### 2. Configure `key.properties`
Create a file named `android/key.properties` with the following content:
```properties
storePassword=<password from previous step>
keyPassword=<password from previous step>
keyAlias=upload
storeFile=upload-keystore.jks
```
**Important**: `key.properties` and the `.jks` file are included in `.gitignore` and MUST NOT be committed to version control.

### 3. Generate Android App Bundle (.aab)
Run the following command in the project root:
```bash
flutter build appbundle --release
```
The output file will be at `build/app/outputs/bundle/release/app-release.aab`. Upload this file to the Google Play Console.

## Troubleshooting
- If plugins fail to build on Windows, enable Developer Mode for symlinks.
- Ensure your `minSdkVersion` is 24 or higher in `android/app/build.gradle.kts` to support Flame and audio plugins.
