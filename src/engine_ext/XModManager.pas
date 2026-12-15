unit XModManager;

{******************************************************************************
  Cossacks 3 Modern Mod Manager: Manifest, Load-Order & VFS Conflict Resolver
  ===========================================================================
  Dual-compiler clean unit:
    - Free Pascal 3.2.2 (x86_64-win64, -Mdelphi)
    - Borland Delphi 7.1 (DCC32.EXE, Win32)

  Complements vanilla src/framework/OSWMod.pas (TOSWModLibrary / TOSWModLib /
  TOSWModDat) with deterministic, dependency-aware mod management:
    1. TModManifest parser supporting BOTH modern mod.ini manifests
       (Id, Name, Version, Author, MinEngineVersion, Requires, Conflicts,
       LoadAfter, Enabled) AND legacy Cossacks 3 mod directories (both
       TOSWParserEx section.begin mod.ini files and bare folders with no ini).
    2. Semantic Version (Major.Minor.Patch) parser, comparator, and version
       constraint evaluator (=, >=, >, <=, <).
    3. Deterministic Kahn's Topological Sort load-order resolver with
       lexicographical tie-breaking, exact cycle path extraction, missing /
       disabled dependency checks, version mismatch checks, engine version
       compatibility checks, duplicate ID detection, and symmetric explicit
       conflict reporting.
    4. File-level VFS Overlay & Override Conflict Detector
       (BuildVirtualFileIndex) mapping every canonical relative game path to
       its winning mod and ordered list of overridden mods, with O(log N)
       binary-search lookup.
    5. Built-in self-test suite (RunModManagerSelfTest).
******************************************************************************}

{$IFDEF FPC}
  {$MODE DELPHI}
  {$H+}
{$ELSE}
  {$H+}
{$ENDIF}

interface

uses
  Windows, SysUtils, Classes;

const
  MOD_MANAGER_DEFAULT_ENGINE_MAJOR = 2;
  MOD_MANAGER_DEFAULT_ENGINE_MINOR = 0;
  MOD_MANAGER_DEFAULT_ENGINE_PATCH = 0;
  MOD_MANIFEST_FILENAME            = 'mod.ini';

type
  TAnsiStringArray = array of AnsiString;
  TIntegerArray    = array of Integer;

  TModSemVer = record
    Major: Integer;
    Minor: Integer;
    Patch: Integer;
    Valid: Boolean;
  end;

  TVersionConstraintOp = (
    vcoAny,   // Any version satisfies (no constraint specified)
    vcoEq,    // = or ==
    vcoGte,   // >=
    vcoGt,    // >
    vcoLte,   // <=
    vcoLt     // <
  );

  TModDependency = record
    ModId: AnsiString;
    Op: TVersionConstraintOp;
    Version: TModSemVer;
    RawSpec: AnsiString;
  end;
  TModDependencyArray = array of TModDependency;

  TModManifest = record
    Id: AnsiString;
    Name: AnsiString;
    Version: TModSemVer;
    Author: AnsiString;
    Description: AnsiString;
    MinEngineVersion: TModSemVer;
    Requires: TModDependencyArray;
    Conflicts: TAnsiStringArray;
    LoadAfter: TAnsiStringArray;
    Enabled: Boolean;
    IsLegacy: Boolean;
    PublishedFileId: Int64;
    RootDir: AnsiString;
    ManifestPath: AnsiString;
    Files: TAnsiStringArray;
  end;
  TModManifestArray = array of TModManifest;

  TModDiagSeverity = (
    mdsInfo,
    mdsWarning,
    mdsError
  );

  TModDiagKind = (
    mdkNone,
    mdkDuplicateId,
    mdkEngineTooOld,
    mdkMissingDependency,
    mdkDisabledDependency,
    mdkVersionMismatch,
    mdkConflict,
    mdkCycle,
    mdkParseWarning
  );

  TModDiagnostic = record
    Severity: TModDiagSeverity;
    Kind: TModDiagKind;
    ModId: AnsiString;
    RelatedModId: AnsiString;
    Message: AnsiString;
  end;
  TModDiagnosticArray = array of TModDiagnostic;

  TModLoadOrderResult = record
    Success: Boolean;
    OrderedIndices: TIntegerArray;
    OrderedIds: TAnsiStringArray;
    CycleModIds: TAnsiStringArray;
    Diagnostics: TModDiagnosticArray;
  end;

  TVirtualFileEntry = record
    RelativePath: AnsiString;      // Canonical lowercase forward-slash path
    DisplayPath: AnsiString;       // Forward-slash path preserving winning mod case
    WinningModId: AnsiString;
    WinningModIndex: Integer;
    WinningFullPath: AnsiString;
    OverriddenModIds: TAnsiStringArray;
    HasOverrideConflict: Boolean;
  end;
  TVirtualFileEntryArray = array of TVirtualFileEntry;

  TVirtualFileIndex = record
    Entries: TVirtualFileEntryArray; // Sorted by RelativePath for O(log N) lookup
    TotalFiles: Integer;
    ConflictCount: Integer;
  end;

  TModManager = class(TObject)
  private
    FEngineVersion: TModSemVer;
    FMods: TModManifestArray;
    function GetModCount: Integer;
  public
    constructor Create; overload;
    constructor Create(const AEngineVersion: TModSemVer); overload;
    destructor Destroy; override;

    procedure Clear;
    function AddManifest(const Manifest: TModManifest): Integer;
    function AddModFromDirectory(const ModDir: AnsiString; out Warnings: TAnsiStringArray): Integer;
    function DiscoverModsInDirectory(const ModsRootDir: AnsiString): Integer;
    function FindModIndexById(const ModId: AnsiString): Integer;
    function GetMod(Index: Integer): TModManifest;
    function GetAllMods: TModManifestArray;
    procedure SetModEnabled(const ModId: AnsiString; Enabled: Boolean);
    procedure SetModFiles(const ModId: AnsiString; const RelPaths: TAnsiStringArray);

    function ResolveLoadOrder: TModLoadOrderResult;
    function BuildVirtualFileIndex(const LoadOrder: TModLoadOrderResult;
      RescanDisk: Boolean = False): TVirtualFileIndex;

    property EngineVersion: TModSemVer read FEngineVersion write FEngineVersion;
    property Count: Integer read GetModCount;
  end;

// Semantic Versioning helpers
function MakeSemVer(AMajor, AMinor, APatch: Integer): TModSemVer;
function InvalidSemVer: TModSemVer;
function DefaultEngineVersion: TModSemVer;
function TryParseSemVer(const Text: AnsiString; out Ver: TModSemVer): Boolean;
function SemVerToStr(const Ver: TModSemVer): AnsiString;
function CompareSemVer(const A, B: TModSemVer): Integer;
function SemVerSatisfies(const Actual, Target: TModSemVer; Op: TVersionConstraintOp): Boolean;
function VersionOpToStr(Op: TVersionConstraintOp): AnsiString;

// Normalization & Manifest Parsing
function NormalizeModId(const RawId: AnsiString): AnsiString;
function NormalizeVirtualPath(const RawPath: AnsiString): AnsiString;
function TryParseDependencySpec(const Spec: AnsiString; out Dep: TModDependency): Boolean;
procedure ClearModManifest(out Manifest: TModManifest);
function ParseModManifestText(const Text, FallbackDirName: AnsiString;
  out Manifest: TModManifest; out Warnings: TAnsiStringArray): Boolean;
function ParseModManifestFile(const FilePath, FallbackDirName: AnsiString;
  out Manifest: TModManifest; out Warnings: TAnsiStringArray): Boolean;
function LoadModManifestFromDir(const ModDir: AnsiString;
  out Manifest: TModManifest; out Warnings: TAnsiStringArray): Boolean;
function ScanModDirectoryFiles(const ModDir: AnsiString): TAnsiStringArray;

// Standalone Load-Order Resolver & VFS Builder
function ResolveModLoadOrder(const Mods: TModManifestArray;
  const EngineVersion: TModSemVer): TModLoadOrderResult;
function BuildVirtualFileIndex(const Mods: TModManifestArray;
  const LoadOrder: TModLoadOrderResult;
  RescanDisk: Boolean = False): TVirtualFileIndex;
function FindVirtualFile(const Index: TVirtualFileIndex;
  const RelativePath: AnsiString; out Entry: TVirtualFileEntry): Boolean;
function GetOverrideConflicts(const Index: TVirtualFileIndex): TVirtualFileEntryArray;

// Human-readable reporting
function FormatLoadOrderReport(const Res: TModLoadOrderResult): AnsiString;
function FormatVirtualFileReport(const Index: TVirtualFileIndex): AnsiString;

// Built-in self-test
function RunModManagerSelfTest(out Report: AnsiString): Boolean; overload;
function RunModManagerSelfTest: Boolean; overload;

implementation

type
  TVfsCandidate = record
    RelativePath: AnsiString;
    DisplayPath: AnsiString;
    OrderPos: Integer;
    ModIndex: Integer;
    ModId: AnsiString;
    FullPath: AnsiString;
  end;
  TVfsCandidateArray = array of TVfsCandidate;

  TIntListArray = array of TIntegerArray;

// ---------------------------------------------------------------------------
// Internal Low-Level String & Array Utilities
// ---------------------------------------------------------------------------

procedure AppendStr(var Arr: TAnsiStringArray; const Value: AnsiString);
var
  N: Integer;
begin
  N := Length(Arr);
  SetLength(Arr, N + 1);
  Arr[N] := Value;
end;

procedure AppendInt(var Arr: TIntegerArray; Value: Integer);
var
  N: Integer;
begin
  N := Length(Arr);
  SetLength(Arr, N + 1);
  Arr[N] := Value;
end;

function IndexOfStrCI(const Arr: TAnsiStringArray; const Value: AnsiString): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Length(Arr) - 1 do
  begin
    if SameText(Arr[I], Value) then
    begin
      Result := I;
      Exit;
    end;
  end;
end;

function IndexOfInt(const Arr: TIntegerArray; Value: Integer): Integer;
var
  I: Integer;
begin
  Result := -1;
  for I := 0 to Length(Arr) - 1 do
  begin
    if Arr[I] = Value then
    begin
      Result := I;
      Exit;
    end;
  end;
end;

function TryParseNonNegInt(const S: AnsiString; out Value: Integer): Boolean;
var
  I: Integer;
  Acc: Int64;
  Digit: Integer;
begin
  Result := False;
  Value := 0;
  if Length(S) = 0 then
    Exit;
  Acc := 0;
  for I := 1 to Length(S) do
  begin
    if not (S[I] in ['0'..'9']) then
      Exit;
    Digit := Ord(S[I]) - Ord('0');
    Acc := Acc * 10 + Digit;
    if Acc > MaxInt then
      Exit;
  end;
  Value := Integer(Acc);
  Result := True;
end;

function StripMatchingQuotes(const S: AnsiString): AnsiString;
var
  L: Integer;
begin
  Result := Trim(S);
  L := Length(Result);
  if (L >= 2) and (((Result[1] = '"') and (Result[L] = '"')) or
                   ((Result[1] = '''') and (Result[L] = ''''))) then
    Result := Copy(Result, 2, L - 2);
end;

function StripInlineComment(const S: AnsiString): AnsiString;
var
  I: Integer;
  InSingle, InDouble: Boolean;
begin
  InSingle := False;
  InDouble := False;
  for I := 1 to Length(S) do
  begin
    if (S[I] = '"') and (not InSingle) then
      InDouble := not InDouble
    else if (S[I] = '''') and (not InDouble) then
      InSingle := not InSingle
    else if (not InSingle) and (not InDouble) then
    begin
      if (S[I] = '#') or (S[I] = ';') then
      begin
        Result := Trim(Copy(S, 1, I - 1));
        Exit;
      end;
    end;
  end;
  Result := Trim(S);
end;

function SplitDelimitedItems(const S: AnsiString): TAnsiStringArray;
var
  I, StartPos, L: Integer;
  Token: AnsiString;
begin
  Result := nil;
  L := Length(S);
  StartPos := 1;
  for I := 1 to L + 1 do
  begin
    if (I > L) or (S[I] = ',') or (S[I] = ';') then
    begin
      Token := StripMatchingQuotes(Copy(S, StartPos, I - StartPos));
      if Token <> '' then
        AppendStr(Result, Token);
      StartPos := I + 1;
    end;
  end;
end;

function ParseBoolValue(const S: AnsiString; DefaultVal: Boolean; out Valid: Boolean): Boolean;
var
  L: AnsiString;
begin
  L := LowerCase(StripMatchingQuotes(S));
  Valid := True;
  if (L = 'true') or (L = '1') or (L = 'yes') or (L = 'on') then
    Result := True
  else if (L = 'false') or (L = '0') or (L = 'no') or (L = 'off') then
    Result := False
  else
  begin
    Valid := False;
    Result := DefaultVal;
  end;
end;

function ExtractLastDirName(const DirPath: AnsiString): AnsiString;
var
  Clean: AnsiString;
  L: Integer;
begin
  Clean := Trim(DirPath);
  L := Length(Clean);
  while (L > 0) and (Clean[L] in ['/', '\']) do
  begin
    Dec(L);
    SetLength(Clean, L);
  end;
  Result := ExtractFileName(Clean);
end;

function JoinFilePath(const BaseDir, RelPath: AnsiString): AnsiString;
var
  CleanRel: AnsiString;
  I: Integer;
begin
  if BaseDir = '' then
  begin
    Result := RelPath;
    Exit;
  end;
  CleanRel := RelPath;
  for I := 1 to Length(CleanRel) do
  begin
    if CleanRel[I] = '/' then
      CleanRel[I] := '\';
  end;
  Result := IncludeTrailingPathDelimiter(BaseDir) + CleanRel;
end;

function ReadTextFileSimple(const FilePath: AnsiString; out Content: AnsiString): Boolean;
var
  FS: TFileStream;
  SizeBytes: Integer;
begin
  Result := False;
  Content := '';
  if not FileExists(FilePath) then
    Exit;
  try
    FS := TFileStream.Create(FilePath, fmOpenRead or fmShareDenyNone);
    try
      SizeBytes := Integer(FS.Size);
      if SizeBytes > 0 then
      begin
        SetLength(Content, SizeBytes);
        FS.ReadBuffer(Content[1], SizeBytes);
        // Strip UTF-8 BOM if present
        if (SizeBytes >= 3) and (Ord(Content[1]) = $EF) and
           (Ord(Content[2]) = $BB) and (Ord(Content[3]) = $BF) then
          Delete(Content, 1, 3);
      end;
      Result := True;
    finally
      FS.Free;
    end;
  except
    Content := '';
    Result := False;
  end;
end;

function WriteTextFileSimple(const FilePath, Content: AnsiString): Boolean;
var
  FS: TFileStream;
begin
  try
    FS := TFileStream.Create(FilePath, fmCreate);
    try
      if Length(Content) > 0 then
        FS.WriteBuffer(Content[1], Length(Content));
      Result := True;
    finally
      FS.Free;
    end;
  except
    Result := False;
  end;
end;

procedure DeleteDirectoryRecursive(const DirPath: AnsiString);
var
  SR: TSearchRec;
  ItemPath: AnsiString;
begin
  if not DirectoryExists(DirPath) then
    Exit;
  if FindFirst(IncludeTrailingPathDelimiter(DirPath) + '*', faAnyFile, SR) = 0 then
  begin
    try
      repeat
        if (SR.Name <> '.') and (SR.Name <> '..') then
        begin
          ItemPath := IncludeTrailingPathDelimiter(DirPath) + SR.Name;
          if (SR.Attr and faDirectory) <> 0 then
            DeleteDirectoryRecursive(ItemPath)
          else
            SysUtils.DeleteFile(ItemPath);
        end;
      until FindNext(SR) <> 0;
    finally
      SysUtils.FindClose(SR);
    end;
  end;
  RemoveDir(DirPath);
end;

// ---------------------------------------------------------------------------
// Semantic Versioning
// ---------------------------------------------------------------------------

function MakeSemVer(AMajor, AMinor, APatch: Integer): TModSemVer;
begin
  Result.Major := AMajor;
  Result.Minor := AMinor;
  Result.Patch := APatch;
  Result.Valid := (AMajor >= 0) and (AMinor >= 0) and (APatch >= 0);
end;

function InvalidSemVer: TModSemVer;
begin
  Result.Major := 0;
  Result.Minor := 0;
  Result.Patch := 0;
  Result.Valid := False;
end;

function DefaultEngineVersion: TModSemVer;
begin
  Result := MakeSemVer(
    MOD_MANAGER_DEFAULT_ENGINE_MAJOR,
    MOD_MANAGER_DEFAULT_ENGINE_MINOR,
    MOD_MANAGER_DEFAULT_ENGINE_PATCH
  );
end;

function TryParseSemVer(const Text: AnsiString; out Ver: TModSemVer): Boolean;
var
  S, Part: AnsiString;
  Dot1, Dot2, Dot3: Integer;
  Maj, Min, Pat: Integer;
begin
  Ver := InvalidSemVer;
  Result := False;

  S := Trim(Text);
  if (Length(S) > 0) and ((S[1] = 'v') or (S[1] = 'V')) then
    Delete(S, 1, 1);

  if Length(S) = 0 then
    Exit;

  Dot1 := Pos('.', S);
  if Dot1 = 0 then
  begin
    // Single number: e.g. "2" -> 2.0.0
    if not TryParseNonNegInt(S, Maj) then
      Exit;
    Ver := MakeSemVer(Maj, 0, 0);
    Result := True;
    Exit;
  end;

  Part := Copy(S, 1, Dot1 - 1);
  if not TryParseNonNegInt(Part, Maj) then
    Exit;

  Delete(S, 1, Dot1);
  Dot2 := Pos('.', S);
  if Dot2 = 0 then
  begin
    // Two numbers: e.g. "1.2" -> 1.2.0
    if not TryParseNonNegInt(S, Min) then
      Exit;
    Ver := MakeSemVer(Maj, Min, 0);
    Result := True;
    Exit;
  end;

  Part := Copy(S, 1, Dot2 - 1);
  if not TryParseNonNegInt(Part, Min) then
    Exit;

  Delete(S, 1, Dot2);
  Dot3 := Pos('.', S);
  if Dot3 > 0 then
    Exit; // Reject 4+ dot-separated components (e.g. 1.2.3.4)

  if not TryParseNonNegInt(S, Pat) then
    Exit;

  Ver := MakeSemVer(Maj, Min, Pat);
  Result := True;
end;

function SemVerToStr(const Ver: TModSemVer): AnsiString;
begin
  if not Ver.Valid then
    Result := '0.0.0'
  else
    Result := IntToStr(Ver.Major) + '.' + IntToStr(Ver.Minor) + '.' + IntToStr(Ver.Patch);
end;

function CompareSemVer(const A, B: TModSemVer): Integer;
begin
  if A.Major <> B.Major then
  begin
    if A.Major < B.Major then Result := -1 else Result := 1;
    Exit;
  end;
  if A.Minor <> B.Minor then
  begin
    if A.Minor < B.Minor then Result := -1 else Result := 1;
    Exit;
  end;
  if A.Patch <> B.Patch then
  begin
    if A.Patch < B.Patch then Result := -1 else Result := 1;
    Exit;
  end;
  Result := 0;
end;

function SemVerSatisfies(const Actual, Target: TModSemVer; Op: TVersionConstraintOp): Boolean;
var
  Cmp: Integer;
begin
  if Op = vcoAny then
  begin
    Result := True;
    Exit;
  end;
  if (not Actual.Valid) or (not Target.Valid) then
  begin
    Result := False;
    Exit;
  end;
  Cmp := CompareSemVer(Actual, Target);
  case Op of
    vcoEq:  Result := Cmp = 0;
    vcoGte: Result := Cmp >= 0;
    vcoGt:  Result := Cmp > 0;
    vcoLte: Result := Cmp <= 0;
    vcoLt:  Result := Cmp < 0;
  else
    Result := True;
  end;
end;

function VersionOpToStr(Op: TVersionConstraintOp): AnsiString;
begin
  case Op of
    vcoAny: Result := '*';
    vcoEq:  Result := '=';
    vcoGte: Result := '>=';
    vcoGt:  Result := '>';
    vcoLte: Result := '<=';
    vcoLt:  Result := '<';
  else
    Result := '';
  end;
end;

// ---------------------------------------------------------------------------
// Normalization & Dependency Spec Parsing
// ---------------------------------------------------------------------------

function NormalizeModId(const RawId: AnsiString): AnsiString;
var
  I: Integer;
  Ch: AnsiChar;
  LastWasSep: Boolean;
begin
  Result := '';
  LastWasSep := False;
  for I := 1 to Length(RawId) do
  begin
    Ch := RawId[I];
    if Ch in ['A'..'Z'] then
    begin
      Result := Result + AnsiChar(Ord(Ch) + 32);
      LastWasSep := False;
    end
    else if Ch in ['a'..'z', '0'..'9', '.', '_', '-'] then
    begin
      Result := Result + Ch;
      LastWasSep := False;
    end
    else if (Ch in [' ', #9, '/', '\']) then
    begin
      if (Length(Result) > 0) and (not LastWasSep) then
      begin
        Result := Result + '_';
        LastWasSep := True;
      end;
    end;
  end;
  while (Length(Result) > 0) and (Result[Length(Result)] = '_') do
    SetLength(Result, Length(Result) - 1);
end;

function NormalizeVirtualPath(const RawPath: AnsiString): AnsiString;
var
  S, OutStr: AnsiString;
  I: Integer;
  Ch, PrevCh: AnsiChar;
begin
  Result := '';
  S := Trim(RawPath);
  if S = '' then
    Exit;

  // Convert backslashes to forward slashes and collapse consecutive slashes
  OutStr := '';
  PrevCh := #0;
  for I := 1 to Length(S) do
  begin
    Ch := S[I];
    if Ch = '\' then
      Ch := '/';
    if (Ch = '/') and (PrevCh = '/') then
      Continue;
    OutStr := OutStr + Ch;
    PrevCh := Ch;
  end;

  // Strip leading "./" or "/"
  while (Length(OutStr) >= 2) and (OutStr[1] = '.') and (OutStr[2] = '/') do
    Delete(OutStr, 1, 2);
  while (Length(OutStr) > 0) and (OutStr[1] = '/') do
    Delete(OutStr, 1, 1);

  Result := LowerCase(OutStr);
end;

function NormalizeDisplayVirtualPath(const RawPath: AnsiString): AnsiString;
var
  S, OutStr: AnsiString;
  I: Integer;
  Ch, PrevCh: AnsiChar;
begin
  Result := '';
  S := Trim(RawPath);
  if S = '' then
    Exit;

  OutStr := '';
  PrevCh := #0;
  for I := 1 to Length(S) do
  begin
    Ch := S[I];
    if Ch = '\' then
      Ch := '/';
    if (Ch = '/') and (PrevCh = '/') then
      Continue;
    OutStr := OutStr + Ch;
    PrevCh := Ch;
  end;

  while (Length(OutStr) >= 2) and (OutStr[1] = '.') and (OutStr[2] = '/') do
    Delete(OutStr, 1, 2);
  while (Length(OutStr) > 0) and (OutStr[1] = '/') do
    Delete(OutStr, 1, 1);

  Result := OutStr;
end;

function TryParseDependencySpec(const Spec: AnsiString; out Dep: TModDependency): Boolean;
var
  S, IdPart, VerPart: AnsiString;
  OpPos, OpLen, I: Integer;
  FoundOp: TVersionConstraintOp;
begin
  Dep.ModId := '';
  Dep.Op := vcoAny;
  Dep.Version := InvalidSemVer;
  Dep.RawSpec := Trim(Spec);
  Result := False;

  S := Dep.RawSpec;
  if S = '' then
    Exit;

  OpPos := 0;
  OpLen := 0;
  FoundOp := vcoAny;

  // Scan for comparison operator (>=, <=, ==, >, <, =)
  for I := 1 to Length(S) do
  begin
    if (S[I] = '>') then
    begin
      OpPos := I;
      if (I < Length(S)) and (S[I + 1] = '=') then
      begin
        OpLen := 2;
        FoundOp := vcoGte;
      end
      else
      begin
        OpLen := 1;
        FoundOp := vcoGt;
      end;
      Break;
    end
    else if (S[I] = '<') then
    begin
      OpPos := I;
      if (I < Length(S)) and (S[I + 1] = '=') then
      begin
        OpLen := 2;
        FoundOp := vcoLte;
      end
      else
      begin
        OpLen := 1;
        FoundOp := vcoLt;
      end;
      Break;
    end
    else if (S[I] = '=') then
    begin
      OpPos := I;
      if (I < Length(S)) and (S[I + 1] = '=') then
        OpLen := 2
      else
        OpLen := 1;
      FoundOp := vcoEq;
      Break;
    end;
  end;

  if OpPos = 0 then
  begin
    Dep.ModId := NormalizeModId(S);
    Dep.Op := vcoAny;
    Dep.Version := InvalidSemVer;
    Result := Dep.ModId <> '';
    Exit;
  end;

  IdPart := Trim(Copy(S, 1, OpPos - 1));
  VerPart := Trim(Copy(S, OpPos + OpLen, Length(S)));
  Dep.ModId := NormalizeModId(IdPart);
  if Dep.ModId = '' then
    Exit;

  if not TryParseSemVer(VerPart, Dep.Version) then
    Exit;

  Dep.Op := FoundOp;
  Result := True;
end;

// ---------------------------------------------------------------------------
// Manifest Parsing (Modern mod.ini + Legacy Cossacks 3 mod.ini / directories)
// ---------------------------------------------------------------------------

procedure ClearModManifest(out Manifest: TModManifest);
begin
  Manifest.Id := '';
  Manifest.Name := '';
  Manifest.Version := MakeSemVer(0, 0, 0);
  Manifest.Author := '';
  Manifest.Description := '';
  Manifest.MinEngineVersion := MakeSemVer(0, 0, 0);
  Manifest.Requires := nil;
  Manifest.Conflicts := nil;
  Manifest.LoadAfter := nil;
  Manifest.Enabled := True;
  Manifest.IsLegacy := False;
  Manifest.PublishedFileId := 0;
  Manifest.RootDir := '';
  Manifest.ManifestPath := '';
  Manifest.Files := nil;
end;

procedure AddDependencyUnique(var Arr: TModDependencyArray; const Dep: TModDependency);
var
  I, N: Integer;
begin
  for I := 0 to Length(Arr) - 1 do
  begin
    if SameText(Arr[I].ModId, Dep.ModId) and (Arr[I].Op = Dep.Op) and
       (CompareSemVer(Arr[I].Version, Dep.Version) = 0) then
      Exit;
  end;
  N := Length(Arr);
  SetLength(Arr, N + 1);
  Arr[N] := Dep;
end;

function ParseModManifestText(const Text, FallbackDirName: AnsiString;
  out Manifest: TModManifest; out Warnings: TAnsiStringArray): Boolean;
var
  Lines: TStringList;
  I, EqPos, ColonPos, K: Integer;
  RawLine, Line, CurrentSection, Key, Val, LowerKey, StructKey: AnsiString;
  InStructDepth: Integer;
  HasModernHeader, HasLegacyBlock, BoolOk: Boolean;
  ParsedVer: TModSemVer;
  Items: TAnsiStringArray;
  Dep: TModDependency;
  NormItem: AnsiString;
begin
  ClearModManifest(Manifest);
  Warnings := nil;
  Result := True;

  CurrentSection := '';
  StructKey := '';
  InStructDepth := 0;
  HasModernHeader := False;
  HasLegacyBlock := False;

  Lines := TStringList.Create;
  try
    Lines.Text := Text;
    for I := 0 to Lines.Count - 1 do
    begin
      RawLine := Trim(Lines[I]);
      if RawLine = '' then
        Continue;

      // Full-line comments
      if (RawLine[1] = ';') or (RawLine[1] = '#') or
         ((Length(RawLine) >= 2) and (RawLine[1] = '/') and (RawLine[2] = '/')) then
        Continue;

      // Legacy TOSWParserEx section markers
      if SameText(RawLine, 'section.begin') then
      begin
        HasLegacyBlock := True;
        Continue;
      end;
      if SameText(RawLine, 'section.end') then
      begin
        HasLegacyBlock := True;
        Continue;
      end;
      if SameText(RawLine, 'struct.end') then
      begin
        HasLegacyBlock := True;
        if InStructDepth > 0 then
          Dec(InStructDepth);
        if InStructDepth = 0 then
          StructKey := '';
        Continue;
      end;

      // Check for legacy "key : struct.begin"
      ColonPos := Pos(':', RawLine);
      if (ColonPos > 0) and SameText(Trim(Copy(RawLine, ColonPos + 1, Length(RawLine))), 'struct.begin') then
      begin
        HasLegacyBlock := True;
        if InStructDepth = 0 then
          StructKey := LowerCase(Trim(Copy(RawLine, 1, ColonPos - 1)));
        Inc(InStructDepth);
        Continue;
      end;

      // Standard INI section header [Section]
      if (RawLine[1] = '[') and (RawLine[Length(RawLine)] = ']') then
      begin
        CurrentSection := LowerCase(Trim(Copy(RawLine, 2, Length(RawLine) - 2)));
        if (CurrentSection = 'mod') or (CurrentSection = 'manifest') or
           (CurrentSection = 'dependencies') then
          HasModernHeader := True;
        Continue;
      end;

      // Key = Value
      EqPos := Pos('=', RawLine);
      if EqPos <= 0 then
        Continue;

      Key := Trim(Copy(RawLine, 1, EqPos - 1));
      LowerKey := LowerCase(Key);

      // Inside legacy struct (e.g. description : struct.begin / * = text / struct.end)
      if InStructDepth > 0 then
      begin
        Val := Trim(Copy(RawLine, EqPos + 1, Length(RawLine)));
        if (StructKey = 'description') and (Key = '*') then
        begin
          if Manifest.Description <> '' then
            Manifest.Description := Manifest.Description + #10 + Val
          else
            Manifest.Description := Val;
        end;
        Continue;
      end;

      // Only parse top-level or recognized modern sections
      if (CurrentSection <> '') and (CurrentSection <> 'mod') and
         (CurrentSection <> 'manifest') and (CurrentSection <> 'metadata') and
         (CurrentSection <> 'dependencies') then
        Continue;

      Val := StripInlineComment(Copy(RawLine, EqPos + 1, Length(RawLine)));

      if LowerKey = 'id' then
      begin
        HasModernHeader := True;
        Manifest.Id := NormalizeModId(StripMatchingQuotes(Val));
      end
      else if LowerKey = 'name' then
      begin
        HasModernHeader := True;
        Manifest.Name := StripMatchingQuotes(Val);
      end
      else if LowerKey = 'title' then
      begin
        // Legacy TOSWModDat title
        if Manifest.Name = '' then
          Manifest.Name := StripMatchingQuotes(Val);
      end
      else if LowerKey = 'version' then
      begin
        HasModernHeader := True;
        Line := StripMatchingQuotes(Val);
        if TryParseSemVer(Line, ParsedVer) then
          Manifest.Version := ParsedVer
        else
          AppendStr(Warnings, 'Invalid Version "' + Line + '" at line ' + IntToStr(I + 1));
      end
      else if LowerKey = 'author' then
      begin
        HasModernHeader := True;
        Manifest.Author := StripMatchingQuotes(Val);
      end
      else if LowerKey = 'description' then
      begin
        Manifest.Description := StripMatchingQuotes(Val);
      end
      else if LowerKey = 'minengineversion' then
      begin
        HasModernHeader := True;
        Line := StripMatchingQuotes(Val);
        if TryParseSemVer(Line, ParsedVer) then
          Manifest.MinEngineVersion := ParsedVer
        else
          AppendStr(Warnings, 'Invalid MinEngineVersion "' + Line + '" at line ' + IntToStr(I + 1));
      end
      else if LowerKey = 'requires' then
      begin
        HasModernHeader := True;
        Items := SplitDelimitedItems(Val);
        for K := 0 to Length(Items) - 1 do
        begin
          if TryParseDependencySpec(Items[K], Dep) then
            AddDependencyUnique(Manifest.Requires, Dep)
          else
            AppendStr(Warnings, 'Invalid Requires entry "' + Items[K] + '" at line ' + IntToStr(I + 1));
        end;
      end
      else if LowerKey = 'conflicts' then
      begin
        HasModernHeader := True;
        Items := SplitDelimitedItems(Val);
        for K := 0 to Length(Items) - 1 do
        begin
          NormItem := NormalizeModId(Items[K]);
          if (NormItem <> '') and (IndexOfStrCI(Manifest.Conflicts, NormItem) = -1) then
            AppendStr(Manifest.Conflicts, NormItem);
        end;
      end
      else if LowerKey = 'loadafter' then
      begin
        HasModernHeader := True;
        Items := SplitDelimitedItems(Val);
        for K := 0 to Length(Items) - 1 do
        begin
          NormItem := NormalizeModId(Items[K]);
          if (NormItem <> '') and (IndexOfStrCI(Manifest.LoadAfter, NormItem) = -1) then
            AppendStr(Manifest.LoadAfter, NormItem);
        end;
      end
      else if LowerKey = 'enabled' then
      begin
        HasModernHeader := True;
        Manifest.Enabled := ParseBoolValue(Val, True, BoolOk);
        if not BoolOk then
          AppendStr(Warnings, 'Invalid Enabled boolean "' + Val + '" at line ' + IntToStr(I + 1));
      end
      else if LowerKey = 'publishedfileid' then
      begin
        HasLegacyBlock := True;
        Manifest.PublishedFileId := StrToInt64Def(StripMatchingQuotes(Val), 0);
      end
      else if LowerKey = 'ownersteamid' then
      begin
        HasLegacyBlock := True;
        Line := StripMatchingQuotes(Val);
        if (Manifest.Author = '') and (Line <> '') and (Line <> '0') then
          Manifest.Author := 'Steam:' + Line;
      end;
    end;
  finally
    Lines.Free;
  end;

  // Apply sensible defaults for legacy or minimal manifests
  if Manifest.Name = '' then
  begin
    if FallbackDirName <> '' then
      Manifest.Name := FallbackDirName
    else if Manifest.Id <> '' then
      Manifest.Name := Manifest.Id
    else
      Manifest.Name := 'Unnamed Mod';
  end;

  if Manifest.Id = '' then
  begin
    if FallbackDirName <> '' then
      Manifest.Id := NormalizeModId(FallbackDirName)
    else if Manifest.PublishedFileId > 0 then
      Manifest.Id := 'workshop_' + IntToStr(Manifest.PublishedFileId)
    else
      Manifest.Id := NormalizeModId(Manifest.Name);
  end;

  Manifest.IsLegacy := HasLegacyBlock and (not HasModernHeader);
end;

function ParseModManifestFile(const FilePath, FallbackDirName: AnsiString;
  out Manifest: TModManifest; out Warnings: TAnsiStringArray): Boolean;
var
  Content: AnsiString;
begin
  ClearModManifest(Manifest);
  Warnings := nil;
  if not ReadTextFileSimple(FilePath, Content) then
  begin
    Result := False;
    Exit;
  end;
  Result := ParseModManifestText(Content, FallbackDirName, Manifest, Warnings);
  Manifest.ManifestPath := FilePath;
end;

function ScanModDirectoryFiles(const ModDir: AnsiString): TAnsiStringArray;

  procedure ScanRecursive(const BaseDir, RelPrefix: AnsiString; var OutFiles: TAnsiStringArray);
  var
    SearchDir: AnsiString;
    SR: TSearchRec;
    RelPath: AnsiString;
  begin
    if RelPrefix = '' then
      SearchDir := BaseDir
    else
      SearchDir := IncludeTrailingPathDelimiter(BaseDir) + RelPrefix;

    if FindFirst(IncludeTrailingPathDelimiter(SearchDir) + '*', faAnyFile, SR) = 0 then
    begin
      try
        repeat
          if (SR.Name <> '.') and (SR.Name <> '..') then
          begin
            if RelPrefix = '' then
              RelPath := SR.Name
            else
              RelPath := RelPrefix + '/' + SR.Name;

            if (SR.Attr and faDirectory) <> 0 then
              ScanRecursive(BaseDir, RelPath, OutFiles)
            else if not SameText(RelPath, MOD_MANIFEST_FILENAME) then
              AppendStr(OutFiles, RelPath);
          end;
        until FindNext(SR) <> 0;
      finally
        SysUtils.FindClose(SR);
      end;
    end;
  end;

begin
  Result := nil;
  if (ModDir = '') or (not DirectoryExists(ModDir)) then
    Exit;
  ScanRecursive(ExcludeTrailingPathDelimiter(ModDir), '', Result);
end;

function LoadModManifestFromDir(const ModDir: AnsiString;
  out Manifest: TModManifest; out Warnings: TAnsiStringArray): Boolean;
var
  CleanDir, FolderName, IniPath: AnsiString;
begin
  ClearModManifest(Manifest);
  Warnings := nil;
  Result := False;

  CleanDir := ExcludeTrailingPathDelimiter(Trim(ModDir));
  if (CleanDir = '') or (not DirectoryExists(CleanDir)) then
    Exit;

  FolderName := ExtractLastDirName(CleanDir);
  IniPath := IncludeTrailingPathDelimiter(CleanDir) + MOD_MANIFEST_FILENAME;

  if FileExists(IniPath) then
  begin
    Result := ParseModManifestFile(IniPath, FolderName, Manifest, Warnings);
    if not Result then
      Exit;
  end
  else
  begin
    // Legacy Cossacks 3 mod directory without mod.ini
    Manifest.Id := NormalizeModId(FolderName);
    Manifest.Name := FolderName;
    Manifest.Version := MakeSemVer(0, 0, 0);
    Manifest.MinEngineVersion := MakeSemVer(0, 0, 0);
    Manifest.Enabled := True;
    Manifest.IsLegacy := True;
    Result := True;
  end;

  Manifest.RootDir := CleanDir;
  Manifest.Files := ScanModDirectoryFiles(CleanDir);
end;

// ---------------------------------------------------------------------------
// Load-Order Resolution (Kahn's Topological Sort + Cycle & Conflict Detection)
// ---------------------------------------------------------------------------

procedure AddDiagnostic(var Diags: TModDiagnosticArray; Severity: TModDiagSeverity;
  Kind: TModDiagKind; const ModId, RelatedModId, Msg: AnsiString);
var
  N: Integer;
begin
  N := Length(Diags);
  SetLength(Diags, N + 1);
  Diags[N].Severity := Severity;
  Diags[N].Kind := Kind;
  Diags[N].ModId := ModId;
  Diags[N].RelatedModId := RelatedModId;
  Diags[N].Message := Msg;
end;

procedure SortVertexIndicesById(var Indices: TIntegerArray; const Mods: TModManifestArray);
var
  I, J, Temp: Integer;
  KeyId: AnsiString;
begin
  // Insertion sort (stable, deterministic, fast for mod counts up to thousands)
  for I := 1 to Length(Indices) - 1 do
  begin
    Temp := Indices[I];
    KeyId := NormalizeModId(Mods[Temp].Id);
    J := I - 1;
    while (J >= 0) and (CompareStr(NormalizeModId(Mods[Indices[J]].Id), KeyId) > 0) do
    begin
      Indices[J + 1] := Indices[J];
      Dec(J);
    end;
    Indices[J + 1] := Temp;
  end;
end;

procedure SortIntArrayAsc(var Arr: TIntegerArray);
var
  I, J, Key: Integer;
begin
  for I := 1 to Length(Arr) - 1 do
  begin
    Key := Arr[I];
    J := I - 1;
    while (J >= 0) and (Arr[J] > Key) do
    begin
      Arr[J + 1] := Arr[J];
      Dec(J);
    end;
    Arr[J + 1] := Key;
  end;
end;

function ExtractCycleChain(const Adj: TIntListArray; const InRemaining: array of Boolean;
  const NodeIds: TAnsiStringArray): TAnsiStringArray;
var
  N, StartNode, I: Integer;
  Color: array of Byte; // 0=unvisited, 1=visiting, 2=done
  Stack: TIntegerArray;
  Found: Boolean;
  CycleOut: TAnsiStringArray;

  procedure Dfs(U: Integer);
  var
    K, V, SIdx, PosInStack: Integer;
  begin
    if Found then
      Exit;
    Color[U] := 1;
    AppendInt(Stack, U);

    for K := 0 to Length(Adj[U]) - 1 do
    begin
      V := Adj[U][K];
      if not InRemaining[V] then
        Continue;

      if Color[V] = 1 then
      begin
        // Found back-edge U -> V: extract slice V..U + V
        PosInStack := -1;
        for SIdx := 0 to Length(Stack) - 1 do
        begin
          if Stack[SIdx] = V then
          begin
            PosInStack := SIdx;
            Break;
          end;
        end;
        if PosInStack >= 0 then
        begin
          for SIdx := PosInStack to Length(Stack) - 1 do
            AppendStr(CycleOut, NodeIds[Stack[SIdx]]);
          AppendStr(CycleOut, NodeIds[V]);
          Found := True;
          Exit;
        end;
      end
      else if Color[V] = 0 then
      begin
        Dfs(V);
        if Found then
          Exit;
      end;
    end;

    SetLength(Stack, Length(Stack) - 1);
    Color[U] := 2;
  end;

begin
  Result := nil;
  CycleOut := nil;
  N := Length(NodeIds);
  if N = 0 then
    Exit;

  SetLength(Color, N);
  for I := 0 to N - 1 do
    Color[I] := 0;

  Found := False;
  Stack := nil;

  for StartNode := 0 to N - 1 do
  begin
    if InRemaining[StartNode] and (Color[StartNode] = 0) then
    begin
      Dfs(StartNode);
      if Found then
        Break;
    end;
  end;

  Result := CycleOut;
end;

function ResolveModLoadOrder(const Mods: TModManifestArray;
  const EngineVersion: TModSemVer): TModLoadOrderResult;
var
  I, J, U, V, N, DepV, ConfV, AfterV: Integer;
  EnabledSourceIndices: TIntegerArray;
  NodeIds: TAnsiStringArray;
  Adj: TIntListArray;
  InDegree: TIntegerArray;
  Visited: array of Boolean;
  Remaining: array of Boolean;
  ReportedConflicts: TAnsiStringArray;
  NormId, DepId, ConfId, AfterId, PairKey, CycleStr: AnsiString;
  Dep: TModDependency;
  FoundDisabled: Boolean;
  NextNode, ProcessedCount: Integer;

  function FindVertexById(const TargetId: AnsiString): Integer;
  var
    Lo, Hi, Mid, Cmp: Integer;
  begin
    Result := -1;
    Lo := 0;
    Hi := Length(NodeIds) - 1;
    while Lo <= Hi do
    begin
      Mid := Lo + (Hi - Lo) div 2;
      Cmp := CompareStr(NodeIds[Mid], TargetId);
      if Cmp = 0 then
      begin
        Result := Mid;
        Exit;
      end
      else if Cmp < 0 then
        Lo := Mid + 1
      else
        Hi := Mid - 1;
    end;
  end;

  function ExistsDisabledModWithId(const TargetId: AnsiString): Boolean;
  var
    K: Integer;
  begin
    Result := False;
    for K := 0 to Length(Mods) - 1 do
    begin
      if (not Mods[K].Enabled) and (NormalizeModId(Mods[K].Id) = TargetId) then
      begin
        Result := True;
        Exit;
      end;
    end;
  end;

  procedure AddUniqueEdge(FromV, ToV: Integer);
  begin
    if IndexOfInt(Adj[FromV], ToV) = -1 then
    begin
      AppendInt(Adj[FromV], ToV);
      Inc(InDegree[ToV]);
    end;
  end;

begin
  Result.Success := True;
  Result.OrderedIndices := nil;
  Result.OrderedIds := nil;
  Result.CycleModIds := nil;
  Result.Diagnostics := nil;

  // Step 1: Collect enabled mods and detect duplicate IDs
  EnabledSourceIndices := nil;
  for I := 0 to Length(Mods) - 1 do
  begin
    if not Mods[I].Enabled then
      Continue;

    NormId := NormalizeModId(Mods[I].Id);
    if NormId = '' then
    begin
      AddDiagnostic(Result.Diagnostics, mdsError, mdkParseWarning, '', '',
        'Enabled mod at index ' + IntToStr(I) + ' has an empty Id.');
      Continue;
    end;

    // Check if an earlier enabled mod already claimed this ID
    FoundDisabled := False;
    for J := 0 to Length(EnabledSourceIndices) - 1 do
    begin
      if NormalizeModId(Mods[EnabledSourceIndices[J]].Id) = NormId then
      begin
        AddDiagnostic(Result.Diagnostics, mdsError, mdkDuplicateId, NormId, NormId,
          'Duplicate enabled mod Id "' + NormId + '" (first: "' +
          Mods[EnabledSourceIndices[J]].Name + '", duplicate: "' + Mods[I].Name + '").');
        FoundDisabled := True;
        Break;
      end;
    end;

    if not FoundDisabled then
      AppendInt(EnabledSourceIndices, I);
  end;

  // Step 2: Sort enabled vertices deterministically by canonical lowercase Id
  SortVertexIndicesById(EnabledSourceIndices, Mods);
  N := Length(EnabledSourceIndices);

  if N = 0 then
  begin
    // Check if any errors were already emitted (e.g. empty ID)
    for I := 0 to Length(Result.Diagnostics) - 1 do
      if Result.Diagnostics[I].Severity = mdsError then
        Result.Success := False;
    Exit;
  end;

  SetLength(NodeIds, N);
  SetLength(Adj, N);
  SetLength(InDegree, N);
  for I := 0 to N - 1 do
  begin
    NodeIds[I] := NormalizeModId(Mods[EnabledSourceIndices[I]].Id);
    Adj[I] := nil;
    InDegree[I] := 0;
  end;

  ReportedConflicts := nil;

  // Step 3: Validate engine version, dependencies, conflicts, and build DAG edges
  for U := 0 to N - 1 do
  begin
    I := EnabledSourceIndices[U];

    // 3a. Engine minimum version check
    if Mods[I].MinEngineVersion.Valid and EngineVersion.Valid and
       (CompareSemVer(EngineVersion, Mods[I].MinEngineVersion) < 0) then
    begin
      AddDiagnostic(Result.Diagnostics, mdsError, mdkEngineTooOld, NodeIds[U], '',
        'Mod "' + NodeIds[U] + '" requires engine >= ' +
        SemVerToStr(Mods[I].MinEngineVersion) + ', but current engine is ' +
        SemVerToStr(EngineVersion) + '.');
    end;

    // 3b. Hard Requires dependencies: Dep must load BEFORE U (edge DepV -> U)
    for J := 0 to Length(Mods[I].Requires) - 1 do
    begin
      Dep := Mods[I].Requires[J];
      DepId := NormalizeModId(Dep.ModId);
      if DepId = '' then
        Continue;

      DepV := FindVertexById(DepId);
      if DepV = -1 then
      begin
        if ExistsDisabledModWithId(DepId) then
          AddDiagnostic(Result.Diagnostics, mdsError, mdkDisabledDependency, NodeIds[U], DepId,
            'Mod "' + NodeIds[U] + '" requires "' + DepId + '", which is installed but disabled.')
        else
          AddDiagnostic(Result.Diagnostics, mdsError, mdkMissingDependency, NodeIds[U], DepId,
            'Mod "' + NodeIds[U] + '" requires missing mod "' + DepId + '".');
        Continue;
      end;

      // Version constraint check on enabled dependency
      if Dep.Op <> vcoAny then
      begin
        if not SemVerSatisfies(Mods[EnabledSourceIndices[DepV]].Version, Dep.Version, Dep.Op) then
        begin
          AddDiagnostic(Result.Diagnostics, mdsError, mdkVersionMismatch, NodeIds[U], DepId,
            'Mod "' + NodeIds[U] + '" requires "' + DepId + ' ' +
            VersionOpToStr(Dep.Op) + ' ' + SemVerToStr(Dep.Version) +
            '", but enabled version is ' +
            SemVerToStr(Mods[EnabledSourceIndices[DepV]].Version) + '.');
        end;
      end;

      AddUniqueEdge(DepV, U);
    end;

    // 3c. Soft LoadAfter hints: if target is enabled, target loads BEFORE U (AfterV -> U)
    for J := 0 to Length(Mods[I].LoadAfter) - 1 do
    begin
      AfterId := NormalizeModId(Mods[I].LoadAfter[J]);
      if AfterId = '' then
        Continue;
      AfterV := FindVertexById(AfterId);
      if AfterV >= 0 then
        AddUniqueEdge(AfterV, U);
    end;

    // 3d. Explicit Conflicts (symmetric deduplicated reporting)
    for J := 0 to Length(Mods[I].Conflicts) - 1 do
    begin
      ConfId := NormalizeModId(Mods[I].Conflicts[J]);
      if (ConfId = '') or (ConfId = NodeIds[U]) then
        Continue;
      ConfV := FindVertexById(ConfId);
      if ConfV >= 0 then
      begin
        if NodeIds[U] < NodeIds[ConfV] then
          PairKey := NodeIds[U] + '|' + NodeIds[ConfV]
        else
          PairKey := NodeIds[ConfV] + '|' + NodeIds[U];

        if IndexOfStrCI(ReportedConflicts, PairKey) = -1 then
        begin
          AppendStr(ReportedConflicts, PairKey);
          AddDiagnostic(Result.Diagnostics, mdsError, mdkConflict, NodeIds[U], NodeIds[ConfV],
            'Explicit mod conflict between "' + NodeIds[U] + '" and "' + NodeIds[ConfV] + '".');
        end;
      end;
    end;
  end;

  // Ensure adjacency lists are sorted for deterministic DFS cycle reporting
  for U := 0 to N - 1 do
    SortIntArrayAsc(Adj[U]);

  // Step 4: Deterministic Kahn's Topological Sort (min-Id tie-breaking)
  SetLength(Visited, N);
  for I := 0 to N - 1 do
    Visited[I] := False;

  ProcessedCount := 0;
  while ProcessedCount < N do
  begin
    NextNode := -1;
    // Vertices 0..N-1 are already sorted by canonical Id -> first ready is lex-minimal!
    for U := 0 to N - 1 do
    begin
      if (not Visited[U]) and (InDegree[U] = 0) then
      begin
        NextNode := U;
        Break;
      end;
    end;

    if NextNode = -1 then
      Break; // Cycle detected among remaining nodes

    Visited[NextNode] := True;
    Inc(ProcessedCount);
    AppendInt(Result.OrderedIndices, EnabledSourceIndices[NextNode]);
    AppendStr(Result.OrderedIds, NodeIds[NextNode]);

    for J := 0 to Length(Adj[NextNode]) - 1 do
    begin
      V := Adj[NextNode][J];
      Dec(InDegree[V]);
    end;
  end;

  // Step 5: Cycle detection & exact cycle chain extraction
  if ProcessedCount < N then
  begin
    SetLength(Remaining, N);
    for I := 0 to N - 1 do
      Remaining[I] := not Visited[I];

    Result.CycleModIds := ExtractCycleChain(Adj, Remaining, NodeIds);
    CycleStr := '';
    for I := 0 to Length(Result.CycleModIds) - 1 do
    begin
      if I > 0 then
        CycleStr := CycleStr + ' -> ';
      CycleStr := CycleStr + Result.CycleModIds[I];
    end;

    if Length(Result.CycleModIds) > 0 then
      AddDiagnostic(Result.Diagnostics, mdsError, mdkCycle,
        Result.CycleModIds[0], Result.CycleModIds[Length(Result.CycleModIds) - 1],
        'Dependency cycle detected: ' + CycleStr)
    else
      AddDiagnostic(Result.Diagnostics, mdsError, mdkCycle, '', '',
        'Dependency cycle detected among enabled mods.');
  end;

  // Step 6: Compute overall success flag
  Result.Success := True;
  for I := 0 to Length(Result.Diagnostics) - 1 do
  begin
    if Result.Diagnostics[I].Severity = mdsError then
    begin
      Result.Success := False;
      Break;
    end;
  end;
end;

// ---------------------------------------------------------------------------
// File-Level VFS Overlay & Override Conflict Detector
// ---------------------------------------------------------------------------

function CompareVfsCandidate(const A, B: TVfsCandidate): Integer;
begin
  Result := CompareStr(A.RelativePath, B.RelativePath);
  if Result = 0 then
  begin
    if A.OrderPos < B.OrderPos then
      Result := -1
    else if A.OrderPos > B.OrderPos then
      Result := 1
    else
      Result := 0;
  end;
end;

procedure MergeSortVfsCandidates(var Arr, Tmp: TVfsCandidateArray; LeftIdx, RightIdx: Integer);
var
  Mid, I, J, K: Integer;
begin
  if LeftIdx >= RightIdx then
    Exit;
  Mid := LeftIdx + (RightIdx - LeftIdx) div 2;
  MergeSortVfsCandidates(Arr, Tmp, LeftIdx, Mid);
  MergeSortVfsCandidates(Arr, Tmp, Mid + 1, RightIdx);

  I := LeftIdx;
  J := Mid + 1;
  K := LeftIdx;
  while (I <= Mid) and (J <= RightIdx) do
  begin
    if CompareVfsCandidate(Arr[I], Arr[J]) <= 0 then
    begin
      Tmp[K] := Arr[I];
      Inc(I);
    end
    else
    begin
      Tmp[K] := Arr[J];
      Inc(J);
    end;
    Inc(K);
  end;

  while I <= Mid do
  begin
    Tmp[K] := Arr[I];
    Inc(I);
    Inc(K);
  end;

  while J <= RightIdx do
  begin
    Tmp[K] := Arr[J];
    Inc(J);
    Inc(K);
  end;

  for K := LeftIdx to RightIdx do
    Arr[K] := Tmp[K];
end;

function BuildVirtualFileIndex(const Mods: TModManifestArray;
  const LoadOrder: TModLoadOrderResult;
  RescanDisk: Boolean = False): TVirtualFileIndex;
var
  OrderPos, ModIdx, FileIdx, CandCount, StartIdx, EndIdx, GroupIdx, EntryCount: Integer;
  ModFiles: TAnsiStringArray;
  NormPath, DispPath, ModId: AnsiString;
  Candidates, TempBuf: TVfsCandidateArray;
  Entry: TVirtualFileEntry;
begin
  Result.Entries := nil;
  Result.TotalFiles := 0;
  Result.ConflictCount := 0;

  Candidates := nil;
  CandCount := 0;

  // Gather files from enabled mods in resolved load order (0 = lowest priority, N-1 = highest)
  for OrderPos := 0 to Length(LoadOrder.OrderedIndices) - 1 do
  begin
    ModIdx := LoadOrder.OrderedIndices[OrderPos];
    if (ModIdx < 0) or (ModIdx >= Length(Mods)) then
      Continue;
    if not Mods[ModIdx].Enabled then
      Continue;

    ModId := NormalizeModId(Mods[ModIdx].Id);
    if RescanDisk or ((Length(Mods[ModIdx].Files) = 0) and
       (Mods[ModIdx].RootDir <> '') and DirectoryExists(Mods[ModIdx].RootDir)) then
      ModFiles := ScanModDirectoryFiles(Mods[ModIdx].RootDir)
    else
      ModFiles := Mods[ModIdx].Files;

    for FileIdx := 0 to Length(ModFiles) - 1 do
    begin
      NormPath := NormalizeVirtualPath(ModFiles[FileIdx]);
      if (NormPath = '') or (NormPath = MOD_MANIFEST_FILENAME) then
        Continue;

      DispPath := NormalizeDisplayVirtualPath(ModFiles[FileIdx]);
      SetLength(Candidates, CandCount + 1);
      Candidates[CandCount].RelativePath := NormPath;
      Candidates[CandCount].DisplayPath := DispPath;
      Candidates[CandCount].OrderPos := OrderPos;
      Candidates[CandCount].ModIndex := ModIdx;
      Candidates[CandCount].ModId := ModId;
      Candidates[CandCount].FullPath := JoinFilePath(Mods[ModIdx].RootDir, DispPath);
      Inc(CandCount);
    end;
  end;

  if CandCount = 0 then
    Exit;

  // Deterministic O(F log F) merge sort by (RelativePath ASC, OrderPos ASC)
  SetLength(TempBuf, CandCount);
  MergeSortVfsCandidates(Candidates, TempBuf, 0, CandCount - 1);

  // Coalesce identical RelativePath runs: last element (highest OrderPos) wins!
  EntryCount := 0;
  StartIdx := 0;
  while StartIdx < CandCount do
  begin
    EndIdx := StartIdx;
    while (EndIdx + 1 < CandCount) and
          (Candidates[EndIdx + 1].RelativePath = Candidates[StartIdx].RelativePath) do
      Inc(EndIdx);

    Entry.RelativePath := Candidates[EndIdx].RelativePath;
    Entry.DisplayPath := Candidates[EndIdx].DisplayPath;
    Entry.WinningModId := Candidates[EndIdx].ModId;
    Entry.WinningModIndex := Candidates[EndIdx].ModIndex;
    Entry.WinningFullPath := Candidates[EndIdx].FullPath;
    Entry.OverriddenModIds := nil;

    // Collect all distinct earlier mods overridden by the winning mod
    for GroupIdx := StartIdx to EndIdx - 1 do
    begin
      if (not SameText(Candidates[GroupIdx].ModId, Entry.WinningModId)) and
         (IndexOfStrCI(Entry.OverriddenModIds, Candidates[GroupIdx].ModId) = -1) then
        AppendStr(Entry.OverriddenModIds, Candidates[GroupIdx].ModId);
    end;

    Entry.HasOverrideConflict := Length(Entry.OverriddenModIds) > 0;
    if Entry.HasOverrideConflict then
      Inc(Result.ConflictCount);

    SetLength(Result.Entries, EntryCount + 1);
    Result.Entries[EntryCount] := Entry;
    Inc(EntryCount);

    StartIdx := EndIdx + 1;
  end;

  Result.TotalFiles := EntryCount;
end;

function FindVirtualFile(const Index: TVirtualFileIndex;
  const RelativePath: AnsiString; out Entry: TVirtualFileEntry): Boolean;
var
  Key: AnsiString;
  Lo, Hi, Mid, Cmp: Integer;
begin
  Result := False;
  Entry.RelativePath := '';
  Entry.DisplayPath := '';
  Entry.WinningModId := '';
  Entry.WinningModIndex := -1;
  Entry.WinningFullPath := '';
  Entry.OverriddenModIds := nil;
  Entry.HasOverrideConflict := False;

  Key := NormalizeVirtualPath(RelativePath);
  if Key = '' then
    Exit;

  Lo := 0;
  Hi := Length(Index.Entries) - 1;
  while Lo <= Hi do
  begin
    Mid := Lo + (Hi - Lo) div 2;
    Cmp := CompareStr(Index.Entries[Mid].RelativePath, Key);
    if Cmp = 0 then
    begin
      Entry := Index.Entries[Mid];
      Result := True;
      Exit;
    end
    else if Cmp < 0 then
      Lo := Mid + 1
    else
      Hi := Mid - 1;
  end;
end;

function GetOverrideConflicts(const Index: TVirtualFileIndex): TVirtualFileEntryArray;
var
  I, N: Integer;
begin
  Result := nil;
  N := 0;
  for I := 0 to Length(Index.Entries) - 1 do
  begin
    if Index.Entries[I].HasOverrideConflict then
    begin
      SetLength(Result, N + 1);
      Result[N] := Index.Entries[I];
      Inc(N);
    end;
  end;
end;

// ---------------------------------------------------------------------------
// Human-Readable Diagnostic Reports
// ---------------------------------------------------------------------------

function FormatLoadOrderReport(const Res: TModLoadOrderResult): AnsiString;
var
  I: Integer;
  SevLabel: AnsiString;
begin
  Result := '';
  if Res.Success then
    Result := 'Load Order Resolution: OK (' + IntToStr(Length(Res.OrderedIds)) + ' mod(s))'
  else
    Result := 'Load Order Resolution: FAILED';

  if Length(Res.OrderedIds) > 0 then
  begin
    Result := Result + #13#10 + 'Resolved Load Order (lowest -> highest priority):';
    for I := 0 to Length(Res.OrderedIds) - 1 do
      Result := Result + #13#10 + '  ' + IntToStr(I + 1) + '. ' + Res.OrderedIds[I];
  end;

  if Length(Res.Diagnostics) > 0 then
  begin
    Result := Result + #13#10 + 'Diagnostics:';
    for I := 0 to Length(Res.Diagnostics) - 1 do
    begin
      case Res.Diagnostics[I].Severity of
        mdsInfo:    SevLabel := '[INFO]';
        mdsWarning: SevLabel := '[WARN]';
        mdsError:   SevLabel := '[ERROR]';
      else
        SevLabel := '[DIAG]';
      end;
      Result := Result + #13#10 + '  ' + SevLabel + ' ' + Res.Diagnostics[I].Message;
    end;
  end;
end;

function FormatVirtualFileReport(const Index: TVirtualFileIndex): AnsiString;
var
  I, J: Integer;
  OverStr: AnsiString;
begin
  Result := 'VFS Index: ' + IntToStr(Index.TotalFiles) + ' file(s), ' +
            IntToStr(Index.ConflictCount) + ' override conflict(s)';
  for I := 0 to Length(Index.Entries) - 1 do
  begin
    if Index.Entries[I].HasOverrideConflict then
    begin
      OverStr := '';
      for J := 0 to Length(Index.Entries[I].OverriddenModIds) - 1 do
      begin
        if J > 0 then
          OverStr := OverStr + ', ';
        OverStr := OverStr + Index.Entries[I].OverriddenModIds[J];
      end;
      Result := Result + #13#10 + '  [OVERRIDE] ' + Index.Entries[I].DisplayPath +
                ' -> winner: ' + Index.Entries[I].WinningModId +
                ' (overrides: ' + OverStr + ')';
    end;
  end;
end;

// ---------------------------------------------------------------------------
// TModManager Class Implementation
// ---------------------------------------------------------------------------

constructor TModManager.Create;
begin
  inherited Create;
  FEngineVersion := DefaultEngineVersion;
  FMods := nil;
end;

constructor TModManager.Create(const AEngineVersion: TModSemVer);
begin
  inherited Create;
  FEngineVersion := AEngineVersion;
  FMods := nil;
end;

destructor TModManager.Destroy;
begin
  Clear;
  inherited Destroy;
end;

procedure TModManager.Clear;
begin
  FMods := nil;
end;

function TModManager.GetModCount: Integer;
begin
  Result := Length(FMods);
end;

function TModManager.AddManifest(const Manifest: TModManifest): Integer;
var
  N: Integer;
begin
  N := Length(FMods);
  SetLength(FMods, N + 1);
  FMods[N] := Manifest;
  Result := N;
end;

function TModManager.AddModFromDirectory(const ModDir: AnsiString;
  out Warnings: TAnsiStringArray): Integer;
var
  M: TModManifest;
begin
  Result := -1;
  Warnings := nil;
  if LoadModManifestFromDir(ModDir, M, Warnings) then
    Result := AddManifest(M);
end;

function TModManager.DiscoverModsInDirectory(const ModsRootDir: AnsiString): Integer;
var
  CleanRoot: AnsiString;
  SR: TSearchRec;
  SubDirs: TAnsiStringArray;
  Warnings: TAnsiStringArray;
  I, J: Integer;
  Temp: AnsiString;
begin
  Result := 0;
  CleanRoot := ExcludeTrailingPathDelimiter(Trim(ModsRootDir));
  if (CleanRoot = '') or (not DirectoryExists(CleanRoot)) then
    Exit;

  SubDirs := nil;
  if FindFirst(IncludeTrailingPathDelimiter(CleanRoot) + '*', faAnyFile, SR) = 0 then
  begin
    try
      repeat
        if ((SR.Attr and faDirectory) <> 0) and (SR.Name <> '.') and (SR.Name <> '..') then
          AppendStr(SubDirs, IncludeTrailingPathDelimiter(CleanRoot) + SR.Name);
      until FindNext(SR) <> 0;
    finally
      SysUtils.FindClose(SR);
    end;
  end;

  // Sort discovered directory paths deterministically
  for I := 1 to Length(SubDirs) - 1 do
  begin
    Temp := SubDirs[I];
    J := I - 1;
    while (J >= 0) and (CompareText(SubDirs[J], Temp) > 0) do
    begin
      SubDirs[J + 1] := SubDirs[J];
      Dec(J);
    end;
    SubDirs[J + 1] := Temp;
  end;

  for I := 0 to Length(SubDirs) - 1 do
  begin
    if AddModFromDirectory(SubDirs[I], Warnings) >= 0 then
      Inc(Result);
  end;
end;

function TModManager.FindModIndexById(const ModId: AnsiString): Integer;
var
  Target: AnsiString;
  I: Integer;
begin
  Result := -1;
  Target := NormalizeModId(ModId);
  for I := 0 to Length(FMods) - 1 do
  begin
    if NormalizeModId(FMods[I].Id) = Target then
    begin
      Result := I;
      Exit;
    end;
  end;
end;

function TModManager.GetMod(Index: Integer): TModManifest;
begin
  ClearModManifest(Result);
  if (Index >= 0) and (Index < Length(FMods)) then
    Result := FMods[Index];
end;

function TModManager.GetAllMods: TModManifestArray;
var
  I: Integer;
begin
  Result := nil;
  SetLength(Result, Length(FMods));
  for I := 0 to Length(FMods) - 1 do
    Result[I] := FMods[I];
end;

procedure TModManager.SetModEnabled(const ModId: AnsiString; Enabled: Boolean);
var
  Idx: Integer;
begin
  Idx := FindModIndexById(ModId);
  if Idx >= 0 then
    FMods[Idx].Enabled := Enabled;
end;

procedure TModManager.SetModFiles(const ModId: AnsiString; const RelPaths: TAnsiStringArray);
var
  Idx, I: Integer;
begin
  Idx := FindModIndexById(ModId);
  if Idx >= 0 then
  begin
    SetLength(FMods[Idx].Files, Length(RelPaths));
    for I := 0 to Length(RelPaths) - 1 do
      FMods[Idx].Files[I] := RelPaths[I];
  end;
end;

function TModManager.ResolveLoadOrder: TModLoadOrderResult;
begin
  Result := ResolveModLoadOrder(FMods, FEngineVersion);
end;

function TModManager.BuildVirtualFileIndex(const LoadOrder: TModLoadOrderResult;
  RescanDisk: Boolean = False): TVirtualFileIndex;
begin
  Result := XModManager.BuildVirtualFileIndex(FMods, LoadOrder, RescanDisk);
end;

// ---------------------------------------------------------------------------
// Built-In Self-Test Suite
// ---------------------------------------------------------------------------

function HasDiagKind(const Res: TModLoadOrderResult; Kind: TModDiagKind): Boolean;
var
  I: Integer;
begin
  Result := False;
  for I := 0 to Length(Res.Diagnostics) - 1 do
  begin
    if Res.Diagnostics[I].Kind = Kind then
    begin
      Result := True;
      Exit;
    end;
  end;
end;

function GetTempRootDir: AnsiString;
var
  Buf: array[0..MAX_PATH] of AnsiChar;
  Len: DWORD;
begin
  Len := GetTempPathA(MAX_PATH, @Buf[0]);
  if (Len > 0) and (Len <= MAX_PATH) then
    SetString(Result, PAnsiChar(@Buf[0]), Len)
  else
    Result := '.';
  Result := IncludeTrailingPathDelimiter(Result);
end;

function RunModManagerSelfTest(out Report: AnsiString): Boolean;
var
  PassedCount, FailedCount: Integer;
  V1, V2, V3: TModSemVer;
  M: TModManifest;
  Warns: TAnsiStringArray;
  Mgr, MgrRev: TModManager;
  Res, ResRev: TModLoadOrderResult;
  Vfs: TVirtualFileIndex;
  Entry: TVirtualFileEntry;
  Conflicts: TVirtualFileEntryArray;
  TempRoot, ModDirA, ModDirB, ModDirLegacy, ModDirDisabled: AnsiString;
  I: Integer;
  OrderMatches: Boolean;

  procedure Check(Cond: Boolean; const TestName: AnsiString);
  begin
    if Cond then
    begin
      Inc(PassedCount);
      Report := Report + '[PASS] ' + TestName + #13#10;
    end
    else
    begin
      Inc(FailedCount);
      Report := Report + '[FAIL] ' + TestName + #13#10;
    end;
  end;

  function MakeTestMod(const AId, AName, AVer, AMinEng, AReq, AConf, AAfter: AnsiString;
    AEnabled: Boolean): TModManifest;
  var
    IniText: AnsiString;
    LocalWarns: TAnsiStringArray;
  begin
    IniText :=
      '[Mod]' + #13#10 +
      'Id = ' + AId + #13#10 +
      'Name = ' + AName + #13#10 +
      'Version = ' + AVer + #13#10 +
      'MinEngineVersion = ' + AMinEng + #13#10;
    if AReq <> '' then
      IniText := IniText + 'Requires = ' + AReq + #13#10;
    if AConf <> '' then
      IniText := IniText + 'Conflicts = ' + AConf + #13#10;
    if AAfter <> '' then
      IniText := IniText + 'LoadAfter = ' + AAfter + #13#10;
    if AEnabled then
      IniText := IniText + 'Enabled = true' + #13#10
    else
      IniText := IniText + 'Enabled = false' + #13#10;
    ParseModManifestText(IniText, AId, Result, LocalWarns);
  end;

begin
  PassedCount := 0;
  FailedCount := 0;
  Report := '=== XModManager Self-Test ===' + #13#10;

  // -------------------------------------------------------------------------
  // 1. Semantic Version Parsing & Comparison
  // -------------------------------------------------------------------------
  Check(TryParseSemVer('1.2.3', V1) and (V1.Major = 1) and (V1.Minor = 2) and (V1.Patch = 3),
        'SemVer parse 1.2.3');
  Check(TryParseSemVer('v1.10.0', V2) and (V2.Major = 1) and (V2.Minor = 10) and (V2.Patch = 0),
        'SemVer parse v1.10.0 with leading v');
  Check(TryParseSemVer('2.0', V3) and (V3.Major = 2) and (V3.Minor = 0) and (V3.Patch = 0),
        'SemVer parse short 2.0 -> 2.0.0');
  Check((CompareSemVer(V1, V2) < 0) and (CompareSemVer(V2, V3) < 0) and
        (CompareSemVer(V3, V1) > 0) and (CompareSemVer(V1, MakeSemVer(1, 2, 3)) = 0),
        'SemVer numeric comparison (1.2.3 < 1.10.0 < 2.0.0)');
  Check(SemVerSatisfies(V2, V1, vcoGte) and (not SemVerSatisfies(V1, V2, vcoGte)) and
        SemVerSatisfies(V1, MakeSemVer(1, 2, 3), vcoEq) and SemVerSatisfies(V1, V2, vcoLt),
        'SemVer constraint operators (>=, =, <)');
  Check((not TryParseSemVer('', V3)) and (not TryParseSemVer('1.2.3.4', V3)) and
        (not TryParseSemVer('-1.0.0', V3)) and (not TryParseSemVer('abc', V3)),
        'SemVer rejects malformed version strings');

  // -------------------------------------------------------------------------
  // 2. Modern & Legacy mod.ini Parsing
  // -------------------------------------------------------------------------
  Check(
    ParseModManifestText(
      '# Modern manifest' + #13#10 +
      '[Mod]' + #13#10 +
      'Id = com.c3.BetterEconomy' + #13#10 +
      'Name = "Better Economy"' + #13#10 +
      'Version = 1.4.2' + #13#10 +
      'Author = CossacksModder' + #13#10 +
      'MinEngineVersion = 2.0.0' + #13#10 +
      'Requires = core_lib >= 1.0.0, shared_ui' + #13#10 +
      'Conflicts = hardcore_econ' + #13#10 +
      'LoadAfter = community_patch' + #13#10 +
      'Enabled = true' + #13#10,
      'fallback_folder', M, Warns
    ) and (M.Id = 'com.c3.bettereconomy') and (M.Name = 'Better Economy') and
    (SemVerToStr(M.Version) = '1.4.2') and (M.Author = 'CossacksModder') and
    (SemVerToStr(M.MinEngineVersion) = '2.0.0') and (Length(M.Requires) = 2) and
    (M.Requires[0].ModId = 'core_lib') and (M.Requires[0].Op = vcoGte) and
    (Length(M.Conflicts) = 1) and (M.Conflicts[0] = 'hardcore_econ') and
    (Length(M.LoadAfter) = 1) and (M.LoadAfter[0] = 'community_patch') and
    M.Enabled and (not M.IsLegacy) and (Length(Warns) = 0),
    'Modern mod.ini full manifest parsing'
  );

  Check(
    ParseModManifestText(
      'section.begin' + #13#10 +
      '   publishedfileid = 987654321' + #13#10 +
      '   ownersteamid = 76561198012345678' + #13#10 +
      '   title = Classic Steam Workshop Mod' + #13#10 +
      '   description : struct.begin' + #13#10 +
      '      * = Restores classic formations.' + #13#10 +
      '      * = Compatible with vanilla.' + #13#10 +
      '   struct.end' + #13#10 +
      '   tags = Units,Balance' + #13#10 +
      'section.end' + #13#10,
      'Classic Workshop Mod', M, Warns
    ) and (M.Id = 'classic_workshop_mod') and (M.Name = 'Classic Steam Workshop Mod') and
    (M.PublishedFileId = 987654321) and (M.Author = 'Steam:76561198012345678') and
    M.IsLegacy and M.Enabled and (Pos('Restores classic formations.', M.Description) > 0),
    'Legacy Cossacks 3 TOSWParserEx mod.ini parsing'
  );

  // -------------------------------------------------------------------------
  // 3. Deterministic Kahn's Topological Sort (order-independent!)
  // -------------------------------------------------------------------------
  Mgr := TModManager.Create(MakeSemVer(2, 0, 0));
  MgrRev := TModManager.Create(MakeSemVer(2, 0, 0));
  try
    // Forward insertion order
    Mgr.AddManifest(MakeTestMod('core_lib',      'Core Lib',      '1.2.0', '2.0.0', '',                      '', 'missing_soft_hint', True));
    Mgr.AddManifest(MakeTestMod('nation_pack',   'Nation Pack',   '1.0.0', '2.0.0', 'core_lib >= 1.0.0',     '', '',                  True));
    Mgr.AddManifest(MakeTestMod('ai_overhaul',   'AI Overhaul',   '1.0.0', '2.0.0', 'core_lib >= 1.2.0',     '', '',                  True));
    Mgr.AddManifest(MakeTestMod('balance_patch', 'Balance Patch', '1.0.0', '2.0.0', 'nation_pack',           '', 'ai_overhaul',       True));
    Mgr.AddManifest(MakeTestMod('aaa_ui',        'AAA UI',        '1.0.0', '2.0.0', '',                      '', '',                  True));
    Mgr.AddManifest(MakeTestMod('disabled_mod',  'Disabled Mod',  '1.0.0', '2.0.0', 'nonexistent_dep',       '', '',                  False));

    // Scrambled / reverse insertion order
    MgrRev.AddManifest(MakeTestMod('disabled_mod',  'Disabled Mod',  '1.0.0', '2.0.0', 'nonexistent_dep',    '', '',                  False));
    MgrRev.AddManifest(MakeTestMod('balance_patch', 'Balance Patch', '1.0.0', '2.0.0', 'nation_pack',        '', 'ai_overhaul',       True));
    MgrRev.AddManifest(MakeTestMod('aaa_ui',        'AAA UI',        '1.0.0', '2.0.0', '',                   '', '',                  True));
    MgrRev.AddManifest(MakeTestMod('ai_overhaul',   'AI Overhaul',   '1.0.0', '2.0.0', 'core_lib >= 1.2.0',  '', '',                  True));
    MgrRev.AddManifest(MakeTestMod('nation_pack',   'Nation Pack',   '1.0.0', '2.0.0', 'core_lib >= 1.0.0',  '', '',                  True));
    MgrRev.AddManifest(MakeTestMod('core_lib',      'Core Lib',      '1.2.0', '2.0.0', '',                   '', 'missing_soft_hint', True));

    Res := Mgr.ResolveLoadOrder;
    ResRev := MgrRev.ResolveLoadOrder;

    // Expected lex-deterministic Kahn order:
    //   aaa_ui -> core_lib -> ai_overhaul -> nation_pack -> balance_patch
    OrderMatches := Res.Success and ResRev.Success and
                    (Length(Res.OrderedIds) = 5) and (Length(ResRev.OrderedIds) = 5) and
                    (Res.OrderedIds[0] = 'aaa_ui') and
                    (Res.OrderedIds[1] = 'core_lib') and
                    (Res.OrderedIds[2] = 'ai_overhaul') and
                    (Res.OrderedIds[3] = 'nation_pack') and
                    (Res.OrderedIds[4] = 'balance_patch');
    if OrderMatches then
    begin
      for I := 0 to 4 do
        if Res.OrderedIds[I] <> ResRev.OrderedIds[I] then
          OrderMatches := False;
    end;
    Check(OrderMatches, 'Kahn topological sort produces identical deterministic order regardless of input order');
  finally
    Mgr.Free;
    MgrRev.Free;
  end;

  // -------------------------------------------------------------------------
  // 4. Cycle Detection & Exact Chain Extraction
  // -------------------------------------------------------------------------
  Mgr := TModManager.Create(MakeSemVer(2, 0, 0));
  try
    Mgr.AddManifest(MakeTestMod('base_ok', 'Base OK', '1.0.0', '2.0.0', '',      '', '', True));
    Mgr.AddManifest(MakeTestMod('alpha',   'Alpha',   '1.0.0', '2.0.0', 'gamma', '', '', True));
    Mgr.AddManifest(MakeTestMod('beta',    'Beta',    '1.0.0', '2.0.0', 'alpha', '', '', True));
    Mgr.AddManifest(MakeTestMod('gamma',   'Gamma',   '1.0.0', '2.0.0', 'beta',  '', '', True));
    Res := Mgr.ResolveLoadOrder;
    Check((not Res.Success) and HasDiagKind(Res, mdkCycle) and
          (Length(Res.CycleModIds) = 4) and
          (Res.CycleModIds[0] = Res.CycleModIds[3]),
          '3-node dependency cycle rejected with closed cycle chain');
  finally
    Mgr.Free;
  end;

  // Self-cycle test
  Mgr := TModManager.Create(MakeSemVer(2, 0, 0));
  try
    Mgr.AddManifest(MakeTestMod('self_loop', 'Self Loop', '1.0.0', '2.0.0', 'self_loop', '', '', True));
    Res := Mgr.ResolveLoadOrder;
    Check((not Res.Success) and HasDiagKind(Res, mdkCycle) and
          (Length(Res.CycleModIds) = 2) and (Res.CycleModIds[0] = 'self_loop'),
          'Self-dependency cycle rejected cleanly');
  finally
    Mgr.Free;
  end;

  // -------------------------------------------------------------------------
  // 5. Missing Dependency, Disabled Dependency, Version Mismatch & Engine Check
  // -------------------------------------------------------------------------
  Mgr := TModManager.Create(MakeSemVer(2, 0, 0));
  try
    Mgr.AddManifest(MakeTestMod('old_lib',      'Old Lib',      '1.0.0', '2.0.0', '',                     '', '', True));
    Mgr.AddManifest(MakeTestMod('off_lib',      'Off Lib',      '1.0.0', '2.0.0', '',                     '', '', False));
    Mgr.AddManifest(MakeTestMod('needs_all',    'Needs All',    '1.0.0', '3.0.0', 'ghost_mod, off_lib, old_lib >= 2.0.0', '', '', True));
    Res := Mgr.ResolveLoadOrder;
    Check((not Res.Success) and
          HasDiagKind(Res, mdkEngineTooOld) and
          HasDiagKind(Res, mdkMissingDependency) and
          HasDiagKind(Res, mdkDisabledDependency) and
          HasDiagKind(Res, mdkVersionMismatch),
          'Detects MinEngineVersion, missing dep, disabled dep, and semver mismatch');
  finally
    Mgr.Free;
  end;

  // -------------------------------------------------------------------------
  // 6. Explicit Conflict & Duplicate ID Detection
  // -------------------------------------------------------------------------
  Mgr := TModManager.Create(MakeSemVer(2, 0, 0));
  try
    Mgr.AddManifest(MakeTestMod('econ_a', 'Econ A', '1.0.0', '2.0.0', '', 'econ_b', '', True));
    Mgr.AddManifest(MakeTestMod('econ_b', 'Econ B', '1.0.0', '2.0.0', '', 'econ_a', '', True));
    Res := Mgr.ResolveLoadOrder;
    Check((not Res.Success) and HasDiagKind(Res, mdkConflict) and (Length(Res.Diagnostics) = 1),
          'Explicit mutual conflict reported once without duplicate spam');

    Mgr.SetModEnabled('econ_b', False);
    Res := Mgr.ResolveLoadOrder;
    Check(Res.Success and (not HasDiagKind(Res, mdkConflict)) and (Length(Res.OrderedIds) = 1),
          'Disabling conflicting mod resolves explicit conflict');
  finally
    Mgr.Free;
  end;

  Mgr := TModManager.Create(MakeSemVer(2, 0, 0));
  try
    Mgr.AddManifest(MakeTestMod('dup_mod', 'Dup First',  '1.0.0', '2.0.0', '', '', '', True));
    Mgr.AddManifest(MakeTestMod('DUP_MOD', 'Dup Second', '1.1.0', '2.0.0', '', '', '', True));
    Res := Mgr.ResolveLoadOrder;
    Check((not Res.Success) and HasDiagKind(Res, mdkDuplicateId),
          'Case-insensitive duplicate enabled mod Id rejected cleanly');
  finally
    Mgr.Free;
  end;

  // -------------------------------------------------------------------------
  // 7. End-to-End Disk Discovery + Legacy Dir + VFS Overlay & Override Detector
  // -------------------------------------------------------------------------
  TempRoot := GetTempRootDir + 'c3_modmgr_selftest_' + IntToStr(Integer(GetCurrentProcessId));
  DeleteDirectoryRecursive(TempRoot);
  try
    ModDirA        := TempRoot + '\mod_base_scripts';
    ModDirB        := TempRoot + '\mod_balance_override';
    ModDirLegacy   := TempRoot + '\LegacyGraphicsPack';
    ModDirDisabled := TempRoot + '\mod_disabled_pack';

    ForceDirectories(ModDirA + '\data\scripts\lib');
    ForceDirectories(ModDirB + '\data\scripts\lib');
    ForceDirectories(ModDirLegacy + '\data\textures');
    ForceDirectories(ModDirDisabled + '\data\scripts\lib');

    // Mod A: base scripts mod
    WriteTextFileSimple(
      ModDirA + '\mod.ini',
      '[Mod]' + #13#10 +
      'Id = base_scripts' + #13#10 +
      'Name = Base Scripts' + #13#10 +
      'Version = 1.0.0' + #13#10 +
      'Author = TeamA' + #13#10 +
      'MinEngineVersion = 2.0.0' + #13#10 +
      'Enabled = true' + #13#10
    );
    WriteTextFileSimple(ModDirA + '\data\scripts\lib\unit.script', '// base unit');
    WriteTextFileSimple(ModDirA + '\data\scripts\lib\economy.script', '// base econ');

    // Mod B: requires base_scripts, overrides data/scripts/lib/unit.script
    WriteTextFileSimple(
      ModDirB + '\mod.ini',
      '[Mod]' + #13#10 +
      'Id = balance_override' + #13#10 +
      'Name = Balance Override' + #13#10 +
      'Version = 1.1.0' + #13#10 +
      'Author = TeamB' + #13#10 +
      'MinEngineVersion = 2.0.0' + #13#10 +
      'Requires = base_scripts >= 1.0.0' + #13#10 +
      'Enabled = true' + #13#10
    );
    WriteTextFileSimple(ModDirB + '\data\scripts\lib\unit.script', '// overridden unit');

    // Legacy mod directory (no mod.ini at all!)
    WriteTextFileSimple(ModDirLegacy + '\data\textures\banner.dds', 'DDS_FAKE');

    // Disabled mod (must NOT appear in VFS!)
    WriteTextFileSimple(
      ModDirDisabled + '\mod.ini',
      '[Mod]' + #13#10 +
      'Id = disabled_override' + #13#10 +
      'Name = Disabled Override' + #13#10 +
      'Version = 1.0.0' + #13#10 +
      'Enabled = false' + #13#10
    );
    WriteTextFileSimple(ModDirDisabled + '\data\scripts\lib\unit.script', '// disabled');
    WriteTextFileSimple(ModDirDisabled + '\data\scripts\lib\secret.script', '// disabled only');

    Mgr := TModManager.Create(MakeSemVer(2, 0, 0));
    try
      Check(Mgr.DiscoverModsInDirectory(TempRoot) = 4,
            'Discovers modern, legacy bare directory, and disabled mods from disk');

      M := Mgr.GetMod(Mgr.FindModIndexById('legacygraphicspack'));
      Check((M.Id = 'legacygraphicspack') and M.IsLegacy and M.Enabled,
            'Bare legacy directory without mod.ini synthesized cleanly');

      Res := Mgr.ResolveLoadOrder;
      Check(Res.Success and (Length(Res.OrderedIds) = 3),
            'Disk-discovered mods resolve cleanly (disabled excluded)');

      Vfs := Mgr.BuildVirtualFileIndex(Res, False);
      Check((Vfs.TotalFiles = 3) and (Vfs.ConflictCount = 1),
            'VFS builds 3 unique virtual paths with 1 override conflict (excludes mod.ini & disabled mod)');

      Check(FindVirtualFile(Vfs, 'DATA\Scripts\Lib\Unit.Script', Entry) and
            (Entry.RelativePath = 'data/scripts/lib/unit.script') and
            (Entry.WinningModId = 'balance_override') and
            Entry.HasOverrideConflict and
            (Length(Entry.OverriddenModIds) = 1) and
            (Entry.OverriddenModIds[0] = 'base_scripts'),
            'VFS resolves data/scripts/lib/unit.script -> winner balance_override, overrides base_scripts');

      Check(FindVirtualFile(Vfs, 'data/textures/banner.dds', Entry) and
            (Entry.WinningModId = 'legacygraphicspack') and
            (not Entry.HasOverrideConflict),
            'VFS resolves legacy mod unique file with no conflict');

      Check((not FindVirtualFile(Vfs, 'mod.ini', Entry)) and
            (not FindVirtualFile(Vfs, 'data/scripts/lib/secret.script', Entry)),
            'VFS excludes mod.ini manifests and disabled mod files');

      Conflicts := GetOverrideConflicts(Vfs);
      Check((Length(Conflicts) = 1) and
            (Conflicts[0].RelativePath = 'data/scripts/lib/unit.script'),
            'GetOverrideConflicts returns exact conflicting virtual file list');

      // Add a third mod via in-memory manifest + files to verify 3-way override chain
      Mgr.AddManifest(MakeTestMod('final_hotfix', 'Final Hotfix', '1.0.0', '2.0.0', '', '', 'balance_override', True));
      SetLength(Warns, 1);
      Warns[0] := 'data/scripts/lib/unit.script';
      Mgr.SetModFiles('final_hotfix', Warns);
      Res := Mgr.ResolveLoadOrder;
      Vfs := Mgr.BuildVirtualFileIndex(Res, False);
      Check(Res.Success and
            FindVirtualFile(Vfs, 'data/scripts/lib/unit.script', Entry) and
            (Entry.WinningModId = 'final_hotfix') and
            (Length(Entry.OverriddenModIds) = 2) and
            (Entry.OverriddenModIds[0] = 'base_scripts') and
            (Entry.OverriddenModIds[1] = 'balance_override') and
            (Pos('[OVERRIDE]', FormatVirtualFileReport(Vfs)) > 0) and
            (Pos('Resolved Load Order', FormatLoadOrderReport(Res)) > 0),
            '3-way VFS override chain preserves exact overridden order & formats reports');
    finally
      Mgr.Free;
    end;
  finally
    DeleteDirectoryRecursive(TempRoot);
  end;

  Result := FailedCount = 0;
  Report := Report + 'Summary: ' + IntToStr(PassedCount) + ' passed, ' +
            IntToStr(FailedCount) + ' failed.' + #13#10;
end;

function RunModManagerSelfTest: Boolean;
var
  IgnoredReport: AnsiString;
begin
  Result := RunModManagerSelfTest(IgnoredReport);
end;

end.
