; Startup + gmail-windows:// protocol

!macro NSIS_HOOK_POSTINSTALL
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "Gmail" '"$INSTDIR\Gmail.exe"'
  WriteRegStr HKCU "Software\Classes\gmail-windows" "" "URL:Gmail"
  WriteRegStr HKCU "Software\Classes\gmail-windows" "URL Protocol" ""
  WriteRegStr HKCU "Software\Classes\gmail-windows\shell\open\command" "" '"$INSTDIR\Gmail.exe" "%1"'
!macroend

!macro NSIS_HOOK_PREUNINSTALL
  DeleteRegValue HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "Gmail"
  DeleteRegKey HKCU "Software\Classes\gmail-windows"
!macroend
