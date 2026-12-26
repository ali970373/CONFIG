[Setup]
AppName=CAN Tools Suite
AppVersion=1.0
DefaultDirName={autopf}\CAN_Tools_Suite
DefaultGroupName=CAN Tools Suite
OutputDir=dist
OutputBaseFilename=CAN_Tools_Setup
Compression=lzma2/max
SolidCompression=yes
PrivilegesRequired=lowest

[Files]
Source: "*"; DestDir: "{app}"; Excludes: "unins000.*,*.pdb,setup.iss,README*,.git*,.github\*,dist\*"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{autodesktop}\Gen2 Configuration Software"; Filename: "{app}\Gen2_Configuration_Software.exe"
Name: "{autodesktop}\IDL File Extraction Tool"; Filename: "{app}\IDLFileExtractionTool.exe"
Name: "{autodesktop}\ODL Software"; Filename: "{app}\ODL_Software.exe"
