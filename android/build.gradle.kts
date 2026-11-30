// =============================================================================
// File:        android/build.gradle.kts
// Project:     Autopilot Companion App
// Description: Top-level Gradle build script for the Android host project. Configures
//              repositories for all modules and redirects build output to the Flutter
//              project's build/ folder.
//
// History:
//   Version  Date        Author                            Change
//   1.0.0    2026-10-20  Carecon Autopilot Companion Team  Initial version.
//   1.1.0    2026-10-21  Carecon Autopilot Companion Team  Added file header, descriptions and English comments.
// =============================================================================

allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

// Redirect Gradle output to the Flutter project's top-level build/ folder so the
// Flutter tool finds the APK/AAB where it expects it.
val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}
// Plugin subprojects read Android settings (compileSdk, namespace) from :app,
// so :app must be evaluated first.
subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
