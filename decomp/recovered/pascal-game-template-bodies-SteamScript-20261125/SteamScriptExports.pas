unit SteamScriptExports;
{$G+}

interface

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

implementation

uses GCSteamScriptExports;

procedure SteamwrapSetMiniDumpComment(const msg: AnsiString); stdcall;
begin
  if Assigned(BindSystem_SetMiniDumpComment) then
    BindSystem_SetMiniDumpComment(PChar(msg));
end;

function SteamwrapGetSecondsSinceAppActive: Integer; stdcall;
begin
  if Assigned(BindSteamUtils_GetSecondsSinceAppActive) then
    Result := BindSteamUtils_GetSecondsSinceAppActive()
  else
    Result := 0;
end;

function SteamwrapGetSecondsSinceComputerActive: Integer; stdcall;
begin
  if Assigned(BindSteamUtils_GetSecondsSinceComputerActive) then
    Result := BindSteamUtils_GetSecondsSinceComputerActive()
  else
    Result := 0;
end;

function SteamwrapGetServerRealTime: Integer; stdcall;
begin
  if Assigned(BindSteamUtils_GetServerRealTime) then
    Result := BindSteamUtils_GetServerRealTime()
  else
    Result := 0;
end;

function SteamwrapGetIPCountry: AnsiString; stdcall;
begin
  if Assigned(BindSteamUtils_GetIPCountry) then
    Result := BindSteamUtils_GetIPCountry()
  else
    Result := '';
end;

function SteamwrapGetCurrentBatteryPower: Integer; stdcall;
begin
  if Assigned(BindSteamUtils_GetCurrentBatteryPower) then
    Result := BindSteamUtils_GetCurrentBatteryPower()
  else
    Result := 0;
end;

function SteamwrapGetAppID: Integer; stdcall;
begin
  if Assigned(BindSteamUtils_GetAppID) then
    Result := BindSteamUtils_GetAppID()
  else
    Result := 0;
end;

function SteamwrapIsAPICallCompleted(const steamapicall: Pointer; var failed: Boolean): Boolean; stdcall;
begin
  if Assigned(BindSteamUtils_IsAPICallCompleted) then
    Result := BindSteamUtils_IsAPICallCompleted(PSteamHandle(steamapicall)^, @failed)
  else
    Result := False;
end;

function SteamwrapGetAPICallFailureReason(const steamapicall: Pointer): Integer; stdcall;
begin
  if Assigned(BindSteamUtils_GetAPICallFailureReason) then
    Result := BindSteamUtils_GetAPICallFailureReason(PSteamHandle(steamapicall)^)
  else
    Result := 0;
end;

function SteamwrapGetAPICallResult(const steamapicall: Pointer; var callback: Pointer; ccallback: Integer; callbackexpected: Integer; var failed: Boolean): Boolean; stdcall;
begin
  if Assigned(BindSteamUtils_GetAPICallResult) then
    Result := BindSteamUtils_GetAPICallResult(PSteamHandle(steamapicall)^, callback, ccallback, callbackexpected, @failed)
  else
    Result := False;
end;

function SteamwrapGetIPCCallCount: Integer; stdcall;
begin
  if Assigned(BindSteamUtils_GetIPCCallCount) then
    Result := BindSteamUtils_GetIPCCallCount()
  else
    Result := 0;
end;

procedure SteamwrapSetWarningMessageHook(fn: Pointer); stdcall;
begin
  if Assigned(BindSteamUtils_SetWarningMessageHook) then
    BindSteamUtils_SetWarningMessageHook(fn);
end;

function SteamwrapIsOverlayEnabled: Boolean; stdcall;
begin
  if Assigned(BindSteamUtils_IsOverlayEnabled) then
    Result := BindSteamUtils_IsOverlayEnabled()
  else
    Result := False;
end;

function SteamwrapOverlayNeedsPresent: Boolean; stdcall;
begin
  if Assigned(BindSteamUtils_OverlayNeedsPresent) then
    Result := BindSteamUtils_OverlayNeedsPresent()
  else
    Result := False;
end;

function SteamwrapShowGamepadTextInput(inputmode: Integer; lineinputmode: Integer; description: AnsiString; charmax: Integer; existingtext: AnsiString): Boolean; stdcall;
begin
  if Assigned(BindSteamUtils_ShowGamepadTextInput) then
    Result := BindSteamUtils_ShowGamepadTextInput(inputmode, lineinputmode, @description[1], charmax, @existingtext[1])
  else
    Result := False;
end;

function SteamwrapGetEnteredGamepadTextLength: Integer; stdcall;
begin
  if Assigned(BindSteamUtils_GetEnteredGamepadTextLength) then
    Result := BindSteamUtils_GetEnteredGamepadTextLength()
  else
    Result := 0;
end;

function SteamwrapGetEnteredGamepadTextInput(text: AnsiString; ctext: Integer): Boolean; stdcall;
begin
  if Assigned(BindSteamUtils_GetEnteredGamepadTextInput) then
    Result := BindSteamUtils_GetEnteredGamepadTextInput(@text[1], ctext)
  else
    Result := False;
end;

function SteamwrapGetSteamUILanguage: AnsiString; stdcall;
begin
  if Assigned(BindSteamUtils_GetSteamUILanguage) then
    Result := BindSteamUtils_GetSteamUILanguage()
  else
    Result := '';
end;

function SteamwrapIsSteamRunningInVR: Boolean; stdcall;
begin
  if Assigned(BindSteamUtils_IsSteamRunningInVR) then
    Result := BindSteamUtils_IsSteamRunningInVR()
  else
    Result := False;
end;

function SteamwrapGetSteamUser: Integer; stdcall;
begin
  if Assigned(BindSteamUser_GetSteamUser) then
    Result := BindSteamUser_GetSteamUser()
  else
    Result := 0;
end;

function SteamwrapIsLoggedOn: Boolean; stdcall;
begin
  if Assigned(BindSteamUser_IsLoggedOn) then
    Result := BindSteamUser_IsLoggedOn()
  else
    Result := False;
end;

procedure SteamwrapGetSteamID(var steamid: Pointer); stdcall;
begin
  if Assigned(BindSteamUser_GetSteamID) then begin
    if steamid = nil then GetMem(steamid, SizeOf(TSteamHandle));
    PSteamHandle(steamid)^ := BindSteamUser_GetSteamID();
  end;
end;

function SteamwrapInitiateGameConnection(var authblob: Pointer; maxauthblob: Integer; const steamidgameserver: Pointer; ipserver: Integer; portserver: Integer; secure: Boolean): Integer; stdcall;
begin
  if Assigned(BindSteamUser_InitiateGameConnection) then
    Result := BindSteamUser_InitiateGameConnection(authblob, maxauthblob, PSteamHandle(steamidgameserver)^, ipserver, portserver, secure)
  else
    Result := 0;
end;

procedure SteamwrapTerminateGameConnection(ipserver: Integer; portserver: Integer); stdcall;
begin
  if Assigned(BindSteamUser_TerminateGameConnection) then
    BindSteamUser_TerminateGameConnection(ipserver, portserver);
end;

procedure SteamwrapTrackAppUsageEvent(const gameid: Pointer; appusageevent: Integer; extrainfo: AnsiString); stdcall;
begin
  if Assigned(BindSteamUser_TrackAppUsageEvent) then
    BindSteamUser_TrackAppUsageEvent(PSteamHandle(gameid)^, appusageevent, @extrainfo[1]);
end;

function SteamwrapGetUserDataFolder(var buffer: AnsiString; cbuffer: Integer): Boolean; stdcall;
begin
  if Assigned(BindSteamUser_GetUserDataFolder) then begin
    SetLength(buffer, cbuffer);
    Result := BindSteamUser_GetUserDataFolder(@buffer[1], cbuffer);
  end
  else
    Result := False;
end;

procedure SteamwrapStartVoiceRecording; stdcall;
begin
  if Assigned(BindSteamUser_StartVoiceRecording) then
    BindSteamUser_StartVoiceRecording();
end;

procedure SteamwrapStopVoiceRecording; stdcall;
begin
  if Assigned(BindSteamUser_StopVoiceRecording) then
    BindSteamUser_StopVoiceRecording();
end;

function SteamwrapGetVoiceOptimalSampleRate: Integer; stdcall;
begin
  if Assigned(BindSteamUser_GetVoiceOptimalSampleRate) then
    Result := BindSteamUser_GetVoiceOptimalSampleRate()
  else
    Result := 0;
end;

function SteamwrapBeginAuthSession(const authticket: Pointer; cauthticket: Integer; const steamid: Pointer): Integer; stdcall;
begin
  if Assigned(BindSteamUser_BeginAuthSession) then
    Result := BindSteamUser_BeginAuthSession(authticket, cauthticket, PSteamHandle(steamid)^) and $7F
  else
    Result := 0;
end;

procedure SteamwrapEndAuthSession(const steamid: Pointer); stdcall;
begin
  if Assigned(BindSteamUser_EndAuthSession) then
    BindSteamUser_EndAuthSession(PSteamHandle(steamid)^);
end;

procedure SteamwrapCancelAuthTicket(authticket: Integer); stdcall;
begin
  if Assigned(BindSteamUser_CancelAuthTicket) then
    BindSteamUser_CancelAuthTicket(authticket);
end;

function SteamwrapUserHasLicenseForApp(const steamid: Pointer; appid: Integer): Integer; stdcall;
begin
  if Assigned(BindSteamUser_UserHasLicenseForApp) then
    Result := BindSteamUser_UserHasLicenseForApp(PSteamHandle(steamid)^, appid) and $7F
  else
    Result := 0;
end;

function SteamwrapIsBehindNAT: Boolean; stdcall;
begin
  if Assigned(BindSteamUser_IsBehindNAT) then
    Result := BindSteamUser_IsBehindNAT()
  else
    Result := False;
end;

procedure SteamwrapAdvertiseGame(steamidgameserver: Pointer; ipserver: Integer; portserver: Integer); stdcall;
begin
  if Assigned(BindSteamUser_AdvertiseGame) then
    BindSteamUser_AdvertiseGame(PSteamHandle(steamidgameserver)^, ipserver, portserver);
end;

procedure SteamwrapRequestEncryptedAppTicket(var datatoinclude: Pointer; cdatatoinclude: Integer; var steamapicall: Pointer); stdcall;
begin
  if Assigned(BindSteamUser_RequestEncryptedAppTicket) then begin
    if steamapicall = nil then GetMem(steamapicall, SizeOf(TSteamHandle));
    PInt64(steamapicall)^ := BindSteamUser_RequestEncryptedAppTicket(datatoinclude, cdatatoinclude);
  end;
end;

function SteamwrapGetPlayerSteamLevel: Integer; stdcall;
begin
  if Assigned(BindSteamUser_GetPlayerSteamLevel) then
    Result := BindSteamUser_GetPlayerSteamLevel()
  else
    Result := 0;
end;

function SteamwrapRequestCurrentStats: Boolean; stdcall;
begin
  if Assigned(BindSteamUserStats_RequestCurrentStats) then
    Result := BindSteamUserStats_RequestCurrentStats()
  else
    Result := False;
end;

function SteamwrapGetStatInt32(name: AnsiString; var data: Integer): Boolean; stdcall;
begin
  if Assigned(BindSteamUserStats_GetStatInt32) then
    Result := BindSteamUserStats_GetStatInt32(@name[1], @data)
  else
    Result := False;
end;

function SteamwrapGetStatFloat(name: AnsiString; var data: Single): Boolean; stdcall;
begin
  if Assigned(BindSteamUserStats_GetStatFloat) then
    Result := BindSteamUserStats_GetStatFloat(@name[1], @data)
  else
    Result := False;
end;

function SteamwrapSetStatInt32(name: AnsiString; data: Integer): Boolean; stdcall;
begin
  if Assigned(BindSteamUserStats_SetStatInt32) then
    Result := BindSteamUserStats_SetStatInt32(@name[1], @data)
  else
    Result := False;
end;

function SteamwrapSetStatFloat(name: AnsiString; data: Single): Boolean; stdcall;
begin
  if Assigned(BindSteamUserStats_SetStatFloat) then
    Result := BindSteamUserStats_SetStatFloat(@name[1], @data)
  else
    Result := False;
end;

function SteamwrapUpdateAvgRateStat(name: AnsiString; countthissession: Single; sessionlength: Single): Boolean; stdcall;
begin
  if Assigned(BindSteamUserStats_UpdateAvgRateStat) then
    Result := BindSteamUserStats_UpdateAvgRateStat(@name[1], countthissession, sessionlength)
  else
    Result := False;
end;

function SteamwrapGetAchievement(name: AnsiString; var achieved: Boolean): Boolean; stdcall;
begin
  if Assigned(BindSteamUserStats_GetAchievement) then
    Result := BindSteamUserStats_GetAchievement(@name[1], @achieved)
  else
    Result := False;
end;

function SteamwrapSetAchievement(name: AnsiString): Boolean; stdcall;
begin
  if Assigned(BindSteamUserStats_SetAchievement) then
    Result := BindSteamUserStats_SetAchievement(@name[1])
  else
    Result := False;
end;

function SteamwrapClearAchievement(name: AnsiString): Boolean; stdcall;
begin
  if Assigned(BindSteamUserStats_ClearAchievement) then
    Result := BindSteamUserStats_ClearAchievement(@name[1])
  else
    Result := False;
end;

function SteamwrapGetAchievementAndUnlockTime(name: AnsiString; var achieved: Boolean; var unlocktime: Integer): Boolean; stdcall;
begin
  if Assigned(BindSteamUserStats_GetAchievementAndUnlockTime) then
    Result := BindSteamUserStats_GetAchievementAndUnlockTime(@name[1], @achieved, @unlocktime)
  else
    Result := False;
end;

function SteamwrapStoreStats: Boolean; stdcall;
begin
  if Assigned(BindSteamUserStats_StoreStats) then
    Result := BindSteamUserStats_StoreStats()
  else
    Result := False;
end;

function SteamwrapGetAchievementIcon(name: AnsiString): Integer; stdcall;
begin
  if Assigned(BindSteamUserStats_GetAchievementIcon) then
    Result := BindSteamUserStats_GetAchievementIcon(@name[1])
  else
    Result := 0;
end;

function SteamwrapGetAchievementDisplayAttribute(name: AnsiString; key: AnsiString): AnsiString; stdcall;
begin
  if Assigned(BindSteamUserStats_GetAchievementDisplayAttribute) then
    Result := BindSteamUserStats_GetAchievementDisplayAttribute(@name[1], @key[1])
  else
    Result := '';
end;

function SteamwrapIndicateAchievementProgress(name: AnsiString; curprogress: Integer; maxprogress: Integer): Boolean; stdcall;
begin
  if Assigned(BindSteamUserStats_IndicateAchievementProgress) then
    Result := BindSteamUserStats_IndicateAchievementProgress(@name[1], curprogress, maxprogress)
  else
    Result := False;
end;

function SteamwrapGetNumAchievements: Integer; stdcall;
begin
  if Assigned(BindSteamUserStats_GetNumAchievements) then
    Result := BindSteamUserStats_GetNumAchievements()
  else
    Result := 0;
end;

function SteamwrapGetAchievementName(achievement: Integer): AnsiString; stdcall;
begin
  if Assigned(BindSteamUserStats_GetAchievementName) then
    Result := BindSteamUserStats_GetAchievementName(achievement)
  else
    Result := '';
end;

function SteamwrapGetUserStatInt32(const steamiduser: Pointer; name: AnsiString; var data: Integer): Boolean; stdcall;
begin
  if Assigned(BindSteamUserStats_GetUserStatInt32) then
    begin
    if steamiduser = nil then begin Result := False; Exit end;
    Result := BindSteamUserStats_GetUserStatInt32(PSteamHandle(steamiduser)^, @name[1], @data);
  end
  else
    Result := False;
end;

function SteamwrapGetUserStatFloat(const steamiduser: Pointer; name: AnsiString; var data: Single): Boolean; stdcall;
begin
  if Assigned(BindSteamUserStats_GetUserStatFloat) then
    begin
    if steamiduser = nil then begin Result := False; Exit end;
    Result := BindSteamUserStats_GetUserStatFloat(PSteamHandle(steamiduser)^, @name[1], @data);
  end
  else
    Result := False;
end;

function SteamwrapGetUserAchievement(const steamiduser: Pointer; name: AnsiString; var achieved: Boolean): Boolean; stdcall;
begin
  if Assigned(BindSteamUserStats_GetUserAchievement) then
    begin
    if steamiduser = nil then begin Result := False; Exit end;
    Result := BindSteamUserStats_GetUserAchievement(PSteamHandle(steamiduser)^, @name[1], @achieved);
  end
  else
    Result := False;
end;

function SteamwrapGetUserAchievementAndUnlockTime(const steamiduser: Pointer; name: AnsiString; var achieved: Boolean; var unlocktime: Integer): Boolean; stdcall;
begin
  if Assigned(BindSteamUserStats_GetUserAchievementAndUnlockTime) then
    begin
    if steamiduser = nil then begin Result := False; Exit end;
    Result := BindSteamUserStats_GetUserAchievementAndUnlockTime(PSteamHandle(steamiduser)^, @name[1], @achieved, @unlocktime);
  end
  else
    Result := False;
end;

procedure SteamwrapFindOrCreateLeaderboard(leaderboardname: AnsiString; leaderboardsortmethod: Integer; leaderboarddisplaytype: Integer; var steamapicall: Pointer); stdcall;
begin
  if Assigned(BindSteamUserStats_FindOrCreateLeaderboard) then begin
    if steamapicall = nil then GetMem(steamapicall, SizeOf(TSteamHandle));
    PInt64(steamapicall)^ := BindSteamUserStats_FindOrCreateLeaderboard(@leaderboardname[1], leaderboardsortmethod, leaderboarddisplaytype);
  end;
end;

procedure SteamwrapFindLeaderboard(leaderboardname: AnsiString; var steamapicall: Pointer); stdcall;
begin
  if Assigned(BindSteamUserStats_FindLeaderboard) then begin
    if steamapicall = nil then GetMem(steamapicall, SizeOf(TSteamHandle));
    PInt64(steamapicall)^ := BindSteamUserStats_FindLeaderboard(@leaderboardname[1]);
  end;
end;

function SteamwrapGetLeaderboardName(const steamleaderboard: Pointer): AnsiString; stdcall;
begin
  if Assigned(BindSteamUserStats_GetLeaderboardName) then begin
    if steamleaderboard = nil then begin Result := ''; Exit end;
    Result := BindSteamUserStats_GetLeaderboardName(PSteamHandle(steamleaderboard)^);
  end
  else
    Result := '';
end;

function SteamwrapGetLeaderboardEntryCount(const steamleaderboard: Pointer): Integer; stdcall;
begin
  if Assigned(BindSteamUserStats_GetLeaderboardEntryCount) then begin
    if steamleaderboard = nil then begin Result := 0; Exit end;
    Result := BindSteamUserStats_GetLeaderboardEntryCount(PSteamHandle(steamleaderboard)^);
  end
  else
    Result := 0;
end;

function SteamwrapGetLeaderboardSortMethod(const steamleaderboard: Pointer): Integer; stdcall;
begin
  if Assigned(BindSteamUserStats_GetLeaderboardSortMethod) then begin
    if steamleaderboard = nil then begin Result := 0; Exit end;
    Result := BindSteamUserStats_GetLeaderboardSortMethod(PSteamHandle(steamleaderboard)^) and $7F;
  end
  else
    Result := 0;
end;

function SteamwrapGetLeaderboardDisplayType(const steamleaderboard: Pointer): Integer; stdcall;
begin
  if Assigned(BindSteamUserStats_GetLeaderboardDisplayType) then begin
    if steamleaderboard = nil then begin Result := 0; Exit end;
    Result := BindSteamUserStats_GetLeaderboardDisplayType(PSteamHandle(steamleaderboard)^) and $7F;
  end
  else
    Result := 0;
end;

function SteamwrapGetDownloadedLeaderboardEntry(const steamleaderboardentries: Pointer; index: Integer; var leaderboardentry: Pointer; var details: Integer; detailsmax: Integer): Boolean; stdcall;
begin
  if Assigned(BindSteamUserStats_GetDownloadedLeaderboardEntry) then begin
    if steamleaderboardentries = nil then begin Result := False; Exit end;
    if leaderboardentry = nil then GetMem(leaderboardentry, 32);
    Result := BindSteamUserStats_GetDownloadedLeaderboardEntry(PSteamHandle(steamleaderboardentries)^, index, leaderboardentry, @details, detailsmax);
  end
  else
    Result := False;
end;

procedure SteamwrapGetNumberOfCurrentPlayers(var steamapicall: Pointer); stdcall;
begin
  if Assigned(BindSteamUserStats_GetNumberOfCurrentPlayers) then begin
    if steamapicall = nil then GetMem(steamapicall, SizeOf(TSteamHandle));
    PInt64(steamapicall)^ := BindSteamUserStats_GetNumberOfCurrentPlayers();
  end;
end;

procedure SteamwrapRequestGlobalAchievementPercentages(var steamapicall: Pointer); stdcall;
begin
  if Assigned(BindSteamUserStats_RequestGlobalAchievementPercentages) then begin
    if steamapicall = nil then GetMem(steamapicall, SizeOf(TSteamHandle));
    PInt64(steamapicall)^ := BindSteamUserStats_RequestGlobalAchievementPercentages();
  end;
end;

function SteamwrapGetMostAchievedAchievementInfo(var name: AnsiString; namebuflen: Integer; var percent: Single; var achieved: Boolean): Integer; stdcall;
begin
  if Assigned(BindSteamUserStats_GetMostAchievedAchievementInfo) then begin
    SetLength(name, namebuflen);
    Result := BindSteamUserStats_GetMostAchievedAchievementInfo(@name[1], namebuflen, @percent, @achieved);
  end
  else
    Result := 0;
end;

function SteamwrapGetAchievementAchievedPercent(name: AnsiString; var percent: Single): Boolean; stdcall;
begin
  if Assigned(BindSteamUserStats_GetAchievementAchievedPercent) then
    Result := BindSteamUserStats_GetAchievementAchievedPercent(@name[1], @percent)
  else
    Result := False;
end;

procedure SteamwrapRequestGlobalStats(historydays: Integer; var steamapicall: Pointer); stdcall;
begin
  if Assigned(BindSteamUserStats_RequestGlobalStats) then begin
    if steamapicall = nil then GetMem(steamapicall, SizeOf(TSteamHandle));
    PInt64(steamapicall)^ := BindSteamUserStats_RequestGlobalStats(historydays);
  end;
end;

function SteamwrapGetGlobalStatInt64(statname: AnsiString; var data: Pointer): Boolean; stdcall;
begin
  if Assigned(BindSteamUserStats_GetGlobalStatInt64) then begin
    if data = nil then GetMem(data, 8);
    Result := BindSteamUserStats_GetGlobalStatInt64(@statname[1], data);
  end
  else
    Result := False;
end;

function SteamwrapGetGlobalStatDouble(statname: AnsiString; var data: Pointer): Boolean; stdcall;
begin
  if Assigned(BindSteamUserStats_GetGlobalStatDouble) then begin
    if data = nil then GetMem(data, 8);
    Result := BindSteamUserStats_GetGlobalStatDouble(@statname[1], data);
  end
  else
    Result := False;
end;

function SteamwrapGetGlobalStatHistoryInt64(statname: AnsiString; var data: Pointer; cdata: Integer): Integer; stdcall;
begin
  if Assigned(BindSteamUserStats_GetGlobalStatHistoryInt64) then begin
    if data = nil then GetMem(data, 8);
    Result := BindSteamUserStats_GetGlobalStatHistoryInt64(@statname[1], data, cdata);
  end
  else
    Result := 0;
end;

function SteamwrapGetGlobalStatHistoryDouble(statname: AnsiString; var data: Pointer; cdata: Integer): Integer; stdcall;
begin
  if Assigned(BindSteamUserStats_GetGlobalStatHistoryDouble) then begin
    if data = nil then GetMem(data, 8);
    Result := BindSteamUserStats_GetGlobalStatHistoryDouble(@statname[1], data, cdata);
  end
  else
    Result := 0;
end;

function SteamwrapFriendsGetPersonaName: AnsiString; stdcall;
begin
  if Assigned(BindSteamFriends_GetPersonaName) then
    Result := BindSteamFriends_GetPersonaName()
  else
    Result := '';
end;

function SteamwrapFriendsSetPersonaName(var name: AnsiString): Integer; stdcall;
begin
  if Assigned(BindSteamFriends_SetPersonaName) then
    Result := BindSteamFriends_SetPersonaName(@name[1])
  else
    Result := 0;
end;

function SteamwrapFriendsGetPersonaState: Integer; stdcall;
begin
  if Assigned(BindSteamFriends_GetPersonaState) then
    Result := BindSteamFriends_GetPersonaState()
  else
    Result := 0;
end;

procedure SteamwrapFriendsGetFriendByIndex(friendindex: Integer; friendflags: Integer; var steamid: Pointer); stdcall;
begin
  if Assigned(BindSteamFriends_GetFriendByIndex) then begin
    if steamid = nil then GetMem(steamid, SizeOf(TSteamHandle));
    PSteamHandle(steamid)^ := BindSteamFriends_GetFriendByIndex(friendindex, friendflags);
  end;
end;

function SteamwrapFriendsGetFriendRelationship(const friendid: Pointer): Integer; stdcall;
begin
  if Assigned(BindSteamFriends_GetFriendRelationship) then
    if friendid <> nil then
      Result := BindSteamFriends_GetFriendRelationship(PSteamHandle(friendid)^)
    else
      Result := 0
  else
    Result := 0;
end;

function SteamwrapFriendsGetFriendPersonaState(const friendid: Pointer): Integer; stdcall;
begin
  if Assigned(BindSteamFriends_GetFriendPersonaState) then
    if friendid <> nil then
      Result := BindSteamFriends_GetFriendPersonaState(PSteamHandle(friendid)^)
    else
      Result := 0
  else
    Result := 0;
end;

function SteamwrapFriendsGetFriendPersonaName(const friendid: Pointer): AnsiString; stdcall;
begin
  if Assigned(BindSteamFriends_GetFriendPersonaName) then
    if friendid <> nil then
      Result := BindSteamFriends_GetFriendPersonaName(PSteamHandle(friendid)^)
    else
      Result := ''
  else
    Result := '';
end;

function SteamwrapFriendsGetFriendGamePlayed(const friendid: Pointer; var friendgameinfo: Pointer): Boolean; stdcall;
begin
  if Assigned(BindSteamFriends_GetFriendGamePlayed) then begin
    if friendgameinfo = nil then GetMem(friendgameinfo, 24);
    if friendid <> nil then
      Result := BindSteamFriends_GetFriendGamePlayed(PSteamHandle(friendid)^, friendgameinfo)
    else
      Result := False;
  end
  else
    Result := False;
end;

function SteamwrapFriendsGetFriendPersonaNameHistory(const friendid: Pointer; personanamenum: Integer): AnsiString; stdcall;
begin
  if Assigned(BindSteamFriends_GetFriendPersonaNameHistory) then
    if friendid <> nil then
      Result := BindSteamFriends_GetFriendPersonaNameHistory(PSteamHandle(friendid)^, personanamenum)
    else
      Result := ''
  else
    Result := '';
end;

function SteamwrapFriendsGetPlayerNickname(const playerid: Pointer): AnsiString; stdcall;
begin
  if Assigned(BindSteamFriends_GetPlayerNickname) then
    if playerid <> nil then
      Result := BindSteamFriends_GetPlayerNickname(PSteamHandle(playerid)^)
    else
      Result := ''
  else
    Result := '';
end;

function SteamwrapFriendsHasFriend(const friendid: Pointer; friendflags: Integer): Boolean; stdcall;
begin
  if Assigned(BindSteamFriends_HasFriend) then
    if friendid <> nil then
      Result := BindSteamFriends_HasFriend(PSteamHandle(friendid)^, friendflags)
    else
      Result := False
  else
    Result := False;
end;

function SteamwrapIsSubscribed: Boolean; stdcall;
begin
  if Assigned(BindSteamApps_IsSubscribed) then
    Result := BindSteamApps_IsSubscribed()
  else
    Result := False;
end;

function SteamwrapIsLowViolence: Boolean; stdcall;
begin
  if Assigned(BindSteamApps_IsLowViolence) then
    Result := BindSteamApps_IsLowViolence()
  else
    Result := False;
end;

function SteamwrapIsCybercafe: Boolean; stdcall;
begin
  if Assigned(BindSteamApps_IsCybercafe) then
    Result := BindSteamApps_IsCybercafe()
  else
    Result := False;
end;

function SteamwrapIsVACBanned: Boolean; stdcall;
begin
  if Assigned(BindSteamApps_IsVACBanned) then
    Result := BindSteamApps_IsVACBanned()
  else
    Result := False;
end;

function SteamwrapGetCurrentGameLanguage: AnsiString; stdcall;
begin
  if Assigned(BindSteamApps_GetCurrentGameLanguage) then
    Result := BindSteamApps_GetCurrentGameLanguage()
  else
    Result := '';
end;

function SteamwrapGetAvailableGameLanguages: AnsiString; stdcall;
begin
  if Assigned(BindSteamApps_GetAvailableGameLanguages) then
    Result := BindSteamApps_GetAvailableGameLanguages()
  else
    Result := '';
end;

function SteamwrapIsSubscribedFromFreeWeekend: Boolean; stdcall;
begin
  if Assigned(BindSteamApps_IsSubscribedFromFreeWeekend) then
    Result := BindSteamApps_IsSubscribedFromFreeWeekend()
  else
    Result := False;
end;

function SteamwrapGetDLCCount: Integer; stdcall;
begin
  if Assigned(BindSteamApps_GetDLCCount) then
    Result := BindSteamApps_GetDLCCount()
  else
    Result := 0;
end;

function SteamwrapGetDLCDataByIndex(idlc: Integer; var appid: Integer; var isavailable: Boolean; var name: AnsiString; namepbuffersize: Integer): Boolean; stdcall;
begin
  if Assigned(BindSteamApps_GetDLCDataByIndex) then begin
    SetLength(name, namepbuffersize);
    Result := BindSteamApps_GetDLCDataByIndex(idlc, @appid, @isavailable, @name[1], namepbuffersize);
  end
  else
    Result := False;
end;

procedure SteamwrapRequestAppProofOfPurchaseKey(appid: Integer); stdcall;
begin
  if Assigned(BindSteamApps_RequestAppProofOfPurchaseKey) then
    BindSteamApps_RequestAppProofOfPurchaseKey(appid);
end;

function SteamwrapGetCurrentBetaName(var name: AnsiString; namepbuffersize: Integer): Boolean; stdcall;
begin
  if Assigned(BindSteamApps_GetCurrentBetaName) then begin
    SetLength(name, namepbuffersize);
    Result := BindSteamApps_GetCurrentBetaName(@name[1], namepbuffersize);
  end
  else
    Result := False;
end;

function SteamwrapGetAppInstallDir(appid: Integer; var folder: AnsiString; folderpbuffersize: Integer): Integer; stdcall;
begin
  if Assigned(BindSteamApps_GetAppInstallDir) then begin
    SetLength(folder, folderpbuffersize);
    Result := BindSteamApps_GetAppInstallDir(appid, @folder[1], folderpbuffersize);
  end
  else
    Result := 0;
end;

procedure SteamwrapGetAppOwner(var steamid: Pointer); stdcall;
begin
  if Assigned(BindSteamApps_GetAppOwner) then begin
    if steamid = nil then GetMem(steamid, SizeOf(TSteamHandle));
    PSteamHandle(steamid)^ := BindSteamApps_GetAppOwner();
  end;
end;

function SteamwrapGetLaunchQueryParam(var key: AnsiString): AnsiString; stdcall;
begin
  if Assigned(BindSteamApps_GetLaunchQueryParam) then
    Result := BindSteamApps_GetLaunchQueryParam(@key[1])
  else
    Result := '';
end;

function SteamwrapAppListGetNumInstalledApps: Integer; stdcall;
begin
  if Assigned(BindSteamAppList_GetNumInstalledApps) then
    Result := BindSteamAppList_GetNumInstalledApps()
  else
    Result := 0;
end;

function SteamwrapAppListGetAppName(nappid: Integer; var name: AnsiString; namemax: Integer): Integer; stdcall;
begin
  if Assigned(BindSteamAppList_GetAppName) then begin
    SetLength(name, namemax);
    Result := BindSteamAppList_GetAppName(nappid, @name[1], namemax);
  end
  else
    Result := -1;
end;

function SteamwrapAppListGetAppInstallDir(nappid: Integer; var directory: AnsiString; namemax: Integer): Integer; stdcall;
begin
  if Assigned(BindSteamAppList_GetAppInstallDir) then begin
    SetLength(directory, namemax);
    Result := BindSteamAppList_GetAppInstallDir(nappid, @directory[1], namemax);
  end
  else
    Result := -1;
end;

end.
