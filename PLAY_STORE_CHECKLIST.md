# PLAY STORE CHECKLIST

This checklist guides you through publishing NEON RUSH to the Google Play Store.

## 1. App Details
- [ ] **App Name**: Neon Rush
- [ ] **Short Description**: Control a futuristic spaceship, avoid neon obstacles, and collect coins!
- [ ] **Full Description**: (Write a full, engaging description mentioning the features like offline play, skins, and endless gameplay).
- [ ] **App Category**: Games > Arcade / Casual
- [ ] **Tags**: Neon, Spaceship, Endless, Reflex, Casual

## 2. Store Assets
- [ ] **App Icon**: High-res 512x512 PNG, 32-bit color, no alpha.
- [ ] **Feature Graphic**: 1024x500 PNG/JPEG, no alpha.
- [ ] **Screenshots**: At least 4 screenshots (gameplay, shop, main menu). Min 320px, max 3840px. Use 16:9 or 9:16 aspect ratio.
- [ ] **Promo Video** (Optional but recommended): YouTube URL of gameplay.

## 3. Privacy & Policy
- [ ] **Privacy Policy URL**: Host your privacy policy (e.g. on GitHub Pages) detailing no user data is collected.
- [ ] **Data Safety**: Declare that the app does NOT collect or share any personal user data. It uses local storage only.
- [ ] **Target Audience & Content Rating**: Fill out the IARC questionnaire. Ensure it's rated suitable for Everyone.
- [ ] **Ads Declaration**: Declare NO ADS if not using AdMob, or YES if AdMob is integrated later.

## 4. Release Build & Signing
- [ ] Follow instructions in the `README.md` to generate the `.jks` keystore and `key.properties`.
- [ ] Ensure `flutter build appbundle --release` completes successfully.
- [ ] Test the release APK manually on a device.

## 5. Play Console Release
- [ ] Upload the generated `.aab` file to an Internal Testing track first.
- [ ] Verify the pre-launch report for any crashes on Android devices.
- [ ] Promote release to Closed Testing or Production.
- [ ] Submit for Google Review.

> [!WARNING]
> Google Play review times can vary from a few hours to several days. Make sure all assets are compliant and no copyrighted materials are used.
