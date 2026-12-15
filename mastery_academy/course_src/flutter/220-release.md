---
id: fl-release
title: Shipping: signing, flavors, stores and CI
level: 3
minutes: 12
module: Part 7: Advanced
---
## Before the first release

| Task | Android | iOS |
|---|---|---|
| Unique app id | `applicationId` in `build.gradle` | Bundle identifier in Xcode |
| App name and icon | `android:label`, launcher icons | Display name, AppIcon |
| Version | `version: 1.0.0+1` in `pubspec.yaml` (name+build) | same |
| Signing | A keystore and `key.properties` (never commit them) | A signing team and provisioning profile |
| Output | `flutter build appbundle` (`.aab`) | `flutter build ipa` |

Increase the build number for every upload; the stores reject a build number they have already seen.

## Flavors

Flavors give you separate builds of one codebase: dev, staging and production, each with its own app id, name, icon and server address. Use `--dart-define=API_URL=...` for values that change per build, and read them with `String.fromEnvironment`.

## Store requirements people forget

- A **privacy policy** URL and honest data-collection answers (Play data-safety form, App Store privacy labels).
- **Account deletion** inside the app if people can create an account (Apple requires it).
- Screenshots for each device size, a description, and an age rating.
- For subscriptions: clear price, period and cancellation text, a restore-purchases button, and products created in each store console.
- **Permissions** only for features you really use.

## Money

Do not roll your own purchases. Use the stores' billing through a plugin or a service such as RevenueCat, and verify entitlements on a server you control for anything valuable. A flag stored on the device is not a purchase.

## CI/CD

A pipeline should: check out, `flutter pub get`, `flutter analyze`, run tests, build, and upload to TestFlight or the Play internal track. Keep signing keys in the CI's secret store, never in the repository.

## After release

Add crash reporting and analytics, roll out in stages (a percentage of users), and watch crash-free rate before going to 100%.

> warn: Never commit a keystore, a `key.properties`, an API key or a signing certificate. If one leaks, treat it as compromised and replace it.

?? Why must the build number increase on every upload? | It looks tidy | The stores reject a duplicate build number* | Flutter requires it | Each uploaded build needs a unique number.
?? Where should signing keys live in CI? | In the repository | In the CI secret store* | In the app | Secrets never go into source control.

Q: Walk me through releasing a Flutter app to both stores.
A: Set a unique app id, name, icons and version. Create signing credentials and keep them out of source control. Build an app bundle for Android and an IPA for iOS, upload to the internal track and TestFlight, test, then complete the listing: privacy policy, data-safety answers, screenshots and age rating. Roll out in stages and watch crash reports.
T: Release
