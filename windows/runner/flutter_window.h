// =============================================================================
// File:        windows/runner/flutter_window.h
// Project:     Autopilot Companion App
// Description: Declaration of FlutterWindow, the Win32 window that hosts the Flutter
//              view of the Windows app.
//
// History:
//   Version  Date        Author                            Change
//   1.0.0    2026-10-20  Carecon Autopilot Companion Team  Initial version.
//   1.1.0    2026-10-21  Carecon Autopilot Companion Team  Added file header, descriptions and English comments.
// =============================================================================

#ifndef RUNNER_FLUTTER_WINDOW_H_
#define RUNNER_FLUTTER_WINDOW_H_

#include <flutter/dart_project.h>
#include <flutter/flutter_view_controller.h>

#include <memory>

#include "win32_window.h"

// A window that does nothing but host a Flutter view.
class FlutterWindow : public Win32Window {
 public:
  // Creates a new FlutterWindow hosting a Flutter view running |project|.
  explicit FlutterWindow(const flutter::DartProject& project);
  virtual ~FlutterWindow();

 protected:
  // Win32Window:
  bool OnCreate() override;
  void OnDestroy() override;
  LRESULT MessageHandler(HWND window, UINT const message, WPARAM const wparam,
                         LPARAM const lparam) noexcept override;

 private:
  // The project to run.
  flutter::DartProject project_;

  // The Flutter instance hosted by this window.
  std::unique_ptr<flutter::FlutterViewController> flutter_controller_;
};

#endif  // RUNNER_FLUTTER_WINDOW_H_
