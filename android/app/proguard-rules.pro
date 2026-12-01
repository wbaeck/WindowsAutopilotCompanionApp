# =============================================================================
# File:        android/app/proguard-rules.pro
# Project:     Autopilot Companion App
# Description: R8 rules of the release build. R8 shrinks and optimizes the app;
#              the plugins bring their own consumer rules, so only warnings
#              about optional classes are silenced here.
#
# History:
#   Version  Date        Author                            Change
#   1.0.0    2026-12-01  Wolfgang Bäck                     Initial version.
# =============================================================================

# Play Core is referenced by the Flutter engine for deferred components, which
# this app does not use.
-dontwarn com.google.android.play.core.**

# Plugins that load classes by name or read their own fields reflectively.
-keep class io.flutter.plugins.sharedpreferences.** { *; }
-keep class com.it_nomads.fluttersecurestorage.** { *; }
-keep class androidx.datastore.** { *; }
-keep class androidx.biometric.** { *; }

# Plugins that call Java by name through JNI (package:jni, e.g. shared_preferences)
# look methods up by their exact signature, so names must stay as they are. R8 still
# removes unused code and resources; only the renaming is switched off.
-dontobfuscate
-keep class kotlin.coroutines.Continuation { *; }
