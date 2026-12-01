// =============================================================================
// File:        android/app/build.gradle.kts
// Project:     Autopilot Companion App
// Description: Gradle build script of the Android app module. Defines the application ID,
//              SDK levels, Java/Kotlin targets and release signing via key.properties.
//
// History:
//   Version  Date        Author                            Change
//   1.0.0    2026-10-20  Carecon Autopilot Companion Team  Initial version.
//   1.1.0    2026-10-21  Carecon Autopilot Companion Team  Added file header, descriptions and English comments.
//   1.2.0    2026-12-01  Wolfgang Bäck                     Release: R8 minify and resource shrinking, compressed native libraries.
// =============================================================================

import java.util.Properties

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// Release signing credentials are read from android/key.properties, which is
// never committed (see android/.gitignore).
val signingProperties = Properties()
val signingFile = rootProject.file("key.properties")
if (signingFile.exists()) {
    signingFile.inputStream().use { signingProperties.load(it) }
}

android {
    namespace = "com.carecon.autopilot.companionapp"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = "com.carecon.autopilot.companionapp"
        // Android 7.0 (API 24) is the oldest supported version.
        minSdk = 24
        targetSdk = 36
        // Uses the version code from pubspec.yaml. When using split APKs, 1000 * ABI_VERSION
        // is added automatically by Flutter. (https://developer.android.com/studio/build/configure-apk-splits#configure-APK-versions)
        // You can force using the value of versionCode by specifying the `-P force-version-code-ignoring-abi=true`
        // flag during build.
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    packaging {
        jniLibs {
            // Compressed native libraries make the APK about half the size (they
            // are extracted on install instead of being mapped from the APK).
            useLegacyPackaging = true
        }
    }

    signingConfigs {
        if (signingFile.exists()) {
            create("release") {
                keyAlias = signingProperties.getProperty("keyAlias")
                keyPassword = signingProperties.getProperty("keyPassword")
                storeFile = file(signingProperties.getProperty("storeFile"))
                storePassword = signingProperties.getProperty("storePassword")
            }
        }
    }
    buildTypes {
        release {
            // Smallest possible APK: R8 removes unused code and resources.
            isMinifyEnabled = true
            isShrinkResources = true
            proguardFiles(getDefaultProguardFile("proguard-android-optimize.txt"), "proguard-rules.pro")
            // Resolves to null when key.properties is missing; the task check below
            // then stops the release build instead of shipping an unsigned artifact.
            signingConfig = signingConfigs.findByName("release")
        }
    }
}

// Fail fast on release builds without signing credentials.
tasks.configureEach {
    if (name == "assembleRelease" || name == "bundleRelease") {
        doFirst {
            if (!signingFile.exists()) {
                throw GradleException("Release signing requires android/key.properties. Use a debug APK for local testing.")
            }
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}
