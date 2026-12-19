unit XSteamStub64;

{$IFDEF FPC}
  {$MODE DELPHI}
  {$H+}
{$ELSE}
  {$H+}
{$ENDIF}

{===============================================================================
  Real 64-Bit Steamworks Bridge & Graceful Offline / DRM-Free Fallback
  File: src/compat/XSteamStub64.pas

  HOW TO ENABLE STEAM 64-BIT MULTIPLAYER & STEAMWORKS IN COSSACKS 3 (Win64):
    1. Copy Valve's official 64-bit redistributable `steam_api64.dll`
       (from the Valve Steamworks SDK or any 64-bit Steam game installation)
       into the same folder as `cossacks64.exe`.
    2. Create (or keep) `steam_appid.txt` containing `333420` (Cossacks 3 AppID)
       beside `cossacks64.exe`, or launch `cossacks64.exe` via the Steam client.
    3. Make sure the Steam desktop client is running and signed in before
       launching `cossacks64.exe`.
    4. Optional: if a native 64-bit `steamwrap64.dll` is placed alongside
       `cossacks64.exe`, it is detected and loaded automatically with priority.

  GRACEFUL OFFLINE / DRM-FREE FALLBACK:
    - On 64-bit Windows (x86_64-win64), retail 32-bit DLLs (`steamwrap.dll`,
      `steam_api.dll`, `steamapp.dll`) are PE32 (0x014C) images and cannot be
      loaded into a 64-bit process (`ERROR_BAD_EXE_FORMAT = 193`).
    - Pure PE header bitness probing (`ProbeDllArchitecture` /
      `SafeLoadNativeLibrary`) rejects mismatched bitness BEFORE calling
      `LoadLibraryA`, guaranteeing zero OS error popups.
    - If `steam_api64.dll` is absent, wrong-bitness, or the Steam client is
      not running, this unit falls back 100% seamlessly to the safe offline
      stub (zero popups, zero crashes, zero disk writes, `--diag-smoke` safe).

  ARCHITECTURE:
    - Dynamically resolves Valve's Steamworks flat C API (`steam_api_flat.h`)
      and multi-version interface accessors (`SteamAPI_Init`, `SteamAPI_Shutdown`,
      `SteamAPI_RunCallbacks`, `SteamAPI_IsSteamRunning`,
      `SteamAPI_RestartAppIfNecessary`, `SteamInternal_CreateInterface`,
      `SteamInternal_FindOrCreateUserInterface`, `SteamAPI_GetHSteamUser`,
      `SteamAPI_GetHSteamPipe`, `SteamClient`, `SteamUser`, `SteamFriends`,
      `SteamMatchmaking`, `SteamNetworking`, `SteamUtils`, `SteamApps`,
      `SteamUserStats`, `SteamUGC`).
    - Works across Steamworks SDK versions (1.37 .. 1.60+) via version-probing
      and delegates lifecycle, SteamID, persona name, auth session tickets,
      lobbies, P2P networking, DLC/app queries, utils, stats, and UGC calls
      directly to real `steam_api64.dll` when initialized.
    - Compiles cleanly on both Win64 FPC 3.2.2 (`-Mdelphi`) and Win32 Delphi 7.
===============================================================================}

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
  PSteamByteBool = ^ByteBool;
  PSteamCardinal = ^Cardinal;
  PSteamUInt64 = ^UInt64;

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

  { Valve steam_api64.dll core flat C ABI function pointer types }
  TSteamAPI_InitProc = function: ByteBool; cdecl;
  TSteamAPI_ShutdownProc = procedure; cdecl;
  TSteamAPI_IsSteamRunningProc = function: ByteBool; cdecl;
  TSteamAPI_RestartAppIfNecessaryProc = function(unOwnAppID: Cardinal): ByteBool; cdecl;
  TSteamAPI_RunCallbacksProc = procedure; cdecl;
  TSteamAPI_GetHSteamUserProc = function: Integer; cdecl;
  TSteamAPI_GetHSteamPipeProc = function: Integer; cdecl;
  TSteamInternal_CreateInterfaceProc = function(pszVersion: PAnsiChar): Pointer; cdecl;
  TSteamInternal_FindOrCreateUserInterfaceProc = function(hSteamUser: Integer;
    pszVersion: PAnsiChar): Pointer; cdecl;
  TSteamAPI_InterfaceGetterProc = function: Pointer; cdecl;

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
function SteamIDToUInt64(const ID: TSteamID): UInt64;
function UInt64ToSteamID(RawID: UInt64): TSteamID;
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
procedure Steam64EnsureInitialized;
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

{ --- Resolved Native Steamworks 64-Bit Interface Accessors --- }

function Steam64GetISteamClient: Pointer;
function Steam64GetISteamUser: Pointer;
function Steam64GetISteamFriends: Pointer;
function Steam64GetISteamMatchmaking: Pointer;
function Steam64GetISteamNetworking: Pointer;
function Steam64GetISteamUtils: Pointer;
function Steam64GetISteamApps: Pointer;
function Steam64GetISteamUserStats: Pointer;
function Steam64GetISteamUGC: Pointer;

{ --- High-level Safe Query & Multiplayer Helpers --- }

function Steam64RestartAppIfNecessary(OwnAppID: Cardinal = COSSACKS3_STEAM_APP_ID): Boolean;
function Steam64GetAppID: Cardinal;
function Steam64GetLanguage: AnsiString;
function Steam64GetPersonaName: AnsiString;
function Steam64GetSteamID: TSteamID;
function Steam64IsSubscribed: Boolean;
function Steam64IsDlcInstalled(DlcAppID: Cardinal): Boolean;
function Steam64GetUserDataFolder: AnsiString;

{ Auth session ticket delegation }
function Steam64GetAuthSessionTicket(TicketBuf: Pointer; MaxTicketBytes: Integer;
  out TicketBytesWritten: Integer): Cardinal;
function Steam64BeginAuthSession(AuthTicket: Pointer; AuthTicketBytes: Integer;
  const RemoteSteamID: TSteamID): TBeginAuthSessionResult;
procedure Steam64EndAuthSession(const RemoteSteamID: TSteamID);
procedure Steam64CancelAuthTicket(AuthTicketHandle: Cardinal);

{ Lobby & Matchmaking delegation }
function Steam64RequestLobbyList: UInt64;
function Steam64CreateLobby(LobbyType: TLobbyType; MaxMembers: Integer): UInt64;
function Steam64JoinLobby(const LobbyID: TSteamID): UInt64;
procedure Steam64LeaveLobby(const LobbyID: TSteamID);
function Steam64InviteUserToLobby(const LobbyID, InviteeID: TSteamID): Boolean;
function Steam64GetNumLobbyMembers(const LobbyID: TSteamID): Integer;
function Steam64GetLobbyMemberByIndex(const LobbyID: TSteamID; MemberIdx: Integer): TSteamID;
function Steam64GetLobbyByIndex(LobbyIdx: Integer): TSteamID;
function Steam64GetLobbyData(const LobbyID: TSteamID; const Key: AnsiString): AnsiString;
function Steam64SetLobbyData(const LobbyID: TSteamID; const Key, Value: AnsiString): Boolean;
function Steam64GetLobbyOwner(const LobbyID: TSteamID): TSteamID;
function Steam64SetLobbyJoinable(const LobbyID: TSteamID; Joinable: Boolean): Boolean;
function Steam64SetLobbyMemberLimit(const LobbyID: TSteamID; MaxMembers: Integer): Boolean;
function Steam64GetLobbyMemberLimit(const LobbyID: TSteamID): Integer;

{ P2P Networking delegation }
function Steam64SendP2PPacket(const RemoteID: TSteamID; Data: Pointer; DataBytes: Cardinal;
  SendType: Integer; Channel: Integer = 0): Boolean;
function Steam64IsP2PPacketAvailable(out MsgSize: Cardinal; Channel: Integer = 0): Boolean;
function Steam64ReadP2PPacket(Dest: Pointer; DestSize: Cardinal; out MsgSize: Cardinal;
  out RemoteID: TSteamID; Channel: Integer = 0): Boolean;
function Steam64AcceptP2PSessionWithUser(const RemoteID: TSteamID): Boolean;
function Steam64CloseP2PSessionWithUser(const RemoteID: TSteamID): Boolean;

{ --- XSteamApp-compatible 64-bit-safe Helpers --- }

function Steam64AppLoad(const LibName: AnsiString = ''): Boolean;
procedure Steam64AppUnload;
function Steam64IsAppLoaded: Boolean;
function Steam64AppInit: Integer;
function Steam64AppTriggerAchievements(Count: Integer; Items: Pointer): Integer;
function Steam64AppClearAchievements(Count: Integer; Items: Pointer): Integer;

{ --- cdecl Bridge / Offline Stub Callbacks (matching steamwrap.pas ABI) --- }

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
function Stub_SteamUser_GetAuthSessionTicket(Ticket: Pointer; MaxTicket: Integer;
  CTicket: PInteger): Integer; cdecl;
function Stub_SteamUser_BeginAuthSession(AuthTicket: Pointer; CAuthTicket: Integer;
  SteamID: Int64): TBeginAuthSessionResult; cdecl;
procedure Stub_SteamUser_EndAuthSession(SteamID: Int64); cdecl;
procedure Stub_SteamUser_CancelAuthTicket(AuthTicket: Integer); cdecl;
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

function Stub_SteamMatchmaking_RequestLobbyList: UInt64; cdecl;
function Stub_SteamMatchmaking_CreateLobby(LobbyType: TLobbyType; MaxMembers: Integer): UInt64; cdecl;
function Stub_SteamMatchmaking_JoinLobby(LobbyID: UInt64): UInt64; cdecl;
procedure Stub_SteamMatchmaking_LeaveLobby(LobbyID: UInt64); cdecl;
function Stub_SteamMatchmaking_InviteUserToLobby(LobbyID, InviteeID: UInt64): Boolean; cdecl;
function Stub_SteamMatchmaking_GetNumLobbyMembers(LobbyID: UInt64): Integer; cdecl;
function Stub_SteamMatchmaking_GetLobbyMemberByIndex(LobbyID: UInt64; MemberIdx: Integer): TSteamID; cdecl;
function Stub_SteamMatchmaking_GetLobbyByIndex(LobbyIdx: Integer): TSteamID; cdecl;
function Stub_SteamMatchmaking_GetLobbyData(LobbyID: UInt64; Key: PAnsiChar): PAnsiChar; cdecl;
function Stub_SteamMatchmaking_SetLobbyData(LobbyID: UInt64; Key, Value: PAnsiChar): Boolean; cdecl;
function Stub_SteamMatchmaking_GetLobbyOwner(LobbyID: UInt64): TSteamID; cdecl;
function Stub_SteamMatchmaking_SetLobbyJoinable(LobbyID: UInt64; Joinable: Boolean): Boolean; cdecl;
function Stub_SteamMatchmaking_SetLobbyMemberLimit(LobbyID: UInt64; MaxMembers: Integer): Boolean; cdecl;
function Stub_SteamMatchmaking_GetLobbyMemberLimit(LobbyID: UInt64): Integer; cdecl;

function Stub_SteamNetworking_SendP2PPacket(RemoteID: UInt64; Data: Pointer;
  DataBytes: Cardinal; SendType: Integer; Channel: Integer): Boolean; cdecl;
function Stub_SteamNetworking_IsP2PPacketAvailable(MsgSize: PCardinal; Channel: Integer): Boolean; cdecl;
function Stub_SteamNetworking_ReadP2PPacket(Dest: Pointer; DestSize: Cardinal;
  MsgSize: PCardinal; RemoteID: PSteamUInt64; Channel: Integer): Boolean; cdecl;
function Stub_SteamNetworking_AcceptP2PSessionWithUser(RemoteID: UInt64): Boolean; cdecl;
function Stub_SteamNetworking_CloseP2PSessionWithUser(RemoteID: UInt64): Boolean; cdecl;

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
function Stub_SteamUGC_RequestUGCDetails(ID: UInt64; MaxAgeSeconds: Cardinal): UInt64; cdecl;
function Stub_SteamUGC_CreateItem(ConsumerAppID: Cardinal; FileType: EWorkshopFileType): UInt64; cdecl;
function Stub_SteamUGC_StartItemUpdate(AppID: Cardinal; ID: UInt64): UInt64; cdecl;
function Stub_SteamUGC_SetItemTitle(Handle: UInt64; Title: PAnsiChar): Boolean; cdecl;
function Stub_SteamUGC_SetItemDescription(Handle: UInt64; Description: PAnsiChar): Boolean; cdecl;
function Stub_SteamUGC_SetItemVisibility(Handle: UInt64; Visibility: Integer): Boolean; cdecl;
function Stub_SteamUGC_SetItemTags(Handle: UInt64; Tags: PSteamParamStringArray): Boolean; cdecl;
function Stub_SteamUGC_SetItemContent(Handle: UInt64; Folder: PAnsiChar): Boolean; cdecl;
function Stub_SteamUGC_SetItemPreview(Handle: UInt64; FileName: PAnsiChar): Boolean; cdecl;
function Stub_SteamUGC_SubmitItemUpdate(Handle: UInt64; Note: PAnsiChar): UInt64; cdecl;
function Stub_SteamUGC_GetItemUpdateProgress(Handle: UInt64; var Done, Total: UInt64): Integer; cdecl;
function Stub_SteamUGC_SubscribeItem(ID: UInt64): UInt64; cdecl;
function Stub_SteamUGC_UnsubscribeItem(ID: UInt64): UInt64; cdecl;

function Stub_SteamUtils_ShowGamepadTextInput(InputMode: TGamepadTextInputMode;
  LineInputMode: TGamepadTextInputLineMode; Description: PAnsiChar; CharMax: Integer;
  ExistingText: PAnsiChar): Boolean; cdecl;
function Stub_SteamUtils_GetEnteredGamepadTextLength: Integer; cdecl;
function Stub_SteamUtils_GetEnteredGamepadTextInput(Text: PAnsiChar; CText: Integer): Boolean; cdecl;

function Stub_SteamUser_InitiateGameConnection(AuthBlob: Pointer; MaxAuthBlob: Integer;
  SteamIDGameServer: Int64; IPServer: Integer; PortServer: Word; Secure: Boolean): Integer; cdecl;
procedure Stub_SteamUser_TerminateGameConnection(IPServer: Integer; PortServer: Word); cdecl;
procedure Stub_SteamUser_TrackAppUsageEvent(GameID: Int64; AppUsageEvent: Integer; ExtraInfo: PAnsiChar); cdecl;
procedure Stub_SteamUser_StartVoiceRecording; cdecl;
procedure Stub_SteamUser_StopVoiceRecording; cdecl;
function Stub_SteamUser_GetAvailableVoice(Compressed, CUncompressed: PInteger;
  UncompressedVoiceDesiredSampleRate: Integer): TVoiceResult; cdecl;
function Stub_SteamUser_GetVoice(WantComp: Boolean; DstBuf: Pointer; CDstBufSiz: Integer;
  BWrt: PInteger; WantUncomp: Boolean; UncompDstBuf: Pointer; CUncompDstBufSiz: Integer;
  NUncompBWrt: PInteger; UncompVceDesSmpRat: Integer): TVoiceResult; cdecl;
function Stub_SteamUser_DecompressVoice(Compressed: Pointer; CCompressed: Integer;
  DestBuffer: Pointer; DestBufferSize: Integer; BytesWritten: PInteger;
  DesiredSampleRate: Integer): TVoiceResult; cdecl;
function Stub_SteamUser_GetVoiceOptimalSampleRate: Integer; cdecl;
procedure Stub_SteamUser_AdvertiseGame(SteamIDGameServer: Int64; IPServer: Integer; PortServer: Word); cdecl;
function Stub_SteamUser_RequestEncryptedAppTicket(DataToInclude: Pointer; CDataToInclude: Integer): Int64; cdecl;
function Stub_SteamUser_GetEncryptedAppTicket(Ticket: Pointer; MaxTicket: Integer; CTicket: PInteger): Boolean; cdecl;

function Stub_SteamFriends_GetFriendRelationship(FriendID: Int64): Integer; cdecl;
function Stub_SteamFriends_GetFriendPersonaState(FriendID: Int64): Integer; cdecl;
function Stub_SteamFriends_GetFriendGamePlayed(FriendID: Int64; Info: Pointer): Boolean; cdecl;
function Stub_SteamFriends_GetFriendPersonaNameHistory(FriendID: Int64; PersonaNameNum: Integer): PAnsiChar; cdecl;
function Stub_SteamFriends_GetPlayerNickname(PlayerID: Int64): PAnsiChar; cdecl;

function Stub_SteamUserStats_UpdateAvgRateStat(Name: PAnsiChar; Count: Single; SessionLength: Double): Boolean; cdecl;
function Stub_SteamUserStats_GetAchievementAndUnlockTime(Name: PAnsiChar; var Achieved: Boolean;
  var UnlockTime: Integer): Boolean; cdecl;
function Stub_SteamUserStats_GetAchievementIcon(Name: PAnsiChar): Integer; cdecl;
function Stub_SteamUserStats_GetAchievementDisplayAttribute(Name, Key: PAnsiChar): PAnsiChar; cdecl;
function Stub_SteamUserStats_IndicateAchievementProgress(Name: PAnsiChar;
  CurProgress, MaxProgress: Integer): Boolean; cdecl;
function Stub_SteamUserStats_RequestUserStats(UserID: Int64): Int64; cdecl;
function Stub_SteamUserStats_GetUserStatInt32(UserID: Int64; Name: PAnsiChar; Value: PInteger): Boolean; cdecl;
function Stub_SteamUserStats_GetUserStatFloat(UserID: Int64; Name: PAnsiChar; Value: PSingle): Boolean; cdecl;
function Stub_SteamUserStats_GetUserAchievement(UserID: Int64; Name: PAnsiChar; Achieved: PBoolean): Boolean; cdecl;
function Stub_SteamUserStats_GetUserAchievementAndUnlockTime(UserID: Int64; Name: PAnsiChar;
  Achieved: PBoolean; UnlockTime: PInteger): Boolean; cdecl;
function Stub_SteamUserStats_ResetAllStats(AchievementsToo: Boolean): Boolean; cdecl;
function Stub_SteamUserStats_FindOrCreateLeaderboard(LeaderboardName: PAnsiChar;
  SortMethod: TLeaderboardSortMethod; DisplayType: TLeaderboardDisplayType): Int64; cdecl;
function Stub_SteamUserStats_FindLeaderboard(LeaderboardName: PAnsiChar): Int64; cdecl;
function Stub_SteamUserStats_GetLeaderboardName(Board: Int64): PAnsiChar; cdecl;
function Stub_SteamUserStats_GetLeaderboardEntryCount(Board: Int64): Integer; cdecl;
function Stub_SteamUserStats_GetLeaderboardSortMethod(Board: Int64): TLeaderboardSortMethod; cdecl;
function Stub_SteamUserStats_GetLeaderboardDisplayType(Board: Int64): TLeaderboardDisplayType; cdecl;
function Stub_SteamUserStats_DownloadLeaderboardEntries(Board: Int64; Request: TLeaderboardDataRequest;
  FirstIndex, LastIndex: Integer): Int64; cdecl;
function Stub_SteamUserStats_DownloadLeaderboardEntriesForUsers(Board: Int64;
  var Users: TSteamID; Count: Integer): Int64; cdecl;
function Stub_SteamUserStats_GetDownloadedLeaderboardEntry(Entries: Int64; Index: Integer;
  var Entry; Details: PInteger; Capacity: Integer): Boolean; cdecl;
function Stub_SteamUserStats_UploadLeaderboardScore(Board: Int64; Method: TLeaderboardUploadScoreMethod;
  Score: Integer; Details: PInteger; Count: Integer): Int64; cdecl;
function Stub_SteamUserStats_AttachLeaderboardUGC(Board, UGC: Int64): Int64; cdecl;
function Stub_SteamUserStats_GetNumberOfCurrentPlayers: Int64; cdecl;
function Stub_SteamUserStats_RequestGlobalAchievementPercentages: Int64; cdecl;
function Stub_SteamUserStats_GetMostAchievedAchievementInfo(Name: PAnsiChar; NameBufLen: Integer;
  Percent: PSingle; Achieved: PBoolean): Integer; cdecl;
function Stub_SteamUserStats_GetAchievementAchievedPercent(Name: PAnsiChar; var Percent: Single): Boolean; cdecl;
function Stub_SteamUserStats_RequestGlobalStats(HistoryDays: Integer): Int64; cdecl;
function Stub_SteamUserStats_GetGlobalStatInt64(StatName: PAnsiChar; var Data: Int64): Boolean; cdecl;
function Stub_SteamUserStats_GetGlobalStatDouble(StatName: PAnsiChar; var Data: Double): Boolean; cdecl;
function Stub_SteamUserStats_GetGlobalStatHistoryInt64(StatName: PAnsiChar; var Data: Int64;
  CData: Integer): Integer; cdecl;
function Stub_SteamUserStats_GetGlobalStatHistoryDouble(StatName: PAnsiChar; var Data: Double;
  CData: Integer): Integer; cdecl;

procedure Stub_SteamApps_InstallDLC(AppID: Integer); cdecl;
procedure Stub_SteamApps_UninstallDLC(AppID: Integer); cdecl;
procedure Stub_SteamApps_RequestAppProofOfPurchaseKey(AppID: Integer); cdecl;
function Stub_SteamApps_GetCurrentBetaName(Name: PAnsiChar; NameBufSize: Integer): Boolean; cdecl;
function Stub_SteamApps_MarkContentCorrupt(IsMissingFilesOnly: Boolean): Boolean; cdecl;
function Stub_SteamApps_GetInstalledDepots(AppID: Integer; Depots: PInteger; MaxDepots: Integer): Integer; cdecl;

function Stub_SteamAppList_GetNumInstalledApps: Integer; cdecl;
function Stub_SteamAppList_GetInstalledApps(AppID: PInteger; UnMaxAppIDs: Integer): Integer; cdecl;
function Stub_SteamAppList_GetAppName(NAppID: Integer; Name: PAnsiChar; NameMax: Integer): Integer; cdecl;
function Stub_SteamAppList_GetAppInstallDir(NAppID: Integer; Directory: PAnsiChar; NameMax: Integer): Integer; cdecl;
function Stub_SteamAppList_GetAppBuildId(NAppID: Integer): Integer; cdecl;

implementation

type
  { Flat C API function signatures exported by Valve's steam_api64.dll (steam_api_flat.h) }

  { ISteamUtils }
  TFn_Utils_GetUInt32 = function(Self: Pointer): Cardinal; cdecl;
  TFn_Utils_GetInt32 = function(Self: Pointer): Integer; cdecl;
  TFn_Utils_GetStr = function(Self: Pointer): PAnsiChar; cdecl;
  TFn_Utils_GetByte = function(Self: Pointer): Byte; cdecl;
  TFn_Utils_GetBool = function(Self: Pointer): ByteBool; cdecl;
  TFn_Utils_GetImageSize = function(Self: Pointer; Image: Integer; Width, Height: PSteamCardinal): ByteBool; cdecl;
  TFn_Utils_GetImageRGBA = function(Self: Pointer; Image: Integer; Dest: Pointer; DestSize: Integer): ByteBool; cdecl;
  TFn_Utils_SetOverlayPos = procedure(Self: Pointer; Pos: Integer); cdecl;
  TFn_Utils_IsAPICallCompleted = function(Self: Pointer; CallHandle: UInt64; Failed: PSteamByteBool): ByteBool; cdecl;
  TFn_Utils_GetAPICallFailureReason = function(Self: Pointer; CallHandle: UInt64): Integer; cdecl;
  TFn_Utils_GetAPICallResult = function(Self: Pointer; CallHandle: UInt64; Callback: Pointer;
    CallbackSize, CallbackExpected: Integer; Failed: PSteamByteBool): ByteBool; cdecl;
  TFn_Utils_SetWarningHook = procedure(Self: Pointer; Fn: Pointer); cdecl;

  { ISteamUser }
  TFn_User_GetHSteamUser = function(Self: Pointer): Integer; cdecl;
  TFn_User_BLoggedOn = function(Self: Pointer): ByteBool; cdecl;
  TFn_User_GetSteamID = function(Self: Pointer): UInt64; cdecl;
  TFn_User_GetUserDataFolder = function(Self: Pointer; Buffer: PAnsiChar; CBuffer: Integer): ByteBool; cdecl;
  { 5th arg (pSteamNetworkingIdentity = nil) is ignored by SDK < 1.57 and required by SDK >= 1.57;
    passing nil in cdecl / Microsoft x64 ABI is safe across all SDK versions. }
  TFn_User_GetAuthSessionTicket = function(Self: Pointer; Ticket: Pointer; MaxTicket: Integer;
    CTicket: PInteger; IdentityRemote: Pointer): Cardinal; cdecl;
  TFn_User_BeginAuthSession = function(Self: Pointer; AuthTicket: Pointer; CAuthTicket: Integer;
    SteamID: UInt64): Integer; cdecl;
  TFn_User_EndAuthSession = procedure(Self: Pointer; SteamID: UInt64); cdecl;
  TFn_User_CancelAuthTicket = procedure(Self: Pointer; AuthTicket: Cardinal); cdecl;
  TFn_User_UserHasLicenseForApp = function(Self: Pointer; SteamID: UInt64; AppID: Cardinal): Integer; cdecl;
  TFn_User_BIsBehindNAT = function(Self: Pointer): ByteBool; cdecl;
  TFn_User_GetGameBadgeLevel = function(Self: Pointer; Series: Integer; Foil: ByteBool): Integer; cdecl;
  TFn_User_GetPlayerSteamLevel = function(Self: Pointer): Integer; cdecl;

  { ISteamApps }
  TFn_Apps_Bool = function(Self: Pointer): ByteBool; cdecl;
  TFn_Apps_Str = function(Self: Pointer): PAnsiChar; cdecl;
  TFn_Apps_BoolByApp = function(Self: Pointer; AppID: Cardinal): ByteBool; cdecl;
  TFn_Apps_UInt32ByApp = function(Self: Pointer; AppID: Cardinal): Cardinal; cdecl;
  TFn_Apps_GetDLCCount = function(Self: Pointer): Integer; cdecl;
  TFn_Apps_BGetDLCDataByIndex = function(Self: Pointer; IDLC: Integer; AppID: PSteamCardinal;
    Available: PSteamByteBool; Name: PAnsiChar; NameBufSize: Integer): ByteBool; cdecl;
  TFn_Apps_GetAppInstallDir = function(Self: Pointer; AppID: Cardinal; Folder: PAnsiChar;
    FolderBufSize: Cardinal): Cardinal; cdecl;
  TFn_Apps_GetAppOwner = function(Self: Pointer): UInt64; cdecl;
  TFn_Apps_GetLaunchQueryParam = function(Self: Pointer; Key: PAnsiChar): PAnsiChar; cdecl;

  { ISteamFriends }
  TFn_Friends_GetPersonaName = function(Self: Pointer): PAnsiChar; cdecl;
  TFn_Friends_SetPersonaName = function(Self: Pointer; Name: PAnsiChar): UInt64; cdecl;
  TFn_Friends_GetPersonaState = function(Self: Pointer): Integer; cdecl;
  TFn_Friends_GetFriendCount = function(Self: Pointer; FriendFlags: Integer): Integer; cdecl;
  TFn_Friends_GetFriendByIndex = function(Self: Pointer; FriendIdx, FriendFlags: Integer): UInt64; cdecl;
  TFn_Friends_GetFriendPersonaName = function(Self: Pointer; FriendID: UInt64): PAnsiChar; cdecl;
  TFn_Friends_HasFriend = function(Self: Pointer; FriendID: UInt64; FriendFlags: Integer): ByteBool; cdecl;

  { ISteamMatchmaking }
  TFn_MM_RequestLobbyList = function(Self: Pointer): UInt64; cdecl;
  TFn_MM_CreateLobby = function(Self: Pointer; LobbyType, MaxMembers: Integer): UInt64; cdecl;
  TFn_MM_JoinLobby = function(Self: Pointer; LobbyID: UInt64): UInt64; cdecl;
  TFn_MM_LeaveLobby = procedure(Self: Pointer; LobbyID: UInt64); cdecl;
  TFn_MM_InviteUserToLobby = function(Self: Pointer; LobbyID, InviteeID: UInt64): ByteBool; cdecl;
  TFn_MM_GetNumLobbyMembers = function(Self: Pointer; LobbyID: UInt64): Integer; cdecl;
  TFn_MM_GetLobbyMemberByIndex = function(Self: Pointer; LobbyID: UInt64; MemberIdx: Integer): UInt64; cdecl;
  TFn_MM_GetLobbyByIndex = function(Self: Pointer; LobbyIdx: Integer): UInt64; cdecl;
  TFn_MM_GetLobbyData = function(Self: Pointer; LobbyID: UInt64; Key: PAnsiChar): PAnsiChar; cdecl;
  TFn_MM_SetLobbyData = function(Self: Pointer; LobbyID: UInt64; Key, Value: PAnsiChar): ByteBool; cdecl;
  TFn_MM_GetLobbyOwner = function(Self: Pointer; LobbyID: UInt64): UInt64; cdecl;
  TFn_MM_SetLobbyJoinable = function(Self: Pointer; LobbyID: UInt64; Joinable: ByteBool): ByteBool; cdecl;
  TFn_MM_SetLobbyMemberLimit = function(Self: Pointer; LobbyID: UInt64; MaxMembers: Integer): ByteBool; cdecl;
  TFn_MM_GetLobbyMemberLimit = function(Self: Pointer; LobbyID: UInt64): Integer; cdecl;

  { ISteamNetworking }
  TFn_Net_SendP2PPacket = function(Self: Pointer; RemoteID: UInt64; Data: Pointer;
    DataBytes: Cardinal; SendType, Channel: Integer): ByteBool; cdecl;
  TFn_Net_IsP2PPacketAvailable = function(Self: Pointer; MsgSize: PSteamCardinal;
    Channel: Integer): ByteBool; cdecl;
  TFn_Net_ReadP2PPacket = function(Self: Pointer; Dest: Pointer; DestSize: Cardinal;
    MsgSize: PSteamCardinal; RemoteID: PSteamUInt64; Channel: Integer): ByteBool; cdecl;
  TFn_Net_AcceptP2PSession = function(Self: Pointer; RemoteID: UInt64): ByteBool; cdecl;
  TFn_Net_CloseP2PSession = function(Self: Pointer; RemoteID: UInt64): ByteBool; cdecl;

  { ISteamUserStats }
  TFn_Stats_Bool = function(Self: Pointer): ByteBool; cdecl;
  TFn_Stats_GetInt32 = function(Self: Pointer; Name: PAnsiChar; Data: PInteger): ByteBool; cdecl;
  TFn_Stats_GetFloat = function(Self: Pointer; Name: PAnsiChar; Data: PSingle): ByteBool; cdecl;
  TFn_Stats_SetInt32 = function(Self: Pointer; Name: PAnsiChar; Value: Integer): ByteBool; cdecl;
  TFn_Stats_SetFloat = function(Self: Pointer; Name: PAnsiChar; Value: Single): ByteBool; cdecl;
  TFn_Stats_GetAch = function(Self: Pointer; Name: PAnsiChar; Achieved: PSteamByteBool): ByteBool; cdecl;
  TFn_Stats_ByName = function(Self: Pointer; Name: PAnsiChar): ByteBool; cdecl;
  TFn_Stats_GetNumAch = function(Self: Pointer): Cardinal; cdecl;
  TFn_Stats_GetAchName = function(Self: Pointer; AchIdx: Cardinal): PAnsiChar; cdecl;

  { ISteamUGC (SDK 1.60+ added bIncludeLocallyDisabled; passing False in the
    trailing register is ignored by older SDKs and required by v020/v021) }
  TFn_UGC_GetNumSubscribed = function(Self: Pointer; IncludeLocallyDisabled: ByteBool): Cardinal; cdecl;
  TFn_UGC_GetSubscribed = function(Self: Pointer; Items: Pointer; MaxEntries: Cardinal;
    IncludeLocallyDisabled: ByteBool): Cardinal; cdecl;
  TFn_UGC_GetItemState = function(Self: Pointer; ItemID: UInt64): Cardinal; cdecl;
  TFn_UGC_GetItemInstallInfo = function(Self: Pointer; ItemID: UInt64; SizeOnDisk: PSteamUInt64;
    Folder: PAnsiChar; FolderSize: Cardinal; TimeStamp: PSteamCardinal): ByteBool; cdecl;
  TFn_UGC_RequestUGCDetails = function(Self: Pointer; ItemID: UInt64; MaxAgeSeconds: Cardinal): UInt64; cdecl;
  TFn_UGC_SubscribeItem = function(Self: Pointer; ItemID: UInt64): UInt64; cdecl;
  TFn_UGC_UnsubscribeItem = function(Self: Pointer; ItemID: UInt64): UInt64; cdecl;
  TFn_UGC_GetItemUpdateProgress = function(Self: Pointer; Handle: UInt64;
    BytesProcessed, BytesTotal: PSteamUInt64): Integer; cdecl;
  TFn_Friends_GetFriendInt = function(Self: Pointer; FriendID: UInt64): Integer; cdecl;
  TFn_Friends_GetPlayerNickname = function(Self: Pointer; PlayerID: UInt64): PAnsiChar; cdecl;
  TFn_Stats_IndicateProgress = function(Self: Pointer; Name: PAnsiChar;
    CurProgress, MaxProgress: Cardinal): ByteBool; cdecl;
  TFn_Stats_GetAchAttr = function(Self: Pointer; Name, Key: PAnsiChar): PAnsiChar; cdecl;
  TFn_Stats_GetAchIcon = function(Self: Pointer; Name: PAnsiChar): Integer; cdecl;

var
  gConfig: TSteamStubConfig;
  gStatus: TSteamStubStatus;
  gStartTickMs: Int64 = 0;
  gExplicitShutdown: Boolean = False;

  { Native 64-bit module handles (THandle is 64-bit on x86_64-win64) }
  gSteamApi64Handle: THandle = 0;
  gSteamWrap64Handle: THandle = 0;
  gSteamApp64Handle: THandle = 0;

  { Core dynamic entry points for steam_api64.dll }
  pSteamAPI_Init: TSteamAPI_InitProc = nil;
  pSteamAPI_Shutdown: TSteamAPI_ShutdownProc = nil;
  pSteamAPI_IsSteamRunning: TSteamAPI_IsSteamRunningProc = nil;
  pSteamAPI_RestartAppIfNecessary: TSteamAPI_RestartAppIfNecessaryProc = nil;
  pSteamAPI_RunCallbacks: TSteamAPI_RunCallbacksProc = nil;
  pSteamAPI_GetHSteamUser: TSteamAPI_GetHSteamUserProc = nil;
  pSteamAPI_GetHSteamPipe: TSteamAPI_GetHSteamPipeProc = nil;
  pSteamInternal_CreateInterface: TSteamInternal_CreateInterfaceProc = nil;
  pSteamInternal_FindOrCreateUserInterface: TSteamInternal_FindOrCreateUserInterfaceProc = nil;

  { Cached interface pointers obtained from steam_api64.dll }
  gISteamClient: Pointer = nil;
  gISteamUser: Pointer = nil;
  gISteamFriends: Pointer = nil;
  gISteamMatchmaking: Pointer = nil;
  gISteamNetworking: Pointer = nil;
  gISteamUtils: Pointer = nil;
  gISteamApps: Pointer = nil;
  gISteamUserStats: Pointer = nil;
  gISteamUGC: Pointer = nil;

  { Flat C API entry points: ISteamUtils }
  pUtils_GetSecondsSinceAppActive: TFn_Utils_GetUInt32 = nil;
  pUtils_GetSecondsSinceComputerActive: TFn_Utils_GetUInt32 = nil;
  pUtils_GetConnectedUniverse: TFn_Utils_GetInt32 = nil;
  pUtils_GetServerRealTime: TFn_Utils_GetUInt32 = nil;
  pUtils_GetIPCountry: TFn_Utils_GetStr = nil;
  pUtils_GetImageSize: TFn_Utils_GetImageSize = nil;
  pUtils_GetImageRGBA: TFn_Utils_GetImageRGBA = nil;
  pUtils_GetCurrentBatteryPower: TFn_Utils_GetByte = nil;
  pUtils_GetAppID: TFn_Utils_GetUInt32 = nil;
  pUtils_SetOverlayNotificationPosition: TFn_Utils_SetOverlayPos = nil;
  pUtils_IsAPICallCompleted: TFn_Utils_IsAPICallCompleted = nil;
  pUtils_GetAPICallFailureReason: TFn_Utils_GetAPICallFailureReason = nil;
  pUtils_GetAPICallResult: TFn_Utils_GetAPICallResult = nil;
  pUtils_GetIPCCallCount: TFn_Utils_GetUInt32 = nil;
  pUtils_SetWarningMessageHook: TFn_Utils_SetWarningHook = nil;
  pUtils_IsOverlayEnabled: TFn_Utils_GetBool = nil;
  pUtils_BOverlayNeedsPresent: TFn_Utils_GetBool = nil;
  pUtils_GetSteamUILanguage: TFn_Utils_GetStr = nil;
  pUtils_IsSteamRunningInVR: TFn_Utils_GetBool = nil;

  { Flat C API entry points: ISteamUser }
  pUser_GetHSteamUser: TFn_User_GetHSteamUser = nil;
  pUser_BLoggedOn: TFn_User_BLoggedOn = nil;
  pUser_GetSteamID: TFn_User_GetSteamID = nil;
  pUser_GetUserDataFolder: TFn_User_GetUserDataFolder = nil;
  pUser_GetAuthSessionTicket: TFn_User_GetAuthSessionTicket = nil;
  pUser_BeginAuthSession: TFn_User_BeginAuthSession = nil;
  pUser_EndAuthSession: TFn_User_EndAuthSession = nil;
  pUser_CancelAuthTicket: TFn_User_CancelAuthTicket = nil;
  pUser_UserHasLicenseForApp: TFn_User_UserHasLicenseForApp = nil;
  pUser_BIsBehindNAT: TFn_User_BIsBehindNAT = nil;
  pUser_GetGameBadgeLevel: TFn_User_GetGameBadgeLevel = nil;
  pUser_GetPlayerSteamLevel: TFn_User_GetPlayerSteamLevel = nil;

  { Flat C API entry points: ISteamApps }
  pApps_BIsSubscribed: TFn_Apps_Bool = nil;
  pApps_BIsLowViolence: TFn_Apps_Bool = nil;
  pApps_BIsCybercafe: TFn_Apps_Bool = nil;
  pApps_BIsVACBanned: TFn_Apps_Bool = nil;
  pApps_GetCurrentGameLanguage: TFn_Apps_Str = nil;
  pApps_GetAvailableGameLanguages: TFn_Apps_Str = nil;
  pApps_BIsSubscribedApp: TFn_Apps_BoolByApp = nil;
  pApps_BIsDlcInstalled: TFn_Apps_BoolByApp = nil;
  pApps_GetEarliestPurchaseUnixTime: TFn_Apps_UInt32ByApp = nil;
  pApps_BIsSubscribedFromFreeWeekend: TFn_Apps_Bool = nil;
  pApps_GetDLCCount: TFn_Apps_GetDLCCount = nil;
  pApps_BGetDLCDataByIndex: TFn_Apps_BGetDLCDataByIndex = nil;
  pApps_GetAppInstallDir: TFn_Apps_GetAppInstallDir = nil;
  pApps_BIsAppInstalled: TFn_Apps_BoolByApp = nil;
  pApps_GetAppOwner: TFn_Apps_GetAppOwner = nil;
  pApps_GetLaunchQueryParam: TFn_Apps_GetLaunchQueryParam = nil;

  { Flat C API entry points: ISteamFriends }
  pFriends_GetPersonaName: TFn_Friends_GetPersonaName = nil;
  pFriends_SetPersonaName: TFn_Friends_SetPersonaName = nil;
  pFriends_GetPersonaState: TFn_Friends_GetPersonaState = nil;
  pFriends_GetFriendCount: TFn_Friends_GetFriendCount = nil;
  pFriends_GetFriendByIndex: TFn_Friends_GetFriendByIndex = nil;
  pFriends_GetFriendPersonaName: TFn_Friends_GetFriendPersonaName = nil;
  pFriends_HasFriend: TFn_Friends_HasFriend = nil;

  { Flat C API entry points: ISteamMatchmaking }
  pMM_RequestLobbyList: TFn_MM_RequestLobbyList = nil;
  pMM_CreateLobby: TFn_MM_CreateLobby = nil;
  pMM_JoinLobby: TFn_MM_JoinLobby = nil;
  pMM_LeaveLobby: TFn_MM_LeaveLobby = nil;
  pMM_InviteUserToLobby: TFn_MM_InviteUserToLobby = nil;
  pMM_GetNumLobbyMembers: TFn_MM_GetNumLobbyMembers = nil;
  pMM_GetLobbyMemberByIndex: TFn_MM_GetLobbyMemberByIndex = nil;
  pMM_GetLobbyByIndex: TFn_MM_GetLobbyByIndex = nil;
  pMM_GetLobbyData: TFn_MM_GetLobbyData = nil;
  pMM_SetLobbyData: TFn_MM_SetLobbyData = nil;
  pMM_GetLobbyOwner: TFn_MM_GetLobbyOwner = nil;
  pMM_SetLobbyJoinable: TFn_MM_SetLobbyJoinable = nil;
  pMM_SetLobbyMemberLimit: TFn_MM_SetLobbyMemberLimit = nil;
  pMM_GetLobbyMemberLimit: TFn_MM_GetLobbyMemberLimit = nil;

  { Flat C API entry points: ISteamNetworking }
  pNet_SendP2PPacket: TFn_Net_SendP2PPacket = nil;
  pNet_IsP2PPacketAvailable: TFn_Net_IsP2PPacketAvailable = nil;
  pNet_ReadP2PPacket: TFn_Net_ReadP2PPacket = nil;
  pNet_AcceptP2PSessionWithUser: TFn_Net_AcceptP2PSession = nil;
  pNet_CloseP2PSessionWithUser: TFn_Net_CloseP2PSession = nil;

  { Flat C API entry points: ISteamUserStats }
  pStats_RequestCurrentStats: TFn_Stats_Bool = nil;
  pStats_GetStatInt32: TFn_Stats_GetInt32 = nil;
  pStats_GetStatFloat: TFn_Stats_GetFloat = nil;
  pStats_SetStatInt32: TFn_Stats_SetInt32 = nil;
  pStats_SetStatFloat: TFn_Stats_SetFloat = nil;
  pStats_GetAchievement: TFn_Stats_GetAch = nil;
  pStats_SetAchievement: TFn_Stats_ByName = nil;
  pStats_ClearAchievement: TFn_Stats_ByName = nil;
  pStats_StoreStats: TFn_Stats_Bool = nil;
  pStats_GetNumAchievements: TFn_Stats_GetNumAch = nil;
  pStats_GetAchievementName: TFn_Stats_GetAchName = nil;

  { Flat C API entry points: ISteamUGC }
  pUGC_GetNumSubscribedItems: TFn_UGC_GetNumSubscribed = nil;
  pUGC_GetSubscribedItems: TFn_UGC_GetSubscribed = nil;
  pUGC_GetItemState: TFn_UGC_GetItemState = nil;
  pUGC_GetItemInstallInfo: TFn_UGC_GetItemInstallInfo = nil;
  pUGC_RequestUGCDetails: TFn_UGC_RequestUGCDetails = nil;
  pUGC_SubscribeItem: TFn_UGC_SubscribeItem = nil;
  pUGC_UnsubscribeItem: TFn_UGC_UnsubscribeItem = nil;
  pUGC_GetItemUpdateProgress: TFn_UGC_GetItemUpdateProgress = nil;
  pFriends_GetFriendRelationship: TFn_Friends_GetFriendInt = nil;
  pFriends_GetFriendPersonaState: TFn_Friends_GetFriendInt = nil;
  pFriends_GetPlayerNickname: TFn_Friends_GetPlayerNickname = nil;
  pStats_IndicateAchievementProgress: TFn_Stats_IndicateProgress = nil;
  pStats_GetAchievementDisplayAttribute: TFn_Stats_GetAchAttr = nil;
  pStats_GetAchievementIcon: TFn_Stats_GetAchIcon = nil;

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

function GetMonoTickMs: Int64;
begin
  {$IFDEF FPC}
  Result := Int64(GetTickCount64);
  {$ELSE}
  Result := Int64(GetTickCount);
  {$ENDIF}
end;

function MakeSteamID(AccountID, Instance: Cardinal; AccountType: TAccountType;
  Universe: TUniverse): TSteamID;
begin
  Result.Account := Integer(AccountID);
  Result.InstanceLow := SmallInt(Word(Instance and $FFFF));
  Result.InstanceAndType := Byte((Cardinal(Ord(AccountType) and $0F) shl 4) or ((Instance shr 16) and $0F));
  Result.Universe := Byte(Ord(Universe));
end;

function SteamIDToUInt64(const ID: TSteamID): UInt64;
begin
  Result := 0;
  Move(ID, Result, SizeOf(Result));
end;

function UInt64ToSteamID(RawID: UInt64): TSteamID;
begin
  FillChar(Result, SizeOf(Result), 0);
  Move(RawID, Result, SizeOf(Result));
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

  { Check win64\ side-by-side directory and next to the executable first }
  if ExtractFilePath(FileName) = '' then
  begin
    ExeDir := GetExeDirectory;
    if ExeDir <> '' then
    begin
      Candidate := ExeDir + 'win64\' + FileName;
      if FileExists(Candidate) then
      begin
        Result := Candidate;
        Exit;
      end;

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

    if SetFilePointer(hFile, PeOffset, nil, FILE_BEGIN) = DWORD(-1) then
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
  pSteamInternal_CreateInterface := nil;
  pSteamInternal_FindOrCreateUserInterface := nil;

  gISteamClient := nil;
  gISteamUser := nil;
  gISteamFriends := nil;
  gISteamMatchmaking := nil;
  gISteamNetworking := nil;
  gISteamUtils := nil;
  gISteamApps := nil;
  gISteamUserStats := nil;
  gISteamUGC := nil;

  pUtils_GetSecondsSinceAppActive := nil;
  pUtils_GetSecondsSinceComputerActive := nil;
  pUtils_GetConnectedUniverse := nil;
  pUtils_GetServerRealTime := nil;
  pUtils_GetIPCountry := nil;
  pUtils_GetImageSize := nil;
  pUtils_GetImageRGBA := nil;
  pUtils_GetCurrentBatteryPower := nil;
  pUtils_GetAppID := nil;
  pUtils_SetOverlayNotificationPosition := nil;
  pUtils_IsAPICallCompleted := nil;
  pUtils_GetAPICallFailureReason := nil;
  pUtils_GetAPICallResult := nil;
  pUtils_GetIPCCallCount := nil;
  pUtils_SetWarningMessageHook := nil;
  pUtils_IsOverlayEnabled := nil;
  pUtils_BOverlayNeedsPresent := nil;
  pUtils_GetSteamUILanguage := nil;
  pUtils_IsSteamRunningInVR := nil;

  pUser_GetHSteamUser := nil;
  pUser_BLoggedOn := nil;
  pUser_GetSteamID := nil;
  pUser_GetUserDataFolder := nil;
  pUser_GetAuthSessionTicket := nil;
  pUser_BeginAuthSession := nil;
  pUser_EndAuthSession := nil;
  pUser_CancelAuthTicket := nil;
  pUser_UserHasLicenseForApp := nil;
  pUser_BIsBehindNAT := nil;
  pUser_GetGameBadgeLevel := nil;
  pUser_GetPlayerSteamLevel := nil;

  pApps_BIsSubscribed := nil;
  pApps_BIsLowViolence := nil;
  pApps_BIsCybercafe := nil;
  pApps_BIsVACBanned := nil;
  pApps_GetCurrentGameLanguage := nil;
  pApps_GetAvailableGameLanguages := nil;
  pApps_BIsSubscribedApp := nil;
  pApps_BIsDlcInstalled := nil;
  pApps_GetEarliestPurchaseUnixTime := nil;
  pApps_BIsSubscribedFromFreeWeekend := nil;
  pApps_GetDLCCount := nil;
  pApps_BGetDLCDataByIndex := nil;
  pApps_GetAppInstallDir := nil;
  pApps_BIsAppInstalled := nil;
  pApps_GetAppOwner := nil;
  pApps_GetLaunchQueryParam := nil;

  pFriends_GetPersonaName := nil;
  pFriends_SetPersonaName := nil;
  pFriends_GetPersonaState := nil;
  pFriends_GetFriendCount := nil;
  pFriends_GetFriendByIndex := nil;
  pFriends_GetFriendPersonaName := nil;
  pFriends_HasFriend := nil;

  pMM_RequestLobbyList := nil;
  pMM_CreateLobby := nil;
  pMM_JoinLobby := nil;
  pMM_LeaveLobby := nil;
  pMM_InviteUserToLobby := nil;
  pMM_GetNumLobbyMembers := nil;
  pMM_GetLobbyMemberByIndex := nil;
  pMM_GetLobbyByIndex := nil;
  pMM_GetLobbyData := nil;
  pMM_SetLobbyData := nil;
  pMM_GetLobbyOwner := nil;
  pMM_SetLobbyJoinable := nil;
  pMM_SetLobbyMemberLimit := nil;
  pMM_GetLobbyMemberLimit := nil;

  pNet_SendP2PPacket := nil;
  pNet_IsP2PPacketAvailable := nil;
  pNet_ReadP2PPacket := nil;
  pNet_AcceptP2PSessionWithUser := nil;
  pNet_CloseP2PSessionWithUser := nil;

  pStats_RequestCurrentStats := nil;
  pStats_GetStatInt32 := nil;
  pStats_GetStatFloat := nil;
  pStats_SetStatInt32 := nil;
  pStats_SetStatFloat := nil;
  pStats_GetAchievement := nil;
  pStats_SetAchievement := nil;
  pStats_ClearAchievement := nil;
  pStats_StoreStats := nil;
  pStats_GetNumAchievements := nil;
  pStats_GetAchievementName := nil;

  pUGC_GetNumSubscribedItems := nil;
  pUGC_GetSubscribedItems := nil;
  pUGC_GetItemState := nil;
  pUGC_GetItemInstallInfo := nil;
  pUGC_RequestUGCDetails := nil;
  pUGC_SubscribeItem := nil;
  pUGC_UnsubscribeItem := nil;
  pUGC_GetItemUpdateProgress := nil;
  pFriends_GetFriendRelationship := nil;
  pFriends_GetFriendPersonaState := nil;
  pFriends_GetPlayerNickname := nil;
  pStats_IndicateAchievementProgress := nil;
  pStats_GetAchievementDisplayAttribute := nil;
  pStats_GetAchievementIcon := nil;

  pWrap64_Init := nil;
  pWrap64_Shutdown := nil;
  pWrap64_IsRunning := nil;
  pWrap64_RestartApp := nil;
  pWrap64_RunCallbacks := nil;
end;

{ Ensure SteamAppId / SteamGameId are populated in process environment (RAM-only, zero disk I/O)
  when initializing steam_api64.dll so Cossacks 3 AppID 333420 is known to Valve's runtime. }
procedure EnsureAppIdEnvironment(AppID: Cardinal);
var
  EnvBuf: array[0..63] of AnsiChar;
  AppIdStr: AnsiString;
begin
  if AppID = 0 then
    AppID := COSSACKS3_STEAM_APP_ID;
  AppIdStr := AnsiString(IntToStr(AppID));
  if GetEnvironmentVariableA('SteamAppId', EnvBuf, SizeOf(EnvBuf)) = 0 then
    SetEnvironmentVariableA('SteamAppId', PAnsiChar(AppIdStr));
  if GetEnvironmentVariableA('SteamGameId', EnvBuf, SizeOf(EnvBuf)) = 0 then
    SetEnvironmentVariableA('SteamGameId', PAnsiChar(AppIdStr));
end;

function QueryInterfaceByExports(ModHandle: THandle; const ExportNames: array of PAnsiChar): Pointer;
var
  I: Integer;
  Getter: TSteamAPI_InterfaceGetterProc;
begin
  Result := nil;
  if ModHandle = 0 then
    Exit;
  for I := Low(ExportNames) to High(ExportNames) do
  begin
    @Getter := GetProcAddress(ModHandle, ExportNames[I]);
    if Assigned(Getter) then
    begin
      try
        Result := Getter();
      except
        Result := nil;
      end;
      if Result <> nil then
        Exit;
    end;
  end;
end;

function QueryUserInterfaceByVersion(HUser: Integer; const Versions: array of PAnsiChar): Pointer;
var
  I: Integer;
begin
  Result := nil;
  if (HUser = 0) or (not Assigned(pSteamInternal_FindOrCreateUserInterface)) then
    Exit;
  for I := Low(Versions) to High(Versions) do
  begin
    try
      Result := pSteamInternal_FindOrCreateUserInterface(HUser, Versions[I]);
    except
      Result := nil;
    end;
    if Result <> nil then
      Exit;
  end;
end;

function QueryGlobalInterfaceByVersion(const Versions: array of PAnsiChar): Pointer;
var
  I: Integer;
begin
  Result := nil;
  if not Assigned(pSteamInternal_CreateInterface) then
    Exit;
  for I := Low(Versions) to High(Versions) do
  begin
    try
      Result := pSteamInternal_CreateInterface(Versions[I]);
    except
      Result := nil;
    end;
    if Result <> nil then
      Exit;
  end;
end;

procedure ResolveSteamApi64InterfacesAndFlatProcs(ModHandle: THandle);
var
  HUser: Integer;
begin
  if ModHandle = 0 then
    Exit;

  HUser := 0;
  if Assigned(pSteamAPI_GetHSteamUser) then
  begin
    try
      HUser := pSteamAPI_GetHSteamUser();
    except
      HUser := 0;
    end;
  end;

  { 1. Resolve Steamworks interface pointers (works across SDK 1.37 .. 1.65+) }
  gISteamClient := QueryInterfaceByExports(ModHandle, [
    'SteamClient'
  ]);
  if gISteamClient = nil then
    gISteamClient := QueryGlobalInterfaceByVersion([
      'SteamClient023', 'SteamClient022', 'SteamClient021', 'SteamClient020',
      'SteamClient019', 'SteamClient018', 'SteamClient017'
    ]);

  gISteamUser := QueryInterfaceByExports(ModHandle, [
    'SteamAPI_SteamUser_v023', 'SteamAPI_SteamUser_v021', 'SteamAPI_SteamUser_v020',
    'SteamAPI_SteamUser_v019', 'SteamAPI_SteamUser_v018', 'SteamUser'
  ]);
  if gISteamUser = nil then
    gISteamUser := QueryUserInterfaceByVersion(HUser, [
      'SteamUser023', 'SteamUser021', 'SteamUser020', 'SteamUser019', 'SteamUser018'
    ]);

  gISteamFriends := QueryInterfaceByExports(ModHandle, [
    'SteamAPI_SteamFriends_v018', 'SteamAPI_SteamFriends_v017', 'SteamAPI_SteamFriends_v015',
    'SteamFriends'
  ]);
  if gISteamFriends = nil then
    gISteamFriends := QueryUserInterfaceByVersion(HUser, [
      'SteamFriends018', 'SteamFriends017', 'SteamFriends015'
    ]);

  gISteamMatchmaking := QueryInterfaceByExports(ModHandle, [
    'SteamAPI_SteamMatchmaking_v009', 'SteamMatchmaking'
  ]);
  if gISteamMatchmaking = nil then
    gISteamMatchmaking := QueryUserInterfaceByVersion(HUser, [
      'SteamMatchMaking009'
    ]);

  gISteamNetworking := QueryInterfaceByExports(ModHandle, [
    'SteamAPI_SteamNetworking_v006', 'SteamAPI_SteamNetworking_v005', 'SteamNetworking'
  ]);
  if gISteamNetworking = nil then
    gISteamNetworking := QueryUserInterfaceByVersion(HUser, [
      'SteamNetworking006', 'SteamNetworking005'
    ]);

  gISteamUtils := QueryInterfaceByExports(ModHandle, [
    'SteamAPI_SteamUtils_v011', 'SteamAPI_SteamUtils_v010', 'SteamAPI_SteamUtils_v009',
    'SteamAPI_SteamUtils_v008', 'SteamAPI_SteamUtils_v007', 'SteamUtils'
  ]);
  if gISteamUtils = nil then
    gISteamUtils := QueryUserInterfaceByVersion(HUser, [
      'SteamUtils011', 'SteamUtils010', 'SteamUtils009', 'SteamUtils008', 'SteamUtils007'
    ]);

  gISteamApps := QueryInterfaceByExports(ModHandle, [
    'SteamAPI_SteamApps_v009', 'SteamAPI_SteamApps_v008', 'SteamAPI_SteamApps_v007', 'SteamApps'
  ]);
  if gISteamApps = nil then
    gISteamApps := QueryUserInterfaceByVersion(HUser, [
      'STEAMAPPS_INTERFACE_VERSION009', 'STEAMAPPS_INTERFACE_VERSION008',
      'STEAMAPPS_INTERFACE_VERSION007'
    ]);

  gISteamUserStats := QueryInterfaceByExports(ModHandle, [
    'SteamAPI_SteamUserStats_v013', 'SteamAPI_SteamUserStats_v012',
    'SteamAPI_SteamUserStats_v011', 'SteamUserStats'
  ]);
  if gISteamUserStats = nil then
    gISteamUserStats := QueryUserInterfaceByVersion(HUser, [
      'STEAMUSERSTATS_INTERFACE_VERSION013', 'STEAMUSERSTATS_INTERFACE_VERSION012',
      'STEAMUSERSTATS_INTERFACE_VERSION011'
    ]);

  gISteamUGC := QueryInterfaceByExports(ModHandle, [
    'SteamAPI_SteamUGC_v021', 'SteamAPI_SteamUGC_v020', 'SteamAPI_SteamUGC_v018',
    'SteamAPI_SteamUGC_v016', 'SteamAPI_SteamUGC_v015', 'SteamAPI_SteamUGC_v014',
    'SteamAPI_SteamUGC_v012', 'SteamAPI_SteamUGC_v010', 'SteamAPI_SteamUGC_v009', 'SteamUGC'
  ]);
  if gISteamUGC = nil then
    gISteamUGC := QueryUserInterfaceByVersion(HUser, [
      'STEAMUGC_INTERFACE_VERSION021', 'STEAMUGC_INTERFACE_VERSION020',
      'STEAMUGC_INTERFACE_VERSION018', 'STEAMUGC_INTERFACE_VERSION016',
      'STEAMUGC_INTERFACE_VERSION015', 'STEAMUGC_INTERFACE_VERSION014',
      'STEAMUGC_INTERFACE_VERSION012', 'STEAMUGC_INTERFACE_VERSION010',
      'STEAMUGC_INTERFACE_VERSION009'
    ]);

  { 2. Resolve flat C API entry points (steam_api_flat.h) }

  { ISteamUtils }
  @pUtils_GetSecondsSinceAppActive := GetProcAddress(ModHandle, 'SteamAPI_ISteamUtils_GetSecondsSinceAppActive');
  @pUtils_GetSecondsSinceComputerActive := GetProcAddress(ModHandle, 'SteamAPI_ISteamUtils_GetSecondsSinceComputerActive');
  @pUtils_GetConnectedUniverse := GetProcAddress(ModHandle, 'SteamAPI_ISteamUtils_GetConnectedUniverse');
  @pUtils_GetServerRealTime := GetProcAddress(ModHandle, 'SteamAPI_ISteamUtils_GetServerRealTime');
  @pUtils_GetIPCountry := GetProcAddress(ModHandle, 'SteamAPI_ISteamUtils_GetIPCountry');
  @pUtils_GetImageSize := GetProcAddress(ModHandle, 'SteamAPI_ISteamUtils_GetImageSize');
  @pUtils_GetImageRGBA := GetProcAddress(ModHandle, 'SteamAPI_ISteamUtils_GetImageRGBA');
  @pUtils_GetCurrentBatteryPower := GetProcAddress(ModHandle, 'SteamAPI_ISteamUtils_GetCurrentBatteryPower');
  @pUtils_GetAppID := GetProcAddress(ModHandle, 'SteamAPI_ISteamUtils_GetAppID');
  @pUtils_SetOverlayNotificationPosition := GetProcAddress(ModHandle, 'SteamAPI_ISteamUtils_SetOverlayNotificationPosition');
  @pUtils_IsAPICallCompleted := GetProcAddress(ModHandle, 'SteamAPI_ISteamUtils_IsAPICallCompleted');
  @pUtils_GetAPICallFailureReason := GetProcAddress(ModHandle, 'SteamAPI_ISteamUtils_GetAPICallFailureReason');
  @pUtils_GetAPICallResult := GetProcAddress(ModHandle, 'SteamAPI_ISteamUtils_GetAPICallResult');
  @pUtils_GetIPCCallCount := GetProcAddress(ModHandle, 'SteamAPI_ISteamUtils_GetIPCCallCount');
  @pUtils_SetWarningMessageHook := GetProcAddress(ModHandle, 'SteamAPI_ISteamUtils_SetWarningMessageHook');
  @pUtils_IsOverlayEnabled := GetProcAddress(ModHandle, 'SteamAPI_ISteamUtils_IsOverlayEnabled');
  @pUtils_BOverlayNeedsPresent := GetProcAddress(ModHandle, 'SteamAPI_ISteamUtils_BOverlayNeedsPresent');
  @pUtils_GetSteamUILanguage := GetProcAddress(ModHandle, 'SteamAPI_ISteamUtils_GetSteamUILanguage');
  @pUtils_IsSteamRunningInVR := GetProcAddress(ModHandle, 'SteamAPI_ISteamUtils_IsSteamRunningInVR');

  { ISteamUser }
  @pUser_GetHSteamUser := GetProcAddress(ModHandle, 'SteamAPI_ISteamUser_GetHSteamUser');
  @pUser_BLoggedOn := GetProcAddress(ModHandle, 'SteamAPI_ISteamUser_BLoggedOn');
  @pUser_GetSteamID := GetProcAddress(ModHandle, 'SteamAPI_ISteamUser_GetSteamID');
  @pUser_GetUserDataFolder := GetProcAddress(ModHandle, 'SteamAPI_ISteamUser_GetUserDataFolder');
  @pUser_GetAuthSessionTicket := GetProcAddress(ModHandle, 'SteamAPI_ISteamUser_GetAuthSessionTicket');
  @pUser_BeginAuthSession := GetProcAddress(ModHandle, 'SteamAPI_ISteamUser_BeginAuthSession');
  @pUser_EndAuthSession := GetProcAddress(ModHandle, 'SteamAPI_ISteamUser_EndAuthSession');
  @pUser_CancelAuthTicket := GetProcAddress(ModHandle, 'SteamAPI_ISteamUser_CancelAuthTicket');
  @pUser_UserHasLicenseForApp := GetProcAddress(ModHandle, 'SteamAPI_ISteamUser_UserHasLicenseForApp');
  @pUser_BIsBehindNAT := GetProcAddress(ModHandle, 'SteamAPI_ISteamUser_BIsBehindNAT');
  @pUser_GetGameBadgeLevel := GetProcAddress(ModHandle, 'SteamAPI_ISteamUser_GetGameBadgeLevel');
  @pUser_GetPlayerSteamLevel := GetProcAddress(ModHandle, 'SteamAPI_ISteamUser_GetPlayerSteamLevel');

  { ISteamApps }
  @pApps_BIsSubscribed := GetProcAddress(ModHandle, 'SteamAPI_ISteamApps_BIsSubscribed');
  @pApps_BIsLowViolence := GetProcAddress(ModHandle, 'SteamAPI_ISteamApps_BIsLowViolence');
  @pApps_BIsCybercafe := GetProcAddress(ModHandle, 'SteamAPI_ISteamApps_BIsCybercafe');
  @pApps_BIsVACBanned := GetProcAddress(ModHandle, 'SteamAPI_ISteamApps_BIsVACBanned');
  @pApps_GetCurrentGameLanguage := GetProcAddress(ModHandle, 'SteamAPI_ISteamApps_GetCurrentGameLanguage');
  @pApps_GetAvailableGameLanguages := GetProcAddress(ModHandle, 'SteamAPI_ISteamApps_GetAvailableGameLanguages');
  @pApps_BIsSubscribedApp := GetProcAddress(ModHandle, 'SteamAPI_ISteamApps_BIsSubscribedApp');
  @pApps_BIsDlcInstalled := GetProcAddress(ModHandle, 'SteamAPI_ISteamApps_BIsDlcInstalled');
  @pApps_GetEarliestPurchaseUnixTime := GetProcAddress(ModHandle, 'SteamAPI_ISteamApps_GetEarliestPurchaseUnixTime');
  @pApps_BIsSubscribedFromFreeWeekend := GetProcAddress(ModHandle, 'SteamAPI_ISteamApps_BIsSubscribedFromFreeWeekend');
  @pApps_GetDLCCount := GetProcAddress(ModHandle, 'SteamAPI_ISteamApps_GetDLCCount');
  @pApps_BGetDLCDataByIndex := GetProcAddress(ModHandle, 'SteamAPI_ISteamApps_BGetDLCDataByIndex');
  @pApps_GetAppInstallDir := GetProcAddress(ModHandle, 'SteamAPI_ISteamApps_GetAppInstallDir');
  @pApps_BIsAppInstalled := GetProcAddress(ModHandle, 'SteamAPI_ISteamApps_BIsAppInstalled');
  @pApps_GetAppOwner := GetProcAddress(ModHandle, 'SteamAPI_ISteamApps_GetAppOwner');
  @pApps_GetLaunchQueryParam := GetProcAddress(ModHandle, 'SteamAPI_ISteamApps_GetLaunchQueryParam');

  { ISteamFriends }
  @pFriends_GetPersonaName := GetProcAddress(ModHandle, 'SteamAPI_ISteamFriends_GetPersonaName');
  @pFriends_SetPersonaName := GetProcAddress(ModHandle, 'SteamAPI_ISteamFriends_SetPersonaName');
  @pFriends_GetPersonaState := GetProcAddress(ModHandle, 'SteamAPI_ISteamFriends_GetPersonaState');
  @pFriends_GetFriendCount := GetProcAddress(ModHandle, 'SteamAPI_ISteamFriends_GetFriendCount');
  @pFriends_GetFriendByIndex := GetProcAddress(ModHandle, 'SteamAPI_ISteamFriends_GetFriendByIndex');
  @pFriends_GetFriendPersonaName := GetProcAddress(ModHandle, 'SteamAPI_ISteamFriends_GetFriendPersonaName');
  @pFriends_HasFriend := GetProcAddress(ModHandle, 'SteamAPI_ISteamFriends_HasFriend');

  { ISteamMatchmaking }
  @pMM_RequestLobbyList := GetProcAddress(ModHandle, 'SteamAPI_ISteamMatchmaking_RequestLobbyList');
  @pMM_CreateLobby := GetProcAddress(ModHandle, 'SteamAPI_ISteamMatchmaking_CreateLobby');
  @pMM_JoinLobby := GetProcAddress(ModHandle, 'SteamAPI_ISteamMatchmaking_JoinLobby');
  @pMM_LeaveLobby := GetProcAddress(ModHandle, 'SteamAPI_ISteamMatchmaking_LeaveLobby');
  @pMM_InviteUserToLobby := GetProcAddress(ModHandle, 'SteamAPI_ISteamMatchmaking_InviteUserToLobby');
  @pMM_GetNumLobbyMembers := GetProcAddress(ModHandle, 'SteamAPI_ISteamMatchmaking_GetNumLobbyMembers');
  @pMM_GetLobbyMemberByIndex := GetProcAddress(ModHandle, 'SteamAPI_ISteamMatchmaking_GetLobbyMemberByIndex');
  @pMM_GetLobbyByIndex := GetProcAddress(ModHandle, 'SteamAPI_ISteamMatchmaking_GetLobbyByIndex');
  @pMM_GetLobbyData := GetProcAddress(ModHandle, 'SteamAPI_ISteamMatchmaking_GetLobbyData');
  @pMM_SetLobbyData := GetProcAddress(ModHandle, 'SteamAPI_ISteamMatchmaking_SetLobbyData');
  @pMM_GetLobbyOwner := GetProcAddress(ModHandle, 'SteamAPI_ISteamMatchmaking_GetLobbyOwner');
  @pMM_SetLobbyJoinable := GetProcAddress(ModHandle, 'SteamAPI_ISteamMatchmaking_SetLobbyJoinable');
  @pMM_SetLobbyMemberLimit := GetProcAddress(ModHandle, 'SteamAPI_ISteamMatchmaking_SetLobbyMemberLimit');
  @pMM_GetLobbyMemberLimit := GetProcAddress(ModHandle, 'SteamAPI_ISteamMatchmaking_GetLobbyMemberLimit');

  { ISteamNetworking }
  @pNet_SendP2PPacket := GetProcAddress(ModHandle, 'SteamAPI_ISteamNetworking_SendP2PPacket');
  @pNet_IsP2PPacketAvailable := GetProcAddress(ModHandle, 'SteamAPI_ISteamNetworking_IsP2PPacketAvailable');
  @pNet_ReadP2PPacket := GetProcAddress(ModHandle, 'SteamAPI_ISteamNetworking_ReadP2PPacket');
  @pNet_AcceptP2PSessionWithUser := GetProcAddress(ModHandle, 'SteamAPI_ISteamNetworking_AcceptP2PSessionWithUser');
  @pNet_CloseP2PSessionWithUser := GetProcAddress(ModHandle, 'SteamAPI_ISteamNetworking_CloseP2PSessionWithUser');

  { ISteamUserStats }
  @pStats_RequestCurrentStats := GetProcAddress(ModHandle, 'SteamAPI_ISteamUserStats_RequestCurrentStats');
  @pStats_GetStatInt32 := GetProcAddress(ModHandle, 'SteamAPI_ISteamUserStats_GetStatInt32');
  @pStats_GetStatFloat := GetProcAddress(ModHandle, 'SteamAPI_ISteamUserStats_GetStatFloat');
  @pStats_SetStatInt32 := GetProcAddress(ModHandle, 'SteamAPI_ISteamUserStats_SetStatInt32');
  @pStats_SetStatFloat := GetProcAddress(ModHandle, 'SteamAPI_ISteamUserStats_SetStatFloat');
  @pStats_GetAchievement := GetProcAddress(ModHandle, 'SteamAPI_ISteamUserStats_GetAchievement');
  @pStats_SetAchievement := GetProcAddress(ModHandle, 'SteamAPI_ISteamUserStats_SetAchievement');
  @pStats_ClearAchievement := GetProcAddress(ModHandle, 'SteamAPI_ISteamUserStats_ClearAchievement');
  @pStats_StoreStats := GetProcAddress(ModHandle, 'SteamAPI_ISteamUserStats_StoreStats');
  @pStats_GetNumAchievements := GetProcAddress(ModHandle, 'SteamAPI_ISteamUserStats_GetNumAchievements');
  @pStats_GetAchievementName := GetProcAddress(ModHandle, 'SteamAPI_ISteamUserStats_GetAchievementName');

  { ISteamUGC }
  @pUGC_GetNumSubscribedItems := GetProcAddress(ModHandle, 'SteamAPI_ISteamUGC_GetNumSubscribedItems');
  @pUGC_GetSubscribedItems := GetProcAddress(ModHandle, 'SteamAPI_ISteamUGC_GetSubscribedItems');
  @pUGC_GetItemState := GetProcAddress(ModHandle, 'SteamAPI_ISteamUGC_GetItemState');
  @pUGC_GetItemInstallInfo := GetProcAddress(ModHandle, 'SteamAPI_ISteamUGC_GetItemInstallInfo');
  @pUGC_RequestUGCDetails := GetProcAddress(ModHandle, 'SteamAPI_ISteamUGC_RequestUGCDetails');
  @pUGC_SubscribeItem := GetProcAddress(ModHandle, 'SteamAPI_ISteamUGC_SubscribeItem');
  @pUGC_UnsubscribeItem := GetProcAddress(ModHandle, 'SteamAPI_ISteamUGC_UnsubscribeItem');
  @pUGC_GetItemUpdateProgress := GetProcAddress(ModHandle, 'SteamAPI_ISteamUGC_GetItemUpdateProgress');
  @pFriends_GetFriendRelationship := GetProcAddress(ModHandle, 'SteamAPI_ISteamFriends_GetFriendRelationship');
  @pFriends_GetFriendPersonaState := GetProcAddress(ModHandle, 'SteamAPI_ISteamFriends_GetFriendPersonaState');
  @pFriends_GetPlayerNickname := GetProcAddress(ModHandle, 'SteamAPI_ISteamFriends_GetPlayerNickname');
  @pStats_IndicateAchievementProgress := GetProcAddress(ModHandle, 'SteamAPI_ISteamUserStats_IndicateAchievementProgress');
  @pStats_GetAchievementDisplayAttribute := GetProcAddress(ModHandle, 'SteamAPI_ISteamUserStats_GetAchievementDisplayAttribute');
  @pStats_GetAchievementIcon := GetProcAddress(ModHandle, 'SteamAPI_ISteamUserStats_GetAchievementIcon');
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
      ' (Win32 error ' + AnsiString(IntToStr(WinErr)) + ')';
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
    EnsureAppIdEnvironment(gConfig.AppID);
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
    gStatus.LastErrorMessage := 'Failed to load ' + Resolved + ' (Win32 error ' + AnsiString(IntToStr(WinErr)) + ')';
    Exit;
  end;

  @pSteamAPI_Init := GetProcAddress(ModHandle, 'SteamAPI_Init');
  @pSteamAPI_Shutdown := GetProcAddress(ModHandle, 'SteamAPI_Shutdown');
  @pSteamAPI_IsSteamRunning := GetProcAddress(ModHandle, 'SteamAPI_IsSteamRunning');
  @pSteamAPI_RestartAppIfNecessary := GetProcAddress(ModHandle, 'SteamAPI_RestartAppIfNecessary');
  @pSteamAPI_RunCallbacks := GetProcAddress(ModHandle, 'SteamAPI_RunCallbacks');
  @pSteamAPI_GetHSteamUser := GetProcAddress(ModHandle, 'SteamAPI_GetHSteamUser');
  @pSteamAPI_GetHSteamPipe := GetProcAddress(ModHandle, 'SteamAPI_GetHSteamPipe');
  @pSteamInternal_CreateInterface := GetProcAddress(ModHandle, 'SteamInternal_CreateInterface');
  @pSteamInternal_FindOrCreateUserInterface := GetProcAddress(ModHandle, 'SteamInternal_FindOrCreateUserInterface');

  if not Assigned(pSteamAPI_Init) then
  begin
    FreeLibrary(ModHandle);
    ClearNativeBindings;
    gStatus.LastErrorCode := ERROR_PROC_NOT_FOUND;
    gStatus.LastErrorMessage := 'steam_api64.dll missing SteamAPI_Init export';
    Exit;
  end;

  try
    { Provide Cossacks 3 AppID 333420 via environment (RAM-only) if steam_appid.txt / env not set }
    EnsureAppIdEnvironment(gConfig.AppID);
    if pSteamAPI_Init() then
    begin
      gSteamApi64Handle := ModHandle;
      ResolveSteamApi64InterfacesAndFlatProcs(ModHandle);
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
    { Fall through cleanly to offline fallback }
  end;

  FreeLibrary(ModHandle);
  ClearNativeBindings;
  gStatus.LastErrorMessage := 'SteamAPI_Init returned False (Steam client not running or steam_appid.txt missing)';
end;

function Steam64Init(const RequestedWrapLib: AnsiString; AppID: Cardinal): Boolean;
begin
  Steam64Shutdown;
  gExplicitShutdown := False;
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

procedure Steam64EnsureInitialized;
begin
  if (gStatus.Mode = sbmUninitialized) and (not gExplicitShutdown) then
    Steam64Init('', gConfig.AppID);
end;

procedure Steam64Shutdown;
begin
  gExplicitShutdown := True;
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
  Steam64EnsureInitialized;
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
  Steam64EnsureInitialized;
  try
    case gStatus.Mode of
      sbmSteamWrap64:
        if Assigned(pWrap64_IsRunning) then
          Result := pWrap64_IsRunning()
        else
          Result := gStatus.SteamInitialized;
      sbmSteamApi64:
        if Assigned(pSteamAPI_IsSteamRunning) then
          Result := pSteamAPI_IsSteamRunning() <> ByteBool(False)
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
  begin
    try
      Result := pSteamAPI_GetHSteamUser();
      Exit;
    except
    end;
  end;
  Result := 0;
end;

function Steam64GetHSteamPipe: Integer;
begin
  if (gStatus.Mode = sbmSteamApi64) and Assigned(pSteamAPI_GetHSteamPipe) then
  begin
    try
      Result := pSteamAPI_GetHSteamPipe();
      Exit;
    except
    end;
  end;
  Result := 0;
end;

function Steam64GetISteamClient: Pointer;
begin
  Result := gISteamClient;
end;

function Steam64GetISteamUser: Pointer;
begin
  Result := gISteamUser;
end;

function Steam64GetISteamFriends: Pointer;
begin
  Result := gISteamFriends;
end;

function Steam64GetISteamMatchmaking: Pointer;
begin
  Result := gISteamMatchmaking;
end;

function Steam64GetISteamNetworking: Pointer;
begin
  Result := gISteamNetworking;
end;

function Steam64GetISteamUtils: Pointer;
begin
  Result := gISteamUtils;
end;

function Steam64GetISteamApps: Pointer;
begin
  Result := gISteamApps;
end;

function Steam64GetISteamUserStats: Pointer;
begin
  Result := gISteamUserStats;
end;

function Steam64GetISteamUGC: Pointer;
begin
  Result := gISteamUGC;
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
          Result := pSteamAPI_RestartAppIfNecessary(OwnAppID) <> ByteBool(False);
    else
      Result := False;
    end;
  except
    Result := False;
  end;
end;

function Steam64GetAppID: Cardinal;
begin
  Steam64EnsureInitialized;
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUtils <> nil) and Assigned(pUtils_GetAppID) then
  begin
    try
      Result := pUtils_GetAppID(gISteamUtils);
      if Result <> 0 then
        Exit;
    except
    end;
  end;
  Result := gConfig.AppID;
end;

function Steam64GetLanguage: AnsiString;
var
  P: PAnsiChar;
begin
  Steam64EnsureInitialized;
  if (gStatus.Mode = sbmSteamApi64) and (gISteamApps <> nil) and Assigned(pApps_GetCurrentGameLanguage) then
  begin
    try
      P := pApps_GetCurrentGameLanguage(gISteamApps);
      if (P <> nil) and (P^ <> #0) then
      begin
        gCachedLanguage := AnsiString(P);
        Result := gCachedLanguage;
        Exit;
      end;
    except
    end;
  end;
  SyncCachedStrings;
  Result := gCachedLanguage;
end;

function Steam64GetPersonaName: AnsiString;
var
  P: PAnsiChar;
begin
  Steam64EnsureInitialized;
  if (gStatus.Mode = sbmSteamApi64) and (gISteamFriends <> nil) and Assigned(pFriends_GetPersonaName) then
  begin
    try
      P := pFriends_GetPersonaName(gISteamFriends);
      if (P <> nil) and (P^ <> #0) then
      begin
        gCachedPersonaName := AnsiString(P);
        Result := gCachedPersonaName;
        Exit;
      end;
    except
    end;
  end;
  SyncCachedStrings;
  Result := gCachedPersonaName;
end;

function Steam64GetSteamID: TSteamID;
var
  RawID: UInt64;
begin
  Steam64EnsureInitialized;
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUser <> nil) and Assigned(pUser_GetSteamID) then
  begin
    try
      RawID := pUser_GetSteamID(gISteamUser);
      if RawID <> 0 then
      begin
        Result := UInt64ToSteamID(RawID);
        Exit;
      end;
    except
    end;
  end;
  Result := gConfig.LocalSteamID;
end;

function Steam64IsSubscribed: Boolean;
begin
  Steam64EnsureInitialized;
  if (gStatus.Mode = sbmSteamApi64) and (gISteamApps <> nil) and Assigned(pApps_BIsSubscribed) then
  begin
    try
      Result := pApps_BIsSubscribed(gISteamApps) <> ByteBool(False);
      Exit;
    except
    end;
  end;
  Result := gConfig.OfflineReportSubscribed;
end;

function Steam64IsDlcInstalled(DlcAppID: Cardinal): Boolean;
begin
  Steam64EnsureInitialized;
  if (gStatus.Mode = sbmSteamApi64) and (gISteamApps <> nil) and Assigned(pApps_BIsDlcInstalled) then
  begin
    try
      Result := pApps_BIsDlcInstalled(gISteamApps, DlcAppID) <> ByteBool(False);
      Exit;
    except
    end;
  end;
  if DlcAppID = gConfig.AppID then
    Result := gConfig.OfflineReportSubscribed
  else
    Result := gConfig.OfflineReportDlcInstalled;
end;

function Steam64GetUserDataFolder: AnsiString;
var
  Buf: array[0..MAX_PATH] of AnsiChar;
begin
  Steam64EnsureInitialized;
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUser <> nil) and Assigned(pUser_GetUserDataFolder) then
  begin
    try
      FillChar(Buf, SizeOf(Buf), 0);
      if pUser_GetUserDataFolder(gISteamUser, @Buf[0], SizeOf(Buf)) <> ByteBool(False) then
      begin
        Result := AnsiString(Buf);
        if Result <> '' then
          Exit;
      end;
    except
    end;
  end;
  if gConfig.UserDataFolder <> '' then
    Result := gConfig.UserDataFolder
  else
    Result := GetExeDirectory + 'userdata';
end;

{ --- Auth Session Ticket Delegation --- }

function Steam64GetAuthSessionTicket(TicketBuf: Pointer; MaxTicketBytes: Integer;
  out TicketBytesWritten: Integer): Cardinal;
begin
  TicketBytesWritten := 0;
  Result := k_HAuthTicketInvalid;
  Steam64EnsureInitialized;
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUser <> nil) and Assigned(pUser_GetAuthSessionTicket) then
  begin
    try
      Result := pUser_GetAuthSessionTicket(gISteamUser, TicketBuf, MaxTicketBytes, @TicketBytesWritten, nil);
    except
      TicketBytesWritten := 0;
      Result := k_HAuthTicketInvalid;
    end;
  end;
end;

function Steam64BeginAuthSession(AuthTicket: Pointer; AuthTicketBytes: Integer;
  const RemoteSteamID: TSteamID): TBeginAuthSessionResult;
var
  RawRes: Integer;
begin
  Result := k_EBeginAuthSessionResultInvalidTicket;
  Steam64EnsureInitialized;
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUser <> nil) and Assigned(pUser_BeginAuthSession) then
  begin
    try
      RawRes := pUser_BeginAuthSession(gISteamUser, AuthTicket, AuthTicketBytes, SteamIDToUInt64(RemoteSteamID));
      if (RawRes >= Ord(Low(TBeginAuthSessionResult))) and (RawRes <= Ord(High(TBeginAuthSessionResult))) then
        Result := TBeginAuthSessionResult(RawRes);
    except
      Result := k_EBeginAuthSessionResultInvalidTicket;
    end;
  end;
end;

procedure Steam64EndAuthSession(const RemoteSteamID: TSteamID);
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUser <> nil) and Assigned(pUser_EndAuthSession) then
  begin
    try
      pUser_EndAuthSession(gISteamUser, SteamIDToUInt64(RemoteSteamID));
    except
    end;
  end;
end;

procedure Steam64CancelAuthTicket(AuthTicketHandle: Cardinal);
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUser <> nil) and Assigned(pUser_CancelAuthTicket) then
  begin
    try
      pUser_CancelAuthTicket(gISteamUser, AuthTicketHandle);
    except
    end;
  end;
end;

{ --- Lobby & Matchmaking Delegation --- }

function Steam64RequestLobbyList: UInt64;
begin
  Result := k_uAPICallInvalid;
  Steam64EnsureInitialized;
  if (gStatus.Mode = sbmSteamApi64) and (gISteamMatchmaking <> nil) and Assigned(pMM_RequestLobbyList) then
  begin
    try
      Result := pMM_RequestLobbyList(gISteamMatchmaking);
    except
      Result := k_uAPICallInvalid;
    end;
  end;
end;

function Steam64CreateLobby(LobbyType: TLobbyType; MaxMembers: Integer): UInt64;
begin
  Result := k_uAPICallInvalid;
  Steam64EnsureInitialized;
  if (gStatus.Mode = sbmSteamApi64) and (gISteamMatchmaking <> nil) and Assigned(pMM_CreateLobby) then
  begin
    try
      Result := pMM_CreateLobby(gISteamMatchmaking, Ord(LobbyType), MaxMembers);
    except
      Result := k_uAPICallInvalid;
    end;
  end;
end;

function Steam64JoinLobby(const LobbyID: TSteamID): UInt64;
begin
  Result := k_uAPICallInvalid;
  Steam64EnsureInitialized;
  if (gStatus.Mode = sbmSteamApi64) and (gISteamMatchmaking <> nil) and Assigned(pMM_JoinLobby) then
  begin
    try
      Result := pMM_JoinLobby(gISteamMatchmaking, SteamIDToUInt64(LobbyID));
    except
      Result := k_uAPICallInvalid;
    end;
  end;
end;

procedure Steam64LeaveLobby(const LobbyID: TSteamID);
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamMatchmaking <> nil) and Assigned(pMM_LeaveLobby) then
  begin
    try
      pMM_LeaveLobby(gISteamMatchmaking, SteamIDToUInt64(LobbyID));
    except
    end;
  end;
end;

function Steam64InviteUserToLobby(const LobbyID, InviteeID: TSteamID): Boolean;
begin
  Result := False;
  if (gStatus.Mode = sbmSteamApi64) and (gISteamMatchmaking <> nil) and Assigned(pMM_InviteUserToLobby) then
  begin
    try
      Result := pMM_InviteUserToLobby(gISteamMatchmaking, SteamIDToUInt64(LobbyID),
        SteamIDToUInt64(InviteeID)) <> ByteBool(False);
    except
      Result := False;
    end;
  end;
end;

function Steam64GetNumLobbyMembers(const LobbyID: TSteamID): Integer;
begin
  Result := 0;
  if (gStatus.Mode = sbmSteamApi64) and (gISteamMatchmaking <> nil) and Assigned(pMM_GetNumLobbyMembers) then
  begin
    try
      Result := pMM_GetNumLobbyMembers(gISteamMatchmaking, SteamIDToUInt64(LobbyID));
    except
      Result := 0;
    end;
  end;
end;

function Steam64GetLobbyMemberByIndex(const LobbyID: TSteamID; MemberIdx: Integer): TSteamID;
begin
  FillChar(Result, SizeOf(Result), 0);
  if (gStatus.Mode = sbmSteamApi64) and (gISteamMatchmaking <> nil) and Assigned(pMM_GetLobbyMemberByIndex) then
  begin
    try
      Result := UInt64ToSteamID(pMM_GetLobbyMemberByIndex(gISteamMatchmaking,
        SteamIDToUInt64(LobbyID), MemberIdx));
    except
      FillChar(Result, SizeOf(Result), 0);
    end;
  end;
end;

function Steam64GetLobbyByIndex(LobbyIdx: Integer): TSteamID;
begin
  FillChar(Result, SizeOf(Result), 0);
  if (gStatus.Mode = sbmSteamApi64) and (gISteamMatchmaking <> nil) and Assigned(pMM_GetLobbyByIndex) then
  begin
    try
      Result := UInt64ToSteamID(pMM_GetLobbyByIndex(gISteamMatchmaking, LobbyIdx));
    except
      FillChar(Result, SizeOf(Result), 0);
    end;
  end;
end;

function Steam64GetLobbyData(const LobbyID: TSteamID; const Key: AnsiString): AnsiString;
var
  P: PAnsiChar;
begin
  Result := '';
  if (gStatus.Mode = sbmSteamApi64) and (gISteamMatchmaking <> nil) and Assigned(pMM_GetLobbyData) then
  begin
    try
      P := pMM_GetLobbyData(gISteamMatchmaking, SteamIDToUInt64(LobbyID), PAnsiChar(Key));
      if P <> nil then
        Result := AnsiString(P);
    except
      Result := '';
    end;
  end;
end;

function Steam64SetLobbyData(const LobbyID: TSteamID; const Key, Value: AnsiString): Boolean;
begin
  Result := False;
  if (gStatus.Mode = sbmSteamApi64) and (gISteamMatchmaking <> nil) and Assigned(pMM_SetLobbyData) then
  begin
    try
      Result := pMM_SetLobbyData(gISteamMatchmaking, SteamIDToUInt64(LobbyID),
        PAnsiChar(Key), PAnsiChar(Value)) <> ByteBool(False);
    except
      Result := False;
    end;
  end;
end;

function Steam64GetLobbyOwner(const LobbyID: TSteamID): TSteamID;
begin
  FillChar(Result, SizeOf(Result), 0);
  if (gStatus.Mode = sbmSteamApi64) and (gISteamMatchmaking <> nil) and Assigned(pMM_GetLobbyOwner) then
  begin
    try
      Result := UInt64ToSteamID(pMM_GetLobbyOwner(gISteamMatchmaking, SteamIDToUInt64(LobbyID)));
    except
      FillChar(Result, SizeOf(Result), 0);
    end;
  end;
end;

function Steam64SetLobbyJoinable(const LobbyID: TSteamID; Joinable: Boolean): Boolean;
begin
  Result := False;
  if (gStatus.Mode = sbmSteamApi64) and (gISteamMatchmaking <> nil) and Assigned(pMM_SetLobbyJoinable) then
  begin
    try
      Result := pMM_SetLobbyJoinable(gISteamMatchmaking, SteamIDToUInt64(LobbyID),
        ByteBool(Joinable)) <> ByteBool(False);
    except
      Result := False;
    end;
  end;
end;

function Steam64SetLobbyMemberLimit(const LobbyID: TSteamID; MaxMembers: Integer): Boolean;
begin
  Result := False;
  if (gStatus.Mode = sbmSteamApi64) and (gISteamMatchmaking <> nil) and Assigned(pMM_SetLobbyMemberLimit) then
  begin
    try
      Result := pMM_SetLobbyMemberLimit(gISteamMatchmaking, SteamIDToUInt64(LobbyID),
        MaxMembers) <> ByteBool(False);
    except
      Result := False;
    end;
  end;
end;

function Steam64GetLobbyMemberLimit(const LobbyID: TSteamID): Integer;
begin
  Result := 0;
  if (gStatus.Mode = sbmSteamApi64) and (gISteamMatchmaking <> nil) and Assigned(pMM_GetLobbyMemberLimit) then
  begin
    try
      Result := pMM_GetLobbyMemberLimit(gISteamMatchmaking, SteamIDToUInt64(LobbyID));
    except
      Result := 0;
    end;
  end;
end;

{ --- P2P Networking Delegation --- }

function Steam64SendP2PPacket(const RemoteID: TSteamID; Data: Pointer; DataBytes: Cardinal;
  SendType: Integer; Channel: Integer): Boolean;
begin
  Result := False;
  if (gStatus.Mode = sbmSteamApi64) and (gISteamNetworking <> nil) and Assigned(pNet_SendP2PPacket) then
  begin
    try
      Result := pNet_SendP2PPacket(gISteamNetworking, SteamIDToUInt64(RemoteID),
        Data, DataBytes, SendType, Channel) <> ByteBool(False);
    except
      Result := False;
    end;
  end;
end;

function Steam64IsP2PPacketAvailable(out MsgSize: Cardinal; Channel: Integer): Boolean;
begin
  MsgSize := 0;
  Result := False;
  if (gStatus.Mode = sbmSteamApi64) and (gISteamNetworking <> nil) and Assigned(pNet_IsP2PPacketAvailable) then
  begin
    try
      Result := pNet_IsP2PPacketAvailable(gISteamNetworking, @MsgSize, Channel) <> ByteBool(False);
    except
      MsgSize := 0;
      Result := False;
    end;
  end;
end;

function Steam64ReadP2PPacket(Dest: Pointer; DestSize: Cardinal; out MsgSize: Cardinal;
  out RemoteID: TSteamID; Channel: Integer): Boolean;
var
  RawID: UInt64;
begin
  MsgSize := 0;
  FillChar(RemoteID, SizeOf(RemoteID), 0);
  Result := False;
  if (gStatus.Mode = sbmSteamApi64) and (gISteamNetworking <> nil) and Assigned(pNet_ReadP2PPacket) then
  begin
    try
      RawID := 0;
      Result := pNet_ReadP2PPacket(gISteamNetworking, Dest, DestSize, @MsgSize,
        @RawID, Channel) <> ByteBool(False);
      if Result then
        RemoteID := UInt64ToSteamID(RawID);
    except
      MsgSize := 0;
      FillChar(RemoteID, SizeOf(RemoteID), 0);
      Result := False;
    end;
  end;
end;

function Steam64AcceptP2PSessionWithUser(const RemoteID: TSteamID): Boolean;
begin
  Result := False;
  if (gStatus.Mode = sbmSteamApi64) and (gISteamNetworking <> nil) and Assigned(pNet_AcceptP2PSessionWithUser) then
  begin
    try
      Result := pNet_AcceptP2PSessionWithUser(gISteamNetworking,
        SteamIDToUInt64(RemoteID)) <> ByteBool(False);
    except
      Result := False;
    end;
  end;
end;

function Steam64CloseP2PSessionWithUser(const RemoteID: TSteamID): Boolean;
begin
  Result := False;
  if (gStatus.Mode = sbmSteamApi64) and (gISteamNetworking <> nil) and Assigned(pNet_CloseP2PSessionWithUser) then
  begin
    try
      Result := pNet_CloseP2PSessionWithUser(gISteamNetworking,
        SteamIDToUInt64(RemoteID)) <> ByteBool(False);
    except
      Result := False;
    end;
  end;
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

{ --- cdecl Bridge / Offline Stubs (steamwrap.pas ABI) --- }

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
  if gStatus.Mode = sbmUninitialized then
    Result := Steam64Init('', gConfig.AppID)
  else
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

{ --- ISteamUtils Stubs / Native Delegation --- }

function Stub_SteamUtils_GetSecondsSinceAppActive: Integer; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUtils <> nil) and Assigned(pUtils_GetSecondsSinceAppActive) then
  begin
    try
      Result := Integer(pUtils_GetSecondsSinceAppActive(gISteamUtils));
      Exit;
    except
    end;
  end;
  Result := Integer((GetMonoTickMs - gStartTickMs) div 1000);
end;

function Stub_SteamUtils_GetSecondsSinceComputerActive: Integer; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUtils <> nil) and Assigned(pUtils_GetSecondsSinceComputerActive) then
  begin
    try
      Result := Integer(pUtils_GetSecondsSinceComputerActive(gISteamUtils));
      Exit;
    except
    end;
  end;
  Result := Integer(GetMonoTickMs div 1000);
end;

function Stub_SteamUtils_GetConnectedUniverse: TUniverse; cdecl;
var
  RawU: Integer;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUtils <> nil) and Assigned(pUtils_GetConnectedUniverse) then
  begin
    try
      RawU := pUtils_GetConnectedUniverse(gISteamUtils);
      if (RawU >= Ord(Low(TUniverse))) and (RawU <= Ord(High(TUniverse))) then
      begin
        Result := TUniverse(RawU);
        Exit;
      end;
    except
    end;
  end;
  if Steam64IsSteamRunning then
    Result := k_EUniversePublic
  else
    Result := k_EUniverseInvalid;
end;

function Stub_SteamUtils_GetServerRealTime: Integer; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUtils <> nil) and Assigned(pUtils_GetServerRealTime) then
  begin
    try
      Result := Integer(pUtils_GetServerRealTime(gISteamUtils));
      Exit;
    except
    end;
  end;
  Result := 0;
end;

function Stub_SteamUtils_GetIPCountry: PAnsiChar; cdecl;
var
  P: PAnsiChar;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUtils <> nil) and Assigned(pUtils_GetIPCountry) then
  begin
    try
      P := pUtils_GetIPCountry(gISteamUtils);
      if P <> nil then
      begin
        Result := P;
        Exit;
      end;
    except
    end;
  end;
  Result := PAnsiChar(gCachedIPCountry);
end;

function Stub_SteamUtils_GetImageSize(Image: Integer; Width, Height: PInteger): Boolean; cdecl;
var
  W, H: Cardinal;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUtils <> nil) and Assigned(pUtils_GetImageSize) then
  begin
    try
      W := 0;
      H := 0;
      Result := pUtils_GetImageSize(gISteamUtils, Image, @W, @H) <> ByteBool(False);
      if Width <> nil then Width^ := Integer(W);
      if Height <> nil then Height^ := Integer(H);
      Exit;
    except
    end;
  end;
  if Image = 0 then ;
  if Width <> nil then Width^ := 0;
  if Height <> nil then Height^ := 0;
  Result := False;
end;

function Stub_SteamUtils_GetImageRGBA(Image: Integer; Dest: Pointer;
  DestBufferSize: Integer): Boolean; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUtils <> nil) and Assigned(pUtils_GetImageRGBA) then
  begin
    try
      Result := pUtils_GetImageRGBA(gISteamUtils, Image, Dest, DestBufferSize) <> ByteBool(False);
      Exit;
    except
    end;
  end;
  if (Image = 0) and (Dest = nil) and (DestBufferSize = 0) then ;
  Result := False;
end;

function Stub_SteamUtils_GetCurrentBatteryPower: Byte; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUtils <> nil) and Assigned(pUtils_GetCurrentBatteryPower) then
  begin
    try
      Result := pUtils_GetCurrentBatteryPower(gISteamUtils);
      Exit;
    except
    end;
  end;
  Result := 255; { Steamworks convention: 255 = AC power }
end;

function Stub_SteamUtils_GetAppID: Integer; cdecl;
begin
  Result := Integer(Steam64GetAppID);
end;

procedure Stub_SteamUtils_SetOverlayNotificationPosition(Pos: TNotificationPosition); cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUtils <> nil) and Assigned(pUtils_SetOverlayNotificationPosition) then
  begin
    try
      pUtils_SetOverlayNotificationPosition(gISteamUtils, Ord(Pos));
      Exit;
    except
    end;
  end;
  if Pos = k_EPositionTopLeft then ;
end;

function Stub_SteamUtils_IsAPICallCompleted(SteamAPICall: Int64; var Failed: Boolean): Boolean; cdecl;
var
  NativeFailed: ByteBool;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUtils <> nil) and Assigned(pUtils_IsAPICallCompleted) then
  begin
    try
      NativeFailed := False;
      Result := pUtils_IsAPICallCompleted(gISteamUtils, UInt64(SteamAPICall), @NativeFailed) <> ByteBool(False);
      Failed := NativeFailed <> ByteBool(False);
      Exit;
    except
    end;
  end;
  if SteamAPICall = 0 then ;
  Failed := True;
  Result := False;
end;

function Stub_SteamUtils_GetAPICallFailureReason(SteamAPICall: Int64): TSteamAPICallFailure; cdecl;
var
  RawReason: Integer;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUtils <> nil) and Assigned(pUtils_GetAPICallFailureReason) then
  begin
    try
      RawReason := pUtils_GetAPICallFailureReason(gISteamUtils, UInt64(SteamAPICall));
      if (RawReason >= Ord(Low(TSteamAPICallFailure))) and (RawReason <= Ord(High(TSteamAPICallFailure))) then
      begin
        Result := TSteamAPICallFailure(RawReason);
        Exit;
      end;
    except
    end;
  end;
  if SteamAPICall = 0 then ;
  Result := k_ESteamAPICallFailureSteamGone;
end;

function Stub_SteamUtils_GetAPICallResult(SteamAPICall: Int64; Callback: Pointer;
  CCallback, CallbackExpected: Integer; Failed: PBoolean): Boolean; cdecl;
var
  NativeFailed: ByteBool;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUtils <> nil) and Assigned(pUtils_GetAPICallResult) then
  begin
    try
      NativeFailed := False;
      Result := pUtils_GetAPICallResult(gISteamUtils, UInt64(SteamAPICall), Callback,
        CCallback, CallbackExpected, @NativeFailed) <> ByteBool(False);
      if Failed <> nil then
        Failed^ := NativeFailed <> ByteBool(False);
      Exit;
    except
    end;
  end;
  if (SteamAPICall = 0) and (Callback = nil) and (CCallback = CallbackExpected) then ;
  if Failed <> nil then
    Failed^ := True;
  Result := False;
end;

function Stub_SteamUtils_GetIPCCallCount: Integer; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUtils <> nil) and Assigned(pUtils_GetIPCCallCount) then
  begin
    try
      Result := Integer(pUtils_GetIPCCallCount(gISteamUtils));
      Exit;
    except
    end;
  end;
  Result := 0;
end;

procedure Stub_SteamUtils_SetWarningMessageHook(Fn: Pointer); cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUtils <> nil) and Assigned(pUtils_SetWarningMessageHook) then
  begin
    try
      pUtils_SetWarningMessageHook(gISteamUtils, Fn);
      Exit;
    except
    end;
  end;
  if Fn = nil then ;
end;

function Stub_SteamUtils_IsOverlayEnabled: Boolean; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUtils <> nil) and Assigned(pUtils_IsOverlayEnabled) then
  begin
    try
      Result := pUtils_IsOverlayEnabled(gISteamUtils) <> ByteBool(False);
      Exit;
    except
    end;
  end;
  Result := False;
end;

function Stub_SteamUtils_OverlayNeedsPresent: Boolean; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUtils <> nil) and Assigned(pUtils_BOverlayNeedsPresent) then
  begin
    try
      Result := pUtils_BOverlayNeedsPresent(gISteamUtils) <> ByteBool(False);
      Exit;
    except
    end;
  end;
  Result := False;
end;

function Stub_SteamUtils_GetSteamUILanguage: PAnsiChar; cdecl;
var
  P: PAnsiChar;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUtils <> nil) and Assigned(pUtils_GetSteamUILanguage) then
  begin
    try
      P := pUtils_GetSteamUILanguage(gISteamUtils);
      if (P <> nil) and (P^ <> #0) then
      begin
        Result := P;
        Exit;
      end;
    except
    end;
  end;
  SyncCachedStrings;
  Result := PAnsiChar(gCachedLanguage);
end;

function Stub_SteamUtils_IsSteamRunningInVR: Boolean; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUtils <> nil) and Assigned(pUtils_IsSteamRunningInVR) then
  begin
    try
      Result := pUtils_IsSteamRunningInVR(gISteamUtils) <> ByteBool(False);
      Exit;
    except
    end;
  end;
  Result := False;
end;

{ --- ISteamUser Stubs / Native Delegation --- }

function Stub_SteamUser_GetSteamUser: Integer; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUser <> nil) and Assigned(pUser_GetHSteamUser) then
  begin
    try
      Result := pUser_GetHSteamUser(gISteamUser);
      Exit;
    except
    end;
  end;
  Result := Steam64GetHSteamUser;
end;

function Stub_SteamUser_IsLoggedOn: Boolean; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUser <> nil) and Assigned(pUser_BLoggedOn) then
  begin
    try
      Result := pUser_BLoggedOn(gISteamUser) <> ByteBool(False);
      Exit;
    except
    end;
  end;
  Result := Steam64IsSteamRunning;
end;

function Stub_SteamUser_GetSteamID: TSteamID; cdecl;
begin
  Result := Steam64GetSteamID;
end;

function Stub_SteamUser_GetUserDataFolder(Buffer: PAnsiChar; CBuffer: Integer): Boolean; cdecl;
var
  Folder: AnsiString;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUser <> nil) and Assigned(pUser_GetUserDataFolder) then
  begin
    try
      Result := pUser_GetUserDataFolder(gISteamUser, Buffer, CBuffer) <> ByteBool(False);
      Exit;
    except
    end;
  end;
  Folder := Steam64GetUserDataFolder;
  Result := CopyAnsiToBuffer(Folder, Buffer, CBuffer) > 0;
end;

function Stub_SteamUser_GetAuthSessionTicket(Ticket: Pointer; MaxTicket: Integer;
  CTicket: PInteger): Integer; cdecl;
var
  Written: Integer;
begin
  Written := 0;
  Result := Integer(Steam64GetAuthSessionTicket(Ticket, MaxTicket, Written));
  if CTicket <> nil then
    CTicket^ := Written;
end;

function Stub_SteamUser_BeginAuthSession(AuthTicket: Pointer; CAuthTicket: Integer;
  SteamID: Int64): TBeginAuthSessionResult; cdecl;
begin
  Result := Steam64BeginAuthSession(AuthTicket, CAuthTicket, UInt64ToSteamID(UInt64(SteamID)));
end;

procedure Stub_SteamUser_EndAuthSession(SteamID: Int64); cdecl;
begin
  Steam64EndAuthSession(UInt64ToSteamID(UInt64(SteamID)));
end;

procedure Stub_SteamUser_CancelAuthTicket(AuthTicket: Integer); cdecl;
begin
  Steam64CancelAuthTicket(Cardinal(AuthTicket));
end;

function Stub_SteamUser_UserHasLicenseForApp(SteamID: Int64;
  AppID: Integer): TUserHasLicenseForAppResult; cdecl;
var
  RawRes: Integer;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUser <> nil) and Assigned(pUser_UserHasLicenseForApp) then
  begin
    try
      RawRes := pUser_UserHasLicenseForApp(gISteamUser, UInt64(SteamID), Cardinal(AppID));
      if (RawRes >= Ord(Low(TUserHasLicenseForAppResult))) and
         (RawRes <= Ord(High(TUserHasLicenseForAppResult))) then
      begin
        Result := TUserHasLicenseForAppResult(RawRes);
        Exit;
      end;
    except
    end;
  end;
  if (SteamID = 0) and (AppID = 0) then ;
  if gConfig.OfflineReportSubscribed then
    Result := k_EUserHasLicenseResultHasLicense
  else
    Result := k_EUserHasLicenseResultNoAuth;
end;

function Stub_SteamUser_IsBehindNAT: Boolean; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUser <> nil) and Assigned(pUser_BIsBehindNAT) then
  begin
    try
      Result := pUser_BIsBehindNAT(gISteamUser) <> ByteBool(False);
      Exit;
    except
    end;
  end;
  Result := False;
end;

function Stub_SteamUser_GetGameBadgeLevel(Series: Integer; Foil: Boolean): Integer; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUser <> nil) and Assigned(pUser_GetGameBadgeLevel) then
  begin
    try
      Result := pUser_GetGameBadgeLevel(gISteamUser, Series, ByteBool(Foil));
      Exit;
    except
    end;
  end;
  if (Series = 0) and Foil then ;
  Result := 0;
end;

function Stub_SteamUser_GetPlayerSteamLevel: Integer; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUser <> nil) and Assigned(pUser_GetPlayerSteamLevel) then
  begin
    try
      Result := pUser_GetPlayerSteamLevel(gISteamUser);
      Exit;
    except
    end;
  end;
  Result := 0;
end;

{ --- ISteamApps Stubs / Native Delegation --- }

function Stub_SteamApps_IsSubscribed: Boolean; cdecl;
begin
  Result := Steam64IsSubscribed;
end;

function Stub_SteamApps_IsLowViolence: Boolean; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamApps <> nil) and Assigned(pApps_BIsLowViolence) then
  begin
    try
      Result := pApps_BIsLowViolence(gISteamApps) <> ByteBool(False);
      Exit;
    except
    end;
  end;
  Result := False;
end;

function Stub_SteamApps_IsCybercafe: Boolean; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamApps <> nil) and Assigned(pApps_BIsCybercafe) then
  begin
    try
      Result := pApps_BIsCybercafe(gISteamApps) <> ByteBool(False);
      Exit;
    except
    end;
  end;
  Result := False;
end;

function Stub_SteamApps_IsVACBanned: Boolean; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamApps <> nil) and Assigned(pApps_BIsVACBanned) then
  begin
    try
      Result := pApps_BIsVACBanned(gISteamApps) <> ByteBool(False);
      Exit;
    except
    end;
  end;
  Result := False;
end;

function Stub_SteamApps_GetCurrentGameLanguage: PAnsiChar; cdecl;
var
  P: PAnsiChar;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamApps <> nil) and Assigned(pApps_GetCurrentGameLanguage) then
  begin
    try
      P := pApps_GetCurrentGameLanguage(gISteamApps);
      if (P <> nil) and (P^ <> #0) then
      begin
        Result := P;
        Exit;
      end;
    except
    end;
  end;
  SyncCachedStrings;
  Result := PAnsiChar(gCachedLanguage);
end;

function Stub_SteamApps_GetAvailableGameLanguages: PAnsiChar; cdecl;
var
  P: PAnsiChar;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamApps <> nil) and Assigned(pApps_GetAvailableGameLanguages) then
  begin
    try
      P := pApps_GetAvailableGameLanguages(gISteamApps);
      if (P <> nil) and (P^ <> #0) then
      begin
        Result := P;
        Exit;
      end;
    except
    end;
  end;
  SyncCachedStrings;
  Result := PAnsiChar(gCachedAvailableLanguages);
end;

function Stub_SteamApps_IsSubscribedApp(AppID: Integer): Boolean; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamApps <> nil) and Assigned(pApps_BIsSubscribedApp) then
  begin
    try
      Result := pApps_BIsSubscribedApp(gISteamApps, Cardinal(AppID)) <> ByteBool(False);
      Exit;
    except
    end;
  end;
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
  if (gStatus.Mode = sbmSteamApi64) and (gISteamApps <> nil) and Assigned(pApps_GetEarliestPurchaseUnixTime) then
  begin
    try
      Result := Integer(pApps_GetEarliestPurchaseUnixTime(gISteamApps, Cardinal(AppID)));
      Exit;
    except
    end;
  end;
  if AppID = 0 then ;
  Result := 0;
end;

function Stub_SteamApps_IsSubscribedFromFreeWeekend: Boolean; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamApps <> nil) and Assigned(pApps_BIsSubscribedFromFreeWeekend) then
  begin
    try
      Result := pApps_BIsSubscribedFromFreeWeekend(gISteamApps) <> ByteBool(False);
      Exit;
    except
    end;
  end;
  Result := False;
end;

function Stub_SteamApps_GetDLCCount: Integer; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamApps <> nil) and Assigned(pApps_GetDLCCount) then
  begin
    try
      Result := pApps_GetDLCCount(gISteamApps);
      Exit;
    except
    end;
  end;
  Result := 0;
end;

function Stub_SteamApps_GetDLCDataByIndex(IDLC: Integer; AppID: PInteger;
  IsAvailable: PBoolean; Name: PAnsiChar; NameBufferSize: Integer): Boolean; cdecl;
var
  NativeAppID: Cardinal;
  NativeAvail: ByteBool;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamApps <> nil) and Assigned(pApps_BGetDLCDataByIndex) then
  begin
    try
      NativeAppID := 0;
      NativeAvail := False;
      Result := pApps_BGetDLCDataByIndex(gISteamApps, IDLC, @NativeAppID, @NativeAvail,
        Name, NameBufferSize) <> ByteBool(False);
      if AppID <> nil then AppID^ := Integer(NativeAppID);
      if IsAvailable <> nil then IsAvailable^ := NativeAvail <> ByteBool(False);
      Exit;
    except
    end;
  end;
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
  if (gStatus.Mode = sbmSteamApi64) and (gISteamApps <> nil) and Assigned(pApps_GetAppInstallDir) then
  begin
    try
      Result := Integer(pApps_GetAppInstallDir(gISteamApps, Cardinal(AppID), Folder, Cardinal(FolderBufferSize)));
      Exit;
    except
    end;
  end;
  if AppID = 0 then ;
  Dir := gConfig.InstallDir;
  if Dir = '' then
    Dir := GetExeDirectory;
  Result := CopyAnsiToBuffer(Dir, Folder, FolderBufferSize);
end;

function Stub_SteamApps_IsAppInstalled(AppID: Integer): Boolean; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamApps <> nil) and Assigned(pApps_BIsAppInstalled) then
  begin
    try
      Result := pApps_BIsAppInstalled(gISteamApps, Cardinal(AppID)) <> ByteBool(False);
      Exit;
    except
    end;
  end;
  Result := (Cardinal(AppID) = gConfig.AppID) and gConfig.OfflineReportSubscribed;
end;

function Stub_SteamApps_GetAppOwner: TSteamID; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamApps <> nil) and Assigned(pApps_GetAppOwner) then
  begin
    try
      Result := UInt64ToSteamID(pApps_GetAppOwner(gISteamApps));
      Exit;
    except
    end;
  end;
  Result := gConfig.LocalSteamID;
end;

function Stub_SteamApps_GetLaunchQueryParam(Key: PAnsiChar): PAnsiChar; cdecl;
var
  P: PAnsiChar;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamApps <> nil) and Assigned(pApps_GetLaunchQueryParam) then
  begin
    try
      P := pApps_GetLaunchQueryParam(gISteamApps, Key);
      if P <> nil then
      begin
        Result := P;
        Exit;
      end;
    except
    end;
  end;
  if Key = nil then ;
  Result := PAnsiChar(gCachedEmpty);
end;

{ --- ISteamFriends Stubs / Native Delegation --- }

function Stub_SteamFriends_GetPersonaName: PAnsiChar; cdecl;
var
  P: PAnsiChar;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamFriends <> nil) and Assigned(pFriends_GetPersonaName) then
  begin
    try
      P := pFriends_GetPersonaName(gISteamFriends);
      if (P <> nil) and (P^ <> #0) then
      begin
        Result := P;
        Exit;
      end;
    except
    end;
  end;
  SyncCachedStrings;
  Result := PAnsiChar(gCachedPersonaName);
end;

function Stub_SteamFriends_SetPersonaName(Name: PAnsiChar): Integer; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamFriends <> nil) and Assigned(pFriends_SetPersonaName) then
  begin
    try
      Result := Integer(pFriends_SetPersonaName(gISteamFriends, Name));
      Exit;
    except
    end;
  end;
  if Name <> nil then
  begin
    gConfig.PersonaName := AnsiString(Name);
    SyncCachedStrings;
  end;
  Result := 0;
end;

function Stub_SteamFriends_GetPersonaState: Integer; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamFriends <> nil) and Assigned(pFriends_GetPersonaState) then
  begin
    try
      Result := pFriends_GetPersonaState(gISteamFriends);
      Exit;
    except
    end;
  end;
  Result := 0; { k_EPersonaStateOffline }
end;

function Stub_SteamFriends_GetFriendCount(FriendFlags: Integer): Integer; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamFriends <> nil) and Assigned(pFriends_GetFriendCount) then
  begin
    try
      Result := pFriends_GetFriendCount(gISteamFriends, FriendFlags);
      Exit;
    except
    end;
  end;
  if FriendFlags = 0 then ;
  Result := 0;
end;

function Stub_SteamFriends_GetFriendByIndex(FriendIndex, FriendFlags: Integer): TSteamID; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamFriends <> nil) and Assigned(pFriends_GetFriendByIndex) then
  begin
    try
      Result := UInt64ToSteamID(pFriends_GetFriendByIndex(gISteamFriends, FriendIndex, FriendFlags));
      Exit;
    except
    end;
  end;
  if (FriendIndex = 0) and (FriendFlags = 0) then ;
  FillChar(Result, SizeOf(Result), 0);
end;

function Stub_SteamFriends_GetFriendPersonaName(FriendID: Int64): PAnsiChar; cdecl;
var
  P: PAnsiChar;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamFriends <> nil) and Assigned(pFriends_GetFriendPersonaName) then
  begin
    try
      P := pFriends_GetFriendPersonaName(gISteamFriends, UInt64(FriendID));
      if P <> nil then
      begin
        Result := P;
        Exit;
      end;
    except
    end;
  end;
  if FriendID = 0 then ;
  Result := PAnsiChar(gCachedEmpty);
end;

function Stub_SteamFriends_HasFriend(FriendID: Int64; FriendFlags: Integer): Boolean; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamFriends <> nil) and Assigned(pFriends_HasFriend) then
  begin
    try
      Result := pFriends_HasFriend(gISteamFriends, UInt64(FriendID), FriendFlags) <> ByteBool(False);
      Exit;
    except
    end;
  end;
  if (FriendID = 0) and (FriendFlags = 0) then ;
  Result := False;
end;

{ --- ISteamMatchmaking Stubs / Native Delegation --- }

function Stub_SteamMatchmaking_RequestLobbyList: UInt64; cdecl;
begin
  Result := Steam64RequestLobbyList;
end;

function Stub_SteamMatchmaking_CreateLobby(LobbyType: TLobbyType; MaxMembers: Integer): UInt64; cdecl;
begin
  Result := Steam64CreateLobby(LobbyType, MaxMembers);
end;

function Stub_SteamMatchmaking_JoinLobby(LobbyID: UInt64): UInt64; cdecl;
begin
  Result := Steam64JoinLobby(UInt64ToSteamID(LobbyID));
end;

procedure Stub_SteamMatchmaking_LeaveLobby(LobbyID: UInt64); cdecl;
begin
  Steam64LeaveLobby(UInt64ToSteamID(LobbyID));
end;

function Stub_SteamMatchmaking_InviteUserToLobby(LobbyID, InviteeID: UInt64): Boolean; cdecl;
begin
  Result := Steam64InviteUserToLobby(UInt64ToSteamID(LobbyID), UInt64ToSteamID(InviteeID));
end;

function Stub_SteamMatchmaking_GetNumLobbyMembers(LobbyID: UInt64): Integer; cdecl;
begin
  Result := Steam64GetNumLobbyMembers(UInt64ToSteamID(LobbyID));
end;

function Stub_SteamMatchmaking_GetLobbyMemberByIndex(LobbyID: UInt64; MemberIdx: Integer): TSteamID; cdecl;
begin
  Result := Steam64GetLobbyMemberByIndex(UInt64ToSteamID(LobbyID), MemberIdx);
end;

function Stub_SteamMatchmaking_GetLobbyByIndex(LobbyIdx: Integer): TSteamID; cdecl;
begin
  Result := Steam64GetLobbyByIndex(LobbyIdx);
end;

function Stub_SteamMatchmaking_GetLobbyData(LobbyID: UInt64; Key: PAnsiChar): PAnsiChar; cdecl;
var
  P: PAnsiChar;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamMatchmaking <> nil) and Assigned(pMM_GetLobbyData) then
  begin
    try
      P := pMM_GetLobbyData(gISteamMatchmaking, LobbyID, Key);
      if P <> nil then
      begin
        Result := P;
        Exit;
      end;
    except
    end;
  end;
  if (LobbyID = 0) and (Key = nil) then ;
  Result := PAnsiChar(gCachedEmpty);
end;

function Stub_SteamMatchmaking_SetLobbyData(LobbyID: UInt64; Key, Value: PAnsiChar): Boolean; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamMatchmaking <> nil) and Assigned(pMM_SetLobbyData) then
  begin
    try
      Result := pMM_SetLobbyData(gISteamMatchmaking, LobbyID, Key, Value) <> ByteBool(False);
      Exit;
    except
    end;
  end;
  if (LobbyID = 0) and (Key = nil) and (Value = nil) then ;
  Result := False;
end;

function Stub_SteamMatchmaking_GetLobbyOwner(LobbyID: UInt64): TSteamID; cdecl;
begin
  Result := Steam64GetLobbyOwner(UInt64ToSteamID(LobbyID));
end;

function Stub_SteamMatchmaking_SetLobbyJoinable(LobbyID: UInt64; Joinable: Boolean): Boolean; cdecl;
begin
  Result := Steam64SetLobbyJoinable(UInt64ToSteamID(LobbyID), Joinable);
end;

function Stub_SteamMatchmaking_SetLobbyMemberLimit(LobbyID: UInt64; MaxMembers: Integer): Boolean; cdecl;
begin
  Result := Steam64SetLobbyMemberLimit(UInt64ToSteamID(LobbyID), MaxMembers);
end;

function Stub_SteamMatchmaking_GetLobbyMemberLimit(LobbyID: UInt64): Integer; cdecl;
begin
  Result := Steam64GetLobbyMemberLimit(UInt64ToSteamID(LobbyID));
end;

{ --- ISteamNetworking Stubs / Native Delegation --- }

function Stub_SteamNetworking_SendP2PPacket(RemoteID: UInt64; Data: Pointer;
  DataBytes: Cardinal; SendType: Integer; Channel: Integer): Boolean; cdecl;
begin
  Result := Steam64SendP2PPacket(UInt64ToSteamID(RemoteID), Data, DataBytes, SendType, Channel);
end;

function Stub_SteamNetworking_IsP2PPacketAvailable(MsgSize: PCardinal; Channel: Integer): Boolean; cdecl;
var
  Sz: Cardinal;
begin
  Sz := 0;
  Result := Steam64IsP2PPacketAvailable(Sz, Channel);
  if MsgSize <> nil then
    MsgSize^ := Sz;
end;

function Stub_SteamNetworking_ReadP2PPacket(Dest: Pointer; DestSize: Cardinal;
  MsgSize: PCardinal; RemoteID: PSteamUInt64; Channel: Integer): Boolean; cdecl;
var
  Sz: Cardinal;
  RemID: TSteamID;
begin
  Sz := 0;
  Result := Steam64ReadP2PPacket(Dest, DestSize, Sz, RemID, Channel);
  if MsgSize <> nil then
    MsgSize^ := Sz;
  if RemoteID <> nil then
    RemoteID^ := SteamIDToUInt64(RemID);
end;

function Stub_SteamNetworking_AcceptP2PSessionWithUser(RemoteID: UInt64): Boolean; cdecl;
begin
  Result := Steam64AcceptP2PSessionWithUser(UInt64ToSteamID(RemoteID));
end;

function Stub_SteamNetworking_CloseP2PSessionWithUser(RemoteID: UInt64): Boolean; cdecl;
begin
  Result := Steam64CloseP2PSessionWithUser(UInt64ToSteamID(RemoteID));
end;

{ --- ISteamUserStats Stubs / Native Delegation --- }

function Stub_SteamUserStats_RequestCurrentStats: Boolean; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUserStats <> nil) and Assigned(pStats_RequestCurrentStats) then
  begin
    try
      Result := pStats_RequestCurrentStats(gISteamUserStats) <> ByteBool(False);
      Exit;
    except
    end;
  end;
  Result := False;
end;

function Stub_SteamUserStats_GetStatInt32(Name: PAnsiChar; var Data: Integer): Boolean; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUserStats <> nil) and Assigned(pStats_GetStatInt32) then
  begin
    try
      Result := pStats_GetStatInt32(gISteamUserStats, Name, @Data) <> ByteBool(False);
      Exit;
    except
    end;
  end;
  if Name = nil then ;
  Data := 0;
  Result := False;
end;

function Stub_SteamUserStats_GetStatFloat(Name: PAnsiChar; var Data: Single): Boolean; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUserStats <> nil) and Assigned(pStats_GetStatFloat) then
  begin
    try
      Result := pStats_GetStatFloat(gISteamUserStats, Name, @Data) <> ByteBool(False);
      Exit;
    except
    end;
  end;
  if Name = nil then ;
  Data := 0.0;
  Result := False;
end;

function Stub_SteamUserStats_SetStatInt32(Name: PAnsiChar; var Value: Integer): Boolean; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUserStats <> nil) and Assigned(pStats_SetStatInt32) then
  begin
    try
      Result := pStats_SetStatInt32(gISteamUserStats, Name, Value) <> ByteBool(False);
      Exit;
    except
    end;
  end;
  if (Name = nil) and (Value = 0) then ;
  Result := False;
end;

function Stub_SteamUserStats_SetStatFloat(Name: PAnsiChar; var Value: Single): Boolean; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUserStats <> nil) and Assigned(pStats_SetStatFloat) then
  begin
    try
      Result := pStats_SetStatFloat(gISteamUserStats, Name, Value) <> ByteBool(False);
      Exit;
    except
    end;
  end;
  if (Name = nil) and (Value = 0.0) then ;
  Result := False;
end;

function Stub_SteamUserStats_GetAchievement(Name: PAnsiChar; var Achieved: Boolean): Boolean; cdecl;
var
  NativeAch: ByteBool;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUserStats <> nil) and Assigned(pStats_GetAchievement) then
  begin
    try
      NativeAch := False;
      Result := pStats_GetAchievement(gISteamUserStats, Name, @NativeAch) <> ByteBool(False);
      Achieved := NativeAch <> ByteBool(False);
      Exit;
    except
    end;
  end;
  if Name = nil then ;
  Achieved := False;
  Result := False;
end;

function Stub_SteamUserStats_SetAchievement(Name: PAnsiChar): Boolean; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUserStats <> nil) and Assigned(pStats_SetAchievement) then
  begin
    try
      Result := pStats_SetAchievement(gISteamUserStats, Name) <> ByteBool(False);
      Exit;
    except
    end;
  end;
  if Name = nil then ;
  Result := False;
end;

function Stub_SteamUserStats_ClearAchievement(Name: PAnsiChar): Boolean; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUserStats <> nil) and Assigned(pStats_ClearAchievement) then
  begin
    try
      Result := pStats_ClearAchievement(gISteamUserStats, Name) <> ByteBool(False);
      Exit;
    except
    end;
  end;
  if Name = nil then ;
  Result := False;
end;

function Stub_SteamUserStats_StoreStats: Boolean; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUserStats <> nil) and Assigned(pStats_StoreStats) then
  begin
    try
      Result := pStats_StoreStats(gISteamUserStats) <> ByteBool(False);
      Exit;
    except
    end;
  end;
  Result := False;
end;

function Stub_SteamUserStats_GetNumAchievements: Integer; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUserStats <> nil) and Assigned(pStats_GetNumAchievements) then
  begin
    try
      Result := Integer(pStats_GetNumAchievements(gISteamUserStats));
      Exit;
    except
    end;
  end;
  Result := 0;
end;

function Stub_SteamUserStats_GetAchievementName(Achievement: Integer): PAnsiChar; cdecl;
var
  P: PAnsiChar;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUserStats <> nil) and Assigned(pStats_GetAchievementName) then
  begin
    try
      P := pStats_GetAchievementName(gISteamUserStats, Cardinal(Achievement));
      if P <> nil then
      begin
        Result := P;
        Exit;
      end;
    except
    end;
  end;
  if Achievement = 0 then ;
  Result := PAnsiChar(gCachedEmpty);
end;

{ --- ISteamUGC Stubs / Native Delegation --- }

function Stub_SteamUGC_GetNumSubscribedItems: Cardinal; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUGC <> nil) and Assigned(pUGC_GetNumSubscribedItems) then
  begin
    try
      Result := pUGC_GetNumSubscribedItems(gISteamUGC, ByteBool(False));
      Exit;
    except
    end;
  end;
  Result := 0;
end;

function Stub_SteamUGC_GetSubscribedItems(Items: Pointer; Capacity: Cardinal): Cardinal; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUGC <> nil) and Assigned(pUGC_GetSubscribedItems) then
  begin
    try
      Result := pUGC_GetSubscribedItems(gISteamUGC, Items, Capacity, ByteBool(False));
      Exit;
    except
    end;
  end;
  if (Items = nil) and (Capacity = 0) then ;
  Result := 0;
end;

function Stub_SteamUGC_GetItemState(ID: UInt64): Cardinal; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUGC <> nil) and Assigned(pUGC_GetItemState) then
  begin
    try
      Result := pUGC_GetItemState(gISteamUGC, ID);
      Exit;
    except
    end;
  end;
  if ID = 0 then ;
  Result := 0;
end;

function Stub_SteamUGC_GetItemInstallInfo(ID: UInt64; var SizeOnDisk: UInt64;
  Folder: PAnsiChar; Capacity: Cardinal; var TimeStamp: Cardinal): Boolean; cdecl;
begin
  if (Folder <> nil) and (Capacity > 0) then
    FillChar(Folder^, Capacity, 0);
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUGC <> nil) and Assigned(pUGC_GetItemInstallInfo) then
  begin
    try
      Result := pUGC_GetItemInstallInfo(gISteamUGC, ID, @SizeOnDisk, Folder,
        Capacity, @TimeStamp) <> ByteBool(False);
      Exit;
    except
    end;
  end;
  if ID = 0 then ;
  SizeOnDisk := 0;
  TimeStamp := 0;
  Result := False;
end;

function Stub_SteamUGC_RequestUGCDetails(ID: UInt64; MaxAgeSeconds: Cardinal): UInt64; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUGC <> nil) and Assigned(pUGC_RequestUGCDetails) then
  begin
    try
      Result := pUGC_RequestUGCDetails(gISteamUGC, ID, MaxAgeSeconds);
      Exit;
    except
    end;
  end;
  if (ID = 0) and (MaxAgeSeconds = 0) then ;
  Result := 0;
end;

function Stub_SteamUGC_CreateItem(ConsumerAppID: Cardinal; FileType: EWorkshopFileType): UInt64; cdecl;
begin
  if (ConsumerAppID = 0) and (Ord(FileType) = 0) then ;
  Result := 0;
end;

function Stub_SteamUGC_StartItemUpdate(AppID: Cardinal; ID: UInt64): UInt64; cdecl;
begin
  if (AppID = 0) and (ID = 0) then ;
  Result := 0;
end;

function Stub_SteamUGC_SetItemTitle(Handle: UInt64; Title: PAnsiChar): Boolean; cdecl;
begin
  if (Handle = 0) and (Title = nil) then ;
  Result := False;
end;

function Stub_SteamUGC_SetItemDescription(Handle: UInt64; Description: PAnsiChar): Boolean; cdecl;
begin
  if (Handle = 0) and (Description = nil) then ;
  Result := False;
end;

function Stub_SteamUGC_SetItemVisibility(Handle: UInt64; Visibility: Integer): Boolean; cdecl;
begin
  if (Handle = 0) and (Visibility = 0) then ;
  Result := False;
end;

function Stub_SteamUGC_SetItemTags(Handle: UInt64; Tags: PSteamParamStringArray): Boolean; cdecl;
begin
  if (Handle = 0) and (Tags = nil) then ;
  Result := False;
end;

function Stub_SteamUGC_SetItemContent(Handle: UInt64; Folder: PAnsiChar): Boolean; cdecl;
begin
  if (Handle = 0) and (Folder = nil) then ;
  Result := False;
end;

function Stub_SteamUGC_SetItemPreview(Handle: UInt64; FileName: PAnsiChar): Boolean; cdecl;
begin
  if (Handle = 0) and (FileName = nil) then ;
  Result := False;
end;

function Stub_SteamUGC_SubmitItemUpdate(Handle: UInt64; Note: PAnsiChar): UInt64; cdecl;
begin
  if (Handle = 0) and (Note = nil) then ;
  Result := 0;
end;

function Stub_SteamUGC_GetItemUpdateProgress(Handle: UInt64; var Done, Total: UInt64): Integer; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUGC <> nil) and Assigned(pUGC_GetItemUpdateProgress) then
  begin
    try
      Result := pUGC_GetItemUpdateProgress(gISteamUGC, Handle, @Done, @Total);
      Exit;
    except
    end;
  end;
  if Handle = 0 then ;
  Done := 0;
  Total := 0;
  Result := 0;
end;

function Stub_SteamUGC_SubscribeItem(ID: UInt64): UInt64; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUGC <> nil) and Assigned(pUGC_SubscribeItem) then
  begin
    try
      Result := pUGC_SubscribeItem(gISteamUGC, ID);
      Exit;
    except
    end;
  end;
  if ID = 0 then ;
  Result := 0;
end;

function Stub_SteamUGC_UnsubscribeItem(ID: UInt64): UInt64; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUGC <> nil) and Assigned(pUGC_UnsubscribeItem) then
  begin
    try
      Result := pUGC_UnsubscribeItem(gISteamUGC, ID);
      Exit;
    except
    end;
  end;
  if ID = 0 then ;
  Result := 0;
end;

function Stub_SteamUtils_ShowGamepadTextInput(InputMode: TGamepadTextInputMode;
  LineInputMode: TGamepadTextInputLineMode; Description: PAnsiChar; CharMax: Integer;
  ExistingText: PAnsiChar): Boolean; cdecl;
begin
  if (Ord(InputMode) = 0) and (Ord(LineInputMode) = 0) and (Description = nil) and
     (CharMax = 0) and (ExistingText = nil) then ;
  Result := False;
end;

function Stub_SteamUtils_GetEnteredGamepadTextLength: Integer; cdecl;
begin
  Result := 0;
end;

function Stub_SteamUtils_GetEnteredGamepadTextInput(Text: PAnsiChar; CText: Integer): Boolean; cdecl;
begin
  if (Text <> nil) and (CText > 0) then
    Text^ := #0;
  Result := False;
end;

function Stub_SteamUser_InitiateGameConnection(AuthBlob: Pointer; MaxAuthBlob: Integer;
  SteamIDGameServer: Int64; IPServer: Integer; PortServer: Word; Secure: Boolean): Integer; cdecl;
begin
  if (AuthBlob = nil) and (MaxAuthBlob = 0) and (SteamIDGameServer = 0) and
     (IPServer = 0) and (PortServer = 0) and (not Secure) then ;
  Result := 0;
end;

procedure Stub_SteamUser_TerminateGameConnection(IPServer: Integer; PortServer: Word); cdecl;
begin
  if (IPServer = 0) and (PortServer = 0) then ;
end;

procedure Stub_SteamUser_TrackAppUsageEvent(GameID: Int64; AppUsageEvent: Integer; ExtraInfo: PAnsiChar); cdecl;
begin
  if (GameID = 0) and (AppUsageEvent = 0) and (ExtraInfo = nil) then ;
end;

procedure Stub_SteamUser_StartVoiceRecording; cdecl;
begin
end;

procedure Stub_SteamUser_StopVoiceRecording; cdecl;
begin
end;

function Stub_SteamUser_GetAvailableVoice(Compressed, CUncompressed: PInteger;
  UncompressedVoiceDesiredSampleRate: Integer): TVoiceResult; cdecl;
begin
  if Compressed <> nil then Compressed^ := 0;
  if CUncompressed <> nil then CUncompressed^ := 0;
  if UncompressedVoiceDesiredSampleRate = 0 then ;
  Result := TVoiceResult(3); { k_EVoiceResultNoData }
end;

function Stub_SteamUser_GetVoice(WantComp: Boolean; DstBuf: Pointer; CDstBufSiz: Integer;
  BWrt: PInteger; WantUncomp: Boolean; UncompDstBuf: Pointer; CUncompDstBufSiz: Integer;
  NUncompBWrt: PInteger; UncompVceDesSmpRat: Integer): TVoiceResult; cdecl;
begin
  if BWrt <> nil then BWrt^ := 0;
  if NUncompBWrt <> nil then NUncompBWrt^ := 0;
  if (not WantComp) and (DstBuf = nil) and (CDstBufSiz = 0) and (not WantUncomp) and
     (UncompDstBuf = nil) and (CUncompDstBufSiz = 0) and (UncompVceDesSmpRat = 0) then ;
  Result := TVoiceResult(3);
end;

function Stub_SteamUser_DecompressVoice(Compressed: Pointer; CCompressed: Integer;
  DestBuffer: Pointer; DestBufferSize: Integer; BytesWritten: PInteger;
  DesiredSampleRate: Integer): TVoiceResult; cdecl;
begin
  if BytesWritten <> nil then BytesWritten^ := 0;
  if (Compressed = nil) and (CCompressed = 0) and (DestBuffer = nil) and
     (DestBufferSize = 0) and (DesiredSampleRate = 0) then ;
  Result := TVoiceResult(3);
end;

function Stub_SteamUser_GetVoiceOptimalSampleRate: Integer; cdecl;
begin
  Result := 11025;
end;

procedure Stub_SteamUser_AdvertiseGame(SteamIDGameServer: Int64; IPServer: Integer; PortServer: Word); cdecl;
begin
  if (SteamIDGameServer = 0) and (IPServer = 0) and (PortServer = 0) then ;
end;

function Stub_SteamUser_RequestEncryptedAppTicket(DataToInclude: Pointer; CDataToInclude: Integer): Int64; cdecl;
begin
  if (DataToInclude = nil) and (CDataToInclude = 0) then ;
  Result := 0;
end;

function Stub_SteamUser_GetEncryptedAppTicket(Ticket: Pointer; MaxTicket: Integer; CTicket: PInteger): Boolean; cdecl;
begin
  if CTicket <> nil then CTicket^ := 0;
  if (Ticket = nil) and (MaxTicket = 0) then ;
  Result := False;
end;

function Stub_SteamFriends_GetFriendRelationship(FriendID: Int64): Integer; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamFriends <> nil) and Assigned(pFriends_GetFriendRelationship) then
  begin
    try
      Result := pFriends_GetFriendRelationship(gISteamFriends, UInt64(FriendID));
      Exit;
    except
    end;
  end;
  if FriendID = 0 then ;
  Result := 0;
end;

function Stub_SteamFriends_GetFriendPersonaState(FriendID: Int64): Integer; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamFriends <> nil) and Assigned(pFriends_GetFriendPersonaState) then
  begin
    try
      Result := pFriends_GetFriendPersonaState(gISteamFriends, UInt64(FriendID));
      Exit;
    except
    end;
  end;
  if FriendID = 0 then ;
  Result := 0;
end;

function Stub_SteamFriends_GetFriendGamePlayed(FriendID: Int64; Info: Pointer): Boolean; cdecl;
begin
  if (FriendID = 0) and (Info = nil) then ;
  Result := False;
end;

function Stub_SteamFriends_GetFriendPersonaNameHistory(FriendID: Int64; PersonaNameNum: Integer): PAnsiChar; cdecl;
begin
  if (FriendID = 0) and (PersonaNameNum = 0) then ;
  Result := PAnsiChar(gCachedEmpty);
end;

function Stub_SteamFriends_GetPlayerNickname(PlayerID: Int64): PAnsiChar; cdecl;
var
  P: PAnsiChar;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamFriends <> nil) and Assigned(pFriends_GetPlayerNickname) then
  begin
    try
      P := pFriends_GetPlayerNickname(gISteamFriends, UInt64(PlayerID));
      if P <> nil then
      begin
        Result := P;
        Exit;
      end;
    except
    end;
  end;
  if PlayerID = 0 then ;
  Result := PAnsiChar(gCachedEmpty);
end;

function Stub_SteamUserStats_UpdateAvgRateStat(Name: PAnsiChar; Count: Single; SessionLength: Double): Boolean; cdecl;
begin
  if (Name = nil) and (Count = 0.0) and (SessionLength = 0.0) then ;
  Result := False;
end;

function Stub_SteamUserStats_GetAchievementAndUnlockTime(Name: PAnsiChar; var Achieved: Boolean;
  var UnlockTime: Integer): Boolean; cdecl;
begin
  UnlockTime := 0;
  Result := Stub_SteamUserStats_GetAchievement(Name, Achieved);
end;

function Stub_SteamUserStats_GetAchievementIcon(Name: PAnsiChar): Integer; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUserStats <> nil) and Assigned(pStats_GetAchievementIcon) then
  begin
    try
      Result := pStats_GetAchievementIcon(gISteamUserStats, Name);
      Exit;
    except
    end;
  end;
  if Name = nil then ;
  Result := 0;
end;

function Stub_SteamUserStats_GetAchievementDisplayAttribute(Name, Key: PAnsiChar): PAnsiChar; cdecl;
var
  P: PAnsiChar;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUserStats <> nil) and Assigned(pStats_GetAchievementDisplayAttribute) then
  begin
    try
      P := pStats_GetAchievementDisplayAttribute(gISteamUserStats, Name, Key);
      if P <> nil then
      begin
        Result := P;
        Exit;
      end;
    except
    end;
  end;
  if (Name = nil) and (Key = nil) then ;
  Result := PAnsiChar(gCachedEmpty);
end;

function Stub_SteamUserStats_IndicateAchievementProgress(Name: PAnsiChar;
  CurProgress, MaxProgress: Integer): Boolean; cdecl;
begin
  if (gStatus.Mode = sbmSteamApi64) and (gISteamUserStats <> nil) and Assigned(pStats_IndicateAchievementProgress) then
  begin
    try
      Result := pStats_IndicateAchievementProgress(gISteamUserStats, Name,
        Cardinal(CurProgress), Cardinal(MaxProgress)) <> ByteBool(False);
      Exit;
    except
    end;
  end;
  if (Name = nil) and (CurProgress = 0) and (MaxProgress = 0) then ;
  Result := False;
end;

function Stub_SteamUserStats_RequestUserStats(UserID: Int64): Int64; cdecl;
begin
  if UserID = 0 then ;
  Result := 0;
end;

function Stub_SteamUserStats_GetUserStatInt32(UserID: Int64; Name: PAnsiChar; Value: PInteger): Boolean; cdecl;
begin
  if Value <> nil then Value^ := 0;
  if (UserID = 0) and (Name = nil) then ;
  Result := False;
end;

function Stub_SteamUserStats_GetUserStatFloat(UserID: Int64; Name: PAnsiChar; Value: PSingle): Boolean; cdecl;
begin
  if Value <> nil then Value^ := 0.0;
  if (UserID = 0) and (Name = nil) then ;
  Result := False;
end;

function Stub_SteamUserStats_GetUserAchievement(UserID: Int64; Name: PAnsiChar; Achieved: PBoolean): Boolean; cdecl;
begin
  if Achieved <> nil then Achieved^ := False;
  if (UserID = 0) and (Name = nil) then ;
  Result := False;
end;

function Stub_SteamUserStats_GetUserAchievementAndUnlockTime(UserID: Int64; Name: PAnsiChar;
  Achieved: PBoolean; UnlockTime: PInteger): Boolean; cdecl;
begin
  if Achieved <> nil then Achieved^ := False;
  if UnlockTime <> nil then UnlockTime^ := 0;
  if (UserID = 0) and (Name = nil) then ;
  Result := False;
end;

function Stub_SteamUserStats_ResetAllStats(AchievementsToo: Boolean): Boolean; cdecl;
begin
  if not AchievementsToo then ;
  Result := False;
end;

function Stub_SteamUserStats_FindOrCreateLeaderboard(LeaderboardName: PAnsiChar;
  SortMethod: TLeaderboardSortMethod; DisplayType: TLeaderboardDisplayType): Int64; cdecl;
begin
  if (LeaderboardName = nil) and (Ord(SortMethod) = 0) and (Ord(DisplayType) = 0) then ;
  Result := 0;
end;

function Stub_SteamUserStats_FindLeaderboard(LeaderboardName: PAnsiChar): Int64; cdecl;
begin
  if LeaderboardName = nil then ;
  Result := 0;
end;

function Stub_SteamUserStats_GetLeaderboardName(Board: Int64): PAnsiChar; cdecl;
begin
  if Board = 0 then ;
  Result := PAnsiChar(gCachedEmpty);
end;

function Stub_SteamUserStats_GetLeaderboardEntryCount(Board: Int64): Integer; cdecl;
begin
  if Board = 0 then ;
  Result := 0;
end;

function Stub_SteamUserStats_GetLeaderboardSortMethod(Board: Int64): TLeaderboardSortMethod; cdecl;
begin
  if Board = 0 then ;
  Result := TLeaderboardSortMethod(0);
end;

function Stub_SteamUserStats_GetLeaderboardDisplayType(Board: Int64): TLeaderboardDisplayType; cdecl;
begin
  if Board = 0 then ;
  Result := TLeaderboardDisplayType(0);
end;

function Stub_SteamUserStats_DownloadLeaderboardEntries(Board: Int64; Request: TLeaderboardDataRequest;
  FirstIndex, LastIndex: Integer): Int64; cdecl;
begin
  if (Board = 0) and (Ord(Request) = 0) and (FirstIndex = 0) and (LastIndex = 0) then ;
  Result := 0;
end;

function Stub_SteamUserStats_DownloadLeaderboardEntriesForUsers(Board: Int64;
  var Users: TSteamID; Count: Integer): Int64; cdecl;
begin
  if (Board = 0) and (@Users = nil) and (Count = 0) then ;
  Result := 0;
end;

function Stub_SteamUserStats_GetDownloadedLeaderboardEntry(Entries: Int64; Index: Integer;
  var Entry; Details: PInteger; Capacity: Integer): Boolean; cdecl;
begin
  if (Entries = 0) and (Index = 0) and (@Entry = nil) and (Details = nil) and (Capacity = 0) then ;
  Result := False;
end;

function Stub_SteamUserStats_UploadLeaderboardScore(Board: Int64; Method: TLeaderboardUploadScoreMethod;
  Score: Integer; Details: PInteger; Count: Integer): Int64; cdecl;
begin
  if (Board = 0) and (Ord(Method) = 0) and (Score = 0) and (Details = nil) and (Count = 0) then ;
  Result := 0;
end;

function Stub_SteamUserStats_AttachLeaderboardUGC(Board, UGC: Int64): Int64; cdecl;
begin
  if (Board = 0) and (UGC = 0) then ;
  Result := 0;
end;

function Stub_SteamUserStats_GetNumberOfCurrentPlayers: Int64; cdecl;
begin
  Result := 0;
end;

function Stub_SteamUserStats_RequestGlobalAchievementPercentages: Int64; cdecl;
begin
  Result := 0;
end;

function Stub_SteamUserStats_GetMostAchievedAchievementInfo(Name: PAnsiChar; NameBufLen: Integer;
  Percent: PSingle; Achieved: PBoolean): Integer; cdecl;
begin
  if (Name <> nil) and (NameBufLen > 0) then Name^ := #0;
  if Percent <> nil then Percent^ := 0.0;
  if Achieved <> nil then Achieved^ := False;
  Result := -1;
end;

function Stub_SteamUserStats_GetAchievementAchievedPercent(Name: PAnsiChar; var Percent: Single): Boolean; cdecl;
begin
  if Name = nil then ;
  Percent := 0.0;
  Result := False;
end;

function Stub_SteamUserStats_RequestGlobalStats(HistoryDays: Integer): Int64; cdecl;
begin
  if HistoryDays = 0 then ;
  Result := 0;
end;

function Stub_SteamUserStats_GetGlobalStatInt64(StatName: PAnsiChar; var Data: Int64): Boolean; cdecl;
begin
  if StatName = nil then ;
  Data := 0;
  Result := False;
end;

function Stub_SteamUserStats_GetGlobalStatDouble(StatName: PAnsiChar; var Data: Double): Boolean; cdecl;
begin
  if StatName = nil then ;
  Data := 0.0;
  Result := False;
end;

function Stub_SteamUserStats_GetGlobalStatHistoryInt64(StatName: PAnsiChar; var Data: Int64;
  CData: Integer): Integer; cdecl;
begin
  if (StatName = nil) and (Data = 0) and (CData = 0) then ;
  Result := 0;
end;

function Stub_SteamUserStats_GetGlobalStatHistoryDouble(StatName: PAnsiChar; var Data: Double;
  CData: Integer): Integer; cdecl;
begin
  if (StatName = nil) and (Data = 0.0) and (CData = 0) then ;
  Result := 0;
end;

procedure Stub_SteamApps_InstallDLC(AppID: Integer); cdecl;
begin
  if AppID = 0 then ;
end;

procedure Stub_SteamApps_UninstallDLC(AppID: Integer); cdecl;
begin
  if AppID = 0 then ;
end;

procedure Stub_SteamApps_RequestAppProofOfPurchaseKey(AppID: Integer); cdecl;
begin
  if AppID = 0 then ;
end;

function Stub_SteamApps_GetCurrentBetaName(Name: PAnsiChar; NameBufSize: Integer): Boolean; cdecl;
begin
  if (Name <> nil) and (NameBufSize > 0) then Name^ := #0;
  Result := False;
end;

function Stub_SteamApps_MarkContentCorrupt(IsMissingFilesOnly: Boolean): Boolean; cdecl;
begin
  if not IsMissingFilesOnly then ;
  Result := False;
end;

function Stub_SteamApps_GetInstalledDepots(AppID: Integer; Depots: PInteger; MaxDepots: Integer): Integer; cdecl;
begin
  if (AppID = 0) and (Depots = nil) and (MaxDepots = 0) then ;
  Result := 0;
end;

function Stub_SteamAppList_GetNumInstalledApps: Integer; cdecl;
begin
  Result := 0;
end;

function Stub_SteamAppList_GetInstalledApps(AppID: PInteger; UnMaxAppIDs: Integer): Integer; cdecl;
begin
  if (AppID = nil) and (UnMaxAppIDs = 0) then ;
  Result := 0;
end;

function Stub_SteamAppList_GetAppName(NAppID: Integer; Name: PAnsiChar; NameMax: Integer): Integer; cdecl;
begin
  if (Name <> nil) and (NameMax > 0) then Name^ := #0;
  if NAppID = 0 then ;
  Result := -1;
end;

function Stub_SteamAppList_GetAppInstallDir(NAppID: Integer; Directory: PAnsiChar; NameMax: Integer): Integer; cdecl;
begin
  if (Directory <> nil) and (NameMax > 0) then Directory^ := #0;
  if NAppID = 0 then ;
  Result := -1;
end;

function Stub_SteamAppList_GetAppBuildId(NAppID: Integer): Integer; cdecl;
begin
  if NAppID = 0 then ;
  Result := 0;
end;

initialization
  gStartTickMs := GetMonoTickMs;
  gConfig := DefaultSteamStubConfig;
  SyncCachedStrings;
  FillChar(gStatus, SizeOf(gStatus), 0);
  gStatus.Mode := sbmUninitialized;
  gStatus.RejectedDllArch := spaMissing;
  gExplicitShutdown := False;

finalization
  Steam64AppUnload;
  Steam64Shutdown;
end.
