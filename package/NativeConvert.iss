#define AppName "NativeConvert"
#define AppVersion "0.1.0"
#define AppExeName "NativeConvert.exe"


[Setup]
AppId={{7FB7B5D9-5AAB-43F7-A6D5-289E7D561B36}
AppName={#AppName}
AppVersion={#AppVersion}
AppPublisher=NativeConvert
DefaultDirName={localappdata}\Programs\{#AppName}
DefaultGroupName={#AppName}
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
ArchitecturesAllowed=x64os
ArchitecturesInstallIn64BitMode=x64os
MinVersion=10.0.19041
OutputDir=dist
OutputBaseFilename=NativeConvert-Setup-x64
SetupIconFile=..\assets\logo.ico
UninstallDisplayIcon={app}\{#AppExeName}
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ChangesAssociations=yes
CloseApplications=yes

[Files]
Source: "..\target\release\{#AppExeName}"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\assets\logo.ico"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\{#AppName}"; Filename: "{app}\{#AppExeName}"; WorkingDir: "{app}"

[Registry]
Root: HKCU; Subkey: "Software\Classes\*\shell\NativeConvert"; Flags: deletekey

Root: HKCU; Subkey: "Software\Classes\Directory\shell\NativeConvert"; ValueType: string; ValueName: ""; ValueData: "NativeConvert"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Classes\Directory\shell\NativeConvert"; ValueType: string; ValueName: "MUIVerb"; ValueData: "NativeConvert"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Classes\Directory\shell\NativeConvert"; ValueType: string; ValueName: "Icon"; ValueData: "{app}\logo.ico"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Classes\Directory\shell\NativeConvert"; ValueType: string; ValueName: "Position"; ValueData: "Top"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Classes\Directory\shell\NativeConvert\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#AppExeName}"" ""%1"""; Flags: uninsdeletekey

Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.png\shell\NativeConvert"; ValueType: string; ValueName: ""; ValueData: "NativeConvert"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.png\shell\NativeConvert"; ValueType: string; ValueName: "MUIVerb"; ValueData: "NativeConvert"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.png\shell\NativeConvert"; ValueType: string; ValueName: "Icon"; ValueData: "{app}\logo.ico"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.png\shell\NativeConvert"; ValueType: string; ValueName: "Position"; ValueData: "Top"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.png\shell\NativeConvert\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#AppExeName}"" ""%1"""; Flags: uninsdeletekey

Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.jpg\shell\NativeConvert"; ValueType: string; ValueName: ""; ValueData: "NativeConvert"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.jpg\shell\NativeConvert"; ValueType: string; ValueName: "MUIVerb"; ValueData: "NativeConvert"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.jpg\shell\NativeConvert"; ValueType: string; ValueName: "Icon"; ValueData: "{app}\logo.ico"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.jpg\shell\NativeConvert"; ValueType: string; ValueName: "Position"; ValueData: "Top"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.jpg\shell\NativeConvert\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#AppExeName}"" ""%1"""; Flags: uninsdeletekey

Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.jpeg\shell\NativeConvert"; ValueType: string; ValueName: ""; ValueData: "NativeConvert"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.jpeg\shell\NativeConvert"; ValueType: string; ValueName: "MUIVerb"; ValueData: "NativeConvert"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.jpeg\shell\NativeConvert"; ValueType: string; ValueName: "Icon"; ValueData: "{app}\logo.ico"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.jpeg\shell\NativeConvert"; ValueType: string; ValueName: "Position"; ValueData: "Top"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.jpeg\shell\NativeConvert\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#AppExeName}"" ""%1"""; Flags: uninsdeletekey

Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.webp\shell\NativeConvert"; ValueType: string; ValueName: ""; ValueData: "NativeConvert"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.webp\shell\NativeConvert"; ValueType: string; ValueName: "MUIVerb"; ValueData: "NativeConvert"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.webp\shell\NativeConvert"; ValueType: string; ValueName: "Icon"; ValueData: "{app}\logo.ico"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.webp\shell\NativeConvert"; ValueType: string; ValueName: "Position"; ValueData: "Top"; Flags: uninsdeletekey
Root: HKCU; Subkey: "Software\Classes\SystemFileAssociations\.webp\shell\NativeConvert\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#AppExeName}"" ""%1"""; Flags: uninsdeletekey

[Run]
Filename: "{app}\{#AppExeName}"; Description: "Launch NativeConvert"; Flags: postinstall nowait skipifsilent
