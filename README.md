# Daftari | دفتري

Daftari is a Flutter app for small shops that sell on credit. The goal is to help shop owners and authorized employees track what customers owe, record payments and review account history.

**Current build** — The Arabic interface uses sample data. The [splash screen and dashboard](https://github.com/yhyahisham1/Daftry-project/pull/22) and [sign-up interface](https://github.com/yhyahisham1/Daftry-project/pull/23) have been merged. Account creation and balances calculated from saved transactions still need end-to-end verification. Use fictional records when testing.

## Run locally

Install Flutter with a Dart SDK that satisfies `^3.11.3` in [pubspec.yaml](pubspec.yaml). Start an Android emulator, connect a phone or use Chrome for a web preview.

```sh
git clone https://github.com/yhyahisham1/Daftry-project.git
cd Daftry-project
flutter pub get
flutter devices
flutter run
```

Select a device if prompted. To preview directly in Chrome, use `flutter run -d chrome`. The default entry point is [lib/main.dart](lib/main.dart).

## Track the work

- [Project board](https://github.com/users/BilalLubbad2004/projects/2/views/1) — Check the current status and who is working on each card.
- [User stories](https://github.com/yhyahisham1/Daftry-project/issues) — Read the acceptance criteria before starting a change.
- [Sprint milestones](https://github.com/yhyahisham1/Daftry-project/milestones) — Find the stories planned for each sprint.

Create a feature branch from an up-to-date `main`. Run `flutter analyze` and `flutter test` before opening a pull request. Link the related issue and include the device, test results and any remaining work. Ask a teammate to review before merging.

A screen with sample data can be complete while the full story stays open. For example, the dashboard should show 60 outstanding and 40 collected after recording a debt of 100 and a payment of 40 for a new shop. Verify that the figures persist after reopening the app.
