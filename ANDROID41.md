# Android 4.1 compatibility build

This branch packages the microG GmsCore source that supports
`android:minSdkVersion="14"` (Android 4.0). It is intended as a starting
point for Android 4.1/Jelly Bean devices such as the ZTE Blade 3 running
CyanogenMod.

This repository is a compatibility packaging of upstream microG GmsCore.
It does not claim that every modern Google API or device integration works
on Android 4.1.

## Components

The GmsCore application in this branch includes:

- Google account/authentication service interfaces
- GCM/FCM compatibility for supported applications
- UnifiedNlp location provider integration
- Maps/location compatibility modules
- Signature and package compatibility support

## Build requirements

- JDK 8
- Android SDK Platform 28
- Android Build Tools 29.0.2
- Gradle wrapper 5.4.1

Set `sdk.dir` in `local.properties`, for example:

```properties
sdk.dir=/opt/android-sdk
```

Build the core application with:

```bash
./gradlew :play-services-core:assembleRelease
```

The APK will be written below
`play-services-core/build/outputs/apk/`.

## CyanogenMod installation

Install only APK builds that match the device architecture. For the ZTE
Blade 3, use an `armeabi-v7a` or universal APK. Enable installation from
unknown sources if it is required, then install GmsCore as a normal
user application.

System-level placement or signature work may require a signed/privileged
CyanogenMod build and is outside this source-only compatibility package.
