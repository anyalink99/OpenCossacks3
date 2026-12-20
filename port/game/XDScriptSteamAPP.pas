unit XDScriptSteamAPP;
{$I oc3.inc}

{ Steam support of the game script: the steamwrap.dll / steamapp.dll run-time bindings, the DWS script entry
  points registered by RegisterSteamAPPFunctions (0x6F42E0), the 145 cdecl callback adapters of
  TSteamCallbacksManager and the manager itself (VMT 0x6F4224, size 0x2E4).

  PORT notes:
  - The steamwrap export slots (0x904954..0x90511C, untyped Entry<Export> pointers) and the steamwrap/steamapp
    loaders belong to XSteamApp, GameUnit358 and GameUnit404; this unit declares the export signatures and calls
    the slots through them.
  - Script entry points are written with their natural Pascal signatures (the declarations registered with the
    script engine); the native x86 script-call ABI is the script engine's business. }



interface

uses Windows, Classes, SysUtils, OSWMisc, OSWVectorLists, OSWCadencer, dsBase, XDMScript, XProject, OSWMod, debug,
  XSteamApp, GameUnit358, GameUnit402, GameUnit404, OSWGeometry, OSWCrossPlatform, OSWSerializer, XStateMachine;

type
  TSteamHandle = packed record Low, High: Cardinal; end;
  PSteamHandle = ^TSteamHandle;
  PUInt64 = ^UInt64;
  { SteamParamStringArray_t }
  TSteamParamStringArray = record
    Strings: PPAnsiChar;
    NumStrings: Integer;
  end;
  PSteamParamStringArray = ^TSteamParamStringArray;

  TSteamCallbacks = array[0..144] of Pointer;

  { steamwrap export signatures }
  TSystem_SetMiniDumpComment = procedure(msg: PChar); cdecl;
  TSteamUtils_GetSecondsSinceAppActive = function: Integer; cdecl;
  TSteamUtils_GetSecondsSinceComputerActive = function: Integer; cdecl;
  TSteamUtils_GetServerRealTime = function: Integer; cdecl;
  TSteamUtils_GetIPCountry = function: PChar; cdecl;
  TSteamUtils_GetCurrentBatteryPower = function: Byte; cdecl;
  TSteamUtils_GetAppID = function: Integer; cdecl;
  TSteamUtils_IsAPICallCompleted = function(steamapicall: TSteamHandle; failed: Pointer): Boolean; cdecl;
  TSteamUtils_GetAPICallFailureReason = function(steamapicall: TSteamHandle): ShortInt; cdecl;
  TSteamUtils_GetAPICallResult = function(steamapicall: TSteamHandle; callback: Pointer; ccallback: Integer; callbackexpected: Integer; failed: Pointer): Boolean; cdecl;
  TSteamUtils_GetIPCCallCount = function: Integer; cdecl;
  TSteamUtils_SetWarningMessageHook = procedure(fn: Pointer); cdecl;
  TSteamUtils_IsOverlayEnabled = function: Boolean; cdecl;
  TSteamUtils_OverlayNeedsPresent = function: Boolean; cdecl;
  TSteamUtils_ShowGamepadTextInput = function(inputmode: Byte; lineinputmode: Byte; description: PChar; charmax: Integer; existingtext: PChar): Boolean; cdecl;
  TSteamUtils_GetEnteredGamepadTextLength = function: Integer; cdecl;
  TSteamUtils_GetEnteredGamepadTextInput = function(text: PChar; ctext: Integer): Boolean; cdecl;
  TSteamUtils_GetSteamUILanguage = function: PChar; cdecl;
  TSteamUtils_IsSteamRunningInVR = function: Boolean; cdecl;
  TSteamUser_GetSteamUser = function: Integer; cdecl;
  TSteamUser_IsLoggedOn = function: Boolean; cdecl;
  TSteamUser_GetSteamID = function: TSteamHandle; cdecl;
  TSteamUser_InitiateGameConnection = function(authblob: Pointer; maxauthblob: Integer; steamidgameserver: TSteamHandle; ipserver: Integer; portserver: Word; secure: Boolean): Integer; cdecl;
  TSteamUser_TerminateGameConnection = procedure(ipserver: Integer; portserver: Word); cdecl;
  TSteamUser_TrackAppUsageEvent = procedure(gameid: TSteamHandle; appusageevent: Integer; extrainfo: PChar); cdecl;
  TSteamUser_GetUserDataFolder = function(buffer: PChar; cbuffer: Integer): Boolean; cdecl;
  TSteamUser_StartVoiceRecording = procedure; cdecl;
  TSteamUser_StopVoiceRecording = procedure; cdecl;
  TSteamUser_GetVoiceOptimalSampleRate = function: Integer; cdecl;
  TSteamUser_BeginAuthSession = function(authticket: Pointer; cauthticket: Integer; steamid: TSteamHandle): Integer; cdecl;
  TSteamUser_EndAuthSession = procedure(steamid: TSteamHandle); cdecl;
  TSteamUser_CancelAuthTicket = procedure(authticket: Integer); cdecl;
  TSteamUser_UserHasLicenseForApp = function(steamid: TSteamHandle; appid: Integer): Integer; cdecl;
  TSteamUser_IsBehindNAT = function: Boolean; cdecl;
  TSteamUser_AdvertiseGame = procedure(steamidgameserver: TSteamHandle; ipserver: Integer; portserver: Word); cdecl;
  TSteamUser_RequestEncryptedAppTicket = function(datatoinclude: Pointer; cdatatoinclude: Integer): Int64; cdecl;
  TSteamUser_GetPlayerSteamLevel = function: Integer; cdecl;
  TSteamUserStats_RequestCurrentStats = function: Boolean; cdecl;
  TSteamUserStats_GetStatInt32 = function(name: PChar; data: Pointer): Boolean; cdecl;
  TSteamUserStats_GetStatFloat = function(name: PChar; data: Pointer): Boolean; cdecl;
  TSteamUserStats_SetStatInt32 = function(name: PChar; data: Pointer): Boolean; cdecl;
  TSteamUserStats_SetStatFloat = function(name: PChar; data: Pointer): Boolean; cdecl;
  TSteamUserStats_UpdateAvgRateStat = function(name: PChar; countthissession: Single; sessionlength: Double): Boolean; cdecl;
  TSteamUserStats_GetAchievement = function(name: PChar; achieved: Pointer): Boolean; cdecl;
  TSteamUserStats_SetAchievement = function(name: PChar): Boolean; cdecl;
  TSteamUserStats_ClearAchievement = function(name: PChar): Boolean; cdecl;
  TSteamUserStats_GetAchievementAndUnlockTime = function(name: PChar; achieved: Pointer; unlocktime: Pointer): Boolean; cdecl;
  TSteamUserStats_StoreStats = function: Boolean; cdecl;
  TSteamUserStats_GetAchievementIcon = function(name: PChar): Integer; cdecl;
  TSteamUserStats_GetAchievementDisplayAttribute = function(name: PChar; key: PChar): PChar; cdecl;
  TSteamUserStats_IndicateAchievementProgress = function(name: PChar; curprogress: Integer; maxprogress: Integer): Boolean; cdecl;
  TSteamUserStats_GetNumAchievements = function: Integer; cdecl;
  TSteamUserStats_GetAchievementName = function(achievement: Integer): PChar; cdecl;
  TSteamUserStats_GetUserStatInt32 = function(steamiduser: TSteamHandle; name: PChar; data: Pointer): Boolean; cdecl;
  TSteamUserStats_GetUserStatFloat = function(steamiduser: TSteamHandle; name: PChar; data: Pointer): Boolean; cdecl;
  TSteamUserStats_GetUserAchievement = function(steamiduser: TSteamHandle; name: PChar; achieved: Pointer): Boolean; cdecl;
  TSteamUserStats_GetUserAchievementAndUnlockTime = function(steamiduser: TSteamHandle; name: PChar; achieved: Pointer; unlocktime: Pointer): Boolean; cdecl;
  TSteamUserStats_FindOrCreateLeaderboard = function(leaderboardname: PChar; leaderboardsortmethod: Byte; leaderboarddisplaytype: Byte): Int64; cdecl;
  TSteamUserStats_FindLeaderboard = function(leaderboardname: PChar): Int64; cdecl;
  TSteamUserStats_GetLeaderboardName = function(steamleaderboard: TSteamHandle): PChar; cdecl;
  TSteamUserStats_GetLeaderboardEntryCount = function(steamleaderboard: TSteamHandle): Integer; cdecl;
  TSteamUserStats_GetLeaderboardSortMethod = function(steamleaderboard: TSteamHandle): Integer; cdecl;
  TSteamUserStats_GetLeaderboardDisplayType = function(steamleaderboard: TSteamHandle): Integer; cdecl;
  TSteamUserStats_GetDownloadedLeaderboardEntry = function(steamleaderboardentries: TSteamHandle; index: Integer; leaderboardentry: Pointer; details: Pointer; detailsmax: Integer): Boolean; cdecl;
  TSteamUserStats_GetNumberOfCurrentPlayers = function: Int64; cdecl;
  TSteamUserStats_RequestGlobalAchievementPercentages = function: Int64; cdecl;
  TSteamUserStats_GetMostAchievedAchievementInfo = function(name: PChar; namebuflen: Integer; percent: Pointer; achieved: Pointer): Integer; cdecl;
  TSteamUserStats_GetAchievementAchievedPercent = function(name: PChar; percent: Pointer): Boolean; cdecl;
  TSteamUserStats_RequestGlobalStats = function(historydays: Integer): Int64; cdecl;
  TSteamUserStats_GetGlobalStatInt64 = function(statname: PChar; data: Pointer): Boolean; cdecl;
  TSteamUserStats_GetGlobalStatDouble = function(statname: PChar; data: Pointer): Boolean; cdecl;
  TSteamUserStats_GetGlobalStatHistoryInt64 = function(statname: PChar; data: Pointer; cdata: Integer): Integer; cdecl;
  TSteamUserStats_GetGlobalStatHistoryDouble = function(statname: PChar; data: Pointer; cdata: Integer): Integer; cdecl;
  TSteamFriends_GetPersonaName = function: PChar; cdecl;
  TSteamFriends_SetPersonaName = function(name: PChar): Integer; cdecl;
  TSteamFriends_GetPersonaState = function: Integer; cdecl;
  TSteamFriends_GetFriendByIndex = function(friendindex: Integer; friendflags: Integer): TSteamHandle; cdecl;
  TSteamFriends_GetFriendRelationship = function(friendid: TSteamHandle): Integer; cdecl;
  TSteamFriends_GetFriendPersonaState = function(friendid: TSteamHandle): Integer; cdecl;
  TSteamFriends_GetFriendPersonaName = function(friendid: TSteamHandle): PChar; cdecl;
  TSteamFriends_GetFriendGamePlayed = function(friendid: TSteamHandle; friendgameinfo: Pointer): Boolean; cdecl;
  TSteamFriends_GetFriendPersonaNameHistory = function(friendid: TSteamHandle; personanamenum: Integer): PChar; cdecl;
  TSteamFriends_GetPlayerNickname = function(playerid: TSteamHandle): PChar; cdecl;
  TSteamFriends_HasFriend = function(friendid: TSteamHandle; friendflags: Integer): Boolean; cdecl;
  TSteamApps_IsSubscribed = function: Boolean; cdecl;
  TSteamApps_IsLowViolence = function: Boolean; cdecl;
  TSteamApps_IsCybercafe = function: Boolean; cdecl;
  TSteamApps_IsVACBanned = function: Boolean; cdecl;
  TSteamApps_GetCurrentGameLanguage = function: PChar; cdecl;
  TSteamApps_GetAvailableGameLanguages = function: PChar; cdecl;
  TSteamApps_IsSubscribedFromFreeWeekend = function: Boolean; cdecl;
  TSteamApps_GetDLCCount = function: Integer; cdecl;
  TSteamApps_GetDLCDataByIndex = function(idlc: Integer; appid: Pointer; isavailable: Pointer; name: PChar; namepbuffersize: Integer): Boolean; cdecl;
  TSteamApps_RequestAppProofOfPurchaseKey = procedure(appid: Integer); cdecl;
  TSteamApps_GetCurrentBetaName = function(name: PChar; namepbuffersize: Integer): Boolean; cdecl;
  TSteamApps_GetAppInstallDir = function(appid: Integer; folder: PChar; folderpbuffersize: Integer): Integer; cdecl;
  TSteamApps_GetAppOwner = function: TSteamHandle; cdecl;
  TSteamApps_GetLaunchQueryParam = function(key: PChar): PChar; cdecl;
  TSteamAppList_GetNumInstalledApps = function: Integer; cdecl;
  TSteamAppList_GetAppName = function(nappid: Integer; name: PChar; namemax: Integer): Integer; cdecl;
  TSteamAppList_GetAppInstallDir = function(nappid: Integer; directory: PChar; namemax: Integer): Integer; cdecl;
  TSteamApps_MarkContentCorrupt = function(ismissingfilesonly: Boolean): Boolean; cdecl;
  TSteamApps_IsAppInstalled = function(appid: Integer): Boolean; cdecl;
  TSteamFriends_GetFriendCount = function(friendflags: Integer): Integer; cdecl;
  TSteamApps_IsSubscribedApp = function(appid: Integer): Boolean; cdecl;
  TSteamApps_GetEarliestPurchaseUnixTime = function(appid: Integer): Integer; cdecl;
  TSteamApps_IsDlcInstalled = function(appid: Integer): Boolean; cdecl;
  TSteamAppList_GetAppBuildId = function(nappid: Integer): Integer; cdecl;
  TSystem_RestartAppIfNecessary = function(ownappid: Integer): Boolean; cdecl;
  TSteamUserStats_ResetAllStats = function(achievementstoo: Boolean): Boolean; cdecl;
  TSteamApps_InstallDLC = procedure(appid: Integer); cdecl;
  TSteamApps_UninstallDLC = procedure(appid: Integer); cdecl;
  TSteamUtils_SetOverlayNotificationPosition = procedure(notificationposition: Byte); cdecl;
  TSystem_InitWrapper = function: Boolean; cdecl;
  TSystem_ShutdownWrapper = procedure; cdecl;
  TSystem_IsSteamRunning = function: Boolean; cdecl;
  TSystem_WriteMiniDump = procedure(StructuredExceptionCode: Integer; ExceptionInfo: Pointer; BuildID: Integer); cdecl;
  TSystem_RunCallbacks = procedure; cdecl;
  TSystem_RegisterCallbacks = procedure(Callbacks: TSteamCallbacks); cdecl;
  TSteamUtils_GetConnectedUniverse = function: Integer; cdecl;
  TSteamUtils_GetImageSize = function(Image: Integer; Width, Height: PInteger): Boolean; cdecl;
  TSteamUtils_GetImageRGBA = function(Image: Integer; Dest: Pointer; DestBufferSize: Integer): Boolean; cdecl;
  TSteamUser_GetAvailableVoice = function(Compressed, Uncompressed: PInteger; DesiredSampleRate: Integer): Integer; cdecl;
  TSteamUser_GetVoice = function(WantCompressed: Boolean; DestBuffer: Pointer; DestBufferSize: Integer; BytesWritten: PInteger; WantUncompressed: Boolean; UncompressedDestBuffer: Pointer; UncompressedDestBufferSize: Integer; UncompressedBytesWritten: PInteger; DesiredSampleRate: Integer): Integer; cdecl;
  TSteamUser_DecompressVoice = function(Compressed: Pointer; CompressedSize: Integer; DestBuffer: Pointer; DestBufferSize: Integer; BytesWritten: PInteger; DesiredSampleRate: Integer): Integer; cdecl;
  TSteamUser_GetAuthSessionTicket = function(Ticket: Pointer; MaxTicket: Integer; TicketSize: PInteger): Integer; cdecl;
  TSteamUser_GetEncryptedAppTicket = function(Ticket: Pointer; MaxTicket: Integer; TicketSize: PInteger): Boolean; cdecl;
  TSteamUser_GetGameBadgeLevel = function(Series: Integer; Foil: Boolean): Integer; cdecl;
  TSteamUserStats_RequestUserStats = function(SteamIDUser: Int64): Int64; cdecl;
  TSteamUserStats_DownloadLeaderboardEntries = function(Leaderboard: Int64; Request: Byte; RangeStart, RangeEnd: Integer): Int64; cdecl;
  TSteamUserStats_DownloadLeaderboardEntriesForUsers = function(Leaderboard: Int64; Users: Integer; UsersCount: Integer): Int64; cdecl;
  TSteamUserStats_UploadLeaderboardScore = function(Leaderboard: Int64; Method: Byte; Score: Integer; ScoreDetails: Integer; ScoreDetailsCount: Integer): Int64; cdecl;
  TSteamUserStats_AttachLeaderboardUGC = function(Leaderboard: Int64; UGC: Int64): Int64; cdecl;
  TSteamUGC_RequestUGCDetails = function(PublishedFileID: UInt64; MaxAgeSeconds: Integer): Int64; cdecl;
  TSteamUGC_StartItemUpdate = function(ConsumerAppID: Integer; PublishedFileID: UInt64): Int64; cdecl;
  TSteamUGC_SetItemTitle = function(Handle: Int64; Text: PAnsiChar): Boolean; cdecl;
  TSteamUGC_SetItemDescription = function(Handle: Int64; Text: PAnsiChar): Boolean; cdecl;
  TSteamUGC_SetItemVisibility = function(Handle: Int64; Value: Integer): Boolean; cdecl;
  TSteamUGC_SetItemTags = function(Handle: Int64; Tags: PSteamParamStringArray): Boolean; cdecl;
  TSteamUGC_SetItemContent = function(Handle: Int64; Text: PAnsiChar): Boolean; cdecl;
  TSteamUGC_SetItemPreview = function(Handle: Int64; Text: PAnsiChar): Boolean; cdecl;
  TSteamUGC_SubmitItemUpdate = function(Handle: Int64; ChangeNote: PAnsiChar): Int64; cdecl;
  TSteamUGC_GetItemUpdateProgress = function(Handle: Int64; BytesProcessed, BytesTotal: PUInt64): Integer; cdecl;
  TSteamUGC_SubscribeItem = function(PublishedFileID: UInt64): Int64; cdecl;
  TSteamUGC_GetNumSubscribedItems = function: Integer; cdecl;
  TSteamUGC_GetSubscribedItems = function(Items: PUInt64; MaxEntries: Integer): Integer; cdecl;
  TSteamUGC_GetItemState = function(PublishedFileID: UInt64): Integer; cdecl;
  TSteamUGC_GetItemInstallInfo = function(PublishedFileID: UInt64; SizeOnDisk: PUInt64; Folder: PAnsiChar; FolderSize: Integer; TimeStamp: PInteger): Boolean; cdecl;
  TSteamApps_GetInstalledDepots = function(AppID: Integer; Depots: PInteger; MaxDepots: Integer): Integer; cdecl;
  TSteamAppList_GetInstalledApps = function(AppIDs: PInteger; MaxAppIDs: Integer): Integer; cdecl;

{$MINENUMSIZE 4}
  EItemUpdateStatus = (k_EItemUpdateStatusInvalid, k_EItemUpdateStatusPreparingConfig,
    k_EItemUpdateStatusPreparingContent, k_EItemUpdateStatusUploadingContent,
    k_EItemUpdateStatusUploadingPreviewFile, k_EItemUpdateStatusCommittingChanges);
{$MINENUMSIZE 1}

  TArgumentBuffer128 = array[0..127] of Byte;
  TArgumentBuffer256 = array[0..255] of Byte;
  TArgumentBuffer64 = array[0..63] of Byte;
  TArgumentBuffer260 = array[0..259] of Byte;
  TArgumentBuffer400 = array[0..399] of Byte;
  TArgumentBuffer200 = array[0..199] of Byte;
  TArgumentRecord9776 = packed record Storage: array[0..9775] of Byte; end;
  TCallbackInt64Values = array[0..49] of Int64;
  TAchievementName = array[0..127] of AnsiChar;
  TArgumentText129 = array[0..128] of AnsiChar;
  TArgumentBuffer8000 = array[0..7999] of Byte;
  TArgumentText1025 = array[0..1024] of AnsiChar;
  TArgumentText260 = array[0..259] of AnsiChar;
  TArgumentText256 = array[0..255] of AnsiChar;

  { RemoteStorageDownloadUGCResult-like record of callback slot 100 as the native handler 0x703830 reads it }
  TSteamUGCDetailsRecord = packed record
    PublishedFileID: UInt64;               { 0000 }
    Result: Integer;                       { 0008 }
    FileType: Integer;                     { 000C }
    CreatorAppID: Integer;                 { 0010 }
    ConsumerAppID: Integer;                { 0014 }
    Title: array[0..128] of AnsiChar;      { 0018 }
    Description: array[0..7999] of AnsiChar; { 0099 }
    Pad1: array[0..2] of Byte;             { 1FD9 }
    Pad2: array[0..3] of Byte;             { 1FDC }
    OwnerSteamID: UInt64;                  { 1FE0 }
    TimeCreated: Integer;                  { 1FE8 }
    TimeUpdated: Integer;                  { 1FEC }
    TimeAddedToUserList: Integer;          { 1FF0 }
    Visibility: Integer;                   { 1FF4 }
    Banned: Boolean;                       { 1FF8 }
    AcceptedForUse: Boolean;               { 1FF9 }
    TagsTruncated: Boolean;                { 1FFA }
    Tags: array[0..1024] of AnsiChar;      { 1FFB }
    Pad3: array[0..3] of Byte;             { 23FC }
    FileHandle: UInt64;                    { 2400 }
    PreviewFileHandle: UInt64;             { 2408 }
    FileName: array[0..259] of AnsiChar;   { 2410 }
    FileSize: Integer;                     { 2514 }
    PreviewFileSize: Integer;              { 2518 }
    URL: array[0..255] of AnsiChar;        { 251C }
  end;

  { the mod event code passed to FOnModEvent }
  TModEventProc = procedure(Event: Byte) of object;

  { the script registrar: XDMScript passes its registration method (VMT slot 0x30 of the registering object) }
  TScriptRegisterProc = procedure(const Decl: AnsiString; Handler: Pointer) of object;

  TSteamCallbacksManager = class(TOSWCadenceAbleComponent)
  private
    FCallbacksChanged: Boolean;          { 030 }
    FCadencer: TOSWCadencer;             { 034 }
    FCallbacks: TSteamCallbacks;         { 038 }
    FDefaultCallbacks: TPtrList;         { 27C }
    FScriptCallbacks: TPtrList;          { 280 }
    FProgressFunc: TDSBaseObject;        { 284 }
    FPendingMod: TOSWModLib;             { 288 }
    FUpdatingMod: TOSWModLib;            { 28C }
    FUpdateHandle: UInt64;               { 290 }
    FInitialized: Boolean;               { 298 }
    FOnModEvent: TModEventProc;          { 2A0 }
    FUpdateStatus: EItemUpdateStatus;    { 2A8 }
    FBytesProcessed: UInt64;             { 2B0 }
    FBytesTotal: UInt64;                 { 2B8 }
    FCheckSubscriptions: Boolean;        { 2C0 }
    FInstalledCount: Integer;            { 2C4 }
    FSubscribedCount: Integer;           { 2C8 }
    FScript: TObject;                    { 2CC }
    FModEventFunc1: AnsiString;          { 2D0 }
    FModEventFunc2: AnsiString;          { 2D4 }
    FModEventFunc3: AnsiString;          { 2D8 }
    FModEventFunc4: AnsiString;          { 2DC }
    FModEventFunc5: AnsiString;          { 2E0 }
  protected
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function GetProgressFuncName: AnsiString;                           { 0x703CA8 }
    procedure SetProgressFunc(const FuncName: AnsiString);               { 0x703CD0 }
    procedure SetCadencer(Value: TOSWCadencer);                         { 0x703CFC }
    procedure Sub_00890850(const ProgressTime: TProgressTimes); override; { 0x70440C: DoProgress }
    procedure CallProgressFunc;                                         { 0x70444C }
    procedure UpdateCallbacks;                                          { 0x704534 }
    procedure SetCallback(Index: Integer; Proc: Pointer);               { 0x704638 }
    procedure SetupCallback(Index: Integer; Addr: Pointer);             { 0x704658 }
    procedure SetCallbacksAddr(Index: Integer; Addr: Pointer);          { 0x7046A8 }
    function SetCallbacksFunc(Index: Integer; const Func: AnsiString): Boolean; { 0x7046B0 }
    function GetCallbacksPtr(Index: Integer): Pointer;                  { 0x704738 }
    function GetCallbacksAddr(Index: Integer): Pointer;                 { 0x704758 }
    procedure ClearCallbacks;                                           { 0x704778 }
    function IsWorkshopPrepared: Boolean;                               { 0x7047AC }
    function IsWorkshopDownloading: Boolean;                            { 0x7047B4 }
    function IsWorkshopUploading: Boolean;                              { 0x7047C4 }
    procedure PrepareWorkshop(AutoLoad: Boolean; OnModEvent: TModEventProc); { 0x7047DC }
    procedure CallModEventFunc(const FuncName: AnsiString);             { 0x70486C }
    procedure DoModEvent(Event: Byte);                                  { 0x704920 }
    procedure CheckWorkshop;                                            { 0x704A24 }
    function InstallSubscribedItem(const Folder: AnsiString; ItemID: UInt64): Boolean; { 0x704C98 }
    function CheckSubscribedItem(ItemID: UInt64): Boolean;              { 0x704DB0 }
    function LoadWorkshopItems: Integer;                                { 0x704E80 }
    procedure UploadMod(AMod: TOSWModLib);                              { 0x705024 }
    function SubscribeItem(Subscribe: Boolean; ItemID: UInt64): Boolean; { 0x7052F0 }
    function SyncWorkshopItems(Node: TOSWParserStruct): Integer;               { 0x7053B8 }
  end;

var
  SteamwrapInitialized: Boolean;                                      { 8FA4F4 }
  Manager: TSteamCallbacksManager;                                    { 90512C }

procedure RegisterSteamAPPFunctions(Reg: TScriptRegisterProc);        { 0x6F42E0 }

{ script entry points }
function SteamAPPLoad(const LibName: AnsiString): Boolean; stdcall;   { 0x6F896C }
procedure SteamAPPUnload; stdcall;                                    { 0x6F89BC }
function IsSteamAPPLoaded: Boolean; stdcall;                          { 0x6F89C4 }
function SteamAPPInit: Integer; stdcall;                              { 0x6F89CC }
function SteamAPPTriggerAchievements(const List: AnsiString; Delimiter, Quote: AnsiChar): Integer; stdcall; { 0x6F89D4 }
function SteamAPPClearAchievements(const List: AnsiString; Delimiter, Quote: AnsiChar): Integer; stdcall;   { 0x6F89EC }
function SteamwrapInit(const LibName: AnsiString): Boolean; stdcall;  { 0x6F8A04 }
function SteamwrapInitSafe(const LibName: AnsiString; var Error: Integer): Boolean; stdcall; { 0x6F8A94 }
procedure SteamwrapFree; stdcall;                                     { 0x6F8B88 }
function SteamwrapIsLoaded: Boolean; stdcall;                         { 0x6F8BB0 }
function SteamwrapIsSteamRunning: Boolean; stdcall;                   { 0x6F8BB8 }
function SteamwrapInitCallbacksManager: Boolean; stdcall;             { 0x6F8BCC }
procedure SteamwrapWriteMiniDump(StructuredExceptionCode: Integer; var ExceptionInfo: Pointer; BuildID: Integer); stdcall; { 0x6F8C04 }
procedure SteamwrapWarningMessageHookToLog(Val: Boolean); stdcall;    { 0x6F8C54 }
procedure SteamwrapSubscribeCallbacks(Enabled: Boolean); stdcall;     { 0x6F8C88 }
procedure SteamwrapProgressCallbacks; stdcall;                        { 0x6F8CCC }
procedure SteamwrapSetupCallbacks(Index: Integer; const Addr: Pointer); stdcall; { 0x6F8CEC }
procedure SteamwrapSetCallbacksAddr(Index: Integer; Addr: Pointer); stdcall; { 0x6F8D18 }
function SteamwrapSetCallbacksFunc(Index: Integer; const Func: AnsiString): Boolean; stdcall; { 0x6F8D44 }
function SteamwrapGetCallbacksAddr(Index: Integer): Pointer; stdcall; { 0x6F8D74 }
function SteamwrapGetCallbacksPtr(Index: Integer): Pointer; stdcall;  { 0x6F8DA0 }
procedure SteamwrapClearCallbacks; stdcall;                           { 0x6F8DCC }
function SteamwrapGetProgressCallbacks: AnsiString; stdcall;          { 0x6F8DEC }
procedure SteamwrapSetProgressCallbacks(const Val: AnsiString); stdcall; { 0x6F8E20 }
function SteamUniverseName(Universe: Integer): AnsiString;            { 0x6F8E78 }
function SteamwrapGetConnectedUniverse: AnsiString; stdcall;          { 0x6F8F84 }
function SteamwrapGetImageSize(Image: Integer; var Width, Height: Integer): Boolean; stdcall; { 0x6F9004 }
function SteamwrapGetImageRGBA(Image: Integer; var Dest: Pointer; DestBufferSize: Integer): Boolean; stdcall; { 0x6F9034 }
procedure SteamwrapGetSteamIDAcc(var AccountID, AccountInstance, AccountType, Universe: Integer); stdcall; { 0x6F933C }
function SteamwrapGetAccountIDFromSteamID(const SteamID: Pointer): Integer; stdcall;       { 0x6F9400 }
function SteamwrapGetAccountInstanceFromSteamID(const SteamID: Pointer): Integer; stdcall; { 0x6F9418 }
function SteamwrapGetAccountTypeFromSteamID(const SteamID: Pointer): Integer; stdcall;     { 0x6F9430 }
function SteamwrapGetUniverseFromSteamID(const SteamID: Pointer): Integer; stdcall;        { 0x6F9450 }
function SteamwrapGetAvailableVoice(var Compressed, CUncompressed: Integer; UncompressedVoiceDesiredSampleRate: Integer): Integer; stdcall; { 0x6F95A8 }
function SteamwrapGetVoice(WantComp: Boolean; var DstBuf: Pointer; CDstBufSiz: Integer; var BWrt: Integer; WantUncomp: Boolean; var UncompDstBuf: Pointer; CUncompDstBufSiz: Integer; var NUncompBWrt: Integer; UncompVceDesSmpRat: Integer): Integer; stdcall; { 0x6F95D8 }
function SteamwrapDecompressVoice(const Compressed: Pointer; CCompressed: Integer; var DestBuffer: Pointer; DestBufferSize: Integer; var BytesWritten: Integer; DesiredSampleRate: Integer): Integer; stdcall; { 0x6F9624 }
function SteamwrapGetAuthSessionTicket(var Ticket: Pointer; MaxTicket: Integer; var CTicket: Integer): Integer; stdcall; { 0x6F967C }
function SteamwrapGetEncryptedAppTicket(var Ticket: Pointer; MaxTicket: Integer; var CTicket: Integer): Boolean; stdcall; { 0x6F97E4 }
function SteamwrapGetGameBadgeLevel(Series: Integer; Foil: Boolean): Integer; stdcall; { 0x6F9814 }
procedure SteamwrapRequestUserStats(const SteamIDUser: PInt64; var SteamAPICall: PInt64); stdcall; { 0x6F9DDC }
procedure SteamwrapDownloadLeaderboardEntries(const SteamLeaderboard: PInt64; LeaderboardDataRequest, RangeStart, RangeEnd: Integer; var SteamAPICall: PInt64); stdcall; { 0x6FA210 }
procedure SteamwrapDownloadLeaderboardEntriesForUsers(const SteamLeaderboard: PInt64; var Users: Integer; CUsers: Integer; var SteamAPICall: PInt64); stdcall; { 0x6FA264 }
procedure SteamwrapUploadLeaderboardScore(const SteamLeaderboard: PInt64; LeaderboardUploadScoreMethod: Integer; Score: Integer; var ScoreDetails: Integer; ScoreDetailsCount: Integer; var SteamAPICall: PInt64); stdcall; { 0x6FA310 }
procedure SteamwrapAttachLeaderboardUGC(const SteamLeaderboard: PInt64; const UGC: PInt64; var SteamAPICall: PInt64); stdcall; { 0x6FA368 }
function SteamwrapGetInstalledDepots(AppID: Integer; var Depots: Integer; MaxDepots: Integer): Integer; stdcall; { 0x6FAC48 }
function SteamwrapAppListGetInstalledApps(var AppID: Integer; UnMaxAppIDs: Integer): Integer; stdcall; { 0x6FAD7C }
function SteamIsWorkshopPrepared: Boolean; stdcall;                   { 0x6FAE54 }
function SteamIsWorkshopDownloading: Boolean; stdcall;                { 0x6FAE74 }
function SteamIsWorkshopUploading: Boolean; stdcall;                  { 0x6FAE94 }
function SteamPrepareWorkshop(const Loading, AutoUpdate: Boolean): Boolean; stdcall; { 0x6FAEB4 }
function SteamLoadWorkshopItems: Integer; stdcall;                    { 0x6FAF48 }
procedure SteamWorkshopCallback(const SmHnd: Integer; const OnRequestUGCDetails, OnCreateItem, OnSubmitItemUpdate, OnGetItemUpdateProgress, OnWorkshopAutoupdate: AnsiString); stdcall; { 0x6FAF78 }
function SteamSyncWorkshopItems(const Parser: TOSWParserStruct): Integer; stdcall; { 0x6FB008 }
function SteamGetWorkshopAutoupdate: Boolean; stdcall;                { 0x6FB040 }
procedure SteamSetWorkshopAutoupdate(const Val: Boolean); stdcall;    { 0x6FB060 }
function SteamGetWorkshopNumsloaded: Integer; stdcall;                { 0x6FB080 }
function SteamGetWorkshopNumsubscribed: Integer; stdcall;             { 0x6FB098 }
function SteamGetWorkshopCreate: Integer; stdcall;                    { 0x6FB0B0 }
function SteamGetWorkshopUpload: Integer; stdcall;                    { 0x6FB0DC }
function SteamGetWorkshopHandle: Integer; stdcall;                    { 0x6FB108 }
function SteamGetWorkshopUpdStatus: Integer; stdcall;                 { 0x6FB120 }
function SteamGetWorkshopUpdBytesDone: Integer; stdcall;              { 0x6FB138 }
function SteamGetWorkshopUpdBytesTotal: Integer; stdcall;             { 0x6FB198 }
procedure SteamwrapSetMiniDumpComment(const msg: AnsiString); stdcall;
function SteamwrapGetSecondsSinceAppActive: Integer; stdcall;
function SteamwrapGetSecondsSinceComputerActive: Integer; stdcall;
function SteamwrapGetServerRealTime: Integer; stdcall;
function SteamwrapGetIPCountry: AnsiString; stdcall;
function SteamwrapGetCurrentBatteryPower: Integer; stdcall;
function SteamwrapGetAppID: Integer; stdcall;
function SteamwrapIsAPICallCompleted(const steamapicall: Pointer; var failed: Boolean): Boolean; stdcall;
function SteamwrapGetAPICallFailureReason(const steamapicall: Pointer): Integer; stdcall;
function SteamwrapGetAPICallResult(const steamapicall: Pointer; var callback: Pointer; ccallback: Integer; callbackexpected: Integer; var failed: Boolean): Boolean; stdcall;
function SteamwrapGetIPCCallCount: Integer; stdcall;
procedure SteamwrapSetWarningMessageHook(fn: Pointer); stdcall;
function SteamwrapIsOverlayEnabled: Boolean; stdcall;
function SteamwrapOverlayNeedsPresent: Boolean; stdcall;
function SteamwrapShowGamepadTextInput(inputmode: Integer; lineinputmode: Integer; description: AnsiString; charmax: Integer; existingtext: AnsiString): Boolean; stdcall;
function SteamwrapGetEnteredGamepadTextLength: Integer; stdcall;
function SteamwrapGetEnteredGamepadTextInput(text: AnsiString; ctext: Integer): Boolean; stdcall;
function SteamwrapGetSteamUILanguage: AnsiString; stdcall;
function SteamwrapIsSteamRunningInVR: Boolean; stdcall;
function SteamwrapGetSteamUser: Integer; stdcall;
function SteamwrapIsLoggedOn: Boolean; stdcall;
procedure SteamwrapGetSteamID(var steamid: Pointer); stdcall;
function SteamwrapInitiateGameConnection(var authblob: Pointer; maxauthblob: Integer; const steamidgameserver: Pointer; ipserver: Integer; portserver: Integer; secure: Boolean): Integer; stdcall;
procedure SteamwrapTerminateGameConnection(ipserver: Integer; portserver: Integer); stdcall;
procedure SteamwrapTrackAppUsageEvent(const gameid: Pointer; appusageevent: Integer; extrainfo: AnsiString); stdcall;
function SteamwrapGetUserDataFolder(var buffer: AnsiString; cbuffer: Integer): Boolean; stdcall;
procedure SteamwrapStartVoiceRecording; stdcall;
procedure SteamwrapStopVoiceRecording; stdcall;
function SteamwrapGetVoiceOptimalSampleRate: Integer; stdcall;
function SteamwrapBeginAuthSession(const authticket: Pointer; cauthticket: Integer; const steamid: Pointer): Integer; stdcall;
procedure SteamwrapEndAuthSession(const steamid: Pointer); stdcall;
procedure SteamwrapCancelAuthTicket(authticket: Integer); stdcall;
function SteamwrapUserHasLicenseForApp(const steamid: Pointer; appid: Integer): Integer; stdcall;
function SteamwrapIsBehindNAT: Boolean; stdcall;
procedure SteamwrapAdvertiseGame(steamidgameserver: Pointer; ipserver: Integer; portserver: Integer); stdcall;
procedure SteamwrapRequestEncryptedAppTicket(var datatoinclude: Pointer; cdatatoinclude: Integer; var steamapicall: Pointer); stdcall;
function SteamwrapGetPlayerSteamLevel: Integer; stdcall;
function SteamwrapRequestCurrentStats: Boolean; stdcall;
function SteamwrapGetStatInt32(name: AnsiString; var data: Integer): Boolean; stdcall;
function SteamwrapGetStatFloat(name: AnsiString; var data: Single): Boolean; stdcall;
function SteamwrapSetStatInt32(name: AnsiString; data: Integer): Boolean; stdcall;
function SteamwrapSetStatFloat(name: AnsiString; data: Single): Boolean; stdcall;
function SteamwrapUpdateAvgRateStat(name: AnsiString; countthissession: Single; sessionlength: Single): Boolean; stdcall;
function SteamwrapGetAchievement(name: AnsiString; var achieved: Boolean): Boolean; stdcall;
function SteamwrapSetAchievement(name: AnsiString): Boolean; stdcall;
function SteamwrapClearAchievement(name: AnsiString): Boolean; stdcall;
function SteamwrapGetAchievementAndUnlockTime(name: AnsiString; var achieved: Boolean; var unlocktime: Integer): Boolean; stdcall;
function SteamwrapStoreStats: Boolean; stdcall;
function SteamwrapGetAchievementIcon(name: AnsiString): Integer; stdcall;
function SteamwrapGetAchievementDisplayAttribute(name: AnsiString; key: AnsiString): AnsiString; stdcall;
function SteamwrapIndicateAchievementProgress(name: AnsiString; curprogress: Integer; maxprogress: Integer): Boolean; stdcall;
function SteamwrapGetNumAchievements: Integer; stdcall;
function SteamwrapGetAchievementName(achievement: Integer): AnsiString; stdcall;
function SteamwrapGetUserStatInt32(const steamiduser: Pointer; name: AnsiString; var data: Integer): Boolean; stdcall;
function SteamwrapGetUserStatFloat(const steamiduser: Pointer; name: AnsiString; var data: Single): Boolean; stdcall;
function SteamwrapGetUserAchievement(const steamiduser: Pointer; name: AnsiString; var achieved: Boolean): Boolean; stdcall;
function SteamwrapGetUserAchievementAndUnlockTime(const steamiduser: Pointer; name: AnsiString; var achieved: Boolean; var unlocktime: Integer): Boolean; stdcall;
procedure SteamwrapFindOrCreateLeaderboard(leaderboardname: AnsiString; leaderboardsortmethod: Integer; leaderboarddisplaytype: Integer; var steamapicall: Pointer); stdcall;
procedure SteamwrapFindLeaderboard(leaderboardname: AnsiString; var steamapicall: Pointer); stdcall;
function SteamwrapGetLeaderboardName(const steamleaderboard: Pointer): AnsiString; stdcall;
function SteamwrapGetLeaderboardEntryCount(const steamleaderboard: Pointer): Integer; stdcall;
function SteamwrapGetLeaderboardSortMethod(const steamleaderboard: Pointer): Integer; stdcall;
function SteamwrapGetLeaderboardDisplayType(const steamleaderboard: Pointer): Integer; stdcall;
function SteamwrapGetDownloadedLeaderboardEntry(const steamleaderboardentries: Pointer; index: Integer; var leaderboardentry: Pointer; var details: Integer; detailsmax: Integer): Boolean; stdcall;
procedure SteamwrapGetNumberOfCurrentPlayers(var steamapicall: Pointer); stdcall;
procedure SteamwrapRequestGlobalAchievementPercentages(var steamapicall: Pointer); stdcall;
function SteamwrapGetMostAchievedAchievementInfo(var name: AnsiString; namebuflen: Integer; var percent: Single; var achieved: Boolean): Integer; stdcall;
function SteamwrapGetAchievementAchievedPercent(name: AnsiString; var percent: Single): Boolean; stdcall;
procedure SteamwrapRequestGlobalStats(historydays: Integer; var steamapicall: Pointer); stdcall;
function SteamwrapGetGlobalStatInt64(statname: AnsiString; var data: Pointer): Boolean; stdcall;
function SteamwrapGetGlobalStatDouble(statname: AnsiString; var data: Pointer): Boolean; stdcall;
function SteamwrapGetGlobalStatHistoryInt64(statname: AnsiString; var data: Pointer; cdata: Integer): Integer; stdcall;
function SteamwrapGetGlobalStatHistoryDouble(statname: AnsiString; var data: Pointer; cdata: Integer): Integer; stdcall;
function SteamwrapFriendsGetPersonaName: AnsiString; stdcall;
function SteamwrapFriendsSetPersonaName(var name: AnsiString): Integer; stdcall;
function SteamwrapFriendsGetPersonaState: Integer; stdcall;
procedure SteamwrapFriendsGetFriendByIndex(friendindex: Integer; friendflags: Integer; var steamid: Pointer); stdcall;
function SteamwrapFriendsGetFriendRelationship(const friendid: Pointer): Integer; stdcall;
function SteamwrapFriendsGetFriendPersonaState(const friendid: Pointer): Integer; stdcall;
function SteamwrapFriendsGetFriendPersonaName(const friendid: Pointer): AnsiString; stdcall;
function SteamwrapFriendsGetFriendGamePlayed(const friendid: Pointer; var friendgameinfo: Pointer): Boolean; stdcall;
function SteamwrapFriendsGetFriendPersonaNameHistory(const friendid: Pointer; personanamenum: Integer): AnsiString; stdcall;
function SteamwrapFriendsGetPlayerNickname(const playerid: Pointer): AnsiString; stdcall;
function SteamwrapFriendsHasFriend(const friendid: Pointer; friendflags: Integer): Boolean; stdcall;
function SteamwrapIsSubscribed: Boolean; stdcall;
function SteamwrapIsLowViolence: Boolean; stdcall;
function SteamwrapIsCybercafe: Boolean; stdcall;
function SteamwrapIsVACBanned: Boolean; stdcall;
function SteamwrapGetCurrentGameLanguage: AnsiString; stdcall;
function SteamwrapGetAvailableGameLanguages: AnsiString; stdcall;
function SteamwrapIsSubscribedFromFreeWeekend: Boolean; stdcall;
function SteamwrapGetDLCCount: Integer; stdcall;
function SteamwrapGetDLCDataByIndex(idlc: Integer; var appid: Integer; var isavailable: Boolean; var name: AnsiString; namepbuffersize: Integer): Boolean; stdcall;
procedure SteamwrapRequestAppProofOfPurchaseKey(appid: Integer); stdcall;
function SteamwrapGetCurrentBetaName(var name: AnsiString; namepbuffersize: Integer): Boolean; stdcall;
function SteamwrapGetAppInstallDir(appid: Integer; var folder: AnsiString; folderpbuffersize: Integer): Integer; stdcall;
procedure SteamwrapGetAppOwner(var steamid: Pointer); stdcall;
function SteamwrapGetLaunchQueryParam(var key: AnsiString): AnsiString; stdcall;
function SteamwrapAppListGetNumInstalledApps: Integer; stdcall;
function SteamwrapAppListGetAppName(nappid: Integer; var name: AnsiString; namemax: Integer): Integer; stdcall;
function SteamwrapAppListGetAppInstallDir(nappid: Integer; var directory: AnsiString; namemax: Integer): Integer; stdcall;
function SteamwrapMarkContentCorrupt(ismissingfilesonly: Boolean): Boolean; stdcall;
function SteamwrapIsAppInstalled(appid: Integer): Boolean; stdcall;
function SteamwrapFriendsGetFriendCount(friendflags: Integer): Integer; stdcall;
function SteamwrapIsSubscribedApp(appid: Integer): Boolean; stdcall;
function SteamwrapGetEarliestPurchaseUnixTime(appid: Integer): Integer; stdcall;
function SteamwrapIsDlcInstalled(appid: Integer): Boolean; stdcall;
function SteamwrapAppListGetAppBuildId(nappid: Integer): Integer; stdcall;
function SteamwrapRestartAppIfNecessary(ownappid: Integer): Boolean; stdcall;
function SteamwrapResetAllStats(achievementstoo: Boolean): Boolean; stdcall;
procedure SteamwrapInstallDLC(appid: Integer); stdcall;
procedure SteamwrapUninstallDLC(appid: Integer); stdcall;
procedure SteamwrapSetOverlayNotificationPosition(notificationposition: Integer); stdcall;
{ callback adapters }
procedure OnCallback000(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord); cdecl;
procedure OnCallback001(Arg1: LongWord); cdecl;
procedure OnCallback002(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord; Arg6: Int64; Arg7: LongWord); cdecl;
procedure OnCallback003(Arg1: Int64; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
procedure OnCallback004(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord); cdecl;
procedure OnCallback005(Arg1: LongWord); cdecl;
procedure OnCallback006(Arg1: Int64; Arg2: TArgumentBuffer128; Arg3: LongWord); cdecl;
procedure OnCallback007(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback008(Arg1: Int64; Arg2: LongWord; Arg3: TArgumentBuffer128); cdecl;
procedure OnCallback009(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback010(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback011(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback012(Arg1: LongWord); cdecl;
procedure OnSteamServersConnected; cdecl;
procedure OnSteamServerConnectFailure(Arg1: LongWord); cdecl;
procedure OnSteamServersDisconnected(Arg1: LongWord); cdecl;
procedure OnCallback016(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord); cdecl;
procedure OnCallback017(Arg1: LongWord); cdecl;
procedure OnCallback018(Arg1: Int64; Arg2: LongWord; Arg3: LongWord); cdecl;
procedure OnCallback019(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
procedure OnCallback020(Arg1: LongWord); cdecl;
procedure OnCallback021(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback022(Arg1: TArgumentBuffer256); cdecl;
procedure OnCallback023(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord; Arg6: LongWord; Arg7: LongWord); cdecl;
procedure OnCallback024(Arg1: Int64; Arg2: Int64; Arg3: LongWord); cdecl;
procedure OnCallback025(Arg1: Int64; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord); cdecl;
procedure OnCallback026(Arg1: Int64; Arg2: Int64; Arg3: LongWord); cdecl;
procedure OnCallback027(Arg1: Int64; Arg2: Int64; Arg3: Int64; Arg4: LongWord); cdecl;
procedure OnCallback028(Arg1: Int64; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
procedure OnCallback029(Arg1: Int64; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
procedure OnCallback030(Arg1: LongWord); cdecl;
procedure OnCallback031(Arg1: Int64; Arg2: Int64; Arg3: LongWord); cdecl;
procedure OnCallback032(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback033(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback034(Arg1: LongWord); cdecl;
procedure OnCallback035(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord; Arg6: LongWord; Arg7: LongWord); cdecl;
procedure OnCallback036(Arg1: Int64; Arg2: Int64; Arg3: LongWord); cdecl;
procedure OnCallback037(Arg1: Int64; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord); cdecl;
procedure OnCallback038(Arg1: Int64; Arg2: Int64; Arg3: LongWord); cdecl;
procedure OnCallback039(Arg1: Int64; Arg2: Int64; Arg3: Int64; Arg4: LongWord); cdecl;
procedure OnCallback040(Arg1: Int64; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
procedure OnCallback041(Arg1: Int64; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
procedure OnCallback042(Arg1: LongWord); cdecl;
procedure OnCallback043(Arg1: Int64; Arg2: Int64; Arg3: LongWord); cdecl;
procedure OnCallback044(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback045(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback046(Arg1: LongWord); cdecl;
procedure OnUserStatsReceived(Arg1: Int64; Arg2: LongWord; Arg3: LongWord); cdecl;
procedure OnUserStatsStored(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnUserAchievementStored(GameID: Int64; GroupAchievement: LongWord; Achievement: TAchievementName; CurrentProgress, MaxProgress: LongWord); cdecl;
procedure OnCallback050(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback051(Arg1: Int64; Arg2: Int64; Arg3: LongWord); cdecl;
procedure OnCallback052(Arg1: LongWord; Arg2: Int64; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord; Arg6: LongWord); cdecl;
procedure OnCallback053(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnUserStatsUnloaded(Arg1: LongWord); cdecl;
procedure OnCallback055(Arg1: Int64; Arg2: TArgumentBuffer128; Arg3: LongWord; Arg4: LongWord); cdecl;
procedure OnCallback056(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback057(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback058(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback059(Arg1: LongWord); cdecl;
procedure OnCallback060(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback061(Arg1: LongWord; Arg2: LongWord; Arg3: TArgumentBuffer64); cdecl;
procedure OnCallback062; cdecl;
procedure OnCallback063(Arg1: LongWord); cdecl;
procedure OnCallback064(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback065(Arg1: LongWord; Arg2: LongWord; Arg3: Int64; Arg4: LongWord); cdecl;
procedure OnCallback066(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord); cdecl;
procedure OnCallback067(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord); cdecl;
procedure OnCallback068(Arg1: TArgumentBuffer260; Arg2: LongWord; Arg3: LongWord; Arg4: Int64; Arg5: LongWord); cdecl;
procedure OnCallback069(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback070(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback071(Arg1: LongWord; Arg2: Int64; Arg3: TArgumentBuffer260); cdecl;
procedure OnCallback072(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
procedure OnCallback073(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback074(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: TCallbackInt64Values); cdecl;
procedure OnCallback075(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback076(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: TCallbackInt64Values; Arg5: TArgumentBuffer200); cdecl;
procedure OnCallback077(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback078(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
procedure OnCallback079(Arg1: LongWord; Arg2: Int64; Arg3: LongWord; Arg4: LongWord; Arg5: TArgumentBuffer260; Arg6: LongWord); cdecl;
procedure OnCallback080(Arg1: LongWord; Arg2: Double; Arg3: LongWord; Arg4: LongWord; Arg5: TArgumentText129; Arg6: TArgumentBuffer8000; Arg7: Double; Arg8: Double; Arg9: Double; Arg10: LongWord; Arg11: LongWord; Arg12: LongWord; Arg13: LongWord; Arg14: TArgumentText1025; Arg15: LongWord; Arg16: TArgumentText260; Arg17: LongWord; Arg18: LongWord; Arg19: TArgumentText256; Arg20: LongWord; Arg21: LongWord); cdecl;
procedure OnCallback081(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: TCallbackInt64Values; Arg5: TArgumentBuffer200; Arg6: LongWord; Arg7: LongWord); cdecl;
procedure OnCallback082(Arg1: LongWord; Arg2: Int64; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord; Arg6: LongWord); cdecl;
procedure OnCallback083(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback084(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback085(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback086(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback087(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
procedure OnCallback088(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: TCallbackInt64Values); cdecl;
procedure OnCallback089(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
procedure OnCallback090(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord; Arg5: TCallbackInt64Values; Arg6: TArgumentBuffer200); cdecl;
procedure OnCallback091(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback092(Arg1: Int64; Arg2: LongWord; Arg3: LongWord); cdecl;
procedure OnCallback093(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback094; cdecl;
procedure OnCallback095(Arg1: LongWord; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
procedure OnCallback096(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback097(Arg1: LongWord; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
procedure OnCallback098(Arg1: Int64; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
procedure OnCallback099(Arg1: Int64; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord); cdecl;
procedure OnCallback100(Arg1: TArgumentRecord9776; Arg2: LongWord); cdecl;
procedure OnCallback101(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
procedure OnCallback102(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback103(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback104(Arg1: LongWord); cdecl;
procedure OnCallback105(Arg1: LongWord); cdecl;
procedure OnCallback106; cdecl;
procedure OnCallback107(Arg1: LongWord); cdecl;
procedure OnCallback108; cdecl;
procedure OnCallback109; cdecl;
procedure OnCallback110; cdecl;
procedure OnCallback111; cdecl;
procedure OnCallback112; cdecl;
procedure OnCallback113; cdecl;
procedure OnCallback114; cdecl;
procedure OnCallback115; cdecl;
procedure OnCallback116(Arg1: LongWord); cdecl;
procedure OnCallback117(Arg1: LongWord); cdecl;
procedure OnCallback118(Arg1: LongWord); cdecl;
procedure OnCallback119(Arg1: LongWord); cdecl;
procedure OnCallback120(Arg1: LongWord); cdecl;
procedure OnCallback121; cdecl;
procedure OnCallback122(Arg1: LongWord); cdecl;
procedure OnCallback123(Arg1: LongWord); cdecl;
procedure OnCallback124; cdecl;
procedure OnCallback125(Arg1: LongWord); cdecl;
procedure OnCallback126(Arg1: LongWord; Arg2: LongWord); cdecl;
procedure OnCallback127(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback128(Arg1: LongWord); cdecl;
procedure OnCallback129(Arg1: TArgumentBuffer64; Arg2: TArgumentBuffer64); cdecl;
procedure OnCallback130(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback131(Arg1: Int64; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord); cdecl;
procedure OnCallback132(Arg1: Int64; Arg2: LongWord; Arg3: LongWord); cdecl;
procedure OnCallback133(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback134(Arg1: Int64; Arg2: TArgumentBuffer256); cdecl;
procedure OnCallback135(Arg1: Int64; Arg2: Int64; Arg3: LongWord); cdecl;
procedure OnCallback136(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback137(Arg1: Int64; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
procedure OnCallback138(Arg1: LongWord); cdecl;
procedure OnCallback139(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback140(Arg1: Int64; Arg2: LongWord); cdecl;
procedure OnCallback141(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
procedure OnCallback142(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
procedure OnCallback143(Arg1: LongWord; Arg2: TArgumentBuffer400; Arg3: LongWord; Arg4: LongWord); cdecl;
procedure OnCallback144(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord); cdecl;
{ native callback handlers installed by PrepareWorkshop }
procedure OnUGCDetailsReceived(R: TSteamUGCDetailsRecord); cdecl;  { 0x703830 }
procedure OnItemCreated(AResult: Byte; PublishedFileID: UInt64; NeedsAgreement: Boolean); cdecl; { 0x703A08 }
procedure OnItemUpdateSubmitted(AResult: Byte); cdecl;                 { 0x703AA0 }
procedure SteamwrapWarningMessageLog(Severity: Integer; Text: PAnsiChar); cdecl; { 0x703B14 }
function SteamwrapIsInitialized: Boolean;                             { 0x703BE8 }
function GetSteamCallbacksManager: TSteamCallbacksManager;            { 0x703BFC }
function InitSteamCallbacksManager(Cadencer: TOSWCadencer): TSteamCallbacksManager; { 0x703C04 }
procedure FreeSteamCallbacksManager;                                  { 0x703C60 }
function GetSteamProgressFuncName: AnsiString;                        { 0x703C74 }
procedure SetSteamProgressFunc(const FuncName: AnsiString);            { 0x703C90 }

{ Sub_<VA> names of the routines above, for callers in other units }
procedure Sub_006F42E0(Reg: TScriptRegisterProc);
function Sub_006F896C(const LibName: AnsiString): Boolean; stdcall;
procedure Sub_006F89BC; stdcall;
function Sub_006F89C4: Boolean; stdcall;
function Sub_006F89CC: Integer; stdcall;
function Sub_006F89D4(const List: AnsiString; Delimiter, Quote: AnsiChar): Integer; stdcall;
function Sub_006F89EC(const List: AnsiString; Delimiter, Quote: AnsiChar): Integer; stdcall;
function Sub_006F8A04(const LibName: AnsiString): Boolean; stdcall;
function Sub_006F8A94(const LibName: AnsiString; var Error: Integer): Boolean; stdcall;
procedure Sub_006F8B88; stdcall;
function Sub_006F8BB0: Boolean; stdcall;
function Sub_006F8BB8: Boolean; stdcall;
function Sub_006F8BCC: Boolean; stdcall;
procedure Sub_006F8C04(StructuredExceptionCode: Integer; var ExceptionInfo: Pointer; BuildID: Integer); stdcall;
procedure Sub_006F8C54(Val: Boolean); stdcall;
procedure Sub_006F8C88(Enabled: Boolean); stdcall;
procedure Sub_006F8CCC; stdcall;
procedure Sub_006F8CEC(Index: Integer; const Addr: Pointer); stdcall;
procedure Sub_006F8D18(Index: Integer; Addr: Pointer); stdcall;
function Sub_006F8D44(Index: Integer; const Func: AnsiString): Boolean; stdcall;
function Sub_006F8D74(Index: Integer): Pointer; stdcall;
function Sub_006F8DA0(Index: Integer): Pointer; stdcall;
procedure Sub_006F8DCC; stdcall;
function Sub_006F8DEC: AnsiString; stdcall;
procedure Sub_006F8E20(const Val: AnsiString); stdcall;
function Sub_006F8E78(Universe: Integer): AnsiString;
function Sub_006F8F84: AnsiString; stdcall;
function Sub_006F9004(Image: Integer; var Width, Height: Integer): Boolean; stdcall;
function Sub_006F9034(Image: Integer; var Dest: Pointer; DestBufferSize: Integer): Boolean; stdcall;
procedure Sub_006F933C(var AccountID, AccountInstance, AccountType, Universe: Integer); stdcall;
function Sub_006F9400(const SteamID: Pointer): Integer; stdcall;
function Sub_006F9418(const SteamID: Pointer): Integer; stdcall;
function Sub_006F9430(const SteamID: Pointer): Integer; stdcall;
function Sub_006F9450(const SteamID: Pointer): Integer; stdcall;
function Sub_006F95A8(var Compressed, CUncompressed: Integer; UncompressedVoiceDesiredSampleRate: Integer): Integer; stdcall;
function Sub_006F95D8(WantComp: Boolean; var DstBuf: Pointer; CDstBufSiz: Integer; var BWrt: Integer; WantUncomp: Boolean; var UncompDstBuf: Pointer; CUncompDstBufSiz: Integer; var NUncompBWrt: Integer; UncompVceDesSmpRat: Integer): Integer; stdcall;
function Sub_006F9624(const Compressed: Pointer; CCompressed: Integer; var DestBuffer: Pointer; DestBufferSize: Integer; var BytesWritten: Integer; DesiredSampleRate: Integer): Integer; stdcall;
function Sub_006F967C(var Ticket: Pointer; MaxTicket: Integer; var CTicket: Integer): Integer; stdcall;
function Sub_006F97E4(var Ticket: Pointer; MaxTicket: Integer; var CTicket: Integer): Boolean; stdcall;
function Sub_006F9814(Series: Integer; Foil: Boolean): Integer; stdcall;
procedure Sub_006F9DDC(const SteamIDUser: PInt64; var SteamAPICall: PInt64); stdcall;
procedure Sub_006FA210(const SteamLeaderboard: PInt64; LeaderboardDataRequest, RangeStart, RangeEnd: Integer; var SteamAPICall: PInt64); stdcall;
procedure Sub_006FA264(const SteamLeaderboard: PInt64; var Users: Integer; CUsers: Integer; var SteamAPICall: PInt64); stdcall;
procedure Sub_006FA310(const SteamLeaderboard: PInt64; LeaderboardUploadScoreMethod: Integer; Score: Integer; var ScoreDetails: Integer; ScoreDetailsCount: Integer; var SteamAPICall: PInt64); stdcall;
procedure Sub_006FA368(const SteamLeaderboard: PInt64; const UGC: PInt64; var SteamAPICall: PInt64); stdcall;
function Sub_006FAC48(AppID: Integer; var Depots: Integer; MaxDepots: Integer): Integer; stdcall;
function Sub_006FAD7C(var AppID: Integer; UnMaxAppIDs: Integer): Integer; stdcall;
function Sub_006FAE54: Boolean; stdcall;
function Sub_006FAE74: Boolean; stdcall;
function Sub_006FAE94: Boolean; stdcall;
function Sub_006FAEB4(const Loading, AutoUpdate: Boolean): Boolean; stdcall;
function Sub_006FAF48: Integer; stdcall;
procedure Sub_006FAF78(const SmHnd: Integer; const OnRequestUGCDetails, OnCreateItem, OnSubmitItemUpdate, OnGetItemUpdateProgress, OnWorkshopAutoupdate: AnsiString); stdcall;
function Sub_006FB008(const Parser: TOSWParserStruct): Integer; stdcall;
function Sub_006FB040: Boolean; stdcall;
procedure Sub_006FB060(const Val: Boolean); stdcall;
function Sub_006FB080: Integer; stdcall;
function Sub_006FB098: Integer; stdcall;
function Sub_006FB0B0: Integer; stdcall;
function Sub_006FB0DC: Integer; stdcall;
function Sub_006FB108: Integer; stdcall;
function Sub_006FB120: Integer; stdcall;
function Sub_006FB138: Integer; stdcall;
function Sub_006FB198: Integer; stdcall;
procedure Sub_00703830(R: TSteamUGCDetailsRecord); cdecl;
procedure Sub_00703A08(AResult: Byte; PublishedFileID: UInt64; NeedsAgreement: Boolean); cdecl;
procedure Sub_00703AA0(AResult: Byte); cdecl;
procedure Sub_00703B14(Severity: Integer; Text: PAnsiChar); cdecl;
function Sub_00703BE8: Boolean;
function Sub_00703BFC: TSteamCallbacksManager;
function Sub_00703C04(Cadencer: TOSWCadencer): TSteamCallbacksManager;
procedure Sub_00703C60;
function Sub_00703C74: AnsiString;
procedure Sub_00703C90(const FuncName: AnsiString);

implementation

{ ---------------------------------------------------------------------------------------------------------------- }
{ helpers }

{ the script dispatcher of the callback adapters: XDMScript's argument-array call (0x7059F0) }
procedure DispatchScriptCallback(Handler: Pointer; const Args: array of Pointer);
begin
  XDMScript.Sub_007059F0(Handler, Args);
end;

function SteamHandleToUInt64(const H: TSteamHandle): UInt64;
begin
  Result := UInt64(H.High) shl 32 or H.Low;
end;


{ steamwrap script exports }

procedure SteamwrapSetMiniDumpComment(const msg: AnsiString); stdcall;
begin
  if Assigned(EntrySystem_SetMiniDumpComment) then
    TSystem_SetMiniDumpComment(EntrySystem_SetMiniDumpComment)(PChar(msg));
end;

function SteamwrapGetSecondsSinceAppActive: Integer; stdcall;
begin
  if Assigned(EntrySteamUtils_GetSecondsSinceAppActive) then
    Result := TSteamUtils_GetSecondsSinceAppActive(EntrySteamUtils_GetSecondsSinceAppActive)()
  else
    Result := 0;
end;

function SteamwrapGetSecondsSinceComputerActive: Integer; stdcall;
begin
  if Assigned(EntrySteamUtils_GetSecondsSinceComputerActive) then
    Result := TSteamUtils_GetSecondsSinceComputerActive(EntrySteamUtils_GetSecondsSinceComputerActive)()
  else
    Result := 0;
end;

function SteamwrapGetServerRealTime: Integer; stdcall;
begin
  if Assigned(EntrySteamUtils_GetServerRealTime) then
    Result := TSteamUtils_GetServerRealTime(EntrySteamUtils_GetServerRealTime)()
  else
    Result := 0;
end;

function SteamwrapGetIPCountry: AnsiString; stdcall;
begin
  if Assigned(EntrySteamUtils_GetIPCountry) then
    Result := TSteamUtils_GetIPCountry(EntrySteamUtils_GetIPCountry)()
  else
    Result := '';
end;

function SteamwrapGetCurrentBatteryPower: Integer; stdcall;
begin
  if Assigned(EntrySteamUtils_GetCurrentBatteryPower) then
    Result := TSteamUtils_GetCurrentBatteryPower(EntrySteamUtils_GetCurrentBatteryPower)()
  else
    Result := 0;
end;

function SteamwrapGetAppID: Integer; stdcall;
begin
  if Assigned(EntrySteamUtils_GetAppID) then
    Result := TSteamUtils_GetAppID(EntrySteamUtils_GetAppID)()
  else
    Result := 0;
end;

function SteamwrapIsAPICallCompleted(const steamapicall: Pointer; var failed: Boolean): Boolean; stdcall;
begin
  if Assigned(EntrySteamUtils_IsAPICallCompleted) then
    Result := TSteamUtils_IsAPICallCompleted(EntrySteamUtils_IsAPICallCompleted)(PSteamHandle(steamapicall)^, @failed)
  else
    Result := False;
end;

function SteamwrapGetAPICallFailureReason(const steamapicall: Pointer): Integer; stdcall;
begin
  if Assigned(EntrySteamUtils_GetAPICallFailureReason) then
    Result := TSteamUtils_GetAPICallFailureReason(EntrySteamUtils_GetAPICallFailureReason)(PSteamHandle(steamapicall)^)
  else
    Result := 0;
end;

function SteamwrapGetAPICallResult(const steamapicall: Pointer; var callback: Pointer; ccallback: Integer; callbackexpected: Integer; var failed: Boolean): Boolean; stdcall;
begin
  if Assigned(EntrySteamUtils_GetAPICallResult) then
    Result := TSteamUtils_GetAPICallResult(EntrySteamUtils_GetAPICallResult)(PSteamHandle(steamapicall)^, callback, ccallback, callbackexpected, @failed)
  else
    Result := False;
end;

function SteamwrapGetIPCCallCount: Integer; stdcall;
begin
  if Assigned(EntrySteamUtils_GetIPCCallCount) then
    Result := TSteamUtils_GetIPCCallCount(EntrySteamUtils_GetIPCCallCount)()
  else
    Result := 0;
end;

procedure SteamwrapSetWarningMessageHook(fn: Pointer); stdcall;
begin
  if Assigned(EntrySteamUtils_SetWarningMessageHook) then
    TSteamUtils_SetWarningMessageHook(EntrySteamUtils_SetWarningMessageHook)(fn);
end;

function SteamwrapIsOverlayEnabled: Boolean; stdcall;
begin
  if Assigned(EntrySteamUtils_IsOverlayEnabled) then
    Result := TSteamUtils_IsOverlayEnabled(EntrySteamUtils_IsOverlayEnabled)()
  else
    Result := False;
end;

function SteamwrapOverlayNeedsPresent: Boolean; stdcall;
begin
  if Assigned(EntrySteamUtils_OverlayNeedsPresent) then
    Result := TSteamUtils_OverlayNeedsPresent(EntrySteamUtils_OverlayNeedsPresent)()
  else
    Result := False;
end;

function SteamwrapShowGamepadTextInput(inputmode: Integer; lineinputmode: Integer; description: AnsiString; charmax: Integer; existingtext: AnsiString): Boolean; stdcall;
begin
  if Assigned(EntrySteamUtils_ShowGamepadTextInput) then
    Result := TSteamUtils_ShowGamepadTextInput(EntrySteamUtils_ShowGamepadTextInput)(inputmode, lineinputmode, @description[1], charmax, @existingtext[1])
  else
    Result := False;
end;

function SteamwrapGetEnteredGamepadTextLength: Integer; stdcall;
begin
  if Assigned(EntrySteamUtils_GetEnteredGamepadTextLength) then
    Result := TSteamUtils_GetEnteredGamepadTextLength(EntrySteamUtils_GetEnteredGamepadTextLength)()
  else
    Result := 0;
end;

function SteamwrapGetEnteredGamepadTextInput(text: AnsiString; ctext: Integer): Boolean; stdcall;
begin
  if Assigned(EntrySteamUtils_GetEnteredGamepadTextInput) then
    Result := TSteamUtils_GetEnteredGamepadTextInput(EntrySteamUtils_GetEnteredGamepadTextInput)(@text[1], ctext)
  else
    Result := False;
end;

function SteamwrapGetSteamUILanguage: AnsiString; stdcall;
begin
  if Assigned(EntrySteamUtils_GetSteamUILanguage) then
    Result := TSteamUtils_GetSteamUILanguage(EntrySteamUtils_GetSteamUILanguage)()
  else
    Result := '';
end;

function SteamwrapIsSteamRunningInVR: Boolean; stdcall;
begin
  if Assigned(EntrySteamUtils_IsSteamRunningInVR) then
    Result := TSteamUtils_IsSteamRunningInVR(EntrySteamUtils_IsSteamRunningInVR)()
  else
    Result := False;
end;

function SteamwrapGetSteamUser: Integer; stdcall;
begin
  if Assigned(EntrySteamUser_GetSteamUser) then
    Result := TSteamUser_GetSteamUser(EntrySteamUser_GetSteamUser)()
  else
    Result := 0;
end;

function SteamwrapIsLoggedOn: Boolean; stdcall;
begin
  if Assigned(EntrySteamUser_IsLoggedOn) then
    Result := TSteamUser_IsLoggedOn(EntrySteamUser_IsLoggedOn)()
  else
    Result := False;
end;

procedure SteamwrapGetSteamID(var steamid: Pointer); stdcall;
begin
  if Assigned(EntrySteamUser_GetSteamID) then begin
    if steamid = nil then GetMem(steamid, SizeOf(TSteamHandle));
    PSteamHandle(steamid)^ := TSteamUser_GetSteamID(EntrySteamUser_GetSteamID)();
  end;
end;

function SteamwrapInitiateGameConnection(var authblob: Pointer; maxauthblob: Integer; const steamidgameserver: Pointer; ipserver: Integer; portserver: Integer; secure: Boolean): Integer; stdcall;
begin
  if Assigned(EntrySteamUser_InitiateGameConnection) then
    Result := TSteamUser_InitiateGameConnection(EntrySteamUser_InitiateGameConnection)(authblob, maxauthblob, PSteamHandle(steamidgameserver)^, ipserver, portserver, secure)
  else
    Result := 0;
end;

procedure SteamwrapTerminateGameConnection(ipserver: Integer; portserver: Integer); stdcall;
begin
  if Assigned(EntrySteamUser_TerminateGameConnection) then
    TSteamUser_TerminateGameConnection(EntrySteamUser_TerminateGameConnection)(ipserver, portserver);
end;

procedure SteamwrapTrackAppUsageEvent(const gameid: Pointer; appusageevent: Integer; extrainfo: AnsiString); stdcall;
begin
  if Assigned(EntrySteamUser_TrackAppUsageEvent) then
    TSteamUser_TrackAppUsageEvent(EntrySteamUser_TrackAppUsageEvent)(PSteamHandle(gameid)^, appusageevent, @extrainfo[1]);
end;

function SteamwrapGetUserDataFolder(var buffer: AnsiString; cbuffer: Integer): Boolean; stdcall;
begin
  if Assigned(EntrySteamUser_GetUserDataFolder) then begin
    SetLength(buffer, cbuffer);
    Result := TSteamUser_GetUserDataFolder(EntrySteamUser_GetUserDataFolder)(@buffer[1], cbuffer);
  end
  else
    Result := False;
end;

procedure SteamwrapStartVoiceRecording; stdcall;
begin
  if Assigned(EntrySteamUser_StartVoiceRecording) then
    TSteamUser_StartVoiceRecording(EntrySteamUser_StartVoiceRecording)();
end;

procedure SteamwrapStopVoiceRecording; stdcall;
begin
  if Assigned(EntrySteamUser_StopVoiceRecording) then
    TSteamUser_StopVoiceRecording(EntrySteamUser_StopVoiceRecording)();
end;

function SteamwrapGetVoiceOptimalSampleRate: Integer; stdcall;
begin
  if Assigned(EntrySteamUser_GetVoiceOptimalSampleRate) then
    Result := TSteamUser_GetVoiceOptimalSampleRate(EntrySteamUser_GetVoiceOptimalSampleRate)()
  else
    Result := 0;
end;

function SteamwrapBeginAuthSession(const authticket: Pointer; cauthticket: Integer; const steamid: Pointer): Integer; stdcall;
begin
  if Assigned(EntrySteamUser_BeginAuthSession) then
    Result := TSteamUser_BeginAuthSession(EntrySteamUser_BeginAuthSession)(authticket, cauthticket, PSteamHandle(steamid)^) and $7F
  else
    Result := 0;
end;

procedure SteamwrapEndAuthSession(const steamid: Pointer); stdcall;
begin
  if Assigned(EntrySteamUser_EndAuthSession) then
    TSteamUser_EndAuthSession(EntrySteamUser_EndAuthSession)(PSteamHandle(steamid)^);
end;

procedure SteamwrapCancelAuthTicket(authticket: Integer); stdcall;
begin
  if Assigned(EntrySteamUser_CancelAuthTicket) then
    TSteamUser_CancelAuthTicket(EntrySteamUser_CancelAuthTicket)(authticket);
end;

function SteamwrapUserHasLicenseForApp(const steamid: Pointer; appid: Integer): Integer; stdcall;
begin
  if Assigned(EntrySteamUser_UserHasLicenseForApp) then
    Result := TSteamUser_UserHasLicenseForApp(EntrySteamUser_UserHasLicenseForApp)(PSteamHandle(steamid)^, appid) and $7F
  else
    Result := 0;
end;

function SteamwrapIsBehindNAT: Boolean; stdcall;
begin
  if Assigned(EntrySteamUser_IsBehindNAT) then
    Result := TSteamUser_IsBehindNAT(EntrySteamUser_IsBehindNAT)()
  else
    Result := False;
end;

procedure SteamwrapAdvertiseGame(steamidgameserver: Pointer; ipserver: Integer; portserver: Integer); stdcall;
begin
  if Assigned(EntrySteamUser_AdvertiseGame) then
    TSteamUser_AdvertiseGame(EntrySteamUser_AdvertiseGame)(PSteamHandle(steamidgameserver)^, ipserver, portserver);
end;

procedure SteamwrapRequestEncryptedAppTicket(var datatoinclude: Pointer; cdatatoinclude: Integer; var steamapicall: Pointer); stdcall;
begin
  if Assigned(EntrySteamUser_RequestEncryptedAppTicket) then begin
    if steamapicall = nil then GetMem(steamapicall, SizeOf(TSteamHandle));
    PInt64(steamapicall)^ := TSteamUser_RequestEncryptedAppTicket(EntrySteamUser_RequestEncryptedAppTicket)(datatoinclude, cdatatoinclude);
  end;
end;

function SteamwrapGetPlayerSteamLevel: Integer; stdcall;
begin
  if Assigned(EntrySteamUser_GetPlayerSteamLevel) then
    Result := TSteamUser_GetPlayerSteamLevel(EntrySteamUser_GetPlayerSteamLevel)()
  else
    Result := 0;
end;

function SteamwrapRequestCurrentStats: Boolean; stdcall;
begin
  if Assigned(EntrySteamUserStats_RequestCurrentStats) then
    Result := TSteamUserStats_RequestCurrentStats(EntrySteamUserStats_RequestCurrentStats)()
  else
    Result := False;
end;

function SteamwrapGetStatInt32(name: AnsiString; var data: Integer): Boolean; stdcall;
begin
  if Assigned(EntrySteamUserStats_GetStatInt32) then
    Result := TSteamUserStats_GetStatInt32(EntrySteamUserStats_GetStatInt32)(@name[1], @data)
  else
    Result := False;
end;

function SteamwrapGetStatFloat(name: AnsiString; var data: Single): Boolean; stdcall;
begin
  if Assigned(EntrySteamUserStats_GetStatFloat) then
    Result := TSteamUserStats_GetStatFloat(EntrySteamUserStats_GetStatFloat)(@name[1], @data)
  else
    Result := False;
end;

function SteamwrapSetStatInt32(name: AnsiString; data: Integer): Boolean; stdcall;
begin
  if Assigned(EntrySteamUserStats_SetStatInt32) then
    Result := TSteamUserStats_SetStatInt32(EntrySteamUserStats_SetStatInt32)(@name[1], @data)
  else
    Result := False;
end;

function SteamwrapSetStatFloat(name: AnsiString; data: Single): Boolean; stdcall;
begin
  if Assigned(EntrySteamUserStats_SetStatFloat) then
    Result := TSteamUserStats_SetStatFloat(EntrySteamUserStats_SetStatFloat)(@name[1], @data)
  else
    Result := False;
end;

function SteamwrapUpdateAvgRateStat(name: AnsiString; countthissession: Single; sessionlength: Single): Boolean; stdcall;
begin
  if Assigned(EntrySteamUserStats_UpdateAvgRateStat) then
    Result := TSteamUserStats_UpdateAvgRateStat(EntrySteamUserStats_UpdateAvgRateStat)(@name[1], countthissession, sessionlength)
  else
    Result := False;
end;

function SteamwrapGetAchievement(name: AnsiString; var achieved: Boolean): Boolean; stdcall;
begin
  if Assigned(EntrySteamUserStats_GetAchievement) then
    Result := TSteamUserStats_GetAchievement(EntrySteamUserStats_GetAchievement)(@name[1], @achieved)
  else
    Result := False;
end;

function SteamwrapSetAchievement(name: AnsiString): Boolean; stdcall;
begin
  if Assigned(EntrySteamUserStats_SetAchievement) then
    Result := TSteamUserStats_SetAchievement(EntrySteamUserStats_SetAchievement)(@name[1])
  else
    Result := False;
end;

function SteamwrapClearAchievement(name: AnsiString): Boolean; stdcall;
begin
  if Assigned(EntrySteamUserStats_ClearAchievement) then
    Result := TSteamUserStats_ClearAchievement(EntrySteamUserStats_ClearAchievement)(@name[1])
  else
    Result := False;
end;

function SteamwrapGetAchievementAndUnlockTime(name: AnsiString; var achieved: Boolean; var unlocktime: Integer): Boolean; stdcall;
begin
  if Assigned(EntrySteamUserStats_GetAchievementAndUnlockTime) then
    Result := TSteamUserStats_GetAchievementAndUnlockTime(EntrySteamUserStats_GetAchievementAndUnlockTime)(@name[1], @achieved, @unlocktime)
  else
    Result := False;
end;

function SteamwrapStoreStats: Boolean; stdcall;
begin
  if Assigned(EntrySteamUserStats_StoreStats) then
    Result := TSteamUserStats_StoreStats(EntrySteamUserStats_StoreStats)()
  else
    Result := False;
end;

function SteamwrapGetAchievementIcon(name: AnsiString): Integer; stdcall;
begin
  if Assigned(EntrySteamUserStats_GetAchievementIcon) then
    Result := TSteamUserStats_GetAchievementIcon(EntrySteamUserStats_GetAchievementIcon)(@name[1])
  else
    Result := 0;
end;

function SteamwrapGetAchievementDisplayAttribute(name: AnsiString; key: AnsiString): AnsiString; stdcall;
begin
  if Assigned(EntrySteamUserStats_GetAchievementDisplayAttribute) then
    Result := TSteamUserStats_GetAchievementDisplayAttribute(EntrySteamUserStats_GetAchievementDisplayAttribute)(@name[1], @key[1])
  else
    Result := '';
end;

function SteamwrapIndicateAchievementProgress(name: AnsiString; curprogress: Integer; maxprogress: Integer): Boolean; stdcall;
begin
  if Assigned(EntrySteamUserStats_IndicateAchievementProgress) then
    Result := TSteamUserStats_IndicateAchievementProgress(EntrySteamUserStats_IndicateAchievementProgress)(@name[1], curprogress, maxprogress)
  else
    Result := False;
end;

function SteamwrapGetNumAchievements: Integer; stdcall;
begin
  if Assigned(EntrySteamUserStats_GetNumAchievements) then
    Result := TSteamUserStats_GetNumAchievements(EntrySteamUserStats_GetNumAchievements)()
  else
    Result := 0;
end;

function SteamwrapGetAchievementName(achievement: Integer): AnsiString; stdcall;
begin
  if Assigned(EntrySteamUserStats_GetAchievementName) then
    Result := TSteamUserStats_GetAchievementName(EntrySteamUserStats_GetAchievementName)(achievement)
  else
    Result := '';
end;

function SteamwrapGetUserStatInt32(const steamiduser: Pointer; name: AnsiString; var data: Integer): Boolean; stdcall;
begin
  if Assigned(EntrySteamUserStats_GetUserStatInt32) then
    begin
    if steamiduser = nil then begin Result := False; Exit end;
    Result := TSteamUserStats_GetUserStatInt32(EntrySteamUserStats_GetUserStatInt32)(PSteamHandle(steamiduser)^, @name[1], @data);
  end
  else
    Result := False;
end;

function SteamwrapGetUserStatFloat(const steamiduser: Pointer; name: AnsiString; var data: Single): Boolean; stdcall;
begin
  if Assigned(EntrySteamUserStats_GetUserStatFloat) then
    begin
    if steamiduser = nil then begin Result := False; Exit end;
    Result := TSteamUserStats_GetUserStatFloat(EntrySteamUserStats_GetUserStatFloat)(PSteamHandle(steamiduser)^, @name[1], @data);
  end
  else
    Result := False;
end;

function SteamwrapGetUserAchievement(const steamiduser: Pointer; name: AnsiString; var achieved: Boolean): Boolean; stdcall;
begin
  if Assigned(EntrySteamUserStats_GetUserAchievement) then
    begin
    if steamiduser = nil then begin Result := False; Exit end;
    Result := TSteamUserStats_GetUserAchievement(EntrySteamUserStats_GetUserAchievement)(PSteamHandle(steamiduser)^, @name[1], @achieved);
  end
  else
    Result := False;
end;

function SteamwrapGetUserAchievementAndUnlockTime(const steamiduser: Pointer; name: AnsiString; var achieved: Boolean; var unlocktime: Integer): Boolean; stdcall;
begin
  if Assigned(EntrySteamUserStats_GetUserAchievementAndUnlockTime) then
    begin
    if steamiduser = nil then begin Result := False; Exit end;
    Result := TSteamUserStats_GetUserAchievementAndUnlockTime(EntrySteamUserStats_GetUserAchievementAndUnlockTime)(PSteamHandle(steamiduser)^, @name[1], @achieved, @unlocktime);
  end
  else
    Result := False;
end;

procedure SteamwrapFindOrCreateLeaderboard(leaderboardname: AnsiString; leaderboardsortmethod: Integer; leaderboarddisplaytype: Integer; var steamapicall: Pointer); stdcall;
begin
  if Assigned(EntrySteamUserStats_FindOrCreateLeaderboard) then begin
    if steamapicall = nil then GetMem(steamapicall, SizeOf(TSteamHandle));
    PInt64(steamapicall)^ := TSteamUserStats_FindOrCreateLeaderboard(EntrySteamUserStats_FindOrCreateLeaderboard)(@leaderboardname[1], leaderboardsortmethod, leaderboarddisplaytype);
  end;
end;

procedure SteamwrapFindLeaderboard(leaderboardname: AnsiString; var steamapicall: Pointer); stdcall;
begin
  if Assigned(EntrySteamUserStats_FindLeaderboard) then begin
    if steamapicall = nil then GetMem(steamapicall, SizeOf(TSteamHandle));
    PInt64(steamapicall)^ := TSteamUserStats_FindLeaderboard(EntrySteamUserStats_FindLeaderboard)(@leaderboardname[1]);
  end;
end;

function SteamwrapGetLeaderboardName(const steamleaderboard: Pointer): AnsiString; stdcall;
begin
  if Assigned(EntrySteamUserStats_GetLeaderboardName) then begin
    if steamleaderboard = nil then begin Result := ''; Exit end;
    Result := TSteamUserStats_GetLeaderboardName(EntrySteamUserStats_GetLeaderboardName)(PSteamHandle(steamleaderboard)^);
  end
  else
    Result := '';
end;

function SteamwrapGetLeaderboardEntryCount(const steamleaderboard: Pointer): Integer; stdcall;
begin
  if Assigned(EntrySteamUserStats_GetLeaderboardEntryCount) then begin
    if steamleaderboard = nil then begin Result := 0; Exit end;
    Result := TSteamUserStats_GetLeaderboardEntryCount(EntrySteamUserStats_GetLeaderboardEntryCount)(PSteamHandle(steamleaderboard)^);
  end
  else
    Result := 0;
end;

function SteamwrapGetLeaderboardSortMethod(const steamleaderboard: Pointer): Integer; stdcall;
begin
  if Assigned(EntrySteamUserStats_GetLeaderboardSortMethod) then begin
    if steamleaderboard = nil then begin Result := 0; Exit end;
    Result := TSteamUserStats_GetLeaderboardSortMethod(EntrySteamUserStats_GetLeaderboardSortMethod)(PSteamHandle(steamleaderboard)^) and $7F;
  end
  else
    Result := 0;
end;

function SteamwrapGetLeaderboardDisplayType(const steamleaderboard: Pointer): Integer; stdcall;
begin
  if Assigned(EntrySteamUserStats_GetLeaderboardDisplayType) then begin
    if steamleaderboard = nil then begin Result := 0; Exit end;
    Result := TSteamUserStats_GetLeaderboardDisplayType(EntrySteamUserStats_GetLeaderboardDisplayType)(PSteamHandle(steamleaderboard)^) and $7F;
  end
  else
    Result := 0;
end;

function SteamwrapGetDownloadedLeaderboardEntry(const steamleaderboardentries: Pointer; index: Integer; var leaderboardentry: Pointer; var details: Integer; detailsmax: Integer): Boolean; stdcall;
begin
  if Assigned(EntrySteamUserStats_GetDownloadedLeaderboardEntry) then begin
    if steamleaderboardentries = nil then begin Result := False; Exit end;
    if leaderboardentry = nil then GetMem(leaderboardentry, 32);
    Result := TSteamUserStats_GetDownloadedLeaderboardEntry(EntrySteamUserStats_GetDownloadedLeaderboardEntry)(PSteamHandle(steamleaderboardentries)^, index, leaderboardentry, @details, detailsmax);
  end
  else
    Result := False;
end;

procedure SteamwrapGetNumberOfCurrentPlayers(var steamapicall: Pointer); stdcall;
begin
  if Assigned(EntrySteamUserStats_GetNumberOfCurrentPlayers) then begin
    if steamapicall = nil then GetMem(steamapicall, SizeOf(TSteamHandle));
    PInt64(steamapicall)^ := TSteamUserStats_GetNumberOfCurrentPlayers(EntrySteamUserStats_GetNumberOfCurrentPlayers)();
  end;
end;

procedure SteamwrapRequestGlobalAchievementPercentages(var steamapicall: Pointer); stdcall;
begin
  if Assigned(EntrySteamUserStats_RequestGlobalAchievementPercentages) then begin
    if steamapicall = nil then GetMem(steamapicall, SizeOf(TSteamHandle));
    PInt64(steamapicall)^ := TSteamUserStats_RequestGlobalAchievementPercentages(EntrySteamUserStats_RequestGlobalAchievementPercentages)();
  end;
end;

function SteamwrapGetMostAchievedAchievementInfo(var name: AnsiString; namebuflen: Integer; var percent: Single; var achieved: Boolean): Integer; stdcall;
begin
  if Assigned(EntrySteamUserStats_GetMostAchievedAchievementInfo) then begin
    SetLength(name, namebuflen);
    Result := TSteamUserStats_GetMostAchievedAchievementInfo(EntrySteamUserStats_GetMostAchievedAchievementInfo)(@name[1], namebuflen, @percent, @achieved);
  end
  else
    Result := 0;
end;

function SteamwrapGetAchievementAchievedPercent(name: AnsiString; var percent: Single): Boolean; stdcall;
begin
  if Assigned(EntrySteamUserStats_GetAchievementAchievedPercent) then
    Result := TSteamUserStats_GetAchievementAchievedPercent(EntrySteamUserStats_GetAchievementAchievedPercent)(@name[1], @percent)
  else
    Result := False;
end;

procedure SteamwrapRequestGlobalStats(historydays: Integer; var steamapicall: Pointer); stdcall;
begin
  if Assigned(EntrySteamUserStats_RequestGlobalStats) then begin
    if steamapicall = nil then GetMem(steamapicall, SizeOf(TSteamHandle));
    PInt64(steamapicall)^ := TSteamUserStats_RequestGlobalStats(EntrySteamUserStats_RequestGlobalStats)(historydays);
  end;
end;

function SteamwrapGetGlobalStatInt64(statname: AnsiString; var data: Pointer): Boolean; stdcall;
begin
  if Assigned(EntrySteamUserStats_GetGlobalStatInt64) then begin
    if data = nil then GetMem(data, 8);
    Result := TSteamUserStats_GetGlobalStatInt64(EntrySteamUserStats_GetGlobalStatInt64)(@statname[1], data);
  end
  else
    Result := False;
end;

function SteamwrapGetGlobalStatDouble(statname: AnsiString; var data: Pointer): Boolean; stdcall;
begin
  if Assigned(EntrySteamUserStats_GetGlobalStatDouble) then begin
    if data = nil then GetMem(data, 8);
    Result := TSteamUserStats_GetGlobalStatDouble(EntrySteamUserStats_GetGlobalStatDouble)(@statname[1], data);
  end
  else
    Result := False;
end;

function SteamwrapGetGlobalStatHistoryInt64(statname: AnsiString; var data: Pointer; cdata: Integer): Integer; stdcall;
begin
  if Assigned(EntrySteamUserStats_GetGlobalStatHistoryInt64) then begin
    if data = nil then GetMem(data, 8);
    Result := TSteamUserStats_GetGlobalStatHistoryInt64(EntrySteamUserStats_GetGlobalStatHistoryInt64)(@statname[1], data, cdata);
  end
  else
    Result := 0;
end;

function SteamwrapGetGlobalStatHistoryDouble(statname: AnsiString; var data: Pointer; cdata: Integer): Integer; stdcall;
begin
  if Assigned(EntrySteamUserStats_GetGlobalStatHistoryDouble) then begin
    if data = nil then GetMem(data, 8);
    Result := TSteamUserStats_GetGlobalStatHistoryDouble(EntrySteamUserStats_GetGlobalStatHistoryDouble)(@statname[1], data, cdata);
  end
  else
    Result := 0;
end;

function SteamwrapFriendsGetPersonaName: AnsiString; stdcall;
begin
  if Assigned(EntrySteamFriends_GetPersonaName) then
    Result := TSteamFriends_GetPersonaName(EntrySteamFriends_GetPersonaName)()
  else
    Result := '';
end;

function SteamwrapFriendsSetPersonaName(var name: AnsiString): Integer; stdcall;
begin
  if Assigned(EntrySteamFriends_SetPersonaName) then
    Result := TSteamFriends_SetPersonaName(EntrySteamFriends_SetPersonaName)(@name[1])
  else
    Result := 0;
end;

function SteamwrapFriendsGetPersonaState: Integer; stdcall;
begin
  if Assigned(EntrySteamFriends_GetPersonaState) then
    Result := TSteamFriends_GetPersonaState(EntrySteamFriends_GetPersonaState)()
  else
    Result := 0;
end;

procedure SteamwrapFriendsGetFriendByIndex(friendindex: Integer; friendflags: Integer; var steamid: Pointer); stdcall;
begin
  if Assigned(EntrySteamFriends_GetFriendByIndex) then begin
    if steamid = nil then GetMem(steamid, SizeOf(TSteamHandle));
    PSteamHandle(steamid)^ := TSteamFriends_GetFriendByIndex(EntrySteamFriends_GetFriendByIndex)(friendindex, friendflags);
  end;
end;

function SteamwrapFriendsGetFriendRelationship(const friendid: Pointer): Integer; stdcall;
begin
  if Assigned(EntrySteamFriends_GetFriendRelationship) then
    if friendid <> nil then
      Result := TSteamFriends_GetFriendRelationship(EntrySteamFriends_GetFriendRelationship)(PSteamHandle(friendid)^)
    else
      Result := 0
  else
    Result := 0;
end;

function SteamwrapFriendsGetFriendPersonaState(const friendid: Pointer): Integer; stdcall;
begin
  if Assigned(EntrySteamFriends_GetFriendPersonaState) then
    if friendid <> nil then
      Result := TSteamFriends_GetFriendPersonaState(EntrySteamFriends_GetFriendPersonaState)(PSteamHandle(friendid)^)
    else
      Result := 0
  else
    Result := 0;
end;

function SteamwrapFriendsGetFriendPersonaName(const friendid: Pointer): AnsiString; stdcall;
begin
  if Assigned(EntrySteamFriends_GetFriendPersonaName) then
    if friendid <> nil then
      Result := TSteamFriends_GetFriendPersonaName(EntrySteamFriends_GetFriendPersonaName)(PSteamHandle(friendid)^)
    else
      Result := ''
  else
    Result := '';
end;

function SteamwrapFriendsGetFriendGamePlayed(const friendid: Pointer; var friendgameinfo: Pointer): Boolean; stdcall;
begin
  if Assigned(EntrySteamFriends_GetFriendGamePlayed) then begin
    if friendgameinfo = nil then GetMem(friendgameinfo, 24);
    if friendid <> nil then
      Result := TSteamFriends_GetFriendGamePlayed(EntrySteamFriends_GetFriendGamePlayed)(PSteamHandle(friendid)^, friendgameinfo)
    else
      Result := False;
  end
  else
    Result := False;
end;

function SteamwrapFriendsGetFriendPersonaNameHistory(const friendid: Pointer; personanamenum: Integer): AnsiString; stdcall;
begin
  if Assigned(EntrySteamFriends_GetFriendPersonaNameHistory) then
    if friendid <> nil then
      Result := TSteamFriends_GetFriendPersonaNameHistory(EntrySteamFriends_GetFriendPersonaNameHistory)(PSteamHandle(friendid)^, personanamenum)
    else
      Result := ''
  else
    Result := '';
end;

function SteamwrapFriendsGetPlayerNickname(const playerid: Pointer): AnsiString; stdcall;
begin
  if Assigned(EntrySteamFriends_GetPlayerNickname) then
    if playerid <> nil then
      Result := TSteamFriends_GetPlayerNickname(EntrySteamFriends_GetPlayerNickname)(PSteamHandle(playerid)^)
    else
      Result := ''
  else
    Result := '';
end;

function SteamwrapFriendsHasFriend(const friendid: Pointer; friendflags: Integer): Boolean; stdcall;
begin
  if Assigned(EntrySteamFriends_HasFriend) then
    if friendid <> nil then
      Result := TSteamFriends_HasFriend(EntrySteamFriends_HasFriend)(PSteamHandle(friendid)^, friendflags)
    else
      Result := False
  else
    Result := False;
end;

function SteamwrapIsSubscribed: Boolean; stdcall;
begin
  if Assigned(EntrySteamApps_IsSubscribed) then
    Result := TSteamApps_IsSubscribed(EntrySteamApps_IsSubscribed)()
  else
    Result := False;
end;

function SteamwrapIsLowViolence: Boolean; stdcall;
begin
  if Assigned(EntrySteamApps_IsLowViolence) then
    Result := TSteamApps_IsLowViolence(EntrySteamApps_IsLowViolence)()
  else
    Result := False;
end;

function SteamwrapIsCybercafe: Boolean; stdcall;
begin
  if Assigned(EntrySteamApps_IsCybercafe) then
    Result := TSteamApps_IsCybercafe(EntrySteamApps_IsCybercafe)()
  else
    Result := False;
end;

function SteamwrapIsVACBanned: Boolean; stdcall;
begin
  if Assigned(EntrySteamApps_IsVACBanned) then
    Result := TSteamApps_IsVACBanned(EntrySteamApps_IsVACBanned)()
  else
    Result := False;
end;

function SteamwrapGetCurrentGameLanguage: AnsiString; stdcall;
begin
  if Assigned(EntrySteamApps_GetCurrentGameLanguage) then
    Result := TSteamApps_GetCurrentGameLanguage(EntrySteamApps_GetCurrentGameLanguage)()
  else
    Result := '';
end;

function SteamwrapGetAvailableGameLanguages: AnsiString; stdcall;
begin
  if Assigned(EntrySteamApps_GetAvailableGameLanguages) then
    Result := TSteamApps_GetAvailableGameLanguages(EntrySteamApps_GetAvailableGameLanguages)()
  else
    Result := '';
end;

function SteamwrapIsSubscribedFromFreeWeekend: Boolean; stdcall;
begin
  if Assigned(EntrySteamApps_IsSubscribedFromFreeWeekend) then
    Result := TSteamApps_IsSubscribedFromFreeWeekend(EntrySteamApps_IsSubscribedFromFreeWeekend)()
  else
    Result := False;
end;

function SteamwrapGetDLCCount: Integer; stdcall;
begin
  if Assigned(EntrySteamApps_GetDLCCount) then
    Result := TSteamApps_GetDLCCount(EntrySteamApps_GetDLCCount)()
  else
    Result := 0;
end;

function SteamwrapGetDLCDataByIndex(idlc: Integer; var appid: Integer; var isavailable: Boolean; var name: AnsiString; namepbuffersize: Integer): Boolean; stdcall;
begin
  if Assigned(EntrySteamApps_GetDLCDataByIndex) then begin
    SetLength(name, namepbuffersize);
    Result := TSteamApps_GetDLCDataByIndex(EntrySteamApps_GetDLCDataByIndex)(idlc, @appid, @isavailable, @name[1], namepbuffersize);
  end
  else
    Result := False;
end;

procedure SteamwrapRequestAppProofOfPurchaseKey(appid: Integer); stdcall;
begin
  if Assigned(EntrySteamApps_RequestAppProofOfPurchaseKey) then
    TSteamApps_RequestAppProofOfPurchaseKey(EntrySteamApps_RequestAppProofOfPurchaseKey)(appid);
end;

function SteamwrapGetCurrentBetaName(var name: AnsiString; namepbuffersize: Integer): Boolean; stdcall;
begin
  if Assigned(EntrySteamApps_GetCurrentBetaName) then begin
    SetLength(name, namepbuffersize);
    Result := TSteamApps_GetCurrentBetaName(EntrySteamApps_GetCurrentBetaName)(@name[1], namepbuffersize);
  end
  else
    Result := False;
end;

function SteamwrapGetAppInstallDir(appid: Integer; var folder: AnsiString; folderpbuffersize: Integer): Integer; stdcall;
begin
  if Assigned(EntrySteamApps_GetAppInstallDir) then begin
    SetLength(folder, folderpbuffersize);
    Result := TSteamApps_GetAppInstallDir(EntrySteamApps_GetAppInstallDir)(appid, @folder[1], folderpbuffersize);
  end
  else
    Result := 0;
end;

procedure SteamwrapGetAppOwner(var steamid: Pointer); stdcall;
begin
  if Assigned(EntrySteamApps_GetAppOwner) then begin
    if steamid = nil then GetMem(steamid, SizeOf(TSteamHandle));
    PSteamHandle(steamid)^ := TSteamApps_GetAppOwner(EntrySteamApps_GetAppOwner)();
  end;
end;

function SteamwrapGetLaunchQueryParam(var key: AnsiString): AnsiString; stdcall;
begin
  if Assigned(EntrySteamApps_GetLaunchQueryParam) then
    Result := TSteamApps_GetLaunchQueryParam(EntrySteamApps_GetLaunchQueryParam)(@key[1])
  else
    Result := '';
end;

function SteamwrapAppListGetNumInstalledApps: Integer; stdcall;
begin
  if Assigned(EntrySteamAppList_GetNumInstalledApps) then
    Result := TSteamAppList_GetNumInstalledApps(EntrySteamAppList_GetNumInstalledApps)()
  else
    Result := 0;
end;

function SteamwrapAppListGetAppName(nappid: Integer; var name: AnsiString; namemax: Integer): Integer; stdcall;
begin
  if Assigned(EntrySteamAppList_GetAppName) then begin
    SetLength(name, namemax);
    Result := TSteamAppList_GetAppName(EntrySteamAppList_GetAppName)(nappid, @name[1], namemax);
  end
  else
    Result := -1;
end;

function SteamwrapAppListGetAppInstallDir(nappid: Integer; var directory: AnsiString; namemax: Integer): Integer; stdcall;
begin
  if Assigned(EntrySteamAppList_GetAppInstallDir) then begin
    SetLength(directory, namemax);
    Result := TSteamAppList_GetAppInstallDir(EntrySteamAppList_GetAppInstallDir)(nappid, @directory[1], namemax);
  end
  else
    Result := -1;
end;


function SteamwrapMarkContentCorrupt(ismissingfilesonly: Boolean): Boolean; stdcall;
begin
  if Assigned(EntrySteamApps_MarkContentCorrupt) then
    Result := TSteamApps_MarkContentCorrupt(EntrySteamApps_MarkContentCorrupt)(ismissingfilesonly)
  else
    Result := False;
end;

function SteamwrapIsAppInstalled(appid: Integer): Boolean; stdcall;
begin
  if Assigned(EntrySteamApps_IsAppInstalled) then
    Result := TSteamApps_IsAppInstalled(EntrySteamApps_IsAppInstalled)(appid)
  else
    Result := False;
end;

function SteamwrapFriendsGetFriendCount(friendflags: Integer): Integer; stdcall;
begin
  if Assigned(EntrySteamFriends_GetFriendCount) then
    Result := TSteamFriends_GetFriendCount(EntrySteamFriends_GetFriendCount)(friendflags)
  else
    Result := 0;
end;

function SteamwrapIsSubscribedApp(appid: Integer): Boolean; stdcall;
begin
  if Assigned(EntrySteamApps_IsSubscribedApp) then
    Result := TSteamApps_IsSubscribedApp(EntrySteamApps_IsSubscribedApp)(appid)
  else
    Result := False;
end;

function SteamwrapGetEarliestPurchaseUnixTime(appid: Integer): Integer; stdcall;
begin
  if Assigned(EntrySteamApps_GetEarliestPurchaseUnixTime) then
    Result := TSteamApps_GetEarliestPurchaseUnixTime(EntrySteamApps_GetEarliestPurchaseUnixTime)(appid)
  else
    Result := 0;
end;

function SteamwrapIsDlcInstalled(appid: Integer): Boolean; stdcall;
begin
  if Assigned(EntrySteamApps_IsDlcInstalled) then
    Result := TSteamApps_IsDlcInstalled(EntrySteamApps_IsDlcInstalled)(appid)
  else
    Result := False;
end;

function SteamwrapAppListGetAppBuildId(nappid: Integer): Integer; stdcall;
begin
  if Assigned(EntrySteamAppList_GetAppBuildId) then
    Result := TSteamAppList_GetAppBuildId(EntrySteamAppList_GetAppBuildId)(nappid)
  else
    Result := 0;
end;

function SteamwrapRestartAppIfNecessary(ownappid: Integer): Boolean; stdcall;
begin
  if Assigned(EntrySystem_RestartAppIfNecessary) then
    Result := TSystem_RestartAppIfNecessary(EntrySystem_RestartAppIfNecessary)(ownappid)
  else
    Result := False;
end;

function SteamwrapResetAllStats(achievementstoo: Boolean): Boolean; stdcall;
begin
  if Assigned(EntrySteamUserStats_ResetAllStats) then
    Result := TSteamUserStats_ResetAllStats(EntrySteamUserStats_ResetAllStats)(achievementstoo)
  else
    Result := False;
end;

procedure SteamwrapInstallDLC(appid: Integer); stdcall;
begin
  if Assigned(EntrySteamApps_InstallDLC) then
    TSteamApps_InstallDLC(EntrySteamApps_InstallDLC)(appid);
end;

procedure SteamwrapUninstallDLC(appid: Integer); stdcall;
begin
  if Assigned(EntrySteamApps_UninstallDLC) then
    TSteamApps_UninstallDLC(EntrySteamApps_UninstallDLC)(appid);
end;

procedure SteamwrapSetOverlayNotificationPosition(notificationposition: Integer); stdcall;
begin
  if Assigned(EntrySteamUtils_SetOverlayNotificationPosition) then
    TSteamUtils_SetOverlayNotificationPosition(EntrySteamUtils_SetOverlayNotificationPosition)(Byte(notificationposition));
end;

{ callback adapters }

procedure OnCallback000(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[0] <> nil) then
  begin
    SetLength(Args, 5);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Args[4] := @Arg5;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[0], Args);
    Args := nil;
  end;
end;

procedure OnCallback001(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[1] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[1], Args);
    Args := nil;
  end;
end;

procedure OnCallback002(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord; Arg6: Int64; Arg7: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[2] <> nil) then
  begin
    SetLength(Args, 7);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Args[4] := @Arg5;
    Args[5] := @Arg6;
    Args[6] := @Arg7;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[2], Args);
    Args := nil;
  end;
end;

procedure OnCallback003(Arg1: Int64; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[3] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[3], Args);
    Args := nil;
  end;
end;

procedure OnCallback004(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[4] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[4], Args);
    Args := nil;
  end;
end;

procedure OnCallback005(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[5] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[5], Args);
    Args := nil;
  end;
end;

procedure OnCallback006(Arg1: Int64; Arg2: TArgumentBuffer128; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[6] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[6], Args);
    Args := nil;
  end;
end;

procedure OnCallback007(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[7] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[7], Args);
    Args := nil;
  end;
end;

procedure OnCallback008(Arg1: Int64; Arg2: LongWord; Arg3: TArgumentBuffer128); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[8] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[8], Args);
    Args := nil;
  end;
end;

procedure OnCallback009(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[9] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[9], Args);
    Args := nil;
  end;
end;

procedure OnCallback010(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[10] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[10], Args);
    Args := nil;
  end;
end;

procedure OnCallback011(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[11] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[11], Args);
    Args := nil;
  end;
end;

procedure OnCallback012(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[12] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[12], Args);
    Args := nil;
  end;
end;

procedure OnSteamServersConnected; cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[13] <> nil) then
  begin
    SetLength(Args, 0);
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[13], Args);
  end;
end;

procedure OnSteamServerConnectFailure(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[14] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[14], Args);
    Args := nil;
  end;
end;

procedure OnSteamServersDisconnected(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[15] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[15], Args);
    Args := nil;
  end;
end;

procedure OnCallback016(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[16] <> nil) then
  begin
    SetLength(Args, 5);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Args[4] := @Arg5;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[16], Args);
    Args := nil;
  end;
end;

procedure OnCallback017(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[17] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[17], Args);
    Args := nil;
  end;
end;

procedure OnCallback018(Arg1: Int64; Arg2: LongWord; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[18] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[18], Args);
    Args := nil;
  end;
end;

procedure OnCallback019(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[19] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[19], Args);
    Args := nil;
  end;
end;

procedure OnCallback020(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[20] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[20], Args);
    Args := nil;
  end;
end;

procedure OnCallback021(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[21] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[21], Args);
    Args := nil;
  end;
end;

procedure OnCallback022(Arg1: TArgumentBuffer256); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[22] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[22], Args);
    Args := nil;
  end;
end;

procedure OnCallback023(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord; Arg6: LongWord; Arg7: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[23] <> nil) then
  begin
    SetLength(Args, 7);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Args[4] := @Arg5;
    Args[5] := @Arg6;
    Args[6] := @Arg7;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[23], Args);
    Args := nil;
  end;
end;

procedure OnCallback024(Arg1: Int64; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[24] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[24], Args);
    Args := nil;
  end;
end;

procedure OnCallback025(Arg1: Int64; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[25] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[25], Args);
    Args := nil;
  end;
end;

procedure OnCallback026(Arg1: Int64; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[26] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[26], Args);
    Args := nil;
  end;
end;

procedure OnCallback027(Arg1: Int64; Arg2: Int64; Arg3: Int64; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[27] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[27], Args);
    Args := nil;
  end;
end;

procedure OnCallback028(Arg1: Int64; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[28] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[28], Args);
    Args := nil;
  end;
end;

procedure OnCallback029(Arg1: Int64; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[29] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[29], Args);
    Args := nil;
  end;
end;

procedure OnCallback030(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[30] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[30], Args);
    Args := nil;
  end;
end;

procedure OnCallback031(Arg1: Int64; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[31] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[31], Args);
    Args := nil;
  end;
end;

procedure OnCallback032(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[32] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[32], Args);
    Args := nil;
  end;
end;

procedure OnCallback033(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[33] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[33], Args);
    Args := nil;
  end;
end;

procedure OnCallback034(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[34] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[34], Args);
    Args := nil;
  end;
end;

procedure OnCallback035(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord; Arg6: LongWord; Arg7: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[35] <> nil) then
  begin
    SetLength(Args, 7);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Args[4] := @Arg5;
    Args[5] := @Arg6;
    Args[6] := @Arg7;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[35], Args);
    Args := nil;
  end;
end;

procedure OnCallback036(Arg1: Int64; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[36] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[36], Args);
    Args := nil;
  end;
end;

procedure OnCallback037(Arg1: Int64; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[37] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[37], Args);
    Args := nil;
  end;
end;

procedure OnCallback038(Arg1: Int64; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[38] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[38], Args);
    Args := nil;
  end;
end;

procedure OnCallback039(Arg1: Int64; Arg2: Int64; Arg3: Int64; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[39] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[39], Args);
    Args := nil;
  end;
end;

procedure OnCallback040(Arg1: Int64; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[40] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[40], Args);
    Args := nil;
  end;
end;

procedure OnCallback041(Arg1: Int64; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[41] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[41], Args);
    Args := nil;
  end;
end;

procedure OnCallback042(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[42] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[42], Args);
    Args := nil;
  end;
end;

procedure OnCallback043(Arg1: Int64; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[43] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[43], Args);
    Args := nil;
  end;
end;

procedure OnCallback044(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[44] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[44], Args);
    Args := nil;
  end;
end;

procedure OnCallback045(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[45] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[45], Args);
    Args := nil;
  end;
end;

procedure OnCallback046(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[46] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[46], Args);
    Args := nil;
  end;
end;

procedure OnUserStatsReceived(Arg1: Int64; Arg2: LongWord; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[47] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[47], Args);
    Args := nil;
  end;
end;

procedure OnUserStatsStored(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[48] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[48], Args);
    Args := nil;
  end;
end;

procedure OnUserAchievementStored(GameID: Int64; GroupAchievement: LongWord; Achievement: TAchievementName; CurrentProgress, MaxProgress: LongWord); cdecl;
var
  Name: AnsiString;
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[49] <> nil) then
  begin
    SetLength(Args, 5);
    Args[0] := @GameID;
    Args[1] := @GroupAchievement;
    Name := Achievement;
    Args[2] := @Name;
    Args[3] := @CurrentProgress;
    Args[4] := @MaxProgress;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[49], Args);
    Args := nil;
  end;
end;

procedure OnCallback050(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[50] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[50], Args);
    Args := nil;
  end;
end;

procedure OnCallback051(Arg1: Int64; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[51] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[51], Args);
    Args := nil;
  end;
end;

procedure OnCallback052(Arg1: LongWord; Arg2: Int64; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord; Arg6: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[52] <> nil) then
  begin
    SetLength(Args, 6);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Args[4] := @Arg5;
    Args[5] := @Arg6;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[52], Args);
    Args := nil;
  end;
end;

procedure OnCallback053(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[53] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[53], Args);
    Args := nil;
  end;
end;

procedure OnUserStatsUnloaded(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[54] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[54], Args);
    Args := nil;
  end;
end;

procedure OnCallback055(Arg1: Int64; Arg2: TArgumentBuffer128; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[55] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[55], Args);
    Args := nil;
  end;
end;

procedure OnCallback056(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[56] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[56], Args);
    Args := nil;
  end;
end;

procedure OnCallback057(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[57] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[57], Args);
    Args := nil;
  end;
end;

procedure OnCallback058(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[58] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[58], Args);
    Args := nil;
  end;
end;

procedure OnCallback059(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[59] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[59], Args);
    Args := nil;
  end;
end;

procedure OnCallback060(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[60] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[60], Args);
    Args := nil;
  end;
end;

procedure OnCallback061(Arg1: LongWord; Arg2: LongWord; Arg3: TArgumentBuffer64); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[61] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[61], Args);
    Args := nil;
  end;
end;

procedure OnCallback062; cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[62] <> nil) then
  begin
    SetLength(Args, 0);
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[62], Args);
  end;
end;

procedure OnCallback063(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[63] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[63], Args);
    Args := nil;
  end;
end;

procedure OnCallback064(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[64] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[64], Args);
    Args := nil;
  end;
end;

procedure OnCallback065(Arg1: LongWord; Arg2: LongWord; Arg3: Int64; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[65] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[65], Args);
    Args := nil;
  end;
end;

procedure OnCallback066(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[66] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[66], Args);
    Args := nil;
  end;
end;

procedure OnCallback067(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[67] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[67], Args);
    Args := nil;
  end;
end;

procedure OnCallback068(Arg1: TArgumentBuffer260; Arg2: LongWord; Arg3: LongWord; Arg4: Int64; Arg5: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[68] <> nil) then
  begin
    SetLength(Args, 5);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Args[4] := @Arg5;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[68], Args);
    Args := nil;
  end;
end;

procedure OnCallback069(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[69] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[69], Args);
    Args := nil;
  end;
end;

procedure OnCallback070(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[70] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[70], Args);
    Args := nil;
  end;
end;

procedure OnCallback071(Arg1: LongWord; Arg2: Int64; Arg3: TArgumentBuffer260); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[71] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[71], Args);
    Args := nil;
  end;
end;

procedure OnCallback072(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[72] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[72], Args);
    Args := nil;
  end;
end;

procedure OnCallback073(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[73] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[73], Args);
    Args := nil;
  end;
end;

procedure OnCallback074(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: TCallbackInt64Values); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[74] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[74], Args);
    Args := nil;
  end;
end;

procedure OnCallback075(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[75] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[75], Args);
    Args := nil;
  end;
end;

procedure OnCallback076(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: TCallbackInt64Values; Arg5: TArgumentBuffer200); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[76] <> nil) then
  begin
    SetLength(Args, 5);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Args[4] := @Arg5;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[76], Args);
    Args := nil;
  end;
end;

procedure OnCallback077(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[77] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[77], Args);
    Args := nil;
  end;
end;

procedure OnCallback078(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[78] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[78], Args);
    Args := nil;
  end;
end;

procedure OnCallback079(Arg1: LongWord; Arg2: Int64; Arg3: LongWord; Arg4: LongWord; Arg5: TArgumentBuffer260; Arg6: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[79] <> nil) then
  begin
    SetLength(Args, 6);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Args[4] := @Arg5;
    Args[5] := @Arg6;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[79], Args);
    Args := nil;
  end;
end;

procedure OnCallback080(Arg1: LongWord; Arg2: Double; Arg3: LongWord; Arg4: LongWord; Arg5: TArgumentText129; Arg6: TArgumentBuffer8000; Arg7: Double; Arg8: Double; Arg9: Double; Arg10: LongWord; Arg11: LongWord; Arg12: LongWord; Arg13: LongWord; Arg14: TArgumentText1025; Arg15: LongWord; Arg16: TArgumentText260; Arg17: LongWord; Arg18: LongWord; Arg19: TArgumentText256; Arg20: LongWord; Arg21: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[80] <> nil) then
  begin
    SetLength(Args, 21);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Args[4] := @Arg5;
    Args[5] := @Arg6;
    Args[6] := @Arg7;
    Args[7] := @Arg8;
    Args[8] := @Arg9;
    Args[9] := @Arg10;
    Args[10] := @Arg11;
    Args[11] := @Arg12;
    Args[12] := @Arg13;
    Args[13] := @Arg14;
    Args[14] := @Arg15;
    Args[15] := @Arg16;
    Args[16] := @Arg17;
    Args[17] := @Arg18;
    Args[18] := @Arg19;
    Args[19] := @Arg20;
    Args[20] := @Arg21;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[80], Args);
    Args := nil;
  end;
end;

procedure OnCallback081(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: TCallbackInt64Values; Arg5: TArgumentBuffer200; Arg6: LongWord; Arg7: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[81] <> nil) then
  begin
    SetLength(Args, 7);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Args[4] := @Arg5;
    Args[5] := @Arg6;
    Args[6] := @Arg7;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[81], Args);
    Args := nil;
  end;
end;

procedure OnCallback082(Arg1: LongWord; Arg2: Int64; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord; Arg6: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[82] <> nil) then
  begin
    SetLength(Args, 6);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Args[4] := @Arg5;
    Args[5] := @Arg6;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[82], Args);
    Args := nil;
  end;
end;

procedure OnCallback083(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[83] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[83], Args);
    Args := nil;
  end;
end;

procedure OnCallback084(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[84] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[84], Args);
    Args := nil;
  end;
end;

procedure OnCallback085(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[85] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[85], Args);
    Args := nil;
  end;
end;

procedure OnCallback086(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[86] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[86], Args);
    Args := nil;
  end;
end;

procedure OnCallback087(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[87] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[87], Args);
    Args := nil;
  end;
end;

procedure OnCallback088(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: TCallbackInt64Values); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[88] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[88], Args);
    Args := nil;
  end;
end;

procedure OnCallback089(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[89] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[89], Args);
    Args := nil;
  end;
end;

procedure OnCallback090(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord; Arg5: TCallbackInt64Values; Arg6: TArgumentBuffer200); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[90] <> nil) then
  begin
    SetLength(Args, 6);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Args[4] := @Arg5;
    Args[5] := @Arg6;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[90], Args);
    Args := nil;
  end;
end;

procedure OnCallback091(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[91] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[91], Args);
    Args := nil;
  end;
end;

procedure OnCallback092(Arg1: Int64; Arg2: LongWord; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[92] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[92], Args);
    Args := nil;
  end;
end;

procedure OnCallback093(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[93] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[93], Args);
    Args := nil;
  end;
end;

procedure OnCallback094; cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[94] <> nil) then
  begin
    SetLength(Args, 0);
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[94], Args);
  end;
end;

procedure OnCallback095(Arg1: LongWord; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[95] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[95], Args);
    Args := nil;
  end;
end;

procedure OnCallback096(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[96] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[96], Args);
    Args := nil;
  end;
end;

procedure OnCallback097(Arg1: LongWord; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[97] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[97], Args);
    Args := nil;
  end;
end;

procedure OnCallback098(Arg1: Int64; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[98] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[98], Args);
    Args := nil;
  end;
end;

procedure OnCallback099(Arg1: Int64; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord; Arg5: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[99] <> nil) then
  begin
    SetLength(Args, 5);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    Args[4] := @Arg5;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[99], Args);
    Args := nil;
  end;
end;

procedure OnCallback100(Arg1: TArgumentRecord9776; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[100] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[100], Args);
    Args := nil;
  end;
end;

procedure OnCallback101(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[101] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[101], Args);
    Args := nil;
  end;
end;

procedure OnCallback102(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[102] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[102], Args);
    Args := nil;
  end;
end;

procedure OnCallback103(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[103] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[103], Args);
    Args := nil;
  end;
end;

procedure OnCallback104(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[104] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[104], Args);
    Args := nil;
  end;
end;

procedure OnCallback105(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[105] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[105], Args);
    Args := nil;
  end;
end;

procedure OnCallback106; cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[106] <> nil) then
  begin
    SetLength(Args, 0);
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[106], Args);
  end;
end;

procedure OnCallback107(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[107] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[107], Args);
    Args := nil;
  end;
end;

procedure OnCallback108; cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[108] <> nil) then
  begin
    SetLength(Args, 0);
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[108], Args);
  end;
end;

procedure OnCallback109; cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[109] <> nil) then
  begin
    SetLength(Args, 0);
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[109], Args);
  end;
end;

procedure OnCallback110; cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[110] <> nil) then
  begin
    SetLength(Args, 0);
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[110], Args);
  end;
end;

procedure OnCallback111; cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[111] <> nil) then
  begin
    SetLength(Args, 0);
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[111], Args);
  end;
end;

procedure OnCallback112; cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[112] <> nil) then
  begin
    SetLength(Args, 0);
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[112], Args);
  end;
end;

procedure OnCallback113; cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[113] <> nil) then
  begin
    SetLength(Args, 0);
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[113], Args);
  end;
end;

procedure OnCallback114; cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[114] <> nil) then
  begin
    SetLength(Args, 0);
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[114], Args);
  end;
end;

procedure OnCallback115; cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[115] <> nil) then
  begin
    SetLength(Args, 0);
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[115], Args);
  end;
end;

procedure OnCallback116(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[116] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[116], Args);
    Args := nil;
  end;
end;

procedure OnCallback117(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[117] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[117], Args);
    Args := nil;
  end;
end;

procedure OnCallback118(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[118] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[118], Args);
    Args := nil;
  end;
end;

procedure OnCallback119(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[119] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[119], Args);
    Args := nil;
  end;
end;

procedure OnCallback120(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[120] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[120], Args);
    Args := nil;
  end;
end;

procedure OnCallback121; cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[121] <> nil) then
  begin
    SetLength(Args, 0);
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[121], Args);
  end;
end;

procedure OnCallback122(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[122] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[122], Args);
    Args := nil;
  end;
end;

procedure OnCallback123(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[123] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[123], Args);
    Args := nil;
  end;
end;

procedure OnCallback124; cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[124] <> nil) then
  begin
    SetLength(Args, 0);
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[124], Args);
  end;
end;

procedure OnCallback125(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[125] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[125], Args);
    Args := nil;
  end;
end;

procedure OnCallback126(Arg1: LongWord; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[126] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[126], Args);
    Args := nil;
  end;
end;

procedure OnCallback127(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[127] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[127], Args);
    Args := nil;
  end;
end;

procedure OnCallback128(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[128] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[128], Args);
    Args := nil;
  end;
end;

procedure OnCallback129(Arg1: TArgumentBuffer64; Arg2: TArgumentBuffer64); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[129] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[129], Args);
    Args := nil;
  end;
end;

procedure OnCallback130(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[130] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[130], Args);
    Args := nil;
  end;
end;

procedure OnCallback131(Arg1: Int64; Arg2: LongWord; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[131] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[131], Args);
    Args := nil;
  end;
end;

procedure OnCallback132(Arg1: Int64; Arg2: LongWord; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[132] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[132], Args);
    Args := nil;
  end;
end;

procedure OnCallback133(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[133] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[133], Args);
    Args := nil;
  end;
end;

procedure OnCallback134(Arg1: Int64; Arg2: TArgumentBuffer256); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[134] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[134], Args);
    Args := nil;
  end;
end;

procedure OnCallback135(Arg1: Int64; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[135] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[135], Args);
    Args := nil;
  end;
end;

procedure OnCallback136(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[136] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[136], Args);
    Args := nil;
  end;
end;

procedure OnCallback137(Arg1: Int64; Arg2: Int64; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[137] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[137], Args);
    Args := nil;
  end;
end;

procedure OnCallback138(Arg1: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[138] <> nil) then
  begin
    SetLength(Args, 1);
    Args[0] := @Arg1;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[138], Args);
    Args := nil;
  end;
end;

procedure OnCallback139(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[139] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[139], Args);
    Args := nil;
  end;
end;

procedure OnCallback140(Arg1: Int64; Arg2: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[140] <> nil) then
  begin
    SetLength(Args, 2);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[140], Args);
    Args := nil;
  end;
end;

procedure OnCallback141(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[141] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[141], Args);
    Args := nil;
  end;
end;

procedure OnCallback142(Arg1: LongWord; Arg2: Int64; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[142] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[142], Args);
    Args := nil;
  end;
end;

procedure OnCallback143(Arg1: LongWord; Arg2: TArgumentBuffer400; Arg3: LongWord; Arg4: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[143] <> nil) then
  begin
    SetLength(Args, 4);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    Args[3] := @Arg4;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[143], Args);
    Args := nil;
  end;
end;

procedure OnCallback144(Arg1: LongWord; Arg2: LongWord; Arg3: LongWord); cdecl;
var
  Args: array of Pointer;
begin
  if (Manager <> nil) and (Manager.FScriptCallbacks.List^[144] <> nil) then
  begin
    SetLength(Args, 3);
    Args[0] := @Arg1;
    Args[1] := @Arg2;
    Args[2] := @Arg3;
    DispatchScriptCallback(Manager.FScriptCallbacks.List^[144], Args);
    Args := nil;
  end;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ 0x6F42E0: registration of the script entry points (called by XDMScript's registration 0x706880 with its
  registration method, VMT slot 0x30 of the registering object) }

procedure RegisterSteamAPPFunctions(Reg: TScriptRegisterProc);
begin
  Reg(' function SteamAPPLoad(libname: string): boolean', @SteamAPPLoad);
  Reg('procedure SteamAPPUnload', @SteamAPPUnload);
  Reg(' function IsSteamAPPLoaded: boolean', @IsSteamAPPLoaded);
  Reg(' function SteamAPPInit: integer', @SteamAPPInit);
  Reg(' function SteamAPPTriggerAchievements(const list: string; const delimiter, quote: char): integer', @SteamAPPTriggerAchievements);
  Reg(' function SteamAPPClearAchievements(const list: string; const delimiter, quote: char): integer', @SteamAPPClearAchievements);
  Reg(' function SteamwrapInit(libname: string): boolean', @SteamwrapInit);
  Reg(' function SteamwrapInitSafe(libname: string; var error: integer): boolean', @SteamwrapInitSafe);
  Reg('procedure SteamwrapFree', @SteamwrapFree);
  Reg(' function SteamwrapIsLoaded: boolean', @SteamwrapIsLoaded);
  Reg(' function SteamwrapIsSteamRunning: boolean', @SteamwrapIsSteamRunning);
  Reg(' function SteamwrapInitCallbacksManager: boolean', @SteamwrapInitCallbacksManager);
  Reg(' function SteamwrapRestartAppIfNecessary(ownappid: integer): boolean', @SteamwrapRestartAppIfNecessary);
  Reg('procedure SteamwrapWriteMiniDump(structuredexceptioncode: integer; var exceptioninfo: pointer; buildid: integer)', @SteamwrapWriteMiniDump);
  Reg('procedure SteamwrapSetMiniDumpComment(const msg: string)', @SteamwrapSetMiniDumpComment);
  Reg('procedure SteamwrapWarningMessageHookToLog(val: boolean)', @SteamwrapWarningMessageHookToLog);
  Reg('procedure SteamwrapSubscribeCallbacks(enabled: boolean)', @SteamwrapSubscribeCallbacks);
  Reg('procedure SteamwrapProgressCallbacks', @SteamwrapProgressCallbacks);
  Reg('procedure SteamwrapSetupCallbacks(index: integer; const addr: pointer)', @SteamwrapSetupCallbacks);
  Reg('procedure SteamwrapSetCallbacksAddr(index, addr: integer)', @SteamwrapSetCallbacksAddr);
  Reg(' function SteamwrapSetCallbacksFunc(index: integer; const func: string): boolean', @SteamwrapSetCallbacksFunc);
  Reg(' function SteamwrapGetCallbacksAddr(index: integer): integer', @SteamwrapGetCallbacksAddr);
  Reg(' function SteamwrapGetCallbacksPtr(index: integer): pointer', @SteamwrapGetCallbacksPtr);
  Reg('procedure SteamwrapClearCallbacks', @SteamwrapClearCallbacks);
  Reg(' function SteamwrapGetProgressCallbacks: string', @SteamwrapGetProgressCallbacks);
  Reg('procedure SteamwrapSetProgressCallbacks(const val: string)', @SteamwrapSetProgressCallbacks);
  Reg(' function SteamwrapGetSecondsSinceAppActive: integer', @SteamwrapGetSecondsSinceAppActive);
  Reg(' function SteamwrapGetSecondsSinceComputerActive: integer', @SteamwrapGetSecondsSinceComputerActive);
  Reg(' function SteamwrapGetConnectedUniverse: string', @SteamwrapGetConnectedUniverse);
  Reg(' function SteamwrapGetServerRealTime: integer', @SteamwrapGetServerRealTime);
  Reg(' function SteamwrapGetIPCountry: string', @SteamwrapGetIPCountry);
  Reg(' function SteamwrapGetImageSize(image: integer; var width, height: integer): boolean', @SteamwrapGetImageSize);
  Reg(' function SteamwrapGetImageRGBA(image: integer; var dest: pointer; destbuffersize: integer): boolean', @SteamwrapGetImageRGBA);
  Reg(' function SteamwrapGetCurrentBatteryPower: integer', @SteamwrapGetCurrentBatteryPower);
  Reg(' function SteamwrapGetAppID: integer', @SteamwrapGetAppID);
  Reg('procedure SteamwrapSetOverlayNotificationPosition(notificationposition: integer)', @SteamwrapSetOverlayNotificationPosition);
  Reg(' function SteamwrapIsAPICallCompleted(const steamapicall: pointer; var failed: boolean): boolean', @SteamwrapIsAPICallCompleted);
  Reg(' function SteamwrapGetAPICallFailureReason(const steamapicall: pointer): integer', @SteamwrapGetAPICallFailureReason);
  Reg(' function SteamwrapGetAPICallResult(const steamapicall: pointer; var callback: pointer; ccallback, callbackexpected: integer; var failed: boolean): boolean', @SteamwrapGetAPICallResult);
  Reg(' function SteamwrapGetIPCCallCount: integer', @SteamwrapGetIPCCallCount);
  Reg('procedure SteamwrapSetWarningMessageHook(fn: pointer)', @SteamwrapSetWarningMessageHook);
  Reg(' function SteamwrapIsOverlayEnabled: boolean', @SteamwrapIsOverlayEnabled);
  Reg(' function SteamwrapOverlayNeedsPresent: boolean', @SteamwrapOverlayNeedsPresent);
  Reg(' function SteamwrapShowGamepadTextInput(inputmode, lineinputmode: integer; description: string; charmax: integer; existingtext: string): boolean', @SteamwrapShowGamepadTextInput);
  Reg(' function SteamwrapGetEnteredGamepadTextLength: integer', @SteamwrapGetEnteredGamepadTextLength);
  Reg(' function SteamwrapGetEnteredGamepadTextInput(text: string; ctext: integer): boolean', @SteamwrapGetEnteredGamepadTextInput);
  Reg(' function SteamwrapGetSteamUILanguage: string', @SteamwrapGetSteamUILanguage);
  Reg(' function SteamwrapIsSteamRunningInVR: boolean', @SteamwrapIsSteamRunningInVR);
  Reg(' function SteamwrapGetSteamUser: integer', @SteamwrapGetSteamUser);
  Reg(' function SteamwrapIsLoggedOn: boolean', @SteamwrapIsLoggedOn);
  Reg('procedure SteamwrapGetSteamIDAcc(var accountid, accountinstance, accounttype, universe: integer)', @SteamwrapGetSteamIDAcc);
  Reg('procedure SteamwrapGetSteamID(var steamid: pointer)', @SteamwrapGetSteamID);
  Reg(' function SteamwrapGetAccountIDFromSteamID(const steamid: pointer): integer', @SteamwrapGetAccountIDFromSteamID);
  Reg(' function SteamwrapGetAccountInstanceFromSteamID(const steamid: pointer): integer', @SteamwrapGetAccountInstanceFromSteamID);
  Reg(' function SteamwrapGetAccountTypeFromSteamID(const steamid: pointer): integer', @SteamwrapGetAccountTypeFromSteamID);
  Reg(' function SteamwrapGetUniverseFromSteamID(const steamid: pointer): integer', @SteamwrapGetUniverseFromSteamID);
  Reg(' function SteamwrapInitiateGameConnection(var authblob: pointer; maxauthblob: integer; const steamidgameserver: pointer; ipserver, portserver: integer; secure: boolean): integer', @SteamwrapInitiateGameConnection);
  Reg('procedure SteamwrapTerminateGameConnection(ipserver, portserver: integer)', @SteamwrapTerminateGameConnection);
  Reg('procedure SteamwrapTrackAppUsageEvent(const gameid: pointer; appusageevent: integer; extrainfo: string)', @SteamwrapTrackAppUsageEvent);
  Reg(' function SteamwrapGetUserDataFolder(var buffer: string; cbuffer: integer): boolean', @SteamwrapGetUserDataFolder);
  Reg('procedure SteamwrapStartVoiceRecording', @SteamwrapStartVoiceRecording);
  Reg('procedure SteamwrapStopVoiceRecording', @SteamwrapStopVoiceRecording);
  Reg(' function SteamwrapGetAvailableVoice(var compressed, cuncompressed: integer; uncompressedvoicedesiredsamplerate: integer): integer', @SteamwrapGetAvailableVoice);
  Reg(' function SteamwrapGetVoice(wantcomp: boolean; var dstbuf: pointer; cdstbufsiz: integer; var bwrt: integer; wantuncomp: boolean; var uncompdstbuf: pointer; cuncompdstbufsiz: integer; var nuncompbwrt: integer; uncompvcedessmprat: integer): integer', @SteamwrapGetVoice);
  Reg(' function SteamwrapDecompressVoice(const compressed: pointer; ccompressed: integer; var destbuffer: pointer; destbuffersize: integer; var byteswritten: integer; desiredsamplerate: integer): integer', @SteamwrapDecompressVoice);
  Reg(' function SteamwrapGetVoiceOptimalSampleRate: integer', @SteamwrapGetVoiceOptimalSampleRate);
  Reg(' function SteamwrapGetAuthSessionTicket(var ticket: pointer; maxticket: integer; var cticket: integer): integer', @SteamwrapGetAuthSessionTicket);
  Reg(' function SteamwrapBeginAuthSession(const authticket: pointer; cauthticket: integer; const steamid: pointer): integer', @SteamwrapBeginAuthSession);
  Reg('procedure SteamwrapEndAuthSession(const steamid: pointer)', @SteamwrapEndAuthSession);
  Reg('procedure SteamwrapCancelAuthTicket(authticket: integer)', @SteamwrapCancelAuthTicket);
  Reg(' function SteamwrapUserHasLicenseForApp(const steamid: pointer; appid: integer): integer', @SteamwrapUserHasLicenseForApp);
  Reg(' function SteamwrapIsBehindNAT: boolean', @SteamwrapIsBehindNAT);
  Reg('procedure SteamwrapAdvertiseGame(steamidgameserver: pointer; ipserver: integer; portserver: integer)', @SteamwrapAdvertiseGame);
  Reg('procedure SteamwrapRequestEncryptedAppTicket(var datatoinclude: pointer; cdatatoinclude: integer; var steamapicall: pointer)', @SteamwrapRequestEncryptedAppTicket);
  Reg(' function SteamwrapGetEncryptedAppTicket(var ticket: pointer; maxticket: integer; var cticket: integer): boolean', @SteamwrapGetEncryptedAppTicket);
  Reg(' function SteamwrapGetGameBadgeLevel(series: integer; foil: boolean): integer', @SteamwrapGetGameBadgeLevel);
  Reg(' function SteamwrapGetPlayerSteamLevel: integer', @SteamwrapGetPlayerSteamLevel);
  Reg(' function SteamwrapRequestCurrentStats: boolean', @SteamwrapRequestCurrentStats);
  Reg(' function SteamwrapGetStatInt32(name: string; var data: integer): boolean', @SteamwrapGetStatInt32);
  Reg(' function SteamwrapGetStatFloat(name: string; var data: float): boolean', @SteamwrapGetStatFloat);
  Reg(' function SteamwrapSetStatInt32(name: string; data: integer): boolean', @SteamwrapSetStatInt32);
  Reg(' function SteamwrapSetStatFloat(name: string; data: float): boolean', @SteamwrapSetStatFloat);
  Reg(' function SteamwrapUpdateAvgRateStat(name: string; countthissession, sessionlength: float): boolean', @SteamwrapUpdateAvgRateStat);
  Reg(' function SteamwrapGetAchievement(name: string; var achieved: boolean): boolean', @SteamwrapGetAchievement);
  Reg(' function SteamwrapSetAchievement(name: string): boolean', @SteamwrapSetAchievement);
  Reg(' function SteamwrapClearAchievement(name: string): boolean', @SteamwrapClearAchievement);
  Reg(' function SteamwrapGetAchievementAndUnlockTime(name: string; var achieved: boolean; var unlocktime: integer): boolean', @SteamwrapGetAchievementAndUnlockTime);
  Reg(' function SteamwrapStoreStats: boolean', @SteamwrapStoreStats);
  Reg(' function SteamwrapGetAchievementIcon(name: string): integer', @SteamwrapGetAchievementIcon);
  Reg(' function SteamwrapGetAchievementDisplayAttribute(name, key: string): string', @SteamwrapGetAchievementDisplayAttribute);
  Reg(' function SteamwrapIndicateAchievementProgress(name: string; curprogress, maxprogress: integer): boolean', @SteamwrapIndicateAchievementProgress);
  Reg(' function SteamwrapGetNumAchievements: integer', @SteamwrapGetNumAchievements);
  Reg(' function SteamwrapGetAchievementName(achievement: integer): string', @SteamwrapGetAchievementName);
  Reg('procedure SteamwrapRequestUserStats(const steamiduser: pointer; var steamapicall: pointer)', @SteamwrapRequestUserStats);
  Reg(' function SteamwrapGetUserStatInt32(const steamiduser: pointer; name: string; var data: integer): boolean', @SteamwrapGetUserStatInt32);
  Reg(' function SteamwrapGetUserStatFloat(const steamiduser: pointer; name: string; var data: float): boolean', @SteamwrapGetUserStatFloat);
  Reg(' function SteamwrapGetUserAchievement(const steamiduser: pointer; name: string; var achieved: boolean): boolean', @SteamwrapGetUserAchievement);
  Reg(' function SteamwrapGetUserAchievementAndUnlockTime(const steamiduser: pointer; name: string; var achieved: boolean; var unlocktime: integer): boolean', @SteamwrapGetUserAchievementAndUnlockTime);
  Reg(' function SteamwrapResetAllStats(achievementstoo: boolean): boolean', @SteamwrapResetAllStats);
  Reg('procedure SteamwrapFindOrCreateLeaderboard(leaderboardname: string; leaderboardsortmethod: integer; leaderboarddisplaytype: integer; var steamapicall: pointer)', @SteamwrapFindOrCreateLeaderboard);
  Reg('procedure SteamwrapFindLeaderboard(leaderboardname: string; var steamapicall: pointer)', @SteamwrapFindLeaderboard);
  Reg(' function SteamwrapGetLeaderboardName(const steamleaderboard: pointer): string', @SteamwrapGetLeaderboardName);
  Reg(' function SteamwrapGetLeaderboardEntryCount(const steamleaderboard: pointer): integer', @SteamwrapGetLeaderboardEntryCount);
  Reg(' function SteamwrapGetLeaderboardSortMethod(const steamleaderboard: pointer): integer', @SteamwrapGetLeaderboardSortMethod);
  Reg(' function SteamwrapGetLeaderboardDisplayType(const steamleaderboard: pointer): integer', @SteamwrapGetLeaderboardDisplayType);
  Reg('procedure SteamwrapDownloadLeaderboardEntries(const steamleaderboard: pointer; leaderboarddatarequest, rangestart, rangeend: integer; var steamapicall: pointer)', @SteamwrapDownloadLeaderboardEntries);
  Reg('procedure SteamwrapDownloadLeaderboardEntriesForUsers(const steamleaderboard: pointer; var users: pointer; cusers: integer; var steamapicall: pointer)', @SteamwrapDownloadLeaderboardEntriesForUsers);
  Reg(' function SteamwrapGetDownloadedLeaderboardEntry(const steamleaderboardentries: pointer; index: integer; var leaderboardentry: pointer; var details: integer; detailsmax: integer): boolean', @SteamwrapGetDownloadedLeaderboardEntry);
  Reg('procedure SteamwrapUploadLeaderboardScore(const steamleaderboard: pointer; leaderboarduploadscoremethod: integer; score: integer; var scoredetails: integer; scoredetailscount: integer; var steamapicall: pointer)', @SteamwrapUploadLeaderboardScore);
  Reg('procedure SteamwrapAttachLeaderboardUGC(const steamleaderboard: pointer; const ugc: pointer; var steamapicall: pointer)', @SteamwrapAttachLeaderboardUGC);
  Reg('procedure SteamwrapGetNumberOfCurrentPlayers(var steamapicall: pointer)', @SteamwrapGetNumberOfCurrentPlayers);
  Reg('procedure SteamwrapRequestGlobalAchievementPercentages(var steamapicall: pointer)', @SteamwrapRequestGlobalAchievementPercentages);
  Reg(' function SteamwrapGetMostAchievedAchievementInfo(var name: string; namebuflen: integer; var percent: float; var achieved: boolean): integer', @SteamwrapGetMostAchievedAchievementInfo);
  Reg(' function SteamwrapGetAchievementAchievedPercent(name: string; var percent: float): boolean', @SteamwrapGetAchievementAchievedPercent);
  Reg('procedure SteamwrapRequestGlobalStats(historydays: integer; var steamapicall: pointer)', @SteamwrapRequestGlobalStats);
  Reg(' function SteamwrapGetGlobalStatInt64(statname: string; var data: pointer): boolean', @SteamwrapGetGlobalStatInt64);
  Reg(' function SteamwrapGetGlobalStatDouble(statname: string; var data: pointer): boolean', @SteamwrapGetGlobalStatDouble);
  Reg(' function SteamwrapGetGlobalStatHistoryInt64(statname: string; var data: pointer; cdata: integer): integer', @SteamwrapGetGlobalStatHistoryInt64);
  Reg(' function SteamwrapGetGlobalStatHistoryDouble(statname: string; var data: pointer; cdata: integer): integer', @SteamwrapGetGlobalStatHistoryDouble);
  Reg(' function SteamwrapFriendsGetPersonaName: string', @SteamwrapFriendsGetPersonaName);
  Reg(' function SteamwrapFriendsSetPersonaName(var name: string): integer', @SteamwrapFriendsSetPersonaName);
  Reg(' function SteamwrapFriendsGetPersonaState: integer', @SteamwrapFriendsGetPersonaState);
  Reg(' function SteamwrapFriendsGetFriendCount(friendflags: integer): integer', @SteamwrapFriendsGetFriendCount);
  Reg('procedure SteamwrapFriendsGetFriendByIndex(friendindex, friendflags: integer; var steamid: pointer)', @SteamwrapFriendsGetFriendByIndex);
  Reg(' function SteamwrapFriendsGetFriendRelationship(const friendid: pointer): integer', @SteamwrapFriendsGetFriendRelationship);
  Reg(' function SteamwrapFriendsGetFriendPersonaState(const friendid: pointer): integer', @SteamwrapFriendsGetFriendPersonaState);
  Reg(' function SteamwrapFriendsGetFriendPersonaName(const friendid: pointer): string', @SteamwrapFriendsGetFriendPersonaName);
  Reg(' function SteamwrapFriendsGetFriendGamePlayed(const friendid: pointer; var friendgameinfo: pointer): boolean', @SteamwrapFriendsGetFriendGamePlayed);
  Reg(' function SteamwrapFriendsGetFriendPersonaNameHistory(const friendid: pointer; personanamenum: integer): string', @SteamwrapFriendsGetFriendPersonaNameHistory);
  Reg(' function SteamwrapFriendsGetPlayerNickname(const playerid: pointer): string', @SteamwrapFriendsGetPlayerNickname);
  Reg(' function SteamwrapFriendsHasFriend(const friendid: pointer; friendflags: integer): boolean', @SteamwrapFriendsHasFriend);
  Reg(' function SteamwrapIsSubscribed: boolean', @SteamwrapIsSubscribed);
  Reg(' function SteamwrapIsLowViolence: boolean', @SteamwrapIsLowViolence);
  Reg(' function SteamwrapIsCybercafe: boolean', @SteamwrapIsCybercafe);
  Reg(' function SteamwrapIsVACBanned: boolean', @SteamwrapIsVACBanned);
  Reg(' function SteamwrapGetCurrentGameLanguage: string', @SteamwrapGetCurrentGameLanguage);
  Reg(' function SteamwrapGetAvailableGameLanguages: string', @SteamwrapGetAvailableGameLanguages);
  Reg(' function SteamwrapIsSubscribedApp(appid: integer): boolean', @SteamwrapIsSubscribedApp);
  Reg(' function SteamwrapIsDlcInstalled(appid: integer): boolean', @SteamwrapIsDlcInstalled);
  Reg(' function SteamwrapGetEarliestPurchaseUnixTime(appid: integer): integer', @SteamwrapGetEarliestPurchaseUnixTime);
  Reg(' function SteamwrapIsSubscribedFromFreeWeekend: boolean', @SteamwrapIsSubscribedFromFreeWeekend);
  Reg(' function SteamwrapGetDLCCount: integer', @SteamwrapGetDLCCount);
  Reg(' function SteamwrapGetDLCDataByIndex(idlc: integer; var appid: integer; var isavailable: boolean; var name: string; namepbuffersize: integer): boolean', @SteamwrapGetDLCDataByIndex);
  Reg('procedure SteamwrapInstallDLC(appid: integer)', @SteamwrapInstallDLC);
  Reg('procedure SteamwrapUninstallDLC(appid: integer)', @SteamwrapUninstallDLC);
  Reg('procedure SteamwrapRequestAppProofOfPurchaseKey(appid: integer)', @SteamwrapRequestAppProofOfPurchaseKey);
  Reg(' function SteamwrapGetCurrentBetaName(var name: string; namepbuffersize: integer): boolean', @SteamwrapGetCurrentBetaName);
  Reg(' function SteamwrapMarkContentCorrupt(ismissingfilesonly: boolean): boolean', @SteamwrapMarkContentCorrupt);
  Reg(' function SteamwrapGetInstalledDepots(appid: integer; var depots: integer; maxdepots: integer): integer', @SteamwrapGetInstalledDepots);
  Reg(' function SteamwrapGetAppInstallDir(appid: integer; var folder: string; folderpbuffersize: integer): integer', @SteamwrapGetAppInstallDir);
  Reg(' function SteamwrapIsAppInstalled(appid: integer): boolean', @SteamwrapIsAppInstalled);
  Reg('procedure SteamwrapGetAppOwner(var steamid: pointer)', @SteamwrapGetAppOwner);
  Reg(' function SteamwrapGetLaunchQueryParam(var key: string): string', @SteamwrapGetLaunchQueryParam);
  Reg(' function SteamwrapAppListGetNumInstalledApps: integer', @SteamwrapAppListGetNumInstalledApps);
  Reg(' function SteamwrapAppListGetInstalledApps(var appid: integer; unmaxappids: integer): integer', @SteamwrapAppListGetInstalledApps);
  Reg(' function SteamwrapAppListGetAppName(nappid: integer; var name: string; namemax: integer): integer', @SteamwrapAppListGetAppName);
  Reg(' function SteamwrapAppListGetAppInstallDir(nappid: integer; var directory: string; namemax: integer): integer', @SteamwrapAppListGetAppInstallDir);
  Reg(' function SteamwrapAppListGetAppBuildId(nappid: integer): integer', @SteamwrapAppListGetAppBuildId);
  Reg(' function SteamIsWorkshopPrepared: boolean', @SteamIsWorkshopPrepared);
  Reg(' function SteamIsWorkshopDownloading: boolean', @SteamIsWorkshopDownloading);
  Reg(' function SteamIsWorkshopUploading: boolean', @SteamIsWorkshopUploading);
  Reg(' function SteamPrepareWorkshop(const loading, autoupdate: boolean): boolean', @SteamPrepareWorkshop);
  Reg(' function SteamLoadWorkshopItems: integer', @SteamLoadWorkshopItems);
  Reg('procedure SteamWorkshopCallback(const smhnd: integer; const onrequestugcdetails, oncreateitem, onsubmititemupdate, ongetitemupdateprogress, onworkshopautoupdate: string)', @SteamWorkshopCallback);
  Reg(' function SteamSyncWorkshopItems(const parser: integer): integer', @SteamSyncWorkshopItems);
  Reg(' function SteamGetWorkshopAutoupdate: boolean', @SteamGetWorkshopAutoupdate);
  Reg('procedure SteamSetWorkshopAutoupdate(const val: boolean)', @SteamSetWorkshopAutoupdate);
  Reg(' function SteamGetWorkshopNumsloaded: integer', @SteamGetWorkshopNumsloaded);
  Reg(' function SteamGetWorkshopNumsubscribed: integer', @SteamGetWorkshopNumsubscribed);
  Reg(' function SteamGetWorkshopCreate: integer', @SteamGetWorkshopCreate);
  Reg(' function SteamGetWorkshopUpload: integer', @SteamGetWorkshopUpload);
  Reg(' function SteamGetWorkshopHandle: integer', @SteamGetWorkshopHandle);
  Reg(' function SteamGetWorkshopUpdStatus: integer', @SteamGetWorkshopUpdStatus);
  Reg(' function SteamGetWorkshopUpdBytesDone: integer', @SteamGetWorkshopUpdBytesDone);
  Reg(' function SteamGetWorkshopUpdBytesTotal: integer', @SteamGetWorkshopUpdBytesTotal);
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ script entry points 0x6F896C..0x6FB198 }

function SteamAPPLoad(const LibName: AnsiString): Boolean; stdcall;
begin
  Result := GameUnit358.Sub_006ECCA0(PAnsiChar(LibName));
end;

procedure SteamAPPUnload; stdcall;
begin
  XSteamApp.Sub_006ECE00;
end;

function IsSteamAPPLoaded: Boolean; stdcall;
begin
  Result := XSteamApp.Sub_006ECE58;
end;

function SteamAPPInit: Integer; stdcall;
begin
  Result := XSteamApp.Sub_006ECE64;
end;

function SteamAPPTriggerAchievements(const List: AnsiString; Delimiter, Quote: AnsiChar): Integer; stdcall;
begin
  Result := XSteamApp.Sub_006ECEB8(List, Delimiter, Quote);
end;

function SteamAPPClearAchievements(const List: AnsiString; Delimiter, Quote: AnsiChar): Integer; stdcall;
begin
  Result := XSteamApp.Sub_006ECFF8(List, Delimiter, Quote);
end;

function SteamwrapInit(const LibName: AnsiString): Boolean; stdcall;
begin
  SteamwrapInitialized := False;
  FreeSteamCallbacksManager;
  Result := (GameUnit404.Sub_006F415C or XSteamApp.Sub_006ED1F0(LibName)) and Assigned(EntrySystem_InitWrapper)
    and TSystem_InitWrapper(EntrySystem_InitWrapper)();
  if Result then
  begin
    SteamwrapInitialized := True;
    InitSteamCallbacksManager(nil);
  end;
end;

function SteamwrapInitSafe(const LibName: AnsiString; var Error: Integer): Boolean; stdcall;
begin
  try
    Error := 1;
    Result := False;
    SteamwrapInitialized := False;
    FreeSteamCallbacksManager;
    Error := 2;
    if not GameUnit404.Sub_006F415C and not XSteamApp.Sub_006ED1F0(LibName) then Exit;
    Error := 3;
    if not Assigned(EntrySystem_InitWrapper) then Exit;
    Error := 4;
    if not TSystem_InitWrapper(EntrySystem_InitWrapper)() then Exit;
    Error := 5;
    InitSteamCallbacksManager(nil);
    SteamwrapInitialized := True;
    Error := 0;
    Result := True;
  except
    Result := False;
  end;
end;

procedure SteamwrapFree; stdcall;
begin
  SteamwrapInitialized := False;
  FreeSteamCallbacksManager;
  if Assigned(EntrySystem_ShutdownWrapper) then
    TSystem_ShutdownWrapper(EntrySystem_ShutdownWrapper)();
  GameUnit404.Sub_006F3370;
end;

function SteamwrapIsLoaded: Boolean; stdcall;
begin
  Result := GameUnit404.Sub_006F415C;
end;

function SteamwrapIsSteamRunning: Boolean; stdcall;
begin
  if Assigned(EntrySystem_IsSteamRunning) then
    Result := SteamwrapInitialized
  else
    Result := False;
end;

function SteamwrapInitCallbacksManager: Boolean; stdcall;
begin
  InitSteamCallbacksManager(nil);
  Result := Manager <> nil;
end;

procedure SteamwrapWriteMiniDump(StructuredExceptionCode: Integer; var ExceptionInfo: Pointer; BuildID: Integer); stdcall;
begin
  if not Assigned(EntrySystem_WriteMiniDump) then Exit;
  TSystem_WriteMiniDump(EntrySystem_WriteMiniDump)(StructuredExceptionCode, ExceptionInfo, BuildID);
end;

procedure SteamwrapWarningMessageHookToLog(Val: Boolean); stdcall;
begin
  { PORT: the native code calls the hook setter only when it is assigned (the template carrier inverted the test) }
  if Assigned(EntrySteamUtils_SetWarningMessageHook) then
    if Val then
      TSteamUtils_SetWarningMessageHook(EntrySteamUtils_SetWarningMessageHook)(@SteamwrapWarningMessageLog)
    else
      TSteamUtils_SetWarningMessageHook(EntrySteamUtils_SetWarningMessageHook)(nil);
end;

procedure SteamwrapSubscribeCallbacks(Enabled: Boolean); stdcall;
begin
  if not GameUnit404.Sub_006F415C then Exit;
  if Manager = nil then Exit;
  if Enabled then
    Manager.SetCadencer(XProject.Project.Cadencer)
  else
    Manager.SetCadencer(nil);
end;

procedure SteamwrapProgressCallbacks; stdcall;
begin
  if not GameUnit404.Sub_006F415C then Exit;
  if Manager = nil then Exit;
  Manager.UpdateCallbacks;
end;

procedure SteamwrapSetupCallbacks(Index: Integer; const Addr: Pointer); stdcall;
begin
  if not GameUnit404.Sub_006F415C then Exit;
  if Manager = nil then Exit;
  Manager.SetupCallback(Index, Addr);
end;

procedure SteamwrapSetCallbacksAddr(Index: Integer; Addr: Pointer); stdcall;
begin
  if not GameUnit404.Sub_006F415C then Exit;
  if Manager = nil then Exit;
  Manager.SetCallbacksAddr(Index, Addr);
end;

function SteamwrapSetCallbacksFunc(Index: Integer; const Func: AnsiString): Boolean; stdcall;
begin
  if GameUnit404.Sub_006F415C and (Manager <> nil) then
    Result := Manager.SetCallbacksFunc(Index, Func)
  else
    Result := False;
end;

function SteamwrapGetCallbacksAddr(Index: Integer): Pointer; stdcall;
begin
  if GameUnit404.Sub_006F415C and (Manager <> nil) then
    Result := Manager.GetCallbacksAddr(Index)
  else
    Result := nil;
end;

function SteamwrapGetCallbacksPtr(Index: Integer): Pointer; stdcall;
begin
  if GameUnit404.Sub_006F415C and (Manager <> nil) then
    Result := Manager.GetCallbacksPtr(Index)
  else
    Result := nil;
end;

procedure SteamwrapClearCallbacks; stdcall;
begin
  if not GameUnit404.Sub_006F415C then Exit;
  if Manager = nil then Exit;
  Manager.ClearCallbacks;
end;

function SteamwrapGetProgressCallbacks: AnsiString; stdcall;
begin
  if GameUnit404.Sub_006F415C and (Manager <> nil) then
    Result := Manager.GetProgressFuncName
  else
    Result := '';
end;

procedure SteamwrapSetProgressCallbacks(const Val: AnsiString); stdcall;
begin
  if not GameUnit404.Sub_006F415C then Exit;
  if Manager = nil then Exit;
  Manager.SetProgressFunc(Val);
end;

function SteamUniverseName(Universe: Integer): AnsiString;
begin
  case Universe and $7F of
    0: Result := 'UniverseInvalid';
    1: Result := 'UniversePublic';
    2: Result := 'UniverseBeta';
    3: Result := 'UniverseInternal';
    4: Result := 'UniverseDev';
    5: Result := 'UniverseM';
  else
    Result := '';
  end;
end;

function SteamwrapGetConnectedUniverse: AnsiString; stdcall;
begin
  if Assigned(EntrySteamUtils_GetConnectedUniverse) then
    Result := SteamUniverseName(TSteamUtils_GetConnectedUniverse(EntrySteamUtils_GetConnectedUniverse)())
  else
    Result := SteamUniverseName(0);
end;

function SteamwrapGetImageSize(Image: Integer; var Width, Height: Integer): Boolean; stdcall;
begin
  if Assigned(EntrySteamUtils_GetImageSize) then
    Result := TSteamUtils_GetImageSize(EntrySteamUtils_GetImageSize)(Image, @Width, @Height)
  else
    Result := False;
end;

function SteamwrapGetImageRGBA(Image: Integer; var Dest: Pointer; DestBufferSize: Integer): Boolean; stdcall;
begin
  if Assigned(EntrySteamUtils_GetImageRGBA) then
    Result := TSteamUtils_GetImageRGBA(EntrySteamUtils_GetImageRGBA)(Image, Dest, DestBufferSize)
  else
    Result := False;
end;

procedure SteamwrapGetSteamIDAcc(var AccountID, AccountInstance, AccountType, Universe: Integer); stdcall;
var
  R: TSteamHandle;
begin
  if Assigned(EntrySteamUser_GetSteamID) then
  begin
    R := TSteamUser_GetSteamID(EntrySteamUser_GetSteamID)();
    AccountID := GameUnit402.Sub_006ECBE8(@R);
    AccountInstance := GameUnit402.Sub_006ECBEC(@R);
    AccountType := GameUnit402.Sub_006ECC04(@R) and $7F;
    Universe := GameUnit402.Sub_006ECC0C(@R) and $7F;
  end
  else
  begin
    AccountID := 0;
    AccountInstance := 0;
    AccountType := 0;
    Universe := 0;
  end;
end;

function SteamwrapGetAccountIDFromSteamID(const SteamID: Pointer): Integer; stdcall;
begin
  if SteamID <> nil then Result := GameUnit402.Sub_006ECBE8(SteamID) else Result := 0;
end;

function SteamwrapGetAccountInstanceFromSteamID(const SteamID: Pointer): Integer; stdcall;
begin
  if SteamID <> nil then Result := GameUnit402.Sub_006ECBEC(SteamID) else Result := 0;
end;

function SteamwrapGetAccountTypeFromSteamID(const SteamID: Pointer): Integer; stdcall;
begin
  if SteamID <> nil then Result := GameUnit402.Sub_006ECC04(SteamID) and 127 else Result := 0;
end;

function SteamwrapGetUniverseFromSteamID(const SteamID: Pointer): Integer; stdcall;
begin
  if SteamID <> nil then Result := GameUnit402.Sub_006ECC0C(SteamID) and 127 else Result := 0;
end;

function SteamwrapGetAvailableVoice(var Compressed, CUncompressed: Integer; UncompressedVoiceDesiredSampleRate: Integer): Integer; stdcall;
begin
  if Assigned(EntrySteamUser_GetAvailableVoice) then
    Result := TSteamUser_GetAvailableVoice(EntrySteamUser_GetAvailableVoice)(@Compressed, @CUncompressed,
      UncompressedVoiceDesiredSampleRate) and 127
  else
    Result := 0;
end;

function SteamwrapGetVoice(WantComp: Boolean; var DstBuf: Pointer; CDstBufSiz: Integer; var BWrt: Integer; WantUncomp: Boolean; var UncompDstBuf: Pointer; CUncompDstBufSiz: Integer; var NUncompBWrt: Integer; UncompVceDesSmpRat: Integer): Integer; stdcall;
begin
  if Assigned(EntrySteamUser_GetVoice) then
    Result := TSteamUser_GetVoice(EntrySteamUser_GetVoice)(WantComp, DstBuf, CDstBufSiz, @BWrt, WantUncomp,
      UncompDstBuf, CUncompDstBufSiz, @NUncompBWrt, UncompVceDesSmpRat) and 127
  else
    Result := 0;
end;

function SteamwrapDecompressVoice(const Compressed: Pointer; CCompressed: Integer; var DestBuffer: Pointer; DestBufferSize: Integer; var BytesWritten: Integer; DesiredSampleRate: Integer): Integer; stdcall;
begin
  if Assigned(EntrySteamUser_DecompressVoice) then
    Result := TSteamUser_DecompressVoice(EntrySteamUser_DecompressVoice)(Compressed, CCompressed, DestBuffer,
      DestBufferSize, @BytesWritten, DesiredSampleRate) and 127
  else
    Result := 0;
end;

function SteamwrapGetAuthSessionTicket(var Ticket: Pointer; MaxTicket: Integer; var CTicket: Integer): Integer; stdcall;
begin
  if Assigned(EntrySteamUser_GetAuthSessionTicket) then
    Result := TSteamUser_GetAuthSessionTicket(EntrySteamUser_GetAuthSessionTicket)(Ticket, MaxTicket, @CTicket)
  else
    Result := 0;
end;

function SteamwrapGetEncryptedAppTicket(var Ticket: Pointer; MaxTicket: Integer; var CTicket: Integer): Boolean; stdcall;
begin
  if Assigned(EntrySteamUser_GetEncryptedAppTicket) then
    Result := TSteamUser_GetEncryptedAppTicket(EntrySteamUser_GetEncryptedAppTicket)(Ticket, MaxTicket, @CTicket)
  else
    Result := False;
end;

function SteamwrapGetGameBadgeLevel(Series: Integer; Foil: Boolean): Integer; stdcall;
begin
  if Assigned(EntrySteamUser_GetGameBadgeLevel) then
    Result := TSteamUser_GetGameBadgeLevel(EntrySteamUser_GetGameBadgeLevel)(Series, Foil)
  else
    Result := 0;
end;

procedure SteamwrapRequestUserStats(const SteamIDUser: PInt64; var SteamAPICall: PInt64); stdcall;
begin
  if Assigned(EntrySteamUserStats_RequestUserStats) and (SteamIDUser <> nil) then
  begin
    if SteamAPICall = nil then GetMem(SteamAPICall, 8);
    SteamAPICall^ := TSteamUserStats_RequestUserStats(EntrySteamUserStats_RequestUserStats)(SteamIDUser^);
  end;
end;

procedure SteamwrapDownloadLeaderboardEntries(const SteamLeaderboard: PInt64; LeaderboardDataRequest, RangeStart, RangeEnd: Integer; var SteamAPICall: PInt64); stdcall;
begin
  if Assigned(EntrySteamUserStats_DownloadLeaderboardEntries) and (SteamLeaderboard <> nil) then
  begin
    if SteamAPICall = nil then New(SteamAPICall);
    SteamAPICall^ := TSteamUserStats_DownloadLeaderboardEntries(EntrySteamUserStats_DownloadLeaderboardEntries)(
      SteamLeaderboard^, Byte(LeaderboardDataRequest), RangeStart, RangeEnd);
  end;
end;

procedure SteamwrapDownloadLeaderboardEntriesForUsers(const SteamLeaderboard: PInt64; var Users: Integer; CUsers: Integer; var SteamAPICall: PInt64); stdcall;
begin
  if not Assigned(EntrySteamUserStats_DownloadLeaderboardEntriesForUsers) or (SteamLeaderboard = nil) then Exit;
  if SteamAPICall = nil then New(SteamAPICall);
  SteamAPICall^ := TSteamUserStats_DownloadLeaderboardEntriesForUsers(
    EntrySteamUserStats_DownloadLeaderboardEntriesForUsers)(SteamLeaderboard^, Users, CUsers);
end;

procedure SteamwrapUploadLeaderboardScore(const SteamLeaderboard: PInt64; LeaderboardUploadScoreMethod: Integer; Score: Integer; var ScoreDetails: Integer; ScoreDetailsCount: Integer; var SteamAPICall: PInt64); stdcall;
begin
  if Assigned(EntrySteamUserStats_UploadLeaderboardScore) and (SteamLeaderboard <> nil) then
  begin
    if SteamAPICall = nil then New(SteamAPICall);
    SteamAPICall^ := TSteamUserStats_UploadLeaderboardScore(EntrySteamUserStats_UploadLeaderboardScore)(
      SteamLeaderboard^, Byte(LeaderboardUploadScoreMethod), Score, ScoreDetails, ScoreDetailsCount);
  end;
end;

procedure SteamwrapAttachLeaderboardUGC(const SteamLeaderboard: PInt64; const UGC: PInt64; var SteamAPICall: PInt64); stdcall;
begin
  if not Assigned(EntrySteamUserStats_AttachLeaderboardUGC) or (SteamLeaderboard = nil) or (UGC = nil) then Exit;
  if SteamAPICall = nil then New(SteamAPICall);
  SteamAPICall^ := TSteamUserStats_AttachLeaderboardUGC(EntrySteamUserStats_AttachLeaderboardUGC)(SteamLeaderboard^,
    UGC^);
end;

function SteamwrapGetInstalledDepots(AppID: Integer; var Depots: Integer; MaxDepots: Integer): Integer; stdcall;
begin
  if Assigned(EntrySteamApps_GetInstalledDepots) then
    Result := TSteamApps_GetInstalledDepots(EntrySteamApps_GetInstalledDepots)(AppID, @Depots, MaxDepots)
  else
    Result := 0;
end;

function SteamwrapAppListGetInstalledApps(var AppID: Integer; UnMaxAppIDs: Integer): Integer; stdcall;
begin
  if Assigned(EntrySteamAppList_GetInstalledApps) then
    Result := TSteamAppList_GetInstalledApps(EntrySteamAppList_GetInstalledApps)(@AppID, UnMaxAppIDs)
  else
    Result := 0;
end;

function SteamIsWorkshopPrepared: Boolean; stdcall;
begin
  Result := (GetSteamCallbacksManager <> nil) and GetSteamCallbacksManager.IsWorkshopPrepared;
end;

function SteamIsWorkshopDownloading: Boolean; stdcall;
begin
  Result := (GetSteamCallbacksManager <> nil) and GetSteamCallbacksManager.IsWorkshopDownloading;
end;

function SteamIsWorkshopUploading: Boolean; stdcall;
begin
  Result := (GetSteamCallbacksManager <> nil) and GetSteamCallbacksManager.IsWorkshopUploading;
end;

function SteamPrepareWorkshop(const Loading, AutoUpdate: Boolean): Boolean; stdcall;
begin
  if SteamwrapIsInitialized then
  begin
    if GetSteamCallbacksManager = nil then
      InitSteamCallbacksManager(nil);
    if GetSteamCallbacksManager <> nil then
    begin
      if not GetSteamCallbacksManager.IsWorkshopPrepared then
        GetSteamCallbacksManager.PrepareWorkshop(Loading, GetSteamCallbacksManager.FOnModEvent)
      else if Loading then
        GetSteamCallbacksManager.LoadWorkshopItems;
      GetSteamCallbacksManager.FCheckSubscriptions := AutoUpdate;
    end;
  end;
  Result := (GetSteamCallbacksManager <> nil) and GetSteamCallbacksManager.IsWorkshopPrepared;
end;

function SteamLoadWorkshopItems: Integer; stdcall;
begin
  { PORT: the native routine returns an unset register (EBX of the caller); the item count is discarded }
  Result := 0;
  if SteamwrapIsInitialized and (GetSteamCallbacksManager <> nil) and GetSteamCallbacksManager.IsWorkshopPrepared then
    GetSteamCallbacksManager.LoadWorkshopItems;
end;

procedure SteamWorkshopCallback(const SmHnd: Integer; const OnRequestUGCDetails, OnCreateItem, OnSubmitItemUpdate, OnGetItemUpdateProgress, OnWorkshopAutoupdate: AnsiString); stdcall;
begin
  if SteamwrapIsInitialized and (GetSteamCallbacksManager <> nil) then
  begin
    GetSteamCallbacksManager.FScript := XDMScript.Sub_00706000(Sub_00705944, TObject(PtrInt(SmHnd)));
    GetSteamCallbacksManager.FModEventFunc1 := OnRequestUGCDetails;
    GetSteamCallbacksManager.FModEventFunc2 := OnCreateItem;
    GetSteamCallbacksManager.FModEventFunc3 := OnSubmitItemUpdate;
    GetSteamCallbacksManager.FModEventFunc4 := OnGetItemUpdateProgress;
    GetSteamCallbacksManager.FModEventFunc5 := OnWorkshopAutoupdate;
  end;
end;

function SteamSyncWorkshopItems(const Parser: TOSWParserStruct): Integer; stdcall;
begin
  if SteamwrapIsInitialized and (GetSteamCallbacksManager <> nil) and GetSteamCallbacksManager.IsWorkshopPrepared then
    Result := GetSteamCallbacksManager.SyncWorkshopItems(Parser)
  else
    Result := 0;
end;

function SteamGetWorkshopAutoupdate: Boolean; stdcall;
begin
  if (GetSteamCallbacksManager = nil) or not GetSteamCallbacksManager.FCheckSubscriptions then
  begin
    Result := False;
    Exit;
  end;
  Result := True;
end;

procedure SteamSetWorkshopAutoupdate(const Val: Boolean); stdcall;
begin
  if GetSteamCallbacksManager <> nil then GetSteamCallbacksManager.FCheckSubscriptions := Val;
end;

function SteamGetWorkshopNumsloaded: Integer; stdcall;
begin
  if GetSteamCallbacksManager <> nil then Result := GetSteamCallbacksManager.FInstalledCount else Result := 0;
end;

function SteamGetWorkshopNumsubscribed: Integer; stdcall;
begin
  if GetSteamCallbacksManager <> nil then Result := GetSteamCallbacksManager.FSubscribedCount else Result := 0;
end;

function SteamGetWorkshopCreate: Integer; stdcall;
begin
  if (GetSteamCallbacksManager <> nil) and (GetSteamCallbacksManager.FPendingMod <> nil) then
    Result := GetSteamCallbacksManager.FPendingMod.Sub_0089316C
  else
    Result := -1;
end;

function SteamGetWorkshopUpload: Integer; stdcall;
begin
  if (GetSteamCallbacksManager <> nil) and (GetSteamCallbacksManager.FUpdatingMod <> nil) then
    Result := GetSteamCallbacksManager.FUpdatingMod.Sub_0089316C
  else
    Result := -1;
end;

function SteamGetWorkshopHandle: Integer; stdcall;
begin
  { the low 32 bits of the update handle }
  if GetSteamCallbacksManager <> nil then Result := Integer(GetSteamCallbacksManager.FUpdateHandle) else Result := 0;
end;

function SteamGetWorkshopUpdStatus: Integer; stdcall;
begin
  if GetSteamCallbacksManager <> nil then Result := Ord(GetSteamCallbacksManager.FUpdateStatus) else Result := 0;
end;

function SteamGetWorkshopUpdBytesDone: Integer; stdcall;
begin
  if GetSteamCallbacksManager <> nil then
    Result := OSWGeometry.Sub_004A6A5C(GetSteamCallbacksManager.FBytesProcessed / 1024)
  else
    Result := 0;
end;

function SteamGetWorkshopUpdBytesTotal: Integer; stdcall;
begin
  if GetSteamCallbacksManager <> nil then
    Result := OSWGeometry.Sub_004A6A5C(GetSteamCallbacksManager.FBytesTotal / 1024)
  else
    Result := 0;
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ native callback handlers 0x703830..0x703B14 }

procedure OnUGCDetailsReceived(R: TSteamUGCDetailsRecord); cdecl;
var
  E: TOSWModLib;
  D: TOSWModDat;
begin
  E := GetModLibrary.Sub_008935A8(R.PublishedFileID);
  if (E <> nil) and (E.Data <> nil) then
  begin
    D := E.Data;
    D.PublishedFileID := R.PublishedFileID;
    D.CreatorAppID := R.CreatorAppID;
    D.ConsumerAppID := R.ConsumerAppID;
    D.Title := Trim(StrPas(R.Title));
    D.Description := Trim(StrPas(R.Description));
    D.OwnerSteamID := R.OwnerSteamID;
    D.TimeCreated := R.TimeCreated;
    D.TimeUpdated := R.TimeUpdated;
    D.Visibility := R.Visibility;
    D.Banned := R.Banned;
    D.Tags.CommaText := Trim(StrPas(R.Tags));
    D.FileName := Trim(StrPas(R.FileName));
    D.FileSize := R.FileSize;
    D.PreviewFileSize := R.PreviewFileSize;
    D.URL := Trim(StrPas(R.URL));
    D.FileType := R.FileType;
    D.AcceptedForUse := R.AcceptedForUse;
    if not E.Sub_00893018 then E.Sub_00892FA4;
  end;
  if Manager <> nil then Manager.DoModEvent(1);
end;

procedure OnItemCreated(AResult: Byte; PublishedFileID: UInt64; NeedsAgreement: Boolean); cdecl;
var
  R: TOSWModLib;
begin
  if (Manager <> nil) and (Manager.FPendingMod <> nil) then
  begin
    R := Manager.FPendingMod;
    Manager.FPendingMod := nil;
    if AResult = 1 then
    begin
      R.Sub_0089307C(PublishedFileID);
      R.Data.OwnerSteamID := SteamHandleToUInt64(TSteamUser_GetSteamID(EntrySteamUser_GetSteamID)());
      R.Sub_00892FA4;
      Manager.UploadMod(R);
    end;
    Manager.DoModEvent(2);
  end;
end;

procedure OnItemUpdateSubmitted(AResult: Byte); cdecl;
begin
  if (AResult = 1) and (Manager <> nil) and (Manager.FUpdatingMod <> nil) then
    Manager.FUpdatingMod.Sub_00892FA4;
  if Manager <> nil then
  begin
    Manager.FUpdateHandle := 0;
    Manager.FUpdatingMod := nil;
    Manager.DoModEvent(3);
  end;
end;

procedure SteamwrapWarningMessageLog(Severity: Integer; Text: PAnsiChar); cdecl;
begin
  if Severity = 0 then
    debug.Sub_008CEBEC('[Steamwrap - Info] ' + AnsiString(Text))
  else
    debug.Sub_008CEBEC('[Steamwra - Warning] ' + AnsiString(Text));
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ manager access 0x703BE8..0x703C90 }

function SteamwrapIsInitialized: Boolean;
begin
  if Assigned(EntrySystem_IsSteamRunning) then
    Result := SteamwrapInitialized
  else
    Result := False;
end;

function GetSteamCallbacksManager: TSteamCallbacksManager;
begin
  Result := Manager;
end;

function InitSteamCallbacksManager(Cadencer: TOSWCadencer): TSteamCallbacksManager;
begin
  if Manager = nil then
    if (XProject.Project <> nil) or (Cadencer <> nil) then
    begin
      Manager := TSteamCallbacksManager.Create(nil);
      if Cadencer <> nil then
        Manager.SetCadencer(Cadencer)
      else
        Manager.SetCadencer(XProject.Project.Cadencer);
    end;
  Result := Manager;
end;

procedure FreeSteamCallbacksManager;
begin
  if Manager <> nil then OSWCrossPlatform.Sub_0089151C(Manager);
end;

function GetSteamProgressFuncName: AnsiString;
begin
  if Manager <> nil then Result := Manager.GetProgressFuncName;
end;

procedure SetSteamProgressFunc(const FuncName: AnsiString);
begin
  if Manager = nil then Exit;
  Manager.SetProgressFunc(FuncName);
end;

{ ---------------------------------------------------------------------------------------------------------------- }
{ TSteamCallbacksManager }

function TSteamCallbacksManager.GetProgressFuncName: AnsiString;
begin
  if FProgressFunc <> nil then Result := FProgressFunc.Name else Result := '';
end;

procedure TSteamCallbacksManager.SetProgressFunc(const FuncName: AnsiString);
begin
  if FuncName <> '' then
  begin
    FProgressFunc := TDSBaseObject(XDMScript.Sub_0070E9FC(Sub_00705944, FuncName));
    Exit;
  end;
  FProgressFunc := nil;
end;

procedure TSteamCallbacksManager.SetCadencer(Value: TOSWCadencer);
begin
  if FCadencer = Value then Exit;
  if FCadencer <> nil then FCadencer.Sub_0050ABEC(Self);
  FCadencer := Value;
  if FCadencer = nil then Exit;
  FCadencer.Sub_0050ABAC(Self);
end;

procedure TSteamCallbacksManager.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if (Operation = opRemove) and (AComponent = FCadencer) then SetCadencer(nil);
  inherited Notification(AComponent, Operation);
end;

constructor TSteamCallbacksManager.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FCadencer := nil;
  FDefaultCallbacks := TPtrList.Create;
  FDefaultCallbacks.Sub_004A95B4($91);
  FDefaultCallbacks.List^[0] := @OnCallback000;
  FDefaultCallbacks.List^[1] := @OnCallback001;
  FDefaultCallbacks.List^[2] := @OnCallback002;
  FDefaultCallbacks.List^[3] := @OnCallback003;
  FDefaultCallbacks.List^[4] := @OnCallback004;
  FDefaultCallbacks.List^[5] := @OnCallback005;
  FDefaultCallbacks.List^[6] := @OnCallback006;
  FDefaultCallbacks.List^[7] := @OnCallback007;
  FDefaultCallbacks.List^[8] := @OnCallback008;
  FDefaultCallbacks.List^[9] := @OnCallback009;
  FDefaultCallbacks.List^[10] := @OnCallback010;
  FDefaultCallbacks.List^[11] := @OnCallback011;
  FDefaultCallbacks.List^[12] := @OnCallback012;
  FDefaultCallbacks.List^[13] := @OnSteamServersConnected;
  FDefaultCallbacks.List^[14] := @OnSteamServerConnectFailure;
  FDefaultCallbacks.List^[15] := @OnSteamServersDisconnected;
  FDefaultCallbacks.List^[16] := @OnCallback016;
  FDefaultCallbacks.List^[17] := @OnCallback017;
  FDefaultCallbacks.List^[18] := @OnCallback018;
  FDefaultCallbacks.List^[19] := @OnCallback019;
  FDefaultCallbacks.List^[20] := @OnCallback020;
  FDefaultCallbacks.List^[21] := @OnCallback021;
  FDefaultCallbacks.List^[22] := @OnCallback022;
  FDefaultCallbacks.List^[23] := @OnCallback023;
  FDefaultCallbacks.List^[24] := @OnCallback024;
  FDefaultCallbacks.List^[25] := @OnCallback025;
  FDefaultCallbacks.List^[26] := @OnCallback026;
  FDefaultCallbacks.List^[27] := @OnCallback027;
  FDefaultCallbacks.List^[28] := @OnCallback028;
  FDefaultCallbacks.List^[29] := @OnCallback029;
  FDefaultCallbacks.List^[30] := @OnCallback030;
  FDefaultCallbacks.List^[31] := @OnCallback031;
  FDefaultCallbacks.List^[32] := @OnCallback032;
  FDefaultCallbacks.List^[33] := @OnCallback033;
  FDefaultCallbacks.List^[34] := @OnCallback034;
  FDefaultCallbacks.List^[35] := @OnCallback035;
  FDefaultCallbacks.List^[36] := @OnCallback036;
  FDefaultCallbacks.List^[37] := @OnCallback037;
  FDefaultCallbacks.List^[38] := @OnCallback038;
  FDefaultCallbacks.List^[39] := @OnCallback039;
  FDefaultCallbacks.List^[40] := @OnCallback040;
  FDefaultCallbacks.List^[41] := @OnCallback041;
  FDefaultCallbacks.List^[42] := @OnCallback042;
  FDefaultCallbacks.List^[43] := @OnCallback043;
  FDefaultCallbacks.List^[44] := @OnCallback044;
  FDefaultCallbacks.List^[45] := @OnCallback045;
  FDefaultCallbacks.List^[46] := @OnCallback046;
  FDefaultCallbacks.List^[47] := @OnUserStatsReceived;
  FDefaultCallbacks.List^[48] := @OnUserStatsStored;
  FDefaultCallbacks.List^[49] := @OnUserAchievementStored;
  FDefaultCallbacks.List^[50] := @OnCallback050;
  FDefaultCallbacks.List^[51] := @OnCallback051;
  FDefaultCallbacks.List^[52] := @OnCallback052;
  FDefaultCallbacks.List^[53] := @OnCallback053;
  FDefaultCallbacks.List^[54] := @OnUserStatsUnloaded;
  FDefaultCallbacks.List^[55] := @OnCallback055;
  FDefaultCallbacks.List^[56] := @OnCallback056;
  FDefaultCallbacks.List^[57] := @OnCallback057;
  FDefaultCallbacks.List^[58] := @OnCallback058;
  FDefaultCallbacks.List^[59] := @OnCallback059;
  FDefaultCallbacks.List^[60] := @OnCallback060;
  FDefaultCallbacks.List^[61] := @OnCallback061;
  FDefaultCallbacks.List^[62] := @OnCallback062;
  FDefaultCallbacks.List^[63] := @OnCallback063;
  FDefaultCallbacks.List^[64] := @OnCallback064;
  FDefaultCallbacks.List^[65] := @OnCallback065;
  FDefaultCallbacks.List^[66] := @OnCallback066;
  FDefaultCallbacks.List^[67] := @OnCallback067;
  FDefaultCallbacks.List^[68] := @OnCallback068;
  FDefaultCallbacks.List^[69] := @OnCallback069;
  FDefaultCallbacks.List^[70] := @OnCallback070;
  FDefaultCallbacks.List^[71] := @OnCallback071;
  FDefaultCallbacks.List^[72] := @OnCallback072;
  FDefaultCallbacks.List^[73] := @OnCallback073;
  FDefaultCallbacks.List^[74] := @OnCallback074;
  FDefaultCallbacks.List^[75] := @OnCallback075;
  FDefaultCallbacks.List^[76] := @OnCallback076;
  FDefaultCallbacks.List^[77] := @OnCallback077;
  FDefaultCallbacks.List^[78] := @OnCallback078;
  FDefaultCallbacks.List^[79] := @OnCallback079;
  FDefaultCallbacks.List^[80] := @OnCallback080;
  FDefaultCallbacks.List^[81] := @OnCallback081;
  FDefaultCallbacks.List^[82] := @OnCallback082;
  FDefaultCallbacks.List^[83] := @OnCallback083;
  FDefaultCallbacks.List^[84] := @OnCallback084;
  FDefaultCallbacks.List^[85] := @OnCallback085;
  FDefaultCallbacks.List^[86] := @OnCallback086;
  FDefaultCallbacks.List^[87] := @OnCallback087;
  FDefaultCallbacks.List^[88] := @OnCallback088;
  FDefaultCallbacks.List^[89] := @OnCallback089;
  FDefaultCallbacks.List^[90] := @OnCallback090;
  FDefaultCallbacks.List^[91] := @OnCallback091;
  FDefaultCallbacks.List^[92] := @OnCallback092;
  FDefaultCallbacks.List^[93] := @OnCallback093;
  FDefaultCallbacks.List^[94] := @OnCallback094;
  FDefaultCallbacks.List^[95] := @OnCallback095;
  FDefaultCallbacks.List^[96] := @OnCallback096;
  FDefaultCallbacks.List^[97] := @OnCallback097;
  FDefaultCallbacks.List^[98] := @OnCallback098;
  FDefaultCallbacks.List^[99] := @OnCallback099;
  FDefaultCallbacks.List^[100] := @OnCallback100;
  FDefaultCallbacks.List^[101] := @OnCallback101;
  FDefaultCallbacks.List^[102] := @OnCallback102;
  FDefaultCallbacks.List^[103] := @OnCallback103;
  FDefaultCallbacks.List^[104] := @OnCallback104;
  FDefaultCallbacks.List^[105] := @OnCallback105;
  FDefaultCallbacks.List^[106] := @OnCallback106;
  FDefaultCallbacks.List^[107] := @OnCallback107;
  FDefaultCallbacks.List^[108] := @OnCallback108;
  FDefaultCallbacks.List^[109] := @OnCallback109;
  FDefaultCallbacks.List^[110] := @OnCallback110;
  FDefaultCallbacks.List^[111] := @OnCallback111;
  FDefaultCallbacks.List^[112] := @OnCallback112;
  FDefaultCallbacks.List^[113] := @OnCallback113;
  FDefaultCallbacks.List^[114] := @OnCallback114;
  FDefaultCallbacks.List^[115] := @OnCallback115;
  FDefaultCallbacks.List^[116] := @OnCallback116;
  FDefaultCallbacks.List^[117] := @OnCallback117;
  FDefaultCallbacks.List^[118] := @OnCallback118;
  FDefaultCallbacks.List^[119] := @OnCallback119;
  FDefaultCallbacks.List^[120] := @OnCallback120;
  FDefaultCallbacks.List^[121] := @OnCallback121;
  FDefaultCallbacks.List^[122] := @OnCallback122;
  FDefaultCallbacks.List^[123] := @OnCallback123;
  FDefaultCallbacks.List^[124] := @OnCallback124;
  FDefaultCallbacks.List^[125] := @OnCallback125;
  FDefaultCallbacks.List^[126] := @OnCallback126;
  FDefaultCallbacks.List^[127] := @OnCallback127;
  FDefaultCallbacks.List^[128] := @OnCallback128;
  FDefaultCallbacks.List^[129] := @OnCallback129;
  FDefaultCallbacks.List^[130] := @OnCallback130;
  FDefaultCallbacks.List^[131] := @OnCallback131;
  FDefaultCallbacks.List^[132] := @OnCallback132;
  FDefaultCallbacks.List^[133] := @OnCallback133;
  FDefaultCallbacks.List^[134] := @OnCallback134;
  FDefaultCallbacks.List^[135] := @OnCallback135;
  FDefaultCallbacks.List^[136] := @OnCallback136;
  FDefaultCallbacks.List^[137] := @OnCallback137;
  FDefaultCallbacks.List^[138] := @OnCallback138;
  FDefaultCallbacks.List^[139] := @OnCallback139;
  FDefaultCallbacks.List^[140] := @OnCallback140;
  FDefaultCallbacks.List^[141] := @OnCallback141;
  FDefaultCallbacks.List^[142] := @OnCallback142;
  FDefaultCallbacks.List^[143] := @OnCallback143;
  FDefaultCallbacks.List^[144] := @OnCallback144;
  FScriptCallbacks := TPtrList.Create;
  FScriptCallbacks.Sub_004A95B4(FDefaultCallbacks.Count);
  FCallbacksChanged := False;
  FProgressFunc := nil;
  FPendingMod := nil;
  FUpdatingMod := nil;
  FUpdateHandle := 0;
  FInitialized := False;
  FOnModEvent := nil;
  FCheckSubscriptions := False;
  FInstalledCount := 0;
  FSubscribedCount := 0;
  FScript := nil;
  FModEventFunc1 := '';
  FModEventFunc2 := '';
  FModEventFunc3 := '';
  FModEventFunc4 := '';
  FModEventFunc5 := '';
end;

destructor TSteamCallbacksManager.Destroy;
begin
  OSWCrossPlatform.Sub_0089151C(FDefaultCallbacks);
  OSWCrossPlatform.Sub_0089151C(FScriptCallbacks);
  SetCadencer(nil);
  inherited Destroy;
end;

procedure TSteamCallbacksManager.Sub_00890850(const ProgressTime: TProgressTimes);
begin
  UpdateCallbacks;
  CheckWorkshop;
end;

procedure TSteamCallbacksManager.CallProgressFunc;
var
  Args: array of Pointer;
begin
  try
    if (FProgressFunc <> nil) and (FProgressFunc.Address <> nil) then
    begin
      SetLength(Args, 0);
      DispatchScriptCallback(FProgressFunc.Address, Args);
    end;
  except
    debug.Sub_008CEBEC('[Steamwrap - Error] DoProgfunc');
  end;
end;

procedure TSteamCallbacksManager.UpdateCallbacks;
begin
  try
    if GameUnit404.Sub_006F415C and Assigned(EntrySystem_RunCallbacks) and Assigned(EntrySystem_RegisterCallbacks) then
    begin
      if FCallbacksChanged then
      begin
        TSystem_RegisterCallbacks(EntrySystem_RegisterCallbacks)(FCallbacks);
        FCallbacksChanged := False;
      end;
      TSystem_RunCallbacks(EntrySystem_RunCallbacks)();
      CallProgressFunc;
    end;
  except
    ClearCallbacks;
    debug.Sub_008CEBEC('[Steamwrap - Error] UpdateCallbacks');
  end;
end;

procedure TSteamCallbacksManager.SetCallback(Index: Integer; Proc: Pointer);
begin
  if (Index >= 0) and (Index < FDefaultCallbacks.Count) then
  begin
    FCallbacks[Index] := Proc;
    FCallbacksChanged := True;
  end;
end;

procedure TSteamCallbacksManager.SetupCallback(Index: Integer; Addr: Pointer);
begin
  if (Index >= 0) and (Index < FDefaultCallbacks.Count) then
  begin
    if Addr = nil then
      FCallbacks[Index] := nil
    else
      FCallbacks[Index] := FDefaultCallbacks.List^[Index];
    FScriptCallbacks.List^[Index] := Addr;
    FCallbacksChanged := True;
  end;
end;

procedure TSteamCallbacksManager.SetCallbacksAddr(Index: Integer; Addr: Pointer);
begin
  { 0x7046A8 is a jump to SetupCallback }
  SetupCallback(Index, Addr);
end;

function TSteamCallbacksManager.SetCallbacksFunc(Index: Integer; const Func: AnsiString): Boolean;
var
  O: TDSBaseObject;
begin
  if (Index >= 0) and (Index < FDefaultCallbacks.Count) then
  begin
    if Func <> '' then
      O := TDSBaseObject(XDMScript.Sub_0070E9FC(Sub_00705944, Func))
    else
      O := nil;
    if O <> nil then
    begin
      SetCallbacksAddr(Index, O.Address);
      Result := True;
    end
    else
      Result := False;
  end
  else
    Result := False;
end;

function TSteamCallbacksManager.GetCallbacksPtr(Index: Integer): Pointer;
begin
  if (Index >= 0) and (Index < FDefaultCallbacks.Count) then
    Result := FScriptCallbacks.List^[Index]
  else
    Result := nil;
end;

function TSteamCallbacksManager.GetCallbacksAddr(Index: Integer): Pointer;
begin
  if (Index >= 0) and (Index < FDefaultCallbacks.Count) then
    Result := FScriptCallbacks.List^[Index]
  else
    Result := nil;
end;

procedure TSteamCallbacksManager.ClearCallbacks;
begin
  FillChar(FCallbacks, SizeOf(FCallbacks), 0);
  FillChar(FScriptCallbacks.List^, FScriptCallbacks.Sub_004A967C, 0);
  FCallbacksChanged := True;
end;

function TSteamCallbacksManager.IsWorkshopPrepared: Boolean;
begin
  Result := FInitialized;
end;

function TSteamCallbacksManager.IsWorkshopDownloading: Boolean;
begin
  Result := FSubscribedCount <> FInstalledCount;
end;

function TSteamCallbacksManager.IsWorkshopUploading: Boolean;
begin
  if (FPendingMod = nil) and (FUpdatingMod = nil) then
  begin
    Result := False;
    Exit;
  end;
  Result := True;
end;

procedure TSteamCallbacksManager.PrepareWorkshop(AutoLoad: Boolean; OnModEvent: TModEventProc);
begin
  if not IsWorkshopPrepared and SteamwrapIsInitialized and (FCadencer <> nil) then
  begin
    SetCallback(100, @OnUGCDetailsReceived);
    SetCallback(102, @OnItemUpdateSubmitted);
    SetCallback(101, @OnItemCreated);
    FOnModEvent := OnModEvent;
    UpdateCallbacks;
    FInitialized := True;
    if AutoLoad then
      LoadWorkshopItems;
  end;
  IsWorkshopPrepared;
end;

procedure TSteamCallbacksManager.CallModEventFunc(const FuncName: AnsiString);
var
  Machine: TXStateMachine;
  Saved: Integer;
begin
  { a nested routine of DoModEvent in the image: runs the state FuncName of the script state machine FScript and
    selects the previous state again }
  try
    Machine := TXStateMachine(FScript);
    if (Machine <> nil) and (FuncName <> '') then
    begin
      Saved := Machine.CurrentIndex;
      Machine.Sub_00863A38(FuncName);
      TXStateMachine(FScript).Sub_00863984;
      TXStateMachine(FScript).Sub_00863AF4(Saved);
    end;
  except
  end;
end;

procedure TSteamCallbacksManager.DoModEvent(Event: Byte);
begin
  if Assigned(FOnModEvent) then FOnModEvent(Event);
  if FScript <> nil then
    case Event of
      1: if FModEventFunc1 <> '' then CallModEventFunc(FModEventFunc1);
      2: if FModEventFunc2 <> '' then CallModEventFunc(FModEventFunc2);
      3: if FModEventFunc3 <> '' then CallModEventFunc(FModEventFunc3);
      4: if FModEventFunc4 <> '' then CallModEventFunc(FModEventFunc4);
      5: if FModEventFunc5 <> '' then CallModEventFunc(FModEventFunc5);
    end;
end;

procedure TSteamCallbacksManager.CheckWorkshop;
var
  Found: Boolean;
  V: UInt64;
  I, J, Cnt: Integer;
  Buf: array[0..1023] of UInt64;
  S: TOSWModLib;
begin
  try
    if GameUnit404.Sub_006F415C and IsWorkshopPrepared then
    begin
      if FUpdateHandle > 0 then
      begin
        FUpdateStatus := EItemUpdateStatus(TSteamUGC_GetItemUpdateProgress(EntrySteamUGC_GetItemUpdateProgress)(
          FUpdateHandle, @FBytesProcessed, @FBytesTotal));
        if Ord(FUpdateStatus) = 0 then
        begin
          FUpdateHandle := 0;
          FUpdatingMod := nil;
        end;
        DoModEvent(4);
      end;
      if FCheckSubscriptions then
      begin
        Cnt := OSWGeometry.Sub_004A6D10(TSteamUGC_GetNumSubscribedItems(EntrySteamUGC_GetNumSubscribedItems)(), $400);
        if (Cnt <> FSubscribedCount) or (Cnt <> FInstalledCount) then
        begin
          FInstalledCount := 0;
          FSubscribedCount := Cnt;
          if Cnt > 0 then
          begin
            TSteamUGC_GetSubscribedItems(EntrySteamUGC_GetSubscribedItems)(@Buf, Cnt);
            for J := 0 to Cnt - 1 do
            begin
              V := Buf[J];
              S := GetModLibrary.Sub_008935A8(V);
              if ((S <> nil) and (S.Directory <> '')) or CheckSubscribedItem(V) then
                Inc(FInstalledCount);
            end;
          end;
          for I := GetModLibrary.Sub_0089339C - 1 downto 0 do
          begin
            S := GetModLibrary.Sub_008933A4(I);
            if (S.FileID > 0) and not S.Sub_00893154 then
            begin
              Found := False;
              for J := 0 to Cnt - 1 do
                if Buf[J] = S.FileID then
                begin
                  Found := True;
                  Break;
                end;
              if not Found then
                GetModLibrary.Sub_008937E4(S);
            end;
          end;
          if FInstalledCount = FSubscribedCount then
            GetModLibrary.Sub_00893DC4(GetModLibrary.IniFile, ModLibraryOwner);
          DoModEvent(5);
        end;
      end;
    end;
  except
  end;
end;

function TSteamCallbacksManager.InstallSubscribedItem(const Folder: AnsiString; ItemID: UInt64): Boolean;
var
  X: AnsiString;
  P: TOSWModLib;
begin
  X := OSWMod.Sub_0089262C(Trim(Folder));
  P := GetModLibrary.Sub_008935A8(ItemID);
  if P = nil then
    P := GetModLibrary.Sub_008935F4(X, 0, 0);
  if P = nil then
    P := GetModLibrary.Sub_008936E0(X);
  if P <> nil then
  begin
    if P.Directory = '' then
    begin
      if not P.Disabled then
        GetModLibrary.FileCount := GetModLibrary.FileCount - P.Sub_00892978;
      P.Sub_00892914(X);
      P.Sub_00892E98;
      if not P.Disabled then
        GetModLibrary.FileCount := GetModLibrary.FileCount + P.Sub_00892978;
    end;
    P.Sub_008930C4(X, ItemID);
    Result := True;
  end
  else
    Result := False;
end;

function TSteamCallbacksManager.CheckSubscribedItem(ItemID: UInt64): Boolean;
var
  SizeOnDisk: UInt64;
  Folder: AnsiString;
  TimeStamp: Integer;
  State: Integer;
begin
  Result := False;
  State := TSteamUGC_GetItemState(EntrySteamUGC_GetItemState)(ItemID);
  if (State and 4) <> 0 then                            { k_EItemStateInstalled }
  begin
    SetLength(Folder, $400);
    if TSteamUGC_GetItemInstallInfo(EntrySteamUGC_GetItemInstallInfo)(ItemID, @SizeOnDisk, @Folder[1], $400,
      @TimeStamp) then
    begin
      Result := InstallSubscribedItem(Folder, ItemID);
      if Result then
        TSteamUGC_RequestUGCDetails(EntrySteamUGC_RequestUGCDetails)(ItemID, $3C);
    end;
  end;
end;

function TSteamCallbacksManager.LoadWorkshopItems: Integer;
var
  Items: array[0..1023] of UInt64;
  Found: Boolean;
  I, J: Integer;
  AMod: TOSWModLib;
  ItemID: UInt64;
begin
  if SteamwrapIsInitialized then
  begin
    FInstalledCount := 0;
    FSubscribedCount := OSWGeometry.Sub_004A6D10(TSteamUGC_GetNumSubscribedItems(EntrySteamUGC_GetNumSubscribedItems)(),
      $400);
    if FSubscribedCount > 0 then
    begin
      TSteamUGC_GetSubscribedItems(EntrySteamUGC_GetSubscribedItems)(@Items, FSubscribedCount);
      for J := 0 to FSubscribedCount - 1 do
      begin
        ItemID := Items[J];
        if CheckSubscribedItem(ItemID) then
          Inc(FInstalledCount);
      end;
    end;
    for J := GetModLibrary.Sub_0089339C - 1 downto 0 do
    begin
      AMod := GetModLibrary.Sub_008933A4(J);
      if (AMod.FileID > 0) and not AMod.Sub_00893154 then
      begin
        Found := False;
        for I := 0 to FSubscribedCount - 1 do
          if AMod.FileID = Items[I] then
          begin
            Found := True;
            Break;
          end;
        if not Found then
          GetModLibrary.Sub_008937E4(AMod);
      end;
    end;
    if GetModLibrary.Modified or (FSubscribedCount > 0) then
      GetModLibrary.Sub_00893DC4(GetModLibrary.IniFile, ModLibraryOwner);
  end
  else
    FSubscribedCount := 0;
  Result := FSubscribedCount;
end;

procedure TSteamCallbacksManager.UploadMod(AMod: TOSWModLib);
var
  Handle: Int64;
  FileID: UInt64;
  Tags: array of PAnsiChar;
  TagArray: TSteamParamStringArray;
  ContentFolder: AnsiString;
  PreviewFile: AnsiString;
  I: Integer;
begin
  if (AMod <> nil) and (AMod.FileID > 0) and (AMod.Data <> nil)
    and (FPendingMod = nil) and (FUpdatingMod = nil) then
  begin
    AMod.Sub_00892FA4;
    FUpdatingMod := AMod;
    FileID := AMod.FileID;
    Handle := TSteamUGC_StartItemUpdate(EntrySteamUGC_StartItemUpdate)(
      TSteamUtils_GetAppID(EntrySteamUtils_GetAppID)(), FileID);
    FUpdateHandle := Handle;
    TSteamUGC_SetItemTitle(EntrySteamUGC_SetItemTitle)(Handle, PAnsiChar(AMod.Data.Title));
    TSteamUGC_SetItemDescription(EntrySteamUGC_SetItemDescription)(Handle, PAnsiChar(AMod.Data.Description));
    TSteamUGC_SetItemVisibility(EntrySteamUGC_SetItemVisibility)(Handle, AMod.Data.Visibility);
    if (AMod.Directory <> '') and OSWMod.Sub_00892740(AMod.Directory) then
      ContentFolder := ExtractFilePath(ParamStr(0)) + AMod.Directory
    else
      ContentFolder := AMod.Directory;
    TSteamUGC_SetItemContent(EntrySteamUGC_SetItemContent)(Handle, PAnsiChar(ContentFolder));
    if (AMod.Data.PreviewFile <> '') and OSWMod.Sub_00892740(AMod.Data.PreviewFile) then
      PreviewFile := ExtractFilePath(ParamStr(0)) + AMod.Data.PreviewFile
    else
      PreviewFile := AMod.Data.PreviewFile;
    TSteamUGC_SetItemPreview(EntrySteamUGC_SetItemPreview)(Handle, PAnsiChar(PreviewFile));
    SetLength(Tags, AMod.Data.Tags.Count + 1);
    for I := 0 to AMod.Data.Tags.Count - 1 do
      Tags[I] := PAnsiChar(AnsiString(AMod.Data.Tags[I]));
    Tags[AMod.Data.Tags.Count] := '';
    TagArray.Strings := PPAnsiChar(Pointer(Tags));
    TagArray.NumStrings := AMod.Data.Tags.Count;
    TSteamUGC_SetItemTags(EntrySteamUGC_SetItemTags)(Handle, @TagArray);
    TSteamUGC_SubmitItemUpdate(EntrySteamUGC_SubmitItemUpdate)(Handle, PAnsiChar(AMod.Data.ChangeNote));
  end;
end;

function TSteamCallbacksManager.SubscribeItem(Subscribe: Boolean; ItemID: UInt64): Boolean;
var
  O: TOSWModLib;
begin
  O := GetModLibrary.Sub_008935A8(ItemID);
  if O = nil then
  begin
    if Subscribe then O := GetModLibrary.Sub_00893754(0, 0)
    else O := GetModLibrary.Sub_008936E0('');
    O.Sub_0089307C(ItemID);
    Result := True;
  end
  else
  begin
    if Subscribe then GetModLibrary.Sub_008942C4(O);
    Result := False;
  end;
  if O.Disabled then O.Sub_00892984(False);
  TSteamUGC_SubscribeItem(EntrySteamUGC_SubscribeItem)(ItemID);
  FSubscribedCount := OSWGeometry.Sub_004A6D10(TSteamUGC_GetNumSubscribedItems(EntrySteamUGC_GetNumSubscribedItems)(),
    $400);
  FCheckSubscriptions := True;
end;

function TSteamCallbacksManager.SyncWorkshopItems(Node: TOSWParserStruct): Integer;
var
  V: UInt64;
  L: TOSWParserStruct;
  I, K, J: Integer;
  B: Boolean;
begin
  Result := 0;
  for I := 0 to GetModLibrary.Sub_0089339C - 1 do
    GetModLibrary.Sub_008933A4(I).Sub_00892984(True);
  if (Node <> nil) and (Node.Sub_008959F8('mods') <> nil) then
    L := Node.Sub_008959F8('mods')
  else
    L := Node;
  if L <> nil then K := L.Sub_008959B0 else K := 0;
  for J := K - 1 downto 0 do
  begin
    Node := L.Sub_00895D5C(J);
    B := Node.Sub_008967B4('dis', False);
    V := StrToInt64Def(Node.Sub_00896BAC('tag', '', 0, 0), 0);
    if not B and (V > 0) and SubscribeItem(True, V) then
      Inc(Result);
  end;
  GetModLibrary.Sub_00893DC4(GetModLibrary.IniFile, ModLibraryOwner);
  if Result = 0 then
    DoModEvent(5);
end;

{ Sub_<VA> aliases }

procedure Sub_006F42E0(Reg: TScriptRegisterProc);
begin
  RegisterSteamAPPFunctions(Reg);
end;

function Sub_006F896C(const LibName: AnsiString): Boolean; stdcall;
begin
  Result := SteamAPPLoad(LibName);
end;

procedure Sub_006F89BC; stdcall;
begin
  SteamAPPUnload;
end;

function Sub_006F89C4: Boolean; stdcall;
begin
  Result := IsSteamAPPLoaded;
end;

function Sub_006F89CC: Integer; stdcall;
begin
  Result := SteamAPPInit;
end;

function Sub_006F89D4(const List: AnsiString; Delimiter, Quote: AnsiChar): Integer; stdcall;
begin
  Result := SteamAPPTriggerAchievements(List, Delimiter, Quote);
end;

function Sub_006F89EC(const List: AnsiString; Delimiter, Quote: AnsiChar): Integer; stdcall;
begin
  Result := SteamAPPClearAchievements(List, Delimiter, Quote);
end;

function Sub_006F8A04(const LibName: AnsiString): Boolean; stdcall;
begin
  Result := SteamwrapInit(LibName);
end;

function Sub_006F8A94(const LibName: AnsiString; var Error: Integer): Boolean; stdcall;
begin
  Result := SteamwrapInitSafe(LibName, Error);
end;

procedure Sub_006F8B88; stdcall;
begin
  SteamwrapFree;
end;

function Sub_006F8BB0: Boolean; stdcall;
begin
  Result := SteamwrapIsLoaded;
end;

function Sub_006F8BB8: Boolean; stdcall;
begin
  Result := SteamwrapIsSteamRunning;
end;

function Sub_006F8BCC: Boolean; stdcall;
begin
  Result := SteamwrapInitCallbacksManager;
end;

procedure Sub_006F8C04(StructuredExceptionCode: Integer; var ExceptionInfo: Pointer; BuildID: Integer); stdcall;
begin
  SteamwrapWriteMiniDump(StructuredExceptionCode, ExceptionInfo, BuildID);
end;

procedure Sub_006F8C54(Val: Boolean); stdcall;
begin
  SteamwrapWarningMessageHookToLog(Val);
end;

procedure Sub_006F8C88(Enabled: Boolean); stdcall;
begin
  SteamwrapSubscribeCallbacks(Enabled);
end;

procedure Sub_006F8CCC; stdcall;
begin
  SteamwrapProgressCallbacks;
end;

procedure Sub_006F8CEC(Index: Integer; const Addr: Pointer); stdcall;
begin
  SteamwrapSetupCallbacks(Index, Addr);
end;

procedure Sub_006F8D18(Index: Integer; Addr: Pointer); stdcall;
begin
  SteamwrapSetCallbacksAddr(Index, Addr);
end;

function Sub_006F8D44(Index: Integer; const Func: AnsiString): Boolean; stdcall;
begin
  Result := SteamwrapSetCallbacksFunc(Index, Func);
end;

function Sub_006F8D74(Index: Integer): Pointer; stdcall;
begin
  Result := SteamwrapGetCallbacksAddr(Index);
end;

function Sub_006F8DA0(Index: Integer): Pointer; stdcall;
begin
  Result := SteamwrapGetCallbacksPtr(Index);
end;

procedure Sub_006F8DCC; stdcall;
begin
  SteamwrapClearCallbacks;
end;

function Sub_006F8DEC: AnsiString; stdcall;
begin
  Result := SteamwrapGetProgressCallbacks;
end;

procedure Sub_006F8E20(const Val: AnsiString); stdcall;
begin
  SteamwrapSetProgressCallbacks(Val);
end;

function Sub_006F8E78(Universe: Integer): AnsiString;
begin
  Result := SteamUniverseName(Universe);
end;

function Sub_006F8F84: AnsiString; stdcall;
begin
  Result := SteamwrapGetConnectedUniverse;
end;

function Sub_006F9004(Image: Integer; var Width, Height: Integer): Boolean; stdcall;
begin
  Result := SteamwrapGetImageSize(Image, Width, Height);
end;

function Sub_006F9034(Image: Integer; var Dest: Pointer; DestBufferSize: Integer): Boolean; stdcall;
begin
  Result := SteamwrapGetImageRGBA(Image, Dest, DestBufferSize);
end;

procedure Sub_006F933C(var AccountID, AccountInstance, AccountType, Universe: Integer); stdcall;
begin
  SteamwrapGetSteamIDAcc(AccountID, AccountInstance, AccountType, Universe);
end;

function Sub_006F9400(const SteamID: Pointer): Integer; stdcall;
begin
  Result := SteamwrapGetAccountIDFromSteamID(SteamID);
end;

function Sub_006F9418(const SteamID: Pointer): Integer; stdcall;
begin
  Result := SteamwrapGetAccountInstanceFromSteamID(SteamID);
end;

function Sub_006F9430(const SteamID: Pointer): Integer; stdcall;
begin
  Result := SteamwrapGetAccountTypeFromSteamID(SteamID);
end;

function Sub_006F9450(const SteamID: Pointer): Integer; stdcall;
begin
  Result := SteamwrapGetUniverseFromSteamID(SteamID);
end;

function Sub_006F95A8(var Compressed, CUncompressed: Integer; UncompressedVoiceDesiredSampleRate: Integer): Integer; stdcall;
begin
  Result := SteamwrapGetAvailableVoice(Compressed, CUncompressed, UncompressedVoiceDesiredSampleRate);
end;

function Sub_006F95D8(WantComp: Boolean; var DstBuf: Pointer; CDstBufSiz: Integer; var BWrt: Integer; WantUncomp: Boolean; var UncompDstBuf: Pointer; CUncompDstBufSiz: Integer; var NUncompBWrt: Integer; UncompVceDesSmpRat: Integer): Integer; stdcall;
begin
  Result := SteamwrapGetVoice(WantComp, DstBuf, CDstBufSiz, BWrt, WantUncomp, UncompDstBuf, CUncompDstBufSiz, NUncompBWrt, UncompVceDesSmpRat);
end;

function Sub_006F9624(const Compressed: Pointer; CCompressed: Integer; var DestBuffer: Pointer; DestBufferSize: Integer; var BytesWritten: Integer; DesiredSampleRate: Integer): Integer; stdcall;
begin
  Result := SteamwrapDecompressVoice(Compressed, CCompressed, DestBuffer, DestBufferSize, BytesWritten, DesiredSampleRate);
end;

function Sub_006F967C(var Ticket: Pointer; MaxTicket: Integer; var CTicket: Integer): Integer; stdcall;
begin
  Result := SteamwrapGetAuthSessionTicket(Ticket, MaxTicket, CTicket);
end;

function Sub_006F97E4(var Ticket: Pointer; MaxTicket: Integer; var CTicket: Integer): Boolean; stdcall;
begin
  Result := SteamwrapGetEncryptedAppTicket(Ticket, MaxTicket, CTicket);
end;

function Sub_006F9814(Series: Integer; Foil: Boolean): Integer; stdcall;
begin
  Result := SteamwrapGetGameBadgeLevel(Series, Foil);
end;

procedure Sub_006F9DDC(const SteamIDUser: PInt64; var SteamAPICall: PInt64); stdcall;
begin
  SteamwrapRequestUserStats(SteamIDUser, SteamAPICall);
end;

procedure Sub_006FA210(const SteamLeaderboard: PInt64; LeaderboardDataRequest, RangeStart, RangeEnd: Integer; var SteamAPICall: PInt64); stdcall;
begin
  SteamwrapDownloadLeaderboardEntries(SteamLeaderboard, LeaderboardDataRequest, RangeStart, RangeEnd, SteamAPICall);
end;

procedure Sub_006FA264(const SteamLeaderboard: PInt64; var Users: Integer; CUsers: Integer; var SteamAPICall: PInt64); stdcall;
begin
  SteamwrapDownloadLeaderboardEntriesForUsers(SteamLeaderboard, Users, CUsers, SteamAPICall);
end;

procedure Sub_006FA310(const SteamLeaderboard: PInt64; LeaderboardUploadScoreMethod: Integer; Score: Integer; var ScoreDetails: Integer; ScoreDetailsCount: Integer; var SteamAPICall: PInt64); stdcall;
begin
  SteamwrapUploadLeaderboardScore(SteamLeaderboard, LeaderboardUploadScoreMethod, Score, ScoreDetails, ScoreDetailsCount, SteamAPICall);
end;

procedure Sub_006FA368(const SteamLeaderboard: PInt64; const UGC: PInt64; var SteamAPICall: PInt64); stdcall;
begin
  SteamwrapAttachLeaderboardUGC(SteamLeaderboard, UGC, SteamAPICall);
end;

function Sub_006FAC48(AppID: Integer; var Depots: Integer; MaxDepots: Integer): Integer; stdcall;
begin
  Result := SteamwrapGetInstalledDepots(AppID, Depots, MaxDepots);
end;

function Sub_006FAD7C(var AppID: Integer; UnMaxAppIDs: Integer): Integer; stdcall;
begin
  Result := SteamwrapAppListGetInstalledApps(AppID, UnMaxAppIDs);
end;

function Sub_006FAE54: Boolean; stdcall;
begin
  Result := SteamIsWorkshopPrepared;
end;

function Sub_006FAE74: Boolean; stdcall;
begin
  Result := SteamIsWorkshopDownloading;
end;

function Sub_006FAE94: Boolean; stdcall;
begin
  Result := SteamIsWorkshopUploading;
end;

function Sub_006FAEB4(const Loading, AutoUpdate: Boolean): Boolean; stdcall;
begin
  Result := SteamPrepareWorkshop(Loading, AutoUpdate);
end;

function Sub_006FAF48: Integer; stdcall;
begin
  Result := SteamLoadWorkshopItems;
end;

procedure Sub_006FAF78(const SmHnd: Integer; const OnRequestUGCDetails, OnCreateItem, OnSubmitItemUpdate, OnGetItemUpdateProgress, OnWorkshopAutoupdate: AnsiString); stdcall;
begin
  SteamWorkshopCallback(SmHnd, OnRequestUGCDetails, OnCreateItem, OnSubmitItemUpdate, OnGetItemUpdateProgress, OnWorkshopAutoupdate);
end;

function Sub_006FB008(const Parser: TOSWParserStruct): Integer; stdcall;
begin
  Result := SteamSyncWorkshopItems(Parser);
end;

function Sub_006FB040: Boolean; stdcall;
begin
  Result := SteamGetWorkshopAutoupdate;
end;

procedure Sub_006FB060(const Val: Boolean); stdcall;
begin
  SteamSetWorkshopAutoupdate(Val);
end;

function Sub_006FB080: Integer; stdcall;
begin
  Result := SteamGetWorkshopNumsloaded;
end;

function Sub_006FB098: Integer; stdcall;
begin
  Result := SteamGetWorkshopNumsubscribed;
end;

function Sub_006FB0B0: Integer; stdcall;
begin
  Result := SteamGetWorkshopCreate;
end;

function Sub_006FB0DC: Integer; stdcall;
begin
  Result := SteamGetWorkshopUpload;
end;

function Sub_006FB108: Integer; stdcall;
begin
  Result := SteamGetWorkshopHandle;
end;

function Sub_006FB120: Integer; stdcall;
begin
  Result := SteamGetWorkshopUpdStatus;
end;

function Sub_006FB138: Integer; stdcall;
begin
  Result := SteamGetWorkshopUpdBytesDone;
end;

function Sub_006FB198: Integer; stdcall;
begin
  Result := SteamGetWorkshopUpdBytesTotal;
end;

procedure Sub_00703830(R: TSteamUGCDetailsRecord); cdecl;
begin
  OnUGCDetailsReceived(R);
end;

procedure Sub_00703A08(AResult: Byte; PublishedFileID: UInt64; NeedsAgreement: Boolean); cdecl;
begin
  OnItemCreated(AResult, PublishedFileID, NeedsAgreement);
end;

procedure Sub_00703AA0(AResult: Byte); cdecl;
begin
  OnItemUpdateSubmitted(AResult);
end;

procedure Sub_00703B14(Severity: Integer; Text: PAnsiChar); cdecl;
begin
  SteamwrapWarningMessageLog(Severity, Text);
end;

function Sub_00703BE8: Boolean;
begin
  Result := SteamwrapIsInitialized;
end;

function Sub_00703BFC: TSteamCallbacksManager;
begin
  Result := GetSteamCallbacksManager;
end;

function Sub_00703C04(Cadencer: TOSWCadencer): TSteamCallbacksManager;
begin
  Result := InitSteamCallbacksManager(Cadencer);
end;

procedure Sub_00703C60;
begin
  FreeSteamCallbacksManager;
end;

function Sub_00703C74: AnsiString;
begin
  Result := GetSteamProgressFuncName;
end;

procedure Sub_00703C90(const FuncName: AnsiString);
begin
  SetSteamProgressFunc(FuncName);
end;

end.
