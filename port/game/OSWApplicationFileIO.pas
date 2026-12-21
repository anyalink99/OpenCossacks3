unit OSWApplicationFileIO;
{$I oc3.inc}

{ Application file IO of the game (GLScene ApplicationFileIO fork): the file stream factory and file exists test that
  first ask the installed callbacks, then the active TOSWApplicationFileIO (pak archives, dlcs and mods), then the
  disk; and TDataFile, the root of loadable data files.
  Unit globals in image order: ModsDirectory 0x8F4D2C, ModsIniFile 0x8F4D30, DlcsDirectory 0x8F4D34,
  DlcsIniFile 0x8F4D38, vAFIOCreateFileStream 0x8F4D3C, vAFIOFileStreamExists 0x8F4D40, vAFIO 0x8F4D44,
  vAFIOActive 0x8F4D48. }

interface

uses Classes, SysUtils, OSWFileStream, OSWZipFile, OSWPak, OSWMod, debug;

const
  { Delphi 7 fmCreate; the mode is passed through unchanged (FPC's fmCreate bits are contained in it) }
  fmCreateD7 = $FFFF;

type
  TAFIOCreateFileStream = function(const FileName: AnsiString; Mode: Word; InMemory: Boolean): TStream;
  TAFIOFileStreamExists = function(const FileName: AnsiString): Boolean;

  TDataFileCapability = (dfcRead, dfcWrite);
  TDataFileCapabilities = set of TDataFileCapability;

  { TOSWApplicationFileIO (VMT 0x4C2F0C, size 0x40) }
  TOSWApplicationFileIO = class(TComponent)
  public
    FDlcs: TOSWModLibrary;               { 30 }
    FMods: TOSWModLibrary;               { 34 }
    FPaks: TOSWPakCollection;            { 38 }
    FBaseDirectory: AnsiString;          { 3C }
    constructor Create(AOwner: TComponent); override;                 { 0x4C37DC }
    destructor Destroy; override;                                     { 0x4C390C }
    { VMT slot 0x30: releases the previous active instance (its body is TObject.Free) }
    procedure Sub_004C3984; virtual;
    procedure Sub_004C3960;                                           { reload paks, dlcs and mods }
    function Sub_004C398C(const FileName: AnsiString; Mode: Word; InMemory: Boolean): TStream; { open from paks }
    function Sub_004C39A8(const FileName: AnsiString): Boolean;       { exists on disk or in paks }
    procedure Sub_004C39CC(List: TStrings);                           { add pak files }
    procedure SetBaseDirectory(const Dir: AnsiString; Recurse: Boolean); { 0x4C3C90 }
    procedure Sub_004C3C90(const Dir: AnsiString; Recurse: Boolean);
    procedure Sub_004C3CF8(const Path: AnsiString; List: TStrings);   { list files of paks, dlcs, mods }
  published
    property DlcLibrary: TOSWModLibrary read FDlcs;
    property ModLibrary: TOSWModLibrary read FMods;
    property PakCollect: TOSWPakCollection read FPaks;
  end;

  TDataFile = class;
  TDataFileClass = class of TDataFile;

  { TDataFile (VMT 0x4C3060) }
  TDataFile = class(TPersistent)
  private
    FOwner: TPersistent;                 { 04 }
    FResourceName: String;               { 08 }
  protected
    function GetOwner: TPersistent; override;                         { 0x4C3D9C }
  public
    constructor Create(AOwner: TPersistent); virtual;                 { slot 0x0C, 0x4C3D2C }
    destructor Destroy; override;                                     { 0x4C3D68 }
    class function Capabilities: TDataFileCapabilities; virtual;      { slot 0x10, 0x4C3D90 }
    function CreateCopy(AOwner: TPersistent): TDataFile; virtual;     { slot 0x14, 0x4C3DA0 }
    procedure LoadFromFile(const FileName: String); virtual;          { slot 0x18, 0x4C3DC0 }
    procedure SaveToFile(const FileName: String); virtual;            { slot 0x1C, 0x4C3E5C }
    procedure LoadFromStream(Stream: TStream); virtual; abstract;     { slot 0x20 }
    { PORT: slot 0x24 is abstract in the image and has no name evidence }
    procedure Slot24(Stream: TStream); virtual; abstract;             { slot 0x24 }
    procedure SaveToStream(Stream: TStream); virtual;                 { slot 0x28, 0x4C3EF8 }
    function Sub_004C3D9C: TPersistent;
    function Sub_004C3DA0(AOwner: TPersistent): TDataFile;
    procedure Sub_004C3DC0(const FileName: String);
    procedure Sub_004C3E5C(const FileName: String);
    procedure Sub_004C3EF8(Stream: TStream);
    property ResourceName: String read FResourceName write FResourceName;
  end;

var
  ModsDirectory: AnsiString = 'mods';                                 { 8F4D2C }
  ModsIniFile: AnsiString = 'mods.ini';                               { 8F4D30 }
  DlcsDirectory: AnsiString = 'dlcs';                                 { 8F4D34 }
  DlcsIniFile: AnsiString = 'dlcs.ini';                               { 8F4D38 }
  vAFIOCreateFileStream: TAFIOCreateFileStream = nil;                 { 8F4D3C }
  vAFIOFileStreamExists: TAFIOFileStreamExists = nil;                 { 8F4D40 }
  vAFIO: TOSWApplicationFileIO = nil;                                 { 8F4D44 }
  vAFIOActive: TOSWApplicationFileIO = nil;                           { 8F4D48 }

function Sub_004C3128(const FileName: AnsiString): AnsiString;        { file name without extension }
function Sub_004C3180(const OldName, NewName: AnsiString): Boolean;    { RenameFile }
function Sub_004C3188(const Dir: AnsiString): Boolean;                 { DirectoryExists }
function Sub_004C3190(const Dir: AnsiString): Boolean;                 { CreateDir }
function Sub_004C3198(const Path: AnsiString; Attr: Integer; out F: TSearchRec): Integer; { FindFirst }
function Sub_004C31C4(var F: TSearchRec): Integer;                     { FindNext }
procedure Sub_004C31CC(var F: TSearchRec);                             { FindClose }
procedure Sub_004C31D4(Stream: TStream; Count: Integer);               { write Count zero bytes }
function Sub_004C322C(Dir: AnsiString): Boolean;                       { force directories }
function Sub_004C32FC(const FileName: AnsiString; Mode: Word; InMemory: Boolean): TStream; { CreateFileStream }
function Sub_004C3460(const FileName: AnsiString; Mode: Word; InMemory: Boolean): TStream; { CreateFileZipStream }
function Sub_004C3618(const FileName: AnsiString): Boolean;            { FileStreamExists }
function Sub_004C36D8(const Path: AnsiString; List: TStrings): Integer; { file list of disk and archives }
function Sub_004C3FAC: Boolean;                                        { ApplicationFileIODefined }
function Sub_004C3FB8: TOSWApplicationFileIO;                          { the application file IO }

implementation

{ ---------------------------------------------------------------------------------------------------------------- }

function Sub_004C3128(const FileName: AnsiString): AnsiString;
var
  I: Integer;
  C: AnsiChar;
begin
  Result := ExtractFileName(FileName);
  for I := Length(Result) downto 1 do
  begin
    C := Result[I];
    if C in ['/', ':', '\'] then Exit;
    if C = '.' then
    begin
      Delete(Result, I, Length(Result));
      Exit;
    end;
  end;
end;

function Sub_004C3180(const OldName, NewName: AnsiString): Boolean;
begin
  Result := RenameFile(OldName, NewName);
end;

function Sub_004C3188(const Dir: AnsiString): Boolean;
begin
  Result := DirectoryExists(Dir);
end;

function Sub_004C3190(const Dir: AnsiString): Boolean;
begin
  Result := CreateDir(Dir);
end;

function Sub_004C3198(const Path: AnsiString; Attr: Integer; out F: TSearchRec): Integer;
begin
  Result := FindFirst(Path, Attr, F);
end;

function Sub_004C31C4(var F: TSearchRec): Integer;
begin
  Result := FindNext(F);
end;

procedure Sub_004C31CC(var F: TSearchRec);
begin
  FindClose(F);
end;

procedure Sub_004C31D4(Stream: TStream; Count: Integer);
var
  Zero, I: LongInt;
begin
  Zero := 0;
  for I := Count div 4 downto 1 do Stream.Write(Zero, 4);
  I := Count mod 4;
  if I > 0 then Stream.Write(Zero, I);
end;

function Sub_004C322C(Dir: AnsiString): Boolean;
begin
  Result := True;
  if Dir <> '' then
  begin
    Dir := ExcludeTrailingPathDelimiter(OSWFileStream.Sub_004A17E8(Dir));
    if (Length(Dir) < 3) or Sub_004C3188(Dir) or (ExtractFilePath(Dir) = Dir) then Exit;
    Result := Sub_004C322C(ExtractFilePath(Dir)) and Sub_004C3190(Dir);
  end;
end;

function Sub_004C32FC(const FileName: AnsiString; Mode: Word; InMemory: Boolean): TStream;
begin
  Result := nil;
  try
    if Assigned(vAFIOCreateFileStream) then
      Result := vAFIOCreateFileStream(FileName, Mode, InMemory);
    if Result = nil then
    begin
      if vAFIOActive <> nil then
        Result := vAFIOActive.Sub_004C398C(FileName, Mode, InMemory);
      if Result = nil then
      begin
        if (Mode and 1) <> 0 then
          Sub_004C322C(ExtractFilePath(FileName));
        if InMemory then
          Result := TOSWDMemoryStream.Create(OSWFileStream.Sub_004A17E8(FileName), Mode)
        else
          Result := TFileStream.Create(OSWFileStream.Sub_004A17E8(FileName), Mode);
      end;
    end;
  except
    Result.Free;
    Result := nil;
  end;
  if Result = nil then
    debug.Sub_008CECB0('CreateFileStream: ' + FileName);
end;

function Sub_004C3460(const FileName: AnsiString; Mode: Word; InMemory: Boolean): TStream;
begin
  Result := nil;
  try
    if Assigned(vAFIOCreateFileStream) then
      Result := vAFIOCreateFileStream(FileName, Mode, InMemory);
    if Result = nil then
    begin
      if Assigned(vAFIOActive) then
        Result := vAFIOActive.Sub_004C398C(FileName, Mode, InMemory);
      if Result = nil then
        if (Mode and 1) <> 0 then
        begin
          Sub_004C322C(ExtractFilePath(FileName));
          Result := TOSWZipWriter.Create(OSWFileStream.Sub_004A17E8(FileName));
        end
        else if InMemory then
          Result := TOSWDMemoryStream.Create(OSWFileStream.Sub_004A17E8(FileName), Mode)
        else
          Result := TFileStream.Create(OSWFileStream.Sub_004A17E8(FileName), Mode);
    end;
    if (Mode and 1) = 0 then
      if OSWZipFile.Sub_004A1340(Result) then
        Result := TOSWZipReader.Create(Result, True);
  except
    Result.Free;
    Result := nil;
  end;
  if Result = nil then
    debug.Sub_008CECB0('CreateFileZipStream: ' + FileName);
end;

function Sub_004C3618(const FileName: AnsiString): Boolean;
begin
  Result := False;
  if FileName <> '' then
  begin
    if Assigned(vAFIOFileStreamExists) then
      Result := vAFIOFileStreamExists(FileName);
    if not Result then
    begin
      if vAFIOActive <> nil then
        Result := vAFIOActive.Sub_004C39A8(FileName);
      if not Result then
        Result := OSWFileStream.Sub_004A1708(FileName);
    end;
    if not Result then
      debug.Sub_008CECB0('FileStreamExists: ' + FileName);
  end;
end;

function Sub_004C36D8(const Path: AnsiString; List: TStrings): Integer;
var
  SR: TSearchRec;
begin
  try
    List.Clear;
    if Sub_004C3198(Path, faAnyFile, SR) = 0 then
    begin
      repeat
        if (SR.Attr and faDirectory) <> faDirectory then
          List.Add(SR.Name);
      until Sub_004C31C4(SR) <> 0;
      Sub_004C31CC(SR);
    end;
    if vAFIOActive <> nil then
      vAFIOActive.Sub_004C3CF8(Path, List);
  finally
    Result := List.Count;
  end;
end;

function Sub_004C3FAC: Boolean;
begin
  Result := vAFIO <> nil;
end;

function Sub_004C3FB8: TOSWApplicationFileIO;
begin
  Result := vAFIO;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TOSWApplicationFileIO }

constructor TOSWApplicationFileIO.Create(AOwner: TComponent);
begin
  FBaseDirectory := '';
  DefaultFormatSettings.DecimalSeparator := ',';
  vAFIO := Self;
  inherited Create(AOwner);
  if vAFIOActive <> nil then vAFIOActive.Sub_004C3984;
  vAFIOActive := Self;
  FPaks := TOSWPakCollection.Create;
  FDlcs := TOSWModLibrary.Create(DlcsDirectory, DlcsDirectory + '\' + DlcsIniFile);
  FMods := TOSWModLibrary.Create(ModsDirectory, ModsDirectory + '\' + ModsIniFile);
end;

destructor TOSWApplicationFileIO.Destroy;
begin
  if Self = vAFIOActive then
    vAFIOActive := nil;
  FPaks.Free;
  FMods.Free;
  FDlcs.Free;
  vAFIO := nil;
  inherited Destroy;
end;

procedure TOSWApplicationFileIO.Sub_004C3984;
begin
  Free;
end;

procedure TOSWApplicationFileIO.Sub_004C3960;
begin
  SetBaseDirectory(FBaseDirectory, False);
  FDlcs.Sub_008933C0;
  FMods.Sub_008933C0;
end;

function TOSWApplicationFileIO.Sub_004C398C(const FileName: AnsiString; Mode: Word; InMemory: Boolean): TStream;
begin
  if (Mode and 3) = 0 then
    Result := FPaks.Sub_0089CE80(FileName, InMemory)
  else
    Result := nil;
end;

function TOSWApplicationFileIO.Sub_004C39A8(const FileName: AnsiString): Boolean;
begin
  Result := OSWFileStream.Sub_004A1708(FileName);
  if not Result then Result := FPaks.Sub_0089CEE4(FileName) <> nil;
end;

procedure TOSWApplicationFileIO.Sub_004C39CC(List: TStrings);
var
  I, N: Integer;
begin
  if List = nil then Exit;
  N := List.Count;
  for I := 0 to N - 1 do
    FPaks.Sub_0089CDF4(List[I]);
end;

procedure TOSWApplicationFileIO.SetBaseDirectory(const Dir: AnsiString; Recurse: Boolean);

  { 0x4C3A4C: adds the .pak files of Path (and, when Recurse, of its sub directories) to List }
  procedure AddPaks(const Path: AnsiString; List: TStrings);
  var
    SR: TSearchRec;
    P: AnsiString;
  begin
    P := OSWFileStream.Sub_004A17E8(Path);
    if Sub_004C3198(StringReplace(P + '\' + '*', '\\', '\', [rfReplaceAll, rfIgnoreCase]), -1, SR) = 0 then
    begin
      repeat
        if (SR.Attr and faDirectory) = faDirectory then
        begin
          if (SR.Name <> '.') and (SR.Name <> '..') and Recurse then
            AddPaks(P + '\' + SR.Name + '\', List);
        end
        else if SameText('.pak', ExtractFileExt(SR.Name)) then
          List.Add(P + SR.Name);
      until Sub_004C31C4(SR) <> 0;
      Sub_004C31CC(SR);
    end;
  end;

var
  L: TStringList;
begin
  FBaseDirectory := Dir;
  L := TStringList.Create;
  L.CaseSensitive := False;
  L.Sorted := True;
  L.BeginUpdate;
  AddPaks(Dir, L);
  L.EndUpdate;
  Sub_004C39CC(L);
  L.Free;
end;

procedure TOSWApplicationFileIO.Sub_004C3C90(const Dir: AnsiString; Recurse: Boolean);
begin
  SetBaseDirectory(Dir, Recurse);
end;

procedure TOSWApplicationFileIO.Sub_004C3CF8(const Path: AnsiString; List: TStrings);
begin
  FPaks.Sub_0089CF24(Path, List);
  FDlcs.Sub_008942F8(Path, List);
  FMods.Sub_008942F8(Path, List);
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TDataFile }

constructor TDataFile.Create(AOwner: TPersistent);
begin
  inherited Create;
  FOwner := AOwner;
end;

destructor TDataFile.Destroy;
begin
  inherited;
end;

class function TDataFile.Capabilities: TDataFileCapabilities;
begin
  Result := [dfcRead];
end;

function TDataFile.GetOwner: TPersistent;
begin
  Result := FOwner;
end;

function TDataFile.CreateCopy(AOwner: TPersistent): TDataFile;
begin
  if Self <> nil then
  begin
    Result := TDataFileClass(ClassType).Create(AOwner);
    Exit;
  end;
  Result := nil;
end;

procedure TDataFile.LoadFromFile(const FileName: String);
var
  Stream: TStream;
begin
  FResourceName := ExtractFileName(FileName);
  Stream := Sub_004C32FC(FileName, fmOpenRead or fmShareDenyNone, False);
  try
    LoadFromStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TDataFile.SaveToFile(const FileName: String);
var
  Stream: TStream;
begin
  FResourceName := ExtractFileName(FileName);
  Stream := Sub_004C32FC(FileName, fmCreateD7, False);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
  end;
end;

procedure TDataFile.SaveToStream(Stream: TStream);
begin
  debug.Sub_008CE250(False, 'Export for ' + ClassName + ' not available.');
end;

function TDataFile.Sub_004C3D9C: TPersistent; begin Result := GetOwner; end;
function TDataFile.Sub_004C3DA0(AOwner: TPersistent): TDataFile; begin Result := CreateCopy(AOwner); end;
procedure TDataFile.Sub_004C3DC0(const FileName: String); begin LoadFromFile(FileName); end;
procedure TDataFile.Sub_004C3E5C(const FileName: String); begin SaveToFile(FileName); end;
procedure TDataFile.Sub_004C3EF8(Stream: TStream); begin SaveToStream(Stream); end;

initialization
  { 0x4C4018 }
  DefaultFormatSettings.DecimalSeparator := ',';
{ finalization 0x4C3FC0 only releases the four directory strings }
end.
