; AR Gram for Windows installer (Inno Setup 6).
; Installs for the current user only (no admin rights needed), into %APPDATA%\AR Gram,
; like Telegram Desktop does, and creates Start menu and desktop shortcuts.
; Values passed by the workflow: AppVer, SrcExe, IconFile.

#ifndef AppVer
  #define AppVer "0.0.0"
#endif

[Setup]
AppId={{A7C1E3D2-5B8F-4A61-9E2D-4152474D0001}
AppName=AR Gram
AppVersion={#AppVer}
AppVerName=AR Gram {#AppVer}
AppPublisher=Arkhmv
DefaultDirName={userappdata}\AR Gram
DisableDirPage=yes
DefaultGroupName=AR Gram
DisableProgramGroupPage=yes
DisableReadyPage=yes
DisableWelcomePage=yes
PrivilegesRequired=lowest
OutputBaseFilename=ARGram-setup
SetupIconFile={#IconFile}
UninstallDisplayIcon={app}\ARGram.exe
UninstallDisplayName=AR Gram
Compression=lzma2/ultra64
SolidCompression=yes
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
CloseApplications=yes
WizardStyle=modern

[Languages]
Name: "ru"; MessagesFile: "compiler:Languages\Russian.isl"
Name: "en"; MessagesFile: "compiler:Default.isl"

[Files]
Source: "{#SrcExe}"; DestDir: "{app}"; DestName: "ARGram.exe"; Flags: ignoreversion

[Icons]
Name: "{userprograms}\AR Gram"; Filename: "{app}\ARGram.exe"; WorkingDir: "{app}"
Name: "{userdesktop}\AR Gram"; Filename: "{app}\ARGram.exe"; WorkingDir: "{app}"

[Run]
Filename: "{app}\ARGram.exe"; Description: "{cm:LaunchProgram,AR Gram}"; Flags: nowait postinstall
