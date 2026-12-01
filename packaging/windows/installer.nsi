; -----------------------------------------------------------------------------
; File:        packaging/windows/installer.nsi
; Module:      Packaging / Windows installer (NSIS 3)
; Description: Per-user installer for the Windows build. Installs into
;              %LOCALAPPDATA%\Programs without administrator rights, creates
;              a Start menu shortcut and an uninstall entry under HKCU.
;              APP_VERSION is passed by tool/build_local.ps1 (/DAPP_VERSION=)
;              from pubspec.yaml; the default below is only a fallback.
;
; History:
; | Version | Date       | Author                            | Change
; | 1.0.0   | 2026-10-20 | Wolfgang Bäck                     | Initial version.
; | 1.1.0   | 2026-10-22 | Wolfgang Bäck                     | English UI, header, version from build script.
; -----------------------------------------------------------------------------

Unicode True
!include "MUI2.nsh"

!define APP_ID "com.carecon.autopilot.companionapp"
!define APP_NAME "Autopilot Companion App"
!ifndef APP_VERSION
  !define APP_VERSION "1.1.0"
!endif
!define SOURCE_DIR "..\..\build\windows\x64\runner\Release"
!define UNINSTALL_KEY "Software\Microsoft\Windows\CurrentVersion\Uninstall\${APP_ID}"

Name "${APP_NAME}"
OutFile "..\..\dist\AutopilotCompanion-${APP_VERSION}-Windows-x64-Setup.exe"
InstallDir "$LOCALAPPDATA\Programs\Carecon\AutopilotCompanion"
; Per-user install: no UAC prompt, no machine-wide changes.
RequestExecutionLevel user
ManifestDPIAware True
SetCompressor /SOLID lzma
ShowInstDetails show
Icon "..\..\windows\runner\resources\app_icon.ico"
UninstallIcon "..\..\windows\runner\resources\app_icon.ico"
VIProductVersion "${APP_VERSION}.0"
VIAddVersionKey "ProductName" "${APP_NAME}"
VIAddVersionKey "ProductVersion" "${APP_VERSION}"
VIAddVersionKey "FileVersion" "${APP_VERSION}"
VIAddVersionKey "FileDescription" "${APP_NAME} Installer"
VIAddVersionKey "LegalCopyright" "Carecon"

!define MUI_ABORTWARNING
!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "English"

Section "Install"
  SetShellVarContext current
  SetOutPath "$INSTDIR"
  ClearErrors
  File /r "${SOURCE_DIR}\*"
  IfErrors install_failed
  WriteUninstaller "$INSTDIR\Uninstall.exe"
  CreateDirectory "$SMPROGRAMS\Carecon"
  CreateShortcut "$SMPROGRAMS\Carecon\${APP_NAME}.lnk" "$INSTDIR\autopilot_companion.exe"
  WriteRegStr HKCU "${UNINSTALL_KEY}" "DisplayName" "${APP_NAME}"
  WriteRegStr HKCU "${UNINSTALL_KEY}" "DisplayVersion" "${APP_VERSION}"
  WriteRegStr HKCU "${UNINSTALL_KEY}" "DisplayIcon" "$INSTDIR\autopilot_companion.exe"
  WriteRegStr HKCU "${UNINSTALL_KEY}" "Publisher" "Carecon"
  WriteRegStr HKCU "${UNINSTALL_KEY}" "InstallLocation" "$INSTDIR"
  WriteRegStr HKCU "${UNINSTALL_KEY}" "UninstallString" '"$INSTDIR\Uninstall.exe"'
  WriteRegDWORD HKCU "${UNINSTALL_KEY}" "NoModify" 1
  WriteRegDWORD HKCU "${UNINSTALL_KEY}" "NoRepair" 1
  Goto install_done
install_failed:
  SetErrorLevel 1
  MessageBox MB_ICONSTOP "Files could not be installed. Please close the app and try again." /SD IDOK
  Abort
install_done:
SectionEnd

Section "Uninstall"
  SetShellVarContext current
  Delete "$SMPROGRAMS\Carecon\${APP_NAME}.lnk"
  RMDir "$SMPROGRAMS\Carecon"
  DeleteRegKey HKCU "${UNINSTALL_KEY}"
  ; Only remove files this installer created; never a recursive delete of INSTDIR itself.
  Delete "$INSTDIR\autopilot_companion.exe"
  Delete "$INSTDIR\*.dll"
  RMDir /r "$INSTDIR\data"
  Delete "$INSTDIR\Uninstall.exe"
  RMDir "$INSTDIR"
SectionEnd
