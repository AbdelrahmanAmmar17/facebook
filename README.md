# Route Mobile Diploma — Flutter

This is a Flutter UI implementation based on the supplied reference board.

## Included
- Splash screen with Facebook-style mark and Meta footer
- Login screen with email/mobile validation and show/hide password
- Home feed with top app bar and bottom navigation
- Create-post bottom sheet
- Horizontal stories row
- Feed posts with like, comment, share and bookmark interactions

## Run
1. Install Flutter SDK and Android Studio (or VS Code with Flutter/Dart extensions).
2. Create a Flutter project, or use this source folder as the project root:
   ```bash
   flutter pub get
   flutter run
   ```

If your installation asks for platform folders, run `flutter create .` from this folder, then run the commands above.

## Notes
- This is a front-end UI demo. Login, account creation, password recovery, and post data are not connected to a server/database.
- Feed photos use remote Unsplash URLs, so they need an internet connection. If unavailable, a placeholder is shown.
- The supplied reference is a visual specification; no original backend/API or image assets were attached.
