unit XDScriptSteamAPP;

// Registration strings preserve the spelling and parameter names exposed to game scripts.
interface

uses SysUtils, dsUnit, dsBase, steamwrap, steamwraptypes, Classes, OSWMisc, OSWVectorLists, OSWCadencer, XStateMachine, OSWMod, OSWSerializer;

type
  TUint64Array = array[0..1023] of UInt64;
  PUint64Array = ^TUint64Array;
  TWorkshopEvent = (weOnRemoteStorageGetPublishedFileDetailsResult,
    weOnSteamUGCRequestUGCDetailsResult, weOnCreateItemResult, weOnSubmitItemUpdateResult,
    weOnGetItemUpdateProgress, weOnWorkshopAutoupdate); // @size $01
  TWorkshopCallback = procedure(Kind: TWorkshopEvent; Status: TResult) of object;
  TSteamCallbacksManager = class(TOSWCadenceAbleComponent) // @size $2E4
  public
    CallbacksChanged: Boolean; // @offset $30
    Cadencer: TOSWCadencer; // @offset $34
    Registered: TSteamCallbacks; // @offset $38
    NativeCallbacks: TPtrList; // @offset $27C
    ScriptCallbacks: TPtrList; // @offset $280
    ProgressCallback: TDSFunction; // @offset $284
    CreateItem: TOSWModLib; // @offset $288
    UploadItem: TOSWModLib; // @offset $28C
    UpdateHandle: UInt64; // @offset $290
    Prepared: Boolean; // @offset $298
    WorkshopEvent: TWorkshopCallback; // @offset $2A0
    UpdateStatus: Integer; // @offset $2A8
    UpdateBytesDone: UInt64; // @offset $2B0
    UpdateBytesTotal: UInt64; // @offset $2B8
    AutoUpdate: Boolean; // @offset $2C0
    LoadedCount: Integer; // @offset $2C4
    SubscribedCount: Integer; // @offset $2C8
    WorkshopStateMachine: TXStateMachine; // @offset $2CC
    OnRequestUGCDetails: AnsiString; // @offset $2D0
    OnCreateItem: AnsiString; // @offset $2D4
    OnSubmitItemUpdate: AnsiString; // @offset $2D8
    OnGetItemUpdateProgress: AnsiString; // @offset $2DC
    OnWorkshopAutoUpdate: AnsiString; // @offset $2E0
    procedure Notification(AComponent: TComponent; Operation: TOperation); override; // @addr $703D28
    destructor Destroy; override; // @addr $7043C8
    constructor Create(AOwner: TComponent); override; // @addr $703D54
    procedure SetCadencer(Value: TOSWCadencer); // @addr $703CFC
    procedure DoProgFunc; // @addr $70444C
    function PrepareWorkshop(Callback: TWorkshopCallback; Loading: Boolean): Boolean; // @addr $7047DC @ida "bool __userpurge $name@<al>(TSteamCallbacksManager *Self@<eax>, bool Loading@<dl>, TWorkshopCallback Callback);"
    procedure CallbackWorkshop(Kind: TWorkshopEvent; Status: TResult); // @addr $704920
    function LoadWorkshopItem(ID: UInt64; Directory: AnsiString): Boolean; overload; // @addr $704C98 @identity LoadWorkshopItemFromDirectory @ida "bool __userpurge $name@<al>(TSteamCallbacksManager *Self@<eax>, char *Directory@<edx>, unsigned __int64 ID);"
    function LoadWorkshopItem(ID: UInt64): Boolean; overload; // @addr $704DB0 @ida "bool __userpurge $name@<al>(TSteamCallbacksManager *Self@<eax>, unsigned __int64 ID);"
    function LoadWorkshopItems: Integer; // @addr $704E80
    function SubscribeWorkshopItem(ID: UInt64; AtFront: Boolean): Boolean; // @addr $7052F0 @ida "bool __userpurge $name@<al>(TSteamCallbacksManager *Self@<eax>, bool AtFront@<dl>, unsigned __int64 ID);"
    function SyncWorkshopItems(Parser: TOSWParserStruct): Integer; // @addr $7053B8
    procedure UploadWorkshopItem(Item: TOSWModLib); overload; // @addr $705024
    procedure UpdateCallbacks; // @addr $704534
    procedure ProgressWorkshop; // @addr $704A24
    procedure DoProgress(const Times: TProgressTimes); override; // @addr $70440C
    function GetProgFunc: AnsiString; // @addr $703CA8
    procedure SetProgFunc(const Name: AnsiString); // @addr $703CD0
    procedure SetupCallbacks(Index: Integer; Address: Pointer); overload; // @addr $704658
    procedure SetupCallFuncs(Index: Integer; Address: Pointer); // @addr $704638
    procedure SetupCallbacks(Index, Address: Integer); overload; // @addr $7046A8 @identity SetCallbackAddress
    function SetupCallbacks(Index: Integer; Name: AnsiString): Boolean; overload; // @addr $7046B0 @identity SetCallbackFunction
    function GetCallbacksPtr(Index: Integer): Pointer; // @addr $704738
    function GetCallbacksAddr(Index: Integer): Integer; // @addr $704758
    procedure ClearCallbacks; // @addr $704778
    function IsWorkshopCanCreate(Item: TOSWModLib): Boolean; // @unbound
    function IsWorkshopCanUpload(Item: TOSWModLib): Boolean; // @unbound
    procedure CreateWorkshopItem(Index: Integer); overload; // @unbound
    procedure CreateWorkshopItem(Item: TOSWModLib); overload; // @unbound
    procedure RemoveWorkshopItem(Item: TOSWModLib); // @unbound
    procedure UploadWorkshopItem(Index: Integer); overload; // @unbound

    function IsWorkshopPrepared: Boolean; // @addr $7047AC
    function IsWorkshopDownloading: Boolean; // @addr $7047B4
    function IsWorkshopUploading: Boolean; // @addr $7047C4
  end;

function SteamwrapInitSafe(LibName: AnsiString; var Error: Integer): Boolean; // @unbound
procedure SteamwrapFree; // @unbound
procedure SetSteamCallbacksManagerAddrFunc(Index: Integer; Address: Pointer); // @unbound
function GetSteamCallbacksManagerCadencer: TOSWCadencer; // @unbound
procedure SetSteamCallbacksManagerCadencer(Value: TOSWCadencer); // @unbound

procedure FreeSteamCallbacksManager; // @addr $703C60
function IsSteamRunning: Boolean; // @addr $703BE8
procedure SteamWarningMessageHookToLog(Severity: Integer; Text: PChar); cdecl; // @addr $703B14
function SteamCallbacksManager: TSteamCallbacksManager; // @addr $703BFC
function GetOrCreateSteamCallbacksManager(Cadencer: TOSWCadencer): TSteamCallbacksManager; // @addr $703C04
function GetSteamCallbacksManagerProgFunc: AnsiString; // @addr $703C74
procedure SetSteamCallbacksManagerProgFunc(const Name: AnsiString); // @addr $703C90

procedure _Workshop_OnSteamUGCRequestUGCDetailsResult(Details: TSteamUGCDetails; Cached: Boolean); cdecl; // @addr $703830 @ida "void __cdecl $name(TSteamUGCDetails Details, bool Cached);"
procedure _Workshop_OnCreateItemResult(Status: TResult; ID: UInt64; AgreementRequired: Boolean); cdecl; // @addr $703A08
procedure _Workshop_OnSubmitItemUpdateResult(Status: TResult; AgreementRequired: Boolean); cdecl; // @addr $703AA0
function RegisterUnit(ScriptUnit: TDSUnit): Boolean; // @addr $6F42E0

function DScriptSteamAPPLoad(libname: AnsiString): Boolean; stdcall; // @addr $6F896C
procedure DScriptSteamAPPUnload; stdcall; // @addr $6F89BC
function DScriptIsSteamAPPLoaded: Boolean; stdcall; // @addr $6F89C4
function DScriptSteamAPPInit: Integer; stdcall; // @addr $6F89CC
function DScriptSteamAPPTriggerAchievements(const list: AnsiString; const delimiter, quote: Char): Integer; stdcall; // @addr $6F89D4
function DScriptSteamAPPClearAchievements(const list: AnsiString; const delimiter, quote: Char): Integer; stdcall; // @addr $6F89EC
function DScriptSteamwrapInit(libname: AnsiString): Boolean; stdcall; // @addr $6F8A04
function DScriptSteamwrapInitSafe(libname: AnsiString; var error: Integer): Boolean; stdcall; // @addr $6F8A94
procedure DScriptSteamwrapFree; stdcall; // @addr $6F8B88
function DScriptSteamwrapIsLoaded: Boolean; stdcall; // @addr $6F8BB0
function DScriptSteamwrapIsSteamRunning: Boolean; stdcall; // @addr $6F8BB8
function DScriptSteamwrapInitCallbacksManager: Boolean; stdcall; // @addr $6F8BCC
function DScriptSteamwrapRestartAppIfNecessary(ownappid: Integer): Boolean; stdcall; // @addr $6F8BE0
procedure DScriptSteamwrapWriteMiniDump(structuredexceptioncode: Integer; var exceptioninfo: Pointer; buildid: Integer); stdcall; // @addr $6F8C04
procedure DScriptSteamwrapSetMiniDumpComment(const msg: AnsiString); stdcall; // @addr $6F8C30
procedure DScriptSteamwrapWarningMessageHookToLog(val: Boolean); stdcall; // @addr $6F8C54
procedure DScriptSteamwrapSubscribeCallbacks(enabled: Boolean); stdcall; // @addr $6F8C88
procedure DScriptSteamwrapProgressCallbacks; stdcall; // @addr $6F8CCC
procedure DScriptSteamwrapSetupCallbacks(index: Integer; const addr: Pointer); stdcall; // @addr $6F8CEC
procedure DScriptSteamwrapSetCallbacksAddr(index, addr: Integer); stdcall; // @addr $6F8D18
function DScriptSteamwrapSetCallbacksFunc(index: Integer; const func: AnsiString): Boolean; stdcall; // @addr $6F8D44
function DScriptSteamwrapGetCallbacksAddr(index: Integer): Integer; stdcall; // @addr $6F8D74
function DScriptSteamwrapGetCallbacksPtr(index: Integer): Pointer; stdcall; // @addr $6F8DA0
procedure DScriptSteamwrapClearCallbacks; stdcall; // @addr $6F8DCC
function DScriptSteamwrapGetProgressCallbacks: AnsiString; stdcall; // @addr $6F8DEC @ida "void __stdcall $name(char **a_Result);"
procedure DScriptSteamwrapSetProgressCallbacks(const val: AnsiString); stdcall; // @addr $6F8E20
function DScriptSteamwrapGetSecondsSinceAppActive: Integer; stdcall; // @addr $6F8E48
function DScriptSteamwrapGetSecondsSinceComputerActive: Integer; stdcall; // @addr $6F8E60
function DScriptSteamwrapGetConnectedUniverse: AnsiString; stdcall; // @addr $6F8F84 @ida "void __stdcall $name(char **a_Result);"
function DScriptSteamwrapGetServerRealTime: Integer; stdcall; // @addr $6F8FB8
function DScriptSteamwrapGetIPCountry: AnsiString; stdcall; // @addr $6F8FD0 @ida "void __stdcall $name(char **a_Result);"
function DScriptSteamwrapGetImageSize(image: Integer; var width, height: Integer): Boolean; stdcall; // @addr $6F9004
function DScriptSteamwrapGetImageRGBA(image: Integer; var dest: Pointer; destbuffersize: Integer): Boolean; stdcall; // @addr $6F9034
function DScriptSteamwrapGetCurrentBatteryPower: Integer; stdcall; // @addr $6F9064
function DScriptSteamwrapGetAppID: Integer; stdcall; // @addr $6F9080
procedure DScriptSteamwrapSetOverlayNotificationPosition(notificationposition: Integer); stdcall; // @addr $6F9098
function DScriptSteamwrapIsAPICallCompleted(const steamapicall: Pointer; var failed: Boolean): Boolean; stdcall; // @addr $6F90B8
function DScriptSteamwrapGetAPICallFailureReason(const steamapicall: Pointer): Integer; stdcall; // @addr $6F90E8
function DScriptSteamwrapGetAPICallResult(const steamapicall: Pointer; var callback: Pointer; ccallback, callbackexpected: Integer; var failed: Boolean): Boolean; stdcall; // @addr $6F9114
function DScriptSteamwrapGetIPCCallCount: Integer; stdcall; // @addr $6F9150
procedure DScriptSteamwrapSetWarningMessageHook(fn: Pointer); stdcall; // @addr $6F9168
function DScriptSteamwrapIsOverlayEnabled: Boolean; stdcall; // @addr $6F9188
function DScriptSteamwrapOverlayNeedsPresent: Boolean; stdcall; // @addr $6F91A0
function DScriptSteamwrapShowGamepadTextInput(inputmode, lineinputmode: Integer; description: AnsiString; charmax: Integer; existingtext: AnsiString): Boolean; stdcall; // @addr $6F91B8
function DScriptSteamwrapGetEnteredGamepadTextLength: Integer; stdcall; // @addr $6F9240
function DScriptSteamwrapGetEnteredGamepadTextInput(text: AnsiString; ctext: Integer): Boolean; stdcall; // @addr $6F9258
function DScriptSteamwrapGetSteamUILanguage: AnsiString; stdcall; // @addr $6F92C0 @ida "void __stdcall $name(char **a_Result);"
function DScriptSteamwrapIsSteamRunningInVR: Boolean; stdcall; // @addr $6F92F4
function DScriptSteamwrapGetSteamUser: Integer; stdcall; // @addr $6F930C
function DScriptSteamwrapIsLoggedOn: Boolean; stdcall; // @addr $6F9324
procedure DScriptSteamwrapGetSteamIDAcc(var accountid, accountinstance, accounttype, universe: Integer); stdcall; // @addr $6F933C
procedure DScriptSteamwrapGetSteamID(var steamid: Pointer); stdcall; // @addr $6F93B8
function DScriptSteamwrapGetAccountIDFromSteamID(const steamid: Pointer): Integer; stdcall; // @addr $6F9400
function DScriptSteamwrapGetAccountInstanceFromSteamID(const steamid: Pointer): Integer; stdcall; // @addr $6F9418
function DScriptSteamwrapGetAccountTypeFromSteamID(const steamid: Pointer): Integer; stdcall; // @addr $6F9430
function DScriptSteamwrapGetUniverseFromSteamID(const steamid: Pointer): Integer; stdcall; // @addr $6F9450
function DScriptSteamwrapInitiateGameConnection(var authblob: Pointer; maxauthblob: Integer; const steamidgameserver: Pointer; ipserver, portserver: Integer; secure: Boolean): Integer; stdcall; // @addr $6F9470
procedure DScriptSteamwrapTerminateGameConnection(ipserver, portserver: Integer); stdcall; // @addr $6F94B0
procedure DScriptSteamwrapTrackAppUsageEvent(const gameid: Pointer; appusageevent: Integer; extrainfo: AnsiString); stdcall; // @addr $6F94D8
function DScriptSteamwrapGetUserDataFolder(var buffer: AnsiString; cbuffer: Integer): Boolean; stdcall; // @addr $6F9540
procedure DScriptSteamwrapStartVoiceRecording; stdcall; // @addr $6F9580
procedure DScriptSteamwrapStopVoiceRecording; stdcall; // @addr $6F9594
function DScriptSteamwrapGetAvailableVoice(var compressed, cuncompressed: Integer; uncompressedvoicedesiredsamplerate: Integer): Integer; stdcall; // @addr $6F95A8
function DScriptSteamwrapGetVoice(wantcomp: Boolean; var dstbuf: Pointer; cdstbufsiz: Integer; var bwrt: Integer; wantuncomp: Boolean; var uncompdstbuf: Pointer; cuncompdstbufsiz: Integer; var nuncompbwrt: Integer; uncompvcedessmprat: Integer): Integer; stdcall; // @addr $6F95D8
function DScriptSteamwrapDecompressVoice(const compressed: Pointer; ccompressed: Integer; var destbuffer: Pointer; destbuffersize: Integer; var byteswritten: Integer; desiredsamplerate: Integer): Integer; stdcall; // @addr $6F9624
function DScriptSteamwrapGetVoiceOptimalSampleRate: Integer; stdcall; // @addr $6F9664
function DScriptSteamwrapGetAuthSessionTicket(var ticket: Pointer; maxticket: Integer; var cticket: Integer): Integer; stdcall; // @addr $6F967C
function DScriptSteamwrapBeginAuthSession(const authticket: Pointer; cauthticket: Integer; const steamid: Pointer): Integer; stdcall; // @addr $6F96AC
procedure DScriptSteamwrapEndAuthSession(const steamid: Pointer); stdcall; // @addr $6F96E0
procedure DScriptSteamwrapCancelAuthTicket(authticket: Integer); stdcall; // @addr $6F9708
function DScriptSteamwrapUserHasLicenseForApp(const steamid: Pointer; appid: Integer): Integer; stdcall; // @addr $6F9728
function DScriptSteamwrapIsBehindNAT: Boolean; stdcall; // @addr $6F9758
procedure DScriptSteamwrapAdvertiseGame(steamidgameserver: Pointer; ipserver: Integer; portserver: Integer); stdcall; // @addr $6F9770
procedure DScriptSteamwrapRequestEncryptedAppTicket(var datatoinclude: Pointer; cdatatoinclude: Integer; var steamapicall: Pointer); stdcall; // @addr $6F97A0
function DScriptSteamwrapGetEncryptedAppTicket(var ticket: Pointer; maxticket: Integer; var cticket: Integer): Boolean; stdcall; // @addr $6F97E4
function DScriptSteamwrapGetGameBadgeLevel(series: Integer; foil: Boolean): Integer; stdcall; // @addr $6F9814
function DScriptSteamwrapGetPlayerSteamLevel: Integer; stdcall; // @addr $6F9840
function DScriptSteamwrapRequestCurrentStats: Boolean; stdcall; // @addr $6F9858
function DScriptSteamwrapGetStatInt32(name: AnsiString; var data: Integer): Boolean; stdcall; // @addr $6F9870
function DScriptSteamwrapGetStatFloat(name: AnsiString; var data: Single): Boolean; stdcall; // @addr $6F98D8
function DScriptSteamwrapSetStatInt32(name: AnsiString; data: Integer): Boolean; stdcall; // @addr $6F9940
function DScriptSteamwrapSetStatFloat(name: AnsiString; data: Single): Boolean; stdcall; // @addr $6F99A8
function DScriptSteamwrapUpdateAvgRateStat(name: AnsiString; countthissession, sessionlength: Single): Boolean; stdcall; // @addr $6F9A10
function DScriptSteamwrapGetAchievement(name: AnsiString; var achieved: Boolean): Boolean; stdcall; // @addr $6F9A80
function DScriptSteamwrapSetAchievement(name: AnsiString): Boolean; stdcall; // @addr $6F9AE8
function DScriptSteamwrapClearAchievement(name: AnsiString): Boolean; stdcall; // @addr $6F9B4C
function DScriptSteamwrapGetAchievementAndUnlockTime(name: AnsiString; var achieved: Boolean; var unlocktime: Integer): Boolean; stdcall; // @addr $6F9BB0
function DScriptSteamwrapStoreStats: Boolean; stdcall; // @addr $6F9C1C
function DScriptSteamwrapGetAchievementIcon(name: AnsiString): Integer; stdcall; // @addr $6F9C34
function DScriptSteamwrapGetAchievementDisplayAttribute(name, key: AnsiString): AnsiString; stdcall; // @addr $6F9C98 @ida "void __stdcall $name(char **a_Result, char * a_name, char * a_key);"
function DScriptSteamwrapIndicateAchievementProgress(name: AnsiString; curprogress, maxprogress: Integer): Boolean; stdcall; // @addr $6F9D20
function DScriptSteamwrapGetNumAchievements: Integer; stdcall; // @addr $6F9D8C
function DScriptSteamwrapGetAchievementName(achievement: Integer): AnsiString; stdcall; // @addr $6F9DA4 @ida "void __stdcall $name(char **a_Result, int a_achievement);"
procedure DScriptSteamwrapRequestUserStats(const steamiduser: Pointer; var steamapicall: Pointer); stdcall; // @addr $6F9DDC
function DScriptSteamwrapGetUserStatInt32(const steamiduser: Pointer; name: AnsiString; var data: Integer): Boolean; stdcall; // @addr $6F9E24
function DScriptSteamwrapGetUserStatFloat(const steamiduser: Pointer; name: AnsiString; var data: Single): Boolean; stdcall; // @addr $6F9E9C
function DScriptSteamwrapGetUserAchievement(const steamiduser: Pointer; name: AnsiString; var achieved: Boolean): Boolean; stdcall; // @addr $6F9F14
function DScriptSteamwrapGetUserAchievementAndUnlockTime(const steamiduser: Pointer; name: AnsiString; var achieved: Boolean; var unlocktime: Integer): Boolean; stdcall; // @addr $6F9F8C
function DScriptSteamwrapResetAllStats(achievementstoo: Boolean): Boolean; stdcall; // @addr $6FA008
procedure DScriptSteamwrapFindOrCreateLeaderboard(leaderboardname: AnsiString; leaderboardsortmethod: Integer; leaderboarddisplaytype: Integer; var steamapicall: Pointer); stdcall; // @addr $6FA02C
procedure DScriptSteamwrapFindLeaderboard(leaderboardname: AnsiString; var steamapicall: Pointer); stdcall; // @addr $6FA0AC
function DScriptSteamwrapGetLeaderboardName(const steamleaderboard: Pointer): AnsiString; stdcall; // @addr $6FA120 @ida "void __stdcall $name(char **a_Result, void * a_steamleaderboard);"
function DScriptSteamwrapGetLeaderboardEntryCount(const steamleaderboard: Pointer): Integer; stdcall; // @addr $6FA16C
function DScriptSteamwrapGetLeaderboardSortMethod(const steamleaderboard: Pointer): Integer; stdcall; // @addr $6FA1A0
function DScriptSteamwrapGetLeaderboardDisplayType(const steamleaderboard: Pointer): Integer; stdcall; // @addr $6FA1D8
procedure DScriptSteamwrapDownloadLeaderboardEntries(const steamleaderboard: Pointer; leaderboarddatarequest, rangestart, rangeend: Integer; var steamapicall: Pointer); stdcall; // @addr $6FA210
procedure DScriptSteamwrapDownloadLeaderboardEntriesForUsers(const steamleaderboard: Pointer; var users: Pointer; cusers: Integer; var steamapicall: Pointer); stdcall; // @addr $6FA264
function DScriptSteamwrapGetDownloadedLeaderboardEntry(const steamleaderboardentries: Pointer; index: Integer; var leaderboardentry: Pointer; var details: Integer; detailsmax: Integer): Boolean; stdcall; // @addr $6FA2B8
procedure DScriptSteamwrapUploadLeaderboardScore(const steamleaderboard: Pointer; leaderboarduploadscoremethod: Integer; score: Integer; var scoredetails: Integer; scoredetailscount: Integer; var steamapicall: Pointer); stdcall; // @addr $6FA310
procedure DScriptSteamwrapAttachLeaderboardUGC(const steamleaderboard: Pointer; const ugc: Pointer; var steamapicall: Pointer); stdcall; // @addr $6FA368
procedure DScriptSteamwrapGetNumberOfCurrentPlayers(var steamapicall: Pointer); stdcall; // @addr $6FA3C0
procedure DScriptSteamwrapRequestGlobalAchievementPercentages(var steamapicall: Pointer); stdcall; // @addr $6FA3F8
function DScriptSteamwrapGetMostAchievedAchievementInfo(var name: AnsiString; namebuflen: Integer; var percent: Single; var achieved: Boolean): Integer; stdcall; // @addr $6FA430
function DScriptSteamwrapGetAchievementAchievedPercent(name: AnsiString; var percent: Single): Boolean; stdcall; // @addr $6FA478
procedure DScriptSteamwrapRequestGlobalStats(historydays: Integer; var steamapicall: Pointer); stdcall; // @addr $6FA4E0
function DScriptSteamwrapGetGlobalStatInt64(statname: AnsiString; var data: Pointer): Boolean; stdcall; // @addr $6FA51C
function DScriptSteamwrapGetGlobalStatDouble(statname: AnsiString; var data: Pointer): Boolean; stdcall; // @addr $6FA598
function DScriptSteamwrapGetGlobalStatHistoryInt64(statname: AnsiString; var data: Pointer; cdata: Integer): Integer; stdcall; // @addr $6FA614
function DScriptSteamwrapGetGlobalStatHistoryDouble(statname: AnsiString; var data: Pointer; cdata: Integer): Integer; stdcall; // @addr $6FA694
function DScriptSteamwrapFriendsGetPersonaName: AnsiString; stdcall; // @addr $6FA714 @ida "void __stdcall $name(char **a_Result);"
function DScriptSteamwrapFriendsSetPersonaName(var name: AnsiString): Integer; stdcall; // @addr $6FA748
function DScriptSteamwrapFriendsGetPersonaState: Integer; stdcall; // @addr $6FA770
function DScriptSteamwrapFriendsGetFriendCount(friendflags: Integer): Integer; stdcall; // @addr $6FA788
procedure DScriptSteamwrapFriendsGetFriendByIndex(friendindex, friendflags: Integer; var steamid: Pointer); stdcall; // @addr $6FA7AC
function DScriptSteamwrapFriendsGetFriendRelationship(const friendid: Pointer): Integer; stdcall; // @addr $6FA800
function DScriptSteamwrapFriendsGetFriendPersonaState(const friendid: Pointer): Integer; stdcall; // @addr $6FA834
function DScriptSteamwrapFriendsGetFriendPersonaName(const friendid: Pointer): AnsiString; stdcall; // @addr $6FA868 @ida "void __stdcall $name(char **a_Result, void * a_friendid);"
function DScriptSteamwrapFriendsGetFriendGamePlayed(const friendid: Pointer; var friendgameinfo: Pointer): Boolean; stdcall; // @addr $6FA8B4
function DScriptSteamwrapFriendsGetFriendPersonaNameHistory(const friendid: Pointer; personanamenum: Integer): AnsiString; stdcall; // @addr $6FA900 @ida "void __stdcall $name(char **a_Result, void * a_friendid, int a_personanamenum);"
function DScriptSteamwrapFriendsGetPlayerNickname(const playerid: Pointer): AnsiString; stdcall; // @addr $6FA950 @ida "void __stdcall $name(char **a_Result, void * a_playerid);"
function DScriptSteamwrapFriendsHasFriend(const friendid: Pointer; friendflags: Integer): Boolean; stdcall; // @addr $6FA99C
function DScriptSteamwrapIsSubscribed: Boolean; stdcall; // @addr $6FA9D4
function DScriptSteamwrapIsLowViolence: Boolean; stdcall; // @addr $6FA9EC
function DScriptSteamwrapIsCybercafe: Boolean; stdcall; // @addr $6FAA04
function DScriptSteamwrapIsVACBanned: Boolean; stdcall; // @addr $6FAA1C
function DScriptSteamwrapGetCurrentGameLanguage: AnsiString; stdcall; // @addr $6FAA34 @ida "void __stdcall $name(char **a_Result);"
function DScriptSteamwrapGetAvailableGameLanguages: AnsiString; stdcall; // @addr $6FAA68 @ida "void __stdcall $name(char **a_Result);"
function DScriptSteamwrapIsSubscribedApp(appid: Integer): Boolean; stdcall; // @addr $6FAA9C
function DScriptSteamwrapIsDlcInstalled(appid: Integer): Boolean; stdcall; // @addr $6FAAC0
function DScriptSteamwrapGetEarliestPurchaseUnixTime(appid: Integer): Integer; stdcall; // @addr $6FAAE4
function DScriptSteamwrapIsSubscribedFromFreeWeekend: Boolean; stdcall; // @addr $6FAB08
function DScriptSteamwrapGetDLCCount: Integer; stdcall; // @addr $6FAB20
function DScriptSteamwrapGetDLCDataByIndex(idlc: Integer; var appid: Integer; var isavailable: Boolean; var name: AnsiString; namepbuffersize: Integer): Boolean; stdcall; // @addr $6FAB38
procedure DScriptSteamwrapInstallDLC(appid: Integer); stdcall; // @addr $6FAB84
procedure DScriptSteamwrapUninstallDLC(appid: Integer); stdcall; // @addr $6FABA4
procedure DScriptSteamwrapRequestAppProofOfPurchaseKey(appid: Integer); stdcall; // @addr $6FABC4
function DScriptSteamwrapGetCurrentBetaName(var name: AnsiString; namepbuffersize: Integer): Boolean; stdcall; // @addr $6FABE4
function DScriptSteamwrapMarkContentCorrupt(ismissingfilesonly: Boolean): Boolean; stdcall; // @addr $6FAC24
function DScriptSteamwrapGetInstalledDepots(appid: Integer; var depots: Integer; maxdepots: Integer): Integer; stdcall; // @addr $6FAC48
function DScriptSteamwrapGetAppInstallDir(appid: Integer; var folder: AnsiString; folderpbuffersize: Integer): Integer; stdcall; // @addr $6FAC78
function DScriptSteamwrapIsAppInstalled(appid: Integer): Boolean; stdcall; // @addr $6FACBC
procedure DScriptSteamwrapGetAppOwner(var steamid: Pointer); stdcall; // @addr $6FACE0
function DScriptSteamwrapGetLaunchQueryParam(var key: AnsiString): AnsiString; stdcall; // @addr $6FAD28 @ida "void __stdcall $name(char **a_Result, char * * a_key);"
function DScriptSteamwrapAppListGetNumInstalledApps: Integer; stdcall; // @addr $6FAD64
function DScriptSteamwrapAppListGetInstalledApps(var appid: Integer; unmaxappids: Integer): Integer; stdcall; // @addr $6FAD7C
function DScriptSteamwrapAppListGetAppName(nappid: Integer; var name: AnsiString; namemax: Integer): Integer; stdcall; // @addr $6FADA8
function DScriptSteamwrapAppListGetAppInstallDir(nappid: Integer; var directory: AnsiString; namemax: Integer): Integer; stdcall; // @addr $6FADEC
function DScriptSteamwrapAppListGetAppBuildId(nappid: Integer): Integer; stdcall; // @addr $6FAE30
function DScriptSteamIsWorkshopPrepared: Boolean; stdcall; // @addr $6FAE54
function DScriptSteamIsWorkshopDownloading: Boolean; stdcall; // @addr $6FAE74
function DScriptSteamIsWorkshopUploading: Boolean; stdcall; // @addr $6FAE94
function DScriptSteamPrepareWorkshop(const loading, autoupdate: Boolean): Boolean; stdcall; // @addr $6FAEB4
function DScriptSteamLoadWorkshopItems: Integer; stdcall; // @addr $6FAF48
procedure DScriptSteamWorkshopCallback(const smhnd: Integer; const onrequestugcdetails, oncreateitem, onsubmititemupdate, ongetitemupdateprogress, onworkshopautoupdate: AnsiString); stdcall; // @addr $6FAF78
function DScriptSteamSyncWorkshopItems(const parser: Integer): Integer; stdcall; // @addr $6FB008
function DScriptSteamGetWorkshopAutoupdate: Boolean; stdcall; // @addr $6FB040
procedure DScriptSteamSetWorkshopAutoupdate(const val: Boolean); stdcall; // @addr $6FB060
function DScriptSteamGetWorkshopNumsloaded: Integer; stdcall; // @addr $6FB080
function DScriptSteamGetWorkshopNumsubscribed: Integer; stdcall; // @addr $6FB098
function DScriptSteamGetWorkshopCreate: Integer; stdcall; // @addr $6FB0B0
function DScriptSteamGetWorkshopUpload: Integer; stdcall; // @addr $6FB0DC
function DScriptSteamGetWorkshopHandle: Integer; stdcall; // @addr $6FB108
function DScriptSteamGetWorkshopUpdStatus: Integer; stdcall; // @addr $6FB120
function DScriptSteamGetWorkshopUpdBytesDone: Integer; stdcall; // @addr $6FB138
function DScriptSteamGetWorkshopUpdBytesTotal: Integer; stdcall; // @addr $6FB198

// The manager registers these cdecl adapters by slot. A LongWord denotes a
// four-byte argument forwarded by address whose Steam type is still unknown.
procedure _SteamCB_OnComputeNewPlayerCompatibilityResult(eResult: Integer; PlayersThatDontLikeCandidate: Integer;
  PlayersThatCandidateDoesntLike: Integer; ClanPlayersThatDontLikeCandidate: Integer;
  CandidateSteamID: TSteamID); cdecl; // @addr $6FB224
procedure _SteamCB_OnAssociateWithClanResult(eResult: Integer); cdecl; // @addr $6FB320
procedure _SteamCB_OnGameServerReputation(eResult: TResult; ReputationScore: LongWord; bBanned: Boolean;
  BannedIP: LongWord; usBannedPort: Word; BannedGameID: UInt64; BanExpires: LongWord); cdecl; // @addr $6FB3F4
procedure _SteamCB_OnGameServerClientGroupStatus(UserSteamID: TSteamID; GroupSteamID: TSteamID; Member: Boolean;
  Officer: Boolean); cdecl; // @addr $6FB508
procedure _SteamCB_OnGameServerGameplayStats(eResult: TResult; Rank: Integer; TotalConnects: LongWord;
  TotalMinutesPlayed: LongWord); cdecl; // @addr $6FB5FC
procedure _SteamCB_OnGameServerPolicyResponse(Secure: Byte); cdecl; // @addr $6FB6F0
procedure _SteamCB_OnGameServerClientAchievementStatus(SteamID: UInt64; Achievement: TText128; blocked: Boolean); cdecl; // @addr $6FB7C4
procedure _SteamCB_OnGameServerClientKick(SteamID: TSteamID; DenyReason: Integer); cdecl; // @addr $6FB8CC
procedure _SteamCB_OnGameServerClientDeny(SteamID: TSteamID; DenyReason: Integer; OptionalText: TText128); cdecl; // @addr $6FB9A8
procedure _SteamCB_OnGameServerClientApprove(SteamID: TSteamID; OwnerSteamID: TSteamID); cdecl; // @addr $6FBAB0
procedure _SteamCB_OnGameServerStatsReceived(eResult: TResult; UserSteamID: TSteamID); cdecl; // @addr $6FBB8C
procedure _SteamCB_OnGameServerStatsStored(eResult: TResult; UserSteamID: TSteamID); cdecl; // @addr $6FBC68
procedure _SteamCB_OnGameServerStatsUnloaded(UserSteamID: TSteamID); cdecl; // @addr $6FBD44
procedure _SteamCB_OnSteamServersConnected; cdecl; // @addr $6FBE18
procedure _SteamCB_OnSteamServerConnectFailure(eResult: TResult); cdecl; // @addr $6FBED8
procedure _SteamCB_OnSteamServersDisconnected(eResult: TResult); cdecl; // @addr $6FBFAC
procedure _SteamCB_OnClientGameServerDeny(uAppID: LongWord; GameServerIP: LongWord; GameServerPort: Word;
  Secure: Boolean; Reason: LongWord); cdecl; // @addr $6FC080
procedure _SteamCB_OnIPCFailure(FailureType: Byte); cdecl; // @addr $6FC17C
procedure _SteamCB_OnValidateAuthTicketResponse(SteamID: TSteamID; AuthSessionResponse: Integer;
  OwnerSteamID: TSteamID); cdecl; // @addr $6FC250
procedure _SteamCB_OnMicroTxnAuthorizationResponse(AppID: LongWord; OrderID: UInt64; Authorized: Byte); cdecl; // @addr $6FC338
procedure _SteamCB_OnEncryptedAppTicketResponse(eResult: Integer); cdecl; // @addr $6FC420
procedure _SteamCB_OnGetAuthSessionTicketResponse(AuthTicket: LongWord; eResult: Integer); cdecl; // @addr $6FC4F4
procedure _SteamCB_OnGameWebCallback(URL: TText256); cdecl; // @addr $6FC5D0
procedure _SteamCB_OnFavoritesListChanged(IP: LongWord; QueryPort: LongWord; ConnPort: LongWord; AppID: LongWord;
  Flags: LongWord; bAdd: Boolean; AccotId: LongWord); cdecl; // @addr $6FC6C4
procedure _SteamCB_OnLobbyInvite(UserSteamID: TSteamID; LobbySteamID: TSteamID; GameID: TSteamID); cdecl; // @addr $6FC7D8
procedure _SteamCB_OnLobbyEnter(LobbySteamID: TSteamID; ChatPermissions: LongWord; blocked: Boolean;
  ChatRoomEnterResponse: LongWord); cdecl; // @addr $6FC8C0
procedure _SteamCB_OnLobbyDataUpdate(LobbySteamID: UInt64; MemberSteamID: UInt64; Success: Byte); cdecl; // @addr $6FC9B4
procedure _SteamCB_OnLobbyChatUpdate(LobbySteamID: UInt64; UserChangedSteamID: UInt64;
  MakingChangeSteamID: UInt64; ChatMemberStateChange: LongWord); cdecl; // @addr $6FCA9C
procedure _SteamCB_OnLobbyChatMsg(LobbySteamID: UInt64; UserSteamID: UInt64; ChatEntryType: Byte;
  iChatID: LongWord); cdecl; // @addr $6FCB90
procedure _SteamCB_OnLobbyGameCreated(LobbySteamID: UInt64; GameServerSteamID: UInt64; IP: LongWord;
  usPort: Word); cdecl; // @addr $6FCC84
procedure _SteamCB_OnLobbyMatchList(LobbiesMatching: LongWord); cdecl; // @addr $6FCD78
procedure _SteamCB_OnLobbyKicked(LobbySteamID: UInt64; AdminSteamID: UInt64; KickedDueToDisconnect: Byte); cdecl; // @addr $6FCE4C
procedure _SteamCB_OnLobbyCreated(eResult: TResult; SteamIDLobby: TSteamID); cdecl; // @addr $6FCF34
procedure _SteamCB_OnPSNGameBootInviteResult(eResult: TResult; LobbySteamID: UInt64); cdecl; // @addr $6FD018
procedure _SteamCB_OnFavoritesListAccountsUpdated(eResult: Integer); cdecl; // @addr $6FD0FC
procedure _SteamCB_OnFavoritesListChanged_MS(IP: LongWord; QueryPort: LongWord; ConnPort: LongWord;
  AppID: LongWord; Flags: LongWord; bAdd: Boolean; AccotId: LongWord); cdecl; // @addr $6FD1D8
procedure _SteamCB_OnLobbyInvite_MS(UserSteamID: TSteamID; LobbySteamID: TSteamID; GameID: TSteamID); cdecl; // @addr $6FD2F0
procedure _SteamCB_OnLobbyEnter_MS(LobbySteamID: TSteamID; ChatPermissions: LongWord; blocked: Boolean;
  ChatRoomEnterResponse: LongWord); cdecl; // @addr $6FD3DC
procedure _SteamCB_OnLobbyDataUpdate_MS(LobbySteamID: UInt64; MemberSteamID: UInt64; Success: Byte); cdecl; // @addr $6FD4D4
procedure _SteamCB_OnLobbyChatUpdate_MS(LobbySteamID: UInt64; UserChangedSteamID: UInt64;
  MakingChangeSteamID: UInt64; ChatMemberStateChange: LongWord); cdecl; // @addr $6FD5C0
procedure _SteamCB_OnLobbyChatMsg_MS(LobbySteamID: UInt64; UserSteamID: UInt64; ChatEntryType: Byte;
  iChatID: LongWord); cdecl; // @addr $6FD6B8
procedure _SteamCB_OnLobbyGameCreated_MS(LobbySteamID: UInt64; GameServerSteamID: UInt64; IP: LongWord;
  usPort: Word); cdecl; // @addr $6FD7B0
procedure _SteamCB_OnLobbyMatchList_MS(LobbiesMatching: LongWord); cdecl; // @addr $6FD8A8
procedure _SteamCB_OnLobbyKicked_MS(LobbySteamID: UInt64; AdminSteamID: UInt64; KickedDueToDisconnect: Byte); cdecl; // @addr $6FD984
procedure _SteamCB_OnLobbyCreated_MS(eResult: TResult; SteamIDLobby: TSteamID); cdecl; // @addr $6FDA70
procedure _SteamCB_OnPSNGameBootInviteResult_MS(eResult: TResult; LobbySteamID: UInt64); cdecl; // @addr $6FDB54
procedure _SteamCB_OnFavoritesListAccountsUpdated_MS(eResult: Integer); cdecl; // @addr $6FDC38
procedure _SteamCB_OnUserStatsReceived(GameID: UInt64; eResult: TResult; UserSteamID: TSteamID); cdecl; // @addr $6FDD14
procedure _SteamCB_OnUserStatsStored(GameID: UInt64; eResult: Integer); cdecl; // @addr $6FDE00
procedure _SteamCB_OnUserAchievementStored(GameID: UInt64; bGroupAchievement: Boolean;
  AchievementName: TAchievementName; CurProgress: LongWord; MaxProgress: LongWord); cdecl; // @addr $6FDEE4
procedure _SteamCB_OnLeaderboardFindResult(SteamLeaderboard: UInt64; LeaderboardFod: Byte); cdecl; // @addr $6FE028
procedure _SteamCB_OnLeaderboardScoresDownloaded(SteamLeaderboard: UInt64; SteamLeaderboardEntries: UInt64;
  EntryCount: Integer); cdecl; // @addr $6FE10C
procedure _SteamCB_OnLeaderboardScoreUploaded(Success: Byte; SteamLeaderboard: UInt64; Score: Integer;
  ScoreChanged: Byte; GlobalRankNew: Integer; GlobalRankPrevious: Integer); cdecl; // @addr $6FE1F8
procedure _SteamCB_OnNumberOfCurrentPlayers(Success: Byte; cPlayers: Integer); cdecl; // @addr $6FE308
procedure _SteamCB_OnUserStatsUnloaded(steamIDUser: TSteamID); cdecl; // @addr $6FE3EC
procedure _SteamCB_OnUserAchievementIconFetched(GameID: TGameID; AchievementName: TAchievementName;
  Achieved: Boolean; IconHandle: Integer); cdecl; // @addr $6FE4C8
procedure _SteamCB_OnGlobalAchievementPercentagesReady(GameID: UInt64; eResult: Integer); cdecl; // @addr $6FE5E4
procedure _SteamCB_OnLeaderboardUGCSet(eResult: TResult; SteamLeaderboard: UInt64); cdecl; // @addr $6FE6C8
procedure _SteamCB_OnGlobalStatsReceived(GameID: UInt64; eResult: Integer); cdecl; // @addr $6FE7AC
procedure _SteamCB_OnDlcInstalled(AppID: LongWord); cdecl; // @addr $6FE890
procedure _SteamCB_OnRegisterActivationCodeResponse(RegisterActivationCodeResult: TResult;
  PackageRegistered: LongWord); cdecl; // @addr $6FE96C
procedure _SteamCB_OnAppProofOfPurchaseKeyResponse(eResult: TResult; AppID: LongWord; Key: TProofOfPurchaseKey); cdecl; // @addr $6FEA50
procedure _SteamCB_OnNewLaunchQueryParameters; cdecl; // @addr $6FEB54
procedure _SteamCB_OnP2PSessionRequest(RemoteSteamID: TSteamID); cdecl; // @addr $6FEC18
procedure _SteamCB_OnP2PSessionConnectFail(RemoteSteamID: TSteamID; P2PSessionError: Byte); cdecl; // @addr $6FECF4
procedure _SteamCB_OnSocketStatusCallback(Socket: LongWord; ListenSocket: LongWord; RemoteSteamID: TSteamID;
  SNetSocketState: Integer); cdecl; // @addr $6FEDD8
procedure _SteamCB_OnRemoteStorageAppSyncedClient(AppID: LongWord; eResult: Integer; NumDownloads: Integer); cdecl; // @addr $6FEED0
procedure _SteamCB_OnRemoteStorageAppSyncedServer(AppID: LongWord; eResult: Integer; NumUploads: Integer); cdecl; // @addr $6FEFBC
procedure _SteamCB_OnRemoteStorageAppSyncProgress(CurrentFile: TFileName; AppID: LongWord;
  uBytesTransferredThisChk: LongWord; AppPercentComplete: Double; Uploading: Boolean); cdecl; // @addr $6FF0A8
procedure _SteamCB_OnRemoteStorageAppSyncStatusCheck(AppID: LongWord; eResult: Integer); cdecl; // @addr $6FF1CC
procedure _SteamCB_OnRemoteStorageConflictResolution(AppID: LongWord; eResult: Integer); cdecl; // @addr $6FF2B0
procedure _SteamCB_OnRemoteStorageFileShareResult(eResult: TResult; hFile: UInt64;
  Filename: TFileName); cdecl; // @addr $6FF394
procedure _SteamCB_OnRemoteStoragePublishFileResult(eResult: TResult; PublishedFileId: UInt64;
  UserNeedsToAcceptWorkshopLegalAgreement: Boolean); cdecl; // @addr $6FF4A4
procedure _SteamCB_OnRemoteStorageDeletePublishedFileResult(eResult: TResult; PublishedFileId: UInt64); cdecl; // @addr $6FF590
procedure _SteamCB_OnRemoteStorageEnumerateUserPublishedFilesResult(eResult: TResult; ResultsReturned: Integer;
  TotalResultCnt: Integer; PublishedFileId: TPublishedFileId); cdecl; // @addr $6FF674
procedure _SteamCB_OnRemoteStorageSubscribePublishedFileResult(eResult: TResult; PublishedFileId: UInt64); cdecl; // @addr $6FF790
procedure _SteamCB_OnRemoteStorageEnumerateUserSubscribedFilesResult(eResult: TResult; ResultsReturned: Integer;
  TotalResultCnt: Integer; PublishedFileId: TPublishedFileId; RTimeSubscribed: TRTimeData); cdecl; // @addr $6FF874
procedure _SteamCB_OnRemoteStorageUnsubscribePublishedFileResult(eResult: TResult; PublishedFileId: UInt64); cdecl; // @addr $6FF9AC
procedure _SteamCB_OnRemoteStorageUpdatePublishedFileResult(eResult: TResult; PublishedFileId: UInt64;
  UserNeedsToAcceptWorkshopLegalAgreement: Boolean); cdecl; // @addr $6FFA90
procedure _SteamCB_OnRemoteStorageDownloadUGCResult(eResult: TResult; hFile: UInt64; AppID: LongWord;
  SizeInBytes: Integer; Filename: TFileName; OwnerSteamID: UInt64); cdecl; // @addr $6FFB7C
procedure _SteamCB_OnRemoteStorageGetPublishedFileDetailsResult(eResult: TResult; PublishedFileId: UInt64;
  CreatorAppID: LongWord; ConsumerAppID: LongWord; Title: TTitle; Description: TDescription; hFile: UInt64;
  PreviewFile: UInt64; OwnerSteamID: UInt64; rtimeCreated: LongWord; rtimeUpdated: LongWord;
  eVisibility: Integer; Banned: Boolean; Tags: TTags; TagsTrcated: Boolean; Filename: TFileName;
  FileSize: Integer; PreviewFileSize: Integer; URL: TURL; FileType: Integer; AcceptedForUse: Boolean); cdecl; // @addr $6FFCAC
procedure _SteamCB_OnRemoteStorageEnumerateWorkshopFilesResult(eResult: TResult; ResultsReturned: Integer;
  TotalResultCnt: Integer; PublishedFileId: TPublishedFileId; Score: TScore; AppID: LongWord;
  StartIndex: LongWord); cdecl; // @addr $6FFEC4
procedure _SteamCB_OnRemoteStorageGetPublishedItemVoteDetailsResult(eResult: TResult; PublishedFileId: UInt64;
  VotesFor: Integer; VotesAgainst: Integer; Reports: Integer; Score: Single); cdecl; // @addr $700010
procedure _SteamCB_OnRemoteStoragePublishedFileSubscribed(PublishedFileId: UInt64; AppID: LongWord); cdecl; // @addr $700120
procedure _SteamCB_OnRemoteStoragePublishedFileUnsubscribed(PublishedFileId: UInt64; AppID: LongWord); cdecl; // @addr $700204
procedure _SteamCB_OnRemoteStoragePublishedFileDeleted(PublishedFileId: UInt64; AppID: LongWord); cdecl; // @addr $7002E8
procedure _SteamCB_OnRemoteStorageUpdateUserPublishedItemVoteResult(eResult: TResult; PublishedFileId: UInt64); cdecl; // @addr $7003CC
procedure _SteamCB_OnRemoteStorageUserVoteDetails(eResult: TResult; PublishedFileId: UInt64; eVote: Integer); cdecl; // @addr $7004B0
procedure _SteamCB_OnRemoteStorageEnumerateUserSharedWorkshopFilesResult(eResult: TResult;
  ResultsReturned: Integer; TotalResultCount: Integer; PublishedFileId: TPublishedFileId); cdecl; // @addr $70059C
procedure _SteamCB_OnRemoteStorageSetUserPublishedFileActionResult(eResult: TResult; PublishedFileId: UInt64;
  eAction: Integer); cdecl; // @addr $7006B8
procedure _SteamCB_OnRemoteStorageEnumeratePublishedFilesByUserActionResult(eResult: TResult; eAction: Integer;
  ResultsReturned: Integer; TotalResultCnt: Integer; PublishedFileId: TPublishedFileId;
  rtimeUpdated: TRTimeData); cdecl; // @addr $7007A4
procedure _SteamCB_OnRemoteStoragePublishFileProgress(PercentFile: Double; Preview: Boolean); cdecl; // @addr $7008E8
procedure _SteamCB_OnRemoteStoragePublishedFileUpdated(PublishedFileId: UInt64; AppID: LongWord; hFile: UInt64); cdecl; // @addr $7009CC
procedure _SteamCB_OnScreenshotReady(LocalHandle: LongWord; eResult: TResult); cdecl; // @addr $700AB8
procedure _SteamCB_OnScreenshotRequested; cdecl; // @addr $700B9C
procedure _SteamCB_OnHTTPRequestCompleted(Request: LongWord; ContextValue: UInt64; RequestSuccessful: Boolean;
  eStatusCode: Integer); cdecl; // @addr $700C60
procedure _SteamCB_OnHTTPRequestHeadersReceived(Request: LongWord; ContextValue: UInt64); cdecl; // @addr $700D58
procedure _SteamCB_OnHTTPRequestDataReceived(Request: LongWord; ContextValue: UInt64; Offset: LongWord;
  BytesReceived: LongWord); cdecl; // @addr $700E3C
procedure _SteamCB_OnSteamUnifiedMessagesSendMethodResult(Handle: UInt64; Context: UInt64; eResult: TResult;
  ResponseSize: LongWord); cdecl; // @addr $700F34
procedure _SteamCB_OnSteamUGCQueryCompleted(Handle: UInt64; eResult: TResult; NumResultsReturned: LongWord;
  TotalMatchingResults: LongWord; CachedData: Boolean); cdecl; // @addr $70102C
procedure _SteamCB_OnSteamUGCRequestUGCDetailsResult(Details: TSteamUGCDetails; CachedData: Boolean); cdecl; // @addr $701130
procedure _SteamCB_OnCreateItemResult(eResult: TResult; PublishedFileId: UInt64;
  bUserNeedsToAcceptWorkshopLegalAgreement: Boolean); cdecl; // @addr $701218
procedure _SteamCB_OnSubmitItemUpdateResult(eResult: TResult; bUserNeedsToAcceptWorkshopLegalAgreement: Boolean); cdecl; // @addr $701304
procedure _SteamCB_OnItemInstalled(AppID: LongWord; PublishedFileId: UInt64); cdecl; // @addr $7013E8
procedure _SteamCB_OnSteamAppInstalled(AppID: LongWord); cdecl; // @addr $7014CC
procedure _SteamCB_OnSteamAppUninstalled(AppID: LongWord); cdecl; // @addr $7015A8
procedure _SteamCB_OnPlaybackStatusHasChanged; cdecl; // @addr $701684
procedure _SteamCB_OnVolumeHasChanged(NewVolume: Single); cdecl; // @addr $701748
procedure _SteamCB_OnMusicPlayerRemoteWillActivate; cdecl; // @addr $701824
procedure _SteamCB_OnMusicPlayerRemoteWillDeactivate; cdecl; // @addr $7018E8
procedure _SteamCB_OnMusicPlayerRemoteToFront; cdecl; // @addr $7019AC
procedure _SteamCB_OnMusicPlayerWillQuit; cdecl; // @addr $701A70
procedure _SteamCB_OnMusicPlayerWantsPlay; cdecl; // @addr $701B34
procedure _SteamCB_OnMusicPlayerWantsPause; cdecl; // @addr $701BF8
procedure _SteamCB_OnMusicPlayerWantsPlayPrevious; cdecl; // @addr $701CBC
procedure _SteamCB_OnMusicPlayerWantsPlayNext; cdecl; // @addr $701D80
procedure _SteamCB_OnMusicPlayerWantsShuffled(Shuffled: Boolean); cdecl; // @addr $701E44
procedure _SteamCB_OnMusicPlayerWantsLooped(Looped: Boolean); cdecl; // @addr $701F20
procedure _SteamCB_OnMusicPlayerWantsVolume(NewVolume: Single); cdecl; // @addr $701FFC
procedure _SteamCB_OnMusicPlayerSelectsQueueEntry(ID: Integer); cdecl; // @addr $7020D8
procedure _SteamCB_OnMusicPlayerSelectsPlaylistEntry(ID: Integer); cdecl; // @addr $7021B4
procedure _SteamCB_OnIPCountry; cdecl; // @addr $702290
procedure _SteamCB_OnLowBatteryPower(MinutesBatteryLeft: Byte); cdecl; // @addr $702354
procedure _SteamCB_OnSteamAPICallCompleted(AsyncCall: UInt64); cdecl; // @addr $702430
procedure _SteamCB_OnSteamShutdown; cdecl; // @addr $70250C
procedure _SteamCB_OnCheckFileSignature(CheckFileSignature: Integer); cdecl; // @addr $7025D0
procedure _SteamCB_OnGamepadTextInputDismissed(Submitted: Boolean; SubmittedText: LongWord); cdecl; // @addr $7026AC
procedure _SteamCB_OnPersonaStateChange(SteamID: UInt64; ChangeFlags: Integer); cdecl; // @addr $702790
procedure _SteamCB_OnGameOverlayActivated(Active: Byte); cdecl; // @addr $702874
procedure _SteamCB_OnGameServerChangeRequested(Server: TText64; Password: TText64); cdecl; // @addr $702950
procedure _SteamCB_OnGameLobbyJoinRequested(LobbySteamID: TSteamID; FriendSteamID: TSteamID); cdecl; // @addr $702A60
procedure _SteamCB_OnAvatarImageLoaded(SteamID: TSteamID; iImage: Integer; iWide: Integer; iTall: Integer); cdecl; // @addr $702B44
procedure _SteamCB_OnClanOfficerListResponse(ClanSteamID: TSteamID; OfficersCount: Integer; Success: Byte); cdecl; // @addr $702C3C
procedure _SteamCB_OnFriendRichPresenceUpdate(FriendSteamID: TSteamID; AppID: LongWord); cdecl; // @addr $702D28
procedure _SteamCB_OnGameRichPresenceJoinRequested(FriendSteamID: TSteamID; Connect: TConnectData); cdecl; // @addr $702E0C
procedure _SteamCB_OnGameConnectedClanChatMsg(ClanChatSteamID: TSteamID; UserSteamID: TSteamID;
  MessageID: Integer); cdecl; // @addr $702F10
procedure _SteamCB_OnGameConnectedChatJoin(ClanChatSteamID: TSteamID; SUserteamID: TSteamID); cdecl; // @addr $702FFC
procedure _SteamCB_OnGameConnectedChatLeave(ClanChatSteamID: TSteamID; UserSteamID: TSteamID; Kicked: Boolean;
  Dropped: Boolean); cdecl; // @addr $7030E0
procedure _SteamCB_OnDownloadClanActivityCountsResult(Success: Boolean); cdecl; // @addr $7031D8
procedure _SteamCB_OnJoinClanChatRoomCompletionResult(ClanChatSteamID: TSteamID; ChatRoomEnterResponse: Integer); cdecl; // @addr $7032B4
procedure _SteamCB_OnGameConnectedFriendChatMsg(UserSteamID: TSteamID; iMessageID: Integer); cdecl; // @addr $703398
procedure _SteamCB_OnFriendsGetFollowerCount(eResult: TResult; SteamID: TSteamID; Count: Integer); cdecl; // @addr $70347C
procedure _SteamCB_OnFriendsIsFollowing(eResult: TResult; SteamID: TSteamID; IsFollowing: Boolean); cdecl; // @addr $703568
procedure _SteamCB_OnFriendsEnumerateFollowingList(eResult: TResult; Followers: TFollowers;
  ResultsReturned: Integer; TotalResultCnt: Integer); cdecl; // @addr $703654
procedure _SteamCB_OnSetPersonaNameResponse(Success: Boolean; LocalSuccess: Boolean; result: Integer); cdecl; // @addr $703770
{$IFDEF FPC}{$IFNDEF LINUX}
procedure SteamCallbacksResetForReload;
{$ENDIF}{$ENDIF}

implementation

uses OSWCrossPlatform, XDMScript, XProject, OSWGeometry, debug, XSteamApp, OSWApplicationFileIO{$IFDEF CPUX86_64}{$IFDEF FPC}, XScriptHandleTable, XSteamStub64{$ENDIF}{$ENDIF};

var
  SteamInitialized: Boolean = False; // @addr $8FA4F4
  gSteamCallbacksManager: TSteamCallbacksManager; // @addr $90512C

{$IFDEF FPC}{$IFNDEF LINUX}
procedure SteamCallbacksResetForReload;
begin
  if Assigned(gSteamCallbacksManager) then
  begin
    gSteamCallbacksManager.SetCadencer(nil);
    gSteamCallbacksManager.ClearCallbacks;
    gSteamCallbacksManager.ProgressCallback := nil;
    gSteamCallbacksManager.CreateItem := nil;
    gSteamCallbacksManager.UploadItem := nil;
    gSteamCallbacksManager.WorkshopStateMachine := nil;
    gSteamCallbacksManager.WorkshopEvent := nil;
    gSteamCallbacksManager.OnRequestUGCDetails := '';
    gSteamCallbacksManager.OnCreateItem := '';
    gSteamCallbacksManager.OnSubmitItemUpdate := '';
    gSteamCallbacksManager.OnGetItemUpdateProgress := '';
    gSteamCallbacksManager.OnWorkshopAutoUpdate := '';
  end;
end;
{$ENDIF}{$ENDIF}

{ @routine $6F42E0 RegisterUnit }
function RegisterUnit(ScriptUnit: TDSUnit): Boolean;
begin
  Result := False;
  ScriptUnit.CreateFunction(' function SteamAPPLoad(libname: string): boolean', @DScriptSteamAPPLoad);
  ScriptUnit.CreateFunction('procedure SteamAPPUnload', @DScriptSteamAPPUnload);
  ScriptUnit.CreateFunction(' function IsSteamAPPLoaded: boolean', @DScriptIsSteamAPPLoaded);
  ScriptUnit.CreateFunction(' function SteamAPPInit: integer', @DScriptSteamAPPInit);
  ScriptUnit.CreateFunction(' function SteamAPPTriggerAchievements(const list: string; const delimiter, quote: char): integer', @DScriptSteamAPPTriggerAchievements);
  ScriptUnit.CreateFunction(' function SteamAPPClearAchievements(const list: string; const delimiter, quote: char): integer', @DScriptSteamAPPClearAchievements);
  ScriptUnit.CreateFunction(' function SteamwrapInit(libname: string): boolean', @DScriptSteamwrapInit);
  ScriptUnit.CreateFunction(' function SteamwrapInitSafe(libname: string; var error: integer): boolean', @DScriptSteamwrapInitSafe);
  ScriptUnit.CreateFunction('procedure SteamwrapFree', @DScriptSteamwrapFree);
  ScriptUnit.CreateFunction(' function SteamwrapIsLoaded: boolean', @DScriptSteamwrapIsLoaded);
  ScriptUnit.CreateFunction(' function SteamwrapIsSteamRunning: boolean', @DScriptSteamwrapIsSteamRunning);
  ScriptUnit.CreateFunction(' function SteamwrapInitCallbacksManager: boolean', @DScriptSteamwrapInitCallbacksManager);
  ScriptUnit.CreateFunction(' function SteamwrapRestartAppIfNecessary(ownappid: integer): boolean', @DScriptSteamwrapRestartAppIfNecessary);
  ScriptUnit.CreateFunction('procedure SteamwrapWriteMiniDump(structuredexceptioncode: integer; var exceptioninfo: pointer; buildid: integer)', @DScriptSteamwrapWriteMiniDump);
  ScriptUnit.CreateFunction('procedure SteamwrapSetMiniDumpComment(const msg: string)', @DScriptSteamwrapSetMiniDumpComment);
  ScriptUnit.CreateFunction('procedure SteamwrapWarningMessageHookToLog(val: boolean)', @DScriptSteamwrapWarningMessageHookToLog);
  ScriptUnit.CreateFunction('procedure SteamwrapSubscribeCallbacks(enabled: boolean)', @DScriptSteamwrapSubscribeCallbacks);
  ScriptUnit.CreateFunction('procedure SteamwrapProgressCallbacks', @DScriptSteamwrapProgressCallbacks);
  ScriptUnit.CreateFunction('procedure SteamwrapSetupCallbacks(index: integer; const addr: pointer)', @DScriptSteamwrapSetupCallbacks);
  ScriptUnit.CreateFunction('procedure SteamwrapSetCallbacksAddr(index, addr: integer)', @DScriptSteamwrapSetCallbacksAddr);
  ScriptUnit.CreateFunction(' function SteamwrapSetCallbacksFunc(index: integer; const func: string): boolean', @DScriptSteamwrapSetCallbacksFunc);
  ScriptUnit.CreateFunction(' function SteamwrapGetCallbacksAddr(index: integer): integer', @DScriptSteamwrapGetCallbacksAddr);
  ScriptUnit.CreateFunction(' function SteamwrapGetCallbacksPtr(index: integer): pointer', @DScriptSteamwrapGetCallbacksPtr);
  ScriptUnit.CreateFunction('procedure SteamwrapClearCallbacks', @DScriptSteamwrapClearCallbacks);
  ScriptUnit.CreateFunction(' function SteamwrapGetProgressCallbacks: string', @DScriptSteamwrapGetProgressCallbacks);
  ScriptUnit.CreateFunction('procedure SteamwrapSetProgressCallbacks(const val: string)', @DScriptSteamwrapSetProgressCallbacks);
  ScriptUnit.CreateFunction(' function SteamwrapGetSecondsSinceAppActive: integer', @DScriptSteamwrapGetSecondsSinceAppActive);
  ScriptUnit.CreateFunction(' function SteamwrapGetSecondsSinceComputerActive: integer', @DScriptSteamwrapGetSecondsSinceComputerActive);
  ScriptUnit.CreateFunction(' function SteamwrapGetConnectedUniverse: string', @DScriptSteamwrapGetConnectedUniverse);
  ScriptUnit.CreateFunction(' function SteamwrapGetServerRealTime: integer', @DScriptSteamwrapGetServerRealTime);
  ScriptUnit.CreateFunction(' function SteamwrapGetIPCountry: string', @DScriptSteamwrapGetIPCountry);
  ScriptUnit.CreateFunction(' function SteamwrapGetImageSize(image: integer; var width, height: integer): boolean', @DScriptSteamwrapGetImageSize);
  ScriptUnit.CreateFunction(' function SteamwrapGetImageRGBA(image: integer; var dest: pointer; destbuffersize: integer): boolean', @DScriptSteamwrapGetImageRGBA);
  ScriptUnit.CreateFunction(' function SteamwrapGetCurrentBatteryPower: integer', @DScriptSteamwrapGetCurrentBatteryPower);
  ScriptUnit.CreateFunction(' function SteamwrapGetAppID: integer', @DScriptSteamwrapGetAppID);
  ScriptUnit.CreateFunction('procedure SteamwrapSetOverlayNotificationPosition(notificationposition: integer)', @DScriptSteamwrapSetOverlayNotificationPosition);
  ScriptUnit.CreateFunction(' function SteamwrapIsAPICallCompleted(const steamapicall: pointer; var failed: boolean): boolean', @DScriptSteamwrapIsAPICallCompleted);
  ScriptUnit.CreateFunction(' function SteamwrapGetAPICallFailureReason(const steamapicall: pointer): integer', @DScriptSteamwrapGetAPICallFailureReason);
  ScriptUnit.CreateFunction(' function SteamwrapGetAPICallResult(const steamapicall: pointer; var callback: pointer; ccallback, callbackexpected: integer; var failed: boolean): boolean', @DScriptSteamwrapGetAPICallResult);
  ScriptUnit.CreateFunction(' function SteamwrapGetIPCCallCount: integer', @DScriptSteamwrapGetIPCCallCount);
  ScriptUnit.CreateFunction('procedure SteamwrapSetWarningMessageHook(fn: pointer)', @DScriptSteamwrapSetWarningMessageHook);
  ScriptUnit.CreateFunction(' function SteamwrapIsOverlayEnabled: boolean', @DScriptSteamwrapIsOverlayEnabled);
  ScriptUnit.CreateFunction(' function SteamwrapOverlayNeedsPresent: boolean', @DScriptSteamwrapOverlayNeedsPresent);
  ScriptUnit.CreateFunction(' function SteamwrapShowGamepadTextInput(inputmode, lineinputmode: integer; description: string; charmax: integer; existingtext: string): boolean', @DScriptSteamwrapShowGamepadTextInput);
  ScriptUnit.CreateFunction(' function SteamwrapGetEnteredGamepadTextLength: integer', @DScriptSteamwrapGetEnteredGamepadTextLength);
  ScriptUnit.CreateFunction(' function SteamwrapGetEnteredGamepadTextInput(text: string; ctext: integer): boolean', @DScriptSteamwrapGetEnteredGamepadTextInput);
  ScriptUnit.CreateFunction(' function SteamwrapGetSteamUILanguage: string', @DScriptSteamwrapGetSteamUILanguage);
  ScriptUnit.CreateFunction(' function SteamwrapIsSteamRunningInVR: boolean', @DScriptSteamwrapIsSteamRunningInVR);
  ScriptUnit.CreateFunction(' function SteamwrapGetSteamUser: integer', @DScriptSteamwrapGetSteamUser);
  ScriptUnit.CreateFunction(' function SteamwrapIsLoggedOn: boolean', @DScriptSteamwrapIsLoggedOn);
  ScriptUnit.CreateFunction('procedure SteamwrapGetSteamIDAcc(var accountid, accountinstance, accounttype, universe: integer)', @DScriptSteamwrapGetSteamIDAcc);
  ScriptUnit.CreateFunction('procedure SteamwrapGetSteamID(var steamid: pointer)', @DScriptSteamwrapGetSteamID);
  ScriptUnit.CreateFunction(' function SteamwrapGetAccountIDFromSteamID(const steamid: pointer): integer', @DScriptSteamwrapGetAccountIDFromSteamID);
  ScriptUnit.CreateFunction(' function SteamwrapGetAccountInstanceFromSteamID(const steamid: pointer): integer', @DScriptSteamwrapGetAccountInstanceFromSteamID);
  ScriptUnit.CreateFunction(' function SteamwrapGetAccountTypeFromSteamID(const steamid: pointer): integer', @DScriptSteamwrapGetAccountTypeFromSteamID);
  ScriptUnit.CreateFunction(' function SteamwrapGetUniverseFromSteamID(const steamid: pointer): integer', @DScriptSteamwrapGetUniverseFromSteamID);
  ScriptUnit.CreateFunction(' function SteamwrapInitiateGameConnection(var authblob: pointer; maxauthblob: integer; const steamidgameserver: pointer; ipserver, portserver: integer; secure: boolean): integer', @DScriptSteamwrapInitiateGameConnection);
  ScriptUnit.CreateFunction('procedure SteamwrapTerminateGameConnection(ipserver, portserver: integer)', @DScriptSteamwrapTerminateGameConnection);
  ScriptUnit.CreateFunction('procedure SteamwrapTrackAppUsageEvent(const gameid: pointer; appusageevent: integer; extrainfo: string)', @DScriptSteamwrapTrackAppUsageEvent);
  ScriptUnit.CreateFunction(' function SteamwrapGetUserDataFolder(var buffer: string; cbuffer: integer): boolean', @DScriptSteamwrapGetUserDataFolder);
  ScriptUnit.CreateFunction('procedure SteamwrapStartVoiceRecording', @DScriptSteamwrapStartVoiceRecording);
  ScriptUnit.CreateFunction('procedure SteamwrapStopVoiceRecording', @DScriptSteamwrapStopVoiceRecording);
  ScriptUnit.CreateFunction(' function SteamwrapGetAvailableVoice(var compressed, cuncompressed: integer; uncompressedvoicedesiredsamplerate: integer): integer', @DScriptSteamwrapGetAvailableVoice);
  ScriptUnit.CreateFunction(' function SteamwrapGetVoice(wantcomp: boolean; var dstbuf: pointer; cdstbufsiz: integer; var bwrt: integer; wantuncomp: boolean; var uncompdstbuf: pointer; cuncompdstbufsiz: integer; var nuncompbwrt: integer; uncompvcedessmprat: integer): integer', @DScriptSteamwrapGetVoice);
  ScriptUnit.CreateFunction(' function SteamwrapDecompressVoice(const compressed: pointer; ccompressed: integer; var destbuffer: pointer; destbuffersize: integer; var byteswritten: integer; desiredsamplerate: integer): integer', @DScriptSteamwrapDecompressVoice);
  ScriptUnit.CreateFunction(' function SteamwrapGetVoiceOptimalSampleRate: integer', @DScriptSteamwrapGetVoiceOptimalSampleRate);
  ScriptUnit.CreateFunction(' function SteamwrapGetAuthSessionTicket(var ticket: pointer; maxticket: integer; var cticket: integer): integer', @DScriptSteamwrapGetAuthSessionTicket);
  ScriptUnit.CreateFunction(' function SteamwrapBeginAuthSession(const authticket: pointer; cauthticket: integer; const steamid: pointer): integer', @DScriptSteamwrapBeginAuthSession);
  ScriptUnit.CreateFunction('procedure SteamwrapEndAuthSession(const steamid: pointer)', @DScriptSteamwrapEndAuthSession);
  ScriptUnit.CreateFunction('procedure SteamwrapCancelAuthTicket(authticket: integer)', @DScriptSteamwrapCancelAuthTicket);
  ScriptUnit.CreateFunction(' function SteamwrapUserHasLicenseForApp(const steamid: pointer; appid: integer): integer', @DScriptSteamwrapUserHasLicenseForApp);
  ScriptUnit.CreateFunction(' function SteamwrapIsBehindNAT: boolean', @DScriptSteamwrapIsBehindNAT);
  ScriptUnit.CreateFunction('procedure SteamwrapAdvertiseGame(steamidgameserver: pointer; ipserver: integer; portserver: integer)', @DScriptSteamwrapAdvertiseGame);
  ScriptUnit.CreateFunction('procedure SteamwrapRequestEncryptedAppTicket(var datatoinclude: pointer; cdatatoinclude: integer; var steamapicall: pointer)', @DScriptSteamwrapRequestEncryptedAppTicket);
  ScriptUnit.CreateFunction(' function SteamwrapGetEncryptedAppTicket(var ticket: pointer; maxticket: integer; var cticket: integer): boolean', @DScriptSteamwrapGetEncryptedAppTicket);
  ScriptUnit.CreateFunction(' function SteamwrapGetGameBadgeLevel(series: integer; foil: boolean): integer', @DScriptSteamwrapGetGameBadgeLevel);
  ScriptUnit.CreateFunction(' function SteamwrapGetPlayerSteamLevel: integer', @DScriptSteamwrapGetPlayerSteamLevel);
  ScriptUnit.CreateFunction(' function SteamwrapRequestCurrentStats: boolean', @DScriptSteamwrapRequestCurrentStats);
  ScriptUnit.CreateFunction(' function SteamwrapGetStatInt32(name: string; var data: integer): boolean', @DScriptSteamwrapGetStatInt32);
  ScriptUnit.CreateFunction(' function SteamwrapGetStatFloat(name: string; var data: float): boolean', @DScriptSteamwrapGetStatFloat);
  ScriptUnit.CreateFunction(' function SteamwrapSetStatInt32(name: string; data: integer): boolean', @DScriptSteamwrapSetStatInt32);
  ScriptUnit.CreateFunction(' function SteamwrapSetStatFloat(name: string; data: float): boolean', @DScriptSteamwrapSetStatFloat);
  ScriptUnit.CreateFunction(' function SteamwrapUpdateAvgRateStat(name: string; countthissession, sessionlength: float): boolean', @DScriptSteamwrapUpdateAvgRateStat);
  ScriptUnit.CreateFunction(' function SteamwrapGetAchievement(name: string; var achieved: boolean): boolean', @DScriptSteamwrapGetAchievement);
  ScriptUnit.CreateFunction(' function SteamwrapSetAchievement(name: string): boolean', @DScriptSteamwrapSetAchievement);
  ScriptUnit.CreateFunction(' function SteamwrapClearAchievement(name: string): boolean', @DScriptSteamwrapClearAchievement);
  ScriptUnit.CreateFunction(' function SteamwrapGetAchievementAndUnlockTime(name: string; var achieved: boolean; var unlocktime: integer): boolean', @DScriptSteamwrapGetAchievementAndUnlockTime);
  ScriptUnit.CreateFunction(' function SteamwrapStoreStats: boolean', @DScriptSteamwrapStoreStats);
  ScriptUnit.CreateFunction(' function SteamwrapGetAchievementIcon(name: string): integer', @DScriptSteamwrapGetAchievementIcon);
  ScriptUnit.CreateFunction(' function SteamwrapGetAchievementDisplayAttribute(name, key: string): string', @DScriptSteamwrapGetAchievementDisplayAttribute);
  ScriptUnit.CreateFunction(' function SteamwrapIndicateAchievementProgress(name: string; curprogress, maxprogress: integer): boolean', @DScriptSteamwrapIndicateAchievementProgress);
  ScriptUnit.CreateFunction(' function SteamwrapGetNumAchievements: integer', @DScriptSteamwrapGetNumAchievements);
  ScriptUnit.CreateFunction(' function SteamwrapGetAchievementName(achievement: integer): string', @DScriptSteamwrapGetAchievementName);
  ScriptUnit.CreateFunction('procedure SteamwrapRequestUserStats(const steamiduser: pointer; var steamapicall: pointer)', @DScriptSteamwrapRequestUserStats);
  ScriptUnit.CreateFunction(' function SteamwrapGetUserStatInt32(const steamiduser: pointer; name: string; var data: integer): boolean', @DScriptSteamwrapGetUserStatInt32);
  ScriptUnit.CreateFunction(' function SteamwrapGetUserStatFloat(const steamiduser: pointer; name: string; var data: float): boolean', @DScriptSteamwrapGetUserStatFloat);
  ScriptUnit.CreateFunction(' function SteamwrapGetUserAchievement(const steamiduser: pointer; name: string; var achieved: boolean): boolean', @DScriptSteamwrapGetUserAchievement);
  ScriptUnit.CreateFunction(' function SteamwrapGetUserAchievementAndUnlockTime(const steamiduser: pointer; name: string; var achieved: boolean; var unlocktime: integer): boolean', @DScriptSteamwrapGetUserAchievementAndUnlockTime);
  ScriptUnit.CreateFunction(' function SteamwrapResetAllStats(achievementstoo: boolean): boolean', @DScriptSteamwrapResetAllStats);
  ScriptUnit.CreateFunction('procedure SteamwrapFindOrCreateLeaderboard(leaderboardname: string; leaderboardsortmethod: integer; leaderboarddisplaytype: integer; var steamapicall: pointer)', @DScriptSteamwrapFindOrCreateLeaderboard);
  ScriptUnit.CreateFunction('procedure SteamwrapFindLeaderboard(leaderboardname: string; var steamapicall: pointer)', @DScriptSteamwrapFindLeaderboard);
  ScriptUnit.CreateFunction(' function SteamwrapGetLeaderboardName(const steamleaderboard: pointer): string', @DScriptSteamwrapGetLeaderboardName);
  ScriptUnit.CreateFunction(' function SteamwrapGetLeaderboardEntryCount(const steamleaderboard: pointer): integer', @DScriptSteamwrapGetLeaderboardEntryCount);
  ScriptUnit.CreateFunction(' function SteamwrapGetLeaderboardSortMethod(const steamleaderboard: pointer): integer', @DScriptSteamwrapGetLeaderboardSortMethod);
  ScriptUnit.CreateFunction(' function SteamwrapGetLeaderboardDisplayType(const steamleaderboard: pointer): integer', @DScriptSteamwrapGetLeaderboardDisplayType);
  ScriptUnit.CreateFunction('procedure SteamwrapDownloadLeaderboardEntries(const steamleaderboard: pointer; leaderboarddatarequest, rangestart, rangeend: integer; var steamapicall: pointer)', @DScriptSteamwrapDownloadLeaderboardEntries);
  ScriptUnit.CreateFunction('procedure SteamwrapDownloadLeaderboardEntriesForUsers(const steamleaderboard: pointer; var users: pointer; cusers: integer; var steamapicall: pointer)', @DScriptSteamwrapDownloadLeaderboardEntriesForUsers);
  ScriptUnit.CreateFunction(' function SteamwrapGetDownloadedLeaderboardEntry(const steamleaderboardentries: pointer; index: integer; var leaderboardentry: pointer; var details: integer; detailsmax: integer): boolean', @DScriptSteamwrapGetDownloadedLeaderboardEntry);
  ScriptUnit.CreateFunction('procedure SteamwrapUploadLeaderboardScore(const steamleaderboard: pointer; leaderboarduploadscoremethod: integer; score: integer; var scoredetails: integer; scoredetailscount: integer; var steamapicall: pointer)', @DScriptSteamwrapUploadLeaderboardScore);
  ScriptUnit.CreateFunction('procedure SteamwrapAttachLeaderboardUGC(const steamleaderboard: pointer; const ugc: pointer; var steamapicall: pointer)', @DScriptSteamwrapAttachLeaderboardUGC);
  ScriptUnit.CreateFunction('procedure SteamwrapGetNumberOfCurrentPlayers(var steamapicall: pointer)', @DScriptSteamwrapGetNumberOfCurrentPlayers);
  ScriptUnit.CreateFunction('procedure SteamwrapRequestGlobalAchievementPercentages(var steamapicall: pointer)', @DScriptSteamwrapRequestGlobalAchievementPercentages);
  ScriptUnit.CreateFunction(' function SteamwrapGetMostAchievedAchievementInfo(var name: string; namebuflen: integer; var percent: float; var achieved: boolean): integer', @DScriptSteamwrapGetMostAchievedAchievementInfo);
  ScriptUnit.CreateFunction(' function SteamwrapGetAchievementAchievedPercent(name: string; var percent: float): boolean', @DScriptSteamwrapGetAchievementAchievedPercent);
  ScriptUnit.CreateFunction('procedure SteamwrapRequestGlobalStats(historydays: integer; var steamapicall: pointer)', @DScriptSteamwrapRequestGlobalStats);
  ScriptUnit.CreateFunction(' function SteamwrapGetGlobalStatInt64(statname: string; var data: pointer): boolean', @DScriptSteamwrapGetGlobalStatInt64);
  ScriptUnit.CreateFunction(' function SteamwrapGetGlobalStatDouble(statname: string; var data: pointer): boolean', @DScriptSteamwrapGetGlobalStatDouble);
  ScriptUnit.CreateFunction(' function SteamwrapGetGlobalStatHistoryInt64(statname: string; var data: pointer; cdata: integer): integer', @DScriptSteamwrapGetGlobalStatHistoryInt64);
  ScriptUnit.CreateFunction(' function SteamwrapGetGlobalStatHistoryDouble(statname: string; var data: pointer; cdata: integer): integer', @DScriptSteamwrapGetGlobalStatHistoryDouble);
  ScriptUnit.CreateFunction(' function SteamwrapFriendsGetPersonaName: string', @DScriptSteamwrapFriendsGetPersonaName);
  ScriptUnit.CreateFunction(' function SteamwrapFriendsSetPersonaName(var name: string): integer', @DScriptSteamwrapFriendsSetPersonaName);
  ScriptUnit.CreateFunction(' function SteamwrapFriendsGetPersonaState: integer', @DScriptSteamwrapFriendsGetPersonaState);
  ScriptUnit.CreateFunction(' function SteamwrapFriendsGetFriendCount(friendflags: integer): integer', @DScriptSteamwrapFriendsGetFriendCount);
  ScriptUnit.CreateFunction('procedure SteamwrapFriendsGetFriendByIndex(friendindex, friendflags: integer; var steamid: pointer)', @DScriptSteamwrapFriendsGetFriendByIndex);
  ScriptUnit.CreateFunction(' function SteamwrapFriendsGetFriendRelationship(const friendid: pointer): integer', @DScriptSteamwrapFriendsGetFriendRelationship);
  ScriptUnit.CreateFunction(' function SteamwrapFriendsGetFriendPersonaState(const friendid: pointer): integer', @DScriptSteamwrapFriendsGetFriendPersonaState);
  ScriptUnit.CreateFunction(' function SteamwrapFriendsGetFriendPersonaName(const friendid: pointer): string', @DScriptSteamwrapFriendsGetFriendPersonaName);
  ScriptUnit.CreateFunction(' function SteamwrapFriendsGetFriendGamePlayed(const friendid: pointer; var friendgameinfo: pointer): boolean', @DScriptSteamwrapFriendsGetFriendGamePlayed);
  ScriptUnit.CreateFunction(' function SteamwrapFriendsGetFriendPersonaNameHistory(const friendid: pointer; personanamenum: integer): string', @DScriptSteamwrapFriendsGetFriendPersonaNameHistory);
  ScriptUnit.CreateFunction(' function SteamwrapFriendsGetPlayerNickname(const playerid: pointer): string', @DScriptSteamwrapFriendsGetPlayerNickname);
  ScriptUnit.CreateFunction(' function SteamwrapFriendsHasFriend(const friendid: pointer; friendflags: integer): boolean', @DScriptSteamwrapFriendsHasFriend);
  ScriptUnit.CreateFunction(' function SteamwrapIsSubscribed: boolean', @DScriptSteamwrapIsSubscribed);
  ScriptUnit.CreateFunction(' function SteamwrapIsLowViolence: boolean', @DScriptSteamwrapIsLowViolence);
  ScriptUnit.CreateFunction(' function SteamwrapIsCybercafe: boolean', @DScriptSteamwrapIsCybercafe);
  ScriptUnit.CreateFunction(' function SteamwrapIsVACBanned: boolean', @DScriptSteamwrapIsVACBanned);
  ScriptUnit.CreateFunction(' function SteamwrapGetCurrentGameLanguage: string', @DScriptSteamwrapGetCurrentGameLanguage);
  ScriptUnit.CreateFunction(' function SteamwrapGetAvailableGameLanguages: string', @DScriptSteamwrapGetAvailableGameLanguages);
  ScriptUnit.CreateFunction(' function SteamwrapIsSubscribedApp(appid: integer): boolean', @DScriptSteamwrapIsSubscribedApp);
  ScriptUnit.CreateFunction(' function SteamwrapIsDlcInstalled(appid: integer): boolean', @DScriptSteamwrapIsDlcInstalled);
  ScriptUnit.CreateFunction(' function SteamwrapGetEarliestPurchaseUnixTime(appid: integer): integer', @DScriptSteamwrapGetEarliestPurchaseUnixTime);
  ScriptUnit.CreateFunction(' function SteamwrapIsSubscribedFromFreeWeekend: boolean', @DScriptSteamwrapIsSubscribedFromFreeWeekend);
  ScriptUnit.CreateFunction(' function SteamwrapGetDLCCount: integer', @DScriptSteamwrapGetDLCCount);
  ScriptUnit.CreateFunction(' function SteamwrapGetDLCDataByIndex(idlc: integer; var appid: integer; var isavailable: boolean; var name: string; namepbuffersize: integer): boolean', @DScriptSteamwrapGetDLCDataByIndex);
  ScriptUnit.CreateFunction('procedure SteamwrapInstallDLC(appid: integer)', @DScriptSteamwrapInstallDLC);
  ScriptUnit.CreateFunction('procedure SteamwrapUninstallDLC(appid: integer)', @DScriptSteamwrapUninstallDLC);
  ScriptUnit.CreateFunction('procedure SteamwrapRequestAppProofOfPurchaseKey(appid: integer)', @DScriptSteamwrapRequestAppProofOfPurchaseKey);
  ScriptUnit.CreateFunction(' function SteamwrapGetCurrentBetaName(var name: string; namepbuffersize: integer): boolean', @DScriptSteamwrapGetCurrentBetaName);
  ScriptUnit.CreateFunction(' function SteamwrapMarkContentCorrupt(ismissingfilesonly: boolean): boolean', @DScriptSteamwrapMarkContentCorrupt);
  ScriptUnit.CreateFunction(' function SteamwrapGetInstalledDepots(appid: integer; var depots: integer; maxdepots: integer): integer', @DScriptSteamwrapGetInstalledDepots);
  ScriptUnit.CreateFunction(' function SteamwrapGetAppInstallDir(appid: integer; var folder: string; folderpbuffersize: integer): integer', @DScriptSteamwrapGetAppInstallDir);
  ScriptUnit.CreateFunction(' function SteamwrapIsAppInstalled(appid: integer): boolean', @DScriptSteamwrapIsAppInstalled);
  ScriptUnit.CreateFunction('procedure SteamwrapGetAppOwner(var steamid: pointer)', @DScriptSteamwrapGetAppOwner);
  ScriptUnit.CreateFunction(' function SteamwrapGetLaunchQueryParam(var key: string): string', @DScriptSteamwrapGetLaunchQueryParam);
  ScriptUnit.CreateFunction(' function SteamwrapAppListGetNumInstalledApps: integer', @DScriptSteamwrapAppListGetNumInstalledApps);
  ScriptUnit.CreateFunction(' function SteamwrapAppListGetInstalledApps(var appid: integer; unmaxappids: integer): integer', @DScriptSteamwrapAppListGetInstalledApps);
  ScriptUnit.CreateFunction(' function SteamwrapAppListGetAppName(nappid: integer; var name: string; namemax: integer): integer', @DScriptSteamwrapAppListGetAppName);
  ScriptUnit.CreateFunction(' function SteamwrapAppListGetAppInstallDir(nappid: integer; var directory: string; namemax: integer): integer', @DScriptSteamwrapAppListGetAppInstallDir);
  ScriptUnit.CreateFunction(' function SteamwrapAppListGetAppBuildId(nappid: integer): integer', @DScriptSteamwrapAppListGetAppBuildId);
  ScriptUnit.CreateFunction(' function SteamIsWorkshopPrepared: boolean', @DScriptSteamIsWorkshopPrepared);
  ScriptUnit.CreateFunction(' function SteamIsWorkshopDownloading: boolean', @DScriptSteamIsWorkshopDownloading);
  ScriptUnit.CreateFunction(' function SteamIsWorkshopUploading: boolean', @DScriptSteamIsWorkshopUploading);
  ScriptUnit.CreateFunction(' function SteamPrepareWorkshop(const loading, autoupdate: boolean): boolean', @DScriptSteamPrepareWorkshop);
  ScriptUnit.CreateFunction(' function SteamLoadWorkshopItems: integer', @DScriptSteamLoadWorkshopItems);
  ScriptUnit.CreateFunction('procedure SteamWorkshopCallback(const smhnd: integer; const onrequestugcdetails, oncreateitem, onsubmititemupdate, ongetitemupdateprogress, onworkshopautoupdate: string)', @DScriptSteamWorkshopCallback);
  ScriptUnit.CreateFunction(' function SteamSyncWorkshopItems(const parser: integer): integer', @DScriptSteamSyncWorkshopItems);
  ScriptUnit.CreateFunction(' function SteamGetWorkshopAutoupdate: boolean', @DScriptSteamGetWorkshopAutoupdate);
  ScriptUnit.CreateFunction('procedure SteamSetWorkshopAutoupdate(const val: boolean)', @DScriptSteamSetWorkshopAutoupdate);
  ScriptUnit.CreateFunction(' function SteamGetWorkshopNumsloaded: integer', @DScriptSteamGetWorkshopNumsloaded);
  ScriptUnit.CreateFunction(' function SteamGetWorkshopNumsubscribed: integer', @DScriptSteamGetWorkshopNumsubscribed);
  ScriptUnit.CreateFunction(' function SteamGetWorkshopCreate: integer', @DScriptSteamGetWorkshopCreate);
  ScriptUnit.CreateFunction(' function SteamGetWorkshopUpload: integer', @DScriptSteamGetWorkshopUpload);
  ScriptUnit.CreateFunction(' function SteamGetWorkshopHandle: integer', @DScriptSteamGetWorkshopHandle);
  ScriptUnit.CreateFunction(' function SteamGetWorkshopUpdStatus: integer', @DScriptSteamGetWorkshopUpdStatus);
  ScriptUnit.CreateFunction(' function SteamGetWorkshopUpdBytesDone: integer', @DScriptSteamGetWorkshopUpdBytesDone);
  ScriptUnit.CreateFunction(' function SteamGetWorkshopUpdBytesTotal: integer', @DScriptSteamGetWorkshopUpdBytesTotal);
  Result := True;
end;
{ @end $6F42E0 }

{ @routine $6F896C DScriptSteamAPPLoad }
function DScriptSteamAPPLoad(libname: AnsiString): Boolean; stdcall;
begin
  Result := SteamAppLoad(PChar(libname));
end;
{ @end $6F896C }

{ @routine $6F89BC DScriptSteamAPPUnload }
procedure DScriptSteamAPPUnload; stdcall;
begin
  SteamAppUnload;
end;
{ @end $6F89BC }

{ @routine $6F89C4 DScriptIsSteamAPPLoaded }
function DScriptIsSteamAPPLoaded: Boolean; stdcall;
begin
  Result := IsSteamAppLoaded;
end;
{ @end $6F89C4 }

{ @routine $6F89CC DScriptSteamAPPInit }
function DScriptSteamAPPInit: Integer; stdcall;
begin
  Result := SteamAppInit;
end;
{ @end $6F89CC }

{ @routine $6F89D4 DScriptSteamAPPTriggerAchievements }
function DScriptSteamAPPTriggerAchievements(const list: AnsiString; const delimiter, quote: Char): Integer; stdcall;
begin
  Result := SteamAppTriggerAchievements(list, delimiter, quote);
end;
{ @end $6F89D4 }

{ @routine $6F89EC DScriptSteamAPPClearAchievements }
function DScriptSteamAPPClearAchievements(const list: AnsiString; const delimiter, quote: Char): Integer; stdcall;
begin
  Result := SteamAppClearAchievements(list, delimiter, quote);
end;
{ @end $6F89EC }

{ @routine $6F8A04 DScriptSteamwrapInit }
function DScriptSteamwrapInit(libname: AnsiString): Boolean; stdcall;
begin
  SteamInitialized := False;
  FreeSteamCallbacksManager;
  Result := (IsSteamwrapLoaded or InitSteamWrap(libname)) and Assigned(System_InitWrapper) and System_InitWrapper();
  if Result then
  begin
    SteamInitialized := True;
    GetOrCreateSteamCallbacksManager(nil);
  end;
end;
{ @end $6F8A04 }

{ @routine $6F8A94 DScriptSteamwrapInitSafe }
function DScriptSteamwrapInitSafe(libname: AnsiString; var error: Integer): Boolean; stdcall;
begin
  try
    error := 1;
    Result := False;
    SteamInitialized := False;
    FreeSteamCallbacksManager;
    error := 2;
    if not IsSteamwrapLoaded and not InitSteamWrap(libname) then Exit;
    error := 3;
    if not Assigned(System_InitWrapper) then Exit;
    error := 4;
    if not System_InitWrapper() then Exit;
    error := 5;
    GetOrCreateSteamCallbacksManager(nil);
    SteamInitialized := True;
    error := 0;
    Result := True;
  except
    Result := False;
  end;
end;
{ @end $6F8A94 }

{ @routine $6F8B88 DScriptSteamwrapFree }
procedure DScriptSteamwrapFree; stdcall;
begin
  SteamInitialized := False;
  FreeSteamCallbacksManager;
  if Assigned(System_ShutdownWrapper) then System_ShutdownWrapper();
  FreeSteamWrap;
end;
{ @end $6F8B88 }

{ @routine $6F8BB0 DScriptSteamwrapIsLoaded }
function DScriptSteamwrapIsLoaded: Boolean; stdcall;
begin
  Result := IsSteamwrapLoaded;
end;
{ @end $6F8BB0 }

{ @routine $6F8BB8 DScriptSteamwrapIsSteamRunning }
function DScriptSteamwrapIsSteamRunning: Boolean; stdcall;
begin
  if Assigned(System_IsSteamRunning) then Result := SteamInitialized else Result := False;
end;
{ @end $6F8BB8 }

{ @routine $6F8BCC DScriptSteamwrapInitCallbacksManager }
function DScriptSteamwrapInitCallbacksManager: Boolean; stdcall;
begin
  GetOrCreateSteamCallbacksManager(nil);
  Result := Assigned(gSteamCallbacksManager);
end;
{ @end $6F8BCC }

{ @routine $6F8BE0 DScriptSteamwrapRestartAppIfNecessary }
function DScriptSteamwrapRestartAppIfNecessary(ownappid: Integer): Boolean; stdcall;
begin
  if Assigned(System_RestartAppIfNecessary) then
    Result := System_RestartAppIfNecessary(ownappid)
  else
    Result := False;
end;
{ @end $6F8BE0 }

{ @routine $6F8C04 DScriptSteamwrapWriteMiniDump }
procedure DScriptSteamwrapWriteMiniDump(structuredexceptioncode: Integer; var exceptioninfo: Pointer; buildid: Integer); stdcall;
begin
  if Assigned(System_WriteMiniDump) then
    System_WriteMiniDump(structuredexceptioncode, exceptioninfo, buildid);
end;
{ @end $6F8C04 }

{ @routine $6F8C30 DScriptSteamwrapSetMiniDumpComment }
procedure DScriptSteamwrapSetMiniDumpComment(const msg: AnsiString); stdcall;
begin
  if Assigned(System_SetMiniDumpComment) then
    System_SetMiniDumpComment({$IFDEF LINUX}@msg[1]{$ELSE}PChar(msg){$ENDIF});
end;
{ @end $6F8C30 }

{ @routine $6F8C54 DScriptSteamwrapWarningMessageHookToLog }
procedure DScriptSteamwrapWarningMessageHookToLog(val: Boolean); stdcall;
begin
  if not Assigned(SteamUtils_SetWarningMessageHook) then
    if val then SteamUtils_SetWarningMessageHook(@SteamWarningMessageHookToLog)
    else SteamUtils_SetWarningMessageHook(nil);
end;
{ @end $6F8C54 }

{ @routine $6F8C88 DScriptSteamwrapSubscribeCallbacks }
procedure DScriptSteamwrapSubscribeCallbacks(enabled: Boolean); stdcall;
begin
  if IsSteamwrapLoaded and Assigned(gSteamCallbacksManager) then
    if enabled then
      gSteamCallbacksManager.SetCadencer(gProject.FCadencer)
    else
      gSteamCallbacksManager.SetCadencer(nil);
end;
{ @end $6F8C88 }

{ @routine $6F8CCC DScriptSteamwrapProgressCallbacks }
procedure DScriptSteamwrapProgressCallbacks; stdcall;
begin
  if IsSteamwrapLoaded and Assigned(gSteamCallbacksManager) then
    gSteamCallbacksManager.UpdateCallbacks;
end;
{ @end $6F8CCC }

{ @routine $6F8CEC DScriptSteamwrapSetupCallbacks }
procedure DScriptSteamwrapSetupCallbacks(index: Integer; const addr: Pointer); stdcall;
begin
  if IsSteamwrapLoaded and Assigned(gSteamCallbacksManager) then
    gSteamCallbacksManager.SetupCallbacks(index, addr);
end;
{ @end $6F8CEC }

{ @routine $6F8D18 DScriptSteamwrapSetCallbacksAddr }
procedure DScriptSteamwrapSetCallbacksAddr(index, addr: Integer); stdcall;
begin
  if IsSteamwrapLoaded and Assigned(gSteamCallbacksManager) then
    gSteamCallbacksManager.SetupCallbacks(index, addr);
end;
{ @end $6F8D18 }

{ @routine $6F8D44 DScriptSteamwrapSetCallbacksFunc }
function DScriptSteamwrapSetCallbacksFunc(index: Integer; const func: AnsiString): Boolean; stdcall;
begin
  if IsSteamwrapLoaded and Assigned(gSteamCallbacksManager) then
    Result := gSteamCallbacksManager.SetupCallbacks(index, func)
  else
    Result := False;
end;
{ @end $6F8D44 }

{ @routine $6F8D74 DScriptSteamwrapGetCallbacksAddr }
function DScriptSteamwrapGetCallbacksAddr(index: Integer): Integer; stdcall;
begin
  if IsSteamwrapLoaded and Assigned(gSteamCallbacksManager) then
    Result := gSteamCallbacksManager.GetCallbacksAddr(index)
  else
    Result := 0;
end;
{ @end $6F8D74 }

{ @routine $6F8DA0 DScriptSteamwrapGetCallbacksPtr }
function DScriptSteamwrapGetCallbacksPtr(index: Integer): Pointer; stdcall;
begin
  if IsSteamwrapLoaded and Assigned(gSteamCallbacksManager) then
    Result := gSteamCallbacksManager.GetCallbacksPtr(index)
  else
    Result := nil;
end;
{ @end $6F8DA0 }

{ @routine $6F8DCC DScriptSteamwrapClearCallbacks }
procedure DScriptSteamwrapClearCallbacks; stdcall;
begin
  if IsSteamwrapLoaded and Assigned(gSteamCallbacksManager) then
    gSteamCallbacksManager.ClearCallbacks;
end;
{ @end $6F8DCC }

{ @routine $6F8DEC DScriptSteamwrapGetProgressCallbacks }
function DScriptSteamwrapGetProgressCallbacks: AnsiString; stdcall;
begin
  if IsSteamwrapLoaded and Assigned(gSteamCallbacksManager) then
    Result := gSteamCallbacksManager.GetProgFunc
  else
    Result := '';
end;
{ @end $6F8DEC }

{ @routine $6F8E20 DScriptSteamwrapSetProgressCallbacks }
procedure DScriptSteamwrapSetProgressCallbacks(const val: AnsiString); stdcall;
begin
  if IsSteamwrapLoaded and Assigned(gSteamCallbacksManager) then
    gSteamCallbacksManager.SetProgFunc(val);
end;
{ @end $6F8E20 }

{ @routine $6F8E48 DScriptSteamwrapGetSecondsSinceAppActive }
function DScriptSteamwrapGetSecondsSinceAppActive: Integer; stdcall;
begin
  if Assigned(SteamUtils_GetSecondsSinceAppActive) then
    Result := SteamUtils_GetSecondsSinceAppActive()
  else
    Result := 0;
end;
{ @end $6F8E48 }

{ @routine $6F8E60 DScriptSteamwrapGetSecondsSinceComputerActive }
function DScriptSteamwrapGetSecondsSinceComputerActive: Integer; stdcall;
begin
  if Assigned(SteamUtils_GetSecondsSinceComputerActive) then
    Result := SteamUtils_GetSecondsSinceComputerActive()
  else
    Result := 0;
end;
{ @end $6F8E60 }

{ @routine $6F8F84 DScriptSteamwrapGetConnectedUniverse }
// @nested $6F8E78 UniverseToString
function DScriptSteamwrapGetConnectedUniverse: AnsiString; stdcall;
  function UniverseToString(Value: TUniverse): AnsiString; // @addr $6F8E78
  begin
    case Value of
      k_EUniverseInvalid: Result := 'UniverseInvalid';
      k_EUniversePublic: Result := 'UniversePublic';
      k_EUniverseBeta: Result := 'UniverseBeta';
      k_EUniverseInternal: Result := 'UniverseInternal';
      k_EUniverseDev: Result := 'UniverseDev';
      k_EUniverseMax: Result := 'UniverseM';
    end;
  end;
begin
  if Assigned(SteamUtils_GetConnectedUniverse) then Result := UniverseToString(SteamUtils_GetConnectedUniverse())
  else Result := UniverseToString(k_EUniverseInvalid);
end;
{ @end $6F8F84 }

{ @routine $6F8FB8 DScriptSteamwrapGetServerRealTime }
function DScriptSteamwrapGetServerRealTime: Integer; stdcall;
begin
  if Assigned(SteamUtils_GetServerRealTime) then
    Result := SteamUtils_GetServerRealTime()
  else
    Result := 0;
end;
{ @end $6F8FB8 }

{ @routine $6F8FD0 DScriptSteamwrapGetIPCountry }
function DScriptSteamwrapGetIPCountry: AnsiString; stdcall;
begin
  if Assigned(SteamUtils_GetIPCountry) then
    Result := SteamUtils_GetIPCountry()
  else
    Result := '';
end;
{ @end $6F8FD0 }

{ @routine $6F9004 DScriptSteamwrapGetImageSize }
function DScriptSteamwrapGetImageSize(image: Integer; var width, height: Integer): Boolean; stdcall;
begin
  if Assigned(SteamUtils_GetImageSize) then
    Result := SteamUtils_GetImageSize(image, @width, @height)
  else
    Result := False;
end;
{ @end $6F9004 }

{ @routine $6F9034 DScriptSteamwrapGetImageRGBA }
function DScriptSteamwrapGetImageRGBA(image: Integer; var dest: Pointer; destbuffersize: Integer): Boolean; stdcall;
begin
  if Assigned(SteamUtils_GetImageRGBA) then
    Result := SteamUtils_GetImageRGBA(image, dest, destbuffersize)
  else
    Result := False;
end;
{ @end $6F9034 }

{ @routine $6F9064 DScriptSteamwrapGetCurrentBatteryPower }
function DScriptSteamwrapGetCurrentBatteryPower: Integer; stdcall;
begin
  if Assigned(SteamUtils_GetCurrentBatteryPower) then
    Result := SteamUtils_GetCurrentBatteryPower
  else
    Result := 0;
end;
{ @end $6F9064 }

{ @routine $6F9080 DScriptSteamwrapGetAppID }
function DScriptSteamwrapGetAppID: Integer; stdcall;
begin
  if Assigned(SteamUtils_GetAppID) then
    Result := SteamUtils_GetAppID()
  else
    Result := 0;
end;
{ @end $6F9080 }

{ @routine $6F9098 DScriptSteamwrapSetOverlayNotificationPosition }
procedure DScriptSteamwrapSetOverlayNotificationPosition(notificationposition: Integer); stdcall;
begin
  if Assigned(SteamUtils_SetOverlayNotificationPosition) then
    SteamUtils_SetOverlayNotificationPosition(TNotificationPosition(notificationposition));
end;
{ @end $6F9098 }

{ @routine $6F90B8 DScriptSteamwrapIsAPICallCompleted }
function DScriptSteamwrapIsAPICallCompleted(const steamapicall: Pointer; var failed: Boolean): Boolean; stdcall;
begin
  if Assigned(SteamUtils_IsAPICallCompleted) then
    Result := SteamUtils_IsAPICallCompleted(PInt64(steamapicall)^, failed)
  else
    Result := False;
end;
{ @end $6F90B8 }

{ @routine $6F90E8 DScriptSteamwrapGetAPICallFailureReason }
function DScriptSteamwrapGetAPICallFailureReason(const steamapicall: Pointer): Integer; stdcall;
begin
  if Assigned(SteamUtils_GetAPICallFailureReason) then
    Result := Ord(SteamUtils_GetAPICallFailureReason(PInt64(steamapicall)^))
  else
    Result := 0;
end;
{ @end $6F90E8 }

{ @routine $6F9114 DScriptSteamwrapGetAPICallResult }
function DScriptSteamwrapGetAPICallResult(const steamapicall: Pointer; var callback: Pointer; ccallback, callbackexpected: Integer; var failed: Boolean): Boolean; stdcall;
begin
  if Assigned(SteamUtils_GetAPICallResult) then
    Result := SteamUtils_GetAPICallResult(PInt64(steamapicall)^, callback, ccallback, callbackexpected, @failed)
  else
    Result := False;
end;
{ @end $6F9114 }

{ @routine $6F9150 DScriptSteamwrapGetIPCCallCount }
function DScriptSteamwrapGetIPCCallCount: Integer; stdcall;
begin
  if Assigned(SteamUtils_GetIPCCallCount) then
    Result := SteamUtils_GetIPCCallCount()
  else
    Result := 0;
end;
{ @end $6F9150 }

{ @routine $6F9168 DScriptSteamwrapSetWarningMessageHook }
procedure DScriptSteamwrapSetWarningMessageHook(fn: Pointer); stdcall;
begin
  if Assigned(SteamUtils_SetWarningMessageHook) then
    SteamUtils_SetWarningMessageHook(fn);
end;
{ @end $6F9168 }

{ @routine $6F9188 DScriptSteamwrapIsOverlayEnabled }
function DScriptSteamwrapIsOverlayEnabled: Boolean; stdcall;
begin
  if Assigned(SteamUtils_IsOverlayEnabled) then
    Result := SteamUtils_IsOverlayEnabled()
  else
    Result := False;
end;
{ @end $6F9188 }

{ @routine $6F91A0 DScriptSteamwrapOverlayNeedsPresent }
function DScriptSteamwrapOverlayNeedsPresent: Boolean; stdcall;
begin
  if Assigned(SteamUtils_OverlayNeedsPresent) then
    Result := SteamUtils_OverlayNeedsPresent()
  else
    Result := False;
end;
{ @end $6F91A0 }

{ @routine $6F91B8 DScriptSteamwrapShowGamepadTextInput }
function DScriptSteamwrapShowGamepadTextInput(inputmode, lineinputmode: Integer; description: AnsiString; charmax: Integer; existingtext: AnsiString): Boolean; stdcall;
begin
  if Assigned(SteamUtils_ShowGamepadTextInput) then
    Result := SteamUtils_ShowGamepadTextInput(TGamepadTextInputMode(inputmode), TGamepadTextInputLineMode(lineinputmode), @description[1], charmax, @existingtext[1])
  else
    Result := False;
end;
{ @end $6F91B8 }

{ @routine $6F9240 DScriptSteamwrapGetEnteredGamepadTextLength }
function DScriptSteamwrapGetEnteredGamepadTextLength: Integer; stdcall;
begin
  if Assigned(SteamUtils_GetEnteredGamepadTextLength) then
    Result := SteamUtils_GetEnteredGamepadTextLength()
  else
    Result := 0;
end;
{ @end $6F9240 }

{ @routine $6F9258 DScriptSteamwrapGetEnteredGamepadTextInput }
function DScriptSteamwrapGetEnteredGamepadTextInput(text: AnsiString; ctext: Integer): Boolean; stdcall;
begin
  if Assigned(SteamUtils_GetEnteredGamepadTextInput) then
    Result := SteamUtils_GetEnteredGamepadTextInput(@text[1], ctext)
  else
    Result := False;
end;
{ @end $6F9258 }

{ @routine $6F92C0 DScriptSteamwrapGetSteamUILanguage }
function DScriptSteamwrapGetSteamUILanguage: AnsiString; stdcall;
begin
  if Assigned(SteamUtils_GetSteamUILanguage) then
    Result := SteamUtils_GetSteamUILanguage()
  else
    Result := '';
end;
{ @end $6F92C0 }

{ @routine $6F92F4 DScriptSteamwrapIsSteamRunningInVR }
function DScriptSteamwrapIsSteamRunningInVR: Boolean; stdcall;
begin
  if Assigned(SteamUtils_IsSteamRunningInVR) then
    Result := SteamUtils_IsSteamRunningInVR()
  else
    Result := False;
end;
{ @end $6F92F4 }

{ @routine $6F930C DScriptSteamwrapGetSteamUser }
function DScriptSteamwrapGetSteamUser: Integer; stdcall;
begin
  if Assigned(SteamUser_GetSteamUser) then
    Result := SteamUser_GetSteamUser()
  else
    Result := 0;
end;
{ @end $6F930C }

{ @routine $6F9324 DScriptSteamwrapIsLoggedOn }
function DScriptSteamwrapIsLoggedOn: Boolean; stdcall;
begin
  if Assigned(SteamUser_IsLoggedOn) then
    Result := SteamUser_IsLoggedOn()
  else
    Result := False;
end;
{ @end $6F9324 }

{ @routine $6F933C DScriptSteamwrapGetSteamIDAcc }
procedure DScriptSteamwrapGetSteamIDAcc(var accountid, accountinstance, accounttype, universe: Integer); stdcall;
var
  Value: TSteamID;
begin
  if Assigned(SteamUser_GetSteamID) then
  begin
    Value := SteamUser_GetSteamID();
    accountid := SteamwrapGetAccountID(Value);
    accountinstance := SteamwrapGetAccountInstance(Value);
    accounttype := Ord(SteamwrapGetAccountType(Value));
    universe := Ord(SteamwrapGetUniverse(Value));
  end
  else
  begin
    accountid := 0;
    accountinstance := 0;
    accounttype := 0;
    universe := 0;
  end;
end;
{ @end $6F933C }

{ @routine $6F93B8 DScriptSteamwrapGetSteamID }
procedure DScriptSteamwrapGetSteamID(var steamid: Pointer); stdcall;
begin
  if Assigned(SteamUser_GetSteamID) then
  begin
    if steamid = nil then
      GetMem(steamid, SizeOf(TSteamID));
    PSteamID(steamid)^ := SteamUser_GetSteamID();
  end;
end;
{ @end $6F93B8 }

{ @routine $6F9400 DScriptSteamwrapGetAccountIDFromSteamID }
function DScriptSteamwrapGetAccountIDFromSteamID(const steamid: Pointer): Integer; stdcall;
begin
  if steamid <> nil then Result := SteamwrapGetAccountID(PSteamID(steamid)^) else Result := 0;
end;
{ @end $6F9400 }

{ @routine $6F9418 DScriptSteamwrapGetAccountInstanceFromSteamID }
function DScriptSteamwrapGetAccountInstanceFromSteamID(const steamid: Pointer): Integer; stdcall;
begin
  if steamid <> nil then Result := SteamwrapGetAccountInstance(PSteamID(steamid)^) else Result := 0;
end;
{ @end $6F9418 }

{ @routine $6F9430 DScriptSteamwrapGetAccountTypeFromSteamID }
function DScriptSteamwrapGetAccountTypeFromSteamID(const steamid: Pointer): Integer; stdcall;
begin
  if steamid <> nil then Result := Ord(SteamwrapGetAccountType(PSteamID(steamid)^)) else Result := 0;
end;
{ @end $6F9430 }

{ @routine $6F9450 DScriptSteamwrapGetUniverseFromSteamID }
function DScriptSteamwrapGetUniverseFromSteamID(const steamid: Pointer): Integer; stdcall;
begin
  if steamid <> nil then Result := Ord(SteamwrapGetUniverse(PSteamID(steamid)^)) else Result := 0;
end;
{ @end $6F9450 }

{ @routine $6F9470 DScriptSteamwrapInitiateGameConnection }
function DScriptSteamwrapInitiateGameConnection(var authblob: Pointer; maxauthblob: Integer; const steamidgameserver: Pointer; ipserver, portserver: Integer; secure: Boolean): Integer; stdcall;
begin
  if Assigned(SteamUser_InitiateGameConnection) then
    Result := SteamUser_InitiateGameConnection(authblob, maxauthblob, PInt64(steamidgameserver)^, ipserver, portserver, secure)
  else
    Result := 0;
end;
{ @end $6F9470 }

{ @routine $6F94B0 DScriptSteamwrapTerminateGameConnection }
procedure DScriptSteamwrapTerminateGameConnection(ipserver, portserver: Integer); stdcall;
begin
  if Assigned(SteamUser_TerminateGameConnection) then
    SteamUser_TerminateGameConnection(ipserver, portserver);
end;
{ @end $6F94B0 }

{ @routine $6F94D8 DScriptSteamwrapTrackAppUsageEvent }
procedure DScriptSteamwrapTrackAppUsageEvent(const gameid: Pointer; appusageevent: Integer; extrainfo: AnsiString); stdcall;
begin
  if Assigned(SteamUser_TrackAppUsageEvent) then
    SteamUser_TrackAppUsageEvent(PInt64(gameid)^, appusageevent, @extrainfo[1]);
end;
{ @end $6F94D8 }

{ @routine $6F9540 DScriptSteamwrapGetUserDataFolder }
function DScriptSteamwrapGetUserDataFolder(var buffer: AnsiString; cbuffer: Integer): Boolean; stdcall;
begin
  if Assigned(SteamUser_GetUserDataFolder) then
  begin
    SetLength(buffer, cbuffer);
    Result := SteamUser_GetUserDataFolder(@buffer[1], cbuffer);
  end
  else
    Result := False;
end;
{ @end $6F9540 }

{ @routine $6F9580 DScriptSteamwrapStartVoiceRecording }
procedure DScriptSteamwrapStartVoiceRecording; stdcall;
begin
  if Assigned(SteamUser_StartVoiceRecording) then
    SteamUser_StartVoiceRecording();
end;
{ @end $6F9580 }

{ @routine $6F9594 DScriptSteamwrapStopVoiceRecording }
procedure DScriptSteamwrapStopVoiceRecording; stdcall;
begin
  if Assigned(SteamUser_StopVoiceRecording) then
    SteamUser_StopVoiceRecording();
end;
{ @end $6F9594 }

{ @routine $6F95A8 DScriptSteamwrapGetAvailableVoice }
function DScriptSteamwrapGetAvailableVoice(var compressed, cuncompressed: Integer; uncompressedvoicedesiredsamplerate: Integer): Integer; stdcall;
begin
  if Assigned(SteamUser_GetAvailableVoice) then
    Result := Ord(SteamUser_GetAvailableVoice(@compressed, @cuncompressed, uncompressedvoicedesiredsamplerate))
  else
    Result := 0;
end;
{ @end $6F95A8 }

{ @routine $6F95D8 DScriptSteamwrapGetVoice }
function DScriptSteamwrapGetVoice(wantcomp: Boolean; var dstbuf: Pointer; cdstbufsiz: Integer; var bwrt: Integer; wantuncomp: Boolean; var uncompdstbuf: Pointer; cuncompdstbufsiz: Integer; var nuncompbwrt: Integer; uncompvcedessmprat: Integer): Integer; stdcall;
begin
  if Assigned(SteamUser_GetVoice) then
    Result := Ord(SteamUser_GetVoice(wantcomp, dstbuf, cdstbufsiz, @bwrt, wantuncomp, uncompdstbuf, cuncompdstbufsiz, @nuncompbwrt, uncompvcedessmprat))
  else
    Result := 0;
end;
{ @end $6F95D8 }

{ @routine $6F9624 DScriptSteamwrapDecompressVoice }
function DScriptSteamwrapDecompressVoice(const compressed: Pointer; ccompressed: Integer; var destbuffer: Pointer; destbuffersize: Integer; var byteswritten: Integer; desiredsamplerate: Integer): Integer; stdcall;
begin
  if Assigned(SteamUser_DecompressVoice) then
    Result := Ord(SteamUser_DecompressVoice(compressed, ccompressed, destbuffer, destbuffersize, @byteswritten, desiredsamplerate))
  else
    Result := 0;
end;
{ @end $6F9624 }

{ @routine $6F9664 DScriptSteamwrapGetVoiceOptimalSampleRate }
function DScriptSteamwrapGetVoiceOptimalSampleRate: Integer; stdcall;
begin
  if Assigned(SteamUser_GetVoiceOptimalSampleRate) then
    Result := SteamUser_GetVoiceOptimalSampleRate()
  else
    Result := 0;
end;
{ @end $6F9664 }

{ @routine $6F967C DScriptSteamwrapGetAuthSessionTicket }
function DScriptSteamwrapGetAuthSessionTicket(var ticket: Pointer; maxticket: Integer; var cticket: Integer): Integer; stdcall;
begin
  if Assigned(SteamUser_GetAuthSessionTicket) then
    Result := SteamUser_GetAuthSessionTicket(ticket, maxticket, @cticket)
  else
    Result := 0;
end;
{ @end $6F967C }

{ @routine $6F96AC DScriptSteamwrapBeginAuthSession }
function DScriptSteamwrapBeginAuthSession(const authticket: Pointer; cauthticket: Integer; const steamid: Pointer): Integer; stdcall;
begin
  if Assigned(SteamUser_BeginAuthSession) then
    Result := Ord(SteamUser_BeginAuthSession(authticket, cauthticket, PInt64(steamid)^))
  else
    Result := 0;
end;
{ @end $6F96AC }

{ @routine $6F96E0 DScriptSteamwrapEndAuthSession }
procedure DScriptSteamwrapEndAuthSession(const steamid: Pointer); stdcall;
begin
  if Assigned(SteamUser_EndAuthSession) then
    SteamUser_EndAuthSession(PInt64(steamid)^);
end;
{ @end $6F96E0 }

{ @routine $6F9708 DScriptSteamwrapCancelAuthTicket }
procedure DScriptSteamwrapCancelAuthTicket(authticket: Integer); stdcall;
begin
  if Assigned(SteamUser_CancelAuthTicket) then
    SteamUser_CancelAuthTicket(authticket);
end;
{ @end $6F9708 }

{ @routine $6F9728 DScriptSteamwrapUserHasLicenseForApp }
function DScriptSteamwrapUserHasLicenseForApp(const steamid: Pointer; appid: Integer): Integer; stdcall;
begin
  if Assigned(SteamUser_UserHasLicenseForApp) then
    Result := Ord(SteamUser_UserHasLicenseForApp(PInt64(steamid)^, appid))
  else
    Result := 0;
end;
{ @end $6F9728 }

{ @routine $6F9758 DScriptSteamwrapIsBehindNAT }
function DScriptSteamwrapIsBehindNAT: Boolean; stdcall;
begin
  if Assigned(SteamUser_IsBehindNAT) then
    Result := SteamUser_IsBehindNAT()
  else
    Result := False;
end;
{ @end $6F9758 }

{ @routine $6F9770 DScriptSteamwrapAdvertiseGame }
procedure DScriptSteamwrapAdvertiseGame(steamidgameserver: Pointer; ipserver: Integer; portserver: Integer); stdcall;
begin
  if Assigned(SteamUser_AdvertiseGame) then
    SteamUser_AdvertiseGame(PInt64(steamidgameserver)^, ipserver, portserver);
end;
{ @end $6F9770 }

{ @routine $6F97A0 DScriptSteamwrapRequestEncryptedAppTicket }
procedure DScriptSteamwrapRequestEncryptedAppTicket(var datatoinclude: Pointer; cdatatoinclude: Integer; var steamapicall: Pointer); stdcall;
begin
  if Assigned(SteamUser_RequestEncryptedAppTicket) then
    begin
      if steamapicall = nil then
        GetMem(steamapicall, 8);
      PInt64(steamapicall)^ := SteamUser_RequestEncryptedAppTicket(datatoinclude, cdatatoinclude);
    end;
end;
{ @end $6F97A0 }

{ @routine $6F97E4 DScriptSteamwrapGetEncryptedAppTicket }
function DScriptSteamwrapGetEncryptedAppTicket(var ticket: Pointer; maxticket: Integer; var cticket: Integer): Boolean; stdcall;
begin
  if Assigned(SteamUser_GetEncryptedAppTicket) then
    Result := SteamUser_GetEncryptedAppTicket(ticket, maxticket, @cticket)
  else
    Result := False;
end;
{ @end $6F97E4 }

{ @routine $6F9814 DScriptSteamwrapGetGameBadgeLevel }
function DScriptSteamwrapGetGameBadgeLevel(series: Integer; foil: Boolean): Integer; stdcall;
begin
  if Assigned(SteamUser_GetGameBadgeLevel) then
    Result := SteamUser_GetGameBadgeLevel(series, foil)
  else
    Result := 0;
end;
{ @end $6F9814 }

{ @routine $6F9840 DScriptSteamwrapGetPlayerSteamLevel }
function DScriptSteamwrapGetPlayerSteamLevel: Integer; stdcall;
begin
  if Assigned(SteamUser_GetPlayerSteamLevel) then
    Result := SteamUser_GetPlayerSteamLevel()
  else
    Result := 0;
end;
{ @end $6F9840 }

{ @routine $6F9858 DScriptSteamwrapRequestCurrentStats }
function DScriptSteamwrapRequestCurrentStats: Boolean; stdcall;
begin
  if Assigned(SteamUserStats_RequestCurrentStats) then
    Result := SteamUserStats_RequestCurrentStats()
  else
    Result := False;
end;
{ @end $6F9858 }

{ @routine $6F9870 DScriptSteamwrapGetStatInt32 }
function DScriptSteamwrapGetStatInt32(name: AnsiString; var data: Integer): Boolean; stdcall;
begin
  if Assigned(SteamUserStats_GetStatInt32) then
    Result := SteamUserStats_GetStatInt32(@name[1], data)
  else
    Result := False;
end;
{ @end $6F9870 }

{ @routine $6F98D8 DScriptSteamwrapGetStatFloat }
function DScriptSteamwrapGetStatFloat(name: AnsiString; var data: Single): Boolean; stdcall;
begin
  if Assigned(SteamUserStats_GetStatFloat) then
    Result := SteamUserStats_GetStatFloat(@name[1], data)
  else
    Result := False;
end;
{ @end $6F98D8 }

{ @routine $6F9940 DScriptSteamwrapSetStatInt32 }
function DScriptSteamwrapSetStatInt32(name: AnsiString; data: Integer): Boolean; stdcall;
begin
  if Assigned(SteamUserStats_SetStatInt32) then Result := SteamUserStats_SetStatInt32(@name[1], data)
  else Result := False;
end;
{ @end $6F9940 }

{ @routine $6F99A8 DScriptSteamwrapSetStatFloat }
function DScriptSteamwrapSetStatFloat(name: AnsiString; data: Single): Boolean; stdcall;
begin
  if Assigned(SteamUserStats_SetStatFloat) then Result := SteamUserStats_SetStatFloat(@name[1], data)
  else Result := False;
end;
{ @end $6F99A8 }

{ @routine $6F9A10 DScriptSteamwrapUpdateAvgRateStat }
function DScriptSteamwrapUpdateAvgRateStat(name: AnsiString; countthissession, sessionlength: Single): Boolean; stdcall;
begin
  if Assigned(SteamUserStats_UpdateAvgRateStat) then Result := SteamUserStats_UpdateAvgRateStat(@name[1], countthissession, sessionlength)
  else Result := False;
end;
{ @end $6F9A10 }

{ @routine $6F9A80 DScriptSteamwrapGetAchievement }
function DScriptSteamwrapGetAchievement(name: AnsiString; var achieved: Boolean): Boolean; stdcall;
begin
  if Assigned(SteamUserStats_GetAchievement) then
    Result := SteamUserStats_GetAchievement(@name[1], achieved)
  else
    Result := False;
end;
{ @end $6F9A80 }

{ @routine $6F9AE8 DScriptSteamwrapSetAchievement }
function DScriptSteamwrapSetAchievement(name: AnsiString): Boolean; stdcall;
begin
  if Assigned(SteamUserStats_SetAchievement) then
    Result := SteamUserStats_SetAchievement(@name[1])
  else
    Result := False;
end;
{ @end $6F9AE8 }

{ @routine $6F9B4C DScriptSteamwrapClearAchievement }
function DScriptSteamwrapClearAchievement(name: AnsiString): Boolean; stdcall;
begin
  if Assigned(SteamUserStats_ClearAchievement) then
    Result := SteamUserStats_ClearAchievement(@name[1])
  else
    Result := False;
end;
{ @end $6F9B4C }

{ @routine $6F9BB0 DScriptSteamwrapGetAchievementAndUnlockTime }
function DScriptSteamwrapGetAchievementAndUnlockTime(name: AnsiString; var achieved: Boolean; var unlocktime: Integer): Boolean; stdcall;
begin
  if Assigned(SteamUserStats_GetAchievementAndUnlockTime) then
    Result := SteamUserStats_GetAchievementAndUnlockTime(@name[1], achieved, unlocktime)
  else
    Result := False;
end;
{ @end $6F9BB0 }

{ @routine $6F9C1C DScriptSteamwrapStoreStats }
function DScriptSteamwrapStoreStats: Boolean; stdcall;
begin
  if Assigned(SteamUserStats_StoreStats) then
    Result := SteamUserStats_StoreStats()
  else
    Result := False;
end;
{ @end $6F9C1C }

{ @routine $6F9C34 DScriptSteamwrapGetAchievementIcon }
function DScriptSteamwrapGetAchievementIcon(name: AnsiString): Integer; stdcall;
begin
  if Assigned(SteamUserStats_GetAchievementIcon) then
    Result := SteamUserStats_GetAchievementIcon(@name[1])
  else
    Result := 0;
end;
{ @end $6F9C34 }

{ @routine $6F9C98 DScriptSteamwrapGetAchievementDisplayAttribute }
function DScriptSteamwrapGetAchievementDisplayAttribute(name, key: AnsiString): AnsiString; stdcall;
begin
  if Assigned(SteamUserStats_GetAchievementDisplayAttribute) then
    Result := SteamUserStats_GetAchievementDisplayAttribute(@name[1], @key[1])
  else
    Result := '';
end;
{ @end $6F9C98 }

{ @routine $6F9D20 DScriptSteamwrapIndicateAchievementProgress }
function DScriptSteamwrapIndicateAchievementProgress(name: AnsiString; curprogress, maxprogress: Integer): Boolean; stdcall;
begin
  if Assigned(SteamUserStats_IndicateAchievementProgress) then
    Result := SteamUserStats_IndicateAchievementProgress(@name[1], curprogress, maxprogress)
  else
    Result := False;
end;
{ @end $6F9D20 }

{ @routine $6F9D8C DScriptSteamwrapGetNumAchievements }
function DScriptSteamwrapGetNumAchievements: Integer; stdcall;
begin
  if Assigned(SteamUserStats_GetNumAchievements) then
    Result := SteamUserStats_GetNumAchievements()
  else
    Result := 0;
end;
{ @end $6F9D8C }

{ @routine $6F9DA4 DScriptSteamwrapGetAchievementName }
function DScriptSteamwrapGetAchievementName(achievement: Integer): AnsiString; stdcall;
begin
  if Assigned(SteamUserStats_GetAchievementName) then
    Result := SteamUserStats_GetAchievementName(achievement)
  else
    Result := '';
end;
{ @end $6F9DA4 }

{ @routine $6F9DDC DScriptSteamwrapRequestUserStats }
procedure DScriptSteamwrapRequestUserStats(const steamiduser: Pointer; var steamapicall: Pointer); stdcall;
begin
  if Assigned(SteamUserStats_RequestUserStats) then
  begin
    if steamiduser = nil then Exit;
    if steamapicall = nil then GetMem(steamapicall, SizeOf(Int64));
    PInt64(steamapicall)^ := SteamUserStats_RequestUserStats(PInt64(steamiduser)^);
  end;
end;
{ @end $6F9DDC }

{ @routine $6F9E24 DScriptSteamwrapGetUserStatInt32 }
function DScriptSteamwrapGetUserStatInt32(const steamiduser: Pointer; name: AnsiString; var data: Integer): Boolean; stdcall;
begin
  if Assigned(SteamUserStats_GetUserStatInt32) then
  begin
    if steamiduser = nil then
    begin
      Result := False;
      Exit;
    end;
    Result := SteamUserStats_GetUserStatInt32(PInt64(steamiduser)^, @name[1], @data);
  end
  else Result := False;
end;
{ @end $6F9E24 }

{ @routine $6F9E9C DScriptSteamwrapGetUserStatFloat }
function DScriptSteamwrapGetUserStatFloat(const steamiduser: Pointer; name: AnsiString; var data: Single): Boolean; stdcall;
begin
  if Assigned(SteamUserStats_GetUserStatFloat) then
  begin
    if steamiduser = nil then
    begin
      Result := False;
      Exit;
    end;
    Result := SteamUserStats_GetUserStatFloat(PInt64(steamiduser)^, @name[1], @data);
  end
  else Result := False;
end;
{ @end $6F9E9C }

{ @routine $6F9F14 DScriptSteamwrapGetUserAchievement }
function DScriptSteamwrapGetUserAchievement(const steamiduser: Pointer; name: AnsiString; var achieved: Boolean): Boolean; stdcall;
begin
  if Assigned(SteamUserStats_GetUserAchievement) then
  begin
    if steamiduser = nil then
    begin
      Result := False;
      Exit;
    end;
    Result := SteamUserStats_GetUserAchievement(PInt64(steamiduser)^, @name[1], @achieved);
  end
  else Result := False;
end;
{ @end $6F9F14 }

{ @routine $6F9F8C DScriptSteamwrapGetUserAchievementAndUnlockTime }
function DScriptSteamwrapGetUserAchievementAndUnlockTime(const steamiduser: Pointer; name: AnsiString; var achieved: Boolean; var unlocktime: Integer): Boolean; stdcall;
begin
  if Assigned(SteamUserStats_GetUserAchievementAndUnlockTime) then
  begin
    if steamiduser = nil then
    begin
      Result := False;
      Exit;
    end;
    Result := SteamUserStats_GetUserAchievementAndUnlockTime(PInt64(steamiduser)^, @name[1], @achieved, @unlocktime);
  end
  else Result := False;
end;
{ @end $6F9F8C }

{ @routine $6FA008 DScriptSteamwrapResetAllStats }
function DScriptSteamwrapResetAllStats(achievementstoo: Boolean): Boolean; stdcall;
begin
  if Assigned(SteamUserStats_ResetAllStats) then
    Result := SteamUserStats_ResetAllStats(achievementstoo)
  else
    Result := False;
end;
{ @end $6FA008 }

{ @routine $6FA02C DScriptSteamwrapFindOrCreateLeaderboard }
procedure DScriptSteamwrapFindOrCreateLeaderboard(leaderboardname: AnsiString; leaderboardsortmethod: Integer; leaderboarddisplaytype: Integer; var steamapicall: Pointer); stdcall;
begin
  if Assigned(SteamUserStats_FindOrCreateLeaderboard) then
    begin
      if steamapicall = nil then
        GetMem(steamapicall, 8);
      PInt64(steamapicall)^ := SteamUserStats_FindOrCreateLeaderboard(@leaderboardname[1],
        TLeaderboardSortMethod(leaderboardsortmethod), TLeaderboardDisplayType(leaderboarddisplaytype));
    end;
end;
{ @end $6FA02C }

{ @routine $6FA0AC DScriptSteamwrapFindLeaderboard }
procedure DScriptSteamwrapFindLeaderboard(leaderboardname: AnsiString; var steamapicall: Pointer); stdcall;
begin
  if Assigned(SteamUserStats_FindLeaderboard) then
    begin
      if steamapicall = nil then
        GetMem(steamapicall, 8);
      PInt64(steamapicall)^ := SteamUserStats_FindLeaderboard(@leaderboardname[1]);
    end;
end;
{ @end $6FA0AC }

{ @routine $6FA120 DScriptSteamwrapGetLeaderboardName }
function DScriptSteamwrapGetLeaderboardName(const steamleaderboard: Pointer): AnsiString; stdcall;
begin
  if Assigned(SteamUserStats_GetLeaderboardName) then
  begin
    if steamleaderboard = nil then
    begin
      Result := '';
      Exit;
    end;
    Result := SteamUserStats_GetLeaderboardName(PInt64(steamleaderboard)^);
  end
  else Result := '';
end;
{ @end $6FA120 }

{ @routine $6FA16C DScriptSteamwrapGetLeaderboardEntryCount }
function DScriptSteamwrapGetLeaderboardEntryCount(const steamleaderboard: Pointer): Integer; stdcall;
begin
  if Assigned(SteamUserStats_GetLeaderboardEntryCount) then
  begin
    if steamleaderboard = nil then
    begin
      Result := 0;
      Exit;
    end;
    Result := SteamUserStats_GetLeaderboardEntryCount(PInt64(steamleaderboard)^);
  end
  else Result := 0;
end;
{ @end $6FA16C }

{ @routine $6FA1A0 DScriptSteamwrapGetLeaderboardSortMethod }
function DScriptSteamwrapGetLeaderboardSortMethod(const steamleaderboard: Pointer): Integer; stdcall;
begin
  if Assigned(SteamUserStats_GetLeaderboardSortMethod) then
  begin
    if steamleaderboard = nil then
    begin
      Result := 0;
      Exit;
    end;
    Result := Ord(SteamUserStats_GetLeaderboardSortMethod(PInt64(steamleaderboard)^));
  end
  else Result := 0;
end;
{ @end $6FA1A0 }

{ @routine $6FA1D8 DScriptSteamwrapGetLeaderboardDisplayType }
function DScriptSteamwrapGetLeaderboardDisplayType(const steamleaderboard: Pointer): Integer; stdcall;
begin
  if Assigned(SteamUserStats_GetLeaderboardDisplayType) then
  begin
    if steamleaderboard = nil then
    begin
      Result := 0;
      Exit;
    end;
    Result := Ord(SteamUserStats_GetLeaderboardDisplayType(PInt64(steamleaderboard)^));
  end
  else Result := 0;
end;
{ @end $6FA1D8 }

{ @routine $6FA210 DScriptSteamwrapDownloadLeaderboardEntries }
procedure DScriptSteamwrapDownloadLeaderboardEntries(const steamleaderboard: Pointer; leaderboarddatarequest, rangestart, rangeend: Integer; var steamapicall: Pointer); stdcall;
begin
  if Assigned(SteamUserStats_DownloadLeaderboardEntries) then
  begin
    if steamleaderboard = nil then Exit;
    if steamapicall = nil then GetMem(steamapicall, SizeOf(Int64));
    PInt64(steamapicall)^ := SteamUserStats_DownloadLeaderboardEntries(PInt64(steamleaderboard)^, TLeaderboardDataRequest(leaderboarddatarequest), rangestart, rangeend);
  end;
end;
{ @end $6FA210 }

{ @routine $6FA264 DScriptSteamwrapDownloadLeaderboardEntriesForUsers }
procedure DScriptSteamwrapDownloadLeaderboardEntriesForUsers(const steamleaderboard: Pointer; var users: Pointer; cusers: Integer; var steamapicall: Pointer); stdcall;
begin
  if Assigned(SteamUserStats_DownloadLeaderboardEntriesForUsers) then
  begin
    if steamleaderboard = nil then Exit;
    if steamapicall = nil then GetMem(steamapicall, SizeOf(Int64));
    PInt64(steamapicall)^ := SteamUserStats_DownloadLeaderboardEntriesForUsers(PInt64(steamleaderboard)^, PSteamID(users)^, cusers);
  end;
end;
{ @end $6FA264 }

{ @routine $6FA2B8 DScriptSteamwrapGetDownloadedLeaderboardEntry }
function DScriptSteamwrapGetDownloadedLeaderboardEntry(const steamleaderboardentries: Pointer; index: Integer; var leaderboardentry: Pointer; var details: Integer; detailsmax: Integer): Boolean; stdcall;
begin
  if Assigned(SteamUserStats_GetDownloadedLeaderboardEntry) then
  begin
    if steamleaderboardentries = nil then
    begin
      Result := False;
      Exit;
    end;
    if leaderboardentry = nil then GetMem(leaderboardentry, 32);
    Result := SteamUserStats_GetDownloadedLeaderboardEntry(PInt64(steamleaderboardentries)^, index,
      leaderboardentry^, @details, detailsmax);
  end
  else Result := False;
end;
{ @end $6FA2B8 }

{ @routine $6FA310 DScriptSteamwrapUploadLeaderboardScore }
procedure DScriptSteamwrapUploadLeaderboardScore(const steamleaderboard: Pointer; leaderboarduploadscoremethod: Integer; score: Integer; var scoredetails: Integer; scoredetailscount: Integer; var steamapicall: Pointer); stdcall;
begin
  if Assigned(SteamUserStats_UploadLeaderboardScore) then
  begin
    if steamleaderboard = nil then Exit;
    if steamapicall = nil then GetMem(steamapicall, SizeOf(Int64));
    PInt64(steamapicall)^ := SteamUserStats_UploadLeaderboardScore(PInt64(steamleaderboard)^, TLeaderboardUploadScoreMethod(leaderboarduploadscoremethod), score, @scoredetails, scoredetailscount);
  end;
end;
{ @end $6FA310 }

{ @routine $6FA368 DScriptSteamwrapAttachLeaderboardUGC }
procedure DScriptSteamwrapAttachLeaderboardUGC(const steamleaderboard: Pointer; const ugc: Pointer; var steamapicall: Pointer); stdcall;
begin
  if Assigned(SteamUserStats_AttachLeaderboardUGC) then
  begin
    if steamleaderboard = nil then Exit;
    if ugc = nil then Exit;
    if steamapicall = nil then GetMem(steamapicall, SizeOf(Int64));
    PInt64(steamapicall)^ := SteamUserStats_AttachLeaderboardUGC(PInt64(steamleaderboard)^, PInt64(ugc)^);
  end;
end;
{ @end $6FA368 }

{ @routine $6FA3C0 DScriptSteamwrapGetNumberOfCurrentPlayers }
procedure DScriptSteamwrapGetNumberOfCurrentPlayers(var steamapicall: Pointer); stdcall;
begin
  if Assigned(SteamUserStats_GetNumberOfCurrentPlayers) then
    begin
      if steamapicall = nil then
        GetMem(steamapicall, 8);
      PInt64(steamapicall)^ := SteamUserStats_GetNumberOfCurrentPlayers;
    end;
end;
{ @end $6FA3C0 }

{ @routine $6FA3F8 DScriptSteamwrapRequestGlobalAchievementPercentages }
procedure DScriptSteamwrapRequestGlobalAchievementPercentages(var steamapicall: Pointer); stdcall;
begin
  if Assigned(SteamUserStats_RequestGlobalAchievementPercentages) then
    begin
      if steamapicall = nil then
        GetMem(steamapicall, 8);
      PInt64(steamapicall)^ := SteamUserStats_RequestGlobalAchievementPercentages;
    end;
end;
{ @end $6FA3F8 }

{ @routine $6FA430 DScriptSteamwrapGetMostAchievedAchievementInfo }
function DScriptSteamwrapGetMostAchievedAchievementInfo(var name: AnsiString; namebuflen: Integer; var percent: Single; var achieved: Boolean): Integer; stdcall;
begin
  if Assigned(SteamUserStats_GetMostAchievedAchievementInfo) then
  begin
    SetLength(name, namebuflen);
    Result := SteamUserStats_GetMostAchievedAchievementInfo(@name[1], namebuflen, @percent, @achieved);
  end
  else
    Result := 0;
end;
{ @end $6FA430 }

{ @routine $6FA478 DScriptSteamwrapGetAchievementAchievedPercent }
function DScriptSteamwrapGetAchievementAchievedPercent(name: AnsiString; var percent: Single): Boolean; stdcall;
begin
  if Assigned(SteamUserStats_GetAchievementAchievedPercent) then
    Result := SteamUserStats_GetAchievementAchievedPercent(@name[1], percent)
  else
    Result := False;
end;
{ @end $6FA478 }

{ @routine $6FA4E0 DScriptSteamwrapRequestGlobalStats }
procedure DScriptSteamwrapRequestGlobalStats(historydays: Integer; var steamapicall: Pointer); stdcall;
begin
  if Assigned(SteamUserStats_RequestGlobalStats) then
    begin
      if steamapicall = nil then
        GetMem(steamapicall, 8);
      PInt64(steamapicall)^ := SteamUserStats_RequestGlobalStats(historydays);
    end;
end;
{ @end $6FA4E0 }

{ @routine $6FA51C DScriptSteamwrapGetGlobalStatInt64 }
function DScriptSteamwrapGetGlobalStatInt64(statname: AnsiString; var data: Pointer): Boolean; stdcall;
begin
  if Assigned(SteamUserStats_GetGlobalStatInt64) then
    begin
      if data = nil then
        GetMem(data, 8);
      Result := SteamUserStats_GetGlobalStatInt64(@statname[1], PInt64(data)^);
    end
  else
    Result := False;
end;
{ @end $6FA51C }

{ @routine $6FA598 DScriptSteamwrapGetGlobalStatDouble }
function DScriptSteamwrapGetGlobalStatDouble(statname: AnsiString; var data: Pointer): Boolean; stdcall;
begin
  if Assigned(SteamUserStats_GetGlobalStatDouble) then
    begin
      if data = nil then
        GetMem(data, 8);
      Result := SteamUserStats_GetGlobalStatDouble(@statname[1], PDouble(data)^);
    end
  else
    Result := False;
end;
{ @end $6FA598 }

{ @routine $6FA614 DScriptSteamwrapGetGlobalStatHistoryInt64 }
function DScriptSteamwrapGetGlobalStatHistoryInt64(statname: AnsiString; var data: Pointer; cdata: Integer): Integer; stdcall;
begin
  if Assigned(SteamUserStats_GetGlobalStatHistoryInt64) then
    begin
      if data = nil then
        GetMem(data, 8);
      Result := SteamUserStats_GetGlobalStatHistoryInt64(@statname[1], PInt64(data)^, cdata);
    end
  else
    Result := 0;
end;
{ @end $6FA614 }

{ @routine $6FA694 DScriptSteamwrapGetGlobalStatHistoryDouble }
function DScriptSteamwrapGetGlobalStatHistoryDouble(statname: AnsiString; var data: Pointer; cdata: Integer): Integer; stdcall;
begin
  if Assigned(SteamUserStats_GetGlobalStatHistoryDouble) then
    begin
      if data = nil then
        GetMem(data, 8);
      Result := SteamUserStats_GetGlobalStatHistoryDouble(@statname[1], PDouble(data)^, cdata);
    end
  else
    Result := 0;
end;
{ @end $6FA694 }

{ @routine $6FA714 DScriptSteamwrapFriendsGetPersonaName }
function DScriptSteamwrapFriendsGetPersonaName: AnsiString; stdcall;
begin
  if Assigned(SteamFriends_GetPersonaName) then
    Result := SteamFriends_GetPersonaName()
  else
    Result := '';
end;
{ @end $6FA714 }

{ @routine $6FA748 DScriptSteamwrapFriendsSetPersonaName }
function DScriptSteamwrapFriendsSetPersonaName(var name: AnsiString): Integer; stdcall;
begin
  if Assigned(SteamFriends_SetPersonaName) then
    Result := SteamFriends_SetPersonaName(@name[1])
  else
    Result := 0;
end;
{ @end $6FA748 }

{ @routine $6FA770 DScriptSteamwrapFriendsGetPersonaState }
function DScriptSteamwrapFriendsGetPersonaState: Integer; stdcall;
begin
  if Assigned(SteamFriends_GetPersonaState) then
    Result := SteamFriends_GetPersonaState()
  else
    Result := 0;
end;
{ @end $6FA770 }

{ @routine $6FA788 DScriptSteamwrapFriendsGetFriendCount }
function DScriptSteamwrapFriendsGetFriendCount(friendflags: Integer): Integer; stdcall;
begin
  if Assigned(SteamFriends_GetFriendCount) then
    Result := SteamFriends_GetFriendCount(friendflags)
  else
    Result := 0;
end;
{ @end $6FA788 }

{ @routine $6FA7AC DScriptSteamwrapFriendsGetFriendByIndex }
procedure DScriptSteamwrapFriendsGetFriendByIndex(friendindex, friendflags: Integer; var steamid: Pointer); stdcall;
begin
  if Assigned(SteamFriends_GetFriendByIndex) then
  begin
    if steamid = nil then
      GetMem(steamid, SizeOf(TSteamID));
    PSteamID(steamid)^ := SteamFriends_GetFriendByIndex(friendindex, friendflags);
  end;
end;
{ @end $6FA7AC }

{ @routine $6FA800 DScriptSteamwrapFriendsGetFriendRelationship }
function DScriptSteamwrapFriendsGetFriendRelationship(const friendid: Pointer): Integer; stdcall;
begin
  if Assigned(SteamFriends_GetFriendRelationship) then
    if friendid <> nil then
      Result := SteamFriends_GetFriendRelationship(PInt64(friendid)^)
    else
      Result := 0
  else
    Result := 0;
end;
{ @end $6FA800 }

{ @routine $6FA834 DScriptSteamwrapFriendsGetFriendPersonaState }
function DScriptSteamwrapFriendsGetFriendPersonaState(const friendid: Pointer): Integer; stdcall;
begin
  if Assigned(SteamFriends_GetFriendPersonaState) then
    if friendid <> nil then
      Result := SteamFriends_GetFriendPersonaState(PInt64(friendid)^)
    else
      Result := 0
  else
    Result := 0;
end;
{ @end $6FA834 }

{ @routine $6FA868 DScriptSteamwrapFriendsGetFriendPersonaName }
function DScriptSteamwrapFriendsGetFriendPersonaName(const friendid: Pointer): AnsiString; stdcall;
begin
  if Assigned(SteamFriends_GetFriendPersonaName) then
    if friendid <> nil then
      Result := SteamFriends_GetFriendPersonaName(PInt64(friendid)^)
    else
      Result := ''
  else
    Result := '';
end;
{ @end $6FA868 }

{ @routine $6FA8B4 DScriptSteamwrapFriendsGetFriendGamePlayed }
function DScriptSteamwrapFriendsGetFriendGamePlayed(const friendid: Pointer; var friendgameinfo: Pointer): Boolean; stdcall;
begin
  if Assigned(SteamFriends_GetFriendGamePlayed) then
  begin
    if friendgameinfo = nil then GetMem(friendgameinfo, 24);
    if friendid <> nil then Result := SteamFriends_GetFriendGamePlayed(PInt64(friendid)^, friendgameinfo)
    else Result := False;
  end
  else Result := False;
end;
{ @end $6FA8B4 }

{ @routine $6FA900 DScriptSteamwrapFriendsGetFriendPersonaNameHistory }
function DScriptSteamwrapFriendsGetFriendPersonaNameHistory(const friendid: Pointer; personanamenum: Integer): AnsiString; stdcall;
begin
  if Assigned(SteamFriends_GetFriendPersonaNameHistory) then
    if friendid <> nil then
      Result := SteamFriends_GetFriendPersonaNameHistory(PInt64(friendid)^, personanamenum)
    else
      Result := ''
  else
    Result := '';
end;
{ @end $6FA900 }

{ @routine $6FA950 DScriptSteamwrapFriendsGetPlayerNickname }
function DScriptSteamwrapFriendsGetPlayerNickname(const playerid: Pointer): AnsiString; stdcall;
begin
  if Assigned(SteamFriends_GetPlayerNickname) then
    if playerid <> nil then
      Result := SteamFriends_GetPlayerNickname(PInt64(playerid)^)
    else
      Result := ''
  else
    Result := '';
end;
{ @end $6FA950 }

{ @routine $6FA99C DScriptSteamwrapFriendsHasFriend }
function DScriptSteamwrapFriendsHasFriend(const friendid: Pointer; friendflags: Integer): Boolean; stdcall;
begin
  if Assigned(SteamFriends_HasFriend) then
    if friendid <> nil then
      Result := SteamFriends_HasFriend(PInt64(friendid)^, friendflags)
    else
      Result := False
  else
    Result := False;
end;
{ @end $6FA99C }

{ @routine $6FA9D4 DScriptSteamwrapIsSubscribed }
function DScriptSteamwrapIsSubscribed: Boolean; stdcall;
begin
  if Assigned(SteamApps_IsSubscribed) then
    Result := SteamApps_IsSubscribed()
  else
    Result := False;
end;
{ @end $6FA9D4 }

{ @routine $6FA9EC DScriptSteamwrapIsLowViolence }
function DScriptSteamwrapIsLowViolence: Boolean; stdcall;
begin
  if Assigned(SteamApps_IsLowViolence) then
    Result := SteamApps_IsLowViolence()
  else
    Result := False;
end;
{ @end $6FA9EC }

{ @routine $6FAA04 DScriptSteamwrapIsCybercafe }
function DScriptSteamwrapIsCybercafe: Boolean; stdcall;
begin
  if Assigned(SteamApps_IsCybercafe) then
    Result := SteamApps_IsCybercafe()
  else
    Result := False;
end;
{ @end $6FAA04 }

{ @routine $6FAA1C DScriptSteamwrapIsVACBanned }
function DScriptSteamwrapIsVACBanned: Boolean; stdcall;
begin
  if Assigned(SteamApps_IsVACBanned) then
    Result := SteamApps_IsVACBanned()
  else
    Result := False;
end;
{ @end $6FAA1C }

{ @routine $6FAA34 DScriptSteamwrapGetCurrentGameLanguage }
function DScriptSteamwrapGetCurrentGameLanguage: AnsiString; stdcall;
begin
  if Assigned(SteamApps_GetCurrentGameLanguage) then
    Result := SteamApps_GetCurrentGameLanguage()
  else
    Result := '';
end;
{ @end $6FAA34 }

{ @routine $6FAA68 DScriptSteamwrapGetAvailableGameLanguages }
function DScriptSteamwrapGetAvailableGameLanguages: AnsiString; stdcall;
begin
  if Assigned(SteamApps_GetAvailableGameLanguages) then
    Result := SteamApps_GetAvailableGameLanguages()
  else
    Result := '';
end;
{ @end $6FAA68 }

{ @routine $6FAA9C DScriptSteamwrapIsSubscribedApp }
function DScriptSteamwrapIsSubscribedApp(appid: Integer): Boolean; stdcall;
begin
  if Assigned(SteamApps_IsSubscribedApp) then
    Result := SteamApps_IsSubscribedApp(appid)
  else
    Result := False;
end;
{ @end $6FAA9C }

{ @routine $6FAAC0 DScriptSteamwrapIsDlcInstalled }
function DScriptSteamwrapIsDlcInstalled(appid: Integer): Boolean; stdcall;
begin
  if Assigned(SteamApps_IsDlcInstalled) then
    Result := SteamApps_IsDlcInstalled(appid)
  else
    Result := False;
end;
{ @end $6FAAC0 }

{ @routine $6FAAE4 DScriptSteamwrapGetEarliestPurchaseUnixTime }
function DScriptSteamwrapGetEarliestPurchaseUnixTime(appid: Integer): Integer; stdcall;
begin
  if Assigned(SteamApps_GetEarliestPurchaseUnixTime) then
    Result := SteamApps_GetEarliestPurchaseUnixTime(appid)
  else
    Result := 0;
end;
{ @end $6FAAE4 }

{ @routine $6FAB08 DScriptSteamwrapIsSubscribedFromFreeWeekend }
function DScriptSteamwrapIsSubscribedFromFreeWeekend: Boolean; stdcall;
begin
  if Assigned(SteamApps_IsSubscribedFromFreeWeekend) then
    Result := SteamApps_IsSubscribedFromFreeWeekend()
  else
    Result := False;
end;
{ @end $6FAB08 }

{ @routine $6FAB20 DScriptSteamwrapGetDLCCount }
function DScriptSteamwrapGetDLCCount: Integer; stdcall;
begin
  if Assigned(SteamApps_GetDLCCount) then
    Result := SteamApps_GetDLCCount()
  else
    Result := 0;
end;
{ @end $6FAB20 }

{ @routine $6FAB38 DScriptSteamwrapGetDLCDataByIndex }
function DScriptSteamwrapGetDLCDataByIndex(idlc: Integer; var appid: Integer; var isavailable: Boolean; var name: AnsiString; namepbuffersize: Integer): Boolean; stdcall;
begin
  if Assigned(SteamApps_GetDLCDataByIndex) then
  begin
    SetLength(name, namepbuffersize);
    Result := SteamApps_GetDLCDataByIndex(idlc, @appid, @isavailable, @name[1], namepbuffersize);
  end
  else
    Result := False;
end;
{ @end $6FAB38 }

{ @routine $6FAB84 DScriptSteamwrapInstallDLC }
procedure DScriptSteamwrapInstallDLC(appid: Integer); stdcall;
begin
  if Assigned(SteamApps_InstallDLC) then
    SteamApps_InstallDLC(appid);
end;
{ @end $6FAB84 }

{ @routine $6FABA4 DScriptSteamwrapUninstallDLC }
procedure DScriptSteamwrapUninstallDLC(appid: Integer); stdcall;
begin
  if Assigned(SteamApps_UninstallDLC) then
    SteamApps_UninstallDLC(appid);
end;
{ @end $6FABA4 }

{ @routine $6FABC4 DScriptSteamwrapRequestAppProofOfPurchaseKey }
procedure DScriptSteamwrapRequestAppProofOfPurchaseKey(appid: Integer); stdcall;
begin
  if Assigned(SteamApps_RequestAppProofOfPurchaseKey) then
    SteamApps_RequestAppProofOfPurchaseKey(appid);
end;
{ @end $6FABC4 }

{ @routine $6FABE4 DScriptSteamwrapGetCurrentBetaName }
function DScriptSteamwrapGetCurrentBetaName(var name: AnsiString; namepbuffersize: Integer): Boolean; stdcall;
begin
  if Assigned(SteamApps_GetCurrentBetaName) then
  begin
    SetLength(name, namepbuffersize);
    Result := SteamApps_GetCurrentBetaName(@name[1], namepbuffersize);
  end
  else
    Result := False;
end;
{ @end $6FABE4 }

{ @routine $6FAC24 DScriptSteamwrapMarkContentCorrupt }
function DScriptSteamwrapMarkContentCorrupt(ismissingfilesonly: Boolean): Boolean; stdcall;
begin
  if Assigned(SteamApps_MarkContentCorrupt) then
    Result := SteamApps_MarkContentCorrupt(ismissingfilesonly)
  else
    Result := False;
end;
{ @end $6FAC24 }

{ @routine $6FAC48 DScriptSteamwrapGetInstalledDepots }
function DScriptSteamwrapGetInstalledDepots(appid: Integer; var depots: Integer; maxdepots: Integer): Integer; stdcall;
begin
  if Assigned(SteamApps_GetInstalledDepots) then
    Result := SteamApps_GetInstalledDepots(appid, @depots, maxdepots)
  else
    Result := 0;
end;
{ @end $6FAC48 }

{ @routine $6FAC78 DScriptSteamwrapGetAppInstallDir }
function DScriptSteamwrapGetAppInstallDir(appid: Integer; var folder: AnsiString; folderpbuffersize: Integer): Integer; stdcall;
begin
  if Assigned(SteamApps_GetAppInstallDir) then
  begin
    SetLength(folder, folderpbuffersize);
    Result := SteamApps_GetAppInstallDir(appid, @folder[1], folderpbuffersize);
  end
  else
    Result := 0;
end;
{ @end $6FAC78 }

{ @routine $6FACBC DScriptSteamwrapIsAppInstalled }
function DScriptSteamwrapIsAppInstalled(appid: Integer): Boolean; stdcall;
begin
  if Assigned(SteamApps_IsAppInstalled) then
    Result := SteamApps_IsAppInstalled(appid)
  else
    Result := False;
end;
{ @end $6FACBC }

{ @routine $6FACE0 DScriptSteamwrapGetAppOwner }
procedure DScriptSteamwrapGetAppOwner(var steamid: Pointer); stdcall;
begin
  if Assigned(SteamApps_GetAppOwner) then
  begin
    if steamid = nil then
      GetMem(steamid, SizeOf(TSteamID));
    PSteamID(steamid)^ := SteamApps_GetAppOwner();
  end;
end;
{ @end $6FACE0 }

{ @routine $6FAD28 DScriptSteamwrapGetLaunchQueryParam }
function DScriptSteamwrapGetLaunchQueryParam(var key: AnsiString): AnsiString; stdcall;
begin
  if Assigned(SteamApps_GetLaunchQueryParam) then
    Result := SteamApps_GetLaunchQueryParam(@key[1])
  else
    Result := '';
end;
{ @end $6FAD28 }

{ @routine $6FAD64 DScriptSteamwrapAppListGetNumInstalledApps }
function DScriptSteamwrapAppListGetNumInstalledApps: Integer; stdcall;
begin
  if Assigned(SteamAppList_GetNumInstalledApps) then
    Result := SteamAppList_GetNumInstalledApps()
  else
    Result := 0;
end;
{ @end $6FAD64 }

{ @routine $6FAD7C DScriptSteamwrapAppListGetInstalledApps }
function DScriptSteamwrapAppListGetInstalledApps(var appid: Integer; unmaxappids: Integer): Integer; stdcall;
begin
  if Assigned(SteamAppList_GetInstalledApps) then
    Result := SteamAppList_GetInstalledApps(@appid, unmaxappids)
  else
    Result := 0;
end;
{ @end $6FAD7C }

{ @routine $6FADA8 DScriptSteamwrapAppListGetAppName }
function DScriptSteamwrapAppListGetAppName(nappid: Integer; var name: AnsiString; namemax: Integer): Integer; stdcall;
begin
  if Assigned(SteamAppList_GetAppName) then
  begin
    SetLength(name, namemax);
    Result := SteamAppList_GetAppName(nappid, @name[1], namemax);
  end
  else
    Result := -1;
end;
{ @end $6FADA8 }

{ @routine $6FADEC DScriptSteamwrapAppListGetAppInstallDir }
function DScriptSteamwrapAppListGetAppInstallDir(nappid: Integer; var directory: AnsiString; namemax: Integer): Integer; stdcall;
begin
  if Assigned(SteamAppList_GetAppInstallDir) then
  begin
    SetLength(directory, namemax);
    Result := SteamAppList_GetAppInstallDir(nappid, @directory[1], namemax);
  end
  else
    Result := -1;
end;
{ @end $6FADEC }

{ @routine $6FAE30 DScriptSteamwrapAppListGetAppBuildId }
function DScriptSteamwrapAppListGetAppBuildId(nappid: Integer): Integer; stdcall;
begin
  if Assigned(SteamAppList_GetAppBuildId) then
    Result := SteamAppList_GetAppBuildId(nappid)
  else
    Result := 0;
end;
{ @end $6FAE30 }

{ @routine $6FAE54 DScriptSteamIsWorkshopPrepared }
function DScriptSteamIsWorkshopPrepared: Boolean; stdcall;
begin
  Result := (SteamCallbacksManager <> nil) and SteamCallbacksManager.IsWorkshopPrepared;
end;
{ @end $6FAE54 }

{ @routine $6FAE74 DScriptSteamIsWorkshopDownloading }
function DScriptSteamIsWorkshopDownloading: Boolean; stdcall;
begin
  Result := (SteamCallbacksManager <> nil) and SteamCallbacksManager.IsWorkshopDownloading;
end;
{ @end $6FAE74 }

{ @routine $6FAE94 DScriptSteamIsWorkshopUploading }
function DScriptSteamIsWorkshopUploading: Boolean; stdcall;
begin
  Result := (SteamCallbacksManager <> nil) and SteamCallbacksManager.IsWorkshopUploading;
end;
{ @end $6FAE94 }

{ @routine $6FAEB4 DScriptSteamPrepareWorkshop }
function DScriptSteamPrepareWorkshop(const loading, autoupdate: Boolean): Boolean; stdcall;
begin
  if IsSteamRunning then
  begin
    if SteamCallbacksManager = nil then GetOrCreateSteamCallbacksManager(nil);
    if SteamCallbacksManager <> nil then
    begin
      if not SteamCallbacksManager.IsWorkshopPrepared then
        SteamCallbacksManager.PrepareWorkshop(SteamCallbacksManager.WorkshopEvent, loading)
      else if loading then SteamCallbacksManager.LoadWorkshopItems;
      SteamCallbacksManager.AutoUpdate := autoupdate;
    end;
  end;
  Result := (SteamCallbacksManager <> nil) and SteamCallbacksManager.IsWorkshopPrepared;
end;
{ @end $6FAEB4 }

{ @routine $6FAF48 DScriptSteamLoadWorkshopItems }
function DScriptSteamLoadWorkshopItems: Integer; stdcall;
begin
  if IsSteamRunning and (SteamCallbacksManager <> nil) and
     SteamCallbacksManager.IsWorkshopPrepared then SteamCallbacksManager.LoadWorkshopItems;
  { The native callback leaves its integer result unassigned. }
end;
{ @end $6FAF48 }

{ @routine $6FAF78 DScriptSteamWorkshopCallback }
procedure DScriptSteamWorkshopCallback(const smhnd: Integer; const onrequestugcdetails, oncreateitem, onsubmititemupdate, ongetitemupdateprogress, onworkshopautoupdate: AnsiString); stdcall;
begin
  if IsSteamRunning and (SteamCallbacksManager <> nil) then
  begin
    SteamCallbacksManager.WorkshopStateMachine := DMScript.GetStateMachineByHandle(smhnd);
    SteamCallbacksManager.OnRequestUGCDetails := onrequestugcdetails;
    SteamCallbacksManager.OnCreateItem := oncreateitem;
    SteamCallbacksManager.OnSubmitItemUpdate := onsubmititemupdate;
    SteamCallbacksManager.OnGetItemUpdateProgress := ongetitemupdateprogress;
    SteamCallbacksManager.OnWorkshopAutoUpdate := onworkshopautoupdate;
  end;
end;
{ @end $6FAF78 }

{ @routine $6FB008 DScriptSteamSyncWorkshopItems }
function DScriptSteamSyncWorkshopItems(const parser: Integer): Integer; stdcall;
begin
  if IsSteamRunning and (SteamCallbacksManager <> nil) and SteamCallbacksManager.IsWorkshopPrepared then
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    Result := SteamCallbacksManager.SyncWorkshopItems(DMScript.GetParserStructByHandle(parser))
    {$ELSE}
    Result := SteamCallbacksManager.SyncWorkshopItems(TOSWParserStruct(PtrInt(parser)))
    {$ENDIF}{$ELSE}
    Result := SteamCallbacksManager.SyncWorkshopItems(TOSWParserStruct(PtrInt(parser)))
    {$ENDIF}
  else Result := 0;
end;
{ @end $6FB008 }

{ @routine $6FB040 DScriptSteamGetWorkshopAutoupdate }
function DScriptSteamGetWorkshopAutoupdate: Boolean; stdcall;
begin
  Result := (SteamCallbacksManager <> nil) and SteamCallbacksManager.AutoUpdate;
end;
{ @end $6FB040 }

{ @routine $6FB060 DScriptSteamSetWorkshopAutoupdate }
procedure DScriptSteamSetWorkshopAutoupdate(const val: Boolean); stdcall;
begin
  if (SteamCallbacksManager <> nil) then
    SteamCallbacksManager.AutoUpdate := val;
end;
{ @end $6FB060 }

{ @routine $6FB080 DScriptSteamGetWorkshopNumsloaded }
function DScriptSteamGetWorkshopNumsloaded: Integer; stdcall;
begin
  if (SteamCallbacksManager <> nil) then
    Result := SteamCallbacksManager.LoadedCount
  else
    Result := 0;
end;
{ @end $6FB080 }

{ @routine $6FB098 DScriptSteamGetWorkshopNumsubscribed }
function DScriptSteamGetWorkshopNumsubscribed: Integer; stdcall;
begin
  if (SteamCallbacksManager <> nil) then
    Result := SteamCallbacksManager.SubscribedCount
  else
    Result := 0;
end;
{ @end $6FB098 }

{ @routine $6FB0B0 DScriptSteamGetWorkshopCreate }
function DScriptSteamGetWorkshopCreate: Integer; stdcall;
begin
  if (SteamCallbacksManager <> nil) and (SteamCallbacksManager.CreateItem <> nil) then
    Result := SteamCallbacksManager.CreateItem.Index
  else Result := -1;
end;
{ @end $6FB0B0 }

{ @routine $6FB0DC DScriptSteamGetWorkshopUpload }
function DScriptSteamGetWorkshopUpload: Integer; stdcall;
begin
  if (SteamCallbacksManager <> nil) and (SteamCallbacksManager.UploadItem <> nil) then
    Result := SteamCallbacksManager.UploadItem.Index
  else Result := -1;
end;
{ @end $6FB0DC }

{ @routine $6FB108 DScriptSteamGetWorkshopHandle }
function DScriptSteamGetWorkshopHandle: Integer; stdcall;
begin
  if (SteamCallbacksManager <> nil) then
    Result := SteamCallbacksManager.UpdateHandle
  else
    Result := 0;
end;
{ @end $6FB108 }

{ @routine $6FB120 DScriptSteamGetWorkshopUpdStatus }
function DScriptSteamGetWorkshopUpdStatus: Integer; stdcall;
begin
  if (SteamCallbacksManager <> nil) then
    Result := SteamCallbacksManager.UpdateStatus
  else
    Result := 0;
end;
{ @end $6FB120 }

{ @routine $6FB138 DScriptSteamGetWorkshopUpdBytesDone }
function DScriptSteamGetWorkshopUpdBytesDone: Integer; stdcall;
begin
  if (SteamCallbacksManager <> nil) then
    Result := Round(SteamCallbacksManager.UpdateBytesDone / 1024)
  else
    Result := 0;
end;
{ @end $6FB138 }

{ @routine $6FB198 DScriptSteamGetWorkshopUpdBytesTotal }
function DScriptSteamGetWorkshopUpdBytesTotal: Integer; stdcall;
begin
  if (SteamCallbacksManager <> nil) then
    Result := Round(SteamCallbacksManager.UpdateBytesTotal / 1024)
  else
    Result := 0;
end;
{ @end $6FB198 }

{ @routine $6FB224 _SteamCB_OnComputeNewPlayerCompatibilityResult }
procedure _SteamCB_OnComputeNewPlayerCompatibilityResult(eResult: Integer; PlayersThatDontLikeCandidate: Integer;
  PlayersThatCandidateDoesntLike: Integer; ClanPlayersThatDontLikeCandidate: Integer;
  CandidateSteamID: TSteamID); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[0]) then
  begin
    SetLength(Arguments, 5);
    Arguments[0] := @eResult;
    Arguments[1] := @PlayersThatDontLikeCandidate;
    Arguments[2] := @PlayersThatCandidateDoesntLike;
    Arguments[3] := @ClanPlayersThatDontLikeCandidate;
    Arguments[4] := @CandidateSteamID;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[0]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FB224 }

{ @routine $6FB320 _SteamCB_OnAssociateWithClanResult }
procedure _SteamCB_OnAssociateWithClanResult(eResult: Integer); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[1]) then
  begin
    SetLength(Arguments, 1);
    Arguments[0] := @eResult;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[1]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FB320 }

{ @routine $6FB3F4 _SteamCB_OnGameServerReputation }
procedure _SteamCB_OnGameServerReputation(eResult: TResult; ReputationScore: LongWord; bBanned: Boolean;
  BannedIP: LongWord; usBannedPort: Word; BannedGameID: UInt64; BanExpires: LongWord); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[2]) then
  begin
    SetLength(Arguments, 7);
    Arguments[0] := @eResult;
    Arguments[1] := @ReputationScore;
    Arguments[2] := @bBanned;
    Arguments[3] := @BannedIP;
    Arguments[4] := @usBannedPort;
    Arguments[5] := @BannedGameID;
    Arguments[6] := @BanExpires;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[2]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FB3F4 }

{ @routine $6FB508 _SteamCB_OnGameServerClientGroupStatus }
procedure _SteamCB_OnGameServerClientGroupStatus(UserSteamID: TSteamID; GroupSteamID: TSteamID; Member: Boolean;
  Officer: Boolean); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[3]) then
  begin
    SetLength(Arguments, 4);
    Arguments[0] := @UserSteamID;
    Arguments[1] := @GroupSteamID;
    Arguments[2] := @Member;
    Arguments[3] := @Officer;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[3]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FB508 }

{ @routine $6FB5FC _SteamCB_OnGameServerGameplayStats }
procedure _SteamCB_OnGameServerGameplayStats(eResult: TResult; Rank: Integer; TotalConnects: LongWord;
  TotalMinutesPlayed: LongWord); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[4]) then
  begin
    SetLength(Arguments, 4);
    Arguments[0] := @eResult;
    Arguments[1] := @Rank;
    Arguments[2] := @TotalConnects;
    Arguments[3] := @TotalMinutesPlayed;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[4]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FB5FC }

{ @routine $6FB6F0 _SteamCB_OnGameServerPolicyResponse }
procedure _SteamCB_OnGameServerPolicyResponse(Secure: Byte); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[5]) then
  begin
    SetLength(Arguments, 1);
    Arguments[0] := @Secure;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[5]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FB6F0 }

{ @routine $6FB7C4 _SteamCB_OnGameServerClientAchievementStatus }
procedure _SteamCB_OnGameServerClientAchievementStatus(SteamID: UInt64; Achievement: TText128; blocked: Boolean); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[6]) then
  begin
    SetLength(Arguments, 3);
    Arguments[0] := @SteamID;
    Arguments[1] := @Achievement;
    Arguments[2] := @blocked;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[6]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FB7C4 }

{ @routine $6FB8CC _SteamCB_OnGameServerClientKick }
procedure _SteamCB_OnGameServerClientKick(SteamID: TSteamID; DenyReason: Integer); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[7]) then
  begin
    SetLength(Arguments, 2);
    Arguments[0] := @SteamID;
    Arguments[1] := @DenyReason;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[7]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FB8CC }

{ @routine $6FB9A8 _SteamCB_OnGameServerClientDeny }
procedure _SteamCB_OnGameServerClientDeny(SteamID: TSteamID; DenyReason: Integer; OptionalText: TText128); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[8]) then
  begin
    SetLength(Arguments, 3);
    Arguments[0] := @SteamID;
    Arguments[1] := @DenyReason;
    Arguments[2] := @OptionalText;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[8]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FB9A8 }

{ @routine $6FBAB0 _SteamCB_OnGameServerClientApprove }
procedure _SteamCB_OnGameServerClientApprove(SteamID: TSteamID; OwnerSteamID: TSteamID); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[9]) then
  begin
    SetLength(Arguments, 2);
    Arguments[0] := @SteamID;
    Arguments[1] := @OwnerSteamID;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[9]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FBAB0 }

{ @routine $6FBB8C _SteamCB_OnGameServerStatsReceived }
procedure _SteamCB_OnGameServerStatsReceived(eResult: TResult; UserSteamID: TSteamID); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[10]) then
  begin
    SetLength(Arguments, 2);
    Arguments[0] := @eResult;
    Arguments[1] := @UserSteamID;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[10]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FBB8C }

{ @routine $6FBC68 _SteamCB_OnGameServerStatsStored }
procedure _SteamCB_OnGameServerStatsStored(eResult: TResult; UserSteamID: TSteamID); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[11]) then
  begin
    SetLength(Arguments, 2);
    Arguments[0] := @eResult;
    Arguments[1] := @UserSteamID;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[11]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FBC68 }

{ @routine $6FBD44 _SteamCB_OnGameServerStatsUnloaded }
procedure _SteamCB_OnGameServerStatsUnloaded(UserSteamID: TSteamID); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[12]) then
  begin
    SetLength(Arguments, 1);
    Arguments[0] := @UserSteamID;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[12]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FBD44 }

{ @routine $6FBE18 _SteamCB_OnSteamServersConnected }
procedure _SteamCB_OnSteamServersConnected; cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[13]) then
  begin
    SetLength(Arguments, 0);

    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[13]), Arguments);
  end;
end;
{ @end $6FBE18 }

{ @routine $6FBED8 _SteamCB_OnSteamServerConnectFailure }
procedure _SteamCB_OnSteamServerConnectFailure(eResult: TResult); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[14]) then
  begin
    SetLength(Arguments, 1);
    Arguments[0] := @eResult;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[14]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FBED8 }

{ @routine $6FBFAC _SteamCB_OnSteamServersDisconnected }
procedure _SteamCB_OnSteamServersDisconnected(eResult: TResult); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[15]) then
  begin
    SetLength(Arguments, 1);
    Arguments[0] := @eResult;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[15]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FBFAC }

{ @routine $6FC080 _SteamCB_OnClientGameServerDeny }
procedure _SteamCB_OnClientGameServerDeny(uAppID: LongWord; GameServerIP: LongWord; GameServerPort: Word;
  Secure: Boolean; Reason: LongWord); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[16]) then
  begin
    SetLength(Arguments, 5);
    Arguments[0] := @uAppID;
    Arguments[1] := @GameServerIP;
    Arguments[2] := @GameServerPort;
    Arguments[3] := @Secure;
    Arguments[4] := @Reason;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[16]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FC080 }

{ @routine $6FC17C _SteamCB_OnIPCFailure }
procedure _SteamCB_OnIPCFailure(FailureType: Byte); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[17]) then
  begin
    SetLength(Arguments, 1);
    Arguments[0] := @FailureType;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[17]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FC17C }

{ @routine $6FC250 _SteamCB_OnValidateAuthTicketResponse }
procedure _SteamCB_OnValidateAuthTicketResponse(SteamID: TSteamID; AuthSessionResponse: Integer;
  OwnerSteamID: TSteamID); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[18]) then
  begin
    SetLength(Arguments, 3);
    Arguments[0] := @SteamID;
    Arguments[1] := @AuthSessionResponse;
    Arguments[2] := @OwnerSteamID;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[18]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FC250 }

{ @routine $6FC338 _SteamCB_OnMicroTxnAuthorizationResponse }
procedure _SteamCB_OnMicroTxnAuthorizationResponse(AppID: LongWord; OrderID: UInt64; Authorized: Byte); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[19]) then
  begin
    SetLength(Arguments, 3);
    Arguments[0] := @AppID;
    Arguments[1] := @OrderID;
    Arguments[2] := @Authorized;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[19]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FC338 }

{ @routine $6FC420 _SteamCB_OnEncryptedAppTicketResponse }
procedure _SteamCB_OnEncryptedAppTicketResponse(eResult: Integer); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[20]) then
  begin
    SetLength(Arguments, 1);
    Arguments[0] := @eResult;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[20]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FC420 }

{ @routine $6FC4F4 _SteamCB_OnGetAuthSessionTicketResponse }
procedure _SteamCB_OnGetAuthSessionTicketResponse(AuthTicket: LongWord; eResult: Integer); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[21]) then
  begin
    SetLength(Arguments, 2);
    Arguments[0] := @AuthTicket;
    Arguments[1] := @eResult;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[21]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FC4F4 }

{ @routine $6FC5D0 _SteamCB_OnGameWebCallback }
procedure _SteamCB_OnGameWebCallback(URL: TText256); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[22]) then
  begin
    SetLength(Arguments, 1);
    Arguments[0] := @URL;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[22]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FC5D0 }

{ @routine $6FC6C4 _SteamCB_OnFavoritesListChanged }
procedure _SteamCB_OnFavoritesListChanged(IP: LongWord; QueryPort: LongWord; ConnPort: LongWord; AppID: LongWord;
  Flags: LongWord; bAdd: Boolean; AccotId: LongWord); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[23]) then
  begin
    SetLength(Arguments, 7);
    Arguments[0] := @IP;
    Arguments[1] := @QueryPort;
    Arguments[2] := @ConnPort;
    Arguments[3] := @AppID;
    Arguments[4] := @Flags;
    Arguments[5] := @bAdd;
    Arguments[6] := @AccotId;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[23]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FC6C4 }

{ @routine $6FC7D8 _SteamCB_OnLobbyInvite }
procedure _SteamCB_OnLobbyInvite(UserSteamID: TSteamID; LobbySteamID: TSteamID; GameID: TSteamID); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[24]) then
  begin
    SetLength(Arguments, 3);
    Arguments[0] := @UserSteamID;
    Arguments[1] := @LobbySteamID;
    Arguments[2] := @GameID;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[24]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FC7D8 }

{ @routine $6FC8C0 _SteamCB_OnLobbyEnter }
procedure _SteamCB_OnLobbyEnter(LobbySteamID: TSteamID; ChatPermissions: LongWord; blocked: Boolean;
  ChatRoomEnterResponse: LongWord); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[25]) then
  begin
    SetLength(Arguments, 4);
    Arguments[0] := @LobbySteamID;
    Arguments[1] := @ChatPermissions;
    Arguments[2] := @blocked;
    Arguments[3] := @ChatRoomEnterResponse;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[25]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FC8C0 }

{ @routine $6FC9B4 _SteamCB_OnLobbyDataUpdate }
procedure _SteamCB_OnLobbyDataUpdate(LobbySteamID: UInt64; MemberSteamID: UInt64; Success: Byte); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[26]) then
  begin
    SetLength(Arguments, 3);
    Arguments[0] := @LobbySteamID;
    Arguments[1] := @MemberSteamID;
    Arguments[2] := @Success;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[26]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FC9B4 }

{ @routine $6FCA9C _SteamCB_OnLobbyChatUpdate }
procedure _SteamCB_OnLobbyChatUpdate(LobbySteamID: UInt64; UserChangedSteamID: UInt64;
  MakingChangeSteamID: UInt64; ChatMemberStateChange: LongWord); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[27]) then
  begin
    SetLength(Arguments, 4);
    Arguments[0] := @LobbySteamID;
    Arguments[1] := @UserChangedSteamID;
    Arguments[2] := @MakingChangeSteamID;
    Arguments[3] := @ChatMemberStateChange;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[27]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FCA9C }

{ @routine $6FCB90 _SteamCB_OnLobbyChatMsg }
procedure _SteamCB_OnLobbyChatMsg(LobbySteamID: UInt64; UserSteamID: UInt64; ChatEntryType: Byte;
  iChatID: LongWord); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[28]) then
  begin
    SetLength(Arguments, 4);
    Arguments[0] := @LobbySteamID;
    Arguments[1] := @UserSteamID;
    Arguments[2] := @ChatEntryType;
    Arguments[3] := @iChatID;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[28]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FCB90 }

{ @routine $6FCC84 _SteamCB_OnLobbyGameCreated }
procedure _SteamCB_OnLobbyGameCreated(LobbySteamID: UInt64; GameServerSteamID: UInt64; IP: LongWord;
  usPort: Word); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[29]) then
  begin
    SetLength(Arguments, 4);
    Arguments[0] := @LobbySteamID;
    Arguments[1] := @GameServerSteamID;
    Arguments[2] := @IP;
    Arguments[3] := @usPort;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[29]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FCC84 }

{ @routine $6FCD78 _SteamCB_OnLobbyMatchList }
procedure _SteamCB_OnLobbyMatchList(LobbiesMatching: LongWord); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[30]) then
  begin
    SetLength(Arguments, 1);
    Arguments[0] := @LobbiesMatching;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[30]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FCD78 }

{ @routine $6FCE4C _SteamCB_OnLobbyKicked }
procedure _SteamCB_OnLobbyKicked(LobbySteamID: UInt64; AdminSteamID: UInt64; KickedDueToDisconnect: Byte); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[31]) then
  begin
    SetLength(Arguments, 3);
    Arguments[0] := @LobbySteamID;
    Arguments[1] := @AdminSteamID;
    Arguments[2] := @KickedDueToDisconnect;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[31]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FCE4C }

{ @routine $6FCF34 _SteamCB_OnLobbyCreated }
procedure _SteamCB_OnLobbyCreated(eResult: TResult; SteamIDLobby: TSteamID); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[32]) then
  begin
    SetLength(Arguments, 2);
    Arguments[0] := @eResult;
    Arguments[1] := @SteamIDLobby;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[32]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FCF34 }

{ @routine $6FD018 _SteamCB_OnPSNGameBootInviteResult }
procedure _SteamCB_OnPSNGameBootInviteResult(eResult: TResult; LobbySteamID: UInt64); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[33]) then
  begin
    SetLength(Arguments, 2);
    Arguments[0] := @eResult;
    Arguments[1] := @LobbySteamID;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[33]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FD018 }

{ @routine $6FD0FC _SteamCB_OnFavoritesListAccountsUpdated }
procedure _SteamCB_OnFavoritesListAccountsUpdated(eResult: Integer); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[34]) then
  begin
    SetLength(Arguments, 1);
    Arguments[0] := @eResult;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[34]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FD0FC }

{ @routine $6FD1D8 _SteamCB_OnFavoritesListChanged_MS }
procedure _SteamCB_OnFavoritesListChanged_MS(IP: LongWord; QueryPort: LongWord; ConnPort: LongWord;
  AppID: LongWord; Flags: LongWord; bAdd: Boolean; AccotId: LongWord); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[35]) then
  begin
    SetLength(Arguments, 7);
    Arguments[0] := @IP;
    Arguments[1] := @QueryPort;
    Arguments[2] := @ConnPort;
    Arguments[3] := @AppID;
    Arguments[4] := @Flags;
    Arguments[5] := @bAdd;
    Arguments[6] := @AccotId;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[35]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FD1D8 }

{ @routine $6FD2F0 _SteamCB_OnLobbyInvite_MS }
procedure _SteamCB_OnLobbyInvite_MS(UserSteamID: TSteamID; LobbySteamID: TSteamID; GameID: TSteamID); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[36]) then
  begin
    SetLength(Arguments, 3);
    Arguments[0] := @UserSteamID;
    Arguments[1] := @LobbySteamID;
    Arguments[2] := @GameID;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[36]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FD2F0 }

{ @routine $6FD3DC _SteamCB_OnLobbyEnter_MS }
procedure _SteamCB_OnLobbyEnter_MS(LobbySteamID: TSteamID; ChatPermissions: LongWord; blocked: Boolean;
  ChatRoomEnterResponse: LongWord); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[37]) then
  begin
    SetLength(Arguments, 4);
    Arguments[0] := @LobbySteamID;
    Arguments[1] := @ChatPermissions;
    Arguments[2] := @blocked;
    Arguments[3] := @ChatRoomEnterResponse;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[37]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FD3DC }

{ @routine $6FD4D4 _SteamCB_OnLobbyDataUpdate_MS }
procedure _SteamCB_OnLobbyDataUpdate_MS(LobbySteamID: UInt64; MemberSteamID: UInt64; Success: Byte); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[38]) then
  begin
    SetLength(Arguments, 3);
    Arguments[0] := @LobbySteamID;
    Arguments[1] := @MemberSteamID;
    Arguments[2] := @Success;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[38]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FD4D4 }

{ @routine $6FD5C0 _SteamCB_OnLobbyChatUpdate_MS }
procedure _SteamCB_OnLobbyChatUpdate_MS(LobbySteamID: UInt64; UserChangedSteamID: UInt64;
  MakingChangeSteamID: UInt64; ChatMemberStateChange: LongWord); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[39]) then
  begin
    SetLength(Arguments, 4);
    Arguments[0] := @LobbySteamID;
    Arguments[1] := @UserChangedSteamID;
    Arguments[2] := @MakingChangeSteamID;
    Arguments[3] := @ChatMemberStateChange;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[39]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FD5C0 }

{ @routine $6FD6B8 _SteamCB_OnLobbyChatMsg_MS }
procedure _SteamCB_OnLobbyChatMsg_MS(LobbySteamID: UInt64; UserSteamID: UInt64; ChatEntryType: Byte;
  iChatID: LongWord); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[40]) then
  begin
    SetLength(Arguments, 4);
    Arguments[0] := @LobbySteamID;
    Arguments[1] := @UserSteamID;
    Arguments[2] := @ChatEntryType;
    Arguments[3] := @iChatID;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[40]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FD6B8 }

{ @routine $6FD7B0 _SteamCB_OnLobbyGameCreated_MS }
procedure _SteamCB_OnLobbyGameCreated_MS(LobbySteamID: UInt64; GameServerSteamID: UInt64; IP: LongWord;
  usPort: Word); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[41]) then
  begin
    SetLength(Arguments, 4);
    Arguments[0] := @LobbySteamID;
    Arguments[1] := @GameServerSteamID;
    Arguments[2] := @IP;
    Arguments[3] := @usPort;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[41]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FD7B0 }

{ @routine $6FD8A8 _SteamCB_OnLobbyMatchList_MS }
procedure _SteamCB_OnLobbyMatchList_MS(LobbiesMatching: LongWord); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[42]) then
  begin
    SetLength(Arguments, 1);
    Arguments[0] := @LobbiesMatching;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[42]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FD8A8 }

{ @routine $6FD984 _SteamCB_OnLobbyKicked_MS }
procedure _SteamCB_OnLobbyKicked_MS(LobbySteamID: UInt64; AdminSteamID: UInt64; KickedDueToDisconnect: Byte); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[43]) then
  begin
    SetLength(Arguments, 3);
    Arguments[0] := @LobbySteamID;
    Arguments[1] := @AdminSteamID;
    Arguments[2] := @KickedDueToDisconnect;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[43]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FD984 }

{ @routine $6FDA70 _SteamCB_OnLobbyCreated_MS }
procedure _SteamCB_OnLobbyCreated_MS(eResult: TResult; SteamIDLobby: TSteamID); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[44]) then
  begin
    SetLength(Arguments, 2);
    Arguments[0] := @eResult;
    Arguments[1] := @SteamIDLobby;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[44]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FDA70 }

{ @routine $6FDB54 _SteamCB_OnPSNGameBootInviteResult_MS }
procedure _SteamCB_OnPSNGameBootInviteResult_MS(eResult: TResult; LobbySteamID: UInt64); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[45]) then
  begin
    SetLength(Arguments, 2);
    Arguments[0] := @eResult;
    Arguments[1] := @LobbySteamID;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[45]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FDB54 }

{ @routine $6FDC38 _SteamCB_OnFavoritesListAccountsUpdated_MS }
procedure _SteamCB_OnFavoritesListAccountsUpdated_MS(eResult: Integer); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[46]) then
  begin
    SetLength(Arguments, 1);
    Arguments[0] := @eResult;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[46]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FDC38 }

{ @routine $6FDD14 _SteamCB_OnUserStatsReceived }
procedure _SteamCB_OnUserStatsReceived(GameID: UInt64; eResult: TResult; UserSteamID: TSteamID); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[47]) then
  begin
    SetLength(Arguments, 3);
    Arguments[0] := @GameID;
    Arguments[1] := @eResult;
    Arguments[2] := @UserSteamID;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[47]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FDD14 }

{ @routine $6FDE00 _SteamCB_OnUserStatsStored }
procedure _SteamCB_OnUserStatsStored(GameID: UInt64; eResult: Integer); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[48]) then
  begin
    SetLength(Arguments, 2);
    Arguments[0] := @GameID;
    Arguments[1] := @eResult;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[48]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FDE00 }

{ @routine $6FDEE4 _SteamCB_OnUserAchievementStored }
procedure _SteamCB_OnUserAchievementStored(GameID: UInt64; bGroupAchievement: Boolean;
  AchievementName: TAchievementName; CurProgress: LongWord; MaxProgress: LongWord); cdecl;
var
  Text: AnsiString;
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[49]) then
  begin
    SetLength(Arguments, 5);
    Arguments[0] := @GameID;
    Arguments[1] := @bGroupAchievement;
    Text := AchievementName;
    Arguments[2] := @Text;
    Arguments[3] := @CurProgress;
    Arguments[4] := @MaxProgress;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[49]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FDEE4 }

{ @routine $6FE028 _SteamCB_OnLeaderboardFindResult }
procedure _SteamCB_OnLeaderboardFindResult(SteamLeaderboard: UInt64; LeaderboardFod: Byte); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[50]) then
  begin
    SetLength(Arguments, 2);
    Arguments[0] := @SteamLeaderboard;
    Arguments[1] := @LeaderboardFod;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[50]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FE028 }

{ @routine $6FE10C _SteamCB_OnLeaderboardScoresDownloaded }
procedure _SteamCB_OnLeaderboardScoresDownloaded(SteamLeaderboard: UInt64; SteamLeaderboardEntries: UInt64;
  EntryCount: Integer); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[51]) then
  begin
    SetLength(Arguments, 3);
    Arguments[0] := @SteamLeaderboard;
    Arguments[1] := @SteamLeaderboardEntries;
    Arguments[2] := @EntryCount;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[51]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FE10C }

{ @routine $6FE1F8 _SteamCB_OnLeaderboardScoreUploaded }
procedure _SteamCB_OnLeaderboardScoreUploaded(Success: Byte; SteamLeaderboard: UInt64; Score: Integer;
  ScoreChanged: Byte; GlobalRankNew: Integer; GlobalRankPrevious: Integer); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[52]) then
  begin
    SetLength(Arguments, 6);
    Arguments[0] := @Success;
    Arguments[1] := @SteamLeaderboard;
    Arguments[2] := @Score;
    Arguments[3] := @ScoreChanged;
    Arguments[4] := @GlobalRankNew;
    Arguments[5] := @GlobalRankPrevious;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[52]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FE1F8 }

{ @routine $6FE308 _SteamCB_OnNumberOfCurrentPlayers }
procedure _SteamCB_OnNumberOfCurrentPlayers(Success: Byte; cPlayers: Integer); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[53]) then
  begin
    SetLength(Arguments, 2);
    Arguments[0] := @Success;
    Arguments[1] := @cPlayers;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[53]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FE308 }

{ @routine $6FE3EC _SteamCB_OnUserStatsUnloaded }
procedure _SteamCB_OnUserStatsUnloaded(steamIDUser: TSteamID); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[54]) then
  begin
    SetLength(Arguments, 1);
    Arguments[0] := @steamIDUser;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[54]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FE3EC }

{ @routine $6FE4C8 _SteamCB_OnUserAchievementIconFetched }
procedure _SteamCB_OnUserAchievementIconFetched(GameID: TGameID; AchievementName: TAchievementName;
  Achieved: Boolean; IconHandle: Integer); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[55]) then
  begin
    SetLength(Arguments, 4);
    Arguments[0] := @GameID;
    Arguments[1] := @AchievementName;
    Arguments[2] := @Achieved;
    Arguments[3] := @IconHandle;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[55]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FE4C8 }

{ @routine $6FE5E4 _SteamCB_OnGlobalAchievementPercentagesReady }
procedure _SteamCB_OnGlobalAchievementPercentagesReady(GameID: UInt64; eResult: Integer); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[56]) then
  begin
    SetLength(Arguments, 2);
    Arguments[0] := @GameID;
    Arguments[1] := @eResult;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[56]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FE5E4 }

{ @routine $6FE6C8 _SteamCB_OnLeaderboardUGCSet }
procedure _SteamCB_OnLeaderboardUGCSet(eResult: TResult; SteamLeaderboard: UInt64); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[57]) then
  begin
    SetLength(Arguments, 2);
    Arguments[0] := @eResult;
    Arguments[1] := @SteamLeaderboard;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[57]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FE6C8 }

{ @routine $6FE7AC _SteamCB_OnGlobalStatsReceived }
procedure _SteamCB_OnGlobalStatsReceived(GameID: UInt64; eResult: Integer); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[58]) then
  begin
    SetLength(Arguments, 2);
    Arguments[0] := @GameID;
    Arguments[1] := @eResult;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[58]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FE7AC }

{ @routine $6FE890 _SteamCB_OnDlcInstalled }
procedure _SteamCB_OnDlcInstalled(AppID: LongWord); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[59]) then
  begin
    SetLength(Arguments, 1);
    Arguments[0] := @AppID;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[59]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FE890 }

{ @routine $6FE96C _SteamCB_OnRegisterActivationCodeResponse }
procedure _SteamCB_OnRegisterActivationCodeResponse(RegisterActivationCodeResult: TResult;
  PackageRegistered: LongWord); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[60]) then
  begin
    SetLength(Arguments, 2);
    Arguments[0] := @RegisterActivationCodeResult;
    Arguments[1] := @PackageRegistered;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[60]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FE96C }

{ @routine $6FEA50 _SteamCB_OnAppProofOfPurchaseKeyResponse }
procedure _SteamCB_OnAppProofOfPurchaseKeyResponse(eResult: TResult; AppID: LongWord; Key: TProofOfPurchaseKey); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[61]) then
  begin
    SetLength(Arguments, 3);
    Arguments[0] := @eResult;
    Arguments[1] := @AppID;
    Arguments[2] := @Key;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[61]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FEA50 }

{ @routine $6FEB54 _SteamCB_OnNewLaunchQueryParameters }
procedure _SteamCB_OnNewLaunchQueryParameters; cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[62]) then
  begin
    SetLength(Arguments, 0);

    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[62]), Arguments);
  end;
end;
{ @end $6FEB54 }

{ @routine $6FEC18 _SteamCB_OnP2PSessionRequest }
procedure _SteamCB_OnP2PSessionRequest(RemoteSteamID: TSteamID); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[63]) then
  begin
    SetLength(Arguments, 1);
    Arguments[0] := @RemoteSteamID;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[63]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FEC18 }

{ @routine $6FECF4 _SteamCB_OnP2PSessionConnectFail }
procedure _SteamCB_OnP2PSessionConnectFail(RemoteSteamID: TSteamID; P2PSessionError: Byte); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[64]) then
  begin
    SetLength(Arguments, 2);
    Arguments[0] := @RemoteSteamID;
    Arguments[1] := @P2PSessionError;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[64]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FECF4 }

{ @routine $6FEDD8 _SteamCB_OnSocketStatusCallback }
procedure _SteamCB_OnSocketStatusCallback(Socket: LongWord; ListenSocket: LongWord; RemoteSteamID: TSteamID;
  SNetSocketState: Integer); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[65]) then
  begin
    SetLength(Arguments, 4);
    Arguments[0] := @Socket;
    Arguments[1] := @ListenSocket;
    Arguments[2] := @RemoteSteamID;
    Arguments[3] := @SNetSocketState;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[65]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FEDD8 }

{ @routine $6FEED0 _SteamCB_OnRemoteStorageAppSyncedClient }
procedure _SteamCB_OnRemoteStorageAppSyncedClient(AppID: LongWord; eResult: Integer; NumDownloads: Integer); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[66]) then
  begin
    SetLength(Arguments, 3);
    Arguments[0] := @AppID;
    Arguments[1] := @eResult;
    Arguments[2] := @NumDownloads;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[66]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FEED0 }

{ @routine $6FEFBC _SteamCB_OnRemoteStorageAppSyncedServer }
procedure _SteamCB_OnRemoteStorageAppSyncedServer(AppID: LongWord; eResult: Integer; NumUploads: Integer); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[67]) then
  begin
    SetLength(Arguments, 3);
    Arguments[0] := @AppID;
    Arguments[1] := @eResult;
    Arguments[2] := @NumUploads;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[67]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FEFBC }

{ @routine $6FF0A8 _SteamCB_OnRemoteStorageAppSyncProgress }
procedure _SteamCB_OnRemoteStorageAppSyncProgress(CurrentFile: TFileName; AppID: LongWord;
  uBytesTransferredThisChk: LongWord; AppPercentComplete: Double; Uploading: Boolean); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[68]) then
  begin
    SetLength(Arguments, 5);
    Arguments[0] := @CurrentFile;
    Arguments[1] := @AppID;
    Arguments[2] := @uBytesTransferredThisChk;
    Arguments[3] := @AppPercentComplete;
    Arguments[4] := @Uploading;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[68]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FF0A8 }

{ @routine $6FF1CC _SteamCB_OnRemoteStorageAppSyncStatusCheck }
procedure _SteamCB_OnRemoteStorageAppSyncStatusCheck(AppID: LongWord; eResult: Integer); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[69]) then
  begin
    SetLength(Arguments, 2);
    Arguments[0] := @AppID;
    Arguments[1] := @eResult;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[69]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FF1CC }

{ @routine $6FF2B0 _SteamCB_OnRemoteStorageConflictResolution }
procedure _SteamCB_OnRemoteStorageConflictResolution(AppID: LongWord; eResult: Integer); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[70]) then
  begin
    SetLength(Arguments, 2);
    Arguments[0] := @AppID;
    Arguments[1] := @eResult;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[70]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FF2B0 }

{ @routine $6FF394 _SteamCB_OnRemoteStorageFileShareResult }
procedure _SteamCB_OnRemoteStorageFileShareResult(eResult: TResult; hFile: UInt64;
  Filename: TFileName); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[71]) then
  begin
    SetLength(Arguments, 3);
    Arguments[0] := @eResult;
    Arguments[1] := @hFile;
    Arguments[2] := @Filename;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[71]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FF394 }

{ @routine $6FF4A4 _SteamCB_OnRemoteStoragePublishFileResult }
procedure _SteamCB_OnRemoteStoragePublishFileResult(eResult: TResult; PublishedFileId: UInt64;
  UserNeedsToAcceptWorkshopLegalAgreement: Boolean); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[72]) then
  begin
    SetLength(Arguments, 3);
    Arguments[0] := @eResult;
    Arguments[1] := @PublishedFileId;
    Arguments[2] := @UserNeedsToAcceptWorkshopLegalAgreement;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[72]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FF4A4 }

{ @routine $6FF590 _SteamCB_OnRemoteStorageDeletePublishedFileResult }
procedure _SteamCB_OnRemoteStorageDeletePublishedFileResult(eResult: TResult; PublishedFileId: UInt64); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[73]) then
  begin
    SetLength(Arguments, 2);
    Arguments[0] := @eResult;
    Arguments[1] := @PublishedFileId;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[73]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FF590 }

{ @routine $6FF674 _SteamCB_OnRemoteStorageEnumerateUserPublishedFilesResult }
procedure _SteamCB_OnRemoteStorageEnumerateUserPublishedFilesResult(eResult: TResult; ResultsReturned: Integer;
  TotalResultCnt: Integer; PublishedFileId: TPublishedFileId); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[74]) then
  begin
    SetLength(Arguments, 4);
    Arguments[0] := @eResult;
    Arguments[1] := @ResultsReturned;
    Arguments[2] := @TotalResultCnt;
    Arguments[3] := @PublishedFileId;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[74]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FF674 }

{ @routine $6FF790 _SteamCB_OnRemoteStorageSubscribePublishedFileResult }
procedure _SteamCB_OnRemoteStorageSubscribePublishedFileResult(eResult: TResult; PublishedFileId: UInt64); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[75]) then
  begin
    SetLength(Arguments, 2);
    Arguments[0] := @eResult;
    Arguments[1] := @PublishedFileId;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[75]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FF790 }

{ @routine $6FF874 _SteamCB_OnRemoteStorageEnumerateUserSubscribedFilesResult }
procedure _SteamCB_OnRemoteStorageEnumerateUserSubscribedFilesResult(eResult: TResult; ResultsReturned: Integer;
  TotalResultCnt: Integer; PublishedFileId: TPublishedFileId; RTimeSubscribed: TRTimeData); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[76]) then
  begin
    SetLength(Arguments, 5);
    Arguments[0] := @eResult;
    Arguments[1] := @ResultsReturned;
    Arguments[2] := @TotalResultCnt;
    Arguments[3] := @PublishedFileId;
    Arguments[4] := @RTimeSubscribed;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[76]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FF874 }

{ @routine $6FF9AC _SteamCB_OnRemoteStorageUnsubscribePublishedFileResult }
procedure _SteamCB_OnRemoteStorageUnsubscribePublishedFileResult(eResult: TResult; PublishedFileId: UInt64); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[77]) then
  begin
    SetLength(Arguments, 2);
    Arguments[0] := @eResult;
    Arguments[1] := @PublishedFileId;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[77]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FF9AC }

{ @routine $6FFA90 _SteamCB_OnRemoteStorageUpdatePublishedFileResult }
procedure _SteamCB_OnRemoteStorageUpdatePublishedFileResult(eResult: TResult; PublishedFileId: UInt64;
  UserNeedsToAcceptWorkshopLegalAgreement: Boolean); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[78]) then
  begin
    SetLength(Arguments, 3);
    Arguments[0] := @eResult;
    Arguments[1] := @PublishedFileId;
    Arguments[2] := @UserNeedsToAcceptWorkshopLegalAgreement;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[78]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FFA90 }

{ @routine $6FFB7C _SteamCB_OnRemoteStorageDownloadUGCResult }
procedure _SteamCB_OnRemoteStorageDownloadUGCResult(eResult: TResult; hFile: UInt64; AppID: LongWord;
  SizeInBytes: Integer; Filename: TFileName; OwnerSteamID: UInt64); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[79]) then
  begin
    SetLength(Arguments, 6);
    Arguments[0] := @eResult;
    Arguments[1] := @hFile;
    Arguments[2] := @AppID;
    Arguments[3] := @SizeInBytes;
    Arguments[4] := @Filename;
    Arguments[5] := @OwnerSteamID;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[79]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FFB7C }

{ @routine $6FFCAC _SteamCB_OnRemoteStorageGetPublishedFileDetailsResult }
procedure _SteamCB_OnRemoteStorageGetPublishedFileDetailsResult(eResult: TResult; PublishedFileId: UInt64;
  CreatorAppID: LongWord; ConsumerAppID: LongWord; Title: TTitle; Description: TDescription; hFile: UInt64;
  PreviewFile: UInt64; OwnerSteamID: UInt64; rtimeCreated: LongWord; rtimeUpdated: LongWord;
  eVisibility: Integer; Banned: Boolean; Tags: TTags; TagsTrcated: Boolean; Filename: TFileName;
  FileSize: Integer; PreviewFileSize: Integer; URL: TURL; FileType: Integer; AcceptedForUse: Boolean); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[80]) then
  begin
    SetLength(Arguments, 21);
    Arguments[0] := @eResult;
    Arguments[1] := @PublishedFileId;
    Arguments[2] := @CreatorAppID;
    Arguments[3] := @ConsumerAppID;
    Arguments[4] := @Title;
    Arguments[5] := @Description;
    Arguments[6] := @hFile;
    Arguments[7] := @PreviewFile;
    Arguments[8] := @OwnerSteamID;
    Arguments[9] := @rtimeCreated;
    Arguments[10] := @rtimeUpdated;
    Arguments[11] := @eVisibility;
    Arguments[12] := @Banned;
    Arguments[13] := @Tags;
    Arguments[14] := @TagsTrcated;
    Arguments[15] := @Filename;
    Arguments[16] := @FileSize;
    Arguments[17] := @PreviewFileSize;
    Arguments[18] := @URL;
    Arguments[19] := @FileType;
    Arguments[20] := @AcceptedForUse;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[80]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FFCAC }

{ @routine $6FFEC4 _SteamCB_OnRemoteStorageEnumerateWorkshopFilesResult }
procedure _SteamCB_OnRemoteStorageEnumerateWorkshopFilesResult(eResult: TResult; ResultsReturned: Integer;
  TotalResultCnt: Integer; PublishedFileId: TPublishedFileId; Score: TScore; AppID: LongWord;
  StartIndex: LongWord); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[81]) then
  begin
    SetLength(Arguments, 7);
    Arguments[0] := @eResult;
    Arguments[1] := @ResultsReturned;
    Arguments[2] := @TotalResultCnt;
    Arguments[3] := @PublishedFileId;
    Arguments[4] := @Score;
    Arguments[5] := @AppID;
    Arguments[6] := @StartIndex;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[81]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $6FFEC4 }

{ @routine $700010 _SteamCB_OnRemoteStorageGetPublishedItemVoteDetailsResult }
procedure _SteamCB_OnRemoteStorageGetPublishedItemVoteDetailsResult(eResult: TResult; PublishedFileId: UInt64;
  VotesFor: Integer; VotesAgainst: Integer; Reports: Integer; Score: Single); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[82]) then
  begin
    SetLength(Arguments, 6);
    Arguments[0] := @eResult;
    Arguments[1] := @PublishedFileId;
    Arguments[2] := @VotesFor;
    Arguments[3] := @VotesAgainst;
    Arguments[4] := @Reports;
    Arguments[5] := @Score;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[82]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $700010 }

{ @routine $700120 _SteamCB_OnRemoteStoragePublishedFileSubscribed }
procedure _SteamCB_OnRemoteStoragePublishedFileSubscribed(PublishedFileId: UInt64; AppID: LongWord); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[83]) then
  begin
    SetLength(Arguments, 2);
    Arguments[0] := @PublishedFileId;
    Arguments[1] := @AppID;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[83]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $700120 }

{ @routine $700204 _SteamCB_OnRemoteStoragePublishedFileUnsubscribed }
procedure _SteamCB_OnRemoteStoragePublishedFileUnsubscribed(PublishedFileId: UInt64; AppID: LongWord); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[84]) then
  begin
    SetLength(Arguments, 2);
    Arguments[0] := @PublishedFileId;
    Arguments[1] := @AppID;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[84]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $700204 }

{ @routine $7002E8 _SteamCB_OnRemoteStoragePublishedFileDeleted }
procedure _SteamCB_OnRemoteStoragePublishedFileDeleted(PublishedFileId: UInt64; AppID: LongWord); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[85]) then
  begin
    SetLength(Arguments, 2);
    Arguments[0] := @PublishedFileId;
    Arguments[1] := @AppID;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[85]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $7002E8 }

{ @routine $7003CC _SteamCB_OnRemoteStorageUpdateUserPublishedItemVoteResult }
procedure _SteamCB_OnRemoteStorageUpdateUserPublishedItemVoteResult(eResult: TResult; PublishedFileId: UInt64); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[86]) then
  begin
    SetLength(Arguments, 2);
    Arguments[0] := @eResult;
    Arguments[1] := @PublishedFileId;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[86]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $7003CC }

{ @routine $7004B0 _SteamCB_OnRemoteStorageUserVoteDetails }
procedure _SteamCB_OnRemoteStorageUserVoteDetails(eResult: TResult; PublishedFileId: UInt64; eVote: Integer); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[87]) then
  begin
    SetLength(Arguments, 3);
    Arguments[0] := @eResult;
    Arguments[1] := @PublishedFileId;
    Arguments[2] := @eVote;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[87]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $7004B0 }

{ @routine $70059C _SteamCB_OnRemoteStorageEnumerateUserSharedWorkshopFilesResult }
procedure _SteamCB_OnRemoteStorageEnumerateUserSharedWorkshopFilesResult(eResult: TResult;
  ResultsReturned: Integer; TotalResultCount: Integer; PublishedFileId: TPublishedFileId); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[88]) then
  begin
    SetLength(Arguments, 4);
    Arguments[0] := @eResult;
    Arguments[1] := @ResultsReturned;
    Arguments[2] := @TotalResultCount;
    Arguments[3] := @PublishedFileId;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[88]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $70059C }

{ @routine $7006B8 _SteamCB_OnRemoteStorageSetUserPublishedFileActionResult }
procedure _SteamCB_OnRemoteStorageSetUserPublishedFileActionResult(eResult: TResult; PublishedFileId: UInt64;
  eAction: Integer); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[89]) then
  begin
    SetLength(Arguments, 3);
    Arguments[0] := @eResult;
    Arguments[1] := @PublishedFileId;
    Arguments[2] := @eAction;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[89]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $7006B8 }

{ @routine $7007A4 _SteamCB_OnRemoteStorageEnumeratePublishedFilesByUserActionResult }
procedure _SteamCB_OnRemoteStorageEnumeratePublishedFilesByUserActionResult(eResult: TResult; eAction: Integer;
  ResultsReturned: Integer; TotalResultCnt: Integer; PublishedFileId: TPublishedFileId;
  rtimeUpdated: TRTimeData); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[90]) then
  begin
    SetLength(Arguments, 6);
    Arguments[0] := @eResult;
    Arguments[1] := @eAction;
    Arguments[2] := @ResultsReturned;
    Arguments[3] := @TotalResultCnt;
    Arguments[4] := @PublishedFileId;
    Arguments[5] := @rtimeUpdated;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[90]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $7007A4 }

{ @routine $7008E8 _SteamCB_OnRemoteStoragePublishFileProgress }
procedure _SteamCB_OnRemoteStoragePublishFileProgress(PercentFile: Double; Preview: Boolean); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[91]) then
  begin
    SetLength(Arguments, 2);
    Arguments[0] := @PercentFile;
    Arguments[1] := @Preview;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[91]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $7008E8 }

{ @routine $7009CC _SteamCB_OnRemoteStoragePublishedFileUpdated }
procedure _SteamCB_OnRemoteStoragePublishedFileUpdated(PublishedFileId: UInt64; AppID: LongWord; hFile: UInt64); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[92]) then
  begin
    SetLength(Arguments, 3);
    Arguments[0] := @PublishedFileId;
    Arguments[1] := @AppID;
    Arguments[2] := @hFile;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[92]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $7009CC }

{ @routine $700AB8 _SteamCB_OnScreenshotReady }
procedure _SteamCB_OnScreenshotReady(LocalHandle: LongWord; eResult: TResult); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[93]) then
  begin
    SetLength(Arguments, 2);
    Arguments[0] := @LocalHandle;
    Arguments[1] := @eResult;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[93]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $700AB8 }

{ @routine $700B9C _SteamCB_OnScreenshotRequested }
procedure _SteamCB_OnScreenshotRequested; cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[94]) then
  begin
    SetLength(Arguments, 0);

    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[94]), Arguments);
  end;
end;
{ @end $700B9C }

{ @routine $700C60 _SteamCB_OnHTTPRequestCompleted }
procedure _SteamCB_OnHTTPRequestCompleted(Request: LongWord; ContextValue: UInt64; RequestSuccessful: Boolean;
  eStatusCode: Integer); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[95]) then
  begin
    SetLength(Arguments, 4);
    Arguments[0] := @Request;
    Arguments[1] := @ContextValue;
    Arguments[2] := @RequestSuccessful;
    Arguments[3] := @eStatusCode;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[95]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $700C60 }

{ @routine $700D58 _SteamCB_OnHTTPRequestHeadersReceived }
procedure _SteamCB_OnHTTPRequestHeadersReceived(Request: LongWord; ContextValue: UInt64); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[96]) then
  begin
    SetLength(Arguments, 2);
    Arguments[0] := @Request;
    Arguments[1] := @ContextValue;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[96]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $700D58 }

{ @routine $700E3C _SteamCB_OnHTTPRequestDataReceived }
procedure _SteamCB_OnHTTPRequestDataReceived(Request: LongWord; ContextValue: UInt64; Offset: LongWord;
  BytesReceived: LongWord); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[97]) then
  begin
    SetLength(Arguments, 4);
    Arguments[0] := @Request;
    Arguments[1] := @ContextValue;
    Arguments[2] := @Offset;
    Arguments[3] := @BytesReceived;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[97]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $700E3C }

{ @routine $700F34 _SteamCB_OnSteamUnifiedMessagesSendMethodResult }
procedure _SteamCB_OnSteamUnifiedMessagesSendMethodResult(Handle: UInt64; Context: UInt64; eResult: TResult;
  ResponseSize: LongWord); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[98]) then
  begin
    SetLength(Arguments, 4);
    Arguments[0] := @Handle;
    Arguments[1] := @Context;
    Arguments[2] := @eResult;
    Arguments[3] := @ResponseSize;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[98]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $700F34 }

{ @routine $70102C _SteamCB_OnSteamUGCQueryCompleted }
procedure _SteamCB_OnSteamUGCQueryCompleted(Handle: UInt64; eResult: TResult; NumResultsReturned: LongWord;
  TotalMatchingResults: LongWord; CachedData: Boolean); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[99]) then
  begin
    SetLength(Arguments, 5);
    Arguments[0] := @Handle;
    Arguments[1] := @eResult;
    Arguments[2] := @NumResultsReturned;
    Arguments[3] := @TotalMatchingResults;
    Arguments[4] := @CachedData;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[99]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $70102C }

{ @routine $701130 _SteamCB_OnSteamUGCRequestUGCDetailsResult }
procedure _SteamCB_OnSteamUGCRequestUGCDetailsResult(Details: TSteamUGCDetails; CachedData: Boolean); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[100]) then
  begin
    SetLength(Arguments, 2);
    Arguments[0] := @Details;
    Arguments[1] := @CachedData;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[100]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $701130 }

{ @routine $701218 _SteamCB_OnCreateItemResult }
procedure _SteamCB_OnCreateItemResult(eResult: TResult; PublishedFileId: UInt64;
  bUserNeedsToAcceptWorkshopLegalAgreement: Boolean); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[101]) then
  begin
    SetLength(Arguments, 3);
    Arguments[0] := @eResult;
    Arguments[1] := @PublishedFileId;
    Arguments[2] := @bUserNeedsToAcceptWorkshopLegalAgreement;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[101]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $701218 }

{ @routine $701304 _SteamCB_OnSubmitItemUpdateResult }
procedure _SteamCB_OnSubmitItemUpdateResult(eResult: TResult; bUserNeedsToAcceptWorkshopLegalAgreement: Boolean); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[102]) then
  begin
    SetLength(Arguments, 2);
    Arguments[0] := @eResult;
    Arguments[1] := @bUserNeedsToAcceptWorkshopLegalAgreement;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[102]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $701304 }

{ @routine $7013E8 _SteamCB_OnItemInstalled }
procedure _SteamCB_OnItemInstalled(AppID: LongWord; PublishedFileId: UInt64); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[103]) then
  begin
    SetLength(Arguments, 2);
    Arguments[0] := @AppID;
    Arguments[1] := @PublishedFileId;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[103]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $7013E8 }

{ @routine $7014CC _SteamCB_OnSteamAppInstalled }
procedure _SteamCB_OnSteamAppInstalled(AppID: LongWord); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[104]) then
  begin
    SetLength(Arguments, 1);
    Arguments[0] := @AppID;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[104]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $7014CC }

{ @routine $7015A8 _SteamCB_OnSteamAppUninstalled }
procedure _SteamCB_OnSteamAppUninstalled(AppID: LongWord); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[105]) then
  begin
    SetLength(Arguments, 1);
    Arguments[0] := @AppID;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[105]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $7015A8 }

{ @routine $701684 _SteamCB_OnPlaybackStatusHasChanged }
procedure _SteamCB_OnPlaybackStatusHasChanged; cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[106]) then
  begin
    SetLength(Arguments, 0);

    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[106]), Arguments);
  end;
end;
{ @end $701684 }

{ @routine $701748 _SteamCB_OnVolumeHasChanged }
procedure _SteamCB_OnVolumeHasChanged(NewVolume: Single); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[107]) then
  begin
    SetLength(Arguments, 1);
    Arguments[0] := @NewVolume;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[107]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $701748 }

{ @routine $701824 _SteamCB_OnMusicPlayerRemoteWillActivate }
procedure _SteamCB_OnMusicPlayerRemoteWillActivate; cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[108]) then
  begin
    SetLength(Arguments, 0);

    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[108]), Arguments);
  end;
end;
{ @end $701824 }

{ @routine $7018E8 _SteamCB_OnMusicPlayerRemoteWillDeactivate }
procedure _SteamCB_OnMusicPlayerRemoteWillDeactivate; cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[109]) then
  begin
    SetLength(Arguments, 0);

    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[109]), Arguments);
  end;
end;
{ @end $7018E8 }

{ @routine $7019AC _SteamCB_OnMusicPlayerRemoteToFront }
procedure _SteamCB_OnMusicPlayerRemoteToFront; cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[110]) then
  begin
    SetLength(Arguments, 0);

    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[110]), Arguments);
  end;
end;
{ @end $7019AC }

{ @routine $701A70 _SteamCB_OnMusicPlayerWillQuit }
procedure _SteamCB_OnMusicPlayerWillQuit; cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[111]) then
  begin
    SetLength(Arguments, 0);

    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[111]), Arguments);
  end;
end;
{ @end $701A70 }

{ @routine $701B34 _SteamCB_OnMusicPlayerWantsPlay }
procedure _SteamCB_OnMusicPlayerWantsPlay; cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[112]) then
  begin
    SetLength(Arguments, 0);

    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[112]), Arguments);
  end;
end;
{ @end $701B34 }

{ @routine $701BF8 _SteamCB_OnMusicPlayerWantsPause }
procedure _SteamCB_OnMusicPlayerWantsPause; cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[113]) then
  begin
    SetLength(Arguments, 0);

    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[113]), Arguments);
  end;
end;
{ @end $701BF8 }

{ @routine $701CBC _SteamCB_OnMusicPlayerWantsPlayPrevious }
procedure _SteamCB_OnMusicPlayerWantsPlayPrevious; cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[114]) then
  begin
    SetLength(Arguments, 0);

    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[114]), Arguments);
  end;
end;
{ @end $701CBC }

{ @routine $701D80 _SteamCB_OnMusicPlayerWantsPlayNext }
procedure _SteamCB_OnMusicPlayerWantsPlayNext; cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[115]) then
  begin
    SetLength(Arguments, 0);

    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[115]), Arguments);
  end;
end;
{ @end $701D80 }

{ @routine $701E44 _SteamCB_OnMusicPlayerWantsShuffled }
procedure _SteamCB_OnMusicPlayerWantsShuffled(Shuffled: Boolean); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[116]) then
  begin
    SetLength(Arguments, 1);
    Arguments[0] := @Shuffled;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[116]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $701E44 }

{ @routine $701F20 _SteamCB_OnMusicPlayerWantsLooped }
procedure _SteamCB_OnMusicPlayerWantsLooped(Looped: Boolean); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[117]) then
  begin
    SetLength(Arguments, 1);
    Arguments[0] := @Looped;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[117]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $701F20 }

{ @routine $701FFC _SteamCB_OnMusicPlayerWantsVolume }
procedure _SteamCB_OnMusicPlayerWantsVolume(NewVolume: Single); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[118]) then
  begin
    SetLength(Arguments, 1);
    Arguments[0] := @NewVolume;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[118]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $701FFC }

{ @routine $7020D8 _SteamCB_OnMusicPlayerSelectsQueueEntry }
procedure _SteamCB_OnMusicPlayerSelectsQueueEntry(ID: Integer); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[119]) then
  begin
    SetLength(Arguments, 1);
    Arguments[0] := @ID;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[119]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $7020D8 }

{ @routine $7021B4 _SteamCB_OnMusicPlayerSelectsPlaylistEntry }
procedure _SteamCB_OnMusicPlayerSelectsPlaylistEntry(ID: Integer); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[120]) then
  begin
    SetLength(Arguments, 1);
    Arguments[0] := @ID;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[120]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $7021B4 }

{ @routine $702290 _SteamCB_OnIPCountry }
procedure _SteamCB_OnIPCountry; cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[121]) then
  begin
    SetLength(Arguments, 0);

    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[121]), Arguments);
  end;
end;
{ @end $702290 }

{ @routine $702354 _SteamCB_OnLowBatteryPower }
procedure _SteamCB_OnLowBatteryPower(MinutesBatteryLeft: Byte); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[122]) then
  begin
    SetLength(Arguments, 1);
    Arguments[0] := @MinutesBatteryLeft;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[122]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $702354 }

{ @routine $702430 _SteamCB_OnSteamAPICallCompleted }
procedure _SteamCB_OnSteamAPICallCompleted(AsyncCall: UInt64); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[123]) then
  begin
    SetLength(Arguments, 1);
    Arguments[0] := @AsyncCall;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[123]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $702430 }

{ @routine $70250C _SteamCB_OnSteamShutdown }
procedure _SteamCB_OnSteamShutdown; cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[124]) then
  begin
    SetLength(Arguments, 0);

    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[124]), Arguments);
  end;
end;
{ @end $70250C }

{ @routine $7025D0 _SteamCB_OnCheckFileSignature }
procedure _SteamCB_OnCheckFileSignature(CheckFileSignature: Integer); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[125]) then
  begin
    SetLength(Arguments, 1);
    Arguments[0] := @CheckFileSignature;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[125]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $7025D0 }

{ @routine $7026AC _SteamCB_OnGamepadTextInputDismissed }
procedure _SteamCB_OnGamepadTextInputDismissed(Submitted: Boolean; SubmittedText: LongWord); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[126]) then
  begin
    SetLength(Arguments, 2);
    Arguments[0] := @Submitted;
    Arguments[1] := @SubmittedText;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[126]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $7026AC }

{ @routine $702790 _SteamCB_OnPersonaStateChange }
procedure _SteamCB_OnPersonaStateChange(SteamID: UInt64; ChangeFlags: Integer); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[127]) then
  begin
    SetLength(Arguments, 2);
    Arguments[0] := @SteamID;
    Arguments[1] := @ChangeFlags;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[127]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $702790 }

{ @routine $702874 _SteamCB_OnGameOverlayActivated }
procedure _SteamCB_OnGameOverlayActivated(Active: Byte); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[128]) then
  begin
    SetLength(Arguments, 1);
    Arguments[0] := @Active;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[128]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $702874 }

{ @routine $702950 _SteamCB_OnGameServerChangeRequested }
procedure _SteamCB_OnGameServerChangeRequested(Server: TText64; Password: TText64); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[129]) then
  begin
    SetLength(Arguments, 2);
    Arguments[0] := @Server;
    Arguments[1] := @Password;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[129]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $702950 }

{ @routine $702A60 _SteamCB_OnGameLobbyJoinRequested }
procedure _SteamCB_OnGameLobbyJoinRequested(LobbySteamID: TSteamID; FriendSteamID: TSteamID); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[130]) then
  begin
    SetLength(Arguments, 2);
    Arguments[0] := @LobbySteamID;
    Arguments[1] := @FriendSteamID;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[130]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $702A60 }

{ @routine $702B44 _SteamCB_OnAvatarImageLoaded }
procedure _SteamCB_OnAvatarImageLoaded(SteamID: TSteamID; iImage: Integer; iWide: Integer; iTall: Integer); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[131]) then
  begin
    SetLength(Arguments, 4);
    Arguments[0] := @SteamID;
    Arguments[1] := @iImage;
    Arguments[2] := @iWide;
    Arguments[3] := @iTall;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[131]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $702B44 }

{ @routine $702C3C _SteamCB_OnClanOfficerListResponse }
procedure _SteamCB_OnClanOfficerListResponse(ClanSteamID: TSteamID; OfficersCount: Integer; Success: Byte); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[132]) then
  begin
    SetLength(Arguments, 3);
    Arguments[0] := @ClanSteamID;
    Arguments[1] := @OfficersCount;
    Arguments[2] := @Success;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[132]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $702C3C }

{ @routine $702D28 _SteamCB_OnFriendRichPresenceUpdate }
procedure _SteamCB_OnFriendRichPresenceUpdate(FriendSteamID: TSteamID; AppID: LongWord); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[133]) then
  begin
    SetLength(Arguments, 2);
    Arguments[0] := @FriendSteamID;
    Arguments[1] := @AppID;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[133]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $702D28 }

{ @routine $702E0C _SteamCB_OnGameRichPresenceJoinRequested }
procedure _SteamCB_OnGameRichPresenceJoinRequested(FriendSteamID: TSteamID; Connect: TConnectData); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[134]) then
  begin
    SetLength(Arguments, 2);
    Arguments[0] := @FriendSteamID;
    Arguments[1] := @Connect;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[134]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $702E0C }

{ @routine $702F10 _SteamCB_OnGameConnectedClanChatMsg }
procedure _SteamCB_OnGameConnectedClanChatMsg(ClanChatSteamID: TSteamID; UserSteamID: TSteamID;
  MessageID: Integer); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[135]) then
  begin
    SetLength(Arguments, 3);
    Arguments[0] := @ClanChatSteamID;
    Arguments[1] := @UserSteamID;
    Arguments[2] := @MessageID;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[135]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $702F10 }

{ @routine $702FFC _SteamCB_OnGameConnectedChatJoin }
procedure _SteamCB_OnGameConnectedChatJoin(ClanChatSteamID: TSteamID; SUserteamID: TSteamID); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[136]) then
  begin
    SetLength(Arguments, 2);
    Arguments[0] := @ClanChatSteamID;
    Arguments[1] := @SUserteamID;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[136]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $702FFC }

{ @routine $7030E0 _SteamCB_OnGameConnectedChatLeave }
procedure _SteamCB_OnGameConnectedChatLeave(ClanChatSteamID: TSteamID; UserSteamID: TSteamID; Kicked: Boolean;
  Dropped: Boolean); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[137]) then
  begin
    SetLength(Arguments, 4);
    Arguments[0] := @ClanChatSteamID;
    Arguments[1] := @UserSteamID;
    Arguments[2] := @Kicked;
    Arguments[3] := @Dropped;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[137]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $7030E0 }

{ @routine $7031D8 _SteamCB_OnDownloadClanActivityCountsResult }
procedure _SteamCB_OnDownloadClanActivityCountsResult(Success: Boolean); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[138]) then
  begin
    SetLength(Arguments, 1);
    Arguments[0] := @Success;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[138]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $7031D8 }

{ @routine $7032B4 _SteamCB_OnJoinClanChatRoomCompletionResult }
procedure _SteamCB_OnJoinClanChatRoomCompletionResult(ClanChatSteamID: TSteamID; ChatRoomEnterResponse: Integer); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[139]) then
  begin
    SetLength(Arguments, 2);
    Arguments[0] := @ClanChatSteamID;
    Arguments[1] := @ChatRoomEnterResponse;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[139]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $7032B4 }

{ @routine $703398 _SteamCB_OnGameConnectedFriendChatMsg }
procedure _SteamCB_OnGameConnectedFriendChatMsg(UserSteamID: TSteamID; iMessageID: Integer); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[140]) then
  begin
    SetLength(Arguments, 2);
    Arguments[0] := @UserSteamID;
    Arguments[1] := @iMessageID;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[140]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $703398 }

{ @routine $70347C _SteamCB_OnFriendsGetFollowerCount }
procedure _SteamCB_OnFriendsGetFollowerCount(eResult: TResult; SteamID: TSteamID; Count: Integer); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[141]) then
  begin
    SetLength(Arguments, 3);
    Arguments[0] := @eResult;
    Arguments[1] := @SteamID;
    Arguments[2] := @Count;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[141]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $70347C }

{ @routine $703568 _SteamCB_OnFriendsIsFollowing }
procedure _SteamCB_OnFriendsIsFollowing(eResult: TResult; SteamID: TSteamID; IsFollowing: Boolean); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[142]) then
  begin
    SetLength(Arguments, 3);
    Arguments[0] := @eResult;
    Arguments[1] := @SteamID;
    Arguments[2] := @IsFollowing;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[142]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $703568 }

{ @routine $703654 _SteamCB_OnFriendsEnumerateFollowingList }
procedure _SteamCB_OnFriendsEnumerateFollowingList(eResult: TResult; Followers: TFollowers;
  ResultsReturned: Integer; TotalResultCnt: Integer); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[143]) then
  begin
    SetLength(Arguments, 4);
    Arguments[0] := @eResult;
    Arguments[1] := @Followers;
    Arguments[2] := @ResultsReturned;
    Arguments[3] := @TotalResultCnt;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[143]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $703654 }

{ @routine $703770 _SteamCB_OnSetPersonaNameResponse }
procedure _SteamCB_OnSetPersonaNameResponse(Success: Boolean; LocalSuccess: Boolean; result: Integer); cdecl;
var
  Arguments: array of Pointer;
begin
  if Assigned(gSteamCallbacksManager) and Assigned(gSteamCallbacksManager.ScriptCallbacks.Data^[144]) then
  begin
    SetLength(Arguments, 3);
    Arguments[0] := @Success;
    Arguments[1] := @LocalSuccess;
    Arguments[2] := @result;
    CallScriptProc(PtrInt(gSteamCallbacksManager.ScriptCallbacks.Data^[144]), Arguments);
    Arguments := nil;
  end;
end;
{ @end $703770 }

{ @routine $703830 _Workshop_OnSteamUGCRequestUGCDetailsResult }
procedure _Workshop_OnSteamUGCRequestUGCDetailsResult(Details: TSteamUGCDetails; Cached: Boolean); cdecl;
var
  Item: TOSWModLib;
begin
  Item := vApplicationFileIO.FMods.FindMod(Details.PublishedID);
  if (Item <> nil) and (Item.FData <> nil) then
  begin
    Item.FData.FPublishedFileID := Details.PublishedID;
    Item.FData.FCreatorAppID := Details.CreatorAppID;
    Item.FData.FConsumerAppID := Details.ConsumerAppID;
    Item.FData.FTitle := Trim(StrPas(@Details.Title[0]));
    Item.FData.FDescription := Trim(StrPas(@Details.Description[0]));
    Item.FData.FOwnerID := Details.OwnerID;
    Item.FData.FTimeCreated := Details.TimeCreated;
    Item.FData.FTimeUpdated := Details.TimeUpdated;
    Item.FData.FVisibility := Details.Visibility;
    Item.FData.FBanned := Details.Banned;
    Item.FData.FTags.CommaText := Trim(StrPas(@Details.Tags[0]));
    Item.FData.FFileName := Trim(StrPas(@Details.FileName[0]));
    Item.FData.FFileSize := Details.FileSize;
    Item.FData.FPreviewFileSize := Details.PreviewFileSize;
    Item.FData.FURL := Trim(StrPas(@Details.URL[0]));
    Item.FData.FFileType := Details.FileType;
    Item.FData.FAccepted := Details.Accepted;
    if not Item.ExistDat then Item.SaveDat;
  end;
  if gSteamCallbacksManager <> nil then gSteamCallbacksManager.CallbackWorkshop(weOnSteamUGCRequestUGCDetailsResult, TResult(0));
end;
{ @end $703830 }

{ @routine $703A08 _Workshop_OnCreateItemResult }
procedure _Workshop_OnCreateItemResult(Status: TResult; ID: UInt64; AgreementRequired: Boolean); cdecl;
var
  Item: TOSWModLib;
begin
  if (gSteamCallbacksManager <> nil) and (gSteamCallbacksManager.CreateItem <> nil) then
  begin
    Item := gSteamCallbacksManager.CreateItem;
    gSteamCallbacksManager.CreateItem := nil;
    // The release build retains these tests with empty handlers.
    case Status of
      k_EResultTimeout, k_EResultNotLoggedOn, k_EResultInsufficientPrivilege: ;
    end;
    if AgreementRequired then ;
    if Status = k_EResultOK then
    begin
      Item.GetOrCreate(ID);
      Item.FData.FOwnerID := UInt64(SteamUser_GetSteamID());
      Item.SaveDat;
      gSteamCallbacksManager.UploadWorkshopItem(Item);
    end;
    gSteamCallbacksManager.CallbackWorkshop(weOnCreateItemResult, Status);
  end;
end;
{ @end $703A08 }

{ @routine $703AA0 _Workshop_OnSubmitItemUpdateResult }
procedure _Workshop_OnSubmitItemUpdateResult(Status: TResult; AgreementRequired: Boolean); cdecl;
begin
  if (Status = k_EResultOK) and (gSteamCallbacksManager <> nil) and (gSteamCallbacksManager.UploadItem <> nil) then
    gSteamCallbacksManager.UploadItem.SaveDat;
  if gSteamCallbacksManager <> nil then
  begin
    gSteamCallbacksManager.UpdateHandle := 0;
    gSteamCallbacksManager.UploadItem := nil;
    gSteamCallbacksManager.CallbackWorkshop(weOnSubmitItemUpdateResult, Status);
  end;
end;
{ @end $703AA0 }

{ @routine $703B14 SteamWarningMessageHookToLog }
procedure SteamWarningMessageHookToLog(Severity: Integer; Text: PChar); cdecl;
begin
  {$IFNDEF UTILITY}
  if Severity = 0 then Log('[Steamwrap - Info] ' + AnsiString(Text))
  else Log('[Steamwra - Warning] ' + AnsiString(Text));
  {$ENDIF}
end;
{ @end $703B14 }

function SteamwrapInitSafe(libname: AnsiString; var error: Integer): Boolean;
begin
  try
    error := 1;
    Result := False;
    SteamInitialized := False;
    FreeSteamCallbacksManager;
    error := 2;
    if not IsSteamwrapLoaded and not InitSteamWrap(libname) then Exit;
    error := 3;
    if not Assigned(System_InitWrapper) then Exit;
    error := 4;
    if not System_InitWrapper() then Exit;
    error := 5;
    GetOrCreateSteamCallbacksManager(nil);
    SteamInitialized := True;
    error := 0;
    Result := True;
  except
    Result := False;
  end;
end;

procedure SteamwrapFree;
begin
  SteamInitialized := False;
  FreeSteamCallbacksManager;
  if Assigned(System_ShutdownWrapper) then System_ShutdownWrapper();
  FreeSteamWrap;
end;

{ @routine $703BE8 IsSteamRunning }
function IsSteamRunning: Boolean;
begin
  if Assigned(System_IsSteamRunning) then Result := SteamInitialized else Result := False;
end;
{ @end $703BE8 }

{ @routine $703BFC SteamCallbacksManager }
function SteamCallbacksManager: TSteamCallbacksManager;
begin
  Result := gSteamCallbacksManager;
end;
{ @end $703BFC }

{ @routine $703C04 GetOrCreateSteamCallbacksManager }
function GetOrCreateSteamCallbacksManager(Cadencer: TOSWCadencer): TSteamCallbacksManager;
begin
  if (gSteamCallbacksManager = nil) and (Assigned(gProject) or Assigned(Cadencer)) then
  begin
    gSteamCallbacksManager := TSteamCallbacksManager.Create(nil);
    if Assigned(Cadencer) then
      gSteamCallbacksManager.SetCadencer(Cadencer)
    else
      gSteamCallbacksManager.SetCadencer(gProject.FCadencer);
  end
  {$IFDEF FPC}{$IFNDEF LINUX}
  else if (gSteamCallbacksManager <> nil) and (gSteamCallbacksManager.Cadencer = nil) then
  begin
    if Assigned(Cadencer) then
      gSteamCallbacksManager.SetCadencer(Cadencer)
    else if Assigned(gProject) then
      gSteamCallbacksManager.SetCadencer(gProject.FCadencer);
  end
  {$ENDIF}{$ENDIF};
  Result := gSteamCallbacksManager;
end;
{ @end $703C04 }

{ @routine $703C60 FreeSteamCallbacksManager }
procedure FreeSteamCallbacksManager;
begin
  if gSteamCallbacksManager <> nil then OSWCrossPlatform.FreeAndNil(gSteamCallbacksManager);
end;
{ @end $703C60 }

{ @routine $703C74 GetSteamCallbacksManagerProgFunc }
function GetSteamCallbacksManagerProgFunc: AnsiString;
begin
  if Assigned(gSteamCallbacksManager) then
    Result := gSteamCallbacksManager.GetProgFunc;
end;
{ @end $703C74 }

{ @routine $703C90 SetSteamCallbacksManagerProgFunc }
procedure SetSteamCallbacksManagerProgFunc(const Name: AnsiString);
begin
  if Assigned(gSteamCallbacksManager) then
    gSteamCallbacksManager.SetProgFunc(Name);
end;
{ @end $703C90 }

procedure SetSteamCallbacksManagerAddrFunc(Index: Integer; Address: Pointer);
begin
  if Assigned(gSteamCallbacksManager) then
    gSteamCallbacksManager.SetupCallFuncs(Index, Address);
end;

function GetSteamCallbacksManagerCadencer: TOSWCadencer;
begin
  if Assigned(gSteamCallbacksManager) then
    Result := gSteamCallbacksManager.Cadencer
  else
    Result := nil;
end;

procedure SetSteamCallbacksManagerCadencer(Value: TOSWCadencer);
begin
  if Assigned(gSteamCallbacksManager) then
    gSteamCallbacksManager.SetCadencer(Value);
end;

{ @routine $703CA8 TSteamCallbacksManager_GetProgFunc }
function TSteamCallbacksManager.GetProgFunc: AnsiString;
begin
  if Assigned(ProgressCallback) then
    Result := ProgressCallback.Name
  else
    Result := '';
end;
{ @end $703CA8 }

{ @routine $703CD0 TSteamCallbacksManager_SetProgFunc }
procedure TSteamCallbacksManager.SetProgFunc(const Name: AnsiString);
begin
  if Name <> '' then
    ProgressCallback := DMScript.GetFunction(Name)
  else
    ProgressCallback := nil;
end;
{ @end $703CD0 }

{ @routine $703CFC TSteamCallbacksManager_SetCadencer }
procedure TSteamCallbacksManager.SetCadencer(Value: TOSWCadencer);
begin
  if Value <> Cadencer then
  begin
    if Assigned(Cadencer) then Cadencer.Unsubscribe(Self);
    Cadencer := Value;
    if Assigned(Cadencer) then Cadencer.Subscribe(Self);
  end;
end;
{ @end $703CFC }

{ @routine $703D28 TSteamCallbacksManager_Notification }
procedure TSteamCallbacksManager.Notification(AComponent: TComponent; Operation: TOperation);
begin
  if Operation = opRemove then
    if AComponent = Cadencer then SetCadencer(nil);
  inherited Notification(AComponent, Operation);
end;
{ @end $703D28 }

{ @routine $703D54 TSteamCallbacksManager_Create }
constructor TSteamCallbacksManager.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  Cadencer := nil;
  NativeCallbacks := TPtrList.Create;
  NativeCallbacks.SetCount(145);
  NativeCallbacks.Data^[0] := @_SteamCB_OnComputeNewPlayerCompatibilityResult;
  NativeCallbacks.Data^[1] := @_SteamCB_OnAssociateWithClanResult;
  NativeCallbacks.Data^[2] := @_SteamCB_OnGameServerReputation;
  NativeCallbacks.Data^[3] := @_SteamCB_OnGameServerClientGroupStatus;
  NativeCallbacks.Data^[4] := @_SteamCB_OnGameServerGameplayStats;
  NativeCallbacks.Data^[5] := @_SteamCB_OnGameServerPolicyResponse;
  NativeCallbacks.Data^[6] := @_SteamCB_OnGameServerClientAchievementStatus;
  NativeCallbacks.Data^[7] := @_SteamCB_OnGameServerClientKick;
  NativeCallbacks.Data^[8] := @_SteamCB_OnGameServerClientDeny;
  NativeCallbacks.Data^[9] := @_SteamCB_OnGameServerClientApprove;
  NativeCallbacks.Data^[10] := @_SteamCB_OnGameServerStatsReceived;
  NativeCallbacks.Data^[11] := @_SteamCB_OnGameServerStatsStored;
  NativeCallbacks.Data^[12] := @_SteamCB_OnGameServerStatsUnloaded;
  NativeCallbacks.Data^[13] := @_SteamCB_OnSteamServersConnected;
  NativeCallbacks.Data^[14] := @_SteamCB_OnSteamServerConnectFailure;
  NativeCallbacks.Data^[15] := @_SteamCB_OnSteamServersDisconnected;
  NativeCallbacks.Data^[16] := @_SteamCB_OnClientGameServerDeny;
  NativeCallbacks.Data^[17] := @_SteamCB_OnIPCFailure;
  NativeCallbacks.Data^[18] := @_SteamCB_OnValidateAuthTicketResponse;
  NativeCallbacks.Data^[19] := @_SteamCB_OnMicroTxnAuthorizationResponse;
  NativeCallbacks.Data^[20] := @_SteamCB_OnEncryptedAppTicketResponse;
  NativeCallbacks.Data^[21] := @_SteamCB_OnGetAuthSessionTicketResponse;
  NativeCallbacks.Data^[22] := @_SteamCB_OnGameWebCallback;
  NativeCallbacks.Data^[23] := @_SteamCB_OnFavoritesListChanged;
  NativeCallbacks.Data^[24] := @_SteamCB_OnLobbyInvite;
  NativeCallbacks.Data^[25] := @_SteamCB_OnLobbyEnter;
  NativeCallbacks.Data^[26] := @_SteamCB_OnLobbyDataUpdate;
  NativeCallbacks.Data^[27] := @_SteamCB_OnLobbyChatUpdate;
  NativeCallbacks.Data^[28] := @_SteamCB_OnLobbyChatMsg;
  NativeCallbacks.Data^[29] := @_SteamCB_OnLobbyGameCreated;
  NativeCallbacks.Data^[30] := @_SteamCB_OnLobbyMatchList;
  NativeCallbacks.Data^[31] := @_SteamCB_OnLobbyKicked;
  NativeCallbacks.Data^[32] := @_SteamCB_OnLobbyCreated;
  NativeCallbacks.Data^[33] := @_SteamCB_OnPSNGameBootInviteResult;
  NativeCallbacks.Data^[34] := @_SteamCB_OnFavoritesListAccountsUpdated;
  NativeCallbacks.Data^[35] := @_SteamCB_OnFavoritesListChanged_MS;
  NativeCallbacks.Data^[36] := @_SteamCB_OnLobbyInvite_MS;
  NativeCallbacks.Data^[37] := @_SteamCB_OnLobbyEnter_MS;
  NativeCallbacks.Data^[38] := @_SteamCB_OnLobbyDataUpdate_MS;
  NativeCallbacks.Data^[39] := @_SteamCB_OnLobbyChatUpdate_MS;
  NativeCallbacks.Data^[40] := @_SteamCB_OnLobbyChatMsg_MS;
  NativeCallbacks.Data^[41] := @_SteamCB_OnLobbyGameCreated_MS;
  NativeCallbacks.Data^[42] := @_SteamCB_OnLobbyMatchList_MS;
  NativeCallbacks.Data^[43] := @_SteamCB_OnLobbyKicked_MS;
  NativeCallbacks.Data^[44] := @_SteamCB_OnLobbyCreated_MS;
  NativeCallbacks.Data^[45] := @_SteamCB_OnPSNGameBootInviteResult_MS;
  NativeCallbacks.Data^[46] := @_SteamCB_OnFavoritesListAccountsUpdated_MS;
  NativeCallbacks.Data^[47] := @_SteamCB_OnUserStatsReceived;
  NativeCallbacks.Data^[48] := @_SteamCB_OnUserStatsStored;
  NativeCallbacks.Data^[49] := @_SteamCB_OnUserAchievementStored;
  NativeCallbacks.Data^[50] := @_SteamCB_OnLeaderboardFindResult;
  NativeCallbacks.Data^[51] := @_SteamCB_OnLeaderboardScoresDownloaded;
  NativeCallbacks.Data^[52] := @_SteamCB_OnLeaderboardScoreUploaded;
  NativeCallbacks.Data^[53] := @_SteamCB_OnNumberOfCurrentPlayers;
  NativeCallbacks.Data^[54] := @_SteamCB_OnUserStatsUnloaded;
  NativeCallbacks.Data^[55] := @_SteamCB_OnUserAchievementIconFetched;
  NativeCallbacks.Data^[56] := @_SteamCB_OnGlobalAchievementPercentagesReady;
  NativeCallbacks.Data^[57] := @_SteamCB_OnLeaderboardUGCSet;
  NativeCallbacks.Data^[58] := @_SteamCB_OnGlobalStatsReceived;
  NativeCallbacks.Data^[59] := @_SteamCB_OnDlcInstalled;
  NativeCallbacks.Data^[60] := @_SteamCB_OnRegisterActivationCodeResponse;
  NativeCallbacks.Data^[61] := @_SteamCB_OnAppProofOfPurchaseKeyResponse;
  NativeCallbacks.Data^[62] := @_SteamCB_OnNewLaunchQueryParameters;
  NativeCallbacks.Data^[63] := @_SteamCB_OnP2PSessionRequest;
  NativeCallbacks.Data^[64] := @_SteamCB_OnP2PSessionConnectFail;
  NativeCallbacks.Data^[65] := @_SteamCB_OnSocketStatusCallback;
  NativeCallbacks.Data^[66] := @_SteamCB_OnRemoteStorageAppSyncedClient;
  NativeCallbacks.Data^[67] := @_SteamCB_OnRemoteStorageAppSyncedServer;
  NativeCallbacks.Data^[68] := @_SteamCB_OnRemoteStorageAppSyncProgress;
  NativeCallbacks.Data^[69] := @_SteamCB_OnRemoteStorageAppSyncStatusCheck;
  NativeCallbacks.Data^[70] := @_SteamCB_OnRemoteStorageConflictResolution;
  NativeCallbacks.Data^[71] := @_SteamCB_OnRemoteStorageFileShareResult;
  NativeCallbacks.Data^[72] := @_SteamCB_OnRemoteStoragePublishFileResult;
  NativeCallbacks.Data^[73] := @_SteamCB_OnRemoteStorageDeletePublishedFileResult;
  NativeCallbacks.Data^[74] := @_SteamCB_OnRemoteStorageEnumerateUserPublishedFilesResult;
  NativeCallbacks.Data^[75] := @_SteamCB_OnRemoteStorageSubscribePublishedFileResult;
  NativeCallbacks.Data^[76] := @_SteamCB_OnRemoteStorageEnumerateUserSubscribedFilesResult;
  NativeCallbacks.Data^[77] := @_SteamCB_OnRemoteStorageUnsubscribePublishedFileResult;
  NativeCallbacks.Data^[78] := @_SteamCB_OnRemoteStorageUpdatePublishedFileResult;
  NativeCallbacks.Data^[79] := @_SteamCB_OnRemoteStorageDownloadUGCResult;
  NativeCallbacks.Data^[80] := @_SteamCB_OnRemoteStorageGetPublishedFileDetailsResult;
  NativeCallbacks.Data^[81] := @_SteamCB_OnRemoteStorageEnumerateWorkshopFilesResult;
  NativeCallbacks.Data^[82] := @_SteamCB_OnRemoteStorageGetPublishedItemVoteDetailsResult;
  NativeCallbacks.Data^[83] := @_SteamCB_OnRemoteStoragePublishedFileSubscribed;
  NativeCallbacks.Data^[84] := @_SteamCB_OnRemoteStoragePublishedFileUnsubscribed;
  NativeCallbacks.Data^[85] := @_SteamCB_OnRemoteStoragePublishedFileDeleted;
  NativeCallbacks.Data^[86] := @_SteamCB_OnRemoteStorageUpdateUserPublishedItemVoteResult;
  NativeCallbacks.Data^[87] := @_SteamCB_OnRemoteStorageUserVoteDetails;
  NativeCallbacks.Data^[88] := @_SteamCB_OnRemoteStorageEnumerateUserSharedWorkshopFilesResult;
  NativeCallbacks.Data^[89] := @_SteamCB_OnRemoteStorageSetUserPublishedFileActionResult;
  NativeCallbacks.Data^[90] := @_SteamCB_OnRemoteStorageEnumeratePublishedFilesByUserActionResult;
  NativeCallbacks.Data^[91] := @_SteamCB_OnRemoteStoragePublishFileProgress;
  NativeCallbacks.Data^[92] := @_SteamCB_OnRemoteStoragePublishedFileUpdated;
  NativeCallbacks.Data^[93] := @_SteamCB_OnScreenshotReady;
  NativeCallbacks.Data^[94] := @_SteamCB_OnScreenshotRequested;
  NativeCallbacks.Data^[95] := @_SteamCB_OnHTTPRequestCompleted;
  NativeCallbacks.Data^[96] := @_SteamCB_OnHTTPRequestHeadersReceived;
  NativeCallbacks.Data^[97] := @_SteamCB_OnHTTPRequestDataReceived;
  NativeCallbacks.Data^[98] := @_SteamCB_OnSteamUnifiedMessagesSendMethodResult;
  NativeCallbacks.Data^[99] := @_SteamCB_OnSteamUGCQueryCompleted;
  NativeCallbacks.Data^[100] := @_SteamCB_OnSteamUGCRequestUGCDetailsResult;
  NativeCallbacks.Data^[101] := @_SteamCB_OnCreateItemResult;
  NativeCallbacks.Data^[102] := @_SteamCB_OnSubmitItemUpdateResult;
  NativeCallbacks.Data^[103] := @_SteamCB_OnItemInstalled;
  NativeCallbacks.Data^[104] := @_SteamCB_OnSteamAppInstalled;
  NativeCallbacks.Data^[105] := @_SteamCB_OnSteamAppUninstalled;
  NativeCallbacks.Data^[106] := @_SteamCB_OnPlaybackStatusHasChanged;
  NativeCallbacks.Data^[107] := @_SteamCB_OnVolumeHasChanged;
  NativeCallbacks.Data^[108] := @_SteamCB_OnMusicPlayerRemoteWillActivate;
  NativeCallbacks.Data^[109] := @_SteamCB_OnMusicPlayerRemoteWillDeactivate;
  NativeCallbacks.Data^[110] := @_SteamCB_OnMusicPlayerRemoteToFront;
  NativeCallbacks.Data^[111] := @_SteamCB_OnMusicPlayerWillQuit;
  NativeCallbacks.Data^[112] := @_SteamCB_OnMusicPlayerWantsPlay;
  NativeCallbacks.Data^[113] := @_SteamCB_OnMusicPlayerWantsPause;
  NativeCallbacks.Data^[114] := @_SteamCB_OnMusicPlayerWantsPlayPrevious;
  NativeCallbacks.Data^[115] := @_SteamCB_OnMusicPlayerWantsPlayNext;
  NativeCallbacks.Data^[116] := @_SteamCB_OnMusicPlayerWantsShuffled;
  NativeCallbacks.Data^[117] := @_SteamCB_OnMusicPlayerWantsLooped;
  NativeCallbacks.Data^[118] := @_SteamCB_OnMusicPlayerWantsVolume;
  NativeCallbacks.Data^[119] := @_SteamCB_OnMusicPlayerSelectsQueueEntry;
  NativeCallbacks.Data^[120] := @_SteamCB_OnMusicPlayerSelectsPlaylistEntry;
  NativeCallbacks.Data^[121] := @_SteamCB_OnIPCountry;
  NativeCallbacks.Data^[122] := @_SteamCB_OnLowBatteryPower;
  NativeCallbacks.Data^[123] := @_SteamCB_OnSteamAPICallCompleted;
  NativeCallbacks.Data^[124] := @_SteamCB_OnSteamShutdown;
  NativeCallbacks.Data^[125] := @_SteamCB_OnCheckFileSignature;
  NativeCallbacks.Data^[126] := @_SteamCB_OnGamepadTextInputDismissed;
  NativeCallbacks.Data^[127] := @_SteamCB_OnPersonaStateChange;
  NativeCallbacks.Data^[128] := @_SteamCB_OnGameOverlayActivated;
  NativeCallbacks.Data^[129] := @_SteamCB_OnGameServerChangeRequested;
  NativeCallbacks.Data^[130] := @_SteamCB_OnGameLobbyJoinRequested;
  NativeCallbacks.Data^[131] := @_SteamCB_OnAvatarImageLoaded;
  NativeCallbacks.Data^[132] := @_SteamCB_OnClanOfficerListResponse;
  NativeCallbacks.Data^[133] := @_SteamCB_OnFriendRichPresenceUpdate;
  NativeCallbacks.Data^[134] := @_SteamCB_OnGameRichPresenceJoinRequested;
  NativeCallbacks.Data^[135] := @_SteamCB_OnGameConnectedClanChatMsg;
  NativeCallbacks.Data^[136] := @_SteamCB_OnGameConnectedChatJoin;
  NativeCallbacks.Data^[137] := @_SteamCB_OnGameConnectedChatLeave;
  NativeCallbacks.Data^[138] := @_SteamCB_OnDownloadClanActivityCountsResult;
  NativeCallbacks.Data^[139] := @_SteamCB_OnJoinClanChatRoomCompletionResult;
  NativeCallbacks.Data^[140] := @_SteamCB_OnGameConnectedFriendChatMsg;
  NativeCallbacks.Data^[141] := @_SteamCB_OnFriendsGetFollowerCount;
  NativeCallbacks.Data^[142] := @_SteamCB_OnFriendsIsFollowing;
  NativeCallbacks.Data^[143] := @_SteamCB_OnFriendsEnumerateFollowingList;
  NativeCallbacks.Data^[144] := @_SteamCB_OnSetPersonaNameResponse;
  ScriptCallbacks := TPtrList.Create;
  ScriptCallbacks.SetCount(NativeCallbacks.Count);
  CallbacksChanged := False;
  ProgressCallback := nil;
  CreateItem := nil;
  UploadItem := nil;
  UpdateHandle := 0;
  Prepared := False;
  WorkshopEvent := nil;
  AutoUpdate := False;
  LoadedCount := 0;
  SubscribedCount := 0;
  WorkshopStateMachine := nil;
  OnRequestUGCDetails := '';
  OnCreateItem := '';
  OnSubmitItemUpdate := '';
  OnGetItemUpdateProgress := '';
  OnWorkshopAutoUpdate := '';
end;
{ @end $703D54 }

{ @routine $7043C8 TSteamCallbacksManager_Destroy }
destructor TSteamCallbacksManager.Destroy;
begin
  OSWCrossPlatform.FreeAndNil(NativeCallbacks);
  OSWCrossPlatform.FreeAndNil(ScriptCallbacks);
  SetCadencer(nil);
  inherited Destroy;
end;
{ @end $7043C8 }

{ @routine $70440C TSteamCallbacksManager_DoProgress }
procedure TSteamCallbacksManager.DoProgress(const Times: TProgressTimes);
begin
  UpdateCallbacks;
  ProgressWorkshop;
end;
{ @end $70440C }

{ @routine $70444C TSteamCallbacksManager_DoProgFunc }
procedure TSteamCallbacksManager.DoProgFunc;
var
  Arguments: array of Pointer;
begin
  try
    if Assigned(ProgressCallback) and Assigned(ProgressCallback.Address) then
    begin
      SetLength(Arguments, 0);
      CallScriptProc(PtrInt(ProgressCallback.Address), Arguments);
    end;
  except
    {$IFNDEF UTILITY}Log('[Steamwrap - Error] DoProgfunc');{$ENDIF}
  end;
end;
{ @end $70444C }

{ @routine $704534 TSteamCallbacksManager_UpdateCallbacks }
procedure TSteamCallbacksManager.UpdateCallbacks;
begin
  try
    if IsSteamwrapLoaded and Assigned(System_RunCallbacks) and Assigned(System_RegisterCallbacks) then
    begin
      if CallbacksChanged then
      begin
        System_RegisterCallbacks(Registered);
        CallbacksChanged := False;
      end;
      System_RunCallbacks;
      DoProgFunc;
    end;
  except
    ClearCallbacks;
    {$IFNDEF UTILITY}Log('[Steamwrap - Error] UpdateCallbacks');{$ENDIF}
  end;
end;
{ @end $704534 }

{ @routine $704638 TSteamCallbacksManager_SetupCallFuncs }
procedure TSteamCallbacksManager.SetupCallFuncs(Index: Integer; Address: Pointer);
begin
  if (Index >= 0) and (Index < NativeCallbacks.Count) then
  begin
    PPointer(PtrUInt(@Registered) + PtrUInt(Index) * SizeOf(Pointer))^ := Address;
    CallbacksChanged := True;
  end;
end;
{ @end $704638 }

{ @routine $704658 TSteamCallbacksManager_SetupCallbacks }
procedure TSteamCallbacksManager.SetupCallbacks(Index: Integer; Address: Pointer);
begin
  if (Index >= 0) and (Index < NativeCallbacks.Count) then
  begin
    if Address = nil then
      PPointer(PtrUInt(@Registered) + PtrUInt(Index) * SizeOf(Pointer))^ := nil
    else
      PPointer(PtrUInt(@Registered) + PtrUInt(Index) * SizeOf(Pointer))^ := NativeCallbacks.Data^[Index];
    ScriptCallbacks.Data^[Index] := Address;
    CallbacksChanged := True;
  end;
end;
{ @end $704658 }

{ @routine $7046A8 TSteamCallbacksManager_SetCallbackAddress }
procedure TSteamCallbacksManager.SetupCallbacks(Index, Address: Integer); // @identity SetCallbackAddress
begin
  {$IFDEF CPUX86_64}{$IFDEF FPC}
  SetupCallbacks(Index, ScriptHandleToPtr(Address));
  {$ELSE}
  SetupCallbacks(Index, Pointer(PtrInt(Address)));
  {$ENDIF}{$ELSE}
  SetupCallbacks(Index, Pointer(PtrInt(Address)));
  {$ENDIF}
end;
{ @end $7046A8 }

{ @routine $7046B0 TSteamCallbacksManager_SetCallbackFunction }
function TSteamCallbacksManager.SetupCallbacks(Index: Integer; Name: AnsiString): Boolean; // @identity SetCallbackFunction
var
  Func: TDSFunction;
begin
  if (Index >= 0) and (Index < NativeCallbacks.Count) then
  begin
    if Name <> '' then Func := DMScript.GetFunction(Name) else Func := nil;
    if Assigned(Func) then
    begin
      SetupCallbacks(Index, Func.Address);
      Result := True;
    end
    else Result := False;
  end
  else Result := False;
end;
{ @end $7046B0 }

{ @routine $704738 TSteamCallbacksManager_GetCallbacksPtr }
function TSteamCallbacksManager.GetCallbacksPtr(Index: Integer): Pointer;
begin
  if (Index >= 0) and (Index < NativeCallbacks.Count) then
    Result := ScriptCallbacks.Data^[Index]
  else
    Result := nil;
end;
{ @end $704738 }

{ @routine $704758 TSteamCallbacksManager_GetCallbacksAddr }
function TSteamCallbacksManager.GetCallbacksAddr(Index: Integer): Integer;
begin
  if (Index >= 0) and (Index < NativeCallbacks.Count) then
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    Result := ScriptPtrToHandle(ScriptCallbacks.Data^[Index])
    {$ELSE}
    Result := PtrInt(ScriptCallbacks.Data^[Index])
    {$ENDIF}{$ELSE}
    Result := PtrInt(ScriptCallbacks.Data^[Index])
    {$ENDIF}
  else
    Result := 0;
end;
{ @end $704758 }

{ @routine $704778 TSteamCallbacksManager_ClearCallbacks }
procedure TSteamCallbacksManager.ClearCallbacks;
begin
  FillChar(Registered, SizeOf(Registered), 0);
  FillChar(ScriptCallbacks.Data^, ScriptCallbacks.DataSize, 0);
  CallbacksChanged := True;
end;
{ @end $704778 }

{ @routine $7047AC TSteamCallbacksManager_IsWorkshopPrepared }
function TSteamCallbacksManager.IsWorkshopPrepared: Boolean;
begin
  Result := Prepared;
end;
{ @end $7047AC }

{ @routine $7047B4 TSteamCallbacksManager_IsWorkshopDownloading }
function TSteamCallbacksManager.IsWorkshopDownloading: Boolean;
begin
  Result := SubscribedCount <> LoadedCount;
end;
{ @end $7047B4 }

{ @routine $7047C4 TSteamCallbacksManager_IsWorkshopUploading }
function TSteamCallbacksManager.IsWorkshopUploading: Boolean;
begin
  Result := Assigned(CreateItem) or Assigned(UploadItem);
end;
{ @end $7047C4 }

function TSteamCallbacksManager.IsWorkshopCanCreate(Item: TOSWModLib): Boolean;
begin
  Result := Assigned(Item) and (Item.FFileID = 0) and IsWorkshopPrepared and not IsWorkshopUploading;
end;

function TSteamCallbacksManager.IsWorkshopCanUpload(Item: TOSWModLib): Boolean;
begin
  Result := Assigned(Item) and (Item.FFileID > 0) and Assigned(Item.FData) and
    IsWorkshopPrepared and not IsWorkshopUploading and
    (Item.FData.FOwnerID = UInt64(SteamUser_GetSteamID()));
end;

{ @routine $7047DC TSteamCallbacksManager_PrepareWorkshop }
function TSteamCallbacksManager.PrepareWorkshop(Callback: TWorkshopCallback; Loading: Boolean): Boolean;
begin
  if not IsWorkshopPrepared and IsSteamRunning and (Cadencer <> nil) then
  begin
    SetupCallFuncs(100, @_Workshop_OnSteamUGCRequestUGCDetailsResult);
    SetupCallFuncs(102, @_Workshop_OnSubmitItemUpdateResult);
    SetupCallFuncs(101, @_Workshop_OnCreateItemResult);
    WorkshopEvent := Callback;
    UpdateCallbacks;
    Prepared := True;
    if Loading then LoadWorkshopItems;
  end;
  Result := IsWorkshopPrepared;
end;
{ @end $7047DC }

{ @routine $704920 TSteamCallbacksManager_CallbackWorkshop }
procedure TSteamCallbacksManager.CallbackWorkshop(Kind: TWorkshopEvent; Status: TResult);
// @nested $70486C ExecuteState
  procedure ExecuteState(State: AnsiString); // @addr $70486C
  var
    SavedIndex: Integer;
  begin
    try
      if (WorkshopStateMachine <> nil) and (State <> '') then
      begin
        SavedIndex := WorkshopStateMachine.FCurrentStateIndex;
        WorkshopStateMachine.SwitchToState(State);
        WorkshopStateMachine.Evaluate;
        WorkshopStateMachine.SetCurrentIndex(SavedIndex);
      end;
    except
    end;
  end;
begin
  if Assigned(WorkshopEvent) then WorkshopEvent(Kind, Status);
  if WorkshopStateMachine <> nil then
    case Kind of
      weOnSteamUGCRequestUGCDetailsResult: if OnRequestUGCDetails <> '' then ExecuteState(OnRequestUGCDetails);
      weOnCreateItemResult: if OnCreateItem <> '' then ExecuteState(OnCreateItem);
      weOnSubmitItemUpdateResult: if OnSubmitItemUpdate <> '' then ExecuteState(OnSubmitItemUpdate);
      weOnGetItemUpdateProgress: if OnGetItemUpdateProgress <> '' then ExecuteState(OnGetItemUpdateProgress);
      weOnWorkshopAutoupdate: if OnWorkshopAutoUpdate <> '' then ExecuteState(OnWorkshopAutoUpdate);
    end;
end;
{ @end $704920 }

{ @routine $704A24 TSteamCallbacksManager_ProgressWorkshop }
procedure TSteamCallbacksManager.ProgressWorkshop;
var
  Found: Boolean;
  Item: TOSWModLib;
  ID: UInt64;
  I, J, Count: Integer;
  IDs: TUint64Array;
begin
  try
    if IsSteamwrapLoaded and IsWorkshopPrepared then
    begin
      if UpdateHandle > 0 then
      begin
        UpdateStatus := SteamUGC_GetItemUpdateProgress(UpdateHandle, UpdateBytesDone, UpdateBytesTotal);
        case EItemUpdateStatus(UpdateStatus) of
          k_EItemUpdateStatusInvalid:
            begin
              UpdateHandle := 0;
              UploadItem := nil;
            end;
        end;
        CallbackWorkshop(weOnGetItemUpdateProgress, TResult(0));
      end;
      if AutoUpdate then
      begin
        Count := MinInteger(Integer(SteamUGC_GetNumSubscribedItems), 1024);
        if (SubscribedCount <> Count) or (LoadedCount <> Count) then
        begin
          LoadedCount := 0;
          SubscribedCount := Count;
          if Count > 0 then
          begin
            SteamUGC_GetSubscribedItems(@IDs, Count);
            for I := 0 to Count - 1 do
            begin
              ID := IDs[I];
              Item := vApplicationFileIO.FMods.FindMod(ID);
              if ((Item <> nil) and (Item.FDirectory <> '')) or LoadWorkshopItem(ID) then
                LoadedCount := LoadedCount + 1;
            end;
          end;
          for I := vApplicationFileIO.FMods.GetCount - 1 downto 0 do
          begin
            Item := vApplicationFileIO.FMods.GetMod(I);
            if (Item.FFileID > 0) and not Item.IsRoot then
            begin
              Found := False;
              for J := 0 to Count - 1 do
                if IDs[J] = Item.FFileID then
                begin
                  Found := True;
                  Break;
                end;
              if not Found then vApplicationFileIO.FMods.RemMod(Item);
            end;
          end;
          if LoadedCount = SubscribedCount then
            vApplicationFileIO.FMods.SaveToFile(vApplicationFileIO.FMods.FIniFile);
          CallbackWorkshop(weOnWorkshopAutoupdate, TResult(0));
        end;
      end;
    end;
  except
  end;
end;
{ @end $704A24 }

{ @routine $704C98 TSteamCallbacksManager_LoadWorkshopItemFromDirectory }
function TSteamCallbacksManager.LoadWorkshopItem(ID: UInt64; Directory: AnsiString): Boolean; // @identity LoadWorkshopItemFromDirectory
var
  Path: AnsiString;
  Item: TOSWModLib;
begin
  Path := ExtractRelativeDir(Trim(Directory));
  Item := vApplicationFileIO.FMods.FindMod(ID);
  if Item = nil then Item := vApplicationFileIO.FMods.FindMod(Path, False, 0);
  if Item = nil then Item := vApplicationFileIO.FMods.AddMod(Path);
  if Item <> nil then
  begin
    if Item.FDirectory = '' then
    begin
      if not Item.FDisabled then
        vApplicationFileIO.FMods.FFileCount := vApplicationFileIO.FMods.FFileCount - Item.GetCountOfFiles;
      Item.SetModDir(Path);
      Item.Update;
      if not Item.FDisabled then
        vApplicationFileIO.FMods.FFileCount := vApplicationFileIO.FMods.FFileCount + Item.GetCountOfFiles;
    end;
    Item.GetOrCreate(ID, Path);
    Result := True;
  end
  else Result := False;
end;
{ @end $704C98 }

{ @routine $704DB0 TSteamCallbacksManager_LoadWorkshopItem }
function TSteamCallbacksManager.LoadWorkshopItem(ID: UInt64): Boolean;
var
  Size: UInt64;
  Directory: AnsiString;
  TimeStamp, State: Cardinal;
begin
  Result := False;
  State := SteamUGC_GetItemState(ID);
  if Boolean(State and Ord(k_EItemStateInstalled)) then
  begin
    SetLength(Directory, 1024);
    if SteamUGC_GetItemInstallInfo(ID, Size, @Directory[1], 1024, TimeStamp) then
    begin
      if Boolean(State and Ord(k_EItemStateLegacyItem)) then ;
      Directory := StrPas(PAnsiChar(Directory));
      Result := LoadWorkshopItem(ID, Directory);
      if Result then SteamUGC_RequestUGCDetails(ID, 60);
    end;
  end;
end;
{ @end $704DB0 }

{ @routine $704E80 TSteamCallbacksManager_LoadWorkshopItems }
function TSteamCallbacksManager.LoadWorkshopItems: Integer;
var
  Found: Boolean;
  I, J: Integer;
  Item: TOSWModLib;
  ID: UInt64;
  IDs: TUint64Array;
begin
  if IsSteamRunning then
  begin
    {$IFDEF CPUX86_64}{$IFDEF FPC}
    { Never wipe existing Workshop entries from mods.ini if ISteamUGC did not resolve }
    if Steam64GetISteamUGC = nil then
    begin
      SubscribedCount := 0;
      Result := 0;
      Exit;
    end;
    {$ENDIF}{$ENDIF}
    LoadedCount := 0;
    SubscribedCount := MinInteger(Integer(SteamUGC_GetNumSubscribedItems), 1024);
    if SubscribedCount > 0 then
    begin
      SteamUGC_GetSubscribedItems(@IDs, SubscribedCount);
      for I := 0 to SubscribedCount - 1 do
      begin
        ID := IDs[I];
        if LoadWorkshopItem(ID) then LoadedCount := LoadedCount + 1;
      end;
    end;
    for I := vApplicationFileIO.FMods.GetCount - 1 downto 0 do
    begin
      Item := vApplicationFileIO.FMods.GetMod(I);
      if (Item.FFileID > 0) and not Item.IsRoot then
      begin
        Found := False;
        for J := 0 to SubscribedCount - 1 do
          if Item.FFileID = IDs[J] then
          begin
            Found := True;
            Break;
          end;
        if not Found then vApplicationFileIO.FMods.RemMod(Item);
      end;
    end;
    if vApplicationFileIO.FMods.FModified or (SubscribedCount > 0) then
      vApplicationFileIO.FMods.SaveToFile(vApplicationFileIO.FMods.FIniFile);
  end
  else SubscribedCount := 0;
  Result := SubscribedCount;
end;
{ @end $704E80 }

procedure TSteamCallbacksManager.CreateWorkshopItem(Index: Integer);
begin
  CreateWorkshopItem(vApplicationFileIO.FMods.GetMod(Index));
end;

procedure TSteamCallbacksManager.CreateWorkshopItem(Item: TOSWModLib);
begin
  if Assigned(Item) and (Item.FFileID = 0) and (CreateItem = nil) and (UploadItem = nil) then
  begin
    CreateItem := Item;
    SteamUGC_CreateItem(SteamUtils_GetAppID, k_EWorkshopFileTypeCommunity);
  end;
end;

procedure TSteamCallbacksManager.UploadWorkshopItem(Index: Integer);
begin
  UploadWorkshopItem(vApplicationFileIO.FMods.GetMod(Index));
end;

{ @routine $705024 TSteamCallbacksManager_UploadWorkshopItem }
procedure TSteamCallbacksManager.UploadWorkshopItem(Item: TOSWModLib);
var
  Handle, ID: UInt64;
  TagPointers: array of PChar;
  Tags: TSteamParamStringArray;
  Directory, Preview: AnsiString;
  I: Integer;
begin
  if (Item <> nil) and (Item.FFileID > 0) and (Item.FData <> nil) and
     (CreateItem = nil) and (UploadItem = nil) then
  begin
    Item.SaveDat;
    UploadItem := Item;
    ID := Item.FFileID;
    Handle := SteamUGC_StartItemUpdate(SteamUtils_GetAppID, ID);
    UpdateHandle := Handle;
    // Empty metadata reaches Steam as nil on Linux and as an empty C string on Windows.
    SteamUGC_SetItemTitle(Handle, {$IFDEF LINUX}@Item.FData.FTitle[1]{$ELSE}PChar(Item.FData.FTitle){$ENDIF});
    SteamUGC_SetItemDescription(Handle, {$IFDEF LINUX}@Item.FData.FDescription[1]{$ELSE}PChar(Item.FData.FDescription){$ENDIF});
    SteamUGC_SetItemVisibility(Handle, Item.FData.FVisibility);
    if (Item.FDirectory <> '') and IsRelativePath(Item.FDirectory) then
      Directory := ExtractFilePath(ParamStr(0)) + Item.FDirectory
    else Directory := Item.FDirectory;
    SteamUGC_SetItemContent(Handle, @Directory[1]);
    if (Item.FData.FPreviewFile <> '') and IsRelativePath(Item.FData.FPreviewFile) then
      Preview := ExtractFilePath(ParamStr(0)) + Item.FData.FPreviewFile
    else Preview := Item.FData.FPreviewFile;
    SteamUGC_SetItemPreview(Handle, @Preview[1]);
    SetLength(TagPointers, Item.FData.FTags.Count + 1);
    for I := 0 to Item.FData.FTags.Count - 1 do
      TagPointers[I] := PChar(Item.FData.FTags[I]);
    TagPointers[Item.FData.FTags.Count] := PChar('');
    Tags.Strings := Pointer(TagPointers);
    Tags.Count := Item.FData.FTags.Count;
    SteamUGC_SetItemTags(Handle, @Tags);
    SteamUGC_SubmitItemUpdate(Handle, {$IFDEF LINUX}@Item.FData.FNote[1]{$ELSE}PChar(Item.FData.FNote){$ENDIF});
  end;
end;
{ @end $705024 }

procedure TSteamCallbacksManager.RemoveWorkshopItem(Item: TOSWModLib);
begin
  if Assigned(Item) then
  begin
    if (Item.FFileID > 0) and Assigned(Item.FData) then
    begin
      SteamUGC_UnsubscribeItem(Item.FFileID);
      SubscribedCount := MinInteger(Integer(SteamUGC_GetNumSubscribedItems), 1024);
      AutoUpdate := True;
    end;
    vApplicationFileIO.FMods.RemMod(Item);
  end;
end;

{ @routine $7052F0 TSteamCallbacksManager_SubscribeWorkshopItem }
function TSteamCallbacksManager.SubscribeWorkshopItem(ID: UInt64; AtFront: Boolean): Boolean;
var
  Item: TOSWModLib;
begin
  Item := vApplicationFileIO.FMods.FindMod(ID);
  if Item = nil then
  begin
    if AtFront then Item := vApplicationFileIO.FMods.InsMod(0, '')
    else Item := vApplicationFileIO.FMods.AddMod('');
    Item.GetOrCreate(ID);
    Result := True;
  end
  else
  begin
    if AtFront then vApplicationFileIO.FMods.First(Item);
    Result := False;
  end;
  if Item.FDisabled then Item.SetDisabled(False);
  SteamUGC_SubscribeItem(ID);
  SubscribedCount := MinInteger(Integer(SteamUGC_GetNumSubscribedItems), 1024);
  AutoUpdate := True;
end;
{ @end $7052F0 }

{ @routine $7053B8 TSteamCallbacksManager_SyncWorkshopItems }
function TSteamCallbacksManager.SyncWorkshopItems(Parser: TOSWParserStruct): Integer;
var
  I, Count: Integer;
  ID: UInt64;
  Mods, Child: TOSWParserStruct;
  Disabled: Boolean;
  Item: TOSWModLib;
begin
  Result := 0;
  for I := 0 to vApplicationFileIO.FMods.GetCount - 1 do
  begin
    Item := vApplicationFileIO.FMods.GetMod(I);
    Item.SetDisabled(True);
  end;
  if (Parser <> nil) and (Parser.GetChild('mods') <> nil) then Mods := Parser.GetChild('mods')
  else Mods := Parser;
  if Mods <> nil then Count := Mods.GetCount else Count := 0;
  for I := Count - 1 downto 0 do
  begin
    Child := Mods.GetChildByIndex(I);
    Disabled := Child.ReadAsBoolean('dis', False);
    ID := StrToInt64Def(Child.ReadAsString('tag', ''), 0);
    if not Disabled and (ID > 0) and SubscribeWorkshopItem(ID, True) then Result := Result + 1;
  end;
  vApplicationFileIO.FMods.SaveToFile(vApplicationFileIO.FMods.FIniFile);
  if Result = 0 then CallbackWorkshop(weOnWorkshopAutoupdate, TResult(0));
end;
{ @end $7053B8 }

// @unit-initialization $705574
// @unit-finalization $70553C
initialization
finalization
  FreeSteamCallbacksManager;
end.
