unit XSteamStub64;

{$IFDEF FPC}
  {$MODE DELPHI}
{$ENDIF}

{ 64-bit-safe dynamic Steam loader and graceful offline/DRM-free fallback helper.

  On 64-bit Windows (x86_64-win64), the retail 32-bit DLLs shipped alongside
  Cossacks 3 (steamwrap.dll, steam_api.dll, steamapp.dll) are PE32 (x86 / 0x014C)
  images and cannot be loaded into a 64-bit process (LoadLibrary fails with
  ERROR_BAD_EXE_FORMAT = 193). In addition, legacy steamwrap.pas stores its
  module handle in a 32-bit Cardinal.

  This unit provides:
    1. Pure PE header bitness probing (ProbeDllArchitecture / IsDllNativeArchitecture)
       and popup-free 64-bit-safe library loading (SafeLoadNativeLibrary) using
       native THandle.
    2. Automatic backend selection for 64-bit Windows:
         - Native 64-bit steamwrap DLL (e.g. steamwrap64.dll or explicit path)
         - Native 64-bit Valve Steamworks SDK redistributable (steam_api64.dll)
         - Clean offline / DRM-free fallback mode returning safe defaults so
           cossacks64.exe never crashes or hangs when 32-bit Steam DLLs are
           present or Steam is not running.
    3. cdecl stub functions matching the steamwrap.pas ABI and XSteamApp-compatible
       achievement helpers for seamless integration.
}

interface

uses
  Windows, SysUtils, steamwraptypes;

const
  COSSACKS3_STEAM_APP_ID = 333420;

  DEFAULT_STEAM_API64_DLL = 'steam_api64.dll';
  DEFAULT_STEAM_WRAP64_DLL = 'steamwrap64.dll';
  DEFAULT_STEAM_APP64_DLL = 'steamapp64.dll';

  PE_MACHINE_I386  = $014C;
  PE_MACHINE_AMD64 = $8664;
  PE_MACHINE_ARM64 = $AA64;

  ERROR_BAD_EXE_FORMAT_CODE = 193;

type
  TSteamPeArch = (
    spaMissing,
    spaInvalid,
    spaX86,
    spaX64,
    spaArm64,
    spaUnknown
  );

  TSteamBackendMode = (
    sbmUninitialized,
    sbmOfflineFallback,
    sbmSteamWrap64,
    sbmSteamApi64
  );

  TSteamStubConfig = record
    AppID: Cardinal;
    PersonaName: AnsiString;
    Language: AnsiString;
    AvailableLanguages: AnsiString;
    UserDataFolder: AnsiString;
    InstallDir: AnsiString;
    LocalSteamID: TSteamID;
    AllowOfflineFallback: Boolean;
    PreferNativeSteamApi64: Boolean;
    OfflineReportSubscribed: Boolean;
    OfflineReportDlcInstalled: Boolean;
  end;

  TSteamStubStatus = record
    Mode: TSteamBackendMode;
    LoadedDllPath: AnsiString;
    RejectedDllPath: AnsiString;
    RejectedDllArch: TSteamPeArch;
    LastErrorCode: DWORD;
    LastErrorMessage: AnsiString;
    SteamInitialized: Boolean;
    IsOfflineFallback: Boolean;
  end;

  { Valve steam_api64.dll flat C ABI function pointer types }
  TSteamAPI_InitProc = function: ByteBool; cdecl;
  TSteamAPI_ShutdownProc = procedure; cdecl;
  TSteamAPI_IsSteamRunningProc = function: ByteBool; cdecl;
  TSteamAPI_RestartAppIfNecessaryProc = function(unOwnAppID: Cardinal): ByteBool; cdecl;
  TSteamAPI_RunCallbacksProc = procedure; cdecl;
  TSteamAPI_GetHSteamUserProc = function: Integer; cdecl;
  TSteamAPI_GetHSteamPipeProc = function: Integer; cdecl;

  { Minimal steamwrap64 lifecycle hooks }
  TSteamWrap64_InitProc = function: Boolean; cdecl;
  TSteamWrap64_ShutdownProc = procedure; cdecl;
  TSteamWrap64_IsRunningProc = function: Boolean; cdecl;
  TSteamWrap64_RestartAppProc = function(OwnAppID: Integer): Boolean; cdecl;
  TSteamWrap64_RunCallbacksProc = procedure; cdecl;

  { XSteamApp-compatible function pointer types }
  TSteamApp64_InitProc = function: Integer; stdcall;
  TSteamApp64_AchievementProc = function(Count: Integer; Items: Pointer): Integer; stdcall;

{ --- PE Architecture Probing & 64-bit-safe DLL Loading --- }

function MakeSteamID(AccountID, Instance: Cardinal; AccountType: TAccountType;
  Universe: TUniverse): TSteamID;
function SteamPeArchToStr(Arch: TSteamPeArch): AnsiString;
function SteamBackendModeToStr(Mode: TSteamBackendMode): AnsiString;
function ExpectedProcessPeArch: TSteamPeArch;

function ResolveDllFilePath(const FileName: AnsiString): AnsiString;
function ProbeDllArchitecture(const FileName: AnsiString): TSteamPeArch;
function IsDllNativeArchitecture(const FileName: AnsiString): Boolean;
function SafeLoadNativeLibrary(const FileName: AnsiString; out LastWinError: DWORD): THandle;

{ --- Configuration & Lifecycle --- }

function DefaultSteamStubConfig: TSteamStubConfig;
procedure Steam64SetConfig(const Config: TSteamStubConfig);
function Steam64GetConfig: TSteamStubConfig;

function Steam64Init(const RequestedWrapLib: AnsiString = '';
  AppID: Cardinal = COSSACKS3_STEAM_APP_ID): Boolean;
procedure Steam64Shutdown;
procedure Steam64RunCallbacks;

function Steam64IsLoaded: Boolean;
function Steam64IsSteamRunning: Boolean;
function Steam64IsOfflineMode: Boolean;
function Steam64GetMode: TSteamBackendMode;
function Steam64GetStatus: TSteamStubStatus;
function Steam64GetModuleHandle: THandle;
function Steam64GetProcAddress(const ProcName: PAnsiChar): Pointer;
function Steam64GetHSteamUser: Integer;
function Steam64GetHSteamPipe: Integer;

{ --- High-level Safe Query Helpers --- }

function Steam64RestartAppIfNecessary(OwnAppID: Cardinal = COSSACKS3_STEAM_APP_ID): Boolean;
function Steam64GetAppID: Cardinal;
function Steam64GetLanguage: AnsiString;
function Steam64GetPersonaName: AnsiString;
function Steam64GetSteamID: TSteamID;
function Steam64IsSubscribed: Boolean;
function Steam64IsDlcInstalled(DlcAppID: Cardinal): Boolean;
function Steam64GetUserDataFolder: AnsiString;

{ --- XSteamApp-compatible 64-bit-safe Helpers --- }

function Steam64AppLoad(const LibName: AnsiString = ''): Boolean;
procedure Steam64AppUnload;
function Steam64IsAppLoaded: Boolean;
function Steam64AppInit: Integer;
function Steam64AppTriggerAchievements(Count: Integer; Items: Pointer): Integer;
function Steam64AppClearAchievements(Count: Integer; Items: Pointer): Integer;

{ --- cdecl Offline Stub Callbacks (matching steamwrap.pas ABI) --- }

function Stub_System_InitWrapper: Boolean; cdecl;
procedure Stub_System_ShutdownWrapper; cdecl;
function Stub_System_IsSteamRunning: Boolean; cdecl;
function Stub_System_RestartAppIfNecessary(OwnAppID: Integer): Boolean; cdecl;
procedure Stub_System_WriteMiniDump(StructuredExceptionCode: Integer;
  ExceptionInfo: Pointer; BuildID: Integer); cdecl;
procedure Stub_System_SetMiniDumpComment(Msg: PAnsiChar); cdecl;
procedure Stub_System_RunCallbacks; cdecl;
procedure Stub_System_RegisterCallbacks(Callbacks: TSteamCallbacks); cdecl;

function Stub_SteamUtils_GetSecondsSinceAppActive: Integer; cdecl;
function Stub_SteamUtils_GetSecondsSinceComputerActive: Integer; cdecl;
function Stub_SteamUtils_GetConnectedUniverse: TUniverse; cdecl;
function Stub_SteamUtils_GetServerRealTime: Integer; cdecl;
function Stub_SteamUtils_GetIPCountry: PAnsiChar; cdecl;
function Stub_SteamUtils_GetImageSize(Image: Integer; Width, Height: PInteger): Boolean; cdecl;
function Stub_SteamUtils_GetImageRGBA(Image: Integer; Dest: Pointer; DestBufferSize: Integer): Boolean; cdecl;
function Stub_SteamUtils_GetCurrentBatteryPower: Byte; cdecl;
function Stub_SteamUtils_GetAppID: Integer; cdecl;
procedure Stub_SteamUtils_SetOverlayNotificationPosition(Pos: TNotificationPosition); cdecl;
function Stub_SteamUtils_IsAPICallCompleted(SteamAPICall: Int64; var Failed: Boolean): Boolean; cdecl;
function Stub_SteamUtils_GetAPICallFailureReason(SteamAPICall: Int64): TSteamAPICallFailure; cdecl;
function Stub_SteamUtils_GetAPICallResult(SteamAPICall: Int64; Callback: Pointer;
  CCallback, CallbackExpected: Integer; Failed: PBoolean): Boolean; cdecl;
function Stub_SteamUtils_GetIPCCallCount: Integer; cdecl;
procedure Stub_SteamUtils_SetWarningMessageHook(Fn: Pointer); cdecl;
function Stub_SteamUtils_IsOverlayEnabled: Boolean; cdecl;
function Stub_SteamUtils_OverlayNeedsPresent: Boolean; cdecl;
function Stub_SteamUtils_GetSteamUILanguage: PAnsiChar; cdecl;
function Stub_SteamUtils_IsSteamRunningInVR: Boolean; cdecl;

function Stub_SteamUser_GetSteamUser: Integer; cdecl;
function Stub_SteamUser_IsLoggedOn: Boolean; cdecl;
function Stub_SteamUser_GetSteamID: TSteamID; cdecl;
function Stub_SteamUser_GetUserDataFolder(Buffer: PAnsiChar; CBuffer: Integer): Boolean; cdecl;
function Stub_SteamUser_UserHasLicenseForApp(SteamID: Int64; AppID: Integer): TUserHasLicenseForAppResult; cdecl;
function Stub_SteamUser_IsBehindNAT: Boolean; cdecl;
function Stub_SteamUser_GetGameBadgeLevel(Series: Integer; Foil: Boolean): Integer; cdecl;
function Stub_SteamUser_GetPlayerSteamLevel: Integer; cdecl;

function Stub_SteamApps_IsSubscribed: Boolean; cdecl;
function Stub_SteamApps_IsLowViolence: Boolean; cdecl;
function Stub_SteamApps_IsCybercafe: Boolean; cdecl;
function Stub_SteamApps_IsVACBanned: Boolean; cdecl;
function Stub_SteamApps_GetCurrentGameLanguage: PAnsiChar; cdecl;
function Stub_SteamApps_GetAvailableGameLanguages: PAnsiChar; cdecl;
function Stub_SteamApps_IsSubscribedApp(AppID: Integer): Boolean; cdecl;
function Stub_SteamApps_IsDlcInstalled(AppID: Integer): Boolean; cdecl;
function Stub_SteamApps_GetEarliestPurchaseUnixTime(AppID: Integer): Integer; cdecl;
function Stub_SteamApps_IsSubscribedFromFreeWeekend: Boolean; cdecl;
function Stub_SteamApps_GetDLCCount: Integer; cdecl;
function Stub_SteamApps_GetDLCDataByIndex(IDLC: Integer; AppID: PInteger;
  IsAvailable: PBoolean; Name: PAnsiChar; NameBufferSize: Integer): Boolean; cdecl;
function Stub_SteamApps_GetAppInstallDir(AppID: Integer; Folder: PAnsiChar;
  FolderBufferSize: Integer): Integer; cdecl;
function Stub_SteamApps_IsAppInstalled(AppID: Integer): Boolean; cdecl;
function Stub_SteamApps_GetAppOwner: TSteamID; cdecl;
function Stub_SteamApps_GetLaunchQueryParam(Key: PAnsiChar): PAnsiChar; cdecl;

function Stub_SteamFriends_GetPersonaName: PAnsiChar; cdecl;
function Stub_SteamFriends_SetPersonaName(Name: PAnsiChar): Integer; cdecl;
function Stub_SteamFriends_GetPersonaState: Integer; cdecl;
function Stub_SteamFriends_GetFriendCount(FriendFlags: Integer): Integer; cdecl;
function Stub_SteamFriends_GetFriendByIndex(FriendIndex, FriendFlags: Integer): TSteamID; cdecl;
function Stub_SteamFriends_GetFriendPersonaName(FriendID: Int64): PAnsiChar; cdecl;
function Stub_SteamFriends_HasFriend(FriendID: Int64; FriendFlags: Integer): Boolean; cdecl;

function Stub_SteamUserStats_RequestCurrentStats: Boolean; cdecl;
function Stub_SteamUserStats_GetStatInt32(Name: PAnsiChar; var Data: Integer): Boolean; cdecl;
function Stub_SteamUserStats_GetStatFloat(Name: PAnsiChar; var Data: Single): Boolean; cdecl;
function Stub_SteamUserStats_SetStatInt32(Name: PAnsiChar; var Value: Integer): Boolean; cdecl;
function Stub_SteamUserStats_SetStatFloat(Name: PAnsiChar; var Value: Single): Boolean; cdecl;
function Stub_SteamUserStats_GetAchievement(Name: PAnsiChar; var Achieved: Boolean): Boolean; cdecl;
function Stub_SteamUserStats_SetAchievement(Name: PAnsiChar): Boolean; cdecl;
function Stub_SteamUserStats_ClearAchievement(Name: PAnsiChar): Boolean; cdecl;
function Stub_SteamUserStats_StoreStats: Boolean; cdecl;
function Stub_SteamUserStats_GetNumAchievements: Integer; cdecl;
function Stub_SteamUserStats_GetAchievementName(Achievement: Integer): PAnsiChar; cdecl;

function Stub_SteamUGC_GetNumSubscribedItems: Cardinal; cdecl;
function Stub_SteamUGC_GetSubscribedItems(Items: Pointer; Capacity: Cardinal): Cardinal; cdecl;
function Stub_SteamUGC_GetItemState(ID: UInt64): Cardinal; cdecl;
function Stub_SteamUGC_GetItemInstallInfo(ID: UInt64; var SizeOnDisk: UInt64;
  Folder: PAnsiChar; Capacity: Cardinal; var TimeStamp: Cardinal): Boolean; cdecl;

implementation

var
  gConfig: TSteamStubConfig;
  gStatus: TSteamStubStatus;
  gStartTick: QWord = 0;

  { Native 64-bit module handles (THandle is 64-bit on x86_64-win64) }
  gSteamApi64Handle: THandle = 0;
  gSteamWrap64Handle: THandle = 0;
  gSteamApp64Handle: THandle = 0;

  { Dynamic entry points for steam_api64.dll }
  pSteamAPI_Init: TSteamAPI_InitProc = nil;
  pSteamAPI_Shutdown: TSteamAPI_ShutdownProc = nil;
  pSteamAPI_IsSteamRunning: TSteamAPI_IsSteamRunningProc = nil;
  pSteamAPI_RestartAppIfNecessary: TSteamAPI_RestartAppIfNecessaryProc = nil;
  pSteamAPI_RunCallbacks: TSteamAPI_RunCallbacksProc = nil;
  pSteamAPI_GetHSteamUser: TSteamAPI_GetHSteamUserProc = nil;
  pSteamAPI_GetHSteamPipe: TSteamAPI_GetHSteamPipeProc = nil;

  { Dynamic entry points for native steamwrap64.dll }
  pWrap64_Init: TSteamWrap64_InitProc = nil;
  pWrap64_Shutdown: TSteamWrap64_ShutdownProc = nil;
  pWrap64_IsRunning: TSteamWrap64_IsRunningProc = nil;
  pWrap64_RestartApp: TSteamWrap64_RestartAppProc = nil;
  pWrap64_RunCallbacks: TSteamWrap64_RunCallbacksProc = nil;

  { Dynamic entry points for native steamapp64.dll }
  pApp64_Init: TSteamApp64_InitProc = nil;
  pApp64_TriggerAchievements: TSteamApp64_AchievementProc = nil;
  pApp64_ClearAchievements: TSteamApp64_AchievementProc = nil;

  { Static backing strings for PAnsiChar returns }
  gCachedPersonaName: AnsiString = 'Player';
  gCachedLanguage: AnsiString = 'english';
  gCachedAvailableLanguages: AnsiString = 'english,russian,ukrainian,german,french,polish,spanish,italian,czech,turkish';
  gCachedIPCountry: AnsiString = 'US';
  gCachedEmpty: AnsiString = '';

function MakeSteamID(AccountID, Instance: Cardinal; AccountType: TAccountType;
  Universe: TUniverse): TSteamID;
begin
  Result.Account := Integer(AccountID);
  Result.InstanceLow := SmallInt(Word(Instance and $FFFF));
  Result.InstanceAndType := Byte(((Ord(AccountType) and $0F) shl 4) or ((Instance shr 16) and $0F));
  Result.Universe := Byte(Ord(Universe));
end;

function SteamPeArchToStr(Arch: TSteamPeArch): AnsiString;
begin
  case Arch of
    spaMissing: Result := 'missing';
    spaInvalid: Result := 'invalid-pe';
    spaX86:     Result := 'x86 (0x014C / 32-bit)';
    spaX64:     Result := 'AMD64 (0x8664 / 64-bit)';
    spaArm64:   Result := 'ARM64 (0xAA64 / 64-bit)';
  else
    Result := 'unknown';
  end;
end;

function SteamBackendModeToStr(Mode: TSteamBackendMode): AnsiString;
begin
  case Mode of
    sbmUninitialized:   Result := 'uninitialized';
    sbmOfflineFallback: Result := 'offline-fallback';
    sbmSteamWrap64:     Result := 'steamwrap64';
    sbmSteamApi64:      Result := 'steam_api64';
  else
    Result := 'unknown';
  end;
end;

function ExpectedProcessPeArch: TSteamPeArch;
begin
  {$IFDEF CPUX86_64}
  Result := spaX64;
  {$ELSE}
    {$IFDEF CPUAARCH64}
    Result := spaArm64;
    {$ELSE}
    Result := spaX86;
    {$ENDIF}
  {$ENDIF}
end;

function GetExeDirectory: AnsiString;
var
  Buf: array[0..MAX_PATH] of AnsiChar;
  Len: DWORD;
begin
  Len := GetModuleFileNameA(0, Buf, MAX_PATH);
  if Len > 0 then
    Result := ExtractFilePath(AnsiString(Buf))
  else
    Result := '';
end;

function ResolveDllFilePath(const FileName: AnsiString): AnsiString;
var
  ExeDir, Candidate: AnsiString;
  Buf: array[0..MAX_PATH] of AnsiChar;
  FilePart: PAnsiChar;
  FoundLen: DWORD;
begin
  Result := '';
  if FileName = '' then
    Exit;

  if FileExists(FileName) then
  begin
    Result := ExpandFileName(FileName);
    Exit;
  end;

  { Check next to the executable first (matches Windows default DLL search order) }
  if ExtractFilePath(FileName) = '' then
  begin
    ExeDir := GetExeDirectory;
    if ExeDir <> '' then
    begin
      Candidate := ExeDir + FileName;
      if FileExists(Candidate) then
      begin
        Result := Candidate;
        Exit;
      end;
    end;

    FilePart := nil;
    FoundLen := SearchPathA(nil, PAnsiChar(FileName), nil, MAX_PATH, Buf, FilePart);
    if (FoundLen > 0) and (FoundLen < MAX_PATH) then
      Result := AnsiString(Buf);
  end;
end;

function ProbeDllArchitecture(const FileName: AnsiString): TSteamPeArch;
var
  Resolved: AnsiString;
  hFile: THandle;
  DosHeader: array[0..63] of Byte;
  PeHeader: array[0..7] of Byte;
  BytesRead: DWORD;
  PeOffset: LongInt;
  Machine: Word;
begin
  Result := spaMissing;
  Resolved := ResolveDllFilePath(FileName);
  if Resolved = '' then
    Exit;

  hFile := CreateFileA(
    PAnsiChar(Resolved),
    GENERIC_READ,
    FILE_SHARE_READ or FILE_SHARE_WRITE or FILE_SHARE_DELETE,
    nil,
    OPEN_EXISTING,
    FILE_ATTRIBUTE_NORMAL,
    0
  );
  if hFile = INVALID_HANDLE_VALUE then
    Exit;

  try
    Result := spaInvalid;
    BytesRead := 0;
    if (not ReadFile(hFile, DosHeader, SizeOf(DosHeader), BytesRead, nil)) or
       (BytesRead < SizeOf(DosHeader)) then
      Exit;

    { Verify DOS 'MZ' signature }
    if (DosHeader[0] <> Ord('M')) or (DosHeader[1] <> Ord('Z')) then
      Exit;

    PeOffset := PLongInt(@DosHeader[$3C])^;
    if (PeOffset < 64) or (PeOffset > $1000000) then
      Exit;

    if SetFilePointer(hFile, PeOffset, nil, FILE_BEGIN) = INVALID_SET_FILE_POINTER then
      Exit;

    BytesRead := 0;
    if (not ReadFile(hFile, PeHeader, SizeOf(PeHeader), BytesRead, nil)) or
       (BytesRead < 6) then
      Exit;

    { Verify 'PE'#0#0 signature }
    if (PeHeader[0] <> Ord('P')) or (PeHeader[1] <> Ord('E')) or
       (PeHeader[2] <> 0) or (PeHeader[3] <> 0) then
      Exit;

    Machine := PWord(@PeHeader[4])^;
    case Machine of
      PE_MACHINE_I386:  Result := spaX86;
      PE_MACHINE_AMD64: Result := spaX64;
      PE_MACHINE_ARM64: Result := spaArm64;
    else
      Result := spaUnknown;
    end;
  finally
    CloseHandle(hFile);
  end;
end;

function IsDllNativeArchitecture(const FileName: AnsiString): Boolean;
begin
  Result := ProbeDllArchitecture(FileName) = ExpectedProcessPeArch;
end;

function SafeLoadNativeLibrary(const FileName: AnsiString; out LastWinError: DWORD): THandle;
var
  Resolved: AnsiString;
  Arch: TSteamPeArch;
  PrevMode: UINT;
begin
  Result := 0;
  LastWinError := ERROR_FILE_NOT_FOUND;

  if FileName = '' then
    Exit;

  Resolved := ResolveDllFilePath(FileName);
  if Resolved = '' then
    Exit;

  Arch := ProbeDllArchitecture(Resolved);
  if Arch = spaMissing then
  begin
    LastWinError := ERROR_FILE_NOT_FOUND;
    Exit;
  end;

  if Arch <> ExpectedProcessPeArch then
  begin
    LastWinError := ERROR_BAD_EXE_FORMAT_CODE;
    Exit;
  end;

  PrevMode := SetErrorMode(SEM_FAILCRITICALERRORS or SEM_NOOPENFILEERRORBOX);
  try
    SetLastError(0);
    Result := LoadLibraryA(PAnsiChar(Resolved));
    if Result = 0 then
      LastWinError := GetLastError
    else
      LastWinError := 0;
  finally
    SetErrorMode(PrevMode);
  end;
end;

procedure SyncCachedStrings;
begin
  if gConfig.PersonaName <> '' then
    gCachedPersonaName := gConfig.PersonaName
  else
    gCachedPersonaName := 'Player';

  if gConfig.Language <> '' then
    gCachedLanguage := gConfig.Language
  else
    gCachedLanguage := 'english';

  if gConfig.AvailableLanguages <> '' then
    gCachedAvailableLanguages := gConfig.AvailableLanguages
  else
    gCachedAvailableLanguages := 'english';
end;

function DefaultSteamStubConfig: TSteamStubConfig;
var
  ExeDir: AnsiString;
begin
  ExeDir := GetExeDirectory;
  Result.AppID := COSSACKS3_STEAM_APP_ID;
  Result.PersonaName := 'Player';
  Result.Language := 'english';
  Result.AvailableLanguages := 'english,russian,ukrainian,german,french,polish,spanish,italian,czech,turkish';
  Result.UserDataFolder := ExeDir + 'userdata';
  Result.InstallDir := ExeDir;
  Result.LocalSteamID := MakeSteamID(1, k_unSteamUserDesktopInstance,
    k_EAccountTypeIndividual, k_EUniversePublic);
  Result.AllowOfflineFallback := True;
  Result.PreferNativeSteamApi64 := True;
  Result.OfflineReportSubscribed := True;
  Result.OfflineReportDlcInstalled := False;
end;

procedure Steam64SetConfig(const Config: TSteamStubConfig);
begin
  gConfig := Config;
  SyncCachedStrings;
end;

function Steam64GetConfig: TSteamStubConfig;
begin
  Result := gConfig;
end;

procedure ClearNativeBindings;
begin
  pSteamAPI_Init := nil;
  pSteamAPI_Shutdown := nil;
  pSteamAPI_IsSteamRunning := nil;
  pSteamAPI_RestartAppIfNecessary := nil;
  pSteamAPI_RunCallbacks := nil;
  pSteamAPI_GetHSteamUser := nil;
  pSteamAPI_GetHSteamPipe := nil;

  pWrap64_Init := nil;
  pWrap64_Shutdown := nil;
  pWrap64_IsRunning := nil;
  pWrap64_RestartApp := nil;
  pWrap64_RunCallbacks := nil;
end;

function TryLoadNativeSteamWrap(const Candidate: AnsiString): Boolean;
var
  Resolved: AnsiString;
  Arch: TSteamPeArch;
  WinErr: DWORD;
  ModHandle: THandle;
begin
  Result := False;
  if Candidate = '' then
    Exit;

  Resolved := ResolveDllFilePath(Candidate);
  if Resolved = '' then
    Exit;

  Arch := ProbeDllArchitecture(Resolved);
  if Arch <> ExpectedProcessPeArch then
  begin
    gStatus.RejectedDllPath := Resolved;
    gStatus.RejectedDllArch := Arch;
    gStatus.LastErrorCode := ERROR_BAD_EXE_FORMAT_CODE;
    gStatus.LastErrorMessage := 'Skipped incompatible Steam wrapper ' + Resolved +
      ' (' + SteamPeArchToStr(Arch) + ', expected ' +
      SteamPeArchToStr(ExpectedProcessPeArch) + ')';
    Exit;
  end;

  ModHandle := SafeLoadNativeLibrary(Resolved, WinErr);
  if ModHandle = 0 then
  begin
    gStatus.RejectedDllPath := Resolved;
    gStatus.RejectedDllArch := Arch;
    gStatus.LastErrorCode := WinErr;
    gStatus.LastErrorMessage := 'Failed to load native Steam wrapper ' + Resolved +
      ' (Win32 error ' + IntToStr(WinErr) + ')';
    Exit;
  end;

  @pWrap64_Init := GetProcAddress(ModHandle, 'System_InitWrapper');
  @pWrap64_Shutdown := GetProcAddress(ModHandle, 'System_ShutdownWrapper');
  @pWrap64_IsRunning := GetProcAddress(ModHandle, 'System_IsSteamRunning');
  @pWrap64_RestartApp := GetProcAddress(ModHandle, 'System_RestartAppIfNecessary');
  @pWrap64_RunCallbacks := GetProcAddress(ModHandle, 'System_RunCallbacks');

  if not Assigned(pWrap64_Init) then
  begin
    FreeLibrary(ModHandle);
    ClearNativeBindings;
    gStatus.LastErrorCode := ERROR_PROC_NOT_FOUND;
    gStatus.LastErrorMessage := 'Native wrapper missing System_InitWrapper export: ' + Resolved;
    Exit;
  end;

  try
    if pWrap64_Init() then
    begin
      gSteamWrap64Handle := ModHandle;
      gStatus.Mode := sbmSteamWrap64;
      gStatus.LoadedDllPath := Resolved;
      gStatus.LastErrorCode := 0;
      gStatus.LastErrorMessage := '';
      gStatus.SteamInitialized := True;
      gStatus.IsOfflineFallback := False;
      Result := True;
      Exit;
    end;
  except
    { Fall through cleanly on wrapper exception }
  end;

  FreeLibrary(ModHandle);
  ClearNativeBindings;
  gStatus.LastErrorMessage := 'System_InitWrapper returned False (Steam client likely not running)';
end;

function TryLoadNativeSteamApi64: Boolean;
var
  Resolved: AnsiString;
  Arch: TSteamPeArch;
  WinErr: DWORD;
  ModHandle: THandle;
begin
  Result := False;
  Resolved := ResolveDllFilePath(DEFAULT_STEAM_API64_DLL);
  if Resolved = '' then
    Exit;

  Arch := ProbeDllArchitecture(Resolved);
  if Arch <> ExpectedProcessPeArch then
  begin
    gStatus.RejectedDllPath := Resolved;
    gStatus.RejectedDllArch := Arch;
    gStatus.LastErrorCode := ERROR_BAD_EXE_FORMAT_CODE;
    gStatus.LastErrorMessage := 'Rejected ' + Resolved + ' (' + SteamPeArchToStr(Arch) + ')';
    Exit;
  end;

  ModHandle := SafeLoadNativeLibrary(Resolved, WinErr);
  if ModHandle = 0 then
  begin
    gStatus.LastErrorCode := WinErr;
    gStatus.LastErrorMessage := 'Failed to load ' + Resolved + ' (Win32 error ' + IntToStr(WinErr) + ')';
    Exit;
  end;

  @pSteamAPI_Init := GetProcAddress(ModHandle, 'SteamAPI_Init');
  @pSteamAPI_Shutdown := GetProcAddress(ModHandle, 'SteamAPI_Shutdown');
  @pSteamAPI_IsSteamRunning := GetProcAddress(ModHandle, 'SteamAPI_IsSteamRunning');
  @pSteamAPI_RestartAppIfNecessary := GetProcAddress(ModHandle, 'SteamAPI_RestartAppIfNecessary');
  @pSteamAPI_RunCallbacks := GetProcAddress(ModHandle, 'SteamAPI_RunCallbacks');
  @pSteamAPI_GetHSteamUser := GetProcAddress(ModHandle, 'SteamAPI_GetHSteamUser');
  @pSteamAPI_GetHSteamPipe := GetProcAddress(ModHandle, 'SteamAPI_GetHSteamPipe');

  if not Assigned(pSteamAPI_Init) then
  begin
    FreeLibrary(ModHandle);
    ClearNativeBindings;
    gStatus.LastErrorCode := ERROR_PROC_NOT_FOUND;
    gStatus.LastErrorMessage := 'steam_api64.dll missing SteamAPI_Init export';
    Exit;
  end;

  try
    if pSteamAPI_Init() then
    begin
      gSteamApi64Handle := ModHandle;
      gStatus.Mode := sbmSteamApi64;
      gStatus.LoadedDllPath := Resolved;
      gStatus.LastErrorCode := 0;
      gStatus.LastErrorMessage := '';
      gStatus.SteamInitialized := True;
      gStatus.IsOfflineFallback := False;
      Result := True;
      Exit;
    end;
  except
    { Fall through to offline fallback }
  end;

  FreeLibrary(ModHandle);
  ClearNativeBindings;
  gStatus.LastErrorMessage := 'SteamAPI_Init returned False (Steam client offline or steam_appid.txt missing)';
end;

function Steam64Init(const RequestedWrapLib: AnsiString; AppID: Cardinal): Boolean;
begin
  Steam64Shutdown;
  if AppID <> 0 then
    gConfig.AppID := AppID;
  SyncCachedStrings;

  { 1. Try explicit native 64-bit wrapper if requested }
  if RequestedWrapLib <> '' then
  begin
    if TryLoadNativeSteamWrap(RequestedWrapLib) then
    begin
      Result := True;
      Exit;
    end;
  end;

  { 2. Try dedicated 64-bit wrapper (steamwrap64.dll) if present }
  if (LowerCase(ExtractFileName(RequestedWrapLib)) <> DEFAULT_STEAM_WRAP64_DLL) then
  begin
    if TryLoadNativeSteamWrap(DEFAULT_STEAM_WRAP64_DLL) then
    begin
      Result := True;
      Exit;
    end;
  end;

  { 3. Try Valve's native 64-bit steam_api64.dll if enabled and present }
  if gConfig.PreferNativeSteamApi64 then
  begin
    if TryLoadNativeSteamApi64 then
    begin
      Result := True;
      Exit;
    end;
  end;

  { 4. Graceful offline / DRM-free fallback mode }
  if gConfig.AllowOfflineFallback then
  begin
    gStatus.Mode := sbmOfflineFallback;
    gStatus.LoadedDllPath := '';
    gStatus.SteamInitialized := False;
    gStatus.IsOfflineFallback := True;
    if gStatus.LastErrorMessage = '' then
      gStatus.LastErrorMessage := 'Running in clean offline/DRM-free mode (no 64-bit Steam runtime loaded)';
    Result := True;
  end
  else
  begin
    gStatus.Mode := sbmUninitialized;
    gStatus.SteamInitialized := False;
    gStatus.IsOfflineFallback := False;
    Result := False;
  end;
end;

procedure Steam64Shutdown;
begin
  try
    if (gStatus.Mode = sbmSteamWrap64) and Assigned(pWrap64_Shutdown) then
      pWrap64_Shutdown();
    if (gStatus.Mode = sbmSteamApi64) and Assigned(pSteamAPI_Shutdown) then
      pSteamAPI_Shutdown();
  except
    { Never propagate shutdown errors on exit }
  end;

  if gSteamWrap64Handle <> 0 then
  begin
    FreeLibrary(gSteamWrap64Handle);
    gSteamWrap64Handle := 0;
  end;

  if gSteamApi64Handle <> 0 then
  begin
    FreeLibrary(gSteamApi64Handle);
    gSteamApi64Handle := 0;
  end;

  ClearNativeBindings;

  gStatus.Mode := sbmUninitialized;
  gStatus.LoadedDllPath := '';
  gStatus.RejectedDllPath := '';
  gStatus.RejectedDllArch := spaMissing;
  gStatus.LastErrorCode := 0;
  gStatus.LastErrorMessage := '';
  gStatus.SteamInitialized := False;
  gStatus.IsOfflineFallback := False;
end;

procedure Steam64RunCallbacks;
begin
  try
    case gStatus.Mode of
      sbmSteamWrap64:
        if Assigned(pWrap64_RunCallbacks) then
          pWrap64_RunCallbacks();
      sbmSteamApi64:
        if Assigned(pSteamAPI_RunCallbacks) then
          pSteamAPI_RunCallbacks();
    end;
  except
    { Suppress callback faults }
  end;
end;

function Steam64IsLoaded: Boolean;
begin
  Result := gStatus.Mode <> sbmUninitialized;
end;

function Steam64IsSteamRunning: Boolean;
begin
  Result := False;
  try
    case gStatus.Mode of
      sbmSteamWrap64:
        if Assigned(pWrap64_IsRunning) then
          Result := pWrap64_IsRunning()
        else
          Result := gStatus.SteamInitialized;
      sbmSteamApi64:
        if Assigned(pSteamAPI_IsSteamRunning) then
          Result := Boolean(pSteamAPI_IsSteamRunning())
        else
          Result := gStatus.SteamInitialized;
    else
      Result := False;
    end;
  except
    Result := False;
  end;
end;

function Steam64IsOfflineMode: Boolean;
begin
  Result := (gStatus.Mode = sbmOfflineFallback) or (gStatus.Mode = sbmUninitialized);
end;

function Steam64GetMode: TSteamBackendMode;
begin
  Result := gStatus.Mode;
end;

function Steam64GetStatus: TSteamStubStatus;
begin
  Result := gStatus;
end;

function Steam64GetModuleHandle: THandle;
begin
  case gStatus.Mode of
    sbmSteamWrap64: Result := gSteamWrap64Handle;
    sbmSteamApi64:  Result := gSteamApi64Handle;
  else
    Result := 0;
  end;
end;

function Steam64GetProcAddress(const ProcName: PAnsiChar): Pointer;
var
  H: THandle;
begin
  H := Steam64GetModuleHandle;
  if (H <> 0) and (ProcName <> nil) then
    Result := GetProcAddress(H, ProcName)
  else
    Result := nil;
end;

function Steam64GetHSteamUser: Integer;
begin
  if (gStatus.Mode = sbmSteamApi64) and Assigned(pSteamAPI_GetHSteamUser) then
    Result := pSteamAPI_GetHSteamUser()
  else
    Result := 0;
end;

function Steam64GetHSteamPipe: Integer;
begin
  if (gStatus.Mode = sbmSteamApi64) and Assigned(pSteamAPI_GetHSteamPipe) then
    Result := pSteamAPI_GetHSteamPipe()
  else
    Result := 0;
end;

function Steam64RestartAppIfNecessary(OwnAppID: Cardinal): Boolean;
begin
  Result := False;
  if OwnAppID = 0 then
    OwnAppID := gConfig.AppID;
  try
    case gStatus.Mode of
      sbmSteamWrap64:
        if Assigned(pWrap64_RestartApp) then
          Result := pWrap64_RestartApp(Integer(OwnAppID));
      sbmSteamApi64:
        if Assigned(pSteamAPI_RestartAppIfNecessary) then
          Result := Boolean(pSteamAPI_RestartAppIfNecessary(OwnAppID));
    else
      Result := False;
    end;
  except
    Result := False;
  end;
end;

function Steam64GetAppID: Cardinal;
begin
  Result := gConfig.AppID;
end;

function Steam64GetLanguage: AnsiString;
begin
  SyncCachedStrings;
  Result := gCachedLanguage;
end;

function Steam64GetPersonaName: AnsiString;
begin
  SyncCachedStrings;
  Result := gCachedPersonaName;
end;

function Steam64GetSteamID: TSteamID;
begin
  Result := gConfig.LocalSteamID;
end;

function Steam64IsSubscribed: Boolean;
begin
  Result := gConfig.OfflineReportSubscribed;
end;

function Steam64IsDlcInstalled(DlcAppID: Cardinal): Boolean;
begin
  if DlcAppID = gConfig.AppID then
    Result := gConfig.OfflineReportSubscribed
  else
    Result := gConfig.OfflineReportDlcInstalled;
end;

function Steam64GetUserDataFolder: AnsiString;
begin
  if gConfig.UserDataFolder <> '' then
    Result := gConfig.UserDataFolder
  else
    Result := GetExeDirectory + 'userdata';
end;

{ --- XSteamApp-compatible 64-bit-safe Helpers --- }

function Steam64AppLoad(const LibName: AnsiString): Boolean;
var
  Target: AnsiString;
  WinErr: DWORD;
begin
  Result := False;
  Steam64AppUnload;

  if LibName <> '' then
    Target := LibName
  else
    Target := DEFAULT_STEAM_APP64_DLL;

  gSteamApp64Handle := SafeLoadNativeLibrary(Target, WinErr);
  if gSteamApp64Handle = 0 then
    Exit;

  @pApp64_Init := GetProcAddress(gSteamApp64Handle, 'InitSteam');
  @pApp64_TriggerAchievements := GetProcAddress(gSteamApp64Handle, 'SteamTriggerAchievements');
  @pApp64_ClearAchievements := GetProcAddress(gSteamApp64Handle, 'SteamClearAchievements');
  Result := True;
end;

procedure Steam64AppUnload;
begin
  if gSteamApp64Handle <> 0 then
  begin
    FreeLibrary(gSteamApp64Handle);
    gSteamApp64Handle := 0;
  end;
  pApp64_Init := nil;
  pApp64_TriggerAchievements := nil;
  pApp64_ClearAchievements := nil;
end;

function Steam64IsAppLoaded: Boolean;
begin
  Result := gSteamApp64Handle <> 0;
end;

function Steam64AppInit: Integer;
begin
  if Steam64IsAppLoaded and Assigned(pApp64_Init) then
  begin
    try
      Result := pApp64_Init();
    except
      Result := -1;
    end;
  end
  else
    Result := 0; { Safe offline no-op }
end;

function Steam64AppTriggerAchievements(Count: Integer; Items: Pointer): Integer;
begin
  if Steam64IsAppLoaded and Assigned(pApp64_TriggerAchievements) then
  begin
    try
      Result := pApp64_TriggerAchievements(Count, Items);
    except
      Result := -1;
    end;
  end
  else
    Result := 0;
end;

function Steam64AppClearAchievements(Count: Integer; Items: Pointer): Integer;
begin
  if Steam64IsAppLoaded and Assigned(pApp64_ClearAchievements) then
  begin
    try
      Result := pApp64_ClearAchievements(Count, Items);
    except
      Result := -1;
    end;
  end
  else
    Result := 0;
end;

{ --- cdecl Offline Stubs (steamwrap.pas ABI) --- }

function CopyAnsiToBuffer(const Source: AnsiString; Dest: PAnsiChar; DestSize: Integer): Integer;
var
  CopyLen: Integer;
begin
  Result := 0;
  if (Dest = nil) or (DestSize <= 0) then
    Exit;
  CopyLen := Length(Source);
  if CopyLen >= DestSize then
    CopyLen := DestSize - 1;
  if CopyLen > 0 then
    Move(Source[1], Dest^, CopyLen);
  Dest[CopyLen] := #0;
  Result := CopyLen;
end;

function Stub_System_InitWrapper: Boolean; cdecl;
begin
  Result := True;
end;

procedure Stub_System_ShutdownWrapper; cdecl;
begin
  Steam64Shutdown;
end;

function Stub_System_IsSteamRunning: Boolean; cdecl;
begin
  Result := Steam64IsSteamRunning;
end;

function Stub_System_RestartAppIfNecessary(OwnAppID: Integer): Boolean; cdecl;
begin
  Result := Steam64RestartAppIfNecessary(Cardinal(OwnAppID));
end;

procedure Stub_System_WriteMiniDump(StructuredExceptionCode: Integer;
  ExceptionInfo: Pointer; BuildID: Integer); cdecl;
begin
  { Offline no-op }
  if (StructuredExceptionCode = 0) and (ExceptionInfo = nil) and (BuildID = 0) then ;
end;

procedure Stub_System_SetMiniDumpComment(Msg: PAnsiChar); cdecl;
begin
  if Msg = nil then ;
end;

procedure Stub_System_RunCallbacks; cdecl;
begin
  Steam64RunCallbacks;
end;

procedure Stub_System_RegisterCallbacks(Callbacks: TSteamCallbacks); cdecl;
begin
  if Assigned(Callbacks.OnSteamShutdown) then ;
end;

function Stub_SteamUtils_GetSecondsSinceAppActive: Integer; cdecl;
begin
  Result := Integer((GetTickCount64 - gStartTick) div 1000);
end;

function Stub_SteamUtils_GetSecondsSinceComputerActive: Integer; cdecl;
begin
  Result := Integer(GetTickCount64 div 1000);
end;

function Stub_SteamUtils_GetConnectedUniverse: TUniverse; cdecl;
begin
  if Steam64IsSteamRunning then
    Result := k_EUniversePublic
  else
    Result := k_EUniverseInvalid;
end;

function Stub_SteamUtils_GetServerRealTime: Integer; cdecl;
begin
  Result := 0;
end;

function Stub_SteamUtils_GetIPCountry: PAnsiChar; cdecl;
begin
  Result := PAnsiChar(gCachedIPCountry);
end;

function Stub_SteamUtils_GetImageSize(Image: Integer; Width, Height: PInteger): Boolean; cdecl;
begin
  if Image = 0 then ;
  if Width <> nil then Width^ := 0;
  if Height <> nil then Height^ := 0;
  Result := False;
end;

function Stub_SteamUtils_GetImageRGBA(Image: Integer; Dest: Pointer;
  DestBufferSize: Integer): Boolean; cdecl;
begin
  if (Image = 0) and (Dest = nil) and (DestBufferSize = 0) then ;
  Result := False;
end;

function Stub_SteamUtils_GetCurrentBatteryPower: Byte; cdecl;
begin
  Result := 255; { Steamworks convention: 255 = AC power }
end;

function Stub_SteamUtils_GetAppID: Integer; cdecl;
begin
  Result := Integer(gConfig.AppID);
end;

procedure Stub_SteamUtils_SetOverlayNotificationPosition(Pos: TNotificationPosition); cdecl;
begin
  if Pos = k_EPositionTopLeft then ;
end;

function Stub_SteamUtils_IsAPICallCompleted(SteamAPICall: Int64; var Failed: Boolean): Boolean; cdecl;
begin
  if SteamAPICall = 0 then ;
  Failed := True;
  Result := False;
end;

function Stub_SteamUtils_GetAPICallFailureReason(SteamAPICall: Int64): TSteamAPICallFailure; cdecl;
begin
  if SteamAPICall = 0 then ;
  Result := k_ESteamAPICallFailureSteamGone;
end;

function Stub_SteamUtils_GetAPICallResult(SteamAPICall: Int64; Callback: Pointer;
  CCallback, CallbackExpected: Integer; Failed: PBoolean): Boolean; cdecl;
begin
  if (SteamAPICall = 0) and (Callback = nil) and (CCallback = CallbackExpected) then ;
  if Failed <> nil then
    Failed^ := True;
  Result := False;
end;

function Stub_SteamUtils_GetIPCCallCount: Integer; cdecl;
begin
  Result := 0;
end;

procedure Stub_SteamUtils_SetWarningMessageHook(Fn: Pointer); cdecl;
begin
  if Fn = nil then ;
end;

function Stub_SteamUtils_IsOverlayEnabled: Boolean; cdecl;
begin
  Result := False;
end;

function Stub_SteamUtils_OverlayNeedsPresent: Boolean; cdecl;
begin
  Result := False;
end;

function Stub_SteamUtils_GetSteamUILanguage: PAnsiChar; cdecl;
begin
  SyncCachedStrings;
  Result := PAnsiChar(gCachedLanguage);
end;

function Stub_SteamUtils_IsSteamRunningInVR: Boolean; cdecl;
begin
  Result := False;
end;

function Stub_SteamUser_GetSteamUser: Integer; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and Assigned(pSteamAPI_GetHSteamUser) then
    Result := pSteamAPI_GetHSteamUser()
  else
    Result := 0;
end;

function Stub_SteamUser_IsLoggedOn: Boolean; cdecl;
begin
  Result := Steam64IsSteamRunning;
end;

function Stub_SteamUser_GetSteamID: TSteamID; cdecl;
begin
  Result := gConfig.LocalSteamID;
end;

function Stub_SteamUser_GetUserDataFolder(Buffer: PAnsiChar; CBuffer: Integer): Boolean; cdecl;
var
  Folder: AnsiString;
begin
  Folder := Steam64GetUserDataFolder;
  Result := CopyAnsiToBuffer(Folder, Buffer, CBuffer) > 0;
end;

function Stub_SteamUser_UserHasLicenseForApp(SteamID: Int64;
  AppID: Integer): TUserHasLicenseForAppResult; cdecl;
begin
  if (SteamID = 0) and (AppID = 0) then ;
  if gConfig.OfflineReportSubscribed then
    Result := k_EUserHasLicenseResultHasLicense
  else
    Result := k_EUserHasLicenseResultNoAuth;
end;

function Stub_SteamUser_IsBehindNAT: Boolean; cdecl;
begin
  Result := False;
end;

function Stub_SteamUser_GetGameBadgeLevel(Series: Integer; Foil: Boolean): Integer; cdecl;
begin
  if (Series = 0) and Foil then ;
  Result := 0;
end;

function Stub_SteamUser_GetPlayerSteamLevel: Integer; cdecl;
begin
  Result := 0;
end;

function Stub_SteamApps_IsSubscribed: Boolean; cdecl;
begin
  Result := gConfig.OfflineReportSubscribed;
end;

function Stub_SteamApps_IsLowViolence: Boolean; cdecl;
begin
  Result := False;
end;

function Stub_SteamApps_IsCybercafe: Boolean; cdecl;
begin
  Result := False;
end;

function Stub_SteamApps_IsVACBanned: Boolean; cdecl;
begin
  Result := False;
end;

function Stub_SteamApps_GetCurrentGameLanguage: PAnsiChar; cdecl;
begin
  SyncCachedStrings;
  Result := PAnsiChar(gCachedLanguage);
end;

function Stub_SteamApps_GetAvailableGameLanguages: PAnsiChar; cdecl;
begin
  SyncCachedStrings;
  Result := PAnsiChar(gCachedAvailableLanguages);
end;

function Stub_SteamApps_IsSubscribedApp(AppID: Integer): Boolean; cdecl;
begin
  if Cardinal(AppID) = gConfig.AppID then
    Result := gConfig.OfflineReportSubscribed
  else
    Result := gConfig.OfflineReportDlcInstalled;
end;

function Stub_SteamApps_IsDlcInstalled(AppID: Integer): Boolean; cdecl;
begin
  Result := Steam64IsDlcInstalled(Cardinal(AppID));
end;

function Stub_SteamApps_GetEarliestPurchaseUnixTime(AppID: Integer): Integer; cdecl;
begin
  if AppID = 0 then ;
  Result := 0;
end;

function Stub_SteamApps_IsSubscribedFromFreeWeekend: Boolean; cdecl;
begin
  Result := False;
end;

function Stub_SteamApps_GetDLCCount: Integer; cdecl;
begin
  Result := 0;
end;

function Stub_SteamApps_GetDLCDataByIndex(IDLC: Integer; AppID: PInteger;
  IsAvailable: PBoolean; Name: PAnsiChar; NameBufferSize: Integer): Boolean; cdecl;
begin
  if IDLC = 0 then ;
  if AppID <> nil then AppID^ := 0;
  if IsAvailable <> nil then IsAvailable^ := False;
  if (Name <> nil) and (NameBufferSize > 0) then Name^ := #0;
  Result := False;
end;

function Stub_SteamApps_GetAppInstallDir(AppID: Integer; Folder: PAnsiChar;
  FolderBufferSize: Integer): Integer; cdecl;
var
  Dir: AnsiString;
begin
  if AppID = 0 then ;
  Dir := gConfig.InstallDir;
  if Dir = '' then
    Dir := GetExeDirectory;
  Result := CopyAnsiToBuffer(Dir, Folder, FolderBufferSize);
end;

function Stub_SteamApps_IsAppInstalled(AppID: Integer): Boolean; cdecl;
begin
  Result := (Cardinal(AppID) = gConfig.AppID) and gConfig.OfflineReportSubscribed;
end;

function Stub_SteamApps_GetAppOwner: TSteamID; cdecl;
begin
  Result := gConfig.LocalSteamID;
end;

function Stub_SteamApps_GetLaunchQueryParam(Key: PAnsiChar): PAnsiChar; cdecl;
begin
  if Key = nil then ;
  Result := PAnsiChar(gCachedEmpty);
end;

function Stub_SteamFriends_GetPersonaName: PAnsiChar; cdecl;
begin
  SyncCachedStrings;
  Result := PAnsiChar(gCachedPersonaName);
end;

function Stub_SteamFriends_SetPersonaName(Name: PAnsiChar): Integer; cdecl;
begin
  if Name <> nil then
  begin
    gConfig.PersonaName := AnsiString(Name);
    SyncCachedStrings;
  end;
  Result := 0;
end;

function Stub_SteamFriends_GetPersonaState: Integer; cdecl;
begin
  Result := 0; { k_EPersonaStateOffline }
end;

function Stub_SteamFriends_GetFriendCount(FriendFlags: Integer): Integer; cdecl;
begin
  if FriendFlags = 0 then ;
  Result := 0;
end;

function Stub_SteamFriends_GetFriendByIndex(FriendIndex, FriendFlags: Integer): TSteamID; cdecl;
begin
  if (FriendIndex = 0) and (FriendFlags = 0) then ;
  FillChar(Result, SizeOf(Result), 0);
end;

function Stub_SteamFriends_GetFriendPersonaName(FriendID: Int64): PAnsiChar; cdecl;
begin
  if FriendID = 0 then ;
  Result := PAnsiChar(gCachedEmpty);
end;

function Stub_SteamFriends_HasFriend(FriendID: Int64; FriendFlags: Integer): Boolean; cdecl;
begin
  if (FriendID = 0) and (FriendFlags = 0) then ;
  Result := False;
end;

function Stub_SteamUserStats_RequestCurrentStats: Boolean; cdecl;
begin
  Result := False;
end;

function Stub_SteamUserStats_GetStatInt32(Name: PAnsiChar; var Data: Integer): Boolean; cdecl;
begin
  if Name = nil then ;
  Data := 0;
  Result := False;
end;

function Stub_SteamUserStats_GetStatFloat(Name: PAnsiChar; var Data: Single): Boolean; cdecl;
begin
  if Name = nil then ;
  Data := 0.0;
  Result := False;
end;

function Stub_SteamUserStats_SetStatInt32(Name: PAnsiChar; var Value: Integer): Boolean; cdecl;
begin
  if (Name = nil) and (Value = 0) then ;
  Result := False;
end;

function Stub_SteamUserStats_SetStatFloat(Name: PAnsiChar; var Value: Single): Boolean; cdecl;
begin
  if (Name = nil) and (Value = 0.0) then ;
  Result := False;
end;

function Stub_SteamUserStats_GetAchievement(Name: PAnsiChar; var Achieved: Boolean): Boolean; cdecl;
begin
  if Name = nil then ;
  Achieved := False;
  Result := False;
end;

function Stub_SteamUserStats_SetAchievement(Name: PAnsiChar): Boolean; cdecl;
begin
  if Name = nil then ;
  Result := False;
end;

function Stub_SteamUserStats_ClearAchievement(Name: PAnsiChar): Boolean; cdecl;
begin
  if Name = nil then ;
  Result := False;
end;

function Stub_SteamUserStats_StoreStats: Boolean; cdecl;
begin
  Result := False;
end;

function Stub_SteamUserStats_GetNumAchievements: Integer; cdecl;
begin
  Result := 0;
end;

function Stub_SteamUserStats_GetAchievementName(Achievement: Integer): PAnsiChar; cdecl;
begin
  if Achievement = 0 then ;
  Result := PAnsiChar(gCachedEmpty);
end;

function Stub_SteamUGC_GetNumSubscribedItems: Cardinal; cdecl;
begin
  Result := 0;
end;

function Stub_SteamUGC_GetSubscribedItems(Items: Pointer; Capacity: Cardinal): Cardinal; cdecl;
begin
  if (Items = nil) and (Capacity = 0) then ;
  Result := 0;
end;

function Stub_SteamUGC_GetItemState(ID: UInt64): Cardinal; cdecl;
begin
  if ID = 0 then ;
  Result := 0;
end;

function Stub_SteamUGC_GetItemInstallInfo(ID: UInt64; var SizeOnDisk: UInt64;
  Folder: PAnsiChar; Capacity: Cardinal; var TimeStamp: Cardinal): Boolean; cdecl;
begin
  if ID = 0 then ;
  SizeOnDisk := 0;
  TimeStamp := 0;
  if (Folder <> nil) and (Capacity > 0) then
    Folder^ := #0;
  Result := False;
end;

initialization
  gStartTick := GetTickCount64;
  gConfig := DefaultSteamStubConfig;
  SyncCachedStrings;
  FillChar(gStatus, SizeOf(gStatus), 0);
  gStatus.Mode := sbmUninitialized;
  gStatus.RejectedDllArch := spaMissing;

finalization
  Steam64AppUnload;
  Steam64Shutdown;
end.
