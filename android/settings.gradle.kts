// =============================================================================
// File:        android/settings.gradle.kts
// Project:     Autopilot Companion App
// Description: Gradle settings for the Android host project. Locates the Flutter SDK,
//              loads the Flutter Gradle plugin and pins the Android Gradle Plugin and
//              Kotlin versions.
//
// History:
//   Version  Date        Author                            Change
//   1.0.0    2026-10-20  Carecon Autopilot Companion Team  Initial version.
//   1.1.0    2026-10-21  Carecon Autopilot Companion Team  Added file header, descriptions and English comments.
// =============================================================================

pluginManagement {
    // The Flutter SDK location is written to local.properties by the Flutter tool.
    val flutterSdkPath =
        run {
            val properties = java.util.Properties()
            file("local.properties").inputStream().use { properties.load(it) }
            val flutterSdkPath = properties.getProperty("flutter.sdk")
            require(flutterSdkPath != null) { "flutter.sdk not set in local.properties" }
            flutterSdkPath
        }

    includeBuild("$flutterSdkPath/packages/flutter_tools/gradle")

    repositories {
        google()
        mavenCentral()
        gradlePluginPortal()
    }
}

// Android Gradle Plugin and Kotlin versions; they must stay compatible with the
// Gradle version pinned in gradle/wrapper/gradle-wrapper.properties.
plugins {
    id("dev.flutter.flutter-plugin-loader") version "1.0.0"
    id("com.android.application") version "9.1.0" apply false
    id("org.jetbrains.kotlin.android") version "2.4.0" apply false
}

include(":app")
