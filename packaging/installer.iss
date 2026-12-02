#define AppVersion GetEnv("YUKIHO_VERSION")
#if AppVersion == ""
  #define AppVersion "1.0.4"
#endif

[Setup]
AppId={{4FADCA78-EDC5-4F48-AA5A-690B294FBB38}
AppName=Yukiho Tools
AppVersion={#AppVersion}
AppVerName=Yukiho Tools {#AppVersion}
AppPublisher=Yukiho Company
AppPublisherURL=https://github.com/Yukiho-Company/yukiho-tools
AppSupportURL=https://github.com/Yukiho-Company/yukiho-tools/issues
DefaultDirName={localappdata}\Programs\Yukiho Tools
DefaultGroupName=Yukiho Tools
DisableProgramGroupPage=yes
DisableDirPage=yes
DirExistsWarning=no
DisableWelcomePage=no
DisableReadyPage=yes
PrivilegesRequired=lowest
OutputDir=..\dist
OutputBaseFilename=YukihoTools-Setup
SetupIconFile=..\assets\icon.ico
UninstallDisplayIcon={app}\YukihoTools.exe
UninstallDisplayName=Yukiho Tools
Compression=lzma2/ultra64
LZMAUseSeparateProcess=yes
SolidCompression=yes
WizardStyle=modern dark
WizardImageFile=..\assets\installer\wizard-100.bmp,..\assets\installer\wizard-125.bmp,..\assets\installer\wizard-150.bmp,..\assets\installer\wizard-175.bmp,..\assets\installer\wizard-200.bmp,..\assets\installer\wizard-250.bmp
WizardSmallImageFile=..\assets\installer\small-100.bmp,..\assets\installer\small-125.bmp,..\assets\installer\small-150.bmp,..\assets\installer\small-175.bmp,..\assets\installer\small-200.bmp,..\assets\installer\small-250.bmp
WizardImageStretch=no
WizardSizePercent=110
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
CloseApplications=yes

[Languages]
Name: "pt"; MessagesFile: "compiler:Languages\BrazilianPortuguese.isl"
Name: "en"; MessagesFile: "compiler:Default.isl"
Name: "es"; MessagesFile: "compiler:Languages\Spanish.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"

[Files]
Source: "..\dist\YukihoTools\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[InstallDelete]
Type: filesandordirs; Name: "{app}\_internal"

[Icons]
Name: "{autoprograms}\Yukiho Tools"; Filename: "{app}\YukihoTools.exe"
Name: "{autodesktop}\Yukiho Tools"; Filename: "{app}\YukihoTools.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\YukihoTools.exe"; Description: "{cm:LaunchProgram,Yukiho Tools}"; Flags: nowait postinstall skipifsilent
