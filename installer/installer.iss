; Inno Setup Installer Script for Nexim (public desktop build).
; Compiled with Inno Setup Compiler (ISCC.exe).

#define AppName "Nexim"
#define AppShortName "nlpa2"
#define AppPublisher "pakteguhcom"
#define AppURL "https://github.com/pakteguhcom/nexim"
#define AppExeName "nlpa2.exe"

#ifndef AppVersion
#define AppVersion "2.0.0"
#endif

#ifndef AppBuildNumber
#define AppBuildNumber "0"
#endif
#define AppVersionFull AppVersion + "." + AppBuildNumber

[Setup]
AppId={{6BCDE54D-5ADD-4D92-8C1D-79945BF6BF6F}
AppName={#AppName}
AppVersion={#AppVersionFull}
AppVerName={#AppName} {#AppVersionFull}
AppPublisher={#AppPublisher}
AppPublisherURL={#AppURL}
AppSupportURL={#AppURL}
AppUpdatesURL={#AppURL}
DefaultDirName={autopf}\Nexim
DefaultGroupName={#AppName}
AllowNoIcons=yes
OutputDir=..\build\windows\installer
OutputBaseFilename=com.pakteguh.nexim.windows-{#AppVersion}-{#AppBuildNumber}-setup
SetupIconFile=..\windows\runner\resources\app_icon.ico
Compression=lzma
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=admin
ArchitecturesInstallIn64BitMode=x64

VersionInfoVersion={#AppVersionFull}
VersionInfoCompany={#AppPublisher}
VersionInfoDescription={#AppName}
VersionInfoProductName={#AppName}
VersionInfoProductVersion={#AppVersionFull}
VersionInfoCopyright=Copyright (C) pakteguhcom. Based on NekokoLPA2 (MIT).

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "..\build\windows\x64\runner\Release\{#AppExeName}"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\build\windows\x64\runner\Release\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\{#AppName}"; Filename: "{app}\{#AppExeName}"
Name: "{group}\{cm:UninstallProgram,{#AppName}}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\{#AppName}"; Filename: "{app}\{#AppExeName}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#AppExeName}"; Description: "{cm:LaunchProgram,{#StringChange(AppName, '&', '&&')}}"; Flags: nowait postinstall skipifsilent
