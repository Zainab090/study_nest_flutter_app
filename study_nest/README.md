# StudyNest – Study Session Planner (Flutter)

DSTP-Quiz3 Figma design, implemented in the same structure/style as the expense_manager reference.

## Run
```bash
cd study_nest
flutter create --project-name study_nest .   # generates android/ios/web folders
flutter pub get
flutter run
```
(Already have a Flutter project? Copy the `lib/` folder into it and add
`google_fonts` and `intl` to pubspec.yaml.)

## Folder structure
```
lib/
  main.dart
  model/study_session_model.dart
  utils/app_colors.dart, global.dart
  view/
    components/  custom_text_field, custom_buttons, stat_box,
                 gradient_header, session_card, bottom_sheets/add_session_sheet
    screens/
      auth/login_screen.dart
      main_screen/bottom_nav_home.dart
      main_screen/bottom_nav_screens/home_screen.dart, profile_screen.dart
```

## Using the app
- Login -> spinner "Signing in…" (Loading State) -> Home
- Tap a card: Pending <-> Done
- Long-press a card: delete (confirmation dialog)
- Delete all cards -> Empty State
- + button: Add session bottom sheet
