// =============================================================================
// File:        windows/runner/main.cpp
// Project:     Autopilot Companion App
// Description: Native Win32 entry point of the Windows app. Initializes COM, creates
//              the main window hosting the Flutter view and runs the message loop.
//
// History:
//   Version  Date        Author                            Change
//   1.0.0    2026-10-20  Carecon Autopilot Companion Team  Initial version.
//   1.1.0    2026-10-21  Carecon Autopilot Companion Team  Added file header, descriptions and English comments.
// =============================================================================

#include <flutter/dart_project.h>
#include <flutter/flutter_view_controller.h>
#include <windows.h>

#include "flutter_window.h"
#include "utils.h"

int APIENTRY wWinMain(_In_ HINSTANCE instance, _In_opt_ HINSTANCE prev,
                      _In_ wchar_t *command_line, _In_ int show_command) {
  // Attach to console when present (e.g., 'flutter run') or create a
  // new console when running with a debugger.
  if (!::AttachConsole(ATTACH_PARENT_PROCESS) && ::IsDebuggerPresent()) {
    CreateAndAttachConsole();
  }

  // Initialize COM, so that it is available for use in the library and/or
  // plugins.
  ::CoInitializeEx(nullptr, COINIT_APARTMENTTHREADED);

  // Flutter assets and the AOT snapshot are loaded from the data folder next
  // to the executable.
  flutter::DartProject project(L"data");

  std::vector<std::string> command_line_arguments =
      GetCommandLineArguments();

  project.set_dart_entrypoint_arguments(std::move(command_line_arguments));

  FlutterWindow window(project);
  // Initial position and size in logical pixels; Win32Window::Create scales
  // them to the monitor DPI. The title is shown in the title bar and taskbar.
  Win32Window::Point origin(10, 10);
  Win32Window::Size size(1280, 720);
  if (!window.Create(L"Autopilot Companion App", origin, size)) {
    return EXIT_FAILURE;
  }
  window.SetQuitOnClose(true);

  ::MSG msg;
  while (::GetMessage(&msg, nullptr, 0, 0)) {
    ::TranslateMessage(&msg);
    ::DispatchMessage(&msg);
  }

  ::CoUninitialize();
  return EXIT_SUCCESS;
}
