unit XSteamApp;
{$I oc3.inc}

{ steamapp.dll binding (InitSteam / SteamTriggerAchievements / SteamClearAchievements; loaded by
  GameUnit358.Sub_006ECCA0) and the steamwrap.dll loader Sub_006ED1F0 (slots in GameUnit404).
  Without Steam: the libraries are absent, the loaders return False and every query returns -1 as in the game. }

interface

uses Windows, SysUtils, OSWVectorLists;

type
  TSteamInitSteam = function: Integer; stdcall;
  TSteamAchievements = function(Count: Integer; Ids: PInteger): Integer; stdcall;

var
  SteamAppPath: AnsiString = 'steamapp.dll';    { 0x8FA4E4 }
  SteamAppModule: HMODULE = 0;                  { 0x8FA4E8 }
  AchievementIds: TIntegerList;                 { 0x90493C }
  EntryInitSteam: TSteamInitSteam;              { 0x904940 }
  EntrySteamTriggerAchievements: TSteamAchievements; { 0x904944 }
  EntrySteamClearAchievements: TSteamAchievements;   { 0x904948 }

procedure Sub_006ECE00;                                                         { unload steamapp.dll }
function Sub_006ECE58: Boolean;                                                 { steamapp.dll loaded }
function Sub_006ECE64: Integer;                                                 { InitSteam }
function Sub_006ECEB8(const List: AnsiString; Delimiter, Quote: AnsiChar): Integer; { trigger achievements }
function Sub_006ECFF8(const List: AnsiString; Delimiter, Quote: AnsiChar): Integer; { clear achievements }
function Sub_006ED1E0(Name: PAnsiChar): Pointer;                                { steamwrap export }
function Sub_006ED1F0(FileName: AnsiString): Boolean;                           { load steamwrap.dll }

implementation

uses
  D7StrFloat, ValueReader, OSWUtils, GameUnit404;

var
  Saved8087CW: Word;                            { 0x904950 }

{ 0x6ECE00 }
procedure Sub_006ECE00;
begin
  try
    if SteamAppModule <> 0 then
      FreeLibrary(SteamAppModule);
  finally
    EntryInitSteam := nil;
    EntrySteamTriggerAchievements := nil;
    EntrySteamClearAchievements := nil;
    SteamAppModule := 0;
  end;
end;

{ 0x6ECE58 }
function Sub_006ECE58: Boolean;
begin
  Result := SteamAppModule <> 0;
end;

{ 0x6ECE64 }
function Sub_006ECE64: Integer;
begin
  try
    if Sub_006ECE58 and Assigned(EntryInitSteam) then
      Result := EntryInitSteam()
    else
      Result := -1;
  except
    Result := -1;
  end;
end;

{ shared body of 0x6ECEB8 / 0x6ECFF8 (two identical copies in the game) }
procedure FillAchievementIds(const List: AnsiString; Delimiter, Quote: AnsiChar);
var
  I, N: Integer;
  S: AnsiString;
begin
  AchievementIds.Sub_004A96C4;
  if Sub_00848484(List) then
    AchievementIds.Sub_004AA56C(D7StrToIntDef(List, 0))
  else if Sub_0089AF80(List, Delimiter) then
  begin
    N := Sub_0089AFC0(List, Delimiter, Quote);
    for I := 0 to N - 1 do
    begin
      S := Sub_0089B0B8(List, Delimiter, Quote, I);
      AchievementIds.Sub_004AA56C(D7StrToIntDef(S, 0));
    end;
  end;
end;

{ 0x6ECEB8 }
function Sub_006ECEB8(const List: AnsiString; Delimiter, Quote: AnsiChar): Integer;
var
  Count: Integer;
begin
  try
    if Sub_006ECE58 and Assigned(EntrySteamTriggerAchievements) then
    begin
      FillAchievementIds(List, Delimiter, Quote);
      Count := AchievementIds.FCount;
      if Count > 0 then
        Result := EntrySteamTriggerAchievements(Count, PInteger(AchievementIds.FList))
      else
        Result := Count;
    end
    else
      Result := -1;
  except
    Result := -1;
  end;
end;

{ 0x6ECFF8 }
function Sub_006ECFF8(const List: AnsiString; Delimiter, Quote: AnsiChar): Integer;
var
  Count: Integer;
begin
  try
    if Sub_006ECE58 and Assigned(EntrySteamClearAchievements) then
    begin
      FillAchievementIds(List, Delimiter, Quote);
      Count := AchievementIds.FCount;
      if Count > 0 then
        Result := EntrySteamClearAchievements(Count, PInteger(AchievementIds.FList))
      else
        Result := Count;
    end
    else
      Result := -1;
  except
    Result := -1;
  end;
end;

{ 0x6ED1E0 }
function Sub_006ED1E0(Name: PAnsiChar): Pointer;
begin
  Result := GetProcAddress(SteamwrapModule, Name);
end;

{ 0x6ED1F0: the export slots are filled in address order 0x904954..0x90511C }
function Sub_006ED1F0(FileName: AnsiString): Boolean;
begin
  Result := False;
  try
    Sub_006F3370;
    if Length(FileName) = 0 then
      FileName := 'steamwrap.dll';
    SteamwrapModule := LoadLibraryA(PAnsiChar(FileName));
    if SteamwrapModule = 0 then
    begin
      Sub_006F3370;
      Exit;
    end;
    SteamwrapPath := FileName;
    EntrySystem_InitWrapper := Sub_006ED1E0('System_InitWrapper');
    EntrySystem_ShutdownWrapper := Sub_006ED1E0('System_ShutdownWrapper');
    EntrySystem_IsSteamRunning := Sub_006ED1E0('System_IsSteamRunning');
    EntrySystem_RestartAppIfNecessary := Sub_006ED1E0('System_RestartAppIfNecessary');
    EntrySystem_WriteMiniDump := Sub_006ED1E0('System_WriteMiniDump');
    EntrySystem_SetMiniDumpComment := Sub_006ED1E0('System_SetMiniDumpComment');
    EntrySystem_RunCallbacks := Sub_006ED1E0('System_RunCallbacks');
    EntrySystem_RegisterCallbacks := Sub_006ED1E0('System_RegisterCallbacks');
    EntrySteamMusic_IsEnabled := Sub_006ED1E0('SteamMusic_IsEnabled');
    EntrySteamMusic_IsPlaying := Sub_006ED1E0('SteamMusic_IsPlaying');
    EntrySteamMusic_GetPlaybackStatus := Sub_006ED1E0('SteamMusic_GetPlaybackStatus');
    EntrySteamMusic_Play := Sub_006ED1E0('SteamMusic_Play');
    EntrySteamMusic_Pause := Sub_006ED1E0('SteamMusic_Pause');
    EntrySteamMusic_PlayPrevious := Sub_006ED1E0('SteamMusic_PlayPrevious');
    EntrySteamMusic_PlayNext := Sub_006ED1E0('SteamMusic_PlayNext');
    EntrySteamMusic_SetVolume := Sub_006ED1E0('SteamMusic_SetVolume');
    EntrySteamMusic_GetVolume := Sub_006ED1E0('SteamMusic_GetVolume');
    EntrySteamMusicRemote_RegisterSteamMusicRemote := Sub_006ED1E0('SteamMusicRemote_RegisterSteamMusicRemote');
    EntrySteamMusicRemote_DeregisterSteamMusicRemote := Sub_006ED1E0('SteamMusicRemote_DeregisterSteamMusicRemote');
    EntrySteamMusicRemote_IsCurrentMusicRemote := Sub_006ED1E0('SteamMusicRemote_IsCurrentMusicRemote');
    EntrySteamMusicRemote_ActivationSuccess := Sub_006ED1E0('SteamMusicRemote_ActivationSuccess');
    EntrySteamMusicRemote_SetDisplayName := Sub_006ED1E0('SteamMusicRemote_SetDisplayName');
    EntrySteamMusicRemote_SetPNGIcon_64x64 := Sub_006ED1E0('SteamMusicRemote_SetPNGIcon_64x64');
    EntrySteamMusicRemote_EnablePlayPrevious := Sub_006ED1E0('SteamMusicRemote_EnablePlayPrevious');
    EntrySteamMusicRemote_EnablePlayNext := Sub_006ED1E0('SteamMusicRemote_EnablePlayNext');
    EntrySteamMusicRemote_EnableShuffled := Sub_006ED1E0('SteamMusicRemote_EnableShuffled');
    EntrySteamMusicRemote_EnableLooped := Sub_006ED1E0('SteamMusicRemote_EnableLooped');
    EntrySteamMusicRemote_EnableQueue := Sub_006ED1E0('SteamMusicRemote_EnableQueue');
    EntrySteamMusicRemote_EnablePlaylists := Sub_006ED1E0('SteamMusicRemote_EnablePlaylists');
    EntrySteamMusicRemote_UpdatePlaybackStatus := Sub_006ED1E0('SteamMusicRemote_UpdatePlaybackStatus');
    EntrySteamMusicRemote_UpdateShuffled := Sub_006ED1E0('SteamMusicRemote_UpdateShuffled');
    EntrySteamMusicRemote_UpdateLooped := Sub_006ED1E0('SteamMusicRemote_UpdateLooped');
    EntrySteamMusicRemote_UpdateVolume := Sub_006ED1E0('SteamMusicRemote_UpdateVolume');
    EntrySteamMusicRemote_CurrentEntryWillChange := Sub_006ED1E0('SteamMusicRemote_CurrentEntryWillChange');
    EntrySteamMusicRemote_CurrentEntryIsAvailable := Sub_006ED1E0('SteamMusicRemote_CurrentEntryIsAvailable');
    EntrySteamMusicRemote_UpdateCurrentEntryText := Sub_006ED1E0('SteamMusicRemote_UpdateCurrentEntryText');
    EntrySteamMusicRemote_UpdateCurrentEntryElapsedSeconds := Sub_006ED1E0('SteamMusicRemote_UpdateCurrentEntryElapsedSeconds');
    EntrySteamMusicRemote_UpdateCurrentEntryCoverArt := Sub_006ED1E0('SteamMusicRemote_UpdateCurrentEntryCoverArt');
    EntrySteamMusicRemote_CurrentEntryDidChange := Sub_006ED1E0('SteamMusicRemote_CurrentEntryDidChange');
    EntrySteamMusicRemote_QueueWillChange := Sub_006ED1E0('SteamMusicRemote_QueueWillChange');
    EntrySteamMusicRemote_ResetQueueEntries := Sub_006ED1E0('SteamMusicRemote_ResetQueueEntries');
    EntrySteamMusicRemote_SetQueueEntry := Sub_006ED1E0('SteamMusicRemote_SetQueueEntry');
    EntrySteamMusicRemote_SetCurrentQueueEntry := Sub_006ED1E0('SteamMusicRemote_SetCurrentQueueEntry');
    EntrySteamMusicRemote_QueueDidChange := Sub_006ED1E0('SteamMusicRemote_QueueDidChange');
    EntrySteamMusicRemote_PlaylistWillChange := Sub_006ED1E0('SteamMusicRemote_PlaylistWillChange');
    EntrySteamMusicRemote_ResetPlaylistEntries := Sub_006ED1E0('SteamMusicRemote_ResetPlaylistEntries');
    EntrySteamMusicRemote_SetPlaylistEntry := Sub_006ED1E0('SteamMusicRemote_SetPlaylistEntry');
    EntrySteamMusicRemote_SetCurrentPlaylistEntry := Sub_006ED1E0('SteamMusicRemote_SetCurrentPlaylistEntry');
    EntrySteamMusicRemote_PlaylistDidChange := Sub_006ED1E0('SteamMusicRemote_PlaylistDidChange');
    EntrySteamUtils_GetSecondsSinceAppActive := Sub_006ED1E0('SteamUtils_GetSecondsSinceAppActive');
    EntrySteamUtils_GetSecondsSinceComputerActive := Sub_006ED1E0('SteamUtils_GetSecondsSinceComputerActive');
    EntrySteamUtils_GetConnectedUniverse := Sub_006ED1E0('SteamUtils_GetConnectedUniverse');
    EntrySteamUtils_GetServerRealTime := Sub_006ED1E0('SteamUtils_GetServerRealTime');
    EntrySteamUtils_GetIPCountry := Sub_006ED1E0('SteamUtils_GetIPCountry');
    EntrySteamUtils_GetImageSize := Sub_006ED1E0('SteamUtils_GetImageSize');
    EntrySteamUtils_GetImageRGBA := Sub_006ED1E0('SteamUtils_GetImageRGBA');
    EntrySteamUtils_GetCSERIPPort := Sub_006ED1E0('SteamUtils_GetCSERIPPort');
    EntrySteamUtils_GetCurrentBatteryPower := Sub_006ED1E0('SteamUtils_GetCurrentBatteryPower');
    EntrySteamUtils_GetAppID := Sub_006ED1E0('SteamUtils_GetAppID');
    EntrySteamUtils_SetOverlayNotificationPosition := Sub_006ED1E0('SteamUtils_SetOverlayNotificationPosition');
    EntrySteamUtils_IsAPICallCompleted := Sub_006ED1E0('SteamUtils_IsAPICallCompleted');
    EntrySteamUtils_GetAPICallFailureReason := Sub_006ED1E0('SteamUtils_GetAPICallFailureReason');
    EntrySteamUtils_GetAPICallResult := Sub_006ED1E0('SteamUtils_GetAPICallResult');
    EntrySteamUtils_GetIPCCallCount := Sub_006ED1E0('SteamUtils_GetIPCCallCount');
    EntrySteamUtils_SetWarningMessageHook := Sub_006ED1E0('SteamUtils_SetWarningMessageHook');
    EntrySteamUtils_IsOverlayEnabled := Sub_006ED1E0('SteamUtils_IsOverlayEnabled');
    EntrySteamUtils_OverlayNeedsPresent := Sub_006ED1E0('SteamUtils_OverlayNeedsPresent');
    EntrySteamUtils_ShowGamepadTextInput := Sub_006ED1E0('SteamUtils_ShowGamepadTextInput');
    EntrySteamUtils_GetEnteredGamepadTextLength := Sub_006ED1E0('SteamUtils_GetEnteredGamepadTextLength');
    EntrySteamUtils_GetEnteredGamepadTextInput := Sub_006ED1E0('SteamUtils_GetEnteredGamepadTextInput');
    EntrySteamUtils_GetSteamUILanguage := Sub_006ED1E0('SteamUtils_GetSteamUILanguage');
    EntrySteamUtils_IsSteamRunningInVR := Sub_006ED1E0('SteamUtils_IsSteamRunningInVR');
    EntrySteamUser_GetSteamUser := Sub_006ED1E0('SteamUser_GetSteamUser');
    EntrySteamUser_IsLoggedOn := Sub_006ED1E0('SteamUser_IsLoggedOn');
    EntrySteamUser_GetSteamID := Sub_006ED1E0('SteamUser_GetSteamID');
    EntrySteamUser_InitiateGameConnection := Sub_006ED1E0('SteamUser_InitiateGameConnection');
    EntrySteamUser_TerminateGameConnection := Sub_006ED1E0('SteamUser_TerminateGameConnection');
    EntrySteamUser_TrackAppUsageEvent := Sub_006ED1E0('SteamUser_TrackAppUsageEvent');
    EntrySteamUser_GetUserDataFolder := Sub_006ED1E0('SteamUser_GetUserDataFolder');
    EntrySteamUser_StartVoiceRecording := Sub_006ED1E0('SteamUser_StartVoiceRecording');
    EntrySteamUser_StopVoiceRecording := Sub_006ED1E0('SteamUser_StopVoiceRecording');
    EntrySteamUser_GetAvailableVoice := Sub_006ED1E0('SteamUser_GetAvailableVoice');
    EntrySteamUser_GetVoice := Sub_006ED1E0('SteamUser_GetVoice');
    EntrySteamUser_DecompressVoice := Sub_006ED1E0('SteamUser_DecompressVoice');
    EntrySteamUser_GetVoiceOptimalSampleRate := Sub_006ED1E0('SteamUser_GetVoiceOptimalSampleRate');
    EntrySteamUser_GetAuthSessionTicket := Sub_006ED1E0('SteamUser_GetAuthSessionTicket');
    EntrySteamUser_BeginAuthSession := Sub_006ED1E0('SteamUser_BeginAuthSession');
    EntrySteamUser_EndAuthSession := Sub_006ED1E0('SteamUser_EndAuthSession');
    EntrySteamUser_CancelAuthTicket := Sub_006ED1E0('SteamUser_CancelAuthTicket');
    EntrySteamUser_UserHasLicenseForApp := Sub_006ED1E0('SteamUser_UserHasLicenseForApp');
    EntrySteamUser_IsBehindNAT := Sub_006ED1E0('SteamUser_IsBehindNAT');
    EntrySteamUser_AdvertiseGame := Sub_006ED1E0('SteamUser_AdvertiseGame');
    EntrySteamUser_RequestEncryptedAppTicket := Sub_006ED1E0('SteamUser_RequestEncryptedAppTicket');
    EntrySteamUser_GetEncryptedAppTicket := Sub_006ED1E0('SteamUser_GetEncryptedAppTicket');
    EntrySteamUser_GetGameBadgeLevel := Sub_006ED1E0('SteamUser_GetGameBadgeLevel');
    EntrySteamUser_GetPlayerSteamLevel := Sub_006ED1E0('SteamUser_GetPlayerSteamLevel');
    EntrySteamHTMLSurface_Init := Sub_006ED1E0('SteamHTMLSurface_Init');
    EntrySteamHTMLSurface_Shutdown := Sub_006ED1E0('SteamHTMLSurface_Shutdown');
    EntrySteamHTMLSurface_CreateBrowser := Sub_006ED1E0('SteamHTMLSurface_CreateBrowser');
    EntrySteamHTMLSurface_LoadURL := Sub_006ED1E0('SteamHTMLSurface_LoadURL');
    EntrySteamHTMLSurface_Resize := Sub_006ED1E0('SteamHTMLSurface_Resize');
    EntrySteamHTMLSurface_RemoveBrowser := Sub_006ED1E0('SteamHTMLSurface_RemoveBrowser');
    EntrySteamHTMLSurface_MouseUp := Sub_006ED1E0('SteamHTMLSurface_MouseUp');
    EntrySteamHTMLSurface_MouseDown := Sub_006ED1E0('SteamHTMLSurface_MouseDown');
    EntrySteamHTMLSurface_MouseDoubleClick := Sub_006ED1E0('SteamHTMLSurface_MouseDoubleClick');
    EntrySteamHTMLSurface_MouseMove := Sub_006ED1E0('SteamHTMLSurface_MouseMove');
    EntrySteamHTMLSurface_MouseWheel := Sub_006ED1E0('SteamHTMLSurface_MouseWheel');
    EntrySteamHTMLSurface_KeyDown := Sub_006ED1E0('SteamHTMLSurface_KeyDown');
    EntrySteamHTMLSurface_KeyUp := Sub_006ED1E0('SteamHTMLSurface_KeyUp');
    EntrySteamHTMLSurface_KeyChar := Sub_006ED1E0('SteamHTMLSurface_KeyChar');
    EntrySteamHTMLSurface_AllowStartRequest := Sub_006ED1E0('SteamHTMLSurface_AllowStartRequest');
    EntrySteamHTMLSurface_JSDialogResponse := Sub_006ED1E0('SteamHTMLSurface_JSDialogResponse');
    EntrySteamHTMLSurface_FileLoadDialogResponse := Sub_006ED1E0('SteamHTMLSurface_FileLoadDialogResponse');
    EntrySteamHTMLSurface_StopLoad := Sub_006ED1E0('SteamHTMLSurface_StopLoad');
    EntrySteamHTMLSurface_Reload := Sub_006ED1E0('SteamHTMLSurface_Reload');
    EntrySteamHTMLSurface_GoBack := Sub_006ED1E0('SteamHTMLSurface_GoBack');
    EntrySteamHTMLSurface_GoForward := Sub_006ED1E0('SteamHTMLSurface_GoForward');
    EntrySteamHTMLSurface_AddHeader := Sub_006ED1E0('SteamHTMLSurface_AddHeader');
    EntrySteamHTMLSurface_ExecuteJavascript := Sub_006ED1E0('SteamHTMLSurface_ExecuteJavascript');
    EntrySteamHTMLSurface_SetHorizontalScroll := Sub_006ED1E0('SteamHTMLSurface_SetHorizontalScroll');
    EntrySteamHTMLSurface_SetVerticalScroll := Sub_006ED1E0('SteamHTMLSurface_SetVerticalScroll');
    EntrySteamHTMLSurface_SetKeyFocus := Sub_006ED1E0('SteamHTMLSurface_SetKeyFocus');
    EntrySteamHTMLSurface_ViewSource := Sub_006ED1E0('SteamHTMLSurface_ViewSource');
    EntrySteamHTMLSurface_CopyToClipboard := Sub_006ED1E0('SteamHTMLSurface_CopyToClipboard');
    EntrySteamHTMLSurface_PasteFromClipboard := Sub_006ED1E0('SteamHTMLSurface_PasteFromClipboard');
    EntrySteamHTMLSurface_Find := Sub_006ED1E0('SteamHTMLSurface_Find');
    EntrySteamHTMLSurface_StopFind := Sub_006ED1E0('SteamHTMLSurface_StopFind');
    EntrySteamHTMLSurface_GetLinkAtPosition := Sub_006ED1E0('SteamHTMLSurface_GetLinkAtPosition');
    EntrySteamHTMLSurface_SetCookie := Sub_006ED1E0('SteamHTMLSurface_SetCookie');
    EntrySteamHTMLSurface_SetPageScaleFactor := Sub_006ED1E0('SteamHTMLSurface_SetPageScaleFactor');
    EntrySteamUserStats_RequestCurrentStats := Sub_006ED1E0('SteamUserStats_RequestCurrentStats');
    EntrySteamUserStats_GetStatInt32 := Sub_006ED1E0('SteamUserStats_GetStatInt32');
    EntrySteamUserStats_GetStatFloat := Sub_006ED1E0('SteamUserStats_GetStatFloat');
    EntrySteamUserStats_SetStatInt32 := Sub_006ED1E0('SteamUserStats_SetStatInt32');
    EntrySteamUserStats_SetStatFloat := Sub_006ED1E0('SteamUserStats_SetStatFloat');
    EntrySteamUserStats_UpdateAvgRateStat := Sub_006ED1E0('SteamUserStats_UpdateAvgRateStat');
    EntrySteamUserStats_GetAchievement := Sub_006ED1E0('SteamUserStats_GetAchievement');
    EntrySteamUserStats_SetAchievement := Sub_006ED1E0('SteamUserStats_SetAchievement');
    EntrySteamUserStats_ClearAchievement := Sub_006ED1E0('SteamUserStats_ClearAchievement');
    EntrySteamUserStats_GetAchievementAndUnlockTime := Sub_006ED1E0('SteamUserStats_GetAchievementAndUnlockTime');
    EntrySteamUserStats_StoreStats := Sub_006ED1E0('SteamUserStats_StoreStats');
    EntrySteamUserStats_GetAchievementIcon := Sub_006ED1E0('SteamUserStats_GetAchievementIcon');
    EntrySteamUserStats_GetAchievementDisplayAttribute := Sub_006ED1E0('SteamUserStats_GetAchievementDisplayAttribute');
    EntrySteamUserStats_IndicateAchievementProgress := Sub_006ED1E0('SteamUserStats_IndicateAchievementProgress');
    EntrySteamUserStats_GetNumAchievements := Sub_006ED1E0('SteamUserStats_GetNumAchievements');
    EntrySteamUserStats_GetAchievementName := Sub_006ED1E0('SteamUserStats_GetAchievementName');
    EntrySteamUserStats_RequestUserStats := Sub_006ED1E0('SteamUserStats_RequestUserStats');
    EntrySteamUserStats_GetUserStatInt32 := Sub_006ED1E0('SteamUserStats_GetUserStatInt32');
    EntrySteamUserStats_GetUserStatFloat := Sub_006ED1E0('SteamUserStats_GetUserStatFloat');
    EntrySteamUserStats_GetUserAchievement := Sub_006ED1E0('SteamUserStats_GetUserAchievement');
    EntrySteamUserStats_GetUserAchievementAndUnlockTime := Sub_006ED1E0('SteamUserStats_GetUserAchievementAndUnlockTime');
    EntrySteamUserStats_ResetAllStats := Sub_006ED1E0('SteamUserStats_ResetAllStats');
    EntrySteamUserStats_FindOrCreateLeaderboard := Sub_006ED1E0('SteamUserStats_FindOrCreateLeaderboard');
    EntrySteamUserStats_FindLeaderboard := Sub_006ED1E0('SteamUserStats_FindLeaderboard');
    EntrySteamUserStats_GetLeaderboardName := Sub_006ED1E0('SteamUserStats_GetLeaderboardName');
    EntrySteamUserStats_GetLeaderboardEntryCount := Sub_006ED1E0('SteamUserStats_GetLeaderboardEntryCount');
    EntrySteamUserStats_GetLeaderboardSortMethod := Sub_006ED1E0('SteamUserStats_GetLeaderboardSortMethod');
    EntrySteamUserStats_GetLeaderboardDisplayType := Sub_006ED1E0('SteamUserStats_GetLeaderboardDisplayType');
    EntrySteamUserStats_DownloadLeaderboardEntries := Sub_006ED1E0('SteamUserStats_DownloadLeaderboardEntries');
    EntrySteamUserStats_DownloadLeaderboardEntriesForUsers := Sub_006ED1E0('SteamUserStats_DownloadLeaderboardEntriesForUsers');
    EntrySteamUserStats_GetDownloadedLeaderboardEntry := Sub_006ED1E0('SteamUserStats_GetDownloadedLeaderboardEntry');
    EntrySteamUserStats_UploadLeaderboardScore := Sub_006ED1E0('SteamUserStats_UploadLeaderboardScore');
    EntrySteamUserStats_AttachLeaderboardUGC := Sub_006ED1E0('SteamUserStats_AttachLeaderboardUGC');
    EntrySteamUserStats_GetNumberOfCurrentPlayers := Sub_006ED1E0('SteamUserStats_GetNumberOfCurrentPlayers');
    EntrySteamUserStats_RequestGlobalAchievementPercentages := Sub_006ED1E0('SteamUserStats_RequestGlobalAchievementPercentages');
    EntrySteamUserStats_GetMostAchievedAchievementInfo := Sub_006ED1E0('SteamUserStats_GetMostAchievedAchievementInfo');
    EntrySteamUserStats_GetNextMostAchievedAchievementInfo := Sub_006ED1E0('SteamUserStats_GetNextMostAchievedAchievementInfo');
    EntrySteamUserStats_GetAchievementAchievedPercent := Sub_006ED1E0('SteamUserStats_GetAchievementAchievedPercent');
    EntrySteamUserStats_RequestGlobalStats := Sub_006ED1E0('SteamUserStats_RequestGlobalStats');
    EntrySteamUserStats_GetGlobalStatInt64 := Sub_006ED1E0('SteamUserStats_GetGlobalStatInt64');
    EntrySteamUserStats_GetGlobalStatDouble := Sub_006ED1E0('SteamUserStats_GetGlobalStatDouble');
    EntrySteamUserStats_GetGlobalStatHistoryInt64 := Sub_006ED1E0('SteamUserStats_GetGlobalStatHistoryInt64');
    EntrySteamUserStats_GetGlobalStatHistoryDouble := Sub_006ED1E0('SteamUserStats_GetGlobalStatHistoryDouble');
    EntrySteamUnifiedMessages_SendMethod := Sub_006ED1E0('SteamUnifiedMessages_SendMethod');
    EntrySteamUnifiedMessages_GetMethodResponseInfo := Sub_006ED1E0('SteamUnifiedMessages_GetMethodResponseInfo');
    EntrySteamUnifiedMessages_GetMethodResponseData := Sub_006ED1E0('SteamUnifiedMessages_GetMethodResponseData');
    EntrySteamUnifiedMessages_ReleaseMethod := Sub_006ED1E0('SteamUnifiedMessages_ReleaseMethod');
    EntrySteamUnifiedMessages_SendNotification := Sub_006ED1E0('SteamUnifiedMessages_SendNotification');
    EntrySteamUGC_CreateQueryUserUGCRequest := Sub_006ED1E0('SteamUGC_CreateQueryUserUGCRequest');
    EntrySteamUGC_CreateQueryAllUGCRequest := Sub_006ED1E0('SteamUGC_CreateQueryAllUGCRequest');
    EntrySteamUGC_SendQueryUGCRequest := Sub_006ED1E0('SteamUGC_SendQueryUGCRequest');
    EntrySteamUGC_GetQueryUGCResult := Sub_006ED1E0('SteamUGC_GetQueryUGCResult');
    EntrySteamUGC_ReleaseQueryUGCRequest := Sub_006ED1E0('SteamUGC_ReleaseQueryUGCRequest');
    EntrySteamUGC_AddRequiredTag := Sub_006ED1E0('SteamUGC_AddRequiredTag');
    EntrySteamUGC_AddExcludedTag := Sub_006ED1E0('SteamUGC_AddExcludedTag');
    EntrySteamUGC_SetReturnLongDescription := Sub_006ED1E0('SteamUGC_SetReturnLongDescription');
    EntrySteamUGC_SetReturnTotalOnly := Sub_006ED1E0('SteamUGC_SetReturnTotalOnly');
    EntrySteamUGC_SetAllowCachedResponse := Sub_006ED1E0('SteamUGC_SetAllowCachedResponse');
    EntrySteamUGC_SetCloudFileNameFilter := Sub_006ED1E0('SteamUGC_SetCloudFileNameFilter');
    EntrySteamUGC_SetMatchAnyTag := Sub_006ED1E0('SteamUGC_SetMatchAnyTag');
    EntrySteamUGC_SetSearchText := Sub_006ED1E0('SteamUGC_SetSearchText');
    EntrySteamUGC_SetRankedByTrendDays := Sub_006ED1E0('SteamUGC_SetRankedByTrendDays');
    EntrySteamUGC_RequestUGCDetails := Sub_006ED1E0('SteamUGC_RequestUGCDetails');
    EntrySteamUGC_CreateItem := Sub_006ED1E0('SteamUGC_CreateItem');
    EntrySteamUGC_StartItemUpdate := Sub_006ED1E0('SteamUGC_StartItemUpdate');
    EntrySteamUGC_SetItemTitle := Sub_006ED1E0('SteamUGC_SetItemTitle');
    EntrySteamUGC_SetItemDescription := Sub_006ED1E0('SteamUGC_SetItemDescription');
    EntrySteamUGC_SetItemVisibility := Sub_006ED1E0('SteamUGC_SetItemVisibility');
    EntrySteamUGC_SetItemTags := Sub_006ED1E0('SteamUGC_SetItemTags');
    EntrySteamUGC_SetItemContent := Sub_006ED1E0('SteamUGC_SetItemContent');
    EntrySteamUGC_SetItemPreview := Sub_006ED1E0('SteamUGC_SetItemPreview');
    EntrySteamUGC_SubmitItemUpdate := Sub_006ED1E0('SteamUGC_SubmitItemUpdate');
    EntrySteamUGC_GetItemUpdateProgress := Sub_006ED1E0('SteamUGC_GetItemUpdateProgress');
    EntrySteamUGC_SubscribeItem := Sub_006ED1E0('SteamUGC_SubscribeItem');
    EntrySteamUGC_UnsubscribeItem := Sub_006ED1E0('SteamUGC_UnsubscribeItem');
    EntrySteamUGC_GetNumSubscribedItems := Sub_006ED1E0('SteamUGC_GetNumSubscribedItems');
    EntrySteamUGC_GetSubscribedItems := Sub_006ED1E0('SteamUGC_GetSubscribedItems');
    EntrySteamUGC_GetItemState := Sub_006ED1E0('SteamUGC_GetItemState');
    EntrySteamUGC_GetItemInstallInfo := Sub_006ED1E0('SteamUGC_GetItemInstallInfo');
    EntrySteamScreenshots_WriteScreenshot := Sub_006ED1E0('SteamScreenshots_WriteScreenshot');
    EntrySteamScreenshots_AddScreenshotToLibrary := Sub_006ED1E0('SteamScreenshots_AddScreenshotToLibrary');
    EntrySteamScreenshots_TriggerScreenshot := Sub_006ED1E0('SteamScreenshots_TriggerScreenshot');
    EntrySteamScreenshots_HookScreenshots := Sub_006ED1E0('SteamScreenshots_HookScreenshots');
    EntrySteamScreenshots_SetLocation := Sub_006ED1E0('SteamScreenshots_SetLocation');
    EntrySteamScreenshots_TagUser := Sub_006ED1E0('SteamScreenshots_TagUser');
    EntrySteamScreenshots_TagPublishedFile := Sub_006ED1E0('SteamScreenshots_TagPublishedFile');
    EntrySteamRemoteStorage_FileWrite := Sub_006ED1E0('SteamRemoteStorage_FileWrite');
    EntrySteamRemoteStorage_FileRead := Sub_006ED1E0('SteamRemoteStorage_FileRead');
    EntrySteamRemoteStorage_FileForget := Sub_006ED1E0('SteamRemoteStorage_FileForget');
    EntrySteamRemoteStorage_FileDelete := Sub_006ED1E0('SteamRemoteStorage_FileDelete');
    EntrySteamRemoteStorage_FileShare := Sub_006ED1E0('SteamRemoteStorage_FileShare');
    EntrySteamRemoteStorage_SetSyncPlatforms := Sub_006ED1E0('SteamRemoteStorage_SetSyncPlatforms');
    EntrySteamRemoteStorage_FileWriteStreamOpen := Sub_006ED1E0('SteamRemoteStorage_FileWriteStreamOpen');
    EntrySteamRemoteStorage_FileWriteStreamWriteChunk := Sub_006ED1E0('SteamRemoteStorage_FileWriteStreamWriteChunk');
    EntrySteamRemoteStorage_FileWriteStreamClose := Sub_006ED1E0('SteamRemoteStorage_FileWriteStreamClose');
    EntrySteamRemoteStorage_FileWriteStreamCancel := Sub_006ED1E0('SteamRemoteStorage_FileWriteStreamCancel');
    EntrySteamRemoteStorage_FileExists := Sub_006ED1E0('SteamRemoteStorage_FileExists');
    EntrySteamRemoteStorage_FilePersisted := Sub_006ED1E0('SteamRemoteStorage_FilePersisted');
    EntrySteamRemoteStorage_GetFileSize := Sub_006ED1E0('SteamRemoteStorage_GetFileSize');
    EntrySteamRemoteStorage_GetFileTimestamp := Sub_006ED1E0('SteamRemoteStorage_GetFileTimestamp');
    EntrySteamRemoteStorage_GetSyncPlatforms := Sub_006ED1E0('SteamRemoteStorage_GetSyncPlatforms');
    EntrySteamRemoteStorage_GetFileCount := Sub_006ED1E0('SteamRemoteStorage_GetFileCount');
    EntrySteamRemoteStorage_GetFileNameAndSize := Sub_006ED1E0('SteamRemoteStorage_GetFileNameAndSize');
    EntrySteamRemoteStorage_GetQuota := Sub_006ED1E0('SteamRemoteStorage_GetQuota');
    EntrySteamRemoteStorage_IsCloudEnabledForAccount := Sub_006ED1E0('SteamRemoteStorage_IsCloudEnabledForAccount');
    EntrySteamRemoteStorage_IsCloudEnabledForApp := Sub_006ED1E0('SteamRemoteStorage_IsCloudEnabledForApp');
    EntrySteamRemoteStorage_SetCloudEnabledForApp := Sub_006ED1E0('SteamRemoteStorage_SetCloudEnabledForApp');
    EntrySteamRemoteStorage_UGCDownload := Sub_006ED1E0('SteamRemoteStorage_UGCDownload');
    EntrySteamRemoteStorage_GetUGCDownloadProgress := Sub_006ED1E0('SteamRemoteStorage_GetUGCDownloadProgress');
    EntrySteamRemoteStorage_GetUGCDetails := Sub_006ED1E0('SteamRemoteStorage_GetUGCDetails');
    EntrySteamRemoteStorage_UGCRead := Sub_006ED1E0('SteamRemoteStorage_UGCRead');
    EntrySteamRemoteStorage_GetCachedUGCCount := Sub_006ED1E0('SteamRemoteStorage_GetCachedUGCCount');
    EntrySteamRemoteStorage_GetCachedUGCHandle := Sub_006ED1E0('SteamRemoteStorage_GetCachedUGCHandle');
    EntrySteamRemoteStorage_PublishWorkshopFile := Sub_006ED1E0('SteamRemoteStorage_PublishWorkshopFile');
    EntrySteamRemoteStorage_CreatePublishedFileUpdateRequest := Sub_006ED1E0('SteamRemoteStorage_CreatePublishedFileUpdateRequest');
    EntrySteamRemoteStorage_UpdatePublishedFileFile := Sub_006ED1E0('SteamRemoteStorage_UpdatePublishedFileFile');
    EntrySteamRemoteStorage_UpdatePublishedFilePreviewFile := Sub_006ED1E0('SteamRemoteStorage_UpdatePublishedFilePreviewFile');
    EntrySteamRemoteStorage_UpdatePublishedFileTitle := Sub_006ED1E0('SteamRemoteStorage_UpdatePublishedFileTitle');
    EntrySteamRemoteStorage_UpdatePublishedFileDescription := Sub_006ED1E0('SteamRemoteStorage_UpdatePublishedFileDescription');
    EntrySteamRemoteStorage_UpdatePublishedFileVisibility := Sub_006ED1E0('SteamRemoteStorage_UpdatePublishedFileVisibility');
    EntrySteamRemoteStorage_UpdatePublishedFileTags := Sub_006ED1E0('SteamRemoteStorage_UpdatePublishedFileTags');
    EntrySteamRemoteStorage_CommitPublishedFileUpdate := Sub_006ED1E0('SteamRemoteStorage_CommitPublishedFileUpdate');
    EntrySteamRemoteStorage_GetPublishedFileDetails := Sub_006ED1E0('SteamRemoteStorage_GetPublishedFileDetails');
    EntrySteamRemoteStorage_DeletePublishedFile := Sub_006ED1E0('SteamRemoteStorage_DeletePublishedFile');
    EntrySteamRemoteStorage_EnumerateUserPublishedFiles := Sub_006ED1E0('SteamRemoteStorage_EnumerateUserPublishedFiles');
    EntrySteamRemoteStorage_SubscribePublishedFile := Sub_006ED1E0('SteamRemoteStorage_SubscribePublishedFile');
    EntrySteamRemoteStorage_EnumerateUserSubscribedFiles := Sub_006ED1E0('SteamRemoteStorage_EnumerateUserSubscribedFiles');
    EntrySteamRemoteStorage_UnsubscribePublishedFile := Sub_006ED1E0('SteamRemoteStorage_UnsubscribePublishedFile');
    EntrySteamRemoteStorage_UpdatePublishedFileSetChangeDescription := Sub_006ED1E0('SteamRemoteStorage_UpdatePublishedFileSetChangeDescription');
    EntrySteamRemoteStorage_GetPublishedItemVoteDetails := Sub_006ED1E0('SteamRemoteStorage_GetPublishedItemVoteDetails');
    EntrySteamRemoteStorage_UpdateUserPublishedItemVote := Sub_006ED1E0('SteamRemoteStorage_UpdateUserPublishedItemVote');
    EntrySteamRemoteStorage_GetUserPublishedItemVoteDetails := Sub_006ED1E0('SteamRemoteStorage_GetUserPublishedItemVoteDetails');
    EntrySteamRemoteStorage_EnumerateUserSharedWorkshopFiles := Sub_006ED1E0('SteamRemoteStorage_EnumerateUserSharedWorkshopFiles');
    EntrySteamRemoteStorage_PublishVideo := Sub_006ED1E0('SteamRemoteStorage_PublishVideo');
    EntrySteamRemoteStorage_SetUserPublishedFileAction := Sub_006ED1E0('SteamRemoteStorage_SetUserPublishedFileAction');
    EntrySteamRemoteStorage_EnumeratePublishedFilesByUserAction := Sub_006ED1E0('SteamRemoteStorage_EnumeratePublishedFilesByUserAction');
    EntrySteamRemoteStorage_EnumeratePublishedWorkshopFiles := Sub_006ED1E0('SteamRemoteStorage_EnumeratePublishedWorkshopFiles');
    EntrySteamRemoteStorage_UGCDownloadToLocation := Sub_006ED1E0('SteamRemoteStorage_UGCDownloadToLocation');
    EntrySteamNetworking_SendP2PPacket := Sub_006ED1E0('SteamNetworking_SendP2PPacket');
    EntrySteamNetworking_IsP2PPacketAvailable := Sub_006ED1E0('SteamNetworking_IsP2PPacketAvailable');
    EntrySteamNetworking_ReadP2PPacket := Sub_006ED1E0('SteamNetworking_ReadP2PPacket');
    EntrySteamNetworking_AcceptP2PSessionWithUser := Sub_006ED1E0('SteamNetworking_AcceptP2PSessionWithUser');
    EntrySteamNetworking_CloseP2PSessionWithUser := Sub_006ED1E0('SteamNetworking_CloseP2PSessionWithUser');
    EntrySteamNetworking_CloseP2PChannelWithUser := Sub_006ED1E0('SteamNetworking_CloseP2PChannelWithUser');
    EntrySteamNetworking_GetP2PSessionState := Sub_006ED1E0('SteamNetworking_GetP2PSessionState');
    EntrySteamNetworking_AllowP2PPacketRelay := Sub_006ED1E0('SteamNetworking_AllowP2PPacketRelay');
    EntrySteamNetworking_CreateListenSocket := Sub_006ED1E0('SteamNetworking_CreateListenSocket');
    EntrySteamNetworking_CreateP2PConnectionSocket := Sub_006ED1E0('SteamNetworking_CreateP2PConnectionSocket');
    EntrySteamNetworking_CreateConnectionSocket := Sub_006ED1E0('SteamNetworking_CreateConnectionSocket');
    EntrySteamNetworking_DestroySocket := Sub_006ED1E0('SteamNetworking_DestroySocket');
    EntrySteamNetworking_DestroyListenSocket := Sub_006ED1E0('SteamNetworking_DestroyListenSocket');
    EntrySteamNetworking_SendDataOnSocket := Sub_006ED1E0('SteamNetworking_SendDataOnSocket');
    EntrySteamNetworking_IsDataAvailableOnSocket := Sub_006ED1E0('SteamNetworking_IsDataAvailableOnSocket');
    EntrySteamNetworking_RetrieveDataFromSocket := Sub_006ED1E0('SteamNetworking_RetrieveDataFromSocket');
    EntrySteamNetworking_IsDataAvailable := Sub_006ED1E0('SteamNetworking_IsDataAvailable');
    EntrySteamNetworking_RetrieveData := Sub_006ED1E0('SteamNetworking_RetrieveData');
    EntrySteamNetworking_GetSocketInfo := Sub_006ED1E0('SteamNetworking_GetSocketInfo');
    EntrySteamNetworking_GetListenSocketInfo := Sub_006ED1E0('SteamNetworking_GetListenSocketInfo');
    EntrySteamNetworking_GetSocketConnectionType := Sub_006ED1E0('SteamNetworking_GetSocketConnectionType');
    EntrySteamNetworking_GetMaxPacketSize := Sub_006ED1E0('SteamNetworking_GetMaxPacketSize');
    EntrySteamMatchmaking_GetFavoriteGameCount := Sub_006ED1E0('SteamMatchmaking_GetFavoriteGameCount');
    EntrySteamMatchmaking_GetFavoriteGame := Sub_006ED1E0('SteamMatchmaking_GetFavoriteGame');
    EntrySteamMatchmaking_AddFavoriteGame := Sub_006ED1E0('SteamMatchmaking_AddFavoriteGame');
    EntrySteamMatchmaking_RemoveFavoriteGame := Sub_006ED1E0('SteamMatchmaking_RemoveFavoriteGame');
    EntrySteamMatchmaking_RequestLobbyList := Sub_006ED1E0('SteamMatchmaking_RequestLobbyList');
    EntrySteamMatchmaking_AddRequestLobbyListStringFilter := Sub_006ED1E0('SteamMatchmaking_AddRequestLobbyListStringFilter');
    EntrySteamMatchmaking_AddRequestLobbyListNumericalFilter := Sub_006ED1E0('SteamMatchmaking_AddRequestLobbyListNumericalFilter');
    EntrySteamMatchmaking_AddRequestLobbyListNearValueFilter := Sub_006ED1E0('SteamMatchmaking_AddRequestLobbyListNearValueFilter');
    EntrySteamMatchmaking_AddRequestLobbyListFilterSlotsAvailable := Sub_006ED1E0('SteamMatchmaking_AddRequestLobbyListFilterSlotsAvailable');
    EntrySteamMatchmaking_AddRequestLobbyListDistanceFilter := Sub_006ED1E0('SteamMatchmaking_AddRequestLobbyListDistanceFilter');
    EntrySteamMatchmaking_AddRequestLobbyListResultCountFilter := Sub_006ED1E0('SteamMatchmaking_AddRequestLobbyListResultCountFilter');
    EntrySteamMatchmaking_AddRequestLobbyListCompatibleMembersFilter := Sub_006ED1E0('SteamMatchmaking_AddRequestLobbyListCompatibleMembersFilter');
    EntrySteamMatchmaking_GetLobbyByIndex := Sub_006ED1E0('SteamMatchmaking_GetLobbyByIndex');
    EntrySteamMatchmaking_CreateLobby := Sub_006ED1E0('SteamMatchmaking_CreateLobby');
    EntrySteamMatchmaking_JoinLobby := Sub_006ED1E0('SteamMatchmaking_JoinLobby');
    EntrySteamMatchmaking_LeaveLobby := Sub_006ED1E0('SteamMatchmaking_LeaveLobby');
    EntrySteamMatchmaking_InviteUserToLobby := Sub_006ED1E0('SteamMatchmaking_InviteUserToLobby');
    EntrySteamMatchmaking_GetNumLobbyMembers := Sub_006ED1E0('SteamMatchmaking_GetNumLobbyMembers');
    EntrySteamMatchmaking_GetLobbyMemberByIndex := Sub_006ED1E0('SteamMatchmaking_GetLobbyMemberByIndex');
    EntrySteamMatchmaking_GetLobbyData := Sub_006ED1E0('SteamMatchmaking_GetLobbyData');
    EntrySteamMatchmaking_SetLobbyData := Sub_006ED1E0('SteamMatchmaking_SetLobbyData');
    EntrySteamMatchmaking_GetLobbyDataCount := Sub_006ED1E0('SteamMatchmaking_GetLobbyDataCount');
    EntrySteamMatchmaking_GetLobbyDataByIndex := Sub_006ED1E0('SteamMatchmaking_GetLobbyDataByIndex');
    EntrySteamMatchmaking_DeleteLobbyData := Sub_006ED1E0('SteamMatchmaking_DeleteLobbyData');
    EntrySteamMatchmaking_GetLobbyMemberData := Sub_006ED1E0('SteamMatchmaking_GetLobbyMemberData');
    EntrySteamMatchmaking_SetLobbyMemberData := Sub_006ED1E0('SteamMatchmaking_SetLobbyMemberData');
    EntrySteamMatchmaking_SendLobbyChatMsg := Sub_006ED1E0('SteamMatchmaking_SendLobbyChatMsg');
    EntrySteamMatchmaking_GetLobbyChatEntry := Sub_006ED1E0('SteamMatchmaking_GetLobbyChatEntry');
    EntrySteamMatchmaking_RequestLobbyData := Sub_006ED1E0('SteamMatchmaking_RequestLobbyData');
    EntrySteamMatchmaking_SetLobbyGameServer := Sub_006ED1E0('SteamMatchmaking_SetLobbyGameServer');
    EntrySteamMatchmaking_GetLobbyGameServer := Sub_006ED1E0('SteamMatchmaking_GetLobbyGameServer');
    EntrySteamMatchmaking_SetLobbyMemberLimit := Sub_006ED1E0('SteamMatchmaking_SetLobbyMemberLimit');
    EntrySteamMatchmaking_GetLobbyMemberLimit := Sub_006ED1E0('SteamMatchmaking_GetLobbyMemberLimit');
    EntrySteamMatchmaking_SetLobbyType := Sub_006ED1E0('SteamMatchmaking_SetLobbyType');
    EntrySteamMatchmaking_SetLobbyJoinable := Sub_006ED1E0('SteamMatchmaking_SetLobbyJoinable');
    EntrySteamMatchmaking_GetLobbyOwner := Sub_006ED1E0('SteamMatchmaking_GetLobbyOwner');
    EntrySteamMatchmaking_SetLobbyOwner := Sub_006ED1E0('SteamMatchmaking_SetLobbyOwner');
    EntrySteamMatchmaking_SetLinkedLobby := Sub_006ED1E0('SteamMatchmaking_SetLinkedLobby');
    EntrySteamMatchmakingServers_RequestInternetServerList := Sub_006ED1E0('SteamMatchmakingServers_RequestInternetServerList');
    EntrySteamMatchmakingServers_RequestLANServerList := Sub_006ED1E0('SteamMatchmakingServers_RequestLANServerList');
    EntrySteamMatchmakingServers_RequestFriendsServerList := Sub_006ED1E0('SteamMatchmakingServers_RequestFriendsServerList');
    EntrySteamMatchmakingServers_RequestFavoritesServerList := Sub_006ED1E0('SteamMatchmakingServers_RequestFavoritesServerList');
    EntrySteamMatchmakingServers_RequestHistoryServerList := Sub_006ED1E0('SteamMatchmakingServers_RequestHistoryServerList');
    EntrySteamMatchmakingServers_RequestSpectatorServerList := Sub_006ED1E0('SteamMatchmakingServers_RequestSpectatorServerList');
    EntrySteamMathmaking_ReleaseRequest := Sub_006ED1E0('SteamMathmaking_ReleaseRequest');
    EntrySteamMathmaking_GetServerDetails := Sub_006ED1E0('SteamMathmaking_GetServerDetails');
    EntrySteamMathmaking_SetServerDetails := Sub_006ED1E0('SteamMathmaking_SetServerDetails');
    EntrySteamMathmaking_CancelQuery := Sub_006ED1E0('SteamMathmaking_CancelQuery');
    EntrySteamMathmaking_RefreshQuery := Sub_006ED1E0('SteamMathmaking_RefreshQuery');
    EntrySteamMathmaking_IsRefreshing := Sub_006ED1E0('SteamMathmaking_IsRefreshing');
    EntrySteamMathmaking_GetServerCount := Sub_006ED1E0('SteamMathmaking_GetServerCount');
    EntrySteamMathmaking_RefreshServer := Sub_006ED1E0('SteamMathmaking_RefreshServer');
    EntrySteamMathmaking_GetPingServer := Sub_006ED1E0('SteamMathmaking_GetPingServer');
    EntrySteamMathmaking_GetPlayerDetails := Sub_006ED1E0('SteamMathmaking_GetPlayerDetails');
    EntrySteamMathmaking_GetServerRules := Sub_006ED1E0('SteamMathmaking_GetServerRules');
    EntrySteamMathmaking_CancelServerQuery := Sub_006ED1E0('SteamMathmaking_CancelServerQuery');
    EntrySteamHTTP_CreateHTTPRequest := Sub_006ED1E0('SteamHTTP_CreateHTTPRequest');
    EntrySteamHTTP_SetHTTPRequestContextValue := Sub_006ED1E0('SteamHTTP_SetHTTPRequestContextValue');
    EntrySteamHTTP_SetHTTPRequestNetworkActivityTimeout := Sub_006ED1E0('SteamHTTP_SetHTTPRequestNetworkActivityTimeout');
    EntrySteamHTTP_SetHTTPRequestHeaderValue := Sub_006ED1E0('SteamHTTP_SetHTTPRequestHeaderValue');
    EntrySteamHTTP_SetHTTPRequestGetOrPostParameter := Sub_006ED1E0('SteamHTTP_SetHTTPRequestGetOrPostParameter');
    EntrySteamHTTP_SendHTTPRequest := Sub_006ED1E0('SteamHTTP_SendHTTPRequest');
    EntrySteamHTTP_SendHTTPRequestAndStreamResponse := Sub_006ED1E0('SteamHTTP_SendHTTPRequestAndStreamResponse');
    EntrySteamHTTP_DeferHTTPRequest := Sub_006ED1E0('SteamHTTP_DeferHTTPRequest');
    EntrySteamHTTP_PrioritizeHTTPRequest := Sub_006ED1E0('SteamHTTP_PrioritizeHTTPRequest');
    EntrySteamHTTP_GetHTTPResponseHeaderSize := Sub_006ED1E0('SteamHTTP_GetHTTPResponseHeaderSize');
    EntrySteamHTTP_GetHTTPResponseHeaderValue := Sub_006ED1E0('SteamHTTP_GetHTTPResponseHeaderValue');
    EntrySteamHTTP_GetHTTPResponseBodySize := Sub_006ED1E0('SteamHTTP_GetHTTPResponseBodySize');
    EntrySteamHTTP_GetHTTPResponseBodyData := Sub_006ED1E0('SteamHTTP_GetHTTPResponseBodyData');
    EntrySteamHTTP_GetHTTPStreamingResponseBodyData := Sub_006ED1E0('SteamHTTP_GetHTTPStreamingResponseBodyData');
    EntrySteamHTTP_ReleaseHTTPRequest := Sub_006ED1E0('SteamHTTP_ReleaseHTTPRequest');
    EntrySteamHTTP_GetHTTPDownloadProgressPct := Sub_006ED1E0('SteamHTTP_GetHTTPDownloadProgressPct');
    EntrySteamHTTP_SetHTTPRequestRawPostBody := Sub_006ED1E0('SteamHTTP_SetHTTPRequestRawPostBody');
    EntrySteamServer_Init := Sub_006ED1E0('SteamServer_Init');
    EntrySteamServer_SetProduct := Sub_006ED1E0('SteamServer_SetProduct');
    EntrySteamServer_SetGameDescription := Sub_006ED1E0('SteamServer_SetGameDescription');
    EntrySteamServer_SetModDir := Sub_006ED1E0('SteamServer_SetModDir');
    EntrySetDedicatedServer := Sub_006ED1E0('SetDedicatedServer');
    EntrySteamServer_LogOn := Sub_006ED1E0('SteamServer_LogOn');
    EntrySteamServer_LogOnAnonymous := Sub_006ED1E0('SteamServer_LogOnAnonymous');
    EntrySteamServer_LogOff := Sub_006ED1E0('SteamServer_LogOff');
    EntrySteamServer_IsLoggedOn := Sub_006ED1E0('SteamServer_IsLoggedOn');
    EntrySteamServer_IsSecure := Sub_006ED1E0('SteamServer_IsSecure');
    EntrySteamServer_GetSteamID := Sub_006ED1E0('SteamServer_GetSteamID');
    EntrySteamServer_WasRestartRequested := Sub_006ED1E0('SteamServer_WasRestartRequested');
    EntrySteamServer_SetMaxPlayerCount := Sub_006ED1E0('SteamServer_SetMaxPlayerCount');
    EntrySteamServer_SetBotPlayerCount := Sub_006ED1E0('SteamServer_SetBotPlayerCount');
    EntrySteamServer_SetServerName := Sub_006ED1E0('SteamServer_SetServerName');
    EntrySteamServer_SetMapName := Sub_006ED1E0('SteamServer_SetMapName');
    EntrySteamServer_SetPasswordProtected := Sub_006ED1E0('SteamServer_SetPasswordProtected');
    EntrySteamServer_SetSpectatorPort := Sub_006ED1E0('SteamServer_SetSpectatorPort');
    EntrySteamServer_SetSpectatorServerName := Sub_006ED1E0('SteamServer_SetSpectatorServerName');
    EntrySteamServer_ClearAllKeyValues := Sub_006ED1E0('SteamServer_ClearAllKeyValues');
    EntrySteamServer_SetKeyValue := Sub_006ED1E0('SteamServer_SetKeyValue');
    EntrySteamServer_SetGameTags := Sub_006ED1E0('SteamServer_SetGameTags');
    EntrySteamServer_SetGameData := Sub_006ED1E0('SteamServer_SetGameData');
    EntrySteamServer_SetRegion := Sub_006ED1E0('SteamServer_SetRegion');
    EntrySteamServer_SendUserConnectAndAuthenticate := Sub_006ED1E0('SteamServer_SendUserConnectAndAuthenticate');
    EntrySteamServer_CreateUnauthenticatedUserConnection := Sub_006ED1E0('SteamServer_CreateUnauthenticatedUserConnection');
    EntrySteamServer_SendUserDisconnect := Sub_006ED1E0('SteamServer_SendUserDisconnect');
    EntrySteamServer_UpdateUserData := Sub_006ED1E0('SteamServer_UpdateUserData');
    EntrySteamServer_GetAuthSessionTicket := Sub_006ED1E0('SteamServer_GetAuthSessionTicket');
    EntrySteamServer_BeginAuthSession := Sub_006ED1E0('SteamServer_BeginAuthSession');
    EntrySteamServer_EndAuthSession := Sub_006ED1E0('SteamServer_EndAuthSession');
    EntrySteamServer_CancelAuthTicket := Sub_006ED1E0('SteamServer_CancelAuthTicket');
    EntrySteamServer_UserHasLicenseForApp := Sub_006ED1E0('SteamServer_UserHasLicenseForApp');
    EntrySteamServer_RequestUserGroupStatus := Sub_006ED1E0('SteamServer_RequestUserGroupStatus');
    EntrySteamServer_GetPublicIP := Sub_006ED1E0('SteamServer_GetPublicIP');
    EntrySteamServer_HandleIncomingPacket := Sub_006ED1E0('SteamServer_HandleIncomingPacket');
    EntrySteamServer_GetNextOutgoingPacket := Sub_006ED1E0('SteamServer_GetNextOutgoingPacket');
    EntrySteamServer_EnableHeartbeats := Sub_006ED1E0('SteamServer_EnableHeartbeats');
    EntrySteamServer_SetHeartbeatInterval := Sub_006ED1E0('SteamServer_SetHeartbeatInterval');
    EntrySteamServer_ForceHeartbeat := Sub_006ED1E0('SteamServer_ForceHeartbeat');
    EntrySteamServer_AssociateWithClan := Sub_006ED1E0('SteamServer_AssociateWithClan');
    EntrySteamServer_ComputeNewPlayerCompatibility := Sub_006ED1E0('SteamServer_ComputeNewPlayerCompatibility');
    EntrySteamFriends_GetPersonaName := Sub_006ED1E0('SteamFriends_GetPersonaName');
    EntrySteamFriends_SetPersonaName := Sub_006ED1E0('SteamFriends_SetPersonaName');
    EntrySteamFriends_GetPersonaState := Sub_006ED1E0('SteamFriends_GetPersonaState');
    EntrySteamFriends_GetFriendCount := Sub_006ED1E0('SteamFriends_GetFriendCount');
    EntrySteamFriends_GetFriendByIndex := Sub_006ED1E0('SteamFriends_GetFriendByIndex');
    EntrySteamFriends_GetFriendRelationship := Sub_006ED1E0('SteamFriends_GetFriendRelationship');
    EntrySteamFriends_GetFriendPersonaState := Sub_006ED1E0('SteamFriends_GetFriendPersonaState');
    EntrySteamFriends_GetFriendPersonaName := Sub_006ED1E0('SteamFriends_GetFriendPersonaName');
    EntrySteamFriends_GetFriendGamePlayed := Sub_006ED1E0('SteamFriends_GetFriendGamePlayed');
    EntrySteamFriends_GetFriendPersonaNameHistory := Sub_006ED1E0('SteamFriends_GetFriendPersonaNameHistory');
    EntrySteamFriends_GetPlayerNickname := Sub_006ED1E0('SteamFriends_GetPlayerNickname');
    EntrySteamFriends_HasFriend := Sub_006ED1E0('SteamFriends_HasFriend');
    EntrySteamFriends_GetClanCount := Sub_006ED1E0('SteamFriends_GetClanCount');
    EntrySteamFriends_GetClanByIndex := Sub_006ED1E0('SteamFriends_GetClanByIndex');
    EntrySteamFriends_GetClanName := Sub_006ED1E0('SteamFriends_GetClanName');
    EntrySteamFriends_GetClanTag := Sub_006ED1E0('SteamFriends_GetClanTag');
    EntrySteamFriends_GetClanActivityCounts := Sub_006ED1E0('SteamFriends_GetClanActivityCounts');
    EntrySteamFriends_DownloadClanActivityCounts := Sub_006ED1E0('SteamFriends_DownloadClanActivityCounts');
    EntrySteamFriends_GetFriendCountFromSource := Sub_006ED1E0('SteamFriends_GetFriendCountFromSource');
    EntrySteamFriends_GetFriendFromSourceByIndex := Sub_006ED1E0('SteamFriends_GetFriendFromSourceByIndex');
    EntrySteamFriends_IsUserInSource := Sub_006ED1E0('SteamFriends_IsUserInSource');
    EntrySteamFriends_SetInGameVoiceSpeaking := Sub_006ED1E0('SteamFriends_SetInGameVoiceSpeaking');
    EntrySteamFriends_ActivateGameOverlay := Sub_006ED1E0('SteamFriends_ActivateGameOverlay');
    EntrySteamFriends_ActivateGameOverlayToUser := Sub_006ED1E0('SteamFriends_ActivateGameOverlayToUser');
    EntrySteamFriends_ActivateGameOverlayToWebPage := Sub_006ED1E0('SteamFriends_ActivateGameOverlayToWebPage');
    EntrySteamFriends_ActivateGameOverlayToStore := Sub_006ED1E0('SteamFriends_ActivateGameOverlayToStore');
    EntrySteamFriends_SetPlayedWith := Sub_006ED1E0('SteamFriends_SetPlayedWith');
    EntrySteamFriends_ActivateGameOverlayInviteDialog := Sub_006ED1E0('SteamFriends_ActivateGameOverlayInviteDialog');
    EntrySteamFriends_GetSmallFriendAvatar := Sub_006ED1E0('SteamFriends_GetSmallFriendAvatar');
    EntrySteamFriends_GetMediumFriendAvatar := Sub_006ED1E0('SteamFriends_GetMediumFriendAvatar');
    EntrySteamFriends_GetLargeFriendAvatar := Sub_006ED1E0('SteamFriends_GetLargeFriendAvatar');
    EntrySteamFriends_RequestUserInformation := Sub_006ED1E0('SteamFriends_RequestUserInformation');
    EntrySteamFriends_RequestClanOfficerList := Sub_006ED1E0('SteamFriends_RequestClanOfficerList');
    EntrySteamFriends_GetClanOwner := Sub_006ED1E0('SteamFriends_GetClanOwner');
    EntrySteamFriends_GetClanOfficerCount := Sub_006ED1E0('SteamFriends_GetClanOfficerCount');
    EntrySteamFriends_GetClanOfficerByIndex := Sub_006ED1E0('SteamFriends_GetClanOfficerByIndex');
    EntrySteamFriends_GetUserRestrictions := Sub_006ED1E0('SteamFriends_GetUserRestrictions');
    EntrySteamFriends_SetRichPresence := Sub_006ED1E0('SteamFriends_SetRichPresence');
    EntrySteamFriends_ClearRichPresence := Sub_006ED1E0('SteamFriends_ClearRichPresence');
    EntrySteamFriends_GetFriendRichPresence := Sub_006ED1E0('SteamFriends_GetFriendRichPresence');
    EntrySteamFriends_GetFriendRichPresenceKeyCount := Sub_006ED1E0('SteamFriends_GetFriendRichPresenceKeyCount');
    EntrySteamFriends_GetFriendRichPresenceKeyByIndex := Sub_006ED1E0('SteamFriends_GetFriendRichPresenceKeyByIndex');
    EntrySteamFriends_RequestFriendRichPresence := Sub_006ED1E0('SteamFriends_RequestFriendRichPresence');
    EntrySteamFriends_InviteUserToGame := Sub_006ED1E0('SteamFriends_InviteUserToGame');
    EntrySteamFriends_GetCoplayFriendCount := Sub_006ED1E0('SteamFriends_GetCoplayFriendCount');
    EntrySteamFriends_GetCoplayFriend := Sub_006ED1E0('SteamFriends_GetCoplayFriend');
    EntrySteamFriends_GetFriendCoplayTime := Sub_006ED1E0('SteamFriends_GetFriendCoplayTime');
    EntrySteamFriends_GetFriendCoplayGame := Sub_006ED1E0('SteamFriends_GetFriendCoplayGame');
    EntrySteamFriends_JoinClanChatRoom := Sub_006ED1E0('SteamFriends_JoinClanChatRoom');
    EntrySteamFriends_LeaveClanChatRoom := Sub_006ED1E0('SteamFriends_LeaveClanChatRoom');
    EntrySteamFriends_GetClanChatMemberCount := Sub_006ED1E0('SteamFriends_GetClanChatMemberCount');
    EntrySteamFriends_GetChatMemberByIndex := Sub_006ED1E0('SteamFriends_GetChatMemberByIndex');
    EntrySteamFriends_SendClanChatMessage := Sub_006ED1E0('SteamFriends_SendClanChatMessage');
    EntrySteamFriends_GetClanChatMessage := Sub_006ED1E0('SteamFriends_GetClanChatMessage');
    EntrySteamFriends_IsClanChatAdmin := Sub_006ED1E0('SteamFriends_IsClanChatAdmin');
    EntrySteamFriends_IsClanChatWindowOpenInSteam := Sub_006ED1E0('SteamFriends_IsClanChatWindowOpenInSteam');
    EntrySteamFriends_OpenClanChatWindowInSteam := Sub_006ED1E0('SteamFriends_OpenClanChatWindowInSteam');
    EntrySteamFriends_CloseClanChatWindowInSteam := Sub_006ED1E0('SteamFriends_CloseClanChatWindowInSteam');
    EntrySteamFriends_SetListenForFriendsMessages := Sub_006ED1E0('SteamFriends_SetListenForFriendsMessages');
    EntrySteamFriends_ReplyToFriendMessage := Sub_006ED1E0('SteamFriends_ReplyToFriendMessage');
    EntrySteamFriends_GetFriendMessage := Sub_006ED1E0('SteamFriends_GetFriendMessage');
    EntrySteamFriends_GetFollowerCount := Sub_006ED1E0('SteamFriends_GetFollowerCount');
    EntrySteamFriends_IsFollowing := Sub_006ED1E0('SteamFriends_IsFollowing');
    EntrySteamFriends_EnumerateFollowingList := Sub_006ED1E0('SteamFriends_EnumerateFollowingList');
    EntrySteamController_Init := Sub_006ED1E0('SteamController_Init');
    EntrySteamController_Shutdown := Sub_006ED1E0('SteamController_Shutdown');
    EntrySteamController_TriggerHapticPulse := Sub_006ED1E0('SteamController_TriggerHapticPulse');
    EntrySteamApps_IsSubscribed := Sub_006ED1E0('SteamApps_IsSubscribed');
    EntrySteamApps_IsLowViolence := Sub_006ED1E0('SteamApps_IsLowViolence');
    EntrySteamApps_IsCybercafe := Sub_006ED1E0('SteamApps_IsCybercafe');
    EntrySteamApps_IsVACBanned := Sub_006ED1E0('SteamApps_IsVACBanned');
    EntrySteamApps_GetCurrentGameLanguage := Sub_006ED1E0('SteamApps_GetCurrentGameLanguage');
    EntrySteamApps_GetAvailableGameLanguages := Sub_006ED1E0('SteamApps_GetAvailableGameLanguages');
    EntrySteamApps_IsSubscribedApp := Sub_006ED1E0('SteamApps_IsSubscribedApp');
    EntrySteamApps_IsDlcInstalled := Sub_006ED1E0('SteamApps_IsDlcInstalled');
    EntrySteamApps_GetEarliestPurchaseUnixTime := Sub_006ED1E0('SteamApps_GetEarliestPurchaseUnixTime');
    EntrySteamApps_IsSubscribedFromFreeWeekend := Sub_006ED1E0('SteamApps_IsSubscribedFromFreeWeekend');
    EntrySteamApps_GetDLCCount := Sub_006ED1E0('SteamApps_GetDLCCount');
    EntrySteamApps_GetDLCDataByIndex := Sub_006ED1E0('SteamApps_GetDLCDataByIndex');
    EntrySteamApps_InstallDLC := Sub_006ED1E0('SteamApps_InstallDLC');
    EntrySteamApps_UninstallDLC := Sub_006ED1E0('SteamApps_UninstallDLC');
    EntrySteamApps_RequestAppProofOfPurchaseKey := Sub_006ED1E0('SteamApps_RequestAppProofOfPurchaseKey');
    EntrySteamApps_GetCurrentBetaName := Sub_006ED1E0('SteamApps_GetCurrentBetaName');
    EntrySteamApps_MarkContentCorrupt := Sub_006ED1E0('SteamApps_MarkContentCorrupt');
    EntrySteamApps_GetInstalledDepots := Sub_006ED1E0('SteamApps_GetInstalledDepots');
    EntrySteamApps_GetAppInstallDir := Sub_006ED1E0('SteamApps_GetAppInstallDir');
    EntrySteamApps_IsAppInstalled := Sub_006ED1E0('SteamApps_IsAppInstalled');
    EntrySteamApps_GetAppOwner := Sub_006ED1E0('SteamApps_GetAppOwner');
    EntrySteamApps_GetLaunchQueryParam := Sub_006ED1E0('SteamApps_GetLaunchQueryParam');
    EntrySteamAppList_GetNumInstalledApps := Sub_006ED1E0('SteamAppList_GetNumInstalledApps');
    EntrySteamAppList_GetInstalledApps := Sub_006ED1E0('SteamAppList_GetInstalledApps');
    EntrySteamAppList_GetAppName := Sub_006ED1E0('SteamAppList_GetAppName');
    EntrySteamAppList_GetAppInstallDir := Sub_006ED1E0('SteamAppList_GetAppInstallDir');
    EntrySteamAppList_GetAppBuildId := Sub_006ED1E0('SteamAppList_GetAppBuildId');
    Result := True;
  except
    Sub_006F3370;
  end;
end;

initialization
  { 0x6ED18C }
  SteamAppModule := 0;
  AchievementIds := TIntegerList.Create;
  Saved8087CW := Default8087CW;
  Set8087CW($133F);
finalization
  { 0x6ED138 }
  Sub_006ECE00;
  FreeAndNil(AchievementIds);
  Set8087CW(Saved8087CW);
  SteamAppPath := '';
end.
