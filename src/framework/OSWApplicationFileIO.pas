unit OSWApplicationFileIO;

interface
uses Classes, SysUtils, OSWFileStream, OSWPak, OSWMod;


type

  TAFIOFileStreamCreate = function(const filename: AnsiString; mode: Word; buffered: Boolean): TStream;
  TAFIOFileStreamExists = function(const filename: AnsiString): Boolean;
  TAFIOFileStreamCreateEvent = function(const filename: AnsiString; mode: Word): TStream of object;
  TAFIOFileStreamExistsEvent = function(const filename: AnsiString): Boolean of object;

  TOSWApplicationFileIO = class(TComponent) // @size $40
  public
    FDlc: TOSWModLibrary; // @offset $30
    FMods: TOSWModLibrary; // @offset $34
    FPaks: TOSWPakCollection; // @offset $38
    FPackagePath: AnsiString; // @offset $3C
    constructor Create(AOwner: TComponent); override; // @addr $4C37DC @slot $2C
    procedure Reload; // @addr $4C3960
    destructor Destroy; override; // @addr $4C390C
    procedure Release; virtual; // @addr $4C3984 @slot $30
    function GetFileStream(const FileName: AnsiString; Mode: Word; InMemory: Boolean): TStream; // @addr $4C398C
    function GetFileStreamExists(const FileName: AnsiString): Boolean; // @addr $4C39A8
    procedure LoadPackeges(Files: TStrings); // @addr $4C39CC
    procedure GetDir(const Mask: AnsiString; List: TStringList); // @addr $4C3CF8
    procedure LoadPackegesFromRoot(const Path: AnsiString; Recursive: Boolean); // @addr $4C3C90
  published
    property DlcLibrary: TOSWModLibrary read FDlc;
    property ModLibrary: TOSWModLibrary read FMods;
    property PakCollect: TOSWPakCollection read FPaks;
  end;

  TDataFileCapability = (dfcRead, dfcWrite); // @size $01
  TDataFileCapabilities = set of TDataFileCapability; // @size $01

  TDataFile = class(TPersistent) // @size $0C
  public
    FOwner: TPersistent; // @offset $04
    FResourceName: AnsiString; // @offset $08
    constructor Create(AOwner: TPersistent); virtual; // @addr $4C3D2C @slot $0C
    destructor Destroy; override; // @addr $4C3D68
    class function Capabilities: TDataFileCapabilities; virtual; // @addr $4C3D90 @slot $10
    function GetOwner: TPersistent; override; // @addr $4C3D9C @dmt -1
    function CreateCopy(AOwner: TPersistent): TDataFile; virtual; // @addr $4C3DA0 @slot $14
    procedure LoadFromFile(const FileName: AnsiString); virtual; // @addr $4C3DC0 @slot $18
    procedure SaveToFile(const FileName: AnsiString); virtual; // @addr $4C3E5C @slot $1C
    procedure LoadFromStream(Stream: TStream); virtual; abstract; // @slot $20
    procedure AddFromStream(Stream: TStream); virtual; abstract; // @slot $24
    procedure SaveToStream(Stream: TStream); virtual; // @addr $4C3EF8 @slot $28
  end;

  TDataFileClass = class of TDataFile;

var
  vAFIOModDir: AnsiString = 'mods'; // @addr $8F4D2C
  vAFIOModIni: AnsiString = 'mods.ini'; // @addr $8F4D30
  vAFIODlcDir: AnsiString = 'dlcs'; // @addr $8F4D34
  vAFIODlcIni: AnsiString = 'dlcs.ini'; // @addr $8F4D38
  vAFIOFileStreamCreate: TAFIOFileStreamCreate = nil; // @addr $8F4D3C @indirect $8FC8F8
  vAFIOFileStreamExists: TAFIOFileStreamExists = nil; // @addr $8F4D40 @indirect $8FBCE0
  vApplicationFileIO: TOSWApplicationFileIO = nil; // @addr $8F4D44 @indirect $8FC160


function OSWDirectoryExists(const Path: AnsiString): Boolean; // @addr $4C3188
function OSWFindFirst(const Path: AnsiString; Attr: Integer; out Search: TSearchRec): Integer; // @addr $4C3198
function OSWFindNext(var Search: TSearchRec): Integer; // @addr $4C31C4
procedure OSWFindClose(var Search: TSearchRec); // @addr $4C31CC
procedure FillStreamZeroBytes(Stream: TStream; Count: Integer); // @addr $4C31D4
function CreateFileStream(const FileName: AnsiString; Mode: Word; InMemory: Boolean): TStream; // @addr $4C32FC

function CreateFileZipStream(const FileName: AnsiString; Mode: Word; InMemory: Boolean): TStream; // @addr $4C3460

function OSWExtractFileName(const FileName: AnsiString): AnsiString; // @addr $4C3128
function OSWDeleteFile(const FileName: AnsiString): Boolean; // @unbound
function OSWRenameFile(const OldName, NewName: AnsiString): Boolean; // @addr $4C3180
function OSWCreateDir(const Path: AnsiString): Boolean; // @addr $4C3190
function CreateDirectories(Path: AnsiString): Boolean; // @addr $4C322C
function ApplicationFileIOStored: Boolean; // @addr $4C3FAC
function ApplicationFileIO: TOSWApplicationFileIO; // @addr $4C3FB8

function FileStreamExists(const FileName: AnsiString): Boolean; // @addr $4C3618

function FileStreamDir(const Mask: AnsiString; Files: TStringList): Integer; // @addr $4C36D8
function OSWForceDirectories(const Path: AnsiString): Boolean; // @unbound
function CreateFileMemoryStream(const FileName: AnsiString; Mode: Word): TStream; // @unbound
procedure StringListLoadFromFile(const FileName: AnsiString; Strings: TStrings); // @unbound
function ApplicationFileIOCreate(AOwner: TComponent; Path: AnsiString; Recursive: Boolean): TOSWApplicationFileIO; // @unbound
procedure ApplicationFileIOFree; // @unbound
procedure ApplicationFileIOEnable(Files, Mods: Boolean); // @unbound
procedure ApplicationFileIODisable(Files, Mods: Boolean); // @unbound
procedure FileExistsCacheInvalidateAll;
{$IFDEF FPC}{$IFNDEF LINUX}
function OSWPathToWide(const Path: AnsiString): UnicodeString;
function OSWPathToSystemEncoding(const Path: AnsiString): AnsiString;
function OSWUtf8ToAcp(const S: AnsiString): AnsiString;
procedure OSWPrefetchAssetsParallel(const Paths: array of AnsiString);
{$ENDIF}{$ENDIF}

implementation

{$IFDEF FPC}
  {$IFNDEF LINUX}
    {$DEFINE AFIO_FPC_WIN}
  {$ENDIF}
{$ENDIF}

uses OSWZipFile, {$IFDEF LINUX}LazFileUtils, {$ENDIF}debug{$IFDEF AFIO_FPC_WIN}, Windows, SyncObjs, XAssetCache, XPortSettings, XBatchRenderer{$ENDIF};

var
  ActiveFileIO: TOSWApplicationFileIO = nil; // @addr $8F4D48
  SavedFileIO: TOSWApplicationFileIO = nil;
  SavedFileStreamCreate: TAFIOFileStreamCreate = nil;
  SavedFileStreamExists: TAFIOFileStreamExists = nil;

{$IFDEF FPC}
{$IFNDEF LINUX}
const
  cVfsAssetCacheIniName      = 'cossacks.ini';
  cVfsZipCachePrefix         = 'zip:';
  cFileExistsCacheSlots      = 16384;
  cFileExistsCacheMask       = cFileExistsCacheSlots - 1;
  cFileExistsCacheMaxEntries = 10240;
  cInvalidFileAttributes     = DWORD($FFFFFFFF);
  cMB_ERR_INVALID_CHARS      = $00000008;

function IsPureAsciiStr(const S: AnsiString): Boolean; inline;
var
  I, Len: Integer;
  P: PByte;
begin
  Len := Length(S);
  P := PByte(Pointer(S));
  for I := 0 to Len - 1 do
    if PByteArray(P)^[I] >= $80 then
    begin
      Result := False;
      Exit;
    end;
  Result := True;
end;

{ Decodes one path segment (no separators) to UTF-16: valid UTF-8 first,
  otherwise the Windows ANSI code page (CP1251 game UI strings). }
function DecodePathSegmentToWide(P: PAnsiChar; Len: Integer): UnicodeString;
var
  WLen, I: Integer;
  HighByte: Boolean;
begin
  Result := '';
  if Len <= 0 then Exit;
  HighByte := False;
  for I := 0 to Len - 1 do
    if Byte(P[I]) >= $80 then
    begin
      HighByte := True;
      Break;
    end;
  if HighByte then
  begin
    WLen := Windows.MultiByteToWideChar(CP_UTF8, cMB_ERR_INVALID_CHARS, P, Len, nil, 0);
    if WLen > 0 then
    begin
      SetLength(Result, WLen);
      Windows.MultiByteToWideChar(CP_UTF8, cMB_ERR_INVALID_CHARS, P, Len, PWideChar(Result), WLen);
      Exit;
    end;
    WLen := Windows.MultiByteToWideChar(CP_ACP, 0, P, Len, nil, 0);
    if WLen > 0 then
    begin
      SetLength(Result, WLen);
      Windows.MultiByteToWideChar(CP_ACP, 0, P, Len, PWideChar(Result), WLen);
      Exit;
    end;
  end;
  SetLength(Result, Len);
  for I := 0 to Len - 1 do
    Result[I + 1] := WideChar(Byte(P[I]));
end;

{ Paths are often mixed: a UTF-8 Documents root (localized OneDrive folder) joined
  with a CP1251 file name from the game UI. Decode each segment separately. }
function OSWPathToWide(const Path: AnsiString): UnicodeString;
var
  Len, WLen, I, SegStart: Integer;
begin
  Len := Length(Path);
  if Len = 0 then
  begin
    Result := '';
    Exit;
  end;
  if IsPureAsciiStr(Path) then
  begin
    Result := UnicodeString(Path);
    Exit;
  end;
  WLen := Windows.MultiByteToWideChar(CP_UTF8, cMB_ERR_INVALID_CHARS, PAnsiChar(Path), Len, nil, 0);
  if WLen > 0 then
  begin
    SetLength(Result, WLen);
    Windows.MultiByteToWideChar(CP_UTF8, cMB_ERR_INVALID_CHARS, PAnsiChar(Path), Len, PWideChar(Result), WLen);
    Exit;
  end;
  Result := '';
  SegStart := 1;
  for I := 1 to Len + 1 do
    if (I > Len) or (Path[I] = '\') or (Path[I] = '/') then
    begin
      if I > SegStart then
        Result := Result + DecodePathSegmentToWide(@Path[SegStart], I - SegStart);
      if I <= Len then
        Result := Result + WideChar(Path[I]);
      SegStart := I + 1;
    end;
end;

function OSWPathToSystemEncoding(const Path: AnsiString): AnsiString;
var
  Len, WLen, U8Len: Integer;
  WBuf: UnicodeString;
begin
  Len := Length(Path);
  if (Len = 0) or IsPureAsciiStr(Path) then
  begin
    Result := Path;
    Exit;
  end;
  // Already valid UTF-8 -> return as-is.
  if Windows.MultiByteToWideChar(CP_UTF8, cMB_ERR_INVALID_CHARS, PAnsiChar(Path), Len, nil, 0) > 0 then
  begin
    Result := Path;
    Exit;
  end;
  // Pure ACP or mixed UTF-8 + ACP segments -> UTF-16 (per segment) -> UTF-8.
  WBuf := OSWPathToWide(Path);
  WLen := Length(WBuf);
  if WLen <= 0 then
  begin
    Result := Path;
    Exit;
  end;
  U8Len := Windows.WideCharToMultiByte(CP_UTF8, 0, PWideChar(WBuf), WLen, nil, 0, nil, nil);
  if U8Len <= 0 then
  begin
    Result := Path;
    Exit;
  end;
  SetLength(Result, U8Len);
  Windows.WideCharToMultiByte(CP_UTF8, 0, PWideChar(WBuf), WLen, PAnsiChar(Result), U8Len, nil, nil);
end;

function OSWUtf8ToAcp(const S: AnsiString): AnsiString;
var
  Len, WLen, AcpLen: Integer;
  WBuf: UnicodeString;
  UsedDefault: Windows.BOOL;
begin
  Len := Length(S);
  if (Len = 0) or IsPureAsciiStr(S) then
  begin
    Result := S;
    Exit;
  end;
  // Only convert if S is actually valid UTF-8; leave already-ACP strings untouched.
  WLen := Windows.MultiByteToWideChar(CP_UTF8, cMB_ERR_INVALID_CHARS, PAnsiChar(S), Len, nil, 0);
  if WLen <= 0 then
  begin
    Result := S;
    Exit;
  end;
  SetLength(WBuf, WLen);
  Windows.MultiByteToWideChar(CP_UTF8, cMB_ERR_INVALID_CHARS, PAnsiChar(S), Len, PWideChar(WBuf), WLen);
  UsedDefault := False;
  AcpLen := Windows.WideCharToMultiByte(CP_ACP, 0, PWideChar(WBuf), WLen, nil, 0, nil, @UsedDefault);
  if (AcpLen <= 0) or UsedDefault then
  begin
    Result := S;
    Exit;
  end;
  SetLength(Result, AcpLen);
  Windows.WideCharToMultiByte(CP_ACP, 0, PWideChar(WBuf), WLen, PAnsiChar(Result), AcpLen, nil, nil);
end;

type
  TFileExistsCacheSlot = record
    Hash: LongWord;
    Key: AnsiString;
    Exists: Boolean;
    Occupied: Boolean;
  end;

var
  GAssetCacheInitState: LongInt = 0; { 0 = uninit, 1 = initialized, -1 = finalized }
  GAssetCacheInitLock: SyncObjs.TCriticalSection = nil;
  GFileExistsCacheLock: TRTLCriticalSection;
  GFileExistsCacheReady: Boolean = False;
  GFileExistsCacheSlots: array of TFileExistsCacheSlot;
  GFileExistsCacheCount: Integer = 0;
  GFileExistsCacheGen: LongWord = 0;

function NormalizeFileExistsKey(const Path: AnsiString; out NormKey: AnsiString;
  out Hash: LongWord): Boolean;
var
  Len, StartIdx, I, OutLen: Integer;
  Ch: AnsiChar;
  H: LongWord;
begin
  Result := False;
  NormKey := '';
  Hash := 0;
  Len := Length(Path);
  if Len = 0 then
    Exit;
  StartIdx := 1;
  while (StartIdx + 1 <= Len) and (Path[StartIdx] = '.') and
        ((Path[StartIdx + 1] = '\') or (Path[StartIdx + 1] = '/')) do
    Inc(StartIdx, 2);
  if StartIdx > Len then
    Exit;
  SetLength(NormKey, Len - StartIdx + 1);
  OutLen := 0;
  H := $811C9DC5;
  for I := StartIdx to Len do
  begin
    Ch := Path[I];
    if Ch = '/' then
      Ch := '\'
    else if (Ch >= 'A') and (Ch <= 'Z') then
      Ch := AnsiChar(Ord(Ch) + 32);
    if (Ch = '\') and (OutLen > 1) and (NormKey[OutLen] = '\') then
      Continue;
    Inc(OutLen);
    NormKey[OutLen] := Ch;
    H := (H xor LongWord(Ord(Ch))) * $01000193;
  end;
  if OutLen = 0 then
  begin
    NormKey := '';
    Exit;
  end;
  if OutLen <> Length(NormKey) then
    SetLength(NormKey, OutLen);
  Hash := H;
  Result := True;
end;

procedure ClearFileExistsCacheLocked;
var
  I: Integer;
begin
  Inc(GFileExistsCacheGen);
  if GFileExistsCacheCount = 0 then
    Exit;
  for I := 0 to High(GFileExistsCacheSlots) do
  begin
    if GFileExistsCacheSlots[I].Occupied then
    begin
      GFileExistsCacheSlots[I].Occupied := False;
      GFileExistsCacheSlots[I].Exists := False;
      GFileExistsCacheSlots[I].Hash := 0;
      GFileExistsCacheSlots[I].Key := '';
    end;
  end;
  GFileExistsCacheCount := 0;
end;

function CachedDiskFileExists(const FileName: AnsiString): Boolean;
var
  NormKey: AnsiString;
  WPath: UnicodeString;
  H, Slot, StartGen: LongWord;
  Attrs: DWORD;
begin
  if FileName = '' then
  begin
    Result := False;
    Exit;
  end;
  if (not gPortSettings.FastParserAndIO) or (not GFileExistsCacheReady) then
  begin
    WPath := OSWPathToWide(FileName);
    Attrs := Windows.GetFileAttributesW(PWideChar(WPath));
    Result := (Attrs <> cInvalidFileAttributes) and ((Attrs and FILE_ATTRIBUTE_DIRECTORY) = 0);
    Exit;
  end;
  if not NormalizeFileExistsKey(FileName, NormKey, H) then
  begin
    Result := False;
    Exit;
  end;

  EnterCriticalSection(GFileExistsCacheLock);
  try
    StartGen := GFileExistsCacheGen;
    if Length(GFileExistsCacheSlots) > 0 then
    begin
      Slot := H and cFileExistsCacheMask;
      while GFileExistsCacheSlots[Slot].Occupied do
      begin
        if (GFileExistsCacheSlots[Slot].Hash = H) and
           (GFileExistsCacheSlots[Slot].Key = NormKey) then
        begin
          Result := GFileExistsCacheSlots[Slot].Exists;
          Exit;
        end;
        Slot := (Slot + 1) and cFileExistsCacheMask;
      end;
    end;
  finally
    LeaveCriticalSection(GFileExistsCacheLock);
  end;

  WPath := OSWPathToWide(FileName);
  Attrs := Windows.GetFileAttributesW(PWideChar(WPath));
  Result := (Attrs <> cInvalidFileAttributes) and ((Attrs and FILE_ATTRIBUTE_DIRECTORY) = 0);

  if gPortSettings.FastParserAndIO and GFileExistsCacheReady then
  begin
    EnterCriticalSection(GFileExistsCacheLock);
    try
      if GFileExistsCacheGen <> StartGen then
        Exit;
      if Length(GFileExistsCacheSlots) = 0 then
        SetLength(GFileExistsCacheSlots, cFileExistsCacheSlots);
      if GFileExistsCacheCount >= cFileExistsCacheMaxEntries then
        ClearFileExistsCacheLocked;
      Slot := H and cFileExistsCacheMask;
      while GFileExistsCacheSlots[Slot].Occupied do
      begin
        if (GFileExistsCacheSlots[Slot].Hash = H) and
           (GFileExistsCacheSlots[Slot].Key = NormKey) then
        begin
          GFileExistsCacheSlots[Slot].Exists := Result;
          Exit;
        end;
        Slot := (Slot + 1) and cFileExistsCacheMask;
      end;
      GFileExistsCacheSlots[Slot].Hash := H;
      GFileExistsCacheSlots[Slot].Key := NormKey;
      GFileExistsCacheSlots[Slot].Exists := Result;
      GFileExistsCacheSlots[Slot].Occupied := True;
      Inc(GFileExistsCacheCount);
    finally
      LeaveCriticalSection(GFileExistsCacheLock);
    end;
  end;
end;

function IsReadOnlyFileMode(Mode: Word): Boolean;
begin
  { In FPC, fmCreate = $FF00 (unlike Delphi's $FFFF), so (fmCreate and 3) = 0! }
  Result := ((Mode and fmCreate) <> fmCreate) and ((Mode and 3) = fmOpenRead);
end;

function IsVfsCacheBypassed: Boolean;
begin
  Result := (SavedFileIO <> nil) or Assigned(SavedFileStreamCreate);
end;

function ResolveAssetCacheIniPath: AnsiString;
var
  ExeIni: AnsiString;
begin
  if FileExists(cVfsAssetCacheIniName) then
  begin
    Result := cVfsAssetCacheIniName;
    Exit;
  end;
  ExeIni := ExtractFilePath(ParamStr(0)) + cVfsAssetCacheIniName;
  if FileExists(ExeIni) then
    Result := ExeIni
  else
    Result := '';
end;

function GetVfsAssetCache: TAssetMemoryCache;
var
  State: LongInt;
  IniPath: AnsiString;
begin
  State := GAssetCacheInitState;
  if State = 1 then
  begin
    Result := GlobalAssetCache;
    Exit;
  end;
  if State < 0 then
  begin
    Result := nil;
    Exit;
  end;
  if GAssetCacheInitLock <> nil then
    GAssetCacheInitLock.Enter;
  try
    if GAssetCacheInitState = 0 then
    begin
      IniPath := ResolveAssetCacheIniPath;
      Result := InitGlobalAssetCache(IniPath);
      InterlockedExchange(GAssetCacheInitState, 1);
    end
    else if GAssetCacheInitState = 1 then
      Result := GlobalAssetCache
    else
      Result := nil;
  finally
    if GAssetCacheInitLock <> nil then
      GAssetCacheInitLock.Leave;
  end;
end;

procedure InvalidateVfsAssetCache(const FileName: AnsiString);
var
  Cache: TAssetMemoryCache;
  NormKey: AnsiString;
begin
  if (GAssetCacheInitState <> 1) or (FileName = '') then
    Exit;
  Cache := GlobalAssetCache;
  if Cache <> nil then
  begin
    Cache.Invalidate(FileName);
    NormKey := NormalizeAssetCacheKey(FileName);
    if NormKey <> '' then
      Cache.Invalidate(cVfsZipCachePrefix + NormKey);
  end;
end;

procedure ClearVfsAssetCache;
var
  Cache: TAssetMemoryCache;
begin
  if GAssetCacheInitState <> 1 then
    Exit;
  Cache := GlobalAssetCache;
  if Cache <> nil then
    Cache.Clear(False);
end;

function TryOpenFromVfsAssetCache(const CacheKey: AnsiString): TStream;
var
  Cache: TAssetMemoryCache;
begin
  Result := nil;
  if (CacheKey = '') or IsVfsCacheBypassed then
    Exit;
  Cache := GetVfsAssetCache;
  if Cache = nil then
    Exit;
  if (not Cache.CachePakReads) and (not Cache.CacheLooseFiles) then
    Exit;
  { OpenReadView checks FEnabled inside its own read lock (avoids redundant lock roundtrip) }
  Result := Cache.OpenReadView(CacheKey);
end;

function WillVfsAssetCacheStore(FromPak: Boolean): Boolean;
var
  Cache: TAssetMemoryCache;
begin
  Result := False;
  if IsVfsCacheBypassed then
    Exit;
  Cache := GetVfsAssetCache;
  if Cache = nil then
    Exit;
  if FromPak then
    Result := Cache.CachePakReads
  else
    Result := Cache.CacheLooseFiles;
end;

function TryStoreInVfsAssetCache(const CacheKey: AnsiString; Source: TStream;
  FromPak: Boolean): TStream;
var
  Cache: TAssetMemoryCache;
  CachedView: TCustomMemoryStream;
begin
  Result := Source;
  if (Source = nil) or (CacheKey = '') or IsVfsCacheBypassed then
    Exit;
  Cache := GetVfsAssetCache;
  if Cache = nil then
    Exit;
  if FromPak then
  begin
    if not Cache.CachePakReads then
      Exit;
  end
  else
  begin
    if not Cache.CacheLooseFiles then
      Exit;
  end;
  try
    { PutStream checks FEnabled inside its own lock }
    if Cache.PutStream(CacheKey, Source) then
    begin
      CachedView := Cache.OpenReadView(CacheKey);
      if CachedView <> nil then
      begin
        Source.Free;
        Result := CachedView;
        Exit;
      end;
    end;
    if Source.Position <> 0 then
      Source.Position := 0;
  except
    try
      if Source.Position <> 0 then
        Source.Position := 0;
    except
    end;
    Result := Source;
  end;
end;

type
  TPrefetchSourceKind = (pskDiskFile, pskPakEntry);

  TPrefetchTask = record
    OrigPath: AnsiString;
    SourceKind: TPrefetchSourceKind;
    DiskPathW: UnicodeString;
    PakIndex: Integer;
    Offset: Int64;
    Size: Int64;
    Flags: Integer;
  end;

  TPrefetchTaskArray = array of TPrefetchTask;

  TPrefetchSeenSlot = record
    Hash: LongWord;
    Key: AnsiString;
    Occupied: Boolean;
  end;

  PPrefetchContext = ^TPrefetchContext;
  TPrefetchContext = record
    Cache: TAssetMemoryCache;
    Tasks: PByte;            { Points to first TPrefetchTask }
    TaskCount: Integer;
    PakWidePaths: array of UnicodeString;
    PakCount: Integer;
    MaxEntryBytes: Int64;
    NextTaskIdx: LongInt;    { Atomic work-stealing cursor }
  end;

function PrefetchSeekFile64(Handle: THandle; Offset: Int64): Boolean;
const
  cInvalidSetFilePtr = DWORD($FFFFFFFF);
var
  LoPart, HiPart: LongInt;
  Res: DWORD;
begin
  LoPart := LongInt(DWORD(QWord(Offset) and $FFFFFFFF));
  HiPart := LongInt(DWORD(QWord(Offset) shr 32));
  Res := Windows.SetFilePointer(Handle, LoPart, @HiPart, FILE_BEGIN);
  Result := (Res <> cInvalidSetFilePtr) or (Windows.GetLastError = NO_ERROR);
end;

function PrefetchReadExact(Handle: THandle; Dest: PByte; Size: Int64): Boolean;
var
  Remaining: Int64;
  Chunk, BytesRead: DWORD;
begin
  Result := True;
  Remaining := Size;
  while Remaining > 0 do
  begin
    if Remaining > (16 * 1024 * 1024) then
      Chunk := 16 * 1024 * 1024
    else
      Chunk := DWORD(Remaining);
    BytesRead := 0;
    if (not Windows.ReadFile(Handle, Dest^, Chunk, BytesRead, nil)) or (BytesRead = 0) then
    begin
      Result := False;
      Exit;
    end;
    Inc(Dest, BytesRead);
    Dec(Remaining, BytesRead);
  end;
end;

function ComparePrefetchTasks(const A, B: TPrefetchTask): Integer; inline;
begin
  if Ord(A.SourceKind) <> Ord(B.SourceKind) then
  begin
    if Ord(A.SourceKind) < Ord(B.SourceKind) then Result := -1 else Result := 1;
    Exit;
  end;
  if A.SourceKind = pskPakEntry then
  begin
    if A.PakIndex <> B.PakIndex then
    begin
      if A.PakIndex < B.PakIndex then Result := -1 else Result := 1;
      Exit;
    end;
    if A.Offset < B.Offset then Result := -1
    else if A.Offset > B.Offset then Result := 1
    else Result := 0;
  end
  else
    Result := 0;
end;

procedure SortPrefetchTasks(var Tasks: TPrefetchTaskArray; LowIdx, HighIdx: Integer);
var
  I, J: Integer;
  Pivot, Tmp: TPrefetchTask;
begin
  while LowIdx < HighIdx do
  begin
    I := LowIdx;
    J := HighIdx;
    Pivot := Tasks[(LowIdx + HighIdx) shr 1];
    repeat
      while ComparePrefetchTasks(Tasks[I], Pivot) < 0 do Inc(I);
      while ComparePrefetchTasks(Tasks[J], Pivot) > 0 do Dec(J);
      if I <= J then
      begin
        if I <> J then
        begin
          Tmp := Tasks[I];
          Tasks[I] := Tasks[J];
          Tasks[J] := Tmp;
        end;
        Inc(I);
        Dec(J);
      end;
    until I > J;
    if (J - LowIdx) < (HighIdx - I) then
    begin
      if LowIdx < J then
        SortPrefetchTasks(Tasks, LowIdx, J);
      LowIdx := I;
    end
    else
    begin
      if I < HighIdx then
        SortPrefetchTasks(Tasks, I, HighIdx);
      HighIdx := J;
    end;
  end;
end;

procedure PrefetchAssetsWorker(StartIdx, EndIdx, WorkerIdx: Integer; Context: Pointer);
const
  cInvalidFileSize = DWORD($FFFFFFFF);
type
  PPrefetchTask = ^TPrefetchTask;
var
  Ctx: PPrefetchContext;
  TaskBase: PPrefetchTask;
  Task: PPrefetchTask;
  Idx, I, PakIdx: Integer;
  PakHandles: array of THandle;
  PakFailed: array of Boolean;
  Buf: array of Byte;
  H: THandle;
  LoSize, HiSize: DWORD;
  FileSize: Int64;
  DummyByte: Byte;
begin
  Ctx := PPrefetchContext(Context);
  if (Ctx = nil) or (Ctx^.Cache = nil) or (Ctx^.TaskCount <= 0) then
    Exit;

  { Suppress unused parameter warnings }
  if (StartIdx < 0) and (EndIdx < 0) and (WorkerIdx < 0) then
    Exit;

  TaskBase := PPrefetchTask(Ctx^.Tasks);
  DummyByte := 0;

  if Ctx^.PakCount > 0 then
  begin
    SetLength(PakHandles, Ctx^.PakCount);
    SetLength(PakFailed, Ctx^.PakCount);
    for I := 0 to Ctx^.PakCount - 1 do
    begin
      PakHandles[I] := INVALID_HANDLE_VALUE;
      PakFailed[I] := False;
    end;
  end;

  try
    while True do
    begin
      Idx := Windows.InterlockedIncrement(Ctx^.NextTaskIdx) - 1;
      if Idx >= Ctx^.TaskCount then
        Break;

      Task := TaskBase;
      Inc(Task, Idx);

      try
        if Task^.SourceKind = pskPakEntry then
        begin
          PakIdx := Task^.PakIndex;
          if (PakIdx < 0) or (PakIdx >= Ctx^.PakCount) or PakFailed[PakIdx] then
            Continue;

          H := PakHandles[PakIdx];
          if H = INVALID_HANDLE_VALUE then
          begin
            H := Windows.CreateFileW(
              PWideChar(Ctx^.PakWidePaths[PakIdx]),
              GENERIC_READ,
              FILE_SHARE_READ or FILE_SHARE_WRITE,
              nil,
              OPEN_EXISTING,
              FILE_ATTRIBUTE_NORMAL,
              0
            );
            if H = INVALID_HANDLE_VALUE then
            begin
              PakFailed[PakIdx] := True;
              Continue;
            end;
            PakHandles[PakIdx] := H;
          end;

          FileSize := Task^.Size;
          if FileSize < 0 then
            Continue;
          if (Ctx^.MaxEntryBytes > 0) and (FileSize > Ctx^.MaxEntryBytes) then
            Continue;

          if FileSize = 0 then
          begin
            Ctx^.Cache.Put(Task^.OrigPath, DummyByte, 0);
            Continue;
          end;

          if not PrefetchSeekFile64(H, Task^.Offset) then
            Continue;

          if Int64(Length(Buf)) < FileSize then
            SetLength(Buf, PtrInt(FileSize));

          if not PrefetchReadExact(H, @Buf[0], FileSize) then
            Continue;

          if (Task^.Flags and 1) = 1 then
            EncryptBuffer(Buf[0], 0, FileSize);

          Ctx^.Cache.Put(Task^.OrigPath, Buf[0], FileSize);
        end
        else
        begin
          if Task^.DiskPathW = '' then
            Continue;
          H := Windows.CreateFileW(
            PWideChar(Task^.DiskPathW),
            GENERIC_READ,
            FILE_SHARE_READ or FILE_SHARE_WRITE,
            nil,
            OPEN_EXISTING,
            FILE_ATTRIBUTE_NORMAL or FILE_FLAG_SEQUENTIAL_SCAN,
            0
          );
          if H = INVALID_HANDLE_VALUE then
            Continue;
          try
            HiSize := 0;
            LoSize := Windows.GetFileSize(H, @HiSize);
            if (LoSize = cInvalidFileSize) and (Windows.GetLastError <> NO_ERROR) then
              Continue;
            FileSize := (Int64(HiSize) shl 32) or Int64(LoSize);
            if (FileSize < 0) or ((Ctx^.MaxEntryBytes > 0) and (FileSize > Ctx^.MaxEntryBytes)) then
              Continue;

            if FileSize = 0 then
            begin
              Ctx^.Cache.Put(Task^.OrigPath, DummyByte, 0);
              Continue;
            end;

            if Int64(Length(Buf)) < FileSize then
              SetLength(Buf, PtrInt(FileSize));

            if not PrefetchReadExact(H, @Buf[0], FileSize) then
              Continue;

            Ctx^.Cache.Put(Task^.OrigPath, Buf[0], FileSize);
          finally
            Windows.CloseHandle(H);
          end;
        end;
      except
        { Never let a single bad file abort prefetching or escape a worker thread }
      end;
    end;
  finally
    Buf := nil;
    for I := 0 to High(PakHandles) do
      if (PakHandles[I] <> 0) and (PakHandles[I] <> INVALID_HANDLE_VALUE) then
        Windows.CloseHandle(PakHandles[I]);
  end;
end;

function ResolveModDiskPathMainThread(const OrigPath: AnsiString; out DiskPath: AnsiString): Boolean;
var
  ModLib: TOSWModLibrary;
  I, LibCount: Integer;
begin
  Result := False;
  DiskPath := '';
  ModLib := GetCurrModLibrary;
  if ModLib = nil then
    Exit;
  if ModLib.FileExists(OrigPath) and (ModLib.FLastMod <> nil) and
     (ModLib.FLastIndex >= 0) and (ModLib.FLastIndex < ModLib.FLastMod.FFiles.Count) then
  begin
    DiskPath := ModLib.FLastMod.FDirectory + PathDelim + ModLib.FLastMod.FFiles[ModLib.FLastIndex];
    Result := True;
    Exit;
  end;
  LibCount := GetNumbModLibrary;
  if LibCount > 1 then
  begin
    for I := LibCount - 2 downto 0 do
    begin
      ModLib := GetListModLibrary(I);
      if (ModLib <> nil) and ModLib.FileExists(OrigPath) and (ModLib.FLastMod <> nil) and
         (ModLib.FLastIndex >= 0) and (ModLib.FLastIndex < ModLib.FLastMod.FFiles.Count) then
      begin
        DiskPath := ModLib.FLastMod.FDirectory + PathDelim + ModLib.FLastMod.FFiles[ModLib.FLastIndex];
        Result := True;
        Exit;
      end;
    end;
  end;
end;

procedure OSWPrefetchAssetsParallel(const Paths: array of AnsiString);
var
  Cache: TAssetMemoryCache;
  Cfg: TAssetCacheConfig;
  AllowPak, AllowLoose, HasModHook, IsStdModHook: Boolean;
  ModHookRef: TAFIOFileStreamCreate;
  MaxEntryBytes, BudgetBytes, QueuedBytes: Int64;
  SeenCap, SeenMask, Slot: LongWord;
  Seen: array of TPrefetchSeenSlot;
  Tasks: TPrefetchTaskArray;
  TaskCount, TaskCap: Integer;
  PakObjs: array of TOSWPak;
  PakWidePaths: array of UnicodeString;
  PakCount, PIdx, PakSlot, PakSearchIdx, EntryIdx, I: Integer;
  Pak: TOSWPak;
  OrigPath, NormKey, ModDiskPath: AnsiString;
  KeyHash: LongWord;
  AlreadySeen: Boolean;
  EntrySize: Int64;
  Ctx: TPrefetchContext;
begin
  if Length(Paths) = 0 then
    Exit;
  if (not gPortSettings.FastParserAndIO) or IsVfsCacheBypassed then
    Exit;

  Cache := GetVfsAssetCache;
  if (Cache = nil) or (not Cache.Enabled) then
    Exit;

  AllowPak := Cache.CachePakReads;
  AllowLoose := Cache.CacheLooseFiles;
  if (not AllowPak) and (not AllowLoose) then
    Exit;

  { Check whether a custom non-mod stream hook is installed }
  HasModHook := Assigned(vAFIOFileStreamCreate);
  IsStdModHook := False;
  if HasModHook then
  begin
    ModHookRef := ModsCreateFileStream;
    IsStdModHook := PPointer(@vAFIOFileStreamCreate)^ = PPointer(@ModHookRef)^;
    if not IsStdModHook then
      Exit; { Respect custom third-party VFS hook without bypassing it }
  end;

  Cfg := Cache.GetConfig;
  MaxEntryBytes := Cfg.MaxEntryBytes;
  if (MaxEntryBytes <= 0) or (MaxEntryBytes > Cfg.MaxBytes) then
    MaxEntryBytes := Cfg.MaxBytes;
  BudgetBytes := (Cfg.MaxBytes * 7) div 8;
  QueuedBytes := 0;

  { Power-of-two open-addressing dedup table }
  SeenCap := 16;
  while SeenCap < LongWord(Length(Paths)) * 2 do
    SeenCap := SeenCap shl 1;
  SetLength(Seen, SeenCap);
  SeenMask := SeenCap - 1;

  TaskCap := Length(Paths);
  if TaskCap > 256 then
    TaskCap := 256;
  SetLength(Tasks, TaskCap);
  TaskCount := 0;
  PakCount := 0;

  { Phase 1 (Main thread): deduplicate, skip cached, resolve exact disk/PAK source }
  for I := 0 to High(Paths) do
  begin
    OrigPath := Paths[I];
    if OrigPath = '' then
      Continue;

    NormKey := NormalizeAssetCacheKey(OrigPath);
    if NormKey = '' then
      Continue;

    KeyHash := HashAssetCacheKey(NormKey);
    Slot := KeyHash and SeenMask;
    AlreadySeen := False;
    while Seen[Slot].Occupied do
    begin
      if (Seen[Slot].Hash = KeyHash) and (Seen[Slot].Key = NormKey) then
      begin
        AlreadySeen := True;
        Break;
      end;
      Slot := (Slot + 1) and SeenMask;
    end;
    if AlreadySeen then
      Continue;

    Seen[Slot].Hash := KeyHash;
    Seen[Slot].Key := NormKey;
    Seen[Slot].Occupied := True;

    if Cache.Contains(NormKey) then
      Continue;

    { Match CreateFileStream precedence: 1) Mods/DLC, 2) Loose disk file, 3) PAK archive }
    if IsStdModHook and ResolveModDiskPathMainThread(OrigPath, ModDiskPath) then
    begin
      if AllowLoose then
      begin
        if TaskCount >= TaskCap then
        begin
          TaskCap := TaskCap * 2;
          SetLength(Tasks, TaskCap);
        end;
        Tasks[TaskCount].OrigPath := OrigPath;
        Tasks[TaskCount].SourceKind := pskDiskFile;
        Tasks[TaskCount].DiskPathW := OSWPathToWide(OSWDirSeparators(ModDiskPath));
        Tasks[TaskCount].PakIndex := -1;
        Tasks[TaskCount].Offset := 0;
        Tasks[TaskCount].Size := 0;
        Tasks[TaskCount].Flags := 0;
        Inc(TaskCount);
      end;
      Continue;
    end;

    if CachedDiskFileExists(OrigPath) then
    begin
      if AllowLoose then
      begin
        if TaskCount >= TaskCap then
        begin
          TaskCap := TaskCap * 2;
          SetLength(Tasks, TaskCap);
        end;
        Tasks[TaskCount].OrigPath := OrigPath;
        Tasks[TaskCount].SourceKind := pskDiskFile;
        Tasks[TaskCount].DiskPathW := OSWPathToWide(OSWDirSeparators(OrigPath));
        Tasks[TaskCount].PakIndex := -1;
        Tasks[TaskCount].Offset := 0;
        Tasks[TaskCount].Size := 0;
        Tasks[TaskCount].Flags := 0;
        Inc(TaskCount);
      end;
      Continue;
    end;

    if AllowPak and (ActiveFileIO <> nil) and (ActiveFileIO.FPaks <> nil) then
    begin
      for PIdx := ActiveFileIO.FPaks.GetCount - 1 downto 0 do
      begin
        Pak := ActiveFileIO.FPaks.GetPakByIndex(PIdx);
        if (Pak = nil) or (Pak.FFileName = '') then
          Continue;
        EntryIdx := Pak.IndexOf(OrigPath);
        if EntryIdx >= 0 then
        begin
          { Only prefetch immutable file-backed PAK entries }
          if (EntryIdx < Length(Pak.FEntries)) and (Pak.FEntries[EntryIdx].Stream = Pak.FStream) then
          begin
            EntrySize := Pak.FEntries[EntryIdx].Size;
            if (EntrySize >= 0) and
               ((MaxEntryBytes <= 0) or (EntrySize <= MaxEntryBytes)) and
               ((BudgetBytes <= 0) or (QueuedBytes + EntrySize <= BudgetBytes)) then
            begin
              PakSlot := -1;
              for PakSearchIdx := 0 to PakCount - 1 do
              begin
                if PakObjs[PakSearchIdx] = Pak then
                begin
                  PakSlot := PakSearchIdx;
                  Break;
                end;
              end;
              if PakSlot < 0 then
              begin
                PakSlot := PakCount;
                Inc(PakCount);
                SetLength(PakObjs, PakCount);
                SetLength(PakWidePaths, PakCount);
                PakObjs[PakSlot] := Pak;
                PakWidePaths[PakSlot] := OSWPathToWide(Pak.FFileName);
              end;

              if TaskCount >= TaskCap then
              begin
                TaskCap := TaskCap * 2;
                SetLength(Tasks, TaskCap);
              end;
              Tasks[TaskCount].OrigPath := OrigPath;
              Tasks[TaskCount].SourceKind := pskPakEntry;
              Tasks[TaskCount].DiskPathW := '';
              Tasks[TaskCount].PakIndex := PakSlot;
              Tasks[TaskCount].Offset := Pak.FEntries[EntryIdx].Offset;
              Tasks[TaskCount].Size := EntrySize;
              Tasks[TaskCount].Flags := Pak.FEntries[EntryIdx].Flags;
              Inc(TaskCount);
              Inc(QueuedBytes, EntrySize);
            end;
          end;
          Break;
        end;
      end;
    end;
  end;

  Seen := nil;
  if TaskCount <= 0 then
    Exit;

  { Sort PAK entries by (PakIndex, Offset) for optimal sequential readahead }
  if TaskCount > 1 then
    SortPrefetchTasks(Tasks, 0, TaskCount - 1);

  { Phase 2: Multi-core parallel read, decrypt, and RAM XAssetCache population }
  Ctx.Cache := Cache;
  Ctx.Tasks := PByte(@Tasks[0]);
  Ctx.TaskCount := TaskCount;
  Ctx.PakWidePaths := PakWidePaths;
  Ctx.PakCount := PakCount;
  Ctx.MaxEntryBytes := MaxEntryBytes;
  Ctx.NextTaskIdx := 0;

  FramePoolParallelFor(TaskCount, 1, @PrefetchAssetsWorker, @Ctx);
end;
{$ENDIF}
{$ENDIF}

procedure FileExistsCacheInvalidateAll;
begin
  {$IFDEF AFIO_FPC_WIN}
  if not GFileExistsCacheReady then
    Exit;
  EnterCriticalSection(GFileExistsCacheLock);
  try
    ClearFileExistsCacheLocked;
  finally
    LeaveCriticalSection(GFileExistsCacheLock);
  end;
  {$ENDIF}
end;

{ @routine $4C3128 OSWExtractFileName }
function OSWExtractFileName(const FileName: AnsiString): AnsiString;
var
  I: Integer;
begin
  Result := ExtractFileName(FileName);
  for I := Length(Result) downto 1 do
  begin
    if Result[I] in ['/', ':', '\'] then Break;
    if Result[I] = '.' then
    begin
      Delete(Result, I, Length(Result));
      Break;
    end;
  end;
end;
{ @end $4C3128 }

function OSWDeleteFile(const FileName: AnsiString): Boolean;
begin
  {$IFDEF FPC}{$IFNDEF LINUX}
  InvalidateVfsAssetCache(FileName);
  Result := SysUtils.DeleteFile(OSWPathToSystemEncoding(FileName));
  FileExistsCacheInvalidateAll;
  Exit;
  {$ENDIF}{$ENDIF}
  Result := {$IFDEF LINUX}DeleteFileUTF8{$ELSE}SysUtils.DeleteFile{$ENDIF}(FileName);
end;

{ @routine $4C3180 OSWRenameFile }
function OSWRenameFile(const OldName, NewName: AnsiString): Boolean;
begin
  {$IFDEF FPC}{$IFNDEF LINUX}
  InvalidateVfsAssetCache(OldName);
  InvalidateVfsAssetCache(NewName);
  Result := RenameFile(OSWPathToSystemEncoding(OldName), OSWPathToSystemEncoding(NewName));
  FileExistsCacheInvalidateAll;
  Exit;
  {$ENDIF}{$ENDIF}
  Result := {$IFDEF LINUX}RenameFileUTF8{$ELSE}RenameFile{$ENDIF}(OldName, NewName);
end;
{ @end $4C3180 }

{ @routine $4C3188 OSWDirectoryExists }
function OSWDirectoryExists(const Path: AnsiString): Boolean;
begin
  {$IFDEF AFIO_FPC_WIN}
  Result := DirectoryExists(OSWPathToSystemEncoding(Path));
  Exit;
  {$ENDIF}
  Result := {$IFDEF LINUX}DirectoryExistsUTF8{$ELSE}DirectoryExists{$ENDIF}(Path);
end;
{ @end $4C3188 }

{ @routine $4C3190 OSWCreateDir }
function OSWCreateDir(const Path: AnsiString): Boolean;
begin
  {$IFDEF AFIO_FPC_WIN}
  Result := CreateDir(OSWPathToSystemEncoding(Path));
  Exit;
  {$ENDIF}
  Result := {$IFDEF LINUX}CreateDirUTF8{$ELSE}CreateDir{$ENDIF}(Path);
end;
{ @end $4C3190 }

function OSWForceDirectories(const Path: AnsiString): Boolean;
begin
  {$IFDEF AFIO_FPC_WIN}
  Result := SysUtils.ForceDirectories(OSWPathToSystemEncoding(Path));
  Exit;
  {$ENDIF}
  Result := {$IFDEF LINUX}ForceDirectoriesUTF8{$ELSE}SysUtils.ForceDirectories{$ENDIF}(Path);
end;

{ @routine $4C3198 OSWFindFirst }
function OSWFindFirst(const Path: AnsiString; Attr: Integer; out Search: TSearchRec): Integer;
begin
  {$IFDEF AFIO_FPC_WIN}
  Result := SysUtils.FindFirst(OSWPathToSystemEncoding(Path), Attr, Search);
  if Result = 0 then
    Search.Name := OSWUtf8ToAcp(Search.Name);
  Exit;
  {$ENDIF}
  Result := {$IFDEF LINUX}FindFirstUTF8{$ELSE}SysUtils.FindFirst{$ENDIF}(Path, Attr, Search);
end;
{ @end $4C3198 }

{ @routine $4C31C4 OSWFindNext }
function OSWFindNext(var Search: TSearchRec): Integer;
begin
  {$IFDEF AFIO_FPC_WIN}
  Result := SysUtils.FindNext(Search);
  if Result = 0 then
    Search.Name := OSWUtf8ToAcp(Search.Name);
  Exit;
  {$ENDIF}
  Result := {$IFDEF LINUX}FindNextUTF8{$ELSE}SysUtils.FindNext{$ENDIF}(Search);
end;
{ @end $4C31C4 }

{ @routine $4C31CC OSWFindClose }
procedure OSWFindClose(var Search: TSearchRec);
begin
  SysUtils.FindClose(Search);
end;
{ @end $4C31CC }

{ @routine $4C31D4 FillStreamZeroBytes }
procedure FillStreamZeroBytes(Stream: TStream; Count: Integer);
{$IFDEF FPC}
var
  Zeros: array[0..1023] of Byte;
  Chunk: Integer;
begin
  if Count <= 0 then Exit;
  FillChar(Zeros, SizeOf(Zeros), 0);
  while Count > 0 do
  begin
    if Count > SizeOf(Zeros) then Chunk := SizeOf(Zeros) else Chunk := Count;
    Stream.Write(Zeros, Chunk);
    Dec(Count, Chunk);
  end;
end;
{$ELSE}
var
  Zero: Cardinal;
  BytesToWrite: Integer;
begin
  Zero := 0;
  for BytesToWrite := Count div SizeOf(Zero) downto 1 do
    Stream.Write(Zero, SizeOf(Zero));
  BytesToWrite := Count mod SizeOf(Zero);
  if BytesToWrite > 0 then Stream.Write(Zero, BytesToWrite);
end;
{$ENDIF}
{ @end $4C31D4 }

{ @routine $4C322C CreateDirectories }
function CreateDirectories(Path: AnsiString): Boolean;
begin
  Result := True;
  if Path <> '' then
  begin
    Path := ExcludeTrailingPathDelimiter(OSWDirSeparators(Path));
    {$IFDEF LINUX}
    if (Path <> '') and not OSWDirectoryExists(Path) then
    {$ELSE}
    if (Length(Path) >= 3) and not OSWDirectoryExists(Path) and (ExtractFilePath(Path) <> Path) then
    {$ENDIF}
      Result := CreateDirectories(ExtractFilePath(Path)) and OSWCreateDir(Path);
  end;
end;
{ @end $4C322C }

{ @routine $4C32FC CreateFileStream }
function CreateFileStream(const FileName: AnsiString; Mode: Word; InMemory: Boolean): TStream;
{$IFDEF FPC}{$IFNDEF LINUX}
var
  IsReadOnly: Boolean;
  FromPak: Boolean;
{$ENDIF}{$ENDIF}
begin
  Result := nil;
  {$IFDEF FPC}{$IFNDEF LINUX}
  IsReadOnly := IsReadOnlyFileMode(Mode);
  FromPak := False;
  if not IsReadOnly then
  begin
    InvalidateVfsAssetCache(FileName);
    FileExistsCacheInvalidateAll;
  end
  else
  begin
    Result := TryOpenFromVfsAssetCache(FileName);
    if Result <> nil then
      Exit;
  end;
  {$ENDIF}{$ENDIF}
  try
    if Assigned(vAFIOFileStreamCreate) then
      Result := vAFIOFileStreamCreate(FileName, Mode, InMemory);
    if Result = nil then
    begin
      if ActiveFileIO <> nil then
      begin
        {$IFDEF FPC}{$IFNDEF LINUX}
        { Avoid double full-file copy when XAssetCache will immediately copy into TAssetBuffer }
        Result := ActiveFileIO.GetFileStream(FileName, Mode, InMemory and (not (IsReadOnly and WillVfsAssetCacheStore(True))));
        if Result <> nil then
          FromPak := True;
        {$ELSE}
        Result := ActiveFileIO.GetFileStream(FileName, Mode, InMemory);
        {$ENDIF}{$ELSE}
        Result := ActiveFileIO.GetFileStream(FileName, Mode, InMemory);
        {$ENDIF}
      end;
      if Result = nil then
      begin
        if ((Mode and fmOpenWrite) <> 0){$IFDEF FPC} or ((Mode and fmCreate) = fmCreate){$ENDIF} then
          CreateDirectories(ExtractFilePath(FileName));
        if InMemory{$IFDEF FPC}{$IFNDEF LINUX} and (not (IsReadOnly and WillVfsAssetCacheStore(False))){$ENDIF}{$ENDIF} then
          Result := TOSWDMemoryStream.Create({$IFDEF AFIO_FPC_WIN}OSWPathToSystemEncoding{$ENDIF}(OSWDirSeparators(FileName)), Mode)
        else
          Result := TFileStream.Create({$IFDEF AFIO_FPC_WIN}OSWPathToSystemEncoding{$ENDIF}(OSWDirSeparators(FileName)), Mode);
      end;
    end;
    {$IFDEF FPC}{$IFNDEF LINUX}
    if not IsReadOnly then
      FileExistsCacheInvalidateAll
    else if Result <> nil then
      Result := TryStoreInVfsAssetCache(FileName, Result, FromPak);
    {$ENDIF}{$ENDIF}
  except
    Result.Free;
    Result := nil;
  end;
  {$IFNDEF UTILITY}if Result = nil then eLog('CreateFileStream: ' + FileName){$ENDIF};
end;
{ @end $4C32FC }

{ @routine $4C3460 CreateFileZipStream }
function CreateFileZipStream(const FileName: AnsiString; Mode: Word; InMemory: Boolean): TStream;
{$IFDEF FPC}{$IFNDEF LINUX}
var
  IsReadOnly: Boolean;
  FromPak: Boolean;
  NormKey, ZipKey: AnsiString;
{$ENDIF}{$ENDIF}
begin
  Result := nil;
  {$IFDEF FPC}{$IFNDEF LINUX}
  IsReadOnly := IsReadOnlyFileMode(Mode);
  FromPak := False;
  ZipKey := '';
  if not IsReadOnly then
  begin
    InvalidateVfsAssetCache(FileName);
    FileExistsCacheInvalidateAll;
  end
  else
  begin
    NormKey := NormalizeAssetCacheKey(FileName);
    if NormKey <> '' then
    begin
      ZipKey := cVfsZipCachePrefix + NormKey;
      Result := TryOpenFromVfsAssetCache(ZipKey);
      if Result <> nil then
        Exit;
    end;
  end;
  {$ENDIF}{$ENDIF}
  try
    if Assigned(vAFIOFileStreamCreate) then
      Result := vAFIOFileStreamCreate(FileName, Mode, InMemory);
    if Result = nil then
    begin
      if ActiveFileIO <> nil then
      begin
        Result := ActiveFileIO.GetFileStream(FileName, Mode, InMemory);
        {$IFDEF FPC}{$IFNDEF LINUX}
        if Result <> nil then
          FromPak := True;
        {$ENDIF}{$ENDIF}
      end;
      if Result = nil then
      begin
        if ((Mode and fmOpenWrite) <> 0){$IFDEF FPC} or ((Mode and fmCreate) = fmCreate){$ENDIF} then
        begin
          CreateDirectories(ExtractFilePath(FileName));
          Result := TOSWZipWriter.Create({$IFDEF AFIO_FPC_WIN}OSWPathToSystemEncoding{$ENDIF}(OSWDirSeparators(FileName)));
        end
        else if InMemory then
          Result := TOSWDMemoryStream.Create({$IFDEF AFIO_FPC_WIN}OSWPathToSystemEncoding{$ENDIF}(OSWDirSeparators(FileName)), Mode)
        else
          Result := TFileStream.Create({$IFDEF AFIO_FPC_WIN}OSWPathToSystemEncoding{$ENDIF}(OSWDirSeparators(FileName)), Mode);
      end;
    end;
    if ((Mode and fmOpenWrite) = 0){$IFDEF FPC} and ((Mode and fmCreate) <> fmCreate){$ENDIF} and TZipFile.IsZipStream(Result) then
      Result := TOSWZipReader.Create(Result, True);
    {$IFDEF FPC}{$IFNDEF LINUX}
    if not IsReadOnly then
      FileExistsCacheInvalidateAll
    else if (Result <> nil) and (ZipKey <> '') and
       ((not (Result is TOSWZipReader)) or (TOSWZipReader(Result).FData <> nil)) then
      Result := TryStoreInVfsAssetCache(ZipKey, Result, FromPak);
    {$ENDIF}{$ENDIF}
  except
    Result.Free;
    Result := nil;
  end;
  {$IFNDEF UTILITY}if Result = nil then eLog('CreateFileZipStream: ' + FileName){$ENDIF};
end;
{ @end $4C3460 }

function CreateFileMemoryStream(const FileName: AnsiString; Mode: Word): TStream;
{$IFDEF FPC}{$IFNDEF LINUX}
var
  IsReadOnly: Boolean;
  FromPak: Boolean;
{$ENDIF}{$ENDIF}
begin
  Result := nil;
  {$IFDEF FPC}{$IFNDEF LINUX}
  IsReadOnly := IsReadOnlyFileMode(Mode);
  FromPak := False;
  if not IsReadOnly then
  begin
    InvalidateVfsAssetCache(FileName);
    FileExistsCacheInvalidateAll;
  end
  else
  begin
    Result := TryOpenFromVfsAssetCache(FileName);
    if Result <> nil then
      Exit;
  end;
  {$ENDIF}{$ENDIF}
  try
    if Assigned(vAFIOFileStreamCreate) then
      Result := vAFIOFileStreamCreate(FileName, Mode, True);
    if Result = nil then
    begin
      if ActiveFileIO <> nil then
      begin
        {$IFDEF FPC}{$IFNDEF LINUX}
        Result := ActiveFileIO.GetFileStream(FileName, Mode, not (IsReadOnly and WillVfsAssetCacheStore(True)));
        if Result <> nil then
          FromPak := True;
        {$ELSE}
        Result := ActiveFileIO.GetFileStream(FileName, Mode, True);
        {$ENDIF}{$ELSE}
        Result := ActiveFileIO.GetFileStream(FileName, Mode, True);
        {$ENDIF}
      end;
      if Result = nil then
      begin
        if ((Mode and fmOpenWrite) <> 0) or ((Mode and fmCreate) = fmCreate) then
          CreateDirectories(ExtractFilePath(FileName));
        {$IFDEF FPC}{$IFNDEF LINUX}
        if IsReadOnly and WillVfsAssetCacheStore(False) then
          Result := TFileStream.Create(OSWPathToSystemEncoding(OSWDirSeparators(FileName)), Mode)
        else
          Result := TOSWMemoryStream.Create(OSWPathToSystemEncoding(OSWDirSeparators(FileName)), Mode);
        {$ELSE}
          Result := TOSWMemoryStream.Create(OSWDirSeparators(FileName), Mode);
        {$ENDIF}{$ELSE}
          Result := TOSWMemoryStream.Create(OSWDirSeparators(FileName), Mode);
        {$ENDIF}
      end;
    end;
    {$IFDEF FPC}{$IFNDEF LINUX}
    if not IsReadOnly then
      FileExistsCacheInvalidateAll
    else if Result <> nil then
      Result := TryStoreInVfsAssetCache(FileName, Result, FromPak);
    {$ENDIF}{$ENDIF}
  except
    Result.Free;
    Result := nil;
  end;
  {$IFNDEF UTILITY}if Result = nil then eLog('CreateFileMemoryStream: ' + FileName){$ENDIF};
end;

procedure StringListLoadFromFile(const FileName: AnsiString; Strings: TStrings);
var
  Stream: TStream;
begin
  Stream := CreateFileStream(FileName, fmOpenRead, False);
  Strings.LoadFromStream(Stream);
  Stream.Free;
end;

{ @routine $4C3618 FileStreamExists }
function FileStreamExists(const FileName: AnsiString): Boolean;
begin
  Result := False;
  if FileName <> '' then
  begin
    if Assigned(vAFIOFileStreamExists) then
      Result := vAFIOFileStreamExists(FileName);
    if not Result then
    begin
      if Assigned(ActiveFileIO) then Result := ActiveFileIO.GetFileStreamExists(FileName);
      if not Result then Result := {$IFDEF AFIO_FPC_WIN}CachedDiskFileExists(FileName){$ELSE}FastFileExists(FileName){$ENDIF};
    end;
    {$IFNDEF UTILITY}if not Result then eLog('FileStreamExists: ' + FileName){$ENDIF};
  end;
end;
{ @end $4C3618 }

{ @routine $4C36D8 FileStreamDir }
function FileStreamDir(const Mask: AnsiString; Files: TStringList): Integer;
var
  Search: TSearchRec;
begin
  try
    Files.Clear;
    if OSWFindFirst({$IFDEF LINUX}OSWDirSeparators(Mask){$ELSE}Mask{$ENDIF}, faAnyFile, Search) = 0 then
    begin
      repeat
        if (Search.Attr and faDirectory) <> faDirectory then Files.Add(Search.Name);
      until OSWFindNext(Search) <> 0;
      OSWFindClose(Search);
    end;
    if ActiveFileIO <> nil then ActiveFileIO.GetDir(Mask, Files);
    {$IFDEF LINUX}
    Files.Sorted := True;
    {$ENDIF}
  finally
    Result := Files.Count;
  end;
end;
{ @end $4C36D8 }

{ @routine $4C37DC TOSWApplicationFileIO_Create }
constructor TOSWApplicationFileIO.Create(AOwner: TComponent);
begin
  FPackagePath := '';
  DecimalSeparator := ',';
  vApplicationFileIO := Self;
  inherited Create(AOwner);
  if ActiveFileIO <> nil then ActiveFileIO.Release;
  ActiveFileIO := Self;
  FPaks := TOSWPakCollection.Create;
  FDlc := TOSWModLibrary.Create(vAFIODlcDir, vAFIODlcDir + PathDelim + vAFIODlcIni);
  FMods := TOSWModLibrary.Create(vAFIOModDir, vAFIOModDir + PathDelim + vAFIOModIni);
end;
{ @end $4C37DC }

{ @routine $4C390C TOSWApplicationFileIO_Destroy }
destructor TOSWApplicationFileIO.Destroy;
begin
  {$IFDEF FPC}{$IFNDEF LINUX}
  ClearVfsAssetCache;
  FileExistsCacheInvalidateAll;
  {$ENDIF}{$ENDIF}
  if ActiveFileIO = Self then ActiveFileIO := nil;
  FPaks.Free;
  FMods.Free;
  FDlc.Free;
  vApplicationFileIO := nil;
  inherited;
end;
{ @end $4C390C }

{ @routine $4C3960 TOSWApplicationFileIO_Reload }
procedure TOSWApplicationFileIO.Reload;
begin
  LoadPackegesFromRoot(FPackagePath, False);
  FDlc.Reload;
  FMods.Reload;
  {$IFDEF FPC}{$IFNDEF LINUX}
  ClearVfsAssetCache;
  FileExistsCacheInvalidateAll;
  {$ENDIF}{$ENDIF}
end;
{ @end $4C3960 }

{ @routine $4C3984 TOSWApplicationFileIO_Release }
procedure TOSWApplicationFileIO.Release;
begin
  Free;
end;
{ @end $4C3984 }

{ @routine $4C398C TOSWApplicationFileIO_GetFileStream }
function TOSWApplicationFileIO.GetFileStream(const FileName: AnsiString; Mode: Word; InMemory: Boolean): TStream;
begin
  if ((Mode and 3) = 0){$IFDEF FPC} and ((Mode and fmCreate) <> fmCreate){$ENDIF} then Result := FPaks.LoadFile(FileName, InMemory)
  else Result := nil;
end;
{ @end $4C398C }

{ @routine $4C39A8 TOSWApplicationFileIO_GetFileStreamExists }
function TOSWApplicationFileIO.GetFileStreamExists(const FileName: AnsiString): Boolean;
begin
  Result := {$IFDEF AFIO_FPC_WIN}CachedDiskFileExists(FileName){$ELSE}FastFileExists(FileName){$ENDIF};
  if not Result then Result := FPaks.FilePackage(FileName) <> nil;
end;
{ @end $4C39A8 }

{ @routine $4C39CC TOSWApplicationFileIO_LoadPackeges }
procedure TOSWApplicationFileIO.LoadPackeges(Files: TStrings);
var
  I: Integer;
begin
  if Assigned(Files) then
    for I := 0 to Files.Count - 1 do FPaks.LoadPackage(Files[I]);
end;
{ @end $4C39CC }

{ @routine $4C3C90 TOSWApplicationFileIO_LoadPackegesFromRoot }
procedure TOSWApplicationFileIO.LoadPackegesFromRoot(const Path: AnsiString; Recursive: Boolean);
var
  List: TStringList;

  // @nested $4C3A4C ScanPakFiles
  procedure ScanPakFiles(Directory: AnsiString; Found: TStringList); // @addr $4C3A4C
  var
    Normalized: AnsiString;
    Search: TSearchRec;
  begin
    Normalized := OSWDirSeparators(Directory);
    if OSWFindFirst(StringReplace(Normalized + PathDelim + '*', PathDelim + PathDelim, PathDelim, [rfReplaceAll, rfIgnoreCase]), -1, Search) = 0 then
    begin
      repeat
        if (Search.Attr and faDirectory) = faDirectory then
        begin
          if (Search.Name <> '.') and (Search.Name <> '..') and Recursive then
            ScanPakFiles(Normalized + PathDelim + Search.Name + PathDelim, Found);
        end
        else if SameText('.pak', ExtractFileExt(Search.Name)) then
          Found.Add(Normalized + Search.Name);
      until OSWFindNext(Search) <> 0;
      OSWFindClose(Search);
    end;
  end;

begin
  FPackagePath := Path;
  List := TStringList.Create;
  List.CaseSensitive := False;
  List.Sorted := True;
  List.BeginUpdate;
  ScanPakFiles(Path, List);
  List.EndUpdate;
  LoadPackeges(List);
  List.Free;
end;
{ @end $4C3C90 }

{ @routine $4C3CF8 TOSWApplicationFileIO_GetDir }
procedure TOSWApplicationFileIO.GetDir(const Mask: AnsiString; List: TStringList);
begin
  FPaks.GetDir(Mask, List);
  FDlc.GetDir(Mask, List);
  FMods.GetDir(Mask, List);
end;
{ @end $4C3CF8 }

{ @routine $4C3D2C TDataFile_Create }
constructor TDataFile.Create(AOwner: TPersistent);
begin
  inherited Create;
  FOwner := AOwner;
end;
{ @end $4C3D2C }

{ @routine $4C3D68 TDataFile_Destroy }
destructor TDataFile.Destroy;
begin
  inherited;
end;
{ @end $4C3D68 }

{ @routine $4C3D90 TDataFile_Capabilities }
class function TDataFile.Capabilities: TDataFileCapabilities;
begin
  Result := [dfcRead];
end;
{ @end $4C3D90 }

{ @routine $4C3D9C TDataFile_GetOwner }
function TDataFile.GetOwner: TPersistent;
begin
  Result := FOwner;
end;
{ @end $4C3D9C }

{ @routine $4C3DA0 TDataFile_CreateCopy }
function TDataFile.CreateCopy(AOwner: TPersistent): TDataFile;
type
  TDataFileClass = class of TDataFile;
begin
  if Self <> nil then Result := TDataFileClass(ClassType).Create(AOwner)
  else Result := nil;
end;
{ @end $4C3DA0 }

{ @routine $4C3DC0 TDataFile_LoadFromFile }
procedure TDataFile.LoadFromFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  FResourceName := ExtractFileName(FileName);
  Stream := CreateFileStream(FileName, fmOpenRead or fmShareDenyNone, False);
  try
    LoadFromStream(Stream);
  finally
    Stream.Free;
  end;
end;
{ @end $4C3DC0 }

{ @routine $4C3E5C TDataFile_SaveToFile }
procedure TDataFile.SaveToFile(const FileName: AnsiString);
var
  Stream: TStream;
begin
  FResourceName := ExtractFileName(FileName);
  Stream := CreateFileStream(FileName, fmCreate, False);
  try
    SaveToStream(Stream);
  finally
    Stream.Free;
    {$IFDEF FPC}{$IFNDEF LINUX}
    InvalidateVfsAssetCache(FileName);
    FileExistsCacheInvalidateAll;
    {$ENDIF}{$ENDIF}
  end;
end;
{ @end $4C3E5C }

{ @routine $4C3EF8 TDataFile_SaveToStream }
procedure TDataFile.SaveToStream(Stream: TStream);
begin
  {$IFNDEF UTILITY}debug.Assert(False, 'Export for ' + ClassName + ' not available.'){$ENDIF};
end;
{ @end $4C3EF8 }

function ApplicationFileIOCreate(AOwner: TComponent; Path: AnsiString; Recursive: Boolean): TOSWApplicationFileIO;
begin
  if vApplicationFileIO = nil then
  begin
    Result := TOSWApplicationFileIO.Create(AOwner);
    if Path <> '' then Result.LoadPackegesFromRoot(Path, Recursive);
  end
  else Result := vApplicationFileIO;
end;

procedure ApplicationFileIOFree;
begin
  if vApplicationFileIO <> nil then vApplicationFileIO.Free;
end;

procedure ApplicationFileIOEnable(Files, Mods: Boolean);
begin
  if Files and (SavedFileIO <> nil) then
  begin
    ActiveFileIO := SavedFileIO;
    SavedFileIO := nil;
  end;
  if Mods and Assigned(SavedFileStreamCreate) then
  begin
    vAFIOFileStreamCreate := SavedFileStreamCreate;
    vAFIOFileStreamExists := SavedFileStreamExists;
    SavedFileStreamCreate := nil;
    SavedFileStreamExists := nil;
  end;
end;

procedure ApplicationFileIODisable(Files, Mods: Boolean);
begin
  if Files and (SavedFileIO = nil) then
  begin
    SavedFileIO := ActiveFileIO;
    ActiveFileIO := nil;
  end;
  if Mods and not Assigned(SavedFileStreamCreate) then
  begin
    SavedFileStreamCreate := vAFIOFileStreamCreate;
    SavedFileStreamExists := vAFIOFileStreamExists;
    vAFIOFileStreamCreate := nil;
    vAFIOFileStreamExists := nil;
  end;
end;

{ @routine $4C3FAC ApplicationFileIOStored }
function ApplicationFileIOStored: Boolean;
begin
  Result := vApplicationFileIO <> nil;
end;
{ @end $4C3FAC }

{ @routine $4C3FB8 ApplicationFileIO }
function ApplicationFileIO: TOSWApplicationFileIO;
begin
  Result := vApplicationFileIO;
end;
{ @end $4C3FB8 }

// @unit-initialization $4C4018
initialization
  DecimalSeparator := ',';
  {$IFDEF FPC}{$IFNDEF LINUX}
  GAssetCacheInitLock := SyncObjs.TCriticalSection.Create;
  InitializeCriticalSection(GFileExistsCacheLock);
  GFileExistsCacheReady := True;
  {$ENDIF}{$ENDIF}
// @unit-finalization $4C3FC0
finalization
  {$IFDEF FPC}{$IFNDEF LINUX}
  if GFileExistsCacheReady then
  begin
    GFileExistsCacheReady := False;
    EnterCriticalSection(GFileExistsCacheLock);
    try
      GFileExistsCacheSlots := nil;
      GFileExistsCacheCount := 0;
    finally
      LeaveCriticalSection(GFileExistsCacheLock);
    end;
    DeleteCriticalSection(GFileExistsCacheLock);
  end;
  InterlockedExchange(GAssetCacheInitState, -1);
  FreeAndNil(GAssetCacheInitLock);
  {$ENDIF}{$ENDIF}
end.
