#define AppName "NativeConvert"

#ifndef AppxPackagePath
  #error AppxPackagePath must be provided by build-setup.ps1
#endif

#ifndef CertificateThumbprint
  #error CertificateThumbprint must be provided by build-setup.ps1
#endif

#ifndef PackageVersion
  #error PackageVersion must be provided by build-setup.ps1
#endif

[Setup]
AppId={{7FB7B5D9-5AAB-43F7-A6D5-289E7D561B36}
AppName={#AppName}
AppVersion={#PackageVersion}
AppPublisher=NativeConvert
DefaultDirName={tmp}\{#AppName}-Setup
DisableDirPage=yes
DisableProgramGroupPage=yes
Uninstallable=no
PrivilegesRequired=lowest
ArchitecturesAllowed=x64os
ArchitecturesInstallIn64BitMode=x64os
MinVersion=10.0.19041
OutputDir=dist
OutputBaseFilename=NativeConvert-Setup-x64
SetupIconFile=..\assets\logo.ico
Compression=lzma2
SolidCompression=yes
WizardStyle=modern

[Files]
Source: "{#AppxPackagePath}"; DestDir: "{tmp}"; DestName: "NativeConvert.msix"; Flags: deleteafterinstall
Source: "dist\NativeConvertDev.cer"; DestDir: "{tmp}"; Flags: deleteafterinstall
Source: "Install-NativeConvert.ps1"; DestDir: "{tmp}"; Flags: deleteafterinstall

[Code]
function InitializeSetup(): Boolean;
var
  Answer: Integer;
begin
  Result := False;
  if WizardSilent then
  begin
    MsgBox('Silent installation is disabled because this test installer must ask before trusting its certificate.',
      mbError, MB_OK);
    Exit;
  end;

  Answer := MsgBox(
    'NativeConvert must add its self-signed certificate to this Windows user account trusted root store before the app can be installed.' +
    Chr(13) + Chr(10) + Chr(13) + Chr(10) +
    'This trusts packages signed with this certificate. The certificate remains trusted until it is removed manually.' +
    Chr(13) + Chr(10) + Chr(13) + Chr(10) +
    'Certificate SHA-1 thumbprint: {#CertificateThumbprint}' +
    Chr(13) + Chr(10) + Chr(13) + Chr(10) +
    'Only continue if this installer came from the official NativeConvert GitHub release. Continue?',
    mbConfirmation, MB_YESNO or MB_DEFBUTTON2);
  Result := Answer = IDYES;
end;

procedure CurStepChanged(CurStep: TSetupStep);
var
  ResultCode: Integer;
  PowerShellPath: String;
  Parameters: String;
begin
  if CurStep = ssPostInstall then
  begin
    PowerShellPath := ExpandConstant('{sys}\WindowsPowerShell\v1.0\powershell.exe');
    Parameters := '-NoProfile -ExecutionPolicy Bypass -File "' +
      ExpandConstant('{tmp}\Install-NativeConvert.ps1') +
      '" -CertificatePath "' + ExpandConstant('{tmp}\NativeConvertDev.cer') +
      '" -PackagePath "' + ExpandConstant('{tmp}\NativeConvert.msix') +
      '" -ExpectedThumbprint "{#CertificateThumbprint}" -PackageVersion "{#PackageVersion}"';

    if not Exec(PowerShellPath, Parameters, '', SW_SHOW, ewWaitUntilTerminated, ResultCode) then
    begin
      MsgBox('Could not start PowerShell to install NativeConvert.', mbError, MB_OK);
      Abort;
    end;

    if ResultCode <> 0 then
    begin
      MsgBox('NativeConvert installation failed. PowerShell returned exit code ' +
        IntToStr(ResultCode) + '.', mbError, MB_OK);
      Abort;
    end;
  end;
end;
