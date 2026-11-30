Local copy of `flutter_secure_storage_windows` 4.2.2

Source: https://github.com/mogol/flutter_secure_storage (BSD 3-Clause, see LICENSE).

Changes against the published package:
- `pubspec.yaml`: removed the native `pluginClass` and the dev dependencies.
- The `windows/` folder (legacy C++ plugin that includes `<atlstr.h>`) is not included.

The Dart/FFI implementation in `lib/` is unchanged. It encrypts values with the Windows
DPAPI and uses the Windows Credential Manager, so nothing native has to be compiled.
Remove the `dependency_overrides` entry in the app's `pubspec.yaml` to return to the
published package (requires the ATL component of Visual Studio Build Tools).
