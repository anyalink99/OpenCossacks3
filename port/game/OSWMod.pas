unit OSWMod;
{$I oc3.inc}

{ Mod and DLC libraries of the game: every sub folder of the library root is a mod (TOSWModLib) whose files
  override the game files; the library keeps the order and the disabled flags in its ini file ('mods' section,
  'dir'/'dis' keys) and the Steam workshop data of a mod in <mod>\mod.ini (TOSWModDat).
  Ported from this repository's decomp/ recovery and the game binary (0x892478..0x894D2C). }

interface

uses
  Classes, SysUtils, OSWPersistentClasses, OSWSerializer;

type
  TOSWModLibrary = class;

  { TOSWModDat (size 0x60): workshop description of a mod (mod.ini) }
  TOSWModDat = class(TObject)
  public
    ChangeNote: AnsiString;                   { 04 }
    PublishedFileID: UInt64;                  { 08 }
    CreatorAppID: Integer;                    { 10 }
    ConsumerAppID: Integer;                   { 14 }
    ContentFolder: AnsiString;                { 18 }
    PreviewFile: AnsiString;                  { 1C }
    OwnerSteamID: UInt64;                     { 20 }
    TimeCreated: Integer;                     { 28 }
    TimeUpdated: Integer;                     { 2C }
    Visibility: Integer;                      { 30 }
    Banned: Boolean;                          { 34 }
    Title: AnsiString;                        { 38 }
    Description: AnsiString;                  { 3C }
    Metadata: AnsiString;                     { 40 }
    Tags: TStringList;                        { 44 }
    FileName: AnsiString;                     { 48 }
    FileSize: Integer;                        { 4C }
    PreviewFileSize: Integer;                 { 50 }
    URL: AnsiString;                          { 54 }
    FileType: Integer;                        { 58 }
    AcceptedForUse: Boolean;                  { 5C }
    constructor Create(const AContentFolder: AnsiString; APublishedFileID: Int64);  { 0x894334 }
    destructor Destroy; override;                                                    { 0x894490 }
    procedure Sub_008944C0(const AFileName: AnsiString);                             { save }
    procedure Sub_0089489C(const AFileName: AnsiString);                             { load }
  end;

  { TOSWModLib (size 0x20): one mod folder }
  TOSWModLib = class(TObject)
  public
    FDirectory: AnsiString;                   { 04 }
    FFileID: UInt64;                          { 08 }
    FData: TOSWModDat;                        { 10 }
    FDisabled: Boolean;                       { 14 }
    FFiles: TStringList;                      { 18 }
    FLibrary: TOSWModLibrary;                 { 1C }
    constructor Create(ALibrary: TOSWModLibrary; const Folder: AnsiString);         { 0x8929BC }
    destructor Destroy; override;                                                    { 0x892A5C }
    function Sub_00892900: AnsiString;                                               { folder name }
    procedure Sub_00892914(const Folder: AnsiString);                                { set directory }
    function Sub_00892978: Integer;                                                  { file count }
    procedure Sub_00892984(Value: Boolean);                                          { set disabled }
    procedure Sub_00892A90;                                                          { clear files }
    function Sub_00892A9C(const AFileName: AnsiString): Boolean;                     { has file }
    function Sub_00892AB4(const AFileName: AnsiString): Integer;                     { file index }
    function Sub_00892B44(const AFileName: AnsiString; Mode: Word; InMemory: Boolean): TStream;
    function Sub_00892B70(Index: Integer; Mode: Word; InMemory: Boolean): TStream;   { open a file }
    procedure Sub_00892E98;                                                          { rescan }
    procedure Sub_00892EEC;                                                          { load mod.ini }
    procedure Sub_00892FA4;                                                          { save mod.ini }
    function Sub_00893018: Boolean;                                                  { has mod.ini }
    procedure Sub_00893024;                                                          { free data }
    function Sub_00893048: TOSWModDat;                                               { data, created }
    function Sub_0089307C(APublishedFileID: UInt64): TOSWModDat;
    function Sub_008930C4(const Folder: AnsiString; APublishedFileID: UInt64): TOSWModDat;
    function Sub_00893154: Boolean;                                                  { inside the library root }
    function Sub_0089316C: Integer;                                                  { index in the library }
    procedure Sub_00893180(const Path: AnsiString; List: TStrings);                  { list files }
    function FileID: UInt64;
    function Data: TOSWModDat;
    property Directory: AnsiString read FDirectory;
    property Disabled: Boolean read FDisabled write Sub_00892984;
  end;

  { TOSWModLibrary (size 0x28): the mods (or dlcs) folder }
  TOSWModLibrary = class(TObject)
  public
    FLastIndex: Integer;                      { 04 }
    FLastPath: AnsiString;                    { 08 }
    FLastMod: TOSWModLib;                     { 0C }
    FDisabled: Boolean;                       { 10 }
    FModified: Boolean;                       { 11 }
    FFileCount: Integer;                      { 14 }
    FIniFile: AnsiString;                     { 18 }
    FRootDir: AnsiString;                     { 1C }
    FDatFile: AnsiString;                     { 20 }
    FItems: TPersistentObjectList;            { 24 }
    constructor Create(const Dir, AIniFile: AnsiString);                            { 0x8933D8 }
    destructor Destroy; override;                                                    { 0x8934BC }
    procedure Sub_00893300(const Dir: AnsiString);                                   { set root }
    function Sub_0089339C: Integer;                                                  { count }
    function Sub_008933A4(Index: Integer): TOSWModLib;                               { items }
    procedure Sub_008933C0;                                                          { reload }
    procedure Sub_00893538;                                                          { reset lookup cache }
    procedure Sub_00893588;                                                          { clear }
    function Sub_008935A8(APublishedFileID: UInt64): TOSWModLib;
    function Sub_008935F4(const Folder: AnsiString; ByName: Boolean; ID: Integer): TOSWModLib; overload;
    function Sub_008935F4(const Folder: AnsiString; ByName, ID: Integer): TOSWModLib; overload;
    function Sub_008936E0(const Folder: AnsiString): TOSWModLib;                     { add }
    function Sub_00893754(Index: Integer; const Folder: AnsiString): TOSWModLib;     { insert }
    function Sub_008937E4(AMod: TOSWModLib): Integer;                                { remove }
    function Sub_00893880(const Folder: AnsiString): Integer;                        { index of folder }
    function Sub_00893908(AMod: TOSWModLib): Integer;                                { index of mod }
    procedure Sub_00893914;                                                          { scan root }
    procedure Sub_00893AA0(Node: TOSWParserStruct; WithSteam: Boolean);              { write list }
    procedure Sub_00893DC4(const AFileName: AnsiString); overload;                   { save ini }
    procedure Sub_00893DC4(const AFileName: AnsiString; Owner: TObject); overload;
    procedure Sub_00893ED8(const AFileName: AnsiString);                             { load ini }
    function Sub_008940FC(const AFileName: AnsiString): AnsiString;                  { normalize }
    function Sub_008941A4(const AFileName: AnsiString): Boolean;                     { find a file }
    function Sub_0089428C(const AFileName: AnsiString; Mode: Word; InMemory: Boolean): TStream;
    procedure Sub_008942C4(AMod: TOSWModLib);                                        { move to top }
    procedure Sub_008942F8(const Path: AnsiString; List: TStrings);                  { list files }
    function Count: Integer;
    property FileCount: Integer read FFileCount write FFileCount;
    property IniFile: AnsiString read FIniFile;
    property Modified: Boolean read FModified write FModified;
  end;

var
  vModLibrary: TOSWModLibrary = nil;            { 8FB2F4: the last created library }
  vModLibraries: TPersistentObjectList = nil;   { 8FB2F8 }
  ModLibraryOwner: TObject = nil;

function Sub_00892478(const FileName: AnsiString; Mode: Word; InMemory: Boolean): TStream;  { file stream hook }
function Sub_008924EC(const FileName: AnsiString): Boolean;                                 { file exists hook }
function Sub_0089254C: Integer;                                                             { total file count }
function Sub_00892598(const Path: AnsiString): AnsiString;                                  { last folder name }
function Sub_0089262C(const Path: AnsiString): AnsiString;                                  { relative folder }
function Sub_00892714(const Path: AnsiString): Boolean;                                     { absolute path }
function Sub_00892740(const Path: AnsiString): Boolean;                                     { relative path }
function Sub_00892750(const Dir: AnsiString; Recursive: Boolean): Integer;                  { count files }
procedure Sub_00893554;                                                                     { install hooks }
function GetModLibrary: TOSWModLibrary;

implementation

uses
  OSWFileStream, OSWApplicationFileIO, OSWCrossPlatform;

{ ---------------------------------------------------------------------------------------------------------------- }
{ standalone routines }

function Sub_00892478(const FileName: AnsiString; Mode: Word; InMemory: Boolean): TStream;
var
  I: Integer;
begin
  if vModLibrary <> nil then
  begin
    Result := vModLibrary.Sub_0089428C(FileName, Mode, InMemory);
    if (Result = nil) and (vModLibraries.Count > 1) then
      for I := vModLibraries.Count - 2 downto 0 do
      begin
        Result := TOSWModLibrary(vModLibraries.List^[I]).Sub_0089428C(FileName, Mode, InMemory);
        if Result <> nil then
          Break;
      end;
  end
  else
    Result := nil;
end;

function Sub_008924EC(const FileName: AnsiString): Boolean;
var
  I: Integer;
begin
  if vModLibrary <> nil then
  begin
    Result := vModLibrary.Sub_008941A4(FileName);
    if not Result and (vModLibraries.Count > 1) then
      for I := vModLibraries.Count - 2 downto 0 do
      begin
        Result := TOSWModLibrary(vModLibraries.List^[I]).Sub_008941A4(FileName);
        if Result then
          Break;
      end;
  end
  else
    Result := False;
end;

function Sub_0089254C: Integer;
var
  I: Integer;
begin
  if vModLibraries <> nil then
  begin
    Result := 0;
    for I := 0 to vModLibraries.Count - 1 do
      Result := Result + TOSWModLibrary(vModLibraries.List^[I]).FFileCount;
  end
  else if vModLibrary <> nil then
    Result := vModLibrary.FFileCount
  else
    Result := 0;
end;

function Sub_00892598(const Path: AnsiString): AnsiString;
begin
  Result := Path;
  if Length(Result) <> 0 then
  begin
    while Result[Length(Result)] in ['/', '\'] do
      Delete(Result, Length(Result), Length(Result));
    Result := ExtractFileName(Result);
  end;
end;

function Sub_0089262C(const Path: AnsiString): AnsiString;
begin
  Result := Path;
  if Length(Result) <> 0 then
  begin
    if not (Result[Length(Result)] in ['\']) then
      Result := Result + '\';
    Result := ExtractRelativePath(ExtractFilePath(ParamStr(0)), Result);
    while Result[Length(Result)] in ['/', '\'] do
      Delete(Result, Length(Result), Length(Result));
  end;
end;

function Sub_00892714(const Path: AnsiString): Boolean;
begin
  Result := ((Length(Path) > 0) and (Path[1] = '\')) or ((Length(Path) > 1) and (Path[2] = ':'));
end;

function Sub_00892740(const Path: AnsiString): Boolean;
begin
  Result := not Sub_00892714(Path);
end;

function Sub_00892750(const Dir: AnsiString; Recursive: Boolean): Integer;
var
  SR: TSearchRec;
begin
  try
    Result := 0;
    if Sub_004C3198(Dir + '\' + '*', -1, SR) = 0 then
    begin
      repeat
        if (SR.Attr and faDirectory) = faDirectory then
        begin
          if Recursive and (SR.Name <> '.') and (SR.Name <> '..') then
            Inc(Result, Sub_00892750(Dir + '\' + SR.Name, Recursive));
        end
        else
          Inc(Result);
      until Sub_004C31C4(SR) <> 0;
      Sub_004C31CC(SR);
    end;
  except
  end;
end;

procedure Sub_00893554;
begin
  if Sub_0089254C > 0 then
  begin
    vAFIOCreateFileStream := @Sub_00892478;
    vAFIOFileStreamExists := @Sub_008924EC;
  end
  else
  begin
    vAFIOCreateFileStream := nil;
    vAFIOFileStreamExists := nil;
  end;
end;

function GetModLibrary: TOSWModLibrary;
begin
  { the game reads the mods library of the file IO instance (vAFIO field 0x34) }
  if vAFIO <> nil then
    Result := vAFIO.FMods
  else
    Result := nil;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TOSWModLib }

constructor TOSWModLib.Create(ALibrary: TOSWModLibrary; const Folder: AnsiString);
begin
  inherited Create;
  FFileID := 0;
  FData := nil;
  FLibrary := ALibrary;
  FFiles := TStringList.Create;
  Sub_00892914(Folder);
  Sub_00892E98;
end;

destructor TOSWModLib.Destroy;
begin
  Sub_00893024;
  FFiles.Free;
  inherited Destroy;
end;

function TOSWModLib.Sub_00892900: AnsiString;
begin
  Result := Sub_00892598(FDirectory);
end;

procedure TOSWModLib.Sub_00892914(const Folder: AnsiString);
begin
  FDirectory := Sub_0089262C(Folder);
end;

function TOSWModLib.Sub_00892978: Integer;
begin
  Result := FFiles.Count;
end;

procedure TOSWModLib.Sub_00892984(Value: Boolean);
begin
  if Value <> FDisabled then
  begin
    FDisabled := Value;
    if FLibrary <> nil then
      if Value then
        Dec(FLibrary.FFileCount, Sub_00892978)
      else
        Inc(FLibrary.FFileCount, Sub_00892978);
  end;
end;

procedure TOSWModLib.Sub_00892A90;
begin
  FFiles.Clear;
end;

function TOSWModLib.Sub_00892A9C(const AFileName: AnsiString): Boolean;
begin
  Result := Sub_00892AB4(AFileName) > -1;
end;

function TOSWModLib.Sub_00892AB4(const AFileName: AnsiString): Integer;
var
  I, N: Integer;
begin
  Result := -1;
  N := FFiles.Count;
  for I := 0 to N - 1 do
    if SameText(AFileName, FFiles[I]) then
    begin
      Result := I;
      Break;
    end;
end;

function TOSWModLib.Sub_00892B44(const AFileName: AnsiString; Mode: Word; InMemory: Boolean): TStream;
begin
  Result := Sub_00892B70(Sub_00892AB4(AFileName), Mode, InMemory);
end;

function TOSWModLib.Sub_00892B70(Index: Integer; Mode: Word; InMemory: Boolean): TStream;
begin
  if (Index >= 0) and (Index < FFiles.Count) then
  begin
    if InMemory then
      Result := TOSWDMemoryStream.Create(FDirectory + '\' + FFiles[Index], Mode)
    else
      Result := TFileStream.Create(FDirectory + '\' + FFiles[Index], Mode);
  end
  else
    Result := nil;
end;

procedure TOSWModLib.Sub_00892E98;

  { 0x892C68: adds the files of the mod folder (recursively, relative names) except the mod.ini }
  procedure AddFiles(const Sub: AnsiString);
  var
    SR: TSearchRec;
    Prefix, Dir: AnsiString;
  begin
    if Sub = '' then
    begin
      Prefix := '';
      Dir := FDirectory;
    end
    else
    begin
      Prefix := Sub + '\';
      Dir := FDirectory + '\' + Sub;
    end;
    if Sub_004C3198(Dir + '\' + '*', -1, SR) = 0 then
    begin
      repeat
        if (SR.Attr and faDirectory) = faDirectory then
        begin
          if (SR.Name <> '.') and (SR.Name <> '..') then
            AddFiles(Prefix + SR.Name);
        end
        else if not SameText(Prefix + SR.Name, FLibrary.FDatFile) then
          FFiles.Add(Prefix + SR.Name);
      until Sub_004C31C4(SR) <> 0;
      Sub_004C31CC(SR);
    end;
  end;

begin
  try
    Sub_00892A90;
    if FDirectory <> '' then
    begin
      AddFiles('');
      Sub_00892EEC;
    end;
  except
  end;
end;

procedure TOSWModLib.Sub_00892EEC;
begin
  if Sub_004A1708(FDirectory + '\' + FLibrary.FDatFile) then
  begin
    Sub_00893048;
    FData.Sub_0089489C(FDirectory + '\' + FLibrary.FDatFile);
    FFileID := FData.PublishedFileID;
  end
  else
    Sub_00893024;
end;

procedure TOSWModLib.Sub_00892FA4;
begin
  if FData <> nil then
    FData.Sub_008944C0(FDirectory + '\' + FLibrary.FDatFile);
end;

function TOSWModLib.Sub_00893018: Boolean;
begin
  Result := Sub_00892A9C(FLibrary.FDatFile);
end;

procedure TOSWModLib.Sub_00893024;
begin
  if FData <> nil then
    Sub_0089151C(FData);
  FFileID := 0;
end;

function TOSWModLib.Sub_00893048: TOSWModDat;
begin
  if FData = nil then
  begin
    FFileID := 0;
    FData := TOSWModDat.Create(FDirectory, 0);
  end;
  Result := FData;
end;

function TOSWModLib.Sub_0089307C(APublishedFileID: UInt64): TOSWModDat;
begin
  if FData = nil then
    FData := TOSWModDat.Create(FDirectory, Int64(APublishedFileID))
  else
    FData.PublishedFileID := APublishedFileID;
  FFileID := APublishedFileID;
  Result := FData;
end;

function TOSWModLib.Sub_008930C4(const Folder: AnsiString; APublishedFileID: UInt64): TOSWModDat;
begin
  if FData = nil then
    FData := TOSWModDat.Create(Folder, Int64(APublishedFileID))
  else
  begin
    FData.PublishedFileID := APublishedFileID;
    FData.ContentFolder := Folder;
  end;
  FFileID := APublishedFileID;
  Result := FData;
end;

function TOSWModLib.Sub_00893154: Boolean;
begin
  Result := Pos(FLibrary.FRootDir, FDirectory) = 1;
end;

function TOSWModLib.Sub_0089316C: Integer;
begin
  if FLibrary <> nil then
    Result := FLibrary.Sub_00893908(Self)
  else
    Result := -1;
end;

procedure TOSWModLib.Sub_00893180(const Path: AnsiString; List: TStrings);
var
  D, N, E, S, SN, SE, X: AnsiString;
  I: Integer;
begin
  D := LowerCase(ExtractFilePath(Path));
  N := LowerCase(ExtractFileExt(Path));
  E := LowerCase(Sub_004C3128(Path));
  for I := 0 to FFiles.Count - 1 do
  begin
    S := LowerCase(FFiles[I]);
    if Pos(D, S) = 1 then
    begin
      SN := ExtractFileExt(S);
      SE := Sub_004C3128(S);
      if ((N = '.*') or (N = SN)) and ((E = '*') or (E = SE)) then
      begin
        X := ExtractFileName(FFiles[I]);
        if List.IndexOf(X) = -1 then
          List.Add(X);
      end;
    end;
  end;
end;

function TOSWModLib.FileID: UInt64;
begin
  Result := FFileID;
end;

function TOSWModLib.Data: TOSWModDat;
begin
  Result := FData;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TOSWModLibrary }

constructor TOSWModLibrary.Create(const Dir, AIniFile: AnsiString);
begin
  inherited Create;
  FDisabled := False;
  FModified := False;
  vModLibrary := Self;
  if vModLibraries <> nil then
    vModLibraries.Sub_0089DD90(Self);
  FDatFile := 'mod.ini';
  FItems := TPersistentObjectList.Create;
  Sub_00893300(Dir);
  Sub_00893914;
  Sub_00893ED8(AIniFile);
end;

destructor TOSWModLibrary.Destroy;
begin
  Sub_00893588;
  FItems.Free;
  if vModLibraries <> nil then
  begin
    vModLibraries.Sub_0089E038(Self);
    if vModLibraries.Count > 0 then
      vModLibrary := TOSWModLibrary(vModLibraries.List^[vModLibraries.Count - 1])
    else
      vModLibrary := nil;
  end
  else
    vModLibrary := nil;
  inherited Destroy;
end;

procedure TOSWModLibrary.Sub_00893300(const Dir: AnsiString);
begin
  FRootDir := StringReplace(Sub_004A17E8(Dir), '\\', '\', [rfReplaceAll, rfIgnoreCase]);
end;

function TOSWModLibrary.Sub_0089339C: Integer;
begin
  Result := FItems.Count;
end;

function TOSWModLibrary.Count: Integer;
begin
  Result := FItems.Count;
end;

function TOSWModLibrary.Sub_008933A4(Index: Integer): TOSWModLib;
begin
  if (Index >= 0) and (Index < FItems.Count) then
    Result := TOSWModLib(FItems.List^[Index])
  else
    Result := nil;
end;

procedure TOSWModLibrary.Sub_008933C0;
begin
  Sub_00893914;
  Sub_00893ED8(FIniFile);
end;

procedure TOSWModLibrary.Sub_00893538;
begin
  FLastIndex := -1;
  FLastPath := '';
  FLastMod := nil;
end;

procedure TOSWModLibrary.Sub_00893588;
begin
  Sub_00893538;
  FItems.Clean;                { VMT +4C: frees the items }
  FFileCount := 0;
  Sub_00893554;
end;

function TOSWModLibrary.Sub_008935A8(APublishedFileID: UInt64): TOSWModLib;
var
  I: Integer;
  T: TOSWModLib;
begin
  Result := nil;
  for I := 0 to FItems.Count - 1 do
  begin
    T := TOSWModLib(FItems.List^[I]);
    if APublishedFileID = T.FFileID then
    begin
      Result := T;
      Break;
    end;
  end;
end;

function TOSWModLibrary.Sub_008935F4(const Folder: AnsiString; ByName: Boolean; ID: Integer): TOSWModLib;
var
  S1, S2: AnsiString;
  I: Integer;
  T: TOSWModLib;
begin
  Result := nil;
  if ByName then
    S1 := Sub_00892598(Folder)
  else
    S1 := Folder;
  for I := 0 to FItems.Count - 1 do
  begin
    T := TOSWModLib(FItems.List^[I]);
    if ByName then
      S2 := T.Sub_00892900
    else
      S2 := T.FDirectory;
    if SameText(S1, S2) and (Int64(ID) = Int64(T.FFileID)) then
    begin
      Result := T;
      Break;
    end;
  end;
end;

function TOSWModLibrary.Sub_008935F4(const Folder: AnsiString; ByName, ID: Integer): TOSWModLib;
begin
  Result := Sub_008935F4(Folder, ByName <> 0, ID);
end;

function TOSWModLibrary.Sub_008936E0(const Folder: AnsiString): TOSWModLib;
begin
  Sub_00893538;
  Result := TOSWModLib.Create(Self, Folder);
  FItems.Sub_0089DD90(Result);
  Inc(FFileCount, Result.Sub_00892978);
end;

function TOSWModLibrary.Sub_00893754(Index: Integer; const Folder: AnsiString): TOSWModLib;
begin
  if Index > FItems.Count then
    Result := Sub_008936E0(Folder)
  else
  begin
    Sub_00893538;
    Result := TOSWModLib.Create(Self, Folder);
    FItems.Sub_0089DF80(Index, Result);
    Inc(FFileCount, Result.Sub_00892978);
  end;
end;

function TOSWModLibrary.Sub_008937E4(AMod: TOSWModLib): Integer;
begin
  Result := -1;
  try
    Sub_00893538;
    Result := -1;
    if AMod <> nil then
    begin
      if not AMod.FDisabled then
        Dec(FFileCount, AMod.Sub_00892978);
      if AMod.Sub_00893154 and Sub_004C3188(AMod.FDirectory) then
        Sub_008911AC(AMod.FDirectory);
      Result := FItems.Sub_0089E150(AMod);
      if Sub_004A1708(FIniFile) then
        Sub_00893DC4(FIniFile);
    end;
  except
  end;
end;

function TOSWModLibrary.Sub_00893880(const Folder: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to FItems.Count - 1 do
    if SameText(Folder, TOSWModLib(FItems.List^[I]).FDirectory) then
    begin
      Result := I;
      Break;
    end;
end;

function TOSWModLibrary.Sub_00893908(AMod: TOSWModLib): Integer;
begin
  Result := FItems.Sub_0089DF38(AMod);
end;

procedure TOSWModLibrary.Sub_00893914;
var
  Mask: AnsiString;
  SR: TSearchRec;
begin
  try
    Sub_00893588;
    Mask := FRootDir + '\' + '*';
    if Sub_004C3198(Mask, -1, SR) = 0 then
    begin
      repeat
        if ((SR.Attr and faDirectory) = faDirectory) and (SR.Name <> '.') and (SR.Name <> '..') then
          Sub_008936E0(FRootDir + '\' + SR.Name);
      until Sub_004C31C4(SR) <> 0;
      Sub_004C31CC(SR);
    end;
    Sub_00893554;
  except
  end;
end;

procedure TOSWModLibrary.Sub_00893AA0(Node: TOSWParserStruct; WithSteam: Boolean);
var
  I: Integer;
  Root, N: TOSWParserStruct;
  It: TOSWModLib;
begin
  try
    Root := Node.Sub_00895430('mods');
    for I := 0 to FItems.Count - 1 do
    begin
      It := TOSWModLib(FItems.List^[I]);
      N := Root.Sub_00895430('*');
      N.Sub_008971C4('tag', IntToStr(Int64(It.FFileID)));
      N.Sub_00896E90('dis', It.FDisabled);
      N.Sub_008971C4('dir', It.FDirectory);
      if It.FData <> nil then
        N.Sub_008971C4('tit', It.FData.Title);
      if WithSteam and (It.FData <> nil) then
      begin
        N.Sub_008971C4('ownersteamid', IntToStr(Int64(It.FData.OwnerSteamID)));
        N.Sub_008970B0('timecreated', It.FData.TimeCreated);
        N.Sub_008970B0('timeupdated', It.FData.TimeUpdated);
        N.Sub_008970B0('visibility', It.FData.Visibility);
        N.Sub_00896E90('banned', It.FData.Banned);
        N.Sub_00897C50('description', It.FData.Description, True);
        N.Sub_008971C4('tags', It.FData.Tags.CommaText);
        N.Sub_008971C4('url', It.FData.URL);
        N.Sub_00896E90('acceptedforuse', It.FData.AcceptedForUse);
        N.Sub_00897C50('changenote', It.FData.ChangeNote, True);
      end;
    end;
  except
  end;
end;

procedure TOSWModLibrary.Sub_00893DC4(const AFileName: AnsiString);
var
  I: Integer;
  O: TOSWParserEx;
  N, M: TOSWParserStruct;
  E: TOSWModLib;
begin
  try
    if AFileName <> '' then
    begin
      O := TOSWParserEx.Create;
      N := O.Sub_00899DBC(nil, '', '', '').Sub_00895430('mods');
      for I := 0 to FItems.Count - 1 do
      begin
        E := TOSWModLib(FItems.List^[I]);
        M := N.Sub_00895430('*');
        M.Sub_008971C4('dir', E.FDirectory);
        M.Sub_00896E90('dis', E.FDisabled);
      end;
      O.Sub_0089940C(AFileName);
      O.Free;
      FModified := False;
    end;
  except
  end;
end;

procedure TOSWModLibrary.Sub_00893DC4(const AFileName: AnsiString; Owner: TObject);
begin
  Sub_00893DC4(AFileName);
end;

procedure TOSWModLibrary.Sub_00893ED8(const AFileName: AnsiString);
var
  Name: AnsiString;
  Dis: Boolean;
  Doc: TOSWParserEx;
  Node, Mods: TOSWParserStruct;
  I, Idx: Integer;
begin
  try
    FIniFile := AFileName;
    if Sub_004A1708(FIniFile) then
    begin
      Doc := TOSWParserEx.Create;
      Doc.Sub_008990CC(FIniFile);
      if Doc.Sub_008990A4(0) <> nil then
      begin
        Mods := Doc.Sub_008990A4(0).Sub_008959F8('mods');
        if Mods <> nil then
        begin
          for I := Mods.Sub_008959B0 - 1 downto 0 do
          begin
            Node := Mods.Sub_00895D5C(I);
            Name := Node.Sub_00896BAC('dir', '');
            Idx := Sub_00893880(Name);
            if Idx = -1 then
            begin
              if not Sub_004C3188(Name) or (Sub_00892750(Name, True) = 0) then
                Node.Free
              else
                Sub_00893754(I, Name);
              FModified := True;
            end;
          end;
          for I := 0 to Mods.Sub_008959B0 - 1 do
          begin
            Node := Mods.Sub_00895D5C(I);
            Name := Node.Sub_00896BAC('dir', '');
            Dis := Node.Sub_008967B4('dis', False);
            Idx := Sub_00893880(Name);
            if (Idx >= 0) and (Idx < FItems.Count) and (I < FItems.Count) then
            begin
              TOSWModLib(FItems.List^[Idx]).FDisabled := Dis;
              if Dis then
                Dec(FFileCount, TOSWModLib(FItems.List^[Idx]).Sub_00892978);
              FItems.Sub_0089DEC0(Idx, I);
            end;
          end;
        end;
      end;
      Doc.Free;
    end;
    Sub_00893554;
  except
  end;
end;

function TOSWModLibrary.Sub_008940FC(const AFileName: AnsiString): AnsiString;
begin
  Result := StringReplace(Sub_004A17E8(AFileName), '\\', '\', [rfReplaceAll, rfIgnoreCase]);
  if (Length(Result) >= 2) and (Result[1] = '.') and (Result[2] = '\') then
    Delete(Result, 1, 2);
end;

function TOSWModLibrary.Sub_008941A4(const AFileName: AnsiString): Boolean;
var
  S: AnsiString;
  I: Integer;
  E: TOSWModLib;
begin
  S := Sub_008940FC(AFileName);
  if FDisabled then
    Result := False
  else if (FLastPath <> '') and SameText(S, FLastPath) then
    Result := (FLastIndex >= 0) and (FLastMod <> nil)
  else
  begin
    Result := False;
    FLastPath := S;
    FLastIndex := -1;
    FLastMod := nil;
    for I := FItems.Count - 1 downto 0 do
    begin
      E := TOSWModLib(FItems.List^[I]);
      if not E.FDisabled then
        FLastIndex := E.Sub_00892AB4(S);
      if FLastIndex >= 0 then
      begin
        FLastMod := E;
        Result := True;
        Exit;
      end;
    end;
  end;
end;

function TOSWModLibrary.Sub_0089428C(const AFileName: AnsiString; Mode: Word; InMemory: Boolean): TStream;
begin
  if Sub_008941A4(AFileName) then
    Result := FLastMod.Sub_00892B70(FLastIndex, Mode, InMemory)
  else
    Result := nil;
end;

procedure TOSWModLibrary.Sub_008942C4(AMod: TOSWModLib);
var
  I: Integer;
begin
  I := Sub_00893908(AMod);
  if (I > 0) and (I < FItems.Count) then
  begin
    FItems.Sub_0089DE54(I);
    FItems.Sub_0089DF80(0, AMod);
  end;
end;

procedure TOSWModLibrary.Sub_008942F8(const Path: AnsiString; List: TStrings);
var
  I: Integer;
begin
  for I := FItems.Count - 1 downto 0 do
    if not TOSWModLib(FItems.List^[I]).FDisabled then
      TOSWModLib(FItems.List^[I]).Sub_00893180(Path, List);
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TOSWModDat }

constructor TOSWModDat.Create(const AContentFolder: AnsiString; APublishedFileID: Int64);
begin
  inherited Create;
  ChangeNote := 'Version 1.0';
  PublishedFileID := UInt64(APublishedFileID);
  CreatorAppID := 0;
  ConsumerAppID := 0;
  ContentFolder := AContentFolder;
  PreviewFile := '';
  OwnerSteamID := 0;
  TimeCreated := 0;
  TimeUpdated := 0;
  Visibility := 2;
  Banned := False;
  Title := Sub_00892598(AContentFolder);
  Description := 'Description...';
  Metadata := '';
  Tags := TStringList.Create;
  FileName := '';
  FileSize := 0;
  PreviewFileSize := 0;
  URL := '';
  FileType := 0;
  AcceptedForUse := False;
end;

destructor TOSWModDat.Destroy;
begin
  Tags.Free;
  inherited Destroy;
end;

procedure TOSWModDat.Sub_008944C0(const AFileName: AnsiString);
var
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
begin
  try
    if AFileName <> '' then
    begin
      Parser := TOSWParserEx.Create;
      Node := Parser.Sub_00899DBC(nil, '', '', '');
      Node.Sub_008971C4('publishedfileid', IntToStr(Int64(PublishedFileID)));
      Node.Sub_008970B0('creatorappid', CreatorAppID);
      Node.Sub_008970B0('consumerappid', ConsumerAppID);
      Node.Sub_008971C4('contentfolder', ContentFolder);
      Node.Sub_008971C4('previewfile', PreviewFile);
      Node.Sub_008971C4('ownersteamid', IntToStr(Int64(OwnerSteamID)));
      Node.Sub_008970B0('timecreated', TimeCreated);
      Node.Sub_008970B0('timeupdated', TimeUpdated);
      Node.Sub_008970B0('visibility', Visibility);
      Node.Sub_00896E90('banned', Banned);
      Node.Sub_008971C4('title', Title);
      Node.Sub_00897C50('description', Description, True);
      Node.Sub_00897C50('metadata', Metadata, True);
      Node.Sub_008971C4('tags', Tags.CommaText);
      Node.Sub_008971C4('filename', FileName);
      Node.Sub_008970B0('filesize', FileSize);
      Node.Sub_008970B0('previewfilesize', PreviewFileSize);
      Node.Sub_008971C4('url', URL);
      Node.Sub_008970B0('filetype', FileType);
      Node.Sub_00896E90('acceptedforuse', AcceptedForUse);
      Node.Sub_00897C50('changenote', ChangeNote, True);
      Parser.Sub_0089940C(AFileName);
      Parser.Free;
    end;
  except
  end;
end;

procedure TOSWModDat.Sub_0089489C(const AFileName: AnsiString);
var
  D: TOSWParserEx;
  N: TOSWParserStruct;
begin
  try
    if Sub_004A1708(AFileName) then
    begin
      D := TOSWParserEx.Create;
      D.Sub_008990CC(AFileName);
      N := D.Sub_008990A4(0);
      if N <> nil then
      begin
        PublishedFileID := UInt64(StrToInt64Def(N.Sub_00896BAC('publishedfileid', ''), 0));
        CreatorAppID := N.Sub_00896A8C('creatorappid', 0);
        ConsumerAppID := N.Sub_00896A8C('consumerappid:', 0);
        ContentFolder := N.Sub_00896BAC('contentfolder', '');
        PreviewFile := N.Sub_00896BAC('previewfile', '');
        OwnerSteamID := UInt64(StrToInt64Def(N.Sub_00896BAC('ownersteamid', ''), 0));
        TimeCreated := N.Sub_00896A8C('timecreated', 0);
        TimeUpdated := N.Sub_00896A8C('timeupdated', 0);
        Visibility := N.Sub_00896A8C('visibility', 0);
        Banned := N.Sub_008967B4('banned', False);
        Title := N.Sub_00896BAC('title', '');
        Description := N.Sub_00897A90('description', '', True);
        Metadata := N.Sub_00897A90('metadata', '', True);
        Tags.CommaText := N.Sub_00896BAC('tags', '');
        FileName := N.Sub_00896BAC('filename', '');
        FileSize := N.Sub_00896A8C('filesize', 0);
        PreviewFileSize := N.Sub_00896A8C('previewfilesize', 0);
        URL := N.Sub_00896BAC('url', '');
        FileType := N.Sub_00896A8C('filetype', 0);
        AcceptedForUse := N.Sub_008967B4('acceptedforuse', False);
        ChangeNote := N.Sub_00897A90('changenote', '', True);
      end;
      { PORT: the original does not free the parser here (as in the binary) }
    end;
  except
  end;
end;

initialization
  vModLibraries := TPersistentObjectList.Create;

finalization
  Sub_0089151C(vModLibraries);

end.
