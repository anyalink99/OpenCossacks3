unit OSWMod;

interface
uses Classes, OSWPersistentClasses, OSWSerializer;


type

  TOSWModDat = class;
  TOSWModLib = class;
  TOSWModLibrary = class;

  TOSWModLib = class(TObject) // @size $20
  public
    FDirectory: AnsiString; // @offset $04
    FFileID: UInt64; // @offset $08
    FData: TOSWModDat; // @offset $10
    FDisabled: Boolean; // @offset $14
    FFiles: TStrings; // @offset $18
    FLibrary: TOSWModLibrary; // @offset $1C
    function GetModLastDir: AnsiString; // @addr $892900
    function GetCountOfFiles: Integer; // @addr $892978
    function FileExist(const Path: AnsiString): Boolean; // @addr $892A9C
    function FileIndex(const Path: AnsiString): Integer; // @addr $892AB4
    function IsRoot: Boolean; // @addr $893154
    procedure SetModDir(Path: AnsiString); // @addr $892914
    procedure SetDisabled(Value: Boolean); // @addr $892984
    constructor Create(AOwner: TOSWModLibrary; Path: AnsiString); // @addr $8929BC
    destructor Destroy; override; // @addr $892A5C
    procedure Clear; // @addr $892A90
    function FileStream(const Path: AnsiString; Mode: Word; InMemory: Boolean): TStream; overload; // @addr $892B44 @identity OpenFile
    function FileStream(Index: Integer; Mode: Word; InMemory: Boolean): TStream; overload; // @addr $892B70
    procedure Update; // @addr $892E98
    procedure LoadDat; // @addr $892EEC
    procedure SaveDat; // @addr $892FA4
    function ExistDat: Boolean; // @addr $893018
    procedure FreeDat; // @addr $893024
    function GetOrCreate: TOSWModDat; overload; // @addr $893048 @identity EnsureData
    function GetOrCreate(ID: UInt64): TOSWModDat; overload; // @addr $89307C @identity SetPublishedID
    function GetOrCreate(ID: UInt64; Content: AnsiString): TOSWModDat; overload; // @addr $8930C4 @identity SetPublishedContent
    function Index: Integer; // @addr $89316C
    procedure GetDir(const Mask: AnsiString; List: TStringList); // @addr $893180
    function GetFileByIndex(Index: Integer): AnsiString; // @unbound
    function Caption: AnsiString; // @unbound
  end;

  TOSWModLibrary = class(TObject) // @size $28
  public
    FLastIndex: Integer; // @offset $04
    FLastPath: AnsiString; // @offset $08
    FLastMod: TOSWModLib; // @offset $0C
    FDisabled: Boolean; // @offset $10
    FModified: Boolean; // @offset $11
    FFileCount: Integer; // @offset $14
    FIniFile: AnsiString; // @offset $18
    FRootDir: AnsiString; // @offset $1C
    FDatFile: AnsiString; // @offset $20
    FItems: TPersistentObjectList; // @offset $24
    function GetCount: Integer; // @addr $89339C
    function GetMod(Index: Integer): TOSWModLib; // @addr $8933A4
    procedure SaveToParser(Parser: TOSWParserStruct; Full: Boolean); // @addr $893AA0
    function FileExists(const Path: AnsiString): Boolean; // @addr $8941A4
    procedure SetRootDir(Path: AnsiString); // @addr $893300
    procedure Reload; // @addr $8933C0
    constructor Create(RootDirectory, IniFile: AnsiString); // @addr $8933D8
    destructor Destroy; override; // @addr $8934BC
    procedure Reset; // @addr $893538
    procedure PreIO; // @addr $893554
    procedure Clear; // @addr $893588
    function FindMod(ID: UInt64): TOSWModLib; overload; // @addr $8935A8 @identity FindByPublishedID
    function AddMod(Path: AnsiString): TOSWModLib; // @addr $8936E0
    function InsMod(Index: Integer; Path: AnsiString): TOSWModLib; // @addr $893754
    function RemMod(Item: TOSWModLib): Integer; // @addr $8937E4
    function IndexOf(Path: AnsiString): Integer; overload; // @addr $893880 @identity IndexOfDirectory
    function IndexOf(Item: TOSWModLib): Integer; overload; // @addr $893908
    procedure Update; // @addr $893914
    procedure SaveToFile(const FileName: AnsiString); // @addr $893DC4
    procedure LoadFromFile(const FileName: AnsiString); // @addr $893ED8
    function Normalize(const Path: AnsiString): AnsiString; // @addr $8940FC
    function FileStream(const Path: AnsiString; Mode: Word; InMemory: Boolean): TStream; // @addr $89428C
    procedure First(Item: TOSWModLib); // @addr $8942C4
    procedure GetDir(const Mask: AnsiString; List: TStringList); // @addr $8942F8
    function FindMod(Path: AnsiString; LastOnly: Boolean; ID: Integer): TOSWModLib; overload; // @addr $8935F4 @identity FindDirectory
    function FindMod(ID: UInt64; Root: Boolean): TOSWModLib; overload; // @unbound
    function FindMod(Path: AnsiString; LastOnly: Boolean): TOSWModLib; overload; // @unbound
    procedure Exchange(Index1, Index2: Integer); // @unbound
  end;

  TOSWModDat = class(TObject) // @size $60
  public
    FNote: AnsiString; // @offset $04
    FPublishedFileID: UInt64; // @offset $08
    FCreatorAppID: Cardinal; // @offset $10
    FConsumerAppID: Cardinal; // @offset $14
    FContentFolder: AnsiString; // @offset $18
    FPreviewFile: AnsiString; // @offset $1C
    FOwnerID: UInt64; // @offset $20
    FTimeCreated: Integer; // @offset $28
    FTimeUpdated: Integer; // @offset $2C
    FVisibility: Integer; // @offset $30
    FBanned: Boolean; // @offset $34
    FTitle: AnsiString; // @offset $38
    FDescription: AnsiString; // @offset $3C
    FMetadata: AnsiString; // @offset $40
    FTags: TStrings; // @offset $44
    FFileName: AnsiString; // @offset $48
    FFileSize: Integer; // @offset $4C
    FPreviewFileSize: Integer; // @offset $50
    FURL: AnsiString; // @offset $54
    FFileType: Integer; // @offset $58
    FAccepted: Boolean; // @offset $5C
    constructor Create(ID: UInt64; Content: AnsiString); // @addr $894334
    destructor Destroy; override; // @addr $894490
    procedure SaveToFile(const FileName: AnsiString); // @addr $8944C0
    procedure LoadFromFile(const FileName: AnsiString); // @addr $89489C
    procedure Assign(Source: TOSWModDat); // @unbound
  end;

function GetNumbModLibrary: Integer; // @unbound
function GetCurrModLibrary: TOSWModLibrary; // @unbound
function GetListModLibrary: TPersistentObjectList; overload; // @unbound
function GetListModLibrary(Index: Integer): TOSWModLibrary; overload; // @unbound
function IsDevicedPath(const Path: AnsiString): Boolean; // @unbound
function IsLocalPath(Path: AnsiString): Boolean; // @unbound
function ExtractRelativeDir(Path: AnsiString): AnsiString; // @addr $89262C
function IsAbsolutePath(const Path: AnsiString): Boolean; // @addr $892714
function IsRelativePath(const Path: AnsiString): Boolean; // @addr $892740
function ModsCountOfFiles: Integer; // @addr $89254C
function ModsCreateFileStream(const Path: AnsiString; Mode: Word; InMemory: Boolean): TStream; // @addr $892478
function ModsFileStreamExists(const Path: AnsiString): Boolean; // @addr $8924EC
function ExtractLastDir(const Path: AnsiString): AnsiString; // @addr $892598

function CountFilesInDir(Path: AnsiString; Recursive: Boolean): Integer; // @addr $892750
implementation

uses SysUtils, {$IFNDEF LINUX}OSWMisc, {$ENDIF}OSWCrossPlatform, OSWFileStream, OSWApplicationFileIO;

var
  ActiveModLibrary: TOSWModLibrary = nil; // @addr $8FB2F4
  ModLibraries: TPersistentObjectList = nil; // @addr $8FB2F8

function GetNumbModLibrary: Integer;
begin
  if ModLibraries <> nil then Result := ModLibraries.Count else Result := 0;
end;

function GetCurrModLibrary: TOSWModLibrary;
begin
  Result := ActiveModLibrary;
end;

function GetListModLibrary: TPersistentObjectList;
begin
  Result := ModLibraries;
end;

function GetListModLibrary(Index: Integer): TOSWModLibrary;
begin
  if (ActiveModLibrary <> nil) and (Index >= 0) and (Index < ModLibraries.Count) then
    Result := TOSWModLibrary(ModLibraries.List^[Index])
  else
    Result := nil;
end;

{ @routine $892478 ModsCreateFileStream }
function ModsCreateFileStream(const Path: AnsiString; Mode: Word; InMemory: Boolean): TStream;
var
  I: Integer;
begin
  if ActiveModLibrary <> nil then
  begin
    Result := ActiveModLibrary.FileStream(Path, Mode, InMemory);
    if (Result = nil) and (ModLibraries.Count > 1) then
      for I := ModLibraries.Count - 2 downto 0 do
      begin
        Result := TOSWModLibrary(ModLibraries.List^[I]).FileStream(Path, Mode, InMemory);
        if Result <> nil then Break;
      end;
  end
  else Result := nil;
end;
{ @end $892478 }

{ @routine $8924EC ModsFileStreamExists }
function ModsFileStreamExists(const Path: AnsiString): Boolean;
var
  I: Integer;
begin
  if ActiveModLibrary <> nil then
  begin
    Result := ActiveModLibrary.FileExists(Path);
    if not Result and (ModLibraries.Count > 1) then
      for I := ModLibraries.Count - 2 downto 0 do
      begin
        Result := TOSWModLibrary(ModLibraries.List^[I]).FileExists(Path);
        if Result then Break;
      end;
  end
  else Result := False;
end;
{ @end $8924EC }

{ @routine $89254C ModsCountOfFiles }
function ModsCountOfFiles: Integer;
var
  I: Integer;
begin
  if ModLibraries <> nil then
  begin
    Result := 0;
    for I := 0 to ModLibraries.Count - 1 do
      Result := Result + TOSWModLibrary(ModLibraries.List^[I]).FFileCount;
  end
  else if ActiveModLibrary <> nil then Result := ActiveModLibrary.FFileCount
  else Result := 0;
end;
{ @end $89254C }

{ @routine $892598 ExtractLastDir }
function ExtractLastDir(const Path: AnsiString): AnsiString;
begin
  Result := Path;
  if Length(Result) = 0 then Exit;
  while Result[Length(Result)] in ['/', '\'] do
    Delete(Result, Length(Result), Length(Result));
  Result := ExtractFileName(Result);
end;
{ @end $892598 }

{ @routine $89262C ExtractRelativeDir }
function ExtractRelativeDir(Path: AnsiString): AnsiString;
begin
  Result := Path;
  if Length(Result) <> 0 then
  begin
    if not (Result[Length(Result)] in [PathDelim]) then Result := Result + PathDelim;
    {$IFDEF LINUX}
    if IsAbsolutePath(Result) then
    {$ENDIF}
      Result := ExtractRelativePath(ExtractFilePath(ParamStr(0)), Result);
    while Result[Length(Result)] in ['/', '\'] do
      Delete(Result, Length(Result), Length(Result));
  end;
end;
{ @end $89262C }

{ @routine $892714 IsAbsolutePath }
function IsAbsolutePath(const Path: AnsiString): Boolean;
begin
  Result := ((Length(Path) > 0) and (Path[1] = PathDelim)) or
            ((Length(Path) > 1) and (Path[2] = {$IFDEF LINUX}''{$ELSE}':'{$ENDIF}));
end;
{ @end $892714 }

{ @routine $892740 IsRelativePath }
function IsRelativePath(const Path: AnsiString): Boolean;
begin
  Result := not IsAbsolutePath(Path);
end;
{ @end $892740 }

function IsDevicedPath(const Path: AnsiString): Boolean;
begin
  Result := (Length(Path) >= 2) and (UpCase(Path[1]) in ['A'..'Z']) and (Path[2] = ':');
end;

function IsLocalPath(Path: AnsiString): Boolean;
begin
  Result := (Pos(PathDelim + PathDelim, Path) <> 1) and
    (ExpandUNCFileName(Path) = ExpandFileName(Path));
end;

{ @routine $892750 CountFilesInDir }
function CountFilesInDir(Path: AnsiString; Recursive: Boolean): Integer;
var
  Search: TSearchRec;
begin
  try
    Result := 0;
    if OSWFindFirst(Path + PathDelim + '*', -1, Search) = 0 then
    begin
      repeat
        if (Search.Attr and faDirectory) = faDirectory then
        begin
          if Recursive and (Search.Name <> '.') and (Search.Name <> '..') then
            Result := Result + (CountFilesInDir(Path + PathDelim + Search.Name, Recursive));
        end
        else Inc(Result);
      until OSWFindNext(Search) <> 0;
      OSWFindClose(Search);
    end;
  except
  end;
end;
{ @end $892750 }

{ @routine $892900 TOSWModLib_GetModLastDir }
function TOSWModLib.GetModLastDir: AnsiString;
begin
  Result := ExtractLastDir(FDirectory);
end;
{ @end $892900 }

{ @routine $892914 TOSWModLib_SetModDir }
procedure TOSWModLib.SetModDir(Path: AnsiString);
begin
  FDirectory := ExtractRelativeDir(Path);
end;
{ @end $892914 }

{ @routine $892978 TOSWModLib_GetCountOfFiles }
function TOSWModLib.GetCountOfFiles: Integer;
begin
  Result := FFiles.Count;
end;
{ @end $892978 }

function TOSWModLib.GetFileByIndex(Index: Integer): AnsiString;
begin
  if (Index >= 0) and (Index < FFiles.Count) then Result := FFiles[Index] else Result := '';
end;

{ @routine $892984 TOSWModLib_SetDisabled }
procedure TOSWModLib.SetDisabled(Value: Boolean);
begin
  if Value <> FDisabled then
  begin
    FDisabled := Value;
    if FLibrary <> nil then
      if FDisabled then FLibrary.FFileCount := FLibrary.FFileCount - GetCountOfFiles
      else FLibrary.FFileCount := FLibrary.FFileCount + GetCountOfFiles;
  end;
end;
{ @end $892984 }

{ @routine $8929BC TOSWModLib_Create }
constructor TOSWModLib.Create(AOwner: TOSWModLibrary; Path: AnsiString);
begin
  FFileID := 0;
  FData := nil;
  FLibrary := AOwner;
  FFiles := TStringList.Create;
  SetModDir(Path);
  Update;
end;
{ @end $8929BC }

{ @routine $892A5C TOSWModLib_Destroy }
destructor TOSWModLib.Destroy;
begin
  FreeDat;
  FFiles.Free;
  inherited Destroy;
end;
{ @end $892A5C }

{ @routine $892A90 TOSWModLib_Clear }
procedure TOSWModLib.Clear;
begin
  FFiles.Clear;
end;
{ @end $892A90 }

{ @routine $892A9C TOSWModLib_FileExist }
function TOSWModLib.FileExist(const Path: AnsiString): Boolean;
begin
  Result := FileIndex(Path) > -1;
end;
{ @end $892A9C }

{ @routine $892AB4 TOSWModLib_FileIndex }
function TOSWModLib.FileIndex(const Path: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to FFiles.Count - 1 do
    if SameText(Path, FFiles[I]) then
    begin
      Result := I;
      Break;
    end;
end;
{ @end $892AB4 }

{ @routine $892B44 TOSWModLib_OpenFile }
function TOSWModLib.FileStream(const Path: AnsiString; Mode: Word; InMemory: Boolean): TStream; // @identity OpenFile
begin
  Result := FileStream(FileIndex(Path), Mode, InMemory);
end;
{ @end $892B44 }

{ @routine $892B70 TOSWModLib_FileStream }
function TOSWModLib.FileStream(Index: Integer; Mode: Word; InMemory: Boolean): TStream;
begin
  if (Index >= 0) and (Index < FFiles.Count) then
  begin
    if InMemory then Result := TOSWDMemoryStream.Create(FDirectory + PathDelim + FFiles[Index], Mode)
    else Result := TFileStream.Create(FDirectory + PathDelim + FFiles[Index], Mode);
  end
  else Result := nil;
end;
{ @end $892B70 }

{ @routine $892E98 TOSWModLib_Update }
procedure TOSWModLib.Update;

  // @nested $892C68 ScanModFiles
  procedure ScanModFiles(Path: AnsiString); // @addr $892C68
  var
    Prefix, AbsolutePath: AnsiString;
    Search: TSearchRec;
  begin
    if Path = '' then
    begin
      Prefix := '';
      AbsolutePath := FDirectory;
    end
    else
    begin
      Prefix := Path + PathDelim;
      AbsolutePath := FDirectory + PathDelim + Path;
    end;
    if OSWFindFirst(AbsolutePath + PathDelim + '*', -1, Search) = 0 then
    begin
      repeat
        if (Search.Attr and faDirectory) = faDirectory then
        begin
          if (Search.Name <> '.') and (Search.Name <> '..') then
            ScanModFiles(Prefix + Search.Name);
        end
        else if not SameText(Prefix + Search.Name, FLibrary.FDatFile) then
          FFiles.Add(Prefix + Search.Name);
      until OSWFindNext(Search) <> 0;
      OSWFindClose(Search);
    end;
  end;

begin
  try
    Clear;
    if FDirectory <> '' then
    begin
      ScanModFiles('');
      LoadDat;
    end;
  except
  end;
end;
{ @end $892E98 }

{ @routine $892EEC TOSWModLib_LoadDat }
procedure TOSWModLib.LoadDat;
begin
  if FastFileExists(FDirectory + PathDelim + FLibrary.FDatFile) then
  begin
    GetOrCreate;
    FData.LoadFromFile(FDirectory + PathDelim + FLibrary.FDatFile);
    FFileID := FData.FPublishedFileID;
  end
  else FreeDat;
end;
{ @end $892EEC }

{ @routine $892FA4 TOSWModLib_SaveDat }
procedure TOSWModLib.SaveDat;
begin
  if FData <> nil then FData.SaveToFile(FDirectory + PathDelim + FLibrary.FDatFile);
end;
{ @end $892FA4 }

{ @routine $893018 TOSWModLib_ExistDat }
function TOSWModLib.ExistDat: Boolean;
begin
  Result := FileExist(FLibrary.FDatFile);
end;
{ @end $893018 }

{ @routine $893024 TOSWModLib_FreeDat }
procedure TOSWModLib.FreeDat;
begin
  if FData <> nil then OSWCrossPlatform.FreeAndNil(FData);
  FFileID := 0;
end;
{ @end $893024 }

{ @routine $893048 TOSWModLib_EnsureData }
function TOSWModLib.GetOrCreate: TOSWModDat; // @identity EnsureData
begin
  if FData = nil then
  begin
    FFileID := 0;
    FData := TOSWModDat.Create(0, FDirectory);
  end;
  Result := FData;
end;
{ @end $893048 }

{ @routine $89307C TOSWModLib_SetPublishedID }
function TOSWModLib.GetOrCreate(ID: UInt64): TOSWModDat; // @identity SetPublishedID
begin
  if FData = nil then FData := TOSWModDat.Create(ID, FDirectory)
  else FData.FPublishedFileID := ID;
  FFileID := ID;
  Result := FData;
end;
{ @end $89307C }

{ @routine $8930C4 TOSWModLib_SetPublishedContent }
function TOSWModLib.GetOrCreate(ID: UInt64; Content: AnsiString): TOSWModDat; // @identity SetPublishedContent
begin
  if FData = nil then FData := TOSWModDat.Create(ID, Content)
  else
  begin
    FData.FPublishedFileID := ID;
    FData.FContentFolder := Content;
  end;
  FFileID := ID;
  Result := FData;
end;
{ @end $8930C4 }

{ @routine $893154 TOSWModLib_IsRoot }
function TOSWModLib.IsRoot: Boolean;
begin
  Result := Pos(FLibrary.FRootDir, FDirectory) = 1;
end;
{ @end $893154 }

function TOSWModLib.Caption: AnsiString;
begin
  if (FData = nil) or (FData.FTitle = '') then Result := FDirectory
  else Result := FData.FTitle + ' [' + FDirectory + ']';
end;

{ @routine $89316C TOSWModLib_Index }
function TOSWModLib.Index: Integer;
begin
  if FLibrary <> nil then Result := FLibrary.IndexOf(Self)
  else Result := -1;
end;
{ @end $89316C }

{ @routine $893180 TOSWModLib_GetDir }
procedure TOSWModLib.GetDir(const Mask: AnsiString; List: TStringList);
var
  I: Integer;
  Path, Extension, BaseName, Candidate, CandidateExt, CandidateBase, Name: AnsiString;
begin
  Path := LowerCase(ExtractFilePath({$IFDEF LINUX}OSWDirSeparators(Mask){$ELSE}Mask{$ENDIF}));
  Extension := LowerCase(ExtractFileExt({$IFDEF LINUX}OSWDirSeparators(Mask){$ELSE}Mask{$ENDIF}));
  BaseName := LowerCase(OSWExtractFileName({$IFDEF LINUX}OSWDirSeparators(Mask){$ELSE}Mask{$ENDIF}));
  for I := 0 to FFiles.Count - 1 do
  begin
    Candidate := LowerCase(FFiles[I]);
    if Pos(Path, Candidate) = 1 then
    begin
      CandidateExt := ExtractFileExt(Candidate);
      CandidateBase := OSWExtractFileName(Candidate);
      if ((Extension = '.*') or (Extension = CandidateExt)) and
         ((BaseName = '*') or (BaseName = CandidateBase)) then
      begin
        Name := ExtractFileName(FFiles[I]);
        if List.IndexOf(Name) = -1 then List.Add(Name);
      end;
    end;
  end;
end;
{ @end $893180 }

{ @routine $893300 TOSWModLibrary_SetRootDir }
procedure TOSWModLibrary.SetRootDir(Path: AnsiString);
begin
  FRootDir := StringReplace(OSWDirSeparators(Path), PathDelim + PathDelim, PathDelim, [rfReplaceAll, rfIgnoreCase]);
end;
{ @end $893300 }

{ @routine $89339C TOSWModLibrary_GetCount }
function TOSWModLibrary.GetCount: Integer;
begin
  Result := FItems.Count;
end;
{ @end $89339C }

{ @routine $8933A4 TOSWModLibrary_GetMod }
function TOSWModLibrary.GetMod(Index: Integer): TOSWModLib;
begin
  if (Index >= 0) and (Index < FItems.Count) then
    Result := TOSWModLib(FItems.List^[Index])
  else
    Result := nil;
end;
{ @end $8933A4 }

{ @routine $8933C0 TOSWModLibrary_Reload }
procedure TOSWModLibrary.Reload;
begin
  Update;
  LoadFromFile(FIniFile);
end;
{ @end $8933C0 }

{ @routine $8933D8 TOSWModLibrary_Create }
constructor TOSWModLibrary.Create(RootDirectory, IniFile: AnsiString);
begin
  FDisabled := False;
  FModified := False;
  ActiveModLibrary := Self;
  if ModLibraries <> nil then ModLibraries.Add(Self);
  FDatFile := 'mod.ini';
  FItems := TPersistentObjectList.Create;
  SetRootDir(RootDirectory);
  Update;
  LoadFromFile(IniFile);
end;
{ @end $8933D8 }

{ @routine $8934BC TOSWModLibrary_Destroy }
destructor TOSWModLibrary.Destroy;
begin
  Clear;
  FItems.Free;
  if ModLibraries <> nil then
  begin
    ModLibraries.Remove(Self);
    if ModLibraries.Count > 0 then
      ActiveModLibrary := TOSWModLibrary(ModLibraries.List^[ModLibraries.Count - 1])
    else ActiveModLibrary := nil;
  end
  else ActiveModLibrary := nil;
  inherited Destroy;
end;
{ @end $8934BC }

{ @routine $893538 TOSWModLibrary_Reset }
procedure TOSWModLibrary.Reset;
begin
  FLastIndex := -1;
  FLastPath := '';
  FLastMod := nil;
end;
{ @end $893538 }

{ @routine $893554 TOSWModLibrary_PreIO }
procedure TOSWModLibrary.PreIO;
begin
  if ModsCountOfFiles > 0 then
  begin
    vAFIOFileStreamCreate := ModsCreateFileStream;
    vAFIOFileStreamExists := ModsFileStreamExists;
  end
  else
  begin
    vAFIOFileStreamCreate := nil;
    vAFIOFileStreamExists := nil;
  end;
end;
{ @end $893554 }

{ @routine $893588 TOSWModLibrary_Clear }
procedure TOSWModLibrary.Clear;
begin
  Reset;
  FItems.Clean;
  FFileCount := 0;
  PreIO;
end;
{ @end $893588 }

{ @routine $8935A8 TOSWModLibrary_FindByPublishedID }
function TOSWModLibrary.FindMod(ID: UInt64): TOSWModLib; // @identity FindByPublishedID
var
  I: Integer;
  Item: TOSWModLib;
begin
  Result := nil;
  for I := 0 to FItems.Count - 1 do
  begin
    Item := TOSWModLib(FItems.List^[I]);
    if ID = Item.FFileID then
    begin
      Result := Item;
      Break;
    end;
  end;
end;
{ @end $8935A8 }

function TOSWModLibrary.FindMod(ID: UInt64; Root: Boolean): TOSWModLib;
var
  I: Integer;
  Item: TOSWModLib;
begin
  Result := nil;
  for I := 0 to FItems.Count - 1 do
  begin
    Item := TOSWModLib(FItems.List^[I]);
    if (ID = Item.FFileID) and (Item.IsRoot = Root) then
    begin
      Result := Item;
      Break;
    end;
  end;
end;

function TOSWModLibrary.FindMod(Path: AnsiString; LastOnly: Boolean): TOSWModLib;
var
  I: Integer;
  Item: TOSWModLib;
  SearchName, ItemName: AnsiString;
begin
  Result := nil;
  if LastOnly then SearchName := ExtractLastDir(Path) else SearchName := Path;
  for I := 0 to FItems.Count - 1 do
  begin
    Item := TOSWModLib(FItems.List^[I]);
    if LastOnly then ItemName := Item.GetModLastDir else ItemName := Item.FDirectory;
    if SameText(SearchName, ItemName) then
    begin
      Result := Item;
      Break;
    end;
  end;
end;

{ @routine $8935F4 TOSWModLibrary_FindDirectory }
function TOSWModLibrary.FindMod(Path: AnsiString; LastOnly: Boolean; ID: Integer): TOSWModLib; // @identity FindDirectory
var
  I: Integer;
  Item: TOSWModLib;
  SearchName, ItemName: AnsiString;
begin
  Result := nil;
  if LastOnly then SearchName := ExtractLastDir(Path) else SearchName := Path;
  for I := 0 to FItems.Count - 1 do
  begin
    Item := TOSWModLib(FItems.List^[I]);
    if LastOnly then ItemName := Item.GetModLastDir else ItemName := Item.FDirectory;
    if SameText(SearchName, ItemName) and (ID = Item.FFileID) then
    begin
      Result := Item;
      Break;
    end;
  end;
end;
{ @end $8935F4 }

{ @routine $8936E0 TOSWModLibrary_AddMod }
function TOSWModLibrary.AddMod(Path: AnsiString): TOSWModLib;
begin
  Reset;
  Result := TOSWModLib.Create(Self, Path);
  FItems.Add(Result);
  FFileCount := FFileCount + Result.GetCountOfFiles;
end;
{ @end $8936E0 }

{ @routine $893754 TOSWModLibrary_InsMod }
function TOSWModLibrary.InsMod(Index: Integer; Path: AnsiString): TOSWModLib;
begin
  if Index > FItems.Count then Result := AddMod(Path)
  else
  begin
    Reset;
    Result := TOSWModLib.Create(Self, Path);
    FItems.Insert(Index, Result);
    FFileCount := FFileCount + Result.GetCountOfFiles;
  end;
end;
{ @end $893754 }

{ @routine $8937E4 TOSWModLibrary_RemMod }
function TOSWModLibrary.RemMod(Item: TOSWModLib): Integer;
begin
  try
    Reset;
    Result := -1;
    if Item <> nil then
    begin
      if not Item.FDisabled then FFileCount := FFileCount - Item.GetCountOfFiles;
      if Item.IsRoot and OSWDirectoryExists(Item.FDirectory) then
        OSWCrossPlatform.DeleteDirectory(Item.FDirectory);
      Result := FItems.RemoveAndFree(Item);
      if FastFileExists(FIniFile) then SaveToFile(FIniFile);
    end;
  except
  end;
end;
{ @end $8937E4 }

{ @routine $893880 TOSWModLibrary_IndexOfDirectory }
function TOSWModLibrary.IndexOf(Path: AnsiString): Integer; // @identity IndexOfDirectory
var
  I: Integer;
  Item: TOSWModLib;
begin
  Result := -1;
  for I := 0 to FItems.Count - 1 do
  begin
    Item := TOSWModLib(FItems.List^[I]);
    if SameText(Path, Item.FDirectory) then
    begin
      Result := I;
      Break;
    end;
  end;
end;
{ @end $893880 }

{ @routine $893908 TOSWModLibrary_IndexOf }
function TOSWModLibrary.IndexOf(Item: TOSWModLib): Integer;
begin
  Result := FItems.IndexOf(Item);
end;
{ @end $893908 }

{ @routine $893914 TOSWModLibrary_Update }
procedure TOSWModLibrary.Update;
var
  Mask: AnsiString;
  Search: TSearchRec;
begin
  try
    Clear;
    Mask := FRootDir + PathDelim + '*';
    if OSWFindFirst(Mask, -1, Search) = 0 then
    begin
      repeat
        if ((Search.Attr and faDirectory) = faDirectory) and (Search.Name <> '.') and (Search.Name <> '..') then
          AddMod(FRootDir + PathDelim + Search.Name);
      until OSWFindNext(Search) <> 0;
      OSWFindClose(Search);
    end;
    PreIO;
  except
  end;
end;
{ @end $893914 }

{ @routine $893AA0 TOSWModLibrary_SaveToParser }
procedure TOSWModLibrary.SaveToParser(Parser: TOSWParserStruct; Full: Boolean);
var
  I: Integer;
  Item: TOSWModLib;
  Mods, Node: TOSWParserStruct;
begin
  try
    Mods := Parser.AddChild('mods');
    for I := 0 to FItems.Count - 1 do
    begin
      Item := TOSWModLib(FItems.List^[I]);
      Node := Mods.AddChild('*');
      Node.WriteAsString('tag', SysUtils.IntToStr(Int64(Item.FFileID)));
      Node.WriteAsBoolean('dis', Item.FDisabled);
      Node.WriteAsString('dir', Item.FDirectory);
      if Item.FData <> nil then Node.WriteAsString('tit', Item.FData.FTitle);
      if Full and (Item.FData <> nil) then
      begin
        Node.WriteAsString('ownersteamid', SysUtils.IntToStr(Int64(Item.FData.FOwnerID)));
        Node.WriteAsInteger('timecreated', Item.FData.FTimeCreated);
        Node.WriteAsInteger('timeupdated', Item.FData.FTimeUpdated);
        Node.WriteAsInteger('visibility', Item.FData.FVisibility);
        Node.WriteAsBoolean('banned', Item.FData.FBanned);
        Node.WriteAsStrings('description', Item.FData.FDescription, True);
        Node.WriteAsString('tags', Item.FData.FTags.CommaText);
        Node.WriteAsString('url', Item.FData.FURL);
        Node.WriteAsBoolean('acceptedforuse', Item.FData.FAccepted);
        Node.WriteAsStrings('changenote', Item.FData.FNote, True);
      end;
    end;
  except
  end;
end;
{ @end $893AA0 }

{ @routine $893DC4 TOSWModLibrary_SaveToFile }
procedure TOSWModLibrary.SaveToFile(const FileName: AnsiString);
var
  I: Integer;
  Item: TOSWModLib;
  Parser: TOSWParserEx;
  Root, Mods, Node: TOSWParserStruct;
begin
  try
    if FileName <> '' then
    begin
      Parser := TOSWParserEx.Create;
      Root := Parser.AddSection(nil, '', '', '');
      Mods := Root.AddChild('mods');
      for I := 0 to FItems.Count - 1 do
      begin
        Item := TOSWModLib(FItems.List^[I]);
        Node := Mods.AddChild('*');
        Node.WriteAsString('dir', Item.FDirectory);
        Node.WriteAsBoolean('dis', Item.FDisabled);
      end;
      Parser.SaveToFile(FileName);
      Parser.Free;
      FModified := False;
    end;
  except
  end;
end;
{ @end $893DC4 }

{ @routine $893ED8 TOSWModLibrary_LoadFromFile }
procedure TOSWModLibrary.LoadFromFile(const FileName: AnsiString);
var
  Path: AnsiString;
  Disabled: Boolean;
  I, Index, ModCount: Integer;
  Parser: TOSWParserEx;
  Node, Mods: TOSWParserStruct;
begin
  try
    FIniFile := FileName;
    if FastFileExists(FIniFile) then
    begin
      Parser := TOSWParserEx.Create;
      Parser.LoadFromFile(FIniFile);
      if Parser.GetSection(0) <> nil then
      begin
        Mods := Parser.GetSection(0).GetChild('mods');
        if Mods <> nil then
        begin
          ModCount := Mods.GetCount;
          for I := ModCount - 1 downto 0 do
          begin
            Node := Mods.GetChildByIndex(I);
            Path := Node.ReadAsString('dir', '');
            Index := IndexOf(Path);
            if Index = -1 then
            begin
              if not OSWDirectoryExists(Path) or (CountFilesInDir(Path, True) = 0) then Node.Free
              else InsMod(I, Path);
              FModified := True;
            end;
          end;
          ModCount := Mods.GetCount;
          for I := 0 to ModCount - 1 do
          begin
            Node := Mods.GetChildByIndex(I);
            Path := Node.ReadAsString('dir', '');
            Disabled := Node.ReadAsBoolean('dis', False);
            Index := IndexOf(Path);
            if (Index >= 0) and (Index < FItems.Count) and (I < FItems.Count) then
            begin
              TOSWModLib(FItems.List^[Index]).FDisabled := Disabled;
              if Disabled then FFileCount := FFileCount - TOSWModLib(FItems.List^[Index]).GetCountOfFiles;
              FItems.Exchange(Index, I);
            end;
          end;
        end;
      end;
      Parser.Free;
    end;
    PreIO;
  except
  end;
end;
{ @end $893ED8 }

{ @routine $8940FC TOSWModLibrary_Normalize }
function TOSWModLibrary.Normalize(const Path: AnsiString): AnsiString;
begin
  Result := StringReplace(OSWDirSeparators(Path), PathDelim + PathDelim, PathDelim, [rfReplaceAll, rfIgnoreCase]);
  if (Length(Result) >= 2) and (Result[1] = '.') and (Result[2] = PathDelim) then
    Delete(Result, 1, 2);
end;
{ @end $8940FC }

{ @routine $8941A4 TOSWModLibrary_FileExists }
function TOSWModLibrary.FileExists(const Path: AnsiString): Boolean;
var
  I: Integer;
  FileName: AnsiString;
  Item: TOSWModLib;
begin
  FileName := Normalize(Path);
  if FDisabled then Result := False
  else if (FLastPath <> '') and SameText(FileName, FLastPath) then
    Result := (FLastIndex >= 0) and (FLastMod <> nil)
  else
  begin
    Result := False;
    FLastPath := FileName;
    FLastIndex := -1;
    FLastMod := nil;
    for I := FItems.Count - 1 downto 0 do
    begin
      Item := TOSWModLib(FItems.List^[I]);
      if not Item.FDisabled then FLastIndex := Item.FileIndex(FileName);
      if FLastIndex >= 0 then
      begin
        FLastMod := Item;
        Result := True;
        Break;
      end;
    end;
  end;
end;
{ @end $8941A4 }

{ @routine $89428C TOSWModLibrary_FileStream }
function TOSWModLibrary.FileStream(const Path: AnsiString; Mode: Word; InMemory: Boolean): TStream;
begin
  if FileExists(Path) then Result := FLastMod.FileStream(FLastIndex, Mode, InMemory)
  else Result := nil;
end;
{ @end $89428C }

{ @routine $8942C4 TOSWModLibrary_First }
procedure TOSWModLibrary.First(Item: TOSWModLib);
var
  Index: Integer;
begin
  Index := IndexOf(Item);
  if (Index > 0) and (Index < FItems.Count) then
  begin
    FItems.Delete(Index);
    FItems.Insert(0, Item);
  end;
end;
{ @end $8942C4 }

procedure TOSWModLibrary.Exchange(Index1, Index2: Integer);
begin
  if (Index1 >= 0) and (Index1 < FItems.Count) and
     (Index2 >= 0) and (Index2 < FItems.Count) then FItems.Exchange(Index1, Index2);
end;

{ @routine $8942F8 TOSWModLibrary_GetDir }
procedure TOSWModLibrary.GetDir(const Mask: AnsiString; List: TStringList);
var
  I: Integer;
  Item: TOSWModLib;
begin
  for I := FItems.Count - 1 downto 0 do
  begin
    Item := TOSWModLib(FItems.List^[I]);
    if not Item.FDisabled then Item.GetDir(Mask, List);
  end;
end;
{ @end $8942F8 }

{ @routine $894334 TOSWModDat_Create }
constructor TOSWModDat.Create(ID: UInt64; Content: AnsiString);
begin
  FNote := 'Version 1.0';
  FPublishedFileID := ID;
  FCreatorAppID := 0;
  FConsumerAppID := 0;
  FContentFolder := Content;
  FPreviewFile := '';
  FOwnerID := 0;
  FTimeCreated := 0;
  FTimeUpdated := 0;
  FVisibility := 2;
  FBanned := False;
  FTitle := ExtractLastDir(Content);
  FDescription := 'Description...';
  FMetadata := '';
  FTags := TStringList.Create;
  FFileName := '';
  FFileSize := 0;
  FPreviewFileSize := 0;
  FURL := '';
  FFileType := 0;
  FAccepted := False;
end;
{ @end $894334 }

{ @routine $894490 TOSWModDat_Destroy }
destructor TOSWModDat.Destroy;
begin
  FTags.Free;
  inherited Destroy;
end;
{ @end $894490 }

procedure TOSWModDat.Assign(Source: TOSWModDat);
begin
  if Source <> nil then
  begin
    FNote := Source.FNote;
    FPublishedFileID := Source.FPublishedFileID;
    FCreatorAppID := Source.FCreatorAppID;
    FConsumerAppID := Source.FConsumerAppID;
    FContentFolder := Source.FContentFolder;
    FPreviewFile := Source.FPreviewFile;
    FOwnerID := Source.FOwnerID;
    FTimeCreated := Source.FTimeCreated;
    FTimeUpdated := Source.FTimeUpdated;
    FVisibility := Source.FVisibility;
    FBanned := Source.FBanned;
    FTitle := Source.FTitle;
    FDescription := Source.FDescription;
    FMetadata := Source.FMetadata;
    FTags.Text := Source.FTags.Text;
    FFileName := Source.FFileName;
    FFileSize := Source.FFileSize;
    FPreviewFileSize := Source.FPreviewFileSize;
    FURL := Source.FURL;
    FFileType := Source.FFileType;
    FAccepted := Source.FAccepted;
  end;
end;

{ @routine $8944C0 TOSWModDat_SaveToFile }
procedure TOSWModDat.SaveToFile(const FileName: AnsiString);
var
  UnusedIndex: Integer;
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
begin
  try
    if FileName <> '' then
    begin
      Parser := TOSWParserEx.Create;
      Node := Parser.AddSection(nil, '', '', '');
      Node.WriteAsString('publishedfileid', SysUtils.IntToStr(Int64(FPublishedFileID)));
      Node.WriteAsInteger('creatorappid', FCreatorAppID);
      Node.WriteAsInteger('consumerappid', FConsumerAppID);
      Node.WriteAsString('contentfolder', FContentFolder);
      Node.WriteAsString('previewfile', FPreviewFile);
      Node.WriteAsString('ownersteamid', SysUtils.IntToStr(Int64(FOwnerID)));
      Node.WriteAsInteger('timecreated', FTimeCreated);
      Node.WriteAsInteger('timeupdated', FTimeUpdated);
      Node.WriteAsInteger('visibility', FVisibility);
      Node.WriteAsBoolean('banned', FBanned);
      Node.WriteAsString('title', FTitle);
      Node.WriteAsStrings('description', FDescription, True);
      Node.WriteAsStrings('metadata', FMetadata, True);
      Node.WriteAsString('tags', FTags.CommaText);
      Node.WriteAsString('filename', FFileName);
      Node.WriteAsInteger('filesize', FFileSize);
      Node.WriteAsInteger('previewfilesize', FPreviewFileSize);
      Node.WriteAsString('url', FURL);
      Node.WriteAsInteger('filetype', FFileType);
      Node.WriteAsBoolean('acceptedforuse', FAccepted);
      Node.WriteAsStrings('changenote', FNote, True);
      Parser.SaveToFile(FileName);
      Parser.Free;
    end;
  except
  end;
end;
{ @end $8944C0 }

{ @routine $89489C TOSWModDat_LoadFromFile }
procedure TOSWModDat.LoadFromFile(const FileName: AnsiString);
var
  UnusedIndex: Integer;
  Parser: TOSWParserEx;
  Node: TOSWParserStruct;
begin
  try
    if FastFileExists(FileName) then
    begin
      Parser := TOSWParserEx.Create;
      Parser.LoadFromFile(FileName);
      Node := Parser.GetSection(0);
      if Node <> nil then
      begin
        FPublishedFileID := StrToInt64Def(Node.ReadAsString('publishedfileid', ''), 0);
        FCreatorAppID := Node.ReadAsInteger('creatorappid', 0);
        FConsumerAppID := Node.ReadAsInteger('consumerappid:', 0);
        FContentFolder := Node.ReadAsString('contentfolder', '');
        FPreviewFile := Node.ReadAsString('previewfile', '');
        FOwnerID := StrToInt64Def(Node.ReadAsString('ownersteamid', ''), 0);
        FTimeCreated := Node.ReadAsInteger('timecreated', 0);
        FTimeUpdated := Node.ReadAsInteger('timeupdated', 0);
        FVisibility := Node.ReadAsInteger('visibility', 0);
        FBanned := Node.ReadAsBoolean('banned', False);
        FTitle := Node.ReadAsString('title', '');
        FDescription := Node.ReadAsStrings('description', '', True);
        FMetadata := Node.ReadAsStrings('metadata', '', True);
        FTags.CommaText := Node.ReadAsString('tags', '');
        FFileName := Node.ReadAsString('filename', '');
        FFileSize := Node.ReadAsInteger('filesize', 0);
        FPreviewFileSize := Node.ReadAsInteger('previewfilesize', 0);
        FURL := Node.ReadAsString('url', '');
        FFileType := Node.ReadAsInteger('filetype', 0);
        FAccepted := Node.ReadAsBoolean('acceptedforuse', False);
        FNote := Node.ReadAsStrings('changenote', '', True);
      end;
    end;
  except
  end;
end;
{ @end $89489C }

// @unit-initialization $894D2C
initialization
  ModLibraries := TPersistentObjectList.Create;
// @unit-finalization $894CF0
finalization
  OSWCrossPlatform.FreeAndNil(ModLibraries);
end.
