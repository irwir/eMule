; Registry entries for the eMule NSIS installer.
;
; The published 0.72a installers write only DisplayIcon, DisplayName, and
; UninstallString under Software\Microsoft\Windows\CurrentVersion\Uninstall\eMule.
; With no DisplayVersion, winget cannot tell this release from an older install
; and reports it as an upgrade forever (eMule.eMule.community 0.72a).
;
; Paste this into the script that builds eMule*-Installer*.exe. That script is
; not in this repository. Keep the installer's default 32-bit registry view:
; the 0.72a installer is a 32-bit NSIS stub, so this key is the WOW6432Node
; entry winget already matches by product code "eMule". Do not SetRegView 64.
;
; DisplayVersion must be the letter form from Version.h, not the PE file
; version. VERSION_UPDATE 0 is 'a', so 0.72.0 is displayed as 0.72a. Writing
; 0.72.0 would still not match the winget package version.

!ifndef EMULE_DISPLAY_VERSION
  !define EMULE_DISPLAY_VERSION "0.72a"
!endif

!macro WriteEMuleUninstallRegistry INSTDIR
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\eMule" "DisplayName" "eMule"
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\eMule" "DisplayVersion" "${EMULE_DISPLAY_VERSION}"
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\eMule" "Publisher" "eMule-Project.net"
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\eMule" "InstallLocation" "${INSTDIR}"
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\eMule" "DisplayIcon" '"${INSTDIR}\eMule.exe"'
  WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\eMule" "UninstallString" '"${INSTDIR}\Uninstall.exe"'
!macroend
