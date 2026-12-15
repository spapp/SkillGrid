---
id: rn-release
title: Release builds and stores
level: 3
minutes: 15
module: Part 7: Advanced
---
A college demo in Expo Go is not a **Play Store** listing. A release means a versioned, signed binary with the dev menu stripped, the JavaScript bundled inside (compiled to Hermes bytecode), privacy forms filled in, and a plan for shipping fixes. Placement interviewers often ask "how did you ship it?", so know the pipeline end to end.

## The pipeline step by step

1. **Configure** `app.json` / `app.config.js`: name, icon, splash, `version` (what users see), `android.package` and `ios.bundleIdentifier` (permanent ids — choose once).
2. **Version** every upload: Android `versionCode` is an integer that must increase; iOS `buildNumber` must be higher than the last build uploaded for that version. With EAS you can let the server count for you (`"appVersionSource": "remote"` plus `"autoIncrement": true` in the production profile).
3. **Build** with EAS Build in the cloud, or locally (`npx expo run:android --variant release`). Release builds load the bundled JavaScript, not Metro.
4. **Sign**: Google Play uses **Play App Signing** — you sign with an upload key and Google re-signs; Apple uses certificates and provisioning profiles that EAS can manage.
5. **Test** on internal tracks: Play internal or closed testing (new personal developer accounts must run a closed test before they can publish), TestFlight on iOS.
6. **Submit** with `eas submit` or the consoles, fill the Data safety / App Privacy forms, then roll out in stages.

```bash
# nocheck — run after eas login and eas.json config
# eas build --platform android --profile production
# eas submit --platform android
```

## Versioning

```javascript
const pkg = { version: "1.0.2", androidCode: 3, iosBuild: "3" };
console.log(`v${pkg.version} (${pkg.androidCode})`);
```

```output
v1.0.2 (3)
```

Some teams derive the code from the version so it always grows:

```javascript
function versionCode(semver) {
  const [major, minor, patch] = semver.split(".").map(Number);
  return major * 10000 + minor * 100 + patch;
}
for (const v of ["1.0.2", "1.1.0", "2.0.0"]) {
  console.log(v, versionCode(v));
}
```

```output
1.0.2 10002
1.1.0 10100
2.0.0 20000
```

The catch: minor or patch above 99 breaks the ordering, which is why remote auto-increment is simpler.

| Store | Artifact | Rule |
|---|---|---|
| Google Play | `.aab` (Android App Bundle) | `versionCode` must increase every upload |
| Apple App Store | `.ipa` via App Store Connect / TestFlight | Build number unique and increasing per version |

## OTA updates

**EAS Update** ships new JavaScript and assets without store review. It cannot change native code: a new native module or permission needs a new binary. The `runtimeVersion` setting makes sure an update only reaches binaries with matching native code.

| Concern | React Native (Expo) | Flutter |
|---|---|---|
| Cloud build | EAS Build | Codemagic or your own CI |
| Fix without store review | EAS Update (JS only) | Not built in; third-party code push |
| Android artifact | `.aab` | `.aab` (`flutter build appbundle`) |

## Pre-ship checklist

| Item | Done when |
|---|---|
| App icon and splash | Set in app config |
| Privacy policy URL | Linked in Play and App Store forms |
| No `console.log` of personal data | grep plus review |
| Tested on a low-end Android | A 3–4 GB RAM phone, release build |
| Permissions | Only what you use, with clear reason text |

## The common mistake

Testing only the debug build. Release builds behave differently: no Metro, minified code, cleartext HTTP blocked, Hermes bytecode. Spot it when "it worked yesterday" fails in TestFlight; always install the release build before submitting.

> tip: **OTA updates** fix JavaScript bugs in minutes — but keep `runtimeVersion` correct, or an update can crash binaries whose native code does not match.

> warn: Never upload a debug build or a build signed with the debug keystore as production, and back up your upload key credentials — losing them means a key reset request to Google.

?? Play upload prefers? | .apk debug | .aab release* | JS bundle only | Google Play requires Android App Bundles for new apps.
?? versionCode each upload? | Reuse | Must increase* | Random | It is a monotonic integer that Play checks on every upload.
?? What can EAS Update change? | Native modules | JavaScript and assets* | App permissions | Anything native needs a new store binary.

Q: Why TestFlight before App Store?
A: It runs Apple's processing and lets real testers install the actual release build, catching crashes and layout bugs that simulators and debug builds miss.
T: Release
Q: Walk through releasing an Expo app to the Play Store.
A: Set package id, version and icons in app config; build an .aab with the EAS production profile and auto-incremented versionCode; let Play App Signing hold the signing key; upload to internal or closed testing, fill Data safety, fix issues, then promote to production with a staged rollout and use EAS Update for JS-only fixes.
T: Release
