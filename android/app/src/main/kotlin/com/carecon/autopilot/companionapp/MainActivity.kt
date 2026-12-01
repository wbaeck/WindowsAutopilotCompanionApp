// =============================================================================
// File:        android/app/src/main/kotlin/com/carecon/autopilot/companionapp/MainActivity.kt
// Project:     Autopilot Companion App
// Description: Android entry activity that hosts the Flutter UI of the Autopilot
//              Companion App.
//
// History:
//   Version  Date        Author                            Change
//   1.0.0    2026-10-20  Carecon Autopilot Companion Team  Initial version.
//   1.1.0    2026-10-21  Carecon Autopilot Companion Team  Added file header, descriptions and English comments.
//   1.2.0    2026-11-30  Wolfgang Bäck                     FragmentActivity for the biometric prompt (local_auth).
// =============================================================================

package com.carecon.autopilot.companionapp

import io.flutter.embedding.android.FlutterFragmentActivity

// local_auth shows the system biometric prompt from a fragment, so the activity
// must be a FragmentActivity. All app logic lives in Dart and plugins are
// registered automatically through GeneratedPluginRegistrant.
class MainActivity : FlutterFragmentActivity()
