unit steamwrap;

interface

uses steamwraptypes;

type
  TAudioPlaybackStatus = (AudioPlayback_Undefined, AudioPlayback_Playing, AudioPlayback_Paused,
    AudioPlayback_Idle); // @size $01

const
  DefaultSteamLibrary = {$IFDEF LINUX}'steamwrap.so'{$ELSE}'steamwrap.dll'{$ENDIF};

var
  WrapLib: AnsiString = DefaultSteamLibrary; // @addr $8FA4EC
  System_InitWrapper: function: Boolean; cdecl; // @addr $904954
  SteamWrapHandle: {$IFDEF CPUX86_64}THandle{$ELSE}Cardinal{$ENDIF} = 0; // @addr $8FA4F0
  System_ShutdownWrapper: procedure; cdecl; // @addr $904958
  System_IsSteamRunning: Pointer; // @addr $90495C
  System_RestartAppIfNecessary: function(ownappid: Integer): Boolean; cdecl; // @addr $904960
  System_WriteMiniDump: procedure(structuredexceptioncode: Integer; exceptioninfo: Pointer; buildid: Integer); cdecl; // @addr $904964
  System_SetMiniDumpComment: procedure(msg: PChar); cdecl; // @addr $904968
  System_RunCallbacks: procedure; cdecl; // @addr $90496C
  System_RegisterCallbacks: procedure(Callbacks: TSteamCallbacks); cdecl; // @addr $904970
  SteamMusic_IsEnabled: Pointer; // @addr $904974
  SteamMusic_IsPlaying: Pointer; // @addr $904978
  SteamMusic_GetPlaybackStatus: function: TAudioPlaybackStatus; cdecl; // @addr $90497C
  SteamMusic_Play: Pointer; // @addr $904980
  SteamMusic_Pause: Pointer; // @addr $904984
  SteamMusic_PlayPrevious: Pointer; // @addr $904988
  SteamMusic_PlayNext: Pointer; // @addr $90498C
  SteamMusic_SetVolume: Pointer; // @addr $904990
  SteamMusic_GetVolume: Pointer; // @addr $904994
  SteamMusicRemote_RegisterSteamMusicRemote: Pointer; // @addr $904998
  SteamMusicRemote_DeregisterSteamMusicRemote: Pointer; // @addr $90499C
  SteamMusicRemote_IsCurrentMusicRemote: Pointer; // @addr $9049A0
  SteamMusicRemote_ActivationSuccess: Pointer; // @addr $9049A4
  SteamMusicRemote_SetDisplayName: Pointer; // @addr $9049A8
  SteamMusicRemote_SetPNGIcon_64x64: Pointer; // @addr $9049AC
  SteamMusicRemote_EnablePlayPrevious: Pointer; // @addr $9049B0
  SteamMusicRemote_EnablePlayNext: Pointer; // @addr $9049B4
  SteamMusicRemote_EnableShuffled: Pointer; // @addr $9049B8
  SteamMusicRemote_EnableLooped: Pointer; // @addr $9049BC
  SteamMusicRemote_EnableQueue: Pointer; // @addr $9049C0
  SteamMusicRemote_EnablePlaylists: Pointer; // @addr $9049C4
  SteamMusicRemote_UpdatePlaybackStatus: Pointer; // @addr $9049C8
  SteamMusicRemote_UpdateShuffled: Pointer; // @addr $9049CC
  SteamMusicRemote_UpdateLooped: Pointer; // @addr $9049D0
  SteamMusicRemote_UpdateVolume: Pointer; // @addr $9049D4
  SteamMusicRemote_CurrentEntryWillChange: Pointer; // @addr $9049D8
  SteamMusicRemote_CurrentEntryIsAvailable: Pointer; // @addr $9049DC
  SteamMusicRemote_UpdateCurrentEntryText: Pointer; // @addr $9049E0
  SteamMusicRemote_UpdateCurrentEntryElapsedSeconds: Pointer; // @addr $9049E4
  SteamMusicRemote_UpdateCurrentEntryCoverArt: Pointer; // @addr $9049E8
  SteamMusicRemote_CurrentEntryDidChange: Pointer; // @addr $9049EC
  SteamMusicRemote_QueueWillChange: Pointer; // @addr $9049F0
  SteamMusicRemote_ResetQueueEntries: Pointer; // @addr $9049F4
  SteamMusicRemote_SetQueueEntry: Pointer; // @addr $9049F8
  SteamMusicRemote_SetCurrentQueueEntry: Pointer; // @addr $9049FC
  SteamMusicRemote_QueueDidChange: Pointer; // @addr $904A00
  SteamMusicRemote_PlaylistWillChange: Pointer; // @addr $904A04
  SteamMusicRemote_ResetPlaylistEntries: Pointer; // @addr $904A08
  SteamMusicRemote_SetPlaylistEntry: Pointer; // @addr $904A0C
  SteamMusicRemote_SetCurrentPlaylistEntry: Pointer; // @addr $904A10
  SteamMusicRemote_PlaylistDidChange: Pointer; // @addr $904A14
  SteamUtils_GetSecondsSinceAppActive: function: Integer; cdecl; // @addr $904A18
  SteamUtils_GetSecondsSinceComputerActive: function: Integer; cdecl; // @addr $904A1C
  SteamUtils_GetConnectedUniverse: function: TUniverse; cdecl; // @addr $904A20
  SteamUtils_GetServerRealTime: function: Integer; cdecl; // @addr $904A24
  SteamUtils_GetIPCountry: function: PChar; cdecl; // @addr $904A28
  SteamUtils_GetImageSize: function(image: Integer; width, height: PInteger): Boolean; cdecl; // @addr $904A2C
  SteamUtils_GetImageRGBA: function(image: Integer; dest: Pointer; destbuffersize: Integer): Boolean; cdecl; // @addr $904A30
  SteamUtils_GetCSERIPPort: Pointer; // @addr $904A34
  SteamUtils_GetCurrentBatteryPower: function: Byte; cdecl; // @addr $904A38
  SteamUtils_GetAppID: function: Integer; cdecl; // @addr $904A3C
  SteamUtils_SetOverlayNotificationPosition: procedure(notificationposition: TNotificationPosition); cdecl; // @addr $904A40
  SteamUtils_IsAPICallCompleted: function(steamapicall: Int64; var failed: Boolean): Boolean; cdecl; // @addr $904A44
  SteamUtils_GetAPICallFailureReason: function(steamapicall: Int64): TSteamAPICallFailure; cdecl; // @addr $904A48
  SteamUtils_GetAPICallResult: function(steamapicall: Int64; callback: Pointer; ccallback, callbackexpected: Integer; failed: PBoolean): Boolean; cdecl; // @addr $904A4C
  SteamUtils_GetIPCCallCount: function: Integer; cdecl; // @addr $904A50
  SteamUtils_SetWarningMessageHook: procedure(fn: Pointer); cdecl; // @addr $904A54
  SteamUtils_IsOverlayEnabled: function: Boolean; cdecl; // @addr $904A58
  SteamUtils_OverlayNeedsPresent: function: Boolean; cdecl; // @addr $904A5C
  SteamUtils_ShowGamepadTextInput: function(inputmode: TGamepadTextInputMode; lineinputmode: TGamepadTextInputLineMode; description: PChar; charmax: Integer; existingtext: PChar): Boolean; cdecl; // @addr $904A60
  SteamUtils_GetEnteredGamepadTextLength: function: Integer; cdecl; // @addr $904A64
  SteamUtils_GetEnteredGamepadTextInput: function(text: PChar; ctext: Integer): Boolean; cdecl; // @addr $904A68
  SteamUtils_GetSteamUILanguage: function: PChar; cdecl; // @addr $904A6C
  SteamUtils_IsSteamRunningInVR: function: Boolean; cdecl; // @addr $904A70
  SteamUser_GetSteamUser: function: Integer; cdecl; // @addr $904A74
  SteamUser_IsLoggedOn: function: Boolean; cdecl; // @addr $904A78
  SteamUser_GetSteamID: function: TSteamID; cdecl; // @addr $904A7C
  SteamUser_InitiateGameConnection: function(authblob: Pointer; maxauthblob: Integer; steamidgameserver: Int64; ipserver: Integer; portserver: Word; secure: Boolean): Integer; cdecl; // @addr $904A80
  SteamUser_TerminateGameConnection: procedure(ipserver: Integer; portserver: Word); cdecl; // @addr $904A84
  SteamUser_TrackAppUsageEvent: procedure(gameid: Int64; appusageevent: Integer; extrainfo: PChar); cdecl; // @addr $904A88
  SteamUser_GetUserDataFolder: function(buffer: PChar; cbuffer: Integer): Boolean; cdecl; // @addr $904A8C
  SteamUser_StartVoiceRecording: procedure; cdecl; // @addr $904A90
  SteamUser_StopVoiceRecording: procedure; cdecl; // @addr $904A94
  SteamUser_GetAvailableVoice: function(compressed, cuncompressed: PInteger; uncompressedvoicedesiredsamplerate: Integer): TVoiceResult; cdecl; // @addr $904A98
  SteamUser_GetVoice: function(wantcomp: Boolean; dstbuf: Pointer; cdstbufsiz: Integer; bwrt: PInteger; wantuncomp: Boolean; uncompdstbuf: Pointer; cuncompdstbufsiz: Integer; nuncompbwrt: PInteger; uncompvcedessmprat: Integer): TVoiceResult; cdecl; // @addr $904A9C
  SteamUser_DecompressVoice: function(compressed: Pointer; ccompressed: Integer; destbuffer: Pointer; destbuffersize: Integer; byteswritten: PInteger; desiredsamplerate: Integer): TVoiceResult; cdecl; // @addr $904AA0
  SteamUser_GetVoiceOptimalSampleRate: function: Integer; cdecl; // @addr $904AA4
  SteamUser_GetAuthSessionTicket: function(ticket: Pointer; maxticket: Integer; cticket: PInteger): Integer; cdecl; // @addr $904AA8
  SteamUser_BeginAuthSession: function(authticket: Pointer; cauthticket: Integer; steamid: Int64): TBeginAuthSessionResult; cdecl; // @addr $904AAC
  SteamUser_EndAuthSession: procedure(steamid: Int64); cdecl; // @addr $904AB0
  SteamUser_CancelAuthTicket: procedure(authticket: Integer); cdecl; // @addr $904AB4
  SteamUser_UserHasLicenseForApp: function(steamid: Int64; appid: Integer): TUserHasLicenseForAppResult; cdecl; // @addr $904AB8
  SteamUser_IsBehindNAT: function: Boolean; cdecl; // @addr $904ABC
  SteamUser_AdvertiseGame: procedure(steamidgameserver: Int64; ipserver: Integer; portserver: Word); cdecl; // @addr $904AC0
  SteamUser_RequestEncryptedAppTicket: function(datatoinclude: Pointer; cdatatoinclude: Integer): Int64; cdecl; // @addr $904AC4
  SteamUser_GetEncryptedAppTicket: function(ticket: Pointer; maxticket: Integer; cticket: PInteger): Boolean; cdecl; // @addr $904AC8
  SteamUser_GetGameBadgeLevel: function(series: Integer; foil: Boolean): Integer; cdecl; // @addr $904ACC
  SteamUser_GetPlayerSteamLevel: function: Integer; cdecl; // @addr $904AD0
  SteamHTMLSurface_Init: Pointer; // @addr $904AD4
  SteamHTMLSurface_Shutdown: Pointer; // @addr $904AD8
  SteamHTMLSurface_CreateBrowser: function(Callbacks: THTMLSurfaceCallbacks; UserAgent, UserCSS: PChar): Integer; cdecl; // @addr $904ADC
  SteamHTMLSurface_LoadURL: Pointer; // @addr $904AE0
  SteamHTMLSurface_Resize: Pointer; // @addr $904AE4
  SteamHTMLSurface_RemoveBrowser: Pointer; // @addr $904AE8
  SteamHTMLSurface_MouseUp: procedure(Browser: Cardinal; Button: THTMLMouseButton); cdecl; // @addr $904AEC
  SteamHTMLSurface_MouseDown: procedure(Browser: Cardinal; Button: THTMLMouseButton); cdecl; // @addr $904AF0
  SteamHTMLSurface_MouseDoubleClick: procedure(Browser: Cardinal; Button: THTMLMouseButton); cdecl; // @addr $904AF4
  SteamHTMLSurface_MouseMove: Pointer; // @addr $904AF8
  SteamHTMLSurface_MouseWheel: Pointer; // @addr $904AFC
  SteamHTMLSurface_KeyDown: procedure(Browser, KeyCode: Cardinal; Modifiers: THTMLKeyModifiers); cdecl; // @addr $904B00
  SteamHTMLSurface_KeyUp: procedure(Browser, KeyCode: Cardinal; Modifiers: THTMLKeyModifiers); cdecl; // @addr $904B04
  SteamHTMLSurface_KeyChar: procedure(Browser, UnicodeChar: Cardinal; Modifiers: THTMLKeyModifiers); cdecl; // @addr $904B08
  SteamHTMLSurface_AllowStartRequest: Pointer; // @addr $904B0C
  SteamHTMLSurface_JSDialogResponse: Pointer; // @addr $904B10
  SteamHTMLSurface_FileLoadDialogResponse: Pointer; // @addr $904B14
  SteamHTMLSurface_StopLoad: Pointer; // @addr $904B18
  SteamHTMLSurface_Reload: Pointer; // @addr $904B1C
  SteamHTMLSurface_GoBack: Pointer; // @addr $904B20
  SteamHTMLSurface_GoForward: Pointer; // @addr $904B24
  SteamHTMLSurface_AddHeader: Pointer; // @addr $904B28
  SteamHTMLSurface_ExecuteJavascript: Pointer; // @addr $904B2C
  SteamHTMLSurface_SetHorizontalScroll: Pointer; // @addr $904B30
  SteamHTMLSurface_SetVerticalScroll: Pointer; // @addr $904B34
  SteamHTMLSurface_SetKeyFocus: Pointer; // @addr $904B38
  SteamHTMLSurface_ViewSource: Pointer; // @addr $904B3C
  SteamHTMLSurface_CopyToClipboard: Pointer; // @addr $904B40
  SteamHTMLSurface_PasteFromClipboard: Pointer; // @addr $904B44
  SteamHTMLSurface_Find: Pointer; // @addr $904B48
  SteamHTMLSurface_StopFind: Pointer; // @addr $904B4C
  SteamHTMLSurface_GetLinkAtPosition: Pointer; // @addr $904B50
  SteamHTMLSurface_SetCookie: Pointer; // @addr $904B54
  SteamHTMLSurface_SetPageScaleFactor: Pointer; // @addr $904B58
  SteamUserStats_RequestCurrentStats: function: Boolean; cdecl; // @addr $904B5C
  SteamUserStats_GetStatInt32: function(name: PChar; var data: Integer): Boolean; cdecl; // @addr $904B60
  SteamUserStats_GetStatFloat: function(name: PChar; var data: Single): Boolean; cdecl; // @addr $904B64
  SteamUserStats_SetStatInt32: function(Name: PChar; var Value: Integer): Boolean; cdecl; // @addr $904B68
  SteamUserStats_SetStatFloat: function(Name: PChar; var Value: Single): Boolean; cdecl; // @addr $904B6C
  SteamUserStats_UpdateAvgRateStat: function(Name: PChar; Count: Single; SessionLength: Double): Boolean; cdecl; // @addr $904B70
  SteamUserStats_GetAchievement: function(name: PChar; var achieved: Boolean): Boolean; cdecl; // @addr $904B74
  SteamUserStats_SetAchievement: function(name: PChar): Boolean; cdecl; // @addr $904B78
  SteamUserStats_ClearAchievement: function(name: PChar): Boolean; cdecl; // @addr $904B7C
  SteamUserStats_GetAchievementAndUnlockTime: function(name: PChar; var achieved: Boolean; var unlocktime: Integer): Boolean; cdecl; // @addr $904B80
  SteamUserStats_StoreStats: function: Boolean; cdecl; // @addr $904B84
  SteamUserStats_GetAchievementIcon: function(name: PChar): Integer; cdecl; // @addr $904B88
  SteamUserStats_GetAchievementDisplayAttribute: function(name, key: PChar): PChar; cdecl; // @addr $904B8C
  SteamUserStats_IndicateAchievementProgress: function(name: PChar; curprogress, maxprogress: Integer): Boolean; cdecl; // @addr $904B90
  SteamUserStats_GetNumAchievements: function: Integer; cdecl; // @addr $904B94
  SteamUserStats_GetAchievementName: function(achievement: Integer): PChar; cdecl; // @addr $904B98
  SteamUserStats_RequestUserStats: function(UserID: Int64): Int64; cdecl; // @addr $904B9C
  SteamUserStats_GetUserStatInt32: function(UserID: Int64; Name: PChar; Value: PInteger): Boolean; cdecl; // @addr $904BA0
  SteamUserStats_GetUserStatFloat: function(UserID: Int64; Name: PChar; Value: PSingle): Boolean; cdecl; // @addr $904BA4
  SteamUserStats_GetUserAchievement: function(UserID: Int64; Name: PChar; Achieved: PBoolean): Boolean; cdecl; // @addr $904BA8
  SteamUserStats_GetUserAchievementAndUnlockTime: function(UserID: Int64; Name: PChar; Achieved: PBoolean; UnlockTime: PInteger): Boolean; cdecl; // @addr $904BAC
  SteamUserStats_ResetAllStats: function(achievementstoo: Boolean): Boolean; cdecl; // @addr $904BB0
  SteamUserStats_FindOrCreateLeaderboard: function(leaderboardname: PChar; leaderboardsortmethod: TLeaderboardSortMethod; leaderboarddisplaytype: TLeaderboardDisplayType): Int64; cdecl; // @addr $904BB4
  SteamUserStats_FindLeaderboard: function(leaderboardname: PChar): Int64; cdecl; // @addr $904BB8
  SteamUserStats_GetLeaderboardName: function(Board: Int64): PChar; cdecl; // @addr $904BBC
  SteamUserStats_GetLeaderboardEntryCount: function(Board: Int64): Integer; cdecl; // @addr $904BC0
  SteamUserStats_GetLeaderboardSortMethod: function(Board: Int64): TLeaderboardSortMethod; cdecl; // @addr $904BC4
  SteamUserStats_GetLeaderboardDisplayType: function(Board: Int64): TLeaderboardDisplayType; cdecl; // @addr $904BC8
  SteamUserStats_DownloadLeaderboardEntries: function(Board: Int64; Request: TLeaderboardDataRequest; FirstIndex, LastIndex: Integer): Int64; cdecl; // @addr $904BCC
  SteamUserStats_DownloadLeaderboardEntriesForUsers: function(Board: Int64; var Users: TSteamID; Count: Integer): Int64; cdecl; // @addr $904BD0
  SteamUserStats_GetDownloadedLeaderboardEntry: function(Entries: Int64; Index: Integer; var Entry; Details: PInteger; Capacity: Integer): Boolean; cdecl; // @addr $904BD4
  SteamUserStats_UploadLeaderboardScore: function(Board: Int64; Method: TLeaderboardUploadScoreMethod; Score: Integer; Details: PInteger; Count: Integer): Int64; cdecl; // @addr $904BD8
  SteamUserStats_AttachLeaderboardUGC: function(Board, UGC: Int64): Int64; cdecl; // @addr $904BDC
  SteamUserStats_GetNumberOfCurrentPlayers: function: Int64; cdecl; // @addr $904BE0
  SteamUserStats_RequestGlobalAchievementPercentages: function: Int64; cdecl; // @addr $904BE4
  SteamUserStats_GetMostAchievedAchievementInfo: function(name: PChar; namebuflen: Integer; percent: PSingle; achieved: PBoolean): Integer; cdecl; // @addr $904BE8
  SteamUserStats_GetNextMostAchievedAchievementInfo: Pointer; // @addr $904BEC
  SteamUserStats_GetAchievementAchievedPercent: function(name: PChar; var percent: Single): Boolean; cdecl; // @addr $904BF0
  SteamUserStats_RequestGlobalStats: function(historydays: Integer): Int64; cdecl; // @addr $904BF4
  SteamUserStats_GetGlobalStatInt64: function(statname: PChar; var data: Int64): Boolean; cdecl; // @addr $904BF8
  SteamUserStats_GetGlobalStatDouble: function(statname: PChar; var data: Double): Boolean; cdecl; // @addr $904BFC
  SteamUserStats_GetGlobalStatHistoryInt64: function(statname: PChar; var data: Int64; cdata: Integer): Integer; cdecl; // @addr $904C00
  SteamUserStats_GetGlobalStatHistoryDouble: function(statname: PChar; var data: Double; cdata: Integer): Integer; cdecl; // @addr $904C04
  SteamUnifiedMessages_SendMethod: Pointer; // @addr $904C08
  SteamUnifiedMessages_GetMethodResponseInfo: Pointer; // @addr $904C0C
  SteamUnifiedMessages_GetMethodResponseData: Pointer; // @addr $904C10
  SteamUnifiedMessages_ReleaseMethod: Pointer; // @addr $904C14
  SteamUnifiedMessages_SendNotification: Pointer; // @addr $904C18
  SteamUGC_CreateQueryUserUGCRequest: function(AccountID: Cardinal; List: EUserUGCList;
    MatchingType: Integer; SortOrder: EUserUGCListSortOrder; CreatorAppID, ConsumerAppID,
    Page: Cardinal): UInt64; cdecl; // @addr $904C1C
  SteamUGC_CreateQueryAllUGCRequest: function(Query: EUGCQuery; MatchingType: Integer;
    CreatorAppID, ConsumerAppID, Page: Cardinal): UInt64; cdecl; // @addr $904C20
  SteamUGC_SendQueryUGCRequest: Pointer; // @addr $904C24
  SteamUGC_GetQueryUGCResult: Pointer; // @addr $904C28
  SteamUGC_ReleaseQueryUGCRequest: Pointer; // @addr $904C2C
  SteamUGC_AddRequiredTag: Pointer; // @addr $904C30
  SteamUGC_AddExcludedTag: Pointer; // @addr $904C34
  SteamUGC_SetReturnLongDescription: Pointer; // @addr $904C38
  SteamUGC_SetReturnTotalOnly: Pointer; // @addr $904C3C
  SteamUGC_SetAllowCachedResponse: Pointer; // @addr $904C40
  SteamUGC_SetCloudFileNameFilter: Pointer; // @addr $904C44
  SteamUGC_SetMatchAnyTag: Pointer; // @addr $904C48
  SteamUGC_SetSearchText: Pointer; // @addr $904C4C
  SteamUGC_SetRankedByTrendDays: Pointer; // @addr $904C50
  SteamUGC_RequestUGCDetails: function(ID: UInt64; MaxAgeSeconds: Cardinal): UInt64; cdecl; // @addr $904C54
  SteamUGC_CreateItem: function(ConsumerAppID: Cardinal; FileType: EWorkshopFileType): UInt64; cdecl; // @addr $904C58
  SteamUGC_StartItemUpdate: function(AppID: Cardinal; ID: UInt64): UInt64; cdecl; // @addr $904C5C
  SteamUGC_SetItemTitle: function(Handle: UInt64; Title: PChar): Boolean; cdecl; // @addr $904C60
  SteamUGC_SetItemDescription: function(Handle: UInt64; Description: PChar): Boolean; cdecl; // @addr $904C64
  SteamUGC_SetItemVisibility: function(Handle: UInt64; Visibility: Integer): Boolean; cdecl; // @addr $904C68
  SteamUGC_SetItemTags: function(Handle: UInt64; Tags: PSteamParamStringArray): Boolean; cdecl; // @addr $904C6C
  SteamUGC_SetItemContent: function(Handle: UInt64; Folder: PChar): Boolean; cdecl; // @addr $904C70
  SteamUGC_SetItemPreview: function(Handle: UInt64; FileName: PChar): Boolean; cdecl; // @addr $904C74
  SteamUGC_SubmitItemUpdate: function(Handle: UInt64; Note: PChar): UInt64; cdecl; // @addr $904C78
  SteamUGC_GetItemUpdateProgress: function(Handle: UInt64; var Done, Total: UInt64): Integer; cdecl; // @addr $904C7C
  SteamUGC_SubscribeItem: function(ID: UInt64): UInt64; cdecl; // @addr $904C80
  SteamUGC_UnsubscribeItem: function(ID: UInt64): UInt64; cdecl; // @addr $904C84
  SteamUGC_GetNumSubscribedItems: function: Cardinal; cdecl; // @addr $904C88
  SteamUGC_GetSubscribedItems: function(Items: Pointer; Capacity: Cardinal): Cardinal; cdecl; // @addr $904C8C
  SteamUGC_GetItemState: function(ID: UInt64): Cardinal; cdecl; // @addr $904C90
  SteamUGC_GetItemInstallInfo: function(ID: UInt64; var SizeOnDisk: UInt64; Folder: PChar; Capacity: Cardinal; var TimeStamp: Cardinal): Boolean; cdecl; // @addr $904C94
  SteamScreenshots_WriteScreenshot: Pointer; // @addr $904C98
  SteamScreenshots_AddScreenshotToLibrary: Pointer; // @addr $904C9C
  SteamScreenshots_TriggerScreenshot: Pointer; // @addr $904CA0
  SteamScreenshots_HookScreenshots: Pointer; // @addr $904CA4
  SteamScreenshots_SetLocation: Pointer; // @addr $904CA8
  SteamScreenshots_TagUser: Pointer; // @addr $904CAC
  SteamScreenshots_TagPublishedFile: Pointer; // @addr $904CB0
  SteamRemoteStorage_FileWrite: Pointer; // @addr $904CB4
  SteamRemoteStorage_FileRead: Pointer; // @addr $904CB8
  SteamRemoteStorage_FileForget: Pointer; // @addr $904CBC
  SteamRemoteStorage_FileDelete: Pointer; // @addr $904CC0
  SteamRemoteStorage_FileShare: Pointer; // @addr $904CC4
  SteamRemoteStorage_SetSyncPlatforms: function(FileName: PChar; Platforms: ERemoteStoragePlatform): Boolean; cdecl; // @addr $904CC8
  SteamRemoteStorage_FileWriteStreamOpen: Pointer; // @addr $904CCC
  SteamRemoteStorage_FileWriteStreamWriteChunk: Pointer; // @addr $904CD0
  SteamRemoteStorage_FileWriteStreamClose: Pointer; // @addr $904CD4
  SteamRemoteStorage_FileWriteStreamCancel: Pointer; // @addr $904CD8
  SteamRemoteStorage_FileExists: Pointer; // @addr $904CDC
  SteamRemoteStorage_FilePersisted: Pointer; // @addr $904CE0
  SteamRemoteStorage_GetFileSize: Pointer; // @addr $904CE4
  SteamRemoteStorage_GetFileTimestamp: Pointer; // @addr $904CE8
  SteamRemoteStorage_GetSyncPlatforms: function(FileName: PChar): ERemoteStoragePlatform; cdecl; // @addr $904CEC
  SteamRemoteStorage_GetFileCount: Pointer; // @addr $904CF0
  SteamRemoteStorage_GetFileNameAndSize: Pointer; // @addr $904CF4
  SteamRemoteStorage_GetQuota: Pointer; // @addr $904CF8
  SteamRemoteStorage_IsCloudEnabledForAccount: Pointer; // @addr $904CFC
  SteamRemoteStorage_IsCloudEnabledForApp: Pointer; // @addr $904D00
  SteamRemoteStorage_SetCloudEnabledForApp: Pointer; // @addr $904D04
  SteamRemoteStorage_UGCDownload: Pointer; // @addr $904D08
  SteamRemoteStorage_GetUGCDownloadProgress: Pointer; // @addr $904D0C
  SteamRemoteStorage_GetUGCDetails: Pointer; // @addr $904D10
  SteamRemoteStorage_UGCRead: function(Handle: UInt64; Data: Pointer; Size: Integer; Offset: Cardinal;
    Action: EUGCReadAction): Integer; cdecl; // @addr $904D14
  SteamRemoteStorage_GetCachedUGCCount: Pointer; // @addr $904D18
  SteamRemoteStorage_GetCachedUGCHandle: Pointer; // @addr $904D1C
  SteamRemoteStorage_PublishWorkshopFile: function(FileName, PreviewFile: PChar; ConsumerAppID: Cardinal;
    Title, Description: PChar; Visibility: ERemoteStoragePublishedFileVisibility;
    Tags: PSteamParamStringArray; FileType: EWorkshopFileType): UInt64; cdecl; // @addr $904D20
  SteamRemoteStorage_CreatePublishedFileUpdateRequest: Pointer; // @addr $904D24
  SteamRemoteStorage_UpdatePublishedFileFile: Pointer; // @addr $904D28
  SteamRemoteStorage_UpdatePublishedFilePreviewFile: Pointer; // @addr $904D2C
  SteamRemoteStorage_UpdatePublishedFileTitle: Pointer; // @addr $904D30
  SteamRemoteStorage_UpdatePublishedFileDescription: Pointer; // @addr $904D34
  SteamRemoteStorage_UpdatePublishedFileVisibility: function(Handle: UInt64;
    Visibility: ERemoteStoragePublishedFileVisibility): Boolean; cdecl; // @addr $904D38
  SteamRemoteStorage_UpdatePublishedFileTags: Pointer; // @addr $904D3C
  SteamRemoteStorage_CommitPublishedFileUpdate: Pointer; // @addr $904D40
  SteamRemoteStorage_GetPublishedFileDetails: Pointer; // @addr $904D44
  SteamRemoteStorage_DeletePublishedFile: Pointer; // @addr $904D48
  SteamRemoteStorage_EnumerateUserPublishedFiles: Pointer; // @addr $904D4C
  SteamRemoteStorage_SubscribePublishedFile: Pointer; // @addr $904D50
  SteamRemoteStorage_EnumerateUserSubscribedFiles: Pointer; // @addr $904D54
  SteamRemoteStorage_UnsubscribePublishedFile: Pointer; // @addr $904D58
  SteamRemoteStorage_UpdatePublishedFileSetChangeDescription: Pointer; // @addr $904D5C
  SteamRemoteStorage_GetPublishedItemVoteDetails: Pointer; // @addr $904D60
  SteamRemoteStorage_UpdateUserPublishedItemVote: Pointer; // @addr $904D64
  SteamRemoteStorage_GetUserPublishedItemVoteDetails: Pointer; // @addr $904D68
  SteamRemoteStorage_EnumerateUserSharedWorkshopFiles: Pointer; // @addr $904D6C
  SteamRemoteStorage_PublishVideo: function(Provider: EWorkshopVideoProvider; Account, VideoID,
    PreviewFile: PChar; ConsumerAppID: Cardinal; Title, Description: PChar;
    Visibility: ERemoteStoragePublishedFileVisibility; Tags: PSteamParamStringArray): UInt64; cdecl; // @addr $904D70
  SteamRemoteStorage_SetUserPublishedFileAction: function(ID: UInt64; Action: EWorkshopFileAction): UInt64; cdecl; // @addr $904D74
  SteamRemoteStorage_EnumeratePublishedFilesByUserAction: function(Action: EWorkshopFileAction;
    StartIndex: Cardinal): UInt64; cdecl; // @addr $904D78
  SteamRemoteStorage_EnumeratePublishedWorkshopFiles: function(Kind: EWorkshopEnumerationType;
    StartIndex, Count, Days: Cardinal; Tags, UserTags: PSteamParamStringArray): UInt64; cdecl; // @addr $904D7C
  SteamRemoteStorage_UGCDownloadToLocation: Pointer; // @addr $904D80
  SteamNetworking_SendP2PPacket: Pointer; // @addr $904D84
  SteamNetworking_IsP2PPacketAvailable: Pointer; // @addr $904D88
  SteamNetworking_ReadP2PPacket: Pointer; // @addr $904D8C
  SteamNetworking_AcceptP2PSessionWithUser: Pointer; // @addr $904D90
  SteamNetworking_CloseP2PSessionWithUser: Pointer; // @addr $904D94
  SteamNetworking_CloseP2PChannelWithUser: Pointer; // @addr $904D98
  SteamNetworking_GetP2PSessionState: Pointer; // @addr $904D9C
  SteamNetworking_AllowP2PPacketRelay: Pointer; // @addr $904DA0
  SteamNetworking_CreateListenSocket: Pointer; // @addr $904DA4
  SteamNetworking_CreateP2PConnectionSocket: Pointer; // @addr $904DA8
  SteamNetworking_CreateConnectionSocket: Pointer; // @addr $904DAC
  SteamNetworking_DestroySocket: Pointer; // @addr $904DB0
  SteamNetworking_DestroyListenSocket: Pointer; // @addr $904DB4
  SteamNetworking_SendDataOnSocket: Pointer; // @addr $904DB8
  SteamNetworking_IsDataAvailableOnSocket: Pointer; // @addr $904DBC
  SteamNetworking_RetrieveDataFromSocket: Pointer; // @addr $904DC0
  SteamNetworking_IsDataAvailable: Pointer; // @addr $904DC4
  SteamNetworking_RetrieveData: Pointer; // @addr $904DC8
  SteamNetworking_GetSocketInfo: Pointer; // @addr $904DCC
  SteamNetworking_GetListenSocketInfo: Pointer; // @addr $904DD0
  SteamNetworking_GetSocketConnectionType: Pointer; // @addr $904DD4
  SteamNetworking_GetMaxPacketSize: Pointer; // @addr $904DD8
  SteamMatchmaking_GetFavoriteGameCount: Pointer; // @addr $904DDC
  SteamMatchmaking_GetFavoriteGame: Pointer; // @addr $904DE0
  SteamMatchmaking_AddFavoriteGame: Pointer; // @addr $904DE4
  SteamMatchmaking_RemoveFavoriteGame: Pointer; // @addr $904DE8
  SteamMatchmaking_RequestLobbyList: Pointer; // @addr $904DEC
  SteamMatchmaking_AddRequestLobbyListStringFilter: procedure(Key, Value: PChar; Comparison: TLobbyComparison); cdecl; // @addr $904DF0
  SteamMatchmaking_AddRequestLobbyListNumericalFilter: procedure(Key: PChar; Value: Integer;
    Comparison: TLobbyComparison); cdecl; // @addr $904DF4
  SteamMatchmaking_AddRequestLobbyListNearValueFilter: Pointer; // @addr $904DF8
  SteamMatchmaking_AddRequestLobbyListFilterSlotsAvailable: Pointer; // @addr $904DFC
  SteamMatchmaking_AddRequestLobbyListDistanceFilter: procedure(Distance: TLobbyDistanceFilter); cdecl; // @addr $904E00
  SteamMatchmaking_AddRequestLobbyListResultCountFilter: Pointer; // @addr $904E04
  SteamMatchmaking_AddRequestLobbyListCompatibleMembersFilter: Pointer; // @addr $904E08
  SteamMatchmaking_GetLobbyByIndex: Pointer; // @addr $904E0C
  SteamMatchmaking_CreateLobby: function(LobbyType: TLobbyType; MaxMembers: Integer): UInt64; cdecl; // @addr $904E10
  SteamMatchmaking_JoinLobby: Pointer; // @addr $904E14
  SteamMatchmaking_LeaveLobby: Pointer; // @addr $904E18
  SteamMatchmaking_InviteUserToLobby: Pointer; // @addr $904E1C
  SteamMatchmaking_GetNumLobbyMembers: Pointer; // @addr $904E20
  SteamMatchmaking_GetLobbyMemberByIndex: Pointer; // @addr $904E24
  SteamMatchmaking_GetLobbyData: Pointer; // @addr $904E28
  SteamMatchmaking_SetLobbyData: Pointer; // @addr $904E2C
  SteamMatchmaking_GetLobbyDataCount: Pointer; // @addr $904E30
  SteamMatchmaking_GetLobbyDataByIndex: Pointer; // @addr $904E34
  SteamMatchmaking_DeleteLobbyData: Pointer; // @addr $904E38
  SteamMatchmaking_GetLobbyMemberData: Pointer; // @addr $904E3C
  SteamMatchmaking_SetLobbyMemberData: Pointer; // @addr $904E40
  SteamMatchmaking_SendLobbyChatMsg: Pointer; // @addr $904E44
  SteamMatchmaking_GetLobbyChatEntry: function(Lobby: TSteamID; ChatID: Integer; User: PSteamID;
    Data: Pointer; Size: Integer; EntryType: PInteger): Integer; cdecl; // @addr $904E48
  SteamMatchmaking_RequestLobbyData: Pointer; // @addr $904E4C
  SteamMatchmaking_SetLobbyGameServer: Pointer; // @addr $904E50
  SteamMatchmaking_GetLobbyGameServer: Pointer; // @addr $904E54
  SteamMatchmaking_SetLobbyMemberLimit: Pointer; // @addr $904E58
  SteamMatchmaking_GetLobbyMemberLimit: Pointer; // @addr $904E5C
  SteamMatchmaking_SetLobbyType: function(Lobby: TSteamID; LobbyType: TLobbyType): Boolean; cdecl; // @addr $904E60
  SteamMatchmaking_SetLobbyJoinable: Pointer; // @addr $904E64
  SteamMatchmaking_GetLobbyOwner: Pointer; // @addr $904E68
  SteamMatchmaking_SetLobbyOwner: Pointer; // @addr $904E6C
  SteamMatchmaking_SetLinkedLobby: Pointer; // @addr $904E70
  SteamMatchmakingServers_RequestInternetServerList: function(AppID: Cardinal; Filters: PPMatchMakingKeyValuePair;
    FilterCount: Cardinal; Responded: TOnServerResponded; Failed: TOnServerFailedToRespond;
    Complete: TOnServerRefreshComplete): Pointer; cdecl; // @addr $904E74
  SteamMatchmakingServers_RequestLANServerList: function(AppID: Cardinal; Responded: TOnServerResponded;
    Failed: TOnServerFailedToRespond; Complete: TOnServerRefreshComplete): Pointer; cdecl; // @addr $904E78
  SteamMatchmakingServers_RequestFriendsServerList: function(AppID: Cardinal; Filters: PPMatchMakingKeyValuePair;
    FilterCount: Cardinal; Responded: TOnServerResponded; Failed: TOnServerFailedToRespond;
    Complete: TOnServerRefreshComplete): Pointer; cdecl; // @addr $904E7C
  SteamMatchmakingServers_RequestFavoritesServerList: function(AppID: Cardinal; Filters: PPMatchMakingKeyValuePair;
    FilterCount: Cardinal; Responded: TOnServerResponded; Failed: TOnServerFailedToRespond;
    Complete: TOnServerRefreshComplete): Pointer; cdecl; // @addr $904E80
  SteamMatchmakingServers_RequestHistoryServerList: function(AppID: Cardinal; Filters: PPMatchMakingKeyValuePair;
    FilterCount: Cardinal; Responded: TOnServerResponded; Failed: TOnServerFailedToRespond;
    Complete: TOnServerRefreshComplete): Pointer; cdecl; // @addr $904E84
  SteamMatchmakingServers_RequestSpectatorServerList: function(AppID: Cardinal; Filters: PPMatchMakingKeyValuePair;
    FilterCount: Cardinal; Responded: TOnServerResponded; Failed: TOnServerFailedToRespond;
    Complete: TOnServerRefreshComplete): Pointer; cdecl; // @addr $904E88
  SteamMathmaking_ReleaseRequest: Pointer; // @addr $904E8C
  SteamMathmaking_GetServerDetails: Pointer; // @addr $904E90
  SteamMathmaking_SetServerDetails: Pointer; // @addr $904E94
  SteamMathmaking_CancelQuery: Pointer; // @addr $904E98
  SteamMathmaking_RefreshQuery: Pointer; // @addr $904E9C
  SteamMathmaking_IsRefreshing: Pointer; // @addr $904EA0
  SteamMathmaking_GetServerCount: Pointer; // @addr $904EA4
  SteamMathmaking_RefreshServer: Pointer; // @addr $904EA8
  SteamMathmaking_GetPingServer: Pointer; // @addr $904EAC
  SteamMathmaking_GetPlayerDetails: Pointer; // @addr $904EB0
  SteamMathmaking_GetServerRules: Pointer; // @addr $904EB4
  SteamMathmaking_CancelServerQuery: Pointer; // @addr $904EB8
  SteamHTTP_CreateHTTPRequest: Pointer; // @addr $904EBC
  SteamHTTP_SetHTTPRequestContextValue: Pointer; // @addr $904EC0
  SteamHTTP_SetHTTPRequestNetworkActivityTimeout: Pointer; // @addr $904EC4
  SteamHTTP_SetHTTPRequestHeaderValue: Pointer; // @addr $904EC8
  SteamHTTP_SetHTTPRequestGetOrPostParameter: Pointer; // @addr $904ECC
  SteamHTTP_SendHTTPRequest: Pointer; // @addr $904ED0
  SteamHTTP_SendHTTPRequestAndStreamResponse: Pointer; // @addr $904ED4
  SteamHTTP_DeferHTTPRequest: Pointer; // @addr $904ED8
  SteamHTTP_PrioritizeHTTPRequest: Pointer; // @addr $904EDC
  SteamHTTP_GetHTTPResponseHeaderSize: Pointer; // @addr $904EE0
  SteamHTTP_GetHTTPResponseHeaderValue: Pointer; // @addr $904EE4
  SteamHTTP_GetHTTPResponseBodySize: Pointer; // @addr $904EE8
  SteamHTTP_GetHTTPResponseBodyData: Pointer; // @addr $904EEC
  SteamHTTP_GetHTTPStreamingResponseBodyData: Pointer; // @addr $904EF0
  SteamHTTP_ReleaseHTTPRequest: Pointer; // @addr $904EF4
  SteamHTTP_GetHTTPDownloadProgressPct: Pointer; // @addr $904EF8
  SteamHTTP_SetHTTPRequestRawPostBody: Pointer; // @addr $904EFC
  SteamServer_Init: function(IP: Cardinal; SteamPort, GamePort, QueryPort: Word; Mode: TServerMode;
    Version: PChar): Boolean; cdecl; // @addr $904F00
  SteamServer_SetProduct: Pointer; // @addr $904F04
  SteamServer_SetGameDescription: Pointer; // @addr $904F08
  SteamServer_SetModDir: Pointer; // @addr $904F0C
  SetDedicatedServer: Pointer; // @addr $904F10
  SteamServer_LogOn: Pointer; // @addr $904F14
  SteamServer_LogOnAnonymous: Pointer; // @addr $904F18
  SteamServer_LogOff: Pointer; // @addr $904F1C
  SteamServer_IsLoggedOn: Pointer; // @addr $904F20
  SteamServer_IsSecure: Pointer; // @addr $904F24
  SteamServer_GetSteamID: Pointer; // @addr $904F28
  SteamServer_WasRestartRequested: Pointer; // @addr $904F2C
  SteamServer_SetMaxPlayerCount: Pointer; // @addr $904F30
  SteamServer_SetBotPlayerCount: Pointer; // @addr $904F34
  SteamServer_SetServerName: Pointer; // @addr $904F38
  SteamServer_SetMapName: Pointer; // @addr $904F3C
  SteamServer_SetPasswordProtected: Pointer; // @addr $904F40
  SteamServer_SetSpectatorPort: Pointer; // @addr $904F44
  SteamServer_SetSpectatorServerName: Pointer; // @addr $904F48
  SteamServer_ClearAllKeyValues: Pointer; // @addr $904F4C
  SteamServer_SetKeyValue: Pointer; // @addr $904F50
  SteamServer_SetGameTags: Pointer; // @addr $904F54
  SteamServer_SetGameData: Pointer; // @addr $904F58
  SteamServer_SetRegion: Pointer; // @addr $904F5C
  SteamServer_SendUserConnectAndAuthenticate: Pointer; // @addr $904F60
  SteamServer_CreateUnauthenticatedUserConnection: Pointer; // @addr $904F64
  SteamServer_SendUserDisconnect: Pointer; // @addr $904F68
  SteamServer_UpdateUserData: Pointer; // @addr $904F6C
  SteamServer_GetAuthSessionTicket: Pointer; // @addr $904F70
  SteamServer_BeginAuthSession: function(Ticket: Pointer; Size: Integer; UserID: TSteamID): TBeginAuthSessionResult; cdecl; // @addr $904F74
  SteamServer_EndAuthSession: Pointer; // @addr $904F78
  SteamServer_CancelAuthTicket: Pointer; // @addr $904F7C
  SteamServer_UserHasLicenseForApp: function(UserID: TSteamID; AppID: Cardinal): TUserHasLicenseForAppResult; cdecl; // @addr $904F80
  SteamServer_RequestUserGroupStatus: Pointer; // @addr $904F84
  SteamServer_GetPublicIP: Pointer; // @addr $904F88
  SteamServer_HandleIncomingPacket: Pointer; // @addr $904F8C
  SteamServer_GetNextOutgoingPacket: Pointer; // @addr $904F90
  SteamServer_EnableHeartbeats: Pointer; // @addr $904F94
  SteamServer_SetHeartbeatInterval: Pointer; // @addr $904F98
  SteamServer_ForceHeartbeat: Pointer; // @addr $904F9C
  SteamServer_AssociateWithClan: Pointer; // @addr $904FA0
  SteamServer_ComputeNewPlayerCompatibility: Pointer; // @addr $904FA4
  SteamFriends_GetPersonaName: function: PChar; cdecl; // @addr $904FA8
  SteamFriends_SetPersonaName: function(name: PChar): Integer; cdecl; // @addr $904FAC
  SteamFriends_GetPersonaState: function: Integer; cdecl; // @addr $904FB0
  SteamFriends_GetFriendCount: function(friendflags: Integer): Integer; cdecl; // @addr $904FB4
  SteamFriends_GetFriendByIndex: function(friendindex, friendflags: Integer): TSteamID; cdecl; // @addr $904FB8
  SteamFriends_GetFriendRelationship: function(friendid: Int64): Integer; cdecl; // @addr $904FBC
  SteamFriends_GetFriendPersonaState: function(friendid: Int64): Integer; cdecl; // @addr $904FC0
  SteamFriends_GetFriendPersonaName: function(friendid: Int64): PChar; cdecl; // @addr $904FC4
  SteamFriends_GetFriendGamePlayed: function(FriendID: Int64; Info: Pointer): Boolean; cdecl; // @addr $904FC8
  SteamFriends_GetFriendPersonaNameHistory: function(friendid: Int64; personanamenum: Integer): PChar; cdecl; // @addr $904FCC
  SteamFriends_GetPlayerNickname: function(playerid: Int64): PChar; cdecl; // @addr $904FD0
  SteamFriends_HasFriend: function(friendid: Int64; friendflags: Integer): Boolean; cdecl; // @addr $904FD4
  SteamFriends_GetClanCount: Pointer; // @addr $904FD8
  SteamFriends_GetClanByIndex: Pointer; // @addr $904FDC
  SteamFriends_GetClanName: Pointer; // @addr $904FE0
  SteamFriends_GetClanTag: Pointer; // @addr $904FE4
  SteamFriends_GetClanActivityCounts: Pointer; // @addr $904FE8
  SteamFriends_DownloadClanActivityCounts: Pointer; // @addr $904FEC
  SteamFriends_GetFriendCountFromSource: Pointer; // @addr $904FF0
  SteamFriends_GetFriendFromSourceByIndex: Pointer; // @addr $904FF4
  SteamFriends_IsUserInSource: Pointer; // @addr $904FF8
  SteamFriends_SetInGameVoiceSpeaking: Pointer; // @addr $904FFC
  SteamFriends_ActivateGameOverlay: Pointer; // @addr $905000
  SteamFriends_ActivateGameOverlayToUser: Pointer; // @addr $905004
  SteamFriends_ActivateGameOverlayToWebPage: Pointer; // @addr $905008
  SteamFriends_ActivateGameOverlayToStore: Pointer; // @addr $90500C
  SteamFriends_SetPlayedWith: Pointer; // @addr $905010
  SteamFriends_ActivateGameOverlayInviteDialog: Pointer; // @addr $905014
  SteamFriends_GetSmallFriendAvatar: Pointer; // @addr $905018
  SteamFriends_GetMediumFriendAvatar: Pointer; // @addr $90501C
  SteamFriends_GetLargeFriendAvatar: Pointer; // @addr $905020
  SteamFriends_RequestUserInformation: Pointer; // @addr $905024
  SteamFriends_RequestClanOfficerList: Pointer; // @addr $905028
  SteamFriends_GetClanOwner: Pointer; // @addr $90502C
  SteamFriends_GetClanOfficerCount: Pointer; // @addr $905030
  SteamFriends_GetClanOfficerByIndex: Pointer; // @addr $905034
  SteamFriends_GetUserRestrictions: Pointer; // @addr $905038
  SteamFriends_SetRichPresence: Pointer; // @addr $90503C
  SteamFriends_ClearRichPresence: Pointer; // @addr $905040
  SteamFriends_GetFriendRichPresence: Pointer; // @addr $905044
  SteamFriends_GetFriendRichPresenceKeyCount: Pointer; // @addr $905048
  SteamFriends_GetFriendRichPresenceKeyByIndex: Pointer; // @addr $90504C
  SteamFriends_RequestFriendRichPresence: Pointer; // @addr $905050
  SteamFriends_InviteUserToGame: Pointer; // @addr $905054
  SteamFriends_GetCoplayFriendCount: Pointer; // @addr $905058
  SteamFriends_GetCoplayFriend: Pointer; // @addr $90505C
  SteamFriends_GetFriendCoplayTime: Pointer; // @addr $905060
  SteamFriends_GetFriendCoplayGame: Pointer; // @addr $905064
  SteamFriends_JoinClanChatRoom: Pointer; // @addr $905068
  SteamFriends_LeaveClanChatRoom: Pointer; // @addr $90506C
  SteamFriends_GetClanChatMemberCount: Pointer; // @addr $905070
  SteamFriends_GetChatMemberByIndex: Pointer; // @addr $905074
  SteamFriends_SendClanChatMessage: Pointer; // @addr $905078
  SteamFriends_GetClanChatMessage: function(Clan: TSteamID; MessageID: Integer; Data: Pointer;
    Size: Integer; EntryType: PInteger; Chatter: PSteamID): Integer; cdecl; // @addr $90507C
  SteamFriends_IsClanChatAdmin: Pointer; // @addr $905080
  SteamFriends_IsClanChatWindowOpenInSteam: Pointer; // @addr $905084
  SteamFriends_OpenClanChatWindowInSteam: Pointer; // @addr $905088
  SteamFriends_CloseClanChatWindowInSteam: Pointer; // @addr $90508C
  SteamFriends_SetListenForFriendsMessages: Pointer; // @addr $905090
  SteamFriends_ReplyToFriendMessage: Pointer; // @addr $905094
  SteamFriends_GetFriendMessage: function(FriendID: TSteamID; MessageID: Integer; Data: Pointer;
    Size: Integer; EntryType: PInteger): Integer; cdecl; // @addr $905098
  SteamFriends_GetFollowerCount: Pointer; // @addr $90509C
  SteamFriends_IsFollowing: Pointer; // @addr $9050A0
  SteamFriends_EnumerateFollowingList: Pointer; // @addr $9050A4
  SteamController_Init: Pointer; // @addr $9050A8
  SteamController_Shutdown: Pointer; // @addr $9050AC
  SteamController_TriggerHapticPulse: Pointer; // @addr $9050B0
  SteamApps_IsSubscribed: function: Boolean; cdecl; // @addr $9050B4
  SteamApps_IsLowViolence: function: Boolean; cdecl; // @addr $9050B8
  SteamApps_IsCybercafe: function: Boolean; cdecl; // @addr $9050BC
  SteamApps_IsVACBanned: function: Boolean; cdecl; // @addr $9050C0
  SteamApps_GetCurrentGameLanguage: function: PChar; cdecl; // @addr $9050C4
  SteamApps_GetAvailableGameLanguages: function: PChar; cdecl; // @addr $9050C8
  SteamApps_IsSubscribedApp: function(appid: Integer): Boolean; cdecl; // @addr $9050CC
  SteamApps_IsDlcInstalled: function(appid: Integer): Boolean; cdecl; // @addr $9050D0
  SteamApps_GetEarliestPurchaseUnixTime: function(appid: Integer): Integer; cdecl; // @addr $9050D4
  SteamApps_IsSubscribedFromFreeWeekend: function: Boolean; cdecl; // @addr $9050D8
  SteamApps_GetDLCCount: function: Integer; cdecl; // @addr $9050DC
  SteamApps_GetDLCDataByIndex: function(idlc: Integer; appid: PInteger; isavailable: PBoolean; name: PChar; namepbuffersize: Integer): Boolean; cdecl; // @addr $9050E0
  SteamApps_InstallDLC: procedure(appid: Integer); cdecl; // @addr $9050E4
  SteamApps_UninstallDLC: procedure(appid: Integer); cdecl; // @addr $9050E8
  SteamApps_RequestAppProofOfPurchaseKey: procedure(appid: Integer); cdecl; // @addr $9050EC
  SteamApps_GetCurrentBetaName: function(name: PChar; namepbuffersize: Integer): Boolean; cdecl; // @addr $9050F0
  SteamApps_MarkContentCorrupt: function(ismissingfilesonly: Boolean): Boolean; cdecl; // @addr $9050F4
  SteamApps_GetInstalledDepots: function(appid: Integer; depots: PInteger; maxdepots: Integer): Integer; cdecl; // @addr $9050F8
  SteamApps_GetAppInstallDir: function(appid: Integer; folder: PChar; folderpbuffersize: Integer): Integer; cdecl; // @addr $9050FC
  SteamApps_IsAppInstalled: function(appid: Integer): Boolean; cdecl; // @addr $905100
  SteamApps_GetAppOwner: function: TSteamID; cdecl; // @addr $905104
  SteamApps_GetLaunchQueryParam: function(key: PChar): PChar; cdecl; // @addr $905108
  SteamAppList_GetNumInstalledApps: function: Integer; cdecl; // @addr $90510C
  SteamAppList_GetInstalledApps: function(appid: PInteger; unmaxappids: Integer): Integer; cdecl; // @addr $905110
  SteamAppList_GetAppName: function(nappid: Integer; name: PChar; namemax: Integer): Integer; cdecl; // @addr $905114
  SteamAppList_GetAppInstallDir: function(nappid: Integer; directory: PChar; namemax: Integer): Integer; cdecl; // @addr $905118
  SteamAppList_GetAppBuildId: function(nappid: Integer): Integer; cdecl; // @addr $90511C

function GetSteamWrapAddress(Name: PChar): Pointer; // @addr $6ED1E0
function InitSteamWrap(FileName: AnsiString): Boolean; // @addr $6ED1F0
procedure FreeSteamWrap; // @addr $6F3370
function IsSteamwrapLoaded: Boolean; // @addr $6F415C

implementation

uses {$IFDEF LINUX}DynLibs{$ELSE}Windows{$IFDEF CPUX86_64}{$IFDEF FPC}, SysUtils, XSteamStub64{$ENDIF}{$ENDIF}{$ENDIF};

{$IFNDEF LINUX}
var
  SavedSteamControlWord: Word; // @addr $905124
{$IFDEF CPUX86_64}
{$IFDEF FPC}
  SteamWrapUsingStub64: Boolean = False;
  SteamWrapOwnsHandle: Boolean = False;

procedure BindSteamWrapStubs;
begin
  System_InitWrapper := Stub_System_InitWrapper;
  System_ShutdownWrapper := Stub_System_ShutdownWrapper;
  System_IsSteamRunning := @Stub_System_IsSteamRunning;
  System_RestartAppIfNecessary := Stub_System_RestartAppIfNecessary;
  System_WriteMiniDump := Stub_System_WriteMiniDump;
  System_SetMiniDumpComment := Stub_System_SetMiniDumpComment;
  System_RunCallbacks := Stub_System_RunCallbacks;
  System_RegisterCallbacks := Stub_System_RegisterCallbacks;

  SteamUtils_GetSecondsSinceAppActive := Stub_SteamUtils_GetSecondsSinceAppActive;
  SteamUtils_GetSecondsSinceComputerActive := Stub_SteamUtils_GetSecondsSinceComputerActive;
  SteamUtils_GetConnectedUniverse := Stub_SteamUtils_GetConnectedUniverse;
  SteamUtils_GetServerRealTime := Stub_SteamUtils_GetServerRealTime;
  SteamUtils_GetIPCountry := Stub_SteamUtils_GetIPCountry;
  SteamUtils_GetImageSize := Stub_SteamUtils_GetImageSize;
  SteamUtils_GetImageRGBA := Stub_SteamUtils_GetImageRGBA;
  SteamUtils_GetCurrentBatteryPower := Stub_SteamUtils_GetCurrentBatteryPower;
  SteamUtils_GetAppID := Stub_SteamUtils_GetAppID;
  SteamUtils_SetOverlayNotificationPosition := Stub_SteamUtils_SetOverlayNotificationPosition;
  SteamUtils_IsAPICallCompleted := Stub_SteamUtils_IsAPICallCompleted;
  SteamUtils_GetAPICallFailureReason := Stub_SteamUtils_GetAPICallFailureReason;
  SteamUtils_GetAPICallResult := Stub_SteamUtils_GetAPICallResult;
  SteamUtils_GetIPCCallCount := Stub_SteamUtils_GetIPCCallCount;
  SteamUtils_SetWarningMessageHook := Stub_SteamUtils_SetWarningMessageHook;
  SteamUtils_IsOverlayEnabled := Stub_SteamUtils_IsOverlayEnabled;
  SteamUtils_OverlayNeedsPresent := Stub_SteamUtils_OverlayNeedsPresent;
  SteamUtils_ShowGamepadTextInput := Stub_SteamUtils_ShowGamepadTextInput;
  SteamUtils_GetEnteredGamepadTextLength := Stub_SteamUtils_GetEnteredGamepadTextLength;
  SteamUtils_GetEnteredGamepadTextInput := Stub_SteamUtils_GetEnteredGamepadTextInput;
  SteamUtils_GetSteamUILanguage := Stub_SteamUtils_GetSteamUILanguage;
  SteamUtils_IsSteamRunningInVR := Stub_SteamUtils_IsSteamRunningInVR;

  SteamUser_GetSteamUser := Stub_SteamUser_GetSteamUser;
  SteamUser_IsLoggedOn := Stub_SteamUser_IsLoggedOn;
  SteamUser_GetSteamID := Stub_SteamUser_GetSteamID;
  SteamUser_InitiateGameConnection := Stub_SteamUser_InitiateGameConnection;
  SteamUser_TerminateGameConnection := Stub_SteamUser_TerminateGameConnection;
  SteamUser_TrackAppUsageEvent := Stub_SteamUser_TrackAppUsageEvent;
  SteamUser_GetUserDataFolder := Stub_SteamUser_GetUserDataFolder;
  SteamUser_StartVoiceRecording := Stub_SteamUser_StartVoiceRecording;
  SteamUser_StopVoiceRecording := Stub_SteamUser_StopVoiceRecording;
  SteamUser_GetAvailableVoice := Stub_SteamUser_GetAvailableVoice;
  SteamUser_GetVoice := Stub_SteamUser_GetVoice;
  SteamUser_DecompressVoice := Stub_SteamUser_DecompressVoice;
  SteamUser_GetVoiceOptimalSampleRate := Stub_SteamUser_GetVoiceOptimalSampleRate;
  SteamUser_GetAuthSessionTicket := Stub_SteamUser_GetAuthSessionTicket;
  SteamUser_BeginAuthSession := Stub_SteamUser_BeginAuthSession;
  SteamUser_EndAuthSession := Stub_SteamUser_EndAuthSession;
  SteamUser_CancelAuthTicket := Stub_SteamUser_CancelAuthTicket;
  SteamUser_UserHasLicenseForApp := Stub_SteamUser_UserHasLicenseForApp;
  SteamUser_IsBehindNAT := Stub_SteamUser_IsBehindNAT;
  SteamUser_AdvertiseGame := Stub_SteamUser_AdvertiseGame;
  SteamUser_RequestEncryptedAppTicket := Stub_SteamUser_RequestEncryptedAppTicket;
  SteamUser_GetEncryptedAppTicket := Stub_SteamUser_GetEncryptedAppTicket;
  SteamUser_GetGameBadgeLevel := Stub_SteamUser_GetGameBadgeLevel;
  SteamUser_GetPlayerSteamLevel := Stub_SteamUser_GetPlayerSteamLevel;

  SteamApps_IsSubscribed := Stub_SteamApps_IsSubscribed;
  SteamApps_IsLowViolence := Stub_SteamApps_IsLowViolence;
  SteamApps_IsCybercafe := Stub_SteamApps_IsCybercafe;
  SteamApps_IsVACBanned := Stub_SteamApps_IsVACBanned;
  SteamApps_GetCurrentGameLanguage := Stub_SteamApps_GetCurrentGameLanguage;
  SteamApps_GetAvailableGameLanguages := Stub_SteamApps_GetAvailableGameLanguages;
  SteamApps_IsSubscribedApp := Stub_SteamApps_IsSubscribedApp;
  SteamApps_IsDlcInstalled := Stub_SteamApps_IsDlcInstalled;
  SteamApps_GetEarliestPurchaseUnixTime := Stub_SteamApps_GetEarliestPurchaseUnixTime;
  SteamApps_IsSubscribedFromFreeWeekend := Stub_SteamApps_IsSubscribedFromFreeWeekend;
  SteamApps_GetDLCCount := Stub_SteamApps_GetDLCCount;
  SteamApps_GetDLCDataByIndex := Stub_SteamApps_GetDLCDataByIndex;
  SteamApps_InstallDLC := Stub_SteamApps_InstallDLC;
  SteamApps_UninstallDLC := Stub_SteamApps_UninstallDLC;
  SteamApps_RequestAppProofOfPurchaseKey := Stub_SteamApps_RequestAppProofOfPurchaseKey;
  SteamApps_GetCurrentBetaName := Stub_SteamApps_GetCurrentBetaName;
  SteamApps_MarkContentCorrupt := Stub_SteamApps_MarkContentCorrupt;
  SteamApps_GetInstalledDepots := Stub_SteamApps_GetInstalledDepots;
  SteamApps_GetAppInstallDir := Stub_SteamApps_GetAppInstallDir;
  SteamApps_IsAppInstalled := Stub_SteamApps_IsAppInstalled;
  SteamApps_GetAppOwner := Stub_SteamApps_GetAppOwner;
  SteamApps_GetLaunchQueryParam := Stub_SteamApps_GetLaunchQueryParam;

  SteamAppList_GetNumInstalledApps := Stub_SteamAppList_GetNumInstalledApps;
  SteamAppList_GetInstalledApps := Stub_SteamAppList_GetInstalledApps;
  SteamAppList_GetAppName := Stub_SteamAppList_GetAppName;
  SteamAppList_GetAppInstallDir := Stub_SteamAppList_GetAppInstallDir;
  SteamAppList_GetAppBuildId := Stub_SteamAppList_GetAppBuildId;

  SteamFriends_GetPersonaName := Stub_SteamFriends_GetPersonaName;
  SteamFriends_SetPersonaName := Stub_SteamFriends_SetPersonaName;
  SteamFriends_GetPersonaState := Stub_SteamFriends_GetPersonaState;
  SteamFriends_GetFriendCount := Stub_SteamFriends_GetFriendCount;
  SteamFriends_GetFriendByIndex := Stub_SteamFriends_GetFriendByIndex;
  SteamFriends_GetFriendRelationship := Stub_SteamFriends_GetFriendRelationship;
  SteamFriends_GetFriendPersonaState := Stub_SteamFriends_GetFriendPersonaState;
  SteamFriends_GetFriendPersonaName := Stub_SteamFriends_GetFriendPersonaName;
  SteamFriends_GetFriendGamePlayed := Stub_SteamFriends_GetFriendGamePlayed;
  SteamFriends_GetFriendPersonaNameHistory := Stub_SteamFriends_GetFriendPersonaNameHistory;
  SteamFriends_GetPlayerNickname := Stub_SteamFriends_GetPlayerNickname;
  SteamFriends_HasFriend := Stub_SteamFriends_HasFriend;

  SteamMatchmaking_RequestLobbyList := @Stub_SteamMatchmaking_RequestLobbyList;
  SteamMatchmaking_CreateLobby := Stub_SteamMatchmaking_CreateLobby;
  SteamMatchmaking_JoinLobby := @Stub_SteamMatchmaking_JoinLobby;
  SteamMatchmaking_LeaveLobby := @Stub_SteamMatchmaking_LeaveLobby;
  SteamMatchmaking_InviteUserToLobby := @Stub_SteamMatchmaking_InviteUserToLobby;
  SteamMatchmaking_GetNumLobbyMembers := @Stub_SteamMatchmaking_GetNumLobbyMembers;
  SteamMatchmaking_GetLobbyMemberByIndex := @Stub_SteamMatchmaking_GetLobbyMemberByIndex;
  SteamMatchmaking_GetLobbyByIndex := @Stub_SteamMatchmaking_GetLobbyByIndex;
  SteamMatchmaking_GetLobbyData := @Stub_SteamMatchmaking_GetLobbyData;
  SteamMatchmaking_SetLobbyData := @Stub_SteamMatchmaking_SetLobbyData;
  SteamMatchmaking_GetLobbyOwner := @Stub_SteamMatchmaking_GetLobbyOwner;
  SteamMatchmaking_SetLobbyJoinable := @Stub_SteamMatchmaking_SetLobbyJoinable;
  SteamMatchmaking_SetLobbyMemberLimit := @Stub_SteamMatchmaking_SetLobbyMemberLimit;
  SteamMatchmaking_GetLobbyMemberLimit := @Stub_SteamMatchmaking_GetLobbyMemberLimit;

  SteamNetworking_SendP2PPacket := @Stub_SteamNetworking_SendP2PPacket;
  SteamNetworking_IsP2PPacketAvailable := @Stub_SteamNetworking_IsP2PPacketAvailable;
  SteamNetworking_ReadP2PPacket := @Stub_SteamNetworking_ReadP2PPacket;
  SteamNetworking_AcceptP2PSessionWithUser := @Stub_SteamNetworking_AcceptP2PSessionWithUser;
  SteamNetworking_CloseP2PSessionWithUser := @Stub_SteamNetworking_CloseP2PSessionWithUser;

  SteamUserStats_RequestCurrentStats := Stub_SteamUserStats_RequestCurrentStats;
  SteamUserStats_GetStatInt32 := Stub_SteamUserStats_GetStatInt32;
  SteamUserStats_GetStatFloat := Stub_SteamUserStats_GetStatFloat;
  SteamUserStats_SetStatInt32 := Stub_SteamUserStats_SetStatInt32;
  SteamUserStats_SetStatFloat := Stub_SteamUserStats_SetStatFloat;
  SteamUserStats_UpdateAvgRateStat := Stub_SteamUserStats_UpdateAvgRateStat;
  SteamUserStats_GetAchievement := Stub_SteamUserStats_GetAchievement;
  SteamUserStats_SetAchievement := Stub_SteamUserStats_SetAchievement;
  SteamUserStats_ClearAchievement := Stub_SteamUserStats_ClearAchievement;
  SteamUserStats_GetAchievementAndUnlockTime := Stub_SteamUserStats_GetAchievementAndUnlockTime;
  SteamUserStats_StoreStats := Stub_SteamUserStats_StoreStats;
  SteamUserStats_GetAchievementIcon := Stub_SteamUserStats_GetAchievementIcon;
  SteamUserStats_GetAchievementDisplayAttribute := Stub_SteamUserStats_GetAchievementDisplayAttribute;
  SteamUserStats_IndicateAchievementProgress := Stub_SteamUserStats_IndicateAchievementProgress;
  SteamUserStats_GetNumAchievements := Stub_SteamUserStats_GetNumAchievements;
  SteamUserStats_GetAchievementName := Stub_SteamUserStats_GetAchievementName;
  SteamUserStats_RequestUserStats := Stub_SteamUserStats_RequestUserStats;
  SteamUserStats_GetUserStatInt32 := Stub_SteamUserStats_GetUserStatInt32;
  SteamUserStats_GetUserStatFloat := Stub_SteamUserStats_GetUserStatFloat;
  SteamUserStats_GetUserAchievement := Stub_SteamUserStats_GetUserAchievement;
  SteamUserStats_GetUserAchievementAndUnlockTime := Stub_SteamUserStats_GetUserAchievementAndUnlockTime;
  SteamUserStats_ResetAllStats := Stub_SteamUserStats_ResetAllStats;
  SteamUserStats_FindOrCreateLeaderboard := Stub_SteamUserStats_FindOrCreateLeaderboard;
  SteamUserStats_FindLeaderboard := Stub_SteamUserStats_FindLeaderboard;
  SteamUserStats_GetLeaderboardName := Stub_SteamUserStats_GetLeaderboardName;
  SteamUserStats_GetLeaderboardEntryCount := Stub_SteamUserStats_GetLeaderboardEntryCount;
  SteamUserStats_GetLeaderboardSortMethod := Stub_SteamUserStats_GetLeaderboardSortMethod;
  SteamUserStats_GetLeaderboardDisplayType := Stub_SteamUserStats_GetLeaderboardDisplayType;
  SteamUserStats_DownloadLeaderboardEntries := Stub_SteamUserStats_DownloadLeaderboardEntries;
  SteamUserStats_DownloadLeaderboardEntriesForUsers := Stub_SteamUserStats_DownloadLeaderboardEntriesForUsers;
  SteamUserStats_GetDownloadedLeaderboardEntry := Stub_SteamUserStats_GetDownloadedLeaderboardEntry;
  SteamUserStats_UploadLeaderboardScore := Stub_SteamUserStats_UploadLeaderboardScore;
  SteamUserStats_AttachLeaderboardUGC := Stub_SteamUserStats_AttachLeaderboardUGC;
  SteamUserStats_GetNumberOfCurrentPlayers := Stub_SteamUserStats_GetNumberOfCurrentPlayers;
  SteamUserStats_RequestGlobalAchievementPercentages := Stub_SteamUserStats_RequestGlobalAchievementPercentages;
  SteamUserStats_GetMostAchievedAchievementInfo := Stub_SteamUserStats_GetMostAchievedAchievementInfo;
  SteamUserStats_GetAchievementAchievedPercent := Stub_SteamUserStats_GetAchievementAchievedPercent;
  SteamUserStats_RequestGlobalStats := Stub_SteamUserStats_RequestGlobalStats;
  SteamUserStats_GetGlobalStatInt64 := Stub_SteamUserStats_GetGlobalStatInt64;
  SteamUserStats_GetGlobalStatDouble := Stub_SteamUserStats_GetGlobalStatDouble;
  SteamUserStats_GetGlobalStatHistoryInt64 := Stub_SteamUserStats_GetGlobalStatHistoryInt64;
  SteamUserStats_GetGlobalStatHistoryDouble := Stub_SteamUserStats_GetGlobalStatHistoryDouble;

  SteamUGC_RequestUGCDetails := Stub_SteamUGC_RequestUGCDetails;
  SteamUGC_CreateItem := Stub_SteamUGC_CreateItem;
  SteamUGC_StartItemUpdate := Stub_SteamUGC_StartItemUpdate;
  SteamUGC_SetItemTitle := Stub_SteamUGC_SetItemTitle;
  SteamUGC_SetItemDescription := Stub_SteamUGC_SetItemDescription;
  SteamUGC_SetItemVisibility := Stub_SteamUGC_SetItemVisibility;
  SteamUGC_SetItemTags := Stub_SteamUGC_SetItemTags;
  SteamUGC_SetItemContent := Stub_SteamUGC_SetItemContent;
  SteamUGC_SetItemPreview := Stub_SteamUGC_SetItemPreview;
  SteamUGC_SubmitItemUpdate := Stub_SteamUGC_SubmitItemUpdate;
  SteamUGC_GetItemUpdateProgress := Stub_SteamUGC_GetItemUpdateProgress;
  SteamUGC_SubscribeItem := Stub_SteamUGC_SubscribeItem;
  SteamUGC_UnsubscribeItem := Stub_SteamUGC_UnsubscribeItem;
  SteamUGC_GetNumSubscribedItems := Stub_SteamUGC_GetNumSubscribedItems;
  SteamUGC_GetSubscribedItems := Stub_SteamUGC_GetSubscribedItems;
  SteamUGC_GetItemState := Stub_SteamUGC_GetItemState;
  SteamUGC_GetItemInstallInfo := Stub_SteamUGC_GetItemInstallInfo;
end;

function TrySafeLoadSteamWrap64(const Candidate: AnsiString): THandle;
var
  WinErr: DWORD;
  ModHandle: THandle;
begin
  Result := 0;
  if Candidate = '' then Exit;
  ModHandle := SafeLoadNativeLibrary(Candidate, WinErr);
  if ModHandle = 0 then Exit;
  if GetProcAddress(ModHandle, 'System_InitWrapper') = nil then
  begin
    FreeLibrary(ModHandle);
    Exit;
  end;
  Result := ModHandle;
end;
{$ENDIF}
{$ENDIF}
{$ENDIF}

{ @routine $6ED1E0 GetSteamWrapAddress }
function GetSteamWrapAddress(Name: PChar): Pointer;
begin
  {$IFNDEF LINUX}
  {$IFDEF CPUX86_64}
  {$IFDEF FPC}
  if SteamWrapHandle = 0 then
  begin
    Result := nil;
    Exit;
  end;
  {$ENDIF}
  {$ENDIF}
  {$ENDIF}
  Result := GetProcAddress(SteamWrapHandle, Name);
end;
{ @end $6ED1E0 }

{ @routine $6ED1F0 InitSteamWrap }
function InitSteamWrap(FileName: AnsiString): Boolean;
{$IFNDEF LINUX}
{$IFDEF CPUX86_64}
{$IFDEF FPC}
var
  Status64: TSteamStubStatus;
{$ENDIF}
{$ENDIF}
{$ENDIF}
begin
  try
    Result := False;
    FreeSteamWrap;
    if Length(FileName) = 0 then
      FileName := DefaultSteamLibrary;
    {$IFNDEF LINUX}
    {$IFDEF CPUX86_64}
    {$IFDEF FPC}
    { 1. Check PE architecture safely before loading requested wrapper DLL }
    SteamWrapHandle := TrySafeLoadSteamWrap64(FileName);
    if SteamWrapHandle <> 0 then
    begin
      SteamWrapOwnsHandle := True;
      SteamWrapUsingStub64 := False;
      WrapLib := FileName;
    end
    else
    begin
      { 2. Try dedicated native 64-bit wrapper (steamwrap64.dll) }
      if LowerCase(ExtractFileName(FileName)) <> DEFAULT_STEAM_WRAP64_DLL then
      begin
        SteamWrapHandle := TrySafeLoadSteamWrap64(DEFAULT_STEAM_WRAP64_DLL);
        if SteamWrapHandle <> 0 then
        begin
          SteamWrapOwnsHandle := True;
          SteamWrapUsingStub64 := False;
          WrapLib := DEFAULT_STEAM_WRAP64_DLL;
        end;
      end;

      { 3. Fall back via XSteamStub64 (steam_api64.dll -> clean offline DRM-free stubs) }
      if SteamWrapHandle = 0 then
      begin
        if not Steam64Init(FileName) then
        begin
          FreeSteamWrap;
          Exit;
        end;
        Status64 := Steam64GetStatus;
        SteamWrapHandle := Steam64GetModuleHandle;
        SteamWrapOwnsHandle := False;
        SteamWrapUsingStub64 := True;
        if Status64.LoadedDllPath <> '' then
          WrapLib := Status64.LoadedDllPath
        else
          WrapLib := FileName;
        BindSteamWrapStubs;
        Result := True;
        Exit;
      end;
    end;
    {$ELSE}
    SteamWrapHandle := LoadLibrary(PChar(FileName));
    if SteamWrapHandle = 0 then
    begin
      FreeSteamWrap;
      Exit;
    end;
    WrapLib := FileName;
    {$ENDIF}
    {$ELSE}
    SteamWrapHandle := LoadLibrary(PChar(FileName));
    if SteamWrapHandle = 0 then
    begin
      FreeSteamWrap;
      Exit;
    end;
    WrapLib := FileName;
    {$ENDIF}
    {$ELSE}
    SteamWrapHandle := LoadLibrary(PChar(FileName));
    if SteamWrapHandle = 0 then
    begin
      FreeSteamWrap;
      Exit;
    end;
    WrapLib := FileName;
    {$ENDIF}
    @System_InitWrapper := GetSteamWrapAddress('System_InitWrapper');
    @System_ShutdownWrapper := GetSteamWrapAddress('System_ShutdownWrapper');
    System_IsSteamRunning := GetSteamWrapAddress('System_IsSteamRunning');
    @System_RestartAppIfNecessary := GetSteamWrapAddress('System_RestartAppIfNecessary');
    @System_WriteMiniDump := GetSteamWrapAddress('System_WriteMiniDump');
    @System_SetMiniDumpComment := GetSteamWrapAddress('System_SetMiniDumpComment');
    @System_RunCallbacks := GetSteamWrapAddress('System_RunCallbacks');
    @System_RegisterCallbacks := GetSteamWrapAddress('System_RegisterCallbacks');
    SteamMusic_IsEnabled := GetSteamWrapAddress('SteamMusic_IsEnabled');
    SteamMusic_IsPlaying := GetSteamWrapAddress('SteamMusic_IsPlaying');
    @SteamMusic_GetPlaybackStatus := GetSteamWrapAddress('SteamMusic_GetPlaybackStatus');
    SteamMusic_Play := GetSteamWrapAddress('SteamMusic_Play');
    SteamMusic_Pause := GetSteamWrapAddress('SteamMusic_Pause');
    SteamMusic_PlayPrevious := GetSteamWrapAddress('SteamMusic_PlayPrevious');
    SteamMusic_PlayNext := GetSteamWrapAddress('SteamMusic_PlayNext');
    SteamMusic_SetVolume := GetSteamWrapAddress('SteamMusic_SetVolume');
    SteamMusic_GetVolume := GetSteamWrapAddress('SteamMusic_GetVolume');
    SteamMusicRemote_RegisterSteamMusicRemote := GetSteamWrapAddress('SteamMusicRemote_RegisterSteamMusicRemote');
    SteamMusicRemote_DeregisterSteamMusicRemote := GetSteamWrapAddress('SteamMusicRemote_DeregisterSteamMusicRemote');
    SteamMusicRemote_IsCurrentMusicRemote := GetSteamWrapAddress('SteamMusicRemote_IsCurrentMusicRemote');
    SteamMusicRemote_ActivationSuccess := GetSteamWrapAddress('SteamMusicRemote_ActivationSuccess');
    SteamMusicRemote_SetDisplayName := GetSteamWrapAddress('SteamMusicRemote_SetDisplayName');
    SteamMusicRemote_SetPNGIcon_64x64 := GetSteamWrapAddress('SteamMusicRemote_SetPNGIcon_64x64');
    SteamMusicRemote_EnablePlayPrevious := GetSteamWrapAddress('SteamMusicRemote_EnablePlayPrevious');
    SteamMusicRemote_EnablePlayNext := GetSteamWrapAddress('SteamMusicRemote_EnablePlayNext');
    SteamMusicRemote_EnableShuffled := GetSteamWrapAddress('SteamMusicRemote_EnableShuffled');
    SteamMusicRemote_EnableLooped := GetSteamWrapAddress('SteamMusicRemote_EnableLooped');
    SteamMusicRemote_EnableQueue := GetSteamWrapAddress('SteamMusicRemote_EnableQueue');
    SteamMusicRemote_EnablePlaylists := GetSteamWrapAddress('SteamMusicRemote_EnablePlaylists');
    SteamMusicRemote_UpdatePlaybackStatus := GetSteamWrapAddress('SteamMusicRemote_UpdatePlaybackStatus');
    SteamMusicRemote_UpdateShuffled := GetSteamWrapAddress('SteamMusicRemote_UpdateShuffled');
    SteamMusicRemote_UpdateLooped := GetSteamWrapAddress('SteamMusicRemote_UpdateLooped');
    SteamMusicRemote_UpdateVolume := GetSteamWrapAddress('SteamMusicRemote_UpdateVolume');
    SteamMusicRemote_CurrentEntryWillChange := GetSteamWrapAddress('SteamMusicRemote_CurrentEntryWillChange');
    SteamMusicRemote_CurrentEntryIsAvailable := GetSteamWrapAddress('SteamMusicRemote_CurrentEntryIsAvailable');
    SteamMusicRemote_UpdateCurrentEntryText := GetSteamWrapAddress('SteamMusicRemote_UpdateCurrentEntryText');
    SteamMusicRemote_UpdateCurrentEntryElapsedSeconds := GetSteamWrapAddress('SteamMusicRemote_UpdateCurrentEntryElapsedSeconds');
    SteamMusicRemote_UpdateCurrentEntryCoverArt := GetSteamWrapAddress('SteamMusicRemote_UpdateCurrentEntryCoverArt');
    SteamMusicRemote_CurrentEntryDidChange := GetSteamWrapAddress('SteamMusicRemote_CurrentEntryDidChange');
    SteamMusicRemote_QueueWillChange := GetSteamWrapAddress('SteamMusicRemote_QueueWillChange');
    SteamMusicRemote_ResetQueueEntries := GetSteamWrapAddress('SteamMusicRemote_ResetQueueEntries');
    SteamMusicRemote_SetQueueEntry := GetSteamWrapAddress('SteamMusicRemote_SetQueueEntry');
    SteamMusicRemote_SetCurrentQueueEntry := GetSteamWrapAddress('SteamMusicRemote_SetCurrentQueueEntry');
    SteamMusicRemote_QueueDidChange := GetSteamWrapAddress('SteamMusicRemote_QueueDidChange');
    SteamMusicRemote_PlaylistWillChange := GetSteamWrapAddress('SteamMusicRemote_PlaylistWillChange');
    SteamMusicRemote_ResetPlaylistEntries := GetSteamWrapAddress('SteamMusicRemote_ResetPlaylistEntries');
    SteamMusicRemote_SetPlaylistEntry := GetSteamWrapAddress('SteamMusicRemote_SetPlaylistEntry');
    SteamMusicRemote_SetCurrentPlaylistEntry := GetSteamWrapAddress('SteamMusicRemote_SetCurrentPlaylistEntry');
    SteamMusicRemote_PlaylistDidChange := GetSteamWrapAddress('SteamMusicRemote_PlaylistDidChange');
    @SteamUtils_GetSecondsSinceAppActive := GetSteamWrapAddress('SteamUtils_GetSecondsSinceAppActive');
    @SteamUtils_GetSecondsSinceComputerActive := GetSteamWrapAddress('SteamUtils_GetSecondsSinceComputerActive');
    @SteamUtils_GetConnectedUniverse := GetSteamWrapAddress('SteamUtils_GetConnectedUniverse');
    @SteamUtils_GetServerRealTime := GetSteamWrapAddress('SteamUtils_GetServerRealTime');
    @SteamUtils_GetIPCountry := GetSteamWrapAddress('SteamUtils_GetIPCountry');
    @SteamUtils_GetImageSize := GetSteamWrapAddress('SteamUtils_GetImageSize');
    @SteamUtils_GetImageRGBA := GetSteamWrapAddress('SteamUtils_GetImageRGBA');
    SteamUtils_GetCSERIPPort := GetSteamWrapAddress('SteamUtils_GetCSERIPPort');
    @SteamUtils_GetCurrentBatteryPower := GetSteamWrapAddress('SteamUtils_GetCurrentBatteryPower');
    @SteamUtils_GetAppID := GetSteamWrapAddress('SteamUtils_GetAppID');
    @SteamUtils_SetOverlayNotificationPosition := GetSteamWrapAddress('SteamUtils_SetOverlayNotificationPosition');
    @SteamUtils_IsAPICallCompleted := GetSteamWrapAddress('SteamUtils_IsAPICallCompleted');
    @SteamUtils_GetAPICallFailureReason := GetSteamWrapAddress('SteamUtils_GetAPICallFailureReason');
    @SteamUtils_GetAPICallResult := GetSteamWrapAddress('SteamUtils_GetAPICallResult');
    @SteamUtils_GetIPCCallCount := GetSteamWrapAddress('SteamUtils_GetIPCCallCount');
    @SteamUtils_SetWarningMessageHook := GetSteamWrapAddress('SteamUtils_SetWarningMessageHook');
    @SteamUtils_IsOverlayEnabled := GetSteamWrapAddress('SteamUtils_IsOverlayEnabled');
    @SteamUtils_OverlayNeedsPresent := GetSteamWrapAddress('SteamUtils_OverlayNeedsPresent');
    @SteamUtils_ShowGamepadTextInput := GetSteamWrapAddress('SteamUtils_ShowGamepadTextInput');
    @SteamUtils_GetEnteredGamepadTextLength := GetSteamWrapAddress('SteamUtils_GetEnteredGamepadTextLength');
    @SteamUtils_GetEnteredGamepadTextInput := GetSteamWrapAddress('SteamUtils_GetEnteredGamepadTextInput');
    @SteamUtils_GetSteamUILanguage := GetSteamWrapAddress('SteamUtils_GetSteamUILanguage');
    @SteamUtils_IsSteamRunningInVR := GetSteamWrapAddress('SteamUtils_IsSteamRunningInVR');
    @SteamUser_GetSteamUser := GetSteamWrapAddress('SteamUser_GetSteamUser');
    @SteamUser_IsLoggedOn := GetSteamWrapAddress('SteamUser_IsLoggedOn');
    @SteamUser_GetSteamID := GetSteamWrapAddress('SteamUser_GetSteamID');
    @SteamUser_InitiateGameConnection := GetSteamWrapAddress('SteamUser_InitiateGameConnection');
    @SteamUser_TerminateGameConnection := GetSteamWrapAddress('SteamUser_TerminateGameConnection');
    @SteamUser_TrackAppUsageEvent := GetSteamWrapAddress('SteamUser_TrackAppUsageEvent');
    @SteamUser_GetUserDataFolder := GetSteamWrapAddress('SteamUser_GetUserDataFolder');
    @SteamUser_StartVoiceRecording := GetSteamWrapAddress('SteamUser_StartVoiceRecording');
    @SteamUser_StopVoiceRecording := GetSteamWrapAddress('SteamUser_StopVoiceRecording');
    @SteamUser_GetAvailableVoice := GetSteamWrapAddress('SteamUser_GetAvailableVoice');
    @SteamUser_GetVoice := GetSteamWrapAddress('SteamUser_GetVoice');
    @SteamUser_DecompressVoice := GetSteamWrapAddress('SteamUser_DecompressVoice');
    @SteamUser_GetVoiceOptimalSampleRate := GetSteamWrapAddress('SteamUser_GetVoiceOptimalSampleRate');
    @SteamUser_GetAuthSessionTicket := GetSteamWrapAddress('SteamUser_GetAuthSessionTicket');
    @SteamUser_BeginAuthSession := GetSteamWrapAddress('SteamUser_BeginAuthSession');
    @SteamUser_EndAuthSession := GetSteamWrapAddress('SteamUser_EndAuthSession');
    @SteamUser_CancelAuthTicket := GetSteamWrapAddress('SteamUser_CancelAuthTicket');
    @SteamUser_UserHasLicenseForApp := GetSteamWrapAddress('SteamUser_UserHasLicenseForApp');
    @SteamUser_IsBehindNAT := GetSteamWrapAddress('SteamUser_IsBehindNAT');
    @SteamUser_AdvertiseGame := GetSteamWrapAddress('SteamUser_AdvertiseGame');
    @SteamUser_RequestEncryptedAppTicket := GetSteamWrapAddress('SteamUser_RequestEncryptedAppTicket');
    @SteamUser_GetEncryptedAppTicket := GetSteamWrapAddress('SteamUser_GetEncryptedAppTicket');
    @SteamUser_GetGameBadgeLevel := GetSteamWrapAddress('SteamUser_GetGameBadgeLevel');
    @SteamUser_GetPlayerSteamLevel := GetSteamWrapAddress('SteamUser_GetPlayerSteamLevel');
    SteamHTMLSurface_Init := GetSteamWrapAddress('SteamHTMLSurface_Init');
    SteamHTMLSurface_Shutdown := GetSteamWrapAddress('SteamHTMLSurface_Shutdown');
    @SteamHTMLSurface_CreateBrowser := GetSteamWrapAddress('SteamHTMLSurface_CreateBrowser');
    SteamHTMLSurface_LoadURL := GetSteamWrapAddress('SteamHTMLSurface_LoadURL');
    SteamHTMLSurface_Resize := GetSteamWrapAddress('SteamHTMLSurface_Resize');
    SteamHTMLSurface_RemoveBrowser := GetSteamWrapAddress('SteamHTMLSurface_RemoveBrowser');
    @SteamHTMLSurface_MouseUp := GetSteamWrapAddress('SteamHTMLSurface_MouseUp');
    @SteamHTMLSurface_MouseDown := GetSteamWrapAddress('SteamHTMLSurface_MouseDown');
    @SteamHTMLSurface_MouseDoubleClick := GetSteamWrapAddress('SteamHTMLSurface_MouseDoubleClick');
    SteamHTMLSurface_MouseMove := GetSteamWrapAddress('SteamHTMLSurface_MouseMove');
    SteamHTMLSurface_MouseWheel := GetSteamWrapAddress('SteamHTMLSurface_MouseWheel');
    @SteamHTMLSurface_KeyDown := GetSteamWrapAddress('SteamHTMLSurface_KeyDown');
    @SteamHTMLSurface_KeyUp := GetSteamWrapAddress('SteamHTMLSurface_KeyUp');
    @SteamHTMLSurface_KeyChar := GetSteamWrapAddress('SteamHTMLSurface_KeyChar');
    SteamHTMLSurface_AllowStartRequest := GetSteamWrapAddress('SteamHTMLSurface_AllowStartRequest');
    SteamHTMLSurface_JSDialogResponse := GetSteamWrapAddress('SteamHTMLSurface_JSDialogResponse');
    SteamHTMLSurface_FileLoadDialogResponse := GetSteamWrapAddress('SteamHTMLSurface_FileLoadDialogResponse');
    SteamHTMLSurface_StopLoad := GetSteamWrapAddress('SteamHTMLSurface_StopLoad');
    SteamHTMLSurface_Reload := GetSteamWrapAddress('SteamHTMLSurface_Reload');
    SteamHTMLSurface_GoBack := GetSteamWrapAddress('SteamHTMLSurface_GoBack');
    SteamHTMLSurface_GoForward := GetSteamWrapAddress('SteamHTMLSurface_GoForward');
    SteamHTMLSurface_AddHeader := GetSteamWrapAddress('SteamHTMLSurface_AddHeader');
    SteamHTMLSurface_ExecuteJavascript := GetSteamWrapAddress('SteamHTMLSurface_ExecuteJavascript');
    SteamHTMLSurface_SetHorizontalScroll := GetSteamWrapAddress('SteamHTMLSurface_SetHorizontalScroll');
    SteamHTMLSurface_SetVerticalScroll := GetSteamWrapAddress('SteamHTMLSurface_SetVerticalScroll');
    SteamHTMLSurface_SetKeyFocus := GetSteamWrapAddress('SteamHTMLSurface_SetKeyFocus');
    SteamHTMLSurface_ViewSource := GetSteamWrapAddress('SteamHTMLSurface_ViewSource');
    SteamHTMLSurface_CopyToClipboard := GetSteamWrapAddress('SteamHTMLSurface_CopyToClipboard');
    SteamHTMLSurface_PasteFromClipboard := GetSteamWrapAddress('SteamHTMLSurface_PasteFromClipboard');
    SteamHTMLSurface_Find := GetSteamWrapAddress('SteamHTMLSurface_Find');
    SteamHTMLSurface_StopFind := GetSteamWrapAddress('SteamHTMLSurface_StopFind');
    SteamHTMLSurface_GetLinkAtPosition := GetSteamWrapAddress('SteamHTMLSurface_GetLinkAtPosition');
    SteamHTMLSurface_SetCookie := GetSteamWrapAddress('SteamHTMLSurface_SetCookie');
    SteamHTMLSurface_SetPageScaleFactor := GetSteamWrapAddress('SteamHTMLSurface_SetPageScaleFactor');
    @SteamUserStats_RequestCurrentStats := GetSteamWrapAddress('SteamUserStats_RequestCurrentStats');
    @SteamUserStats_GetStatInt32 := GetSteamWrapAddress('SteamUserStats_GetStatInt32');
    @SteamUserStats_GetStatFloat := GetSteamWrapAddress('SteamUserStats_GetStatFloat');
    @SteamUserStats_SetStatInt32 := GetSteamWrapAddress('SteamUserStats_SetStatInt32');
    @SteamUserStats_SetStatFloat := GetSteamWrapAddress('SteamUserStats_SetStatFloat');
    @SteamUserStats_UpdateAvgRateStat := GetSteamWrapAddress('SteamUserStats_UpdateAvgRateStat');
    @SteamUserStats_GetAchievement := GetSteamWrapAddress('SteamUserStats_GetAchievement');
    @SteamUserStats_SetAchievement := GetSteamWrapAddress('SteamUserStats_SetAchievement');
    @SteamUserStats_ClearAchievement := GetSteamWrapAddress('SteamUserStats_ClearAchievement');
    @SteamUserStats_GetAchievementAndUnlockTime := GetSteamWrapAddress('SteamUserStats_GetAchievementAndUnlockTime');
    @SteamUserStats_StoreStats := GetSteamWrapAddress('SteamUserStats_StoreStats');
    @SteamUserStats_GetAchievementIcon := GetSteamWrapAddress('SteamUserStats_GetAchievementIcon');
    @SteamUserStats_GetAchievementDisplayAttribute := GetSteamWrapAddress('SteamUserStats_GetAchievementDisplayAttribute');
    @SteamUserStats_IndicateAchievementProgress := GetSteamWrapAddress('SteamUserStats_IndicateAchievementProgress');
    @SteamUserStats_GetNumAchievements := GetSteamWrapAddress('SteamUserStats_GetNumAchievements');
    @SteamUserStats_GetAchievementName := GetSteamWrapAddress('SteamUserStats_GetAchievementName');
    @SteamUserStats_RequestUserStats := GetSteamWrapAddress('SteamUserStats_RequestUserStats');
    @SteamUserStats_GetUserStatInt32 := GetSteamWrapAddress('SteamUserStats_GetUserStatInt32');
    @SteamUserStats_GetUserStatFloat := GetSteamWrapAddress('SteamUserStats_GetUserStatFloat');
    @SteamUserStats_GetUserAchievement := GetSteamWrapAddress('SteamUserStats_GetUserAchievement');
    @SteamUserStats_GetUserAchievementAndUnlockTime := GetSteamWrapAddress('SteamUserStats_GetUserAchievementAndUnlockTime');
    @SteamUserStats_ResetAllStats := GetSteamWrapAddress('SteamUserStats_ResetAllStats');
    @SteamUserStats_FindOrCreateLeaderboard := GetSteamWrapAddress('SteamUserStats_FindOrCreateLeaderboard');
    @SteamUserStats_FindLeaderboard := GetSteamWrapAddress('SteamUserStats_FindLeaderboard');
    @SteamUserStats_GetLeaderboardName := GetSteamWrapAddress('SteamUserStats_GetLeaderboardName');
    @SteamUserStats_GetLeaderboardEntryCount := GetSteamWrapAddress('SteamUserStats_GetLeaderboardEntryCount');
    @SteamUserStats_GetLeaderboardSortMethod := GetSteamWrapAddress('SteamUserStats_GetLeaderboardSortMethod');
    @SteamUserStats_GetLeaderboardDisplayType := GetSteamWrapAddress('SteamUserStats_GetLeaderboardDisplayType');
    @SteamUserStats_DownloadLeaderboardEntries := GetSteamWrapAddress('SteamUserStats_DownloadLeaderboardEntries');
    @SteamUserStats_DownloadLeaderboardEntriesForUsers := GetSteamWrapAddress('SteamUserStats_DownloadLeaderboardEntriesForUsers');
    @SteamUserStats_GetDownloadedLeaderboardEntry := GetSteamWrapAddress('SteamUserStats_GetDownloadedLeaderboardEntry');
    @SteamUserStats_UploadLeaderboardScore := GetSteamWrapAddress('SteamUserStats_UploadLeaderboardScore');
    @SteamUserStats_AttachLeaderboardUGC := GetSteamWrapAddress('SteamUserStats_AttachLeaderboardUGC');
    @SteamUserStats_GetNumberOfCurrentPlayers := GetSteamWrapAddress('SteamUserStats_GetNumberOfCurrentPlayers');
    @SteamUserStats_RequestGlobalAchievementPercentages := GetSteamWrapAddress('SteamUserStats_RequestGlobalAchievementPercentages');
    @SteamUserStats_GetMostAchievedAchievementInfo := GetSteamWrapAddress('SteamUserStats_GetMostAchievedAchievementInfo');
    SteamUserStats_GetNextMostAchievedAchievementInfo := GetSteamWrapAddress('SteamUserStats_GetNextMostAchievedAchievementInfo');
    @SteamUserStats_GetAchievementAchievedPercent := GetSteamWrapAddress('SteamUserStats_GetAchievementAchievedPercent');
    @SteamUserStats_RequestGlobalStats := GetSteamWrapAddress('SteamUserStats_RequestGlobalStats');
    @SteamUserStats_GetGlobalStatInt64 := GetSteamWrapAddress('SteamUserStats_GetGlobalStatInt64');
    @SteamUserStats_GetGlobalStatDouble := GetSteamWrapAddress('SteamUserStats_GetGlobalStatDouble');
    @SteamUserStats_GetGlobalStatHistoryInt64 := GetSteamWrapAddress('SteamUserStats_GetGlobalStatHistoryInt64');
    @SteamUserStats_GetGlobalStatHistoryDouble := GetSteamWrapAddress('SteamUserStats_GetGlobalStatHistoryDouble');
    SteamUnifiedMessages_SendMethod := GetSteamWrapAddress('SteamUnifiedMessages_SendMethod');
    SteamUnifiedMessages_GetMethodResponseInfo := GetSteamWrapAddress('SteamUnifiedMessages_GetMethodResponseInfo');
    SteamUnifiedMessages_GetMethodResponseData := GetSteamWrapAddress('SteamUnifiedMessages_GetMethodResponseData');
    SteamUnifiedMessages_ReleaseMethod := GetSteamWrapAddress('SteamUnifiedMessages_ReleaseMethod');
    SteamUnifiedMessages_SendNotification := GetSteamWrapAddress('SteamUnifiedMessages_SendNotification');
    @SteamUGC_CreateQueryUserUGCRequest := GetSteamWrapAddress('SteamUGC_CreateQueryUserUGCRequest');
    @SteamUGC_CreateQueryAllUGCRequest := GetSteamWrapAddress('SteamUGC_CreateQueryAllUGCRequest');
    SteamUGC_SendQueryUGCRequest := GetSteamWrapAddress('SteamUGC_SendQueryUGCRequest');
    SteamUGC_GetQueryUGCResult := GetSteamWrapAddress('SteamUGC_GetQueryUGCResult');
    SteamUGC_ReleaseQueryUGCRequest := GetSteamWrapAddress('SteamUGC_ReleaseQueryUGCRequest');
    SteamUGC_AddRequiredTag := GetSteamWrapAddress('SteamUGC_AddRequiredTag');
    SteamUGC_AddExcludedTag := GetSteamWrapAddress('SteamUGC_AddExcludedTag');
    SteamUGC_SetReturnLongDescription := GetSteamWrapAddress('SteamUGC_SetReturnLongDescription');
    SteamUGC_SetReturnTotalOnly := GetSteamWrapAddress('SteamUGC_SetReturnTotalOnly');
    SteamUGC_SetAllowCachedResponse := GetSteamWrapAddress('SteamUGC_SetAllowCachedResponse');
    SteamUGC_SetCloudFileNameFilter := GetSteamWrapAddress('SteamUGC_SetCloudFileNameFilter');
    SteamUGC_SetMatchAnyTag := GetSteamWrapAddress('SteamUGC_SetMatchAnyTag');
    SteamUGC_SetSearchText := GetSteamWrapAddress('SteamUGC_SetSearchText');
    SteamUGC_SetRankedByTrendDays := GetSteamWrapAddress('SteamUGC_SetRankedByTrendDays');
    @SteamUGC_RequestUGCDetails := GetSteamWrapAddress('SteamUGC_RequestUGCDetails');
    @SteamUGC_CreateItem := GetSteamWrapAddress('SteamUGC_CreateItem');
    @SteamUGC_StartItemUpdate := GetSteamWrapAddress('SteamUGC_StartItemUpdate');
    @SteamUGC_SetItemTitle := GetSteamWrapAddress('SteamUGC_SetItemTitle');
    @SteamUGC_SetItemDescription := GetSteamWrapAddress('SteamUGC_SetItemDescription');
    @SteamUGC_SetItemVisibility := GetSteamWrapAddress('SteamUGC_SetItemVisibility');
    @SteamUGC_SetItemTags := GetSteamWrapAddress('SteamUGC_SetItemTags');
    @SteamUGC_SetItemContent := GetSteamWrapAddress('SteamUGC_SetItemContent');
    @SteamUGC_SetItemPreview := GetSteamWrapAddress('SteamUGC_SetItemPreview');
    @SteamUGC_SubmitItemUpdate := GetSteamWrapAddress('SteamUGC_SubmitItemUpdate');
    @SteamUGC_GetItemUpdateProgress := GetSteamWrapAddress('SteamUGC_GetItemUpdateProgress');
    @SteamUGC_SubscribeItem := GetSteamWrapAddress('SteamUGC_SubscribeItem');
    @SteamUGC_UnsubscribeItem := GetSteamWrapAddress('SteamUGC_UnsubscribeItem');
    @SteamUGC_GetNumSubscribedItems := GetSteamWrapAddress('SteamUGC_GetNumSubscribedItems');
    @SteamUGC_GetSubscribedItems := GetSteamWrapAddress('SteamUGC_GetSubscribedItems');
    @SteamUGC_GetItemState := GetSteamWrapAddress('SteamUGC_GetItemState');
    @SteamUGC_GetItemInstallInfo := GetSteamWrapAddress('SteamUGC_GetItemInstallInfo');
    SteamScreenshots_WriteScreenshot := GetSteamWrapAddress('SteamScreenshots_WriteScreenshot');
    SteamScreenshots_AddScreenshotToLibrary := GetSteamWrapAddress('SteamScreenshots_AddScreenshotToLibrary');
    SteamScreenshots_TriggerScreenshot := GetSteamWrapAddress('SteamScreenshots_TriggerScreenshot');
    SteamScreenshots_HookScreenshots := GetSteamWrapAddress('SteamScreenshots_HookScreenshots');
    SteamScreenshots_SetLocation := GetSteamWrapAddress('SteamScreenshots_SetLocation');
    SteamScreenshots_TagUser := GetSteamWrapAddress('SteamScreenshots_TagUser');
    SteamScreenshots_TagPublishedFile := GetSteamWrapAddress('SteamScreenshots_TagPublishedFile');
    SteamRemoteStorage_FileWrite := GetSteamWrapAddress('SteamRemoteStorage_FileWrite');
    SteamRemoteStorage_FileRead := GetSteamWrapAddress('SteamRemoteStorage_FileRead');
    SteamRemoteStorage_FileForget := GetSteamWrapAddress('SteamRemoteStorage_FileForget');
    SteamRemoteStorage_FileDelete := GetSteamWrapAddress('SteamRemoteStorage_FileDelete');
    SteamRemoteStorage_FileShare := GetSteamWrapAddress('SteamRemoteStorage_FileShare');
    @SteamRemoteStorage_SetSyncPlatforms := GetSteamWrapAddress('SteamRemoteStorage_SetSyncPlatforms');
    SteamRemoteStorage_FileWriteStreamOpen := GetSteamWrapAddress('SteamRemoteStorage_FileWriteStreamOpen');
    SteamRemoteStorage_FileWriteStreamWriteChunk := GetSteamWrapAddress('SteamRemoteStorage_FileWriteStreamWriteChunk');
    SteamRemoteStorage_FileWriteStreamClose := GetSteamWrapAddress('SteamRemoteStorage_FileWriteStreamClose');
    SteamRemoteStorage_FileWriteStreamCancel := GetSteamWrapAddress('SteamRemoteStorage_FileWriteStreamCancel');
    SteamRemoteStorage_FileExists := GetSteamWrapAddress('SteamRemoteStorage_FileExists');
    SteamRemoteStorage_FilePersisted := GetSteamWrapAddress('SteamRemoteStorage_FilePersisted');
    SteamRemoteStorage_GetFileSize := GetSteamWrapAddress('SteamRemoteStorage_GetFileSize');
    SteamRemoteStorage_GetFileTimestamp := GetSteamWrapAddress('SteamRemoteStorage_GetFileTimestamp');
    @SteamRemoteStorage_GetSyncPlatforms := GetSteamWrapAddress('SteamRemoteStorage_GetSyncPlatforms');
    SteamRemoteStorage_GetFileCount := GetSteamWrapAddress('SteamRemoteStorage_GetFileCount');
    SteamRemoteStorage_GetFileNameAndSize := GetSteamWrapAddress('SteamRemoteStorage_GetFileNameAndSize');
    SteamRemoteStorage_GetQuota := GetSteamWrapAddress('SteamRemoteStorage_GetQuota');
    SteamRemoteStorage_IsCloudEnabledForAccount := GetSteamWrapAddress('SteamRemoteStorage_IsCloudEnabledForAccount');
    SteamRemoteStorage_IsCloudEnabledForApp := GetSteamWrapAddress('SteamRemoteStorage_IsCloudEnabledForApp');
    SteamRemoteStorage_SetCloudEnabledForApp := GetSteamWrapAddress('SteamRemoteStorage_SetCloudEnabledForApp');
    SteamRemoteStorage_UGCDownload := GetSteamWrapAddress('SteamRemoteStorage_UGCDownload');
    SteamRemoteStorage_GetUGCDownloadProgress := GetSteamWrapAddress('SteamRemoteStorage_GetUGCDownloadProgress');
    SteamRemoteStorage_GetUGCDetails := GetSteamWrapAddress('SteamRemoteStorage_GetUGCDetails');
    @SteamRemoteStorage_UGCRead := GetSteamWrapAddress('SteamRemoteStorage_UGCRead');
    SteamRemoteStorage_GetCachedUGCCount := GetSteamWrapAddress('SteamRemoteStorage_GetCachedUGCCount');
    SteamRemoteStorage_GetCachedUGCHandle := GetSteamWrapAddress('SteamRemoteStorage_GetCachedUGCHandle');
    @SteamRemoteStorage_PublishWorkshopFile := GetSteamWrapAddress('SteamRemoteStorage_PublishWorkshopFile');
    SteamRemoteStorage_CreatePublishedFileUpdateRequest := GetSteamWrapAddress('SteamRemoteStorage_CreatePublishedFileUpdateRequest');
    SteamRemoteStorage_UpdatePublishedFileFile := GetSteamWrapAddress('SteamRemoteStorage_UpdatePublishedFileFile');
    SteamRemoteStorage_UpdatePublishedFilePreviewFile := GetSteamWrapAddress('SteamRemoteStorage_UpdatePublishedFilePreviewFile');
    SteamRemoteStorage_UpdatePublishedFileTitle := GetSteamWrapAddress('SteamRemoteStorage_UpdatePublishedFileTitle');
    SteamRemoteStorage_UpdatePublishedFileDescription := GetSteamWrapAddress('SteamRemoteStorage_UpdatePublishedFileDescription');
    @SteamRemoteStorage_UpdatePublishedFileVisibility := GetSteamWrapAddress('SteamRemoteStorage_UpdatePublishedFileVisibility');
    SteamRemoteStorage_UpdatePublishedFileTags := GetSteamWrapAddress('SteamRemoteStorage_UpdatePublishedFileTags');
    SteamRemoteStorage_CommitPublishedFileUpdate := GetSteamWrapAddress('SteamRemoteStorage_CommitPublishedFileUpdate');
    SteamRemoteStorage_GetPublishedFileDetails := GetSteamWrapAddress('SteamRemoteStorage_GetPublishedFileDetails');
    SteamRemoteStorage_DeletePublishedFile := GetSteamWrapAddress('SteamRemoteStorage_DeletePublishedFile');
    SteamRemoteStorage_EnumerateUserPublishedFiles := GetSteamWrapAddress('SteamRemoteStorage_EnumerateUserPublishedFiles');
    SteamRemoteStorage_SubscribePublishedFile := GetSteamWrapAddress('SteamRemoteStorage_SubscribePublishedFile');
    SteamRemoteStorage_EnumerateUserSubscribedFiles := GetSteamWrapAddress('SteamRemoteStorage_EnumerateUserSubscribedFiles');
    SteamRemoteStorage_UnsubscribePublishedFile := GetSteamWrapAddress('SteamRemoteStorage_UnsubscribePublishedFile');
    SteamRemoteStorage_UpdatePublishedFileSetChangeDescription := GetSteamWrapAddress('SteamRemoteStorage_UpdatePublishedFileSetChangeDescription');
    SteamRemoteStorage_GetPublishedItemVoteDetails := GetSteamWrapAddress('SteamRemoteStorage_GetPublishedItemVoteDetails');
    SteamRemoteStorage_UpdateUserPublishedItemVote := GetSteamWrapAddress('SteamRemoteStorage_UpdateUserPublishedItemVote');
    SteamRemoteStorage_GetUserPublishedItemVoteDetails := GetSteamWrapAddress('SteamRemoteStorage_GetUserPublishedItemVoteDetails');
    SteamRemoteStorage_EnumerateUserSharedWorkshopFiles := GetSteamWrapAddress('SteamRemoteStorage_EnumerateUserSharedWorkshopFiles');
    @SteamRemoteStorage_PublishVideo := GetSteamWrapAddress('SteamRemoteStorage_PublishVideo');
    @SteamRemoteStorage_SetUserPublishedFileAction := GetSteamWrapAddress('SteamRemoteStorage_SetUserPublishedFileAction');
    @SteamRemoteStorage_EnumeratePublishedFilesByUserAction := GetSteamWrapAddress('SteamRemoteStorage_EnumeratePublishedFilesByUserAction');
    @SteamRemoteStorage_EnumeratePublishedWorkshopFiles := GetSteamWrapAddress('SteamRemoteStorage_EnumeratePublishedWorkshopFiles');
    SteamRemoteStorage_UGCDownloadToLocation := GetSteamWrapAddress('SteamRemoteStorage_UGCDownloadToLocation');
    SteamNetworking_SendP2PPacket := GetSteamWrapAddress('SteamNetworking_SendP2PPacket');
    SteamNetworking_IsP2PPacketAvailable := GetSteamWrapAddress('SteamNetworking_IsP2PPacketAvailable');
    SteamNetworking_ReadP2PPacket := GetSteamWrapAddress('SteamNetworking_ReadP2PPacket');
    SteamNetworking_AcceptP2PSessionWithUser := GetSteamWrapAddress('SteamNetworking_AcceptP2PSessionWithUser');
    SteamNetworking_CloseP2PSessionWithUser := GetSteamWrapAddress('SteamNetworking_CloseP2PSessionWithUser');
    SteamNetworking_CloseP2PChannelWithUser := GetSteamWrapAddress('SteamNetworking_CloseP2PChannelWithUser');
    SteamNetworking_GetP2PSessionState := GetSteamWrapAddress('SteamNetworking_GetP2PSessionState');
    SteamNetworking_AllowP2PPacketRelay := GetSteamWrapAddress('SteamNetworking_AllowP2PPacketRelay');
    SteamNetworking_CreateListenSocket := GetSteamWrapAddress('SteamNetworking_CreateListenSocket');
    SteamNetworking_CreateP2PConnectionSocket := GetSteamWrapAddress('SteamNetworking_CreateP2PConnectionSocket');
    SteamNetworking_CreateConnectionSocket := GetSteamWrapAddress('SteamNetworking_CreateConnectionSocket');
    SteamNetworking_DestroySocket := GetSteamWrapAddress('SteamNetworking_DestroySocket');
    SteamNetworking_DestroyListenSocket := GetSteamWrapAddress('SteamNetworking_DestroyListenSocket');
    SteamNetworking_SendDataOnSocket := GetSteamWrapAddress('SteamNetworking_SendDataOnSocket');
    SteamNetworking_IsDataAvailableOnSocket := GetSteamWrapAddress('SteamNetworking_IsDataAvailableOnSocket');
    SteamNetworking_RetrieveDataFromSocket := GetSteamWrapAddress('SteamNetworking_RetrieveDataFromSocket');
    SteamNetworking_IsDataAvailable := GetSteamWrapAddress('SteamNetworking_IsDataAvailable');
    SteamNetworking_RetrieveData := GetSteamWrapAddress('SteamNetworking_RetrieveData');
    SteamNetworking_GetSocketInfo := GetSteamWrapAddress('SteamNetworking_GetSocketInfo');
    SteamNetworking_GetListenSocketInfo := GetSteamWrapAddress('SteamNetworking_GetListenSocketInfo');
    SteamNetworking_GetSocketConnectionType := GetSteamWrapAddress('SteamNetworking_GetSocketConnectionType');
    SteamNetworking_GetMaxPacketSize := GetSteamWrapAddress('SteamNetworking_GetMaxPacketSize');
    SteamMatchmaking_GetFavoriteGameCount := GetSteamWrapAddress('SteamMatchmaking_GetFavoriteGameCount');
    SteamMatchmaking_GetFavoriteGame := GetSteamWrapAddress('SteamMatchmaking_GetFavoriteGame');
    SteamMatchmaking_AddFavoriteGame := GetSteamWrapAddress('SteamMatchmaking_AddFavoriteGame');
    SteamMatchmaking_RemoveFavoriteGame := GetSteamWrapAddress('SteamMatchmaking_RemoveFavoriteGame');
    SteamMatchmaking_RequestLobbyList := GetSteamWrapAddress('SteamMatchmaking_RequestLobbyList');
    @SteamMatchmaking_AddRequestLobbyListStringFilter := GetSteamWrapAddress('SteamMatchmaking_AddRequestLobbyListStringFilter');
    @SteamMatchmaking_AddRequestLobbyListNumericalFilter := GetSteamWrapAddress('SteamMatchmaking_AddRequestLobbyListNumericalFilter');
    SteamMatchmaking_AddRequestLobbyListNearValueFilter := GetSteamWrapAddress('SteamMatchmaking_AddRequestLobbyListNearValueFilter');
    SteamMatchmaking_AddRequestLobbyListFilterSlotsAvailable := GetSteamWrapAddress('SteamMatchmaking_AddRequestLobbyListFilterSlotsAvailable');
    @SteamMatchmaking_AddRequestLobbyListDistanceFilter := GetSteamWrapAddress('SteamMatchmaking_AddRequestLobbyListDistanceFilter');
    SteamMatchmaking_AddRequestLobbyListResultCountFilter := GetSteamWrapAddress('SteamMatchmaking_AddRequestLobbyListResultCountFilter');
    SteamMatchmaking_AddRequestLobbyListCompatibleMembersFilter := GetSteamWrapAddress('SteamMatchmaking_AddRequestLobbyListCompatibleMembersFilter');
    SteamMatchmaking_GetLobbyByIndex := GetSteamWrapAddress('SteamMatchmaking_GetLobbyByIndex');
    @SteamMatchmaking_CreateLobby := GetSteamWrapAddress('SteamMatchmaking_CreateLobby');
    SteamMatchmaking_JoinLobby := GetSteamWrapAddress('SteamMatchmaking_JoinLobby');
    SteamMatchmaking_LeaveLobby := GetSteamWrapAddress('SteamMatchmaking_LeaveLobby');
    SteamMatchmaking_InviteUserToLobby := GetSteamWrapAddress('SteamMatchmaking_InviteUserToLobby');
    SteamMatchmaking_GetNumLobbyMembers := GetSteamWrapAddress('SteamMatchmaking_GetNumLobbyMembers');
    SteamMatchmaking_GetLobbyMemberByIndex := GetSteamWrapAddress('SteamMatchmaking_GetLobbyMemberByIndex');
    SteamMatchmaking_GetLobbyData := GetSteamWrapAddress('SteamMatchmaking_GetLobbyData');
    SteamMatchmaking_SetLobbyData := GetSteamWrapAddress('SteamMatchmaking_SetLobbyData');
    SteamMatchmaking_GetLobbyDataCount := GetSteamWrapAddress('SteamMatchmaking_GetLobbyDataCount');
    SteamMatchmaking_GetLobbyDataByIndex := GetSteamWrapAddress('SteamMatchmaking_GetLobbyDataByIndex');
    SteamMatchmaking_DeleteLobbyData := GetSteamWrapAddress('SteamMatchmaking_DeleteLobbyData');
    SteamMatchmaking_GetLobbyMemberData := GetSteamWrapAddress('SteamMatchmaking_GetLobbyMemberData');
    SteamMatchmaking_SetLobbyMemberData := GetSteamWrapAddress('SteamMatchmaking_SetLobbyMemberData');
    SteamMatchmaking_SendLobbyChatMsg := GetSteamWrapAddress('SteamMatchmaking_SendLobbyChatMsg');
    @SteamMatchmaking_GetLobbyChatEntry := GetSteamWrapAddress('SteamMatchmaking_GetLobbyChatEntry');
    SteamMatchmaking_RequestLobbyData := GetSteamWrapAddress('SteamMatchmaking_RequestLobbyData');
    SteamMatchmaking_SetLobbyGameServer := GetSteamWrapAddress('SteamMatchmaking_SetLobbyGameServer');
    SteamMatchmaking_GetLobbyGameServer := GetSteamWrapAddress('SteamMatchmaking_GetLobbyGameServer');
    SteamMatchmaking_SetLobbyMemberLimit := GetSteamWrapAddress('SteamMatchmaking_SetLobbyMemberLimit');
    SteamMatchmaking_GetLobbyMemberLimit := GetSteamWrapAddress('SteamMatchmaking_GetLobbyMemberLimit');
    @SteamMatchmaking_SetLobbyType := GetSteamWrapAddress('SteamMatchmaking_SetLobbyType');
    SteamMatchmaking_SetLobbyJoinable := GetSteamWrapAddress('SteamMatchmaking_SetLobbyJoinable');
    SteamMatchmaking_GetLobbyOwner := GetSteamWrapAddress('SteamMatchmaking_GetLobbyOwner');
    SteamMatchmaking_SetLobbyOwner := GetSteamWrapAddress('SteamMatchmaking_SetLobbyOwner');
    SteamMatchmaking_SetLinkedLobby := GetSteamWrapAddress('SteamMatchmaking_SetLinkedLobby');
    @SteamMatchmakingServers_RequestInternetServerList := GetSteamWrapAddress('SteamMatchmakingServers_RequestInternetServerList');
    @SteamMatchmakingServers_RequestLANServerList := GetSteamWrapAddress('SteamMatchmakingServers_RequestLANServerList');
    @SteamMatchmakingServers_RequestFriendsServerList := GetSteamWrapAddress('SteamMatchmakingServers_RequestFriendsServerList');
    @SteamMatchmakingServers_RequestFavoritesServerList := GetSteamWrapAddress('SteamMatchmakingServers_RequestFavoritesServerList');
    @SteamMatchmakingServers_RequestHistoryServerList := GetSteamWrapAddress('SteamMatchmakingServers_RequestHistoryServerList');
    @SteamMatchmakingServers_RequestSpectatorServerList := GetSteamWrapAddress('SteamMatchmakingServers_RequestSpectatorServerList');
    SteamMathmaking_ReleaseRequest := GetSteamWrapAddress('SteamMathmaking_ReleaseRequest');
    SteamMathmaking_GetServerDetails := GetSteamWrapAddress('SteamMathmaking_GetServerDetails');
    SteamMathmaking_SetServerDetails := GetSteamWrapAddress('SteamMathmaking_SetServerDetails');
    SteamMathmaking_CancelQuery := GetSteamWrapAddress('SteamMathmaking_CancelQuery');
    SteamMathmaking_RefreshQuery := GetSteamWrapAddress('SteamMathmaking_RefreshQuery');
    SteamMathmaking_IsRefreshing := GetSteamWrapAddress('SteamMathmaking_IsRefreshing');
    SteamMathmaking_GetServerCount := GetSteamWrapAddress('SteamMathmaking_GetServerCount');
    SteamMathmaking_RefreshServer := GetSteamWrapAddress('SteamMathmaking_RefreshServer');
    SteamMathmaking_GetPingServer := GetSteamWrapAddress('SteamMathmaking_GetPingServer');
    SteamMathmaking_GetPlayerDetails := GetSteamWrapAddress('SteamMathmaking_GetPlayerDetails');
    SteamMathmaking_GetServerRules := GetSteamWrapAddress('SteamMathmaking_GetServerRules');
    SteamMathmaking_CancelServerQuery := GetSteamWrapAddress('SteamMathmaking_CancelServerQuery');
    SteamHTTP_CreateHTTPRequest := GetSteamWrapAddress('SteamHTTP_CreateHTTPRequest');
    SteamHTTP_SetHTTPRequestContextValue := GetSteamWrapAddress('SteamHTTP_SetHTTPRequestContextValue');
    SteamHTTP_SetHTTPRequestNetworkActivityTimeout := GetSteamWrapAddress('SteamHTTP_SetHTTPRequestNetworkActivityTimeout');
    SteamHTTP_SetHTTPRequestHeaderValue := GetSteamWrapAddress('SteamHTTP_SetHTTPRequestHeaderValue');
    SteamHTTP_SetHTTPRequestGetOrPostParameter := GetSteamWrapAddress('SteamHTTP_SetHTTPRequestGetOrPostParameter');
    SteamHTTP_SendHTTPRequest := GetSteamWrapAddress('SteamHTTP_SendHTTPRequest');
    SteamHTTP_SendHTTPRequestAndStreamResponse := GetSteamWrapAddress('SteamHTTP_SendHTTPRequestAndStreamResponse');
    SteamHTTP_DeferHTTPRequest := GetSteamWrapAddress('SteamHTTP_DeferHTTPRequest');
    SteamHTTP_PrioritizeHTTPRequest := GetSteamWrapAddress('SteamHTTP_PrioritizeHTTPRequest');
    SteamHTTP_GetHTTPResponseHeaderSize := GetSteamWrapAddress('SteamHTTP_GetHTTPResponseHeaderSize');
    SteamHTTP_GetHTTPResponseHeaderValue := GetSteamWrapAddress('SteamHTTP_GetHTTPResponseHeaderValue');
    SteamHTTP_GetHTTPResponseBodySize := GetSteamWrapAddress('SteamHTTP_GetHTTPResponseBodySize');
    SteamHTTP_GetHTTPResponseBodyData := GetSteamWrapAddress('SteamHTTP_GetHTTPResponseBodyData');
    SteamHTTP_GetHTTPStreamingResponseBodyData := GetSteamWrapAddress('SteamHTTP_GetHTTPStreamingResponseBodyData');
    SteamHTTP_ReleaseHTTPRequest := GetSteamWrapAddress('SteamHTTP_ReleaseHTTPRequest');
    SteamHTTP_GetHTTPDownloadProgressPct := GetSteamWrapAddress('SteamHTTP_GetHTTPDownloadProgressPct');
    SteamHTTP_SetHTTPRequestRawPostBody := GetSteamWrapAddress('SteamHTTP_SetHTTPRequestRawPostBody');
    @SteamServer_Init := GetSteamWrapAddress('SteamServer_Init');
    SteamServer_SetProduct := GetSteamWrapAddress('SteamServer_SetProduct');
    SteamServer_SetGameDescription := GetSteamWrapAddress('SteamServer_SetGameDescription');
    SteamServer_SetModDir := GetSteamWrapAddress('SteamServer_SetModDir');
    SetDedicatedServer := GetSteamWrapAddress('SetDedicatedServer');
    SteamServer_LogOn := GetSteamWrapAddress('SteamServer_LogOn');
    SteamServer_LogOnAnonymous := GetSteamWrapAddress('SteamServer_LogOnAnonymous');
    SteamServer_LogOff := GetSteamWrapAddress('SteamServer_LogOff');
    SteamServer_IsLoggedOn := GetSteamWrapAddress('SteamServer_IsLoggedOn');
    SteamServer_IsSecure := GetSteamWrapAddress('SteamServer_IsSecure');
    SteamServer_GetSteamID := GetSteamWrapAddress('SteamServer_GetSteamID');
    SteamServer_WasRestartRequested := GetSteamWrapAddress('SteamServer_WasRestartRequested');
    SteamServer_SetMaxPlayerCount := GetSteamWrapAddress('SteamServer_SetMaxPlayerCount');
    SteamServer_SetBotPlayerCount := GetSteamWrapAddress('SteamServer_SetBotPlayerCount');
    SteamServer_SetServerName := GetSteamWrapAddress('SteamServer_SetServerName');
    SteamServer_SetMapName := GetSteamWrapAddress('SteamServer_SetMapName');
    SteamServer_SetPasswordProtected := GetSteamWrapAddress('SteamServer_SetPasswordProtected');
    SteamServer_SetSpectatorPort := GetSteamWrapAddress('SteamServer_SetSpectatorPort');
    SteamServer_SetSpectatorServerName := GetSteamWrapAddress('SteamServer_SetSpectatorServerName');
    SteamServer_ClearAllKeyValues := GetSteamWrapAddress('SteamServer_ClearAllKeyValues');
    SteamServer_SetKeyValue := GetSteamWrapAddress('SteamServer_SetKeyValue');
    SteamServer_SetGameTags := GetSteamWrapAddress('SteamServer_SetGameTags');
    SteamServer_SetGameData := GetSteamWrapAddress('SteamServer_SetGameData');
    SteamServer_SetRegion := GetSteamWrapAddress('SteamServer_SetRegion');
    SteamServer_SendUserConnectAndAuthenticate := GetSteamWrapAddress('SteamServer_SendUserConnectAndAuthenticate');
    SteamServer_CreateUnauthenticatedUserConnection := GetSteamWrapAddress('SteamServer_CreateUnauthenticatedUserConnection');
    SteamServer_SendUserDisconnect := GetSteamWrapAddress('SteamServer_SendUserDisconnect');
    SteamServer_UpdateUserData := GetSteamWrapAddress('SteamServer_UpdateUserData');
    SteamServer_GetAuthSessionTicket := GetSteamWrapAddress('SteamServer_GetAuthSessionTicket');
    @SteamServer_BeginAuthSession := GetSteamWrapAddress('SteamServer_BeginAuthSession');
    SteamServer_EndAuthSession := GetSteamWrapAddress('SteamServer_EndAuthSession');
    SteamServer_CancelAuthTicket := GetSteamWrapAddress('SteamServer_CancelAuthTicket');
    @SteamServer_UserHasLicenseForApp := GetSteamWrapAddress('SteamServer_UserHasLicenseForApp');
    SteamServer_RequestUserGroupStatus := GetSteamWrapAddress('SteamServer_RequestUserGroupStatus');
    SteamServer_GetPublicIP := GetSteamWrapAddress('SteamServer_GetPublicIP');
    SteamServer_HandleIncomingPacket := GetSteamWrapAddress('SteamServer_HandleIncomingPacket');
    SteamServer_GetNextOutgoingPacket := GetSteamWrapAddress('SteamServer_GetNextOutgoingPacket');
    SteamServer_EnableHeartbeats := GetSteamWrapAddress('SteamServer_EnableHeartbeats');
    SteamServer_SetHeartbeatInterval := GetSteamWrapAddress('SteamServer_SetHeartbeatInterval');
    SteamServer_ForceHeartbeat := GetSteamWrapAddress('SteamServer_ForceHeartbeat');
    SteamServer_AssociateWithClan := GetSteamWrapAddress('SteamServer_AssociateWithClan');
    SteamServer_ComputeNewPlayerCompatibility := GetSteamWrapAddress('SteamServer_ComputeNewPlayerCompatibility');
    @SteamFriends_GetPersonaName := GetSteamWrapAddress('SteamFriends_GetPersonaName');
    @SteamFriends_SetPersonaName := GetSteamWrapAddress('SteamFriends_SetPersonaName');
    @SteamFriends_GetPersonaState := GetSteamWrapAddress('SteamFriends_GetPersonaState');
    @SteamFriends_GetFriendCount := GetSteamWrapAddress('SteamFriends_GetFriendCount');
    @SteamFriends_GetFriendByIndex := GetSteamWrapAddress('SteamFriends_GetFriendByIndex');
    @SteamFriends_GetFriendRelationship := GetSteamWrapAddress('SteamFriends_GetFriendRelationship');
    @SteamFriends_GetFriendPersonaState := GetSteamWrapAddress('SteamFriends_GetFriendPersonaState');
    @SteamFriends_GetFriendPersonaName := GetSteamWrapAddress('SteamFriends_GetFriendPersonaName');
    @SteamFriends_GetFriendGamePlayed := GetSteamWrapAddress('SteamFriends_GetFriendGamePlayed');
    @SteamFriends_GetFriendPersonaNameHistory := GetSteamWrapAddress('SteamFriends_GetFriendPersonaNameHistory');
    @SteamFriends_GetPlayerNickname := GetSteamWrapAddress('SteamFriends_GetPlayerNickname');
    @SteamFriends_HasFriend := GetSteamWrapAddress('SteamFriends_HasFriend');
    SteamFriends_GetClanCount := GetSteamWrapAddress('SteamFriends_GetClanCount');
    SteamFriends_GetClanByIndex := GetSteamWrapAddress('SteamFriends_GetClanByIndex');
    SteamFriends_GetClanName := GetSteamWrapAddress('SteamFriends_GetClanName');
    SteamFriends_GetClanTag := GetSteamWrapAddress('SteamFriends_GetClanTag');
    SteamFriends_GetClanActivityCounts := GetSteamWrapAddress('SteamFriends_GetClanActivityCounts');
    SteamFriends_DownloadClanActivityCounts := GetSteamWrapAddress('SteamFriends_DownloadClanActivityCounts');
    SteamFriends_GetFriendCountFromSource := GetSteamWrapAddress('SteamFriends_GetFriendCountFromSource');
    SteamFriends_GetFriendFromSourceByIndex := GetSteamWrapAddress('SteamFriends_GetFriendFromSourceByIndex');
    SteamFriends_IsUserInSource := GetSteamWrapAddress('SteamFriends_IsUserInSource');
    SteamFriends_SetInGameVoiceSpeaking := GetSteamWrapAddress('SteamFriends_SetInGameVoiceSpeaking');
    SteamFriends_ActivateGameOverlay := GetSteamWrapAddress('SteamFriends_ActivateGameOverlay');
    SteamFriends_ActivateGameOverlayToUser := GetSteamWrapAddress('SteamFriends_ActivateGameOverlayToUser');
    SteamFriends_ActivateGameOverlayToWebPage := GetSteamWrapAddress('SteamFriends_ActivateGameOverlayToWebPage');
    SteamFriends_ActivateGameOverlayToStore := GetSteamWrapAddress('SteamFriends_ActivateGameOverlayToStore');
    SteamFriends_SetPlayedWith := GetSteamWrapAddress('SteamFriends_SetPlayedWith');
    SteamFriends_ActivateGameOverlayInviteDialog := GetSteamWrapAddress('SteamFriends_ActivateGameOverlayInviteDialog');
    SteamFriends_GetSmallFriendAvatar := GetSteamWrapAddress('SteamFriends_GetSmallFriendAvatar');
    SteamFriends_GetMediumFriendAvatar := GetSteamWrapAddress('SteamFriends_GetMediumFriendAvatar');
    SteamFriends_GetLargeFriendAvatar := GetSteamWrapAddress('SteamFriends_GetLargeFriendAvatar');
    SteamFriends_RequestUserInformation := GetSteamWrapAddress('SteamFriends_RequestUserInformation');
    SteamFriends_RequestClanOfficerList := GetSteamWrapAddress('SteamFriends_RequestClanOfficerList');
    SteamFriends_GetClanOwner := GetSteamWrapAddress('SteamFriends_GetClanOwner');
    SteamFriends_GetClanOfficerCount := GetSteamWrapAddress('SteamFriends_GetClanOfficerCount');
    SteamFriends_GetClanOfficerByIndex := GetSteamWrapAddress('SteamFriends_GetClanOfficerByIndex');
    SteamFriends_GetUserRestrictions := GetSteamWrapAddress('SteamFriends_GetUserRestrictions');
    SteamFriends_SetRichPresence := GetSteamWrapAddress('SteamFriends_SetRichPresence');
    SteamFriends_ClearRichPresence := GetSteamWrapAddress('SteamFriends_ClearRichPresence');
    SteamFriends_GetFriendRichPresence := GetSteamWrapAddress('SteamFriends_GetFriendRichPresence');
    SteamFriends_GetFriendRichPresenceKeyCount := GetSteamWrapAddress('SteamFriends_GetFriendRichPresenceKeyCount');
    SteamFriends_GetFriendRichPresenceKeyByIndex := GetSteamWrapAddress('SteamFriends_GetFriendRichPresenceKeyByIndex');
    SteamFriends_RequestFriendRichPresence := GetSteamWrapAddress('SteamFriends_RequestFriendRichPresence');
    SteamFriends_InviteUserToGame := GetSteamWrapAddress('SteamFriends_InviteUserToGame');
    SteamFriends_GetCoplayFriendCount := GetSteamWrapAddress('SteamFriends_GetCoplayFriendCount');
    SteamFriends_GetCoplayFriend := GetSteamWrapAddress('SteamFriends_GetCoplayFriend');
    SteamFriends_GetFriendCoplayTime := GetSteamWrapAddress('SteamFriends_GetFriendCoplayTime');
    SteamFriends_GetFriendCoplayGame := GetSteamWrapAddress('SteamFriends_GetFriendCoplayGame');
    SteamFriends_JoinClanChatRoom := GetSteamWrapAddress('SteamFriends_JoinClanChatRoom');
    SteamFriends_LeaveClanChatRoom := GetSteamWrapAddress('SteamFriends_LeaveClanChatRoom');
    SteamFriends_GetClanChatMemberCount := GetSteamWrapAddress('SteamFriends_GetClanChatMemberCount');
    SteamFriends_GetChatMemberByIndex := GetSteamWrapAddress('SteamFriends_GetChatMemberByIndex');
    SteamFriends_SendClanChatMessage := GetSteamWrapAddress('SteamFriends_SendClanChatMessage');
    @SteamFriends_GetClanChatMessage := GetSteamWrapAddress('SteamFriends_GetClanChatMessage');
    SteamFriends_IsClanChatAdmin := GetSteamWrapAddress('SteamFriends_IsClanChatAdmin');
    SteamFriends_IsClanChatWindowOpenInSteam := GetSteamWrapAddress('SteamFriends_IsClanChatWindowOpenInSteam');
    SteamFriends_OpenClanChatWindowInSteam := GetSteamWrapAddress('SteamFriends_OpenClanChatWindowInSteam');
    SteamFriends_CloseClanChatWindowInSteam := GetSteamWrapAddress('SteamFriends_CloseClanChatWindowInSteam');
    SteamFriends_SetListenForFriendsMessages := GetSteamWrapAddress('SteamFriends_SetListenForFriendsMessages');
    SteamFriends_ReplyToFriendMessage := GetSteamWrapAddress('SteamFriends_ReplyToFriendMessage');
    @SteamFriends_GetFriendMessage := GetSteamWrapAddress('SteamFriends_GetFriendMessage');
    SteamFriends_GetFollowerCount := GetSteamWrapAddress('SteamFriends_GetFollowerCount');
    SteamFriends_IsFollowing := GetSteamWrapAddress('SteamFriends_IsFollowing');
    SteamFriends_EnumerateFollowingList := GetSteamWrapAddress('SteamFriends_EnumerateFollowingList');
    SteamController_Init := GetSteamWrapAddress('SteamController_Init');
    SteamController_Shutdown := GetSteamWrapAddress('SteamController_Shutdown');
    SteamController_TriggerHapticPulse := GetSteamWrapAddress('SteamController_TriggerHapticPulse');
    @SteamApps_IsSubscribed := GetSteamWrapAddress('SteamApps_IsSubscribed');
    @SteamApps_IsLowViolence := GetSteamWrapAddress('SteamApps_IsLowViolence');
    @SteamApps_IsCybercafe := GetSteamWrapAddress('SteamApps_IsCybercafe');
    @SteamApps_IsVACBanned := GetSteamWrapAddress('SteamApps_IsVACBanned');
    @SteamApps_GetCurrentGameLanguage := GetSteamWrapAddress('SteamApps_GetCurrentGameLanguage');
    @SteamApps_GetAvailableGameLanguages := GetSteamWrapAddress('SteamApps_GetAvailableGameLanguages');
    @SteamApps_IsSubscribedApp := GetSteamWrapAddress('SteamApps_IsSubscribedApp');
    @SteamApps_IsDlcInstalled := GetSteamWrapAddress('SteamApps_IsDlcInstalled');
    @SteamApps_GetEarliestPurchaseUnixTime := GetSteamWrapAddress('SteamApps_GetEarliestPurchaseUnixTime');
    @SteamApps_IsSubscribedFromFreeWeekend := GetSteamWrapAddress('SteamApps_IsSubscribedFromFreeWeekend');
    @SteamApps_GetDLCCount := GetSteamWrapAddress('SteamApps_GetDLCCount');
    @SteamApps_GetDLCDataByIndex := GetSteamWrapAddress('SteamApps_GetDLCDataByIndex');
    @SteamApps_InstallDLC := GetSteamWrapAddress('SteamApps_InstallDLC');
    @SteamApps_UninstallDLC := GetSteamWrapAddress('SteamApps_UninstallDLC');
    @SteamApps_RequestAppProofOfPurchaseKey := GetSteamWrapAddress('SteamApps_RequestAppProofOfPurchaseKey');
    @SteamApps_GetCurrentBetaName := GetSteamWrapAddress('SteamApps_GetCurrentBetaName');
    @SteamApps_MarkContentCorrupt := GetSteamWrapAddress('SteamApps_MarkContentCorrupt');
    @SteamApps_GetInstalledDepots := GetSteamWrapAddress('SteamApps_GetInstalledDepots');
    @SteamApps_GetAppInstallDir := GetSteamWrapAddress('SteamApps_GetAppInstallDir');
    @SteamApps_IsAppInstalled := GetSteamWrapAddress('SteamApps_IsAppInstalled');
    @SteamApps_GetAppOwner := GetSteamWrapAddress('SteamApps_GetAppOwner');
    @SteamApps_GetLaunchQueryParam := GetSteamWrapAddress('SteamApps_GetLaunchQueryParam');
    @SteamAppList_GetNumInstalledApps := GetSteamWrapAddress('SteamAppList_GetNumInstalledApps');
    @SteamAppList_GetInstalledApps := GetSteamWrapAddress('SteamAppList_GetInstalledApps');
    @SteamAppList_GetAppName := GetSteamWrapAddress('SteamAppList_GetAppName');
    @SteamAppList_GetAppInstallDir := GetSteamWrapAddress('SteamAppList_GetAppInstallDir');
    @SteamAppList_GetAppBuildId := GetSteamWrapAddress('SteamAppList_GetAppBuildId');
    Result := True;
  except
    FreeSteamWrap;
  end;
end;
{ @end $6ED1F0 }

{ @routine $6F3370 FreeSteamWrap }
procedure FreeSteamWrap;
begin
  try
    {$IFNDEF LINUX}
    {$IFDEF CPUX86_64}
    {$IFDEF FPC}
    if SteamWrapOwnsHandle and (SteamWrapHandle <> 0) then
      FreeLibrary(SteamWrapHandle);
    if SteamWrapUsingStub64 then
      Steam64Shutdown;
    {$ELSE}
    if SteamWrapHandle <> 0 then
      FreeLibrary(SteamWrapHandle);
    {$ENDIF}
    {$ELSE}
    if SteamWrapHandle <> 0 then
      FreeLibrary(SteamWrapHandle);
    {$ENDIF}
    {$ELSE}
    if SteamWrapHandle <> 0 then
      FreeLibrary(SteamWrapHandle);
    {$ENDIF}
  finally
    SteamWrapHandle := 0;
    {$IFNDEF LINUX}
    {$IFDEF CPUX86_64}
    {$IFDEF FPC}
    SteamWrapOwnsHandle := False;
    SteamWrapUsingStub64 := False;
    {$ENDIF}
    {$ENDIF}
    {$ENDIF}
    System_InitWrapper := nil;
    System_ShutdownWrapper := nil;
    System_IsSteamRunning := nil;
    System_RestartAppIfNecessary := nil;
    System_WriteMiniDump := nil;
    System_SetMiniDumpComment := nil;
    System_RunCallbacks := nil;
    System_RegisterCallbacks := nil;
    SteamMusic_IsEnabled := nil;
    SteamMusic_IsPlaying := nil;
    SteamMusic_GetPlaybackStatus := nil;
    SteamMusic_Play := nil;
    SteamMusic_Pause := nil;
    SteamMusic_PlayPrevious := nil;
    SteamMusic_PlayNext := nil;
    SteamMusic_SetVolume := nil;
    SteamMusic_GetVolume := nil;
    SteamMusicRemote_RegisterSteamMusicRemote := nil;
    SteamMusicRemote_DeregisterSteamMusicRemote := nil;
    SteamMusicRemote_IsCurrentMusicRemote := nil;
    SteamMusicRemote_ActivationSuccess := nil;
    SteamMusicRemote_SetDisplayName := nil;
    SteamMusicRemote_SetPNGIcon_64x64 := nil;
    SteamMusicRemote_EnablePlayPrevious := nil;
    SteamMusicRemote_EnablePlayNext := nil;
    SteamMusicRemote_EnableShuffled := nil;
    SteamMusicRemote_EnableLooped := nil;
    SteamMusicRemote_EnableQueue := nil;
    SteamMusicRemote_EnablePlaylists := nil;
    SteamMusicRemote_UpdatePlaybackStatus := nil;
    SteamMusicRemote_UpdateShuffled := nil;
    SteamMusicRemote_UpdateLooped := nil;
    SteamMusicRemote_UpdateVolume := nil;
    SteamMusicRemote_CurrentEntryWillChange := nil;
    SteamMusicRemote_CurrentEntryIsAvailable := nil;
    SteamMusicRemote_UpdateCurrentEntryText := nil;
    SteamMusicRemote_UpdateCurrentEntryElapsedSeconds := nil;
    SteamMusicRemote_UpdateCurrentEntryCoverArt := nil;
    SteamMusicRemote_CurrentEntryDidChange := nil;
    SteamMusicRemote_QueueWillChange := nil;
    SteamMusicRemote_ResetQueueEntries := nil;
    SteamMusicRemote_SetQueueEntry := nil;
    SteamMusicRemote_SetCurrentQueueEntry := nil;
    SteamMusicRemote_QueueDidChange := nil;
    SteamMusicRemote_PlaylistWillChange := nil;
    SteamMusicRemote_ResetPlaylistEntries := nil;
    SteamMusicRemote_SetPlaylistEntry := nil;
    SteamMusicRemote_SetCurrentPlaylistEntry := nil;
    SteamMusicRemote_PlaylistDidChange := nil;
    SteamUtils_GetSecondsSinceAppActive := nil;
    SteamUtils_GetSecondsSinceComputerActive := nil;
    SteamUtils_GetConnectedUniverse := nil;
    SteamUtils_GetServerRealTime := nil;
    SteamUtils_GetIPCountry := nil;
    SteamUtils_GetImageSize := nil;
    SteamUtils_GetImageRGBA := nil;
    SteamUtils_GetCSERIPPort := nil;
    SteamUtils_GetCurrentBatteryPower := nil;
    SteamUtils_GetAppID := nil;
    SteamUtils_SetOverlayNotificationPosition := nil;
    SteamUtils_IsAPICallCompleted := nil;
    SteamUtils_GetAPICallFailureReason := nil;
    SteamUtils_GetAPICallResult := nil;
    SteamUtils_GetIPCCallCount := nil;
    SteamUtils_SetWarningMessageHook := nil;
    SteamUtils_IsOverlayEnabled := nil;
    SteamUtils_OverlayNeedsPresent := nil;
    SteamUtils_ShowGamepadTextInput := nil;
    SteamUtils_GetEnteredGamepadTextLength := nil;
    SteamUtils_GetEnteredGamepadTextInput := nil;
    SteamUtils_GetSteamUILanguage := nil;
    SteamUtils_IsSteamRunningInVR := nil;
    SteamUser_GetSteamUser := nil;
    SteamUser_IsLoggedOn := nil;
    SteamUser_GetSteamID := nil;
    SteamUser_InitiateGameConnection := nil;
    SteamUser_TerminateGameConnection := nil;
    SteamUser_TrackAppUsageEvent := nil;
    SteamUser_GetUserDataFolder := nil;
    SteamUser_StartVoiceRecording := nil;
    SteamUser_StopVoiceRecording := nil;
    SteamUser_GetAvailableVoice := nil;
    SteamUser_GetVoice := nil;
    SteamUser_DecompressVoice := nil;
    SteamUser_GetVoiceOptimalSampleRate := nil;
    SteamUser_GetAuthSessionTicket := nil;
    SteamUser_BeginAuthSession := nil;
    SteamUser_EndAuthSession := nil;
    SteamUser_CancelAuthTicket := nil;
    SteamUser_UserHasLicenseForApp := nil;
    SteamUser_IsBehindNAT := nil;
    SteamUser_AdvertiseGame := nil;
    SteamUser_RequestEncryptedAppTicket := nil;
    SteamUser_GetEncryptedAppTicket := nil;
    SteamUser_GetGameBadgeLevel := nil;
    SteamUser_GetPlayerSteamLevel := nil;
    SteamHTMLSurface_Init := nil;
    SteamHTMLSurface_Shutdown := nil;
    SteamHTMLSurface_CreateBrowser := nil;
    SteamHTMLSurface_LoadURL := nil;
    SteamHTMLSurface_Resize := nil;
    SteamHTMLSurface_RemoveBrowser := nil;
    SteamHTMLSurface_MouseUp := nil;
    SteamHTMLSurface_MouseDown := nil;
    SteamHTMLSurface_MouseDoubleClick := nil;
    SteamHTMLSurface_MouseMove := nil;
    SteamHTMLSurface_MouseWheel := nil;
    SteamHTMLSurface_KeyDown := nil;
    SteamHTMLSurface_KeyUp := nil;
    SteamHTMLSurface_KeyChar := nil;
    SteamHTMLSurface_AllowStartRequest := nil;
    SteamHTMLSurface_JSDialogResponse := nil;
    SteamHTMLSurface_FileLoadDialogResponse := nil;
    SteamHTMLSurface_StopLoad := nil;
    SteamHTMLSurface_Reload := nil;
    SteamHTMLSurface_GoBack := nil;
    SteamHTMLSurface_GoForward := nil;
    SteamHTMLSurface_AddHeader := nil;
    SteamHTMLSurface_ExecuteJavascript := nil;
    SteamHTMLSurface_SetHorizontalScroll := nil;
    SteamHTMLSurface_SetVerticalScroll := nil;
    SteamHTMLSurface_SetKeyFocus := nil;
    SteamHTMLSurface_ViewSource := nil;
    SteamHTMLSurface_CopyToClipboard := nil;
    SteamHTMLSurface_PasteFromClipboard := nil;
    SteamHTMLSurface_Find := nil;
    SteamHTMLSurface_StopFind := nil;
    SteamHTMLSurface_GetLinkAtPosition := nil;
    SteamHTMLSurface_SetCookie := nil;
    SteamHTMLSurface_SetPageScaleFactor := nil;
    SteamUserStats_RequestCurrentStats := nil;
    SteamUserStats_GetStatInt32 := nil;
    SteamUserStats_GetStatFloat := nil;
    SteamUserStats_SetStatInt32 := nil;
    SteamUserStats_SetStatFloat := nil;
    SteamUserStats_UpdateAvgRateStat := nil;
    SteamUserStats_GetAchievement := nil;
    SteamUserStats_SetAchievement := nil;
    SteamUserStats_ClearAchievement := nil;
    SteamUserStats_GetAchievementAndUnlockTime := nil;
    SteamUserStats_StoreStats := nil;
    SteamUserStats_GetAchievementIcon := nil;
    SteamUserStats_GetAchievementDisplayAttribute := nil;
    SteamUserStats_IndicateAchievementProgress := nil;
    SteamUserStats_GetNumAchievements := nil;
    SteamUserStats_GetAchievementName := nil;
    SteamUserStats_RequestUserStats := nil;
    SteamUserStats_GetUserStatInt32 := nil;
    SteamUserStats_GetUserStatFloat := nil;
    SteamUserStats_GetUserAchievement := nil;
    SteamUserStats_GetUserAchievementAndUnlockTime := nil;
    SteamUserStats_ResetAllStats := nil;
    SteamUserStats_FindOrCreateLeaderboard := nil;
    SteamUserStats_FindLeaderboard := nil;
    SteamUserStats_GetLeaderboardName := nil;
    SteamUserStats_GetLeaderboardEntryCount := nil;
    SteamUserStats_GetLeaderboardSortMethod := nil;
    SteamUserStats_GetLeaderboardDisplayType := nil;
    SteamUserStats_DownloadLeaderboardEntries := nil;
    SteamUserStats_DownloadLeaderboardEntriesForUsers := nil;
    SteamUserStats_GetDownloadedLeaderboardEntry := nil;
    SteamUserStats_UploadLeaderboardScore := nil;
    SteamUserStats_AttachLeaderboardUGC := nil;
    SteamUserStats_GetNumberOfCurrentPlayers := nil;
    SteamUserStats_RequestGlobalAchievementPercentages := nil;
    SteamUserStats_GetMostAchievedAchievementInfo := nil;
    SteamUserStats_GetNextMostAchievedAchievementInfo := nil;
    SteamUserStats_GetAchievementAchievedPercent := nil;
    SteamUserStats_RequestGlobalStats := nil;
    SteamUserStats_GetGlobalStatInt64 := nil;
    SteamUserStats_GetGlobalStatDouble := nil;
    SteamUserStats_GetGlobalStatHistoryInt64 := nil;
    SteamUserStats_GetGlobalStatHistoryDouble := nil;
    SteamUnifiedMessages_SendMethod := nil;
    SteamUnifiedMessages_GetMethodResponseInfo := nil;
    SteamUnifiedMessages_GetMethodResponseData := nil;
    SteamUnifiedMessages_ReleaseMethod := nil;
    SteamUnifiedMessages_SendNotification := nil;
    SteamUGC_CreateQueryUserUGCRequest := nil;
    SteamUGC_CreateQueryAllUGCRequest := nil;
    SteamUGC_SendQueryUGCRequest := nil;
    SteamUGC_GetQueryUGCResult := nil;
    SteamUGC_ReleaseQueryUGCRequest := nil;
    SteamUGC_AddRequiredTag := nil;
    SteamUGC_AddExcludedTag := nil;
    SteamUGC_SetReturnLongDescription := nil;
    SteamUGC_SetReturnTotalOnly := nil;
    SteamUGC_SetAllowCachedResponse := nil;
    SteamUGC_SetCloudFileNameFilter := nil;
    SteamUGC_SetMatchAnyTag := nil;
    SteamUGC_SetSearchText := nil;
    SteamUGC_SetRankedByTrendDays := nil;
    SteamUGC_RequestUGCDetails := nil;
    SteamUGC_CreateItem := nil;
    SteamUGC_StartItemUpdate := nil;
    SteamUGC_SetItemTitle := nil;
    SteamUGC_SetItemDescription := nil;
    SteamUGC_SetItemVisibility := nil;
    SteamUGC_SetItemTags := nil;
    SteamUGC_SetItemContent := nil;
    SteamUGC_SetItemPreview := nil;
    SteamUGC_SubmitItemUpdate := nil;
    SteamUGC_GetItemUpdateProgress := nil;
    SteamUGC_SubscribeItem := nil;
    SteamUGC_UnsubscribeItem := nil;
    SteamUGC_GetNumSubscribedItems := nil;
    SteamUGC_GetSubscribedItems := nil;
    SteamUGC_GetItemState := nil;
    SteamUGC_GetItemInstallInfo := nil;
    SteamScreenshots_WriteScreenshot := nil;
    SteamScreenshots_AddScreenshotToLibrary := nil;
    SteamScreenshots_TriggerScreenshot := nil;
    SteamScreenshots_HookScreenshots := nil;
    SteamScreenshots_SetLocation := nil;
    SteamScreenshots_TagUser := nil;
    SteamScreenshots_TagPublishedFile := nil;
    SteamRemoteStorage_FileWrite := nil;
    SteamRemoteStorage_FileRead := nil;
    SteamRemoteStorage_FileForget := nil;
    SteamRemoteStorage_FileDelete := nil;
    SteamRemoteStorage_FileShare := nil;
    SteamRemoteStorage_SetSyncPlatforms := nil;
    SteamRemoteStorage_FileWriteStreamOpen := nil;
    SteamRemoteStorage_FileWriteStreamWriteChunk := nil;
    SteamRemoteStorage_FileWriteStreamClose := nil;
    SteamRemoteStorage_FileWriteStreamCancel := nil;
    SteamRemoteStorage_FileExists := nil;
    SteamRemoteStorage_FilePersisted := nil;
    SteamRemoteStorage_GetFileSize := nil;
    SteamRemoteStorage_GetFileTimestamp := nil;
    SteamRemoteStorage_GetSyncPlatforms := nil;
    SteamRemoteStorage_GetFileCount := nil;
    SteamRemoteStorage_GetFileNameAndSize := nil;
    SteamRemoteStorage_GetQuota := nil;
    SteamRemoteStorage_IsCloudEnabledForAccount := nil;
    SteamRemoteStorage_IsCloudEnabledForApp := nil;
    SteamRemoteStorage_SetCloudEnabledForApp := nil;
    SteamRemoteStorage_UGCDownload := nil;
    SteamRemoteStorage_GetUGCDownloadProgress := nil;
    SteamRemoteStorage_GetUGCDetails := nil;
    SteamRemoteStorage_UGCRead := nil;
    SteamRemoteStorage_GetCachedUGCCount := nil;
    SteamRemoteStorage_GetCachedUGCHandle := nil;
    SteamRemoteStorage_PublishWorkshopFile := nil;
    SteamRemoteStorage_CreatePublishedFileUpdateRequest := nil;
    SteamRemoteStorage_UpdatePublishedFileFile := nil;
    SteamRemoteStorage_UpdatePublishedFilePreviewFile := nil;
    SteamRemoteStorage_UpdatePublishedFileTitle := nil;
    SteamRemoteStorage_UpdatePublishedFileDescription := nil;
    SteamRemoteStorage_UpdatePublishedFileVisibility := nil;
    SteamRemoteStorage_UpdatePublishedFileTags := nil;
    SteamRemoteStorage_CommitPublishedFileUpdate := nil;
    SteamRemoteStorage_GetPublishedFileDetails := nil;
    SteamRemoteStorage_DeletePublishedFile := nil;
    SteamRemoteStorage_EnumerateUserPublishedFiles := nil;
    SteamRemoteStorage_SubscribePublishedFile := nil;
    SteamRemoteStorage_EnumerateUserSubscribedFiles := nil;
    SteamRemoteStorage_UnsubscribePublishedFile := nil;
    SteamRemoteStorage_UpdatePublishedFileSetChangeDescription := nil;
    SteamRemoteStorage_GetPublishedItemVoteDetails := nil;
    SteamRemoteStorage_UpdateUserPublishedItemVote := nil;
    SteamRemoteStorage_GetUserPublishedItemVoteDetails := nil;
    SteamRemoteStorage_EnumerateUserSharedWorkshopFiles := nil;
    SteamRemoteStorage_PublishVideo := nil;
    SteamRemoteStorage_SetUserPublishedFileAction := nil;
    SteamRemoteStorage_EnumeratePublishedFilesByUserAction := nil;
    SteamRemoteStorage_EnumeratePublishedWorkshopFiles := nil;
    SteamRemoteStorage_UGCDownloadToLocation := nil;
    SteamNetworking_SendP2PPacket := nil;
    SteamNetworking_IsP2PPacketAvailable := nil;
    SteamNetworking_ReadP2PPacket := nil;
    SteamNetworking_AcceptP2PSessionWithUser := nil;
    SteamNetworking_CloseP2PSessionWithUser := nil;
    SteamNetworking_CloseP2PChannelWithUser := nil;
    SteamNetworking_GetP2PSessionState := nil;
    SteamNetworking_AllowP2PPacketRelay := nil;
    SteamNetworking_CreateListenSocket := nil;
    SteamNetworking_CreateP2PConnectionSocket := nil;
    SteamNetworking_CreateConnectionSocket := nil;
    SteamNetworking_DestroySocket := nil;
    SteamNetworking_DestroyListenSocket := nil;
    SteamNetworking_SendDataOnSocket := nil;
    SteamNetworking_IsDataAvailableOnSocket := nil;
    SteamNetworking_RetrieveDataFromSocket := nil;
    SteamNetworking_IsDataAvailable := nil;
    SteamNetworking_RetrieveData := nil;
    SteamNetworking_GetSocketInfo := nil;
    SteamNetworking_GetListenSocketInfo := nil;
    SteamNetworking_GetSocketConnectionType := nil;
    SteamNetworking_GetMaxPacketSize := nil;
    SteamMatchmaking_GetFavoriteGameCount := nil;
    SteamMatchmaking_GetFavoriteGame := nil;
    SteamMatchmaking_AddFavoriteGame := nil;
    SteamMatchmaking_RemoveFavoriteGame := nil;
    SteamMatchmaking_RequestLobbyList := nil;
    SteamMatchmaking_AddRequestLobbyListStringFilter := nil;
    SteamMatchmaking_AddRequestLobbyListNumericalFilter := nil;
    SteamMatchmaking_AddRequestLobbyListNearValueFilter := nil;
    SteamMatchmaking_AddRequestLobbyListFilterSlotsAvailable := nil;
    SteamMatchmaking_AddRequestLobbyListDistanceFilter := nil;
    SteamMatchmaking_AddRequestLobbyListResultCountFilter := nil;
    SteamMatchmaking_AddRequestLobbyListCompatibleMembersFilter := nil;
    SteamMatchmaking_GetLobbyByIndex := nil;
    SteamMatchmaking_CreateLobby := nil;
    SteamMatchmaking_JoinLobby := nil;
    SteamMatchmaking_LeaveLobby := nil;
    SteamMatchmaking_InviteUserToLobby := nil;
    SteamMatchmaking_GetNumLobbyMembers := nil;
    SteamMatchmaking_GetLobbyMemberByIndex := nil;
    SteamMatchmaking_GetLobbyData := nil;
    SteamMatchmaking_SetLobbyData := nil;
    SteamMatchmaking_GetLobbyDataCount := nil;
    SteamMatchmaking_GetLobbyDataByIndex := nil;
    SteamMatchmaking_DeleteLobbyData := nil;
    SteamMatchmaking_GetLobbyMemberData := nil;
    SteamMatchmaking_SetLobbyMemberData := nil;
    SteamMatchmaking_SendLobbyChatMsg := nil;
    SteamMatchmaking_GetLobbyChatEntry := nil;
    SteamMatchmaking_RequestLobbyData := nil;
    SteamMatchmaking_SetLobbyGameServer := nil;
    SteamMatchmaking_GetLobbyGameServer := nil;
    SteamMatchmaking_SetLobbyMemberLimit := nil;
    SteamMatchmaking_GetLobbyMemberLimit := nil;
    SteamMatchmaking_SetLobbyType := nil;
    SteamMatchmaking_SetLobbyJoinable := nil;
    SteamMatchmaking_GetLobbyOwner := nil;
    SteamMatchmaking_SetLobbyOwner := nil;
    SteamMatchmaking_SetLinkedLobby := nil;
    SteamMatchmakingServers_RequestInternetServerList := nil;
    SteamMatchmakingServers_RequestLANServerList := nil;
    SteamMatchmakingServers_RequestFriendsServerList := nil;
    SteamMatchmakingServers_RequestFavoritesServerList := nil;
    SteamMatchmakingServers_RequestHistoryServerList := nil;
    SteamMatchmakingServers_RequestSpectatorServerList := nil;
    SteamMathmaking_ReleaseRequest := nil;
    SteamMathmaking_GetServerDetails := nil;
    SteamMathmaking_SetServerDetails := nil;
    SteamMathmaking_CancelQuery := nil;
    SteamMathmaking_RefreshQuery := nil;
    SteamMathmaking_IsRefreshing := nil;
    SteamMathmaking_GetServerCount := nil;
    SteamMathmaking_RefreshServer := nil;
    SteamMathmaking_GetPingServer := nil;
    SteamMathmaking_GetPlayerDetails := nil;
    SteamMathmaking_GetServerRules := nil;
    SteamMathmaking_CancelServerQuery := nil;
    SteamHTTP_CreateHTTPRequest := nil;
    SteamHTTP_SetHTTPRequestContextValue := nil;
    SteamHTTP_SetHTTPRequestNetworkActivityTimeout := nil;
    SteamHTTP_SetHTTPRequestHeaderValue := nil;
    SteamHTTP_SetHTTPRequestGetOrPostParameter := nil;
    SteamHTTP_SendHTTPRequest := nil;
    SteamHTTP_SendHTTPRequestAndStreamResponse := nil;
    SteamHTTP_DeferHTTPRequest := nil;
    SteamHTTP_PrioritizeHTTPRequest := nil;
    SteamHTTP_GetHTTPResponseHeaderSize := nil;
    SteamHTTP_GetHTTPResponseHeaderValue := nil;
    SteamHTTP_GetHTTPResponseBodySize := nil;
    SteamHTTP_GetHTTPResponseBodyData := nil;
    SteamHTTP_GetHTTPStreamingResponseBodyData := nil;
    SteamHTTP_ReleaseHTTPRequest := nil;
    SteamHTTP_GetHTTPDownloadProgressPct := nil;
    SteamHTTP_SetHTTPRequestRawPostBody := nil;
    SteamServer_Init := nil;
    SteamServer_SetProduct := nil;
    SteamServer_SetGameDescription := nil;
    SteamServer_SetModDir := nil;
    SetDedicatedServer := nil;
    SteamServer_LogOn := nil;
    SteamServer_LogOnAnonymous := nil;
    SteamServer_LogOff := nil;
    SteamServer_IsLoggedOn := nil;
    SteamServer_IsSecure := nil;
    SteamServer_GetSteamID := nil;
    SteamServer_WasRestartRequested := nil;
    SteamServer_SetMaxPlayerCount := nil;
    SteamServer_SetBotPlayerCount := nil;
    SteamServer_SetServerName := nil;
    SteamServer_SetMapName := nil;
    SteamServer_SetPasswordProtected := nil;
    SteamServer_SetSpectatorPort := nil;
    SteamServer_SetSpectatorServerName := nil;
    SteamServer_ClearAllKeyValues := nil;
    SteamServer_SetKeyValue := nil;
    SteamServer_SetGameTags := nil;
    SteamServer_SetGameData := nil;
    SteamServer_SetRegion := nil;
    SteamServer_SendUserConnectAndAuthenticate := nil;
    SteamServer_CreateUnauthenticatedUserConnection := nil;
    SteamServer_SendUserDisconnect := nil;
    SteamServer_UpdateUserData := nil;
    SteamServer_GetAuthSessionTicket := nil;
    SteamServer_BeginAuthSession := nil;
    SteamServer_EndAuthSession := nil;
    SteamServer_CancelAuthTicket := nil;
    SteamServer_UserHasLicenseForApp := nil;
    SteamServer_RequestUserGroupStatus := nil;
    SteamServer_GetPublicIP := nil;
    SteamServer_HandleIncomingPacket := nil;
    SteamServer_GetNextOutgoingPacket := nil;
    SteamServer_EnableHeartbeats := nil;
    SteamServer_SetHeartbeatInterval := nil;
    SteamServer_ForceHeartbeat := nil;
    SteamServer_AssociateWithClan := nil;
    SteamServer_ComputeNewPlayerCompatibility := nil;
    SteamFriends_GetPersonaName := nil;
    SteamFriends_SetPersonaName := nil;
    SteamFriends_GetPersonaState := nil;
    SteamFriends_GetFriendCount := nil;
    SteamFriends_GetFriendByIndex := nil;
    SteamFriends_GetFriendRelationship := nil;
    SteamFriends_GetFriendPersonaState := nil;
    SteamFriends_GetFriendPersonaName := nil;
    SteamFriends_GetFriendGamePlayed := nil;
    SteamFriends_GetFriendPersonaNameHistory := nil;
    SteamFriends_GetPlayerNickname := nil;
    SteamFriends_HasFriend := nil;
    SteamFriends_GetClanCount := nil;
    SteamFriends_GetClanByIndex := nil;
    SteamFriends_GetClanName := nil;
    SteamFriends_GetClanTag := nil;
    SteamFriends_GetClanActivityCounts := nil;
    SteamFriends_DownloadClanActivityCounts := nil;
    SteamFriends_GetFriendCountFromSource := nil;
    SteamFriends_GetFriendFromSourceByIndex := nil;
    SteamFriends_IsUserInSource := nil;
    SteamFriends_SetInGameVoiceSpeaking := nil;
    SteamFriends_ActivateGameOverlay := nil;
    SteamFriends_ActivateGameOverlayToUser := nil;
    SteamFriends_ActivateGameOverlayToWebPage := nil;
    SteamFriends_ActivateGameOverlayToStore := nil;
    SteamFriends_SetPlayedWith := nil;
    SteamFriends_ActivateGameOverlayInviteDialog := nil;
    SteamFriends_GetSmallFriendAvatar := nil;
    SteamFriends_GetMediumFriendAvatar := nil;
    SteamFriends_GetLargeFriendAvatar := nil;
    SteamFriends_RequestUserInformation := nil;
    SteamFriends_RequestClanOfficerList := nil;
    SteamFriends_GetClanOwner := nil;
    SteamFriends_GetClanOfficerCount := nil;
    SteamFriends_GetClanOfficerByIndex := nil;
    SteamFriends_GetUserRestrictions := nil;
    SteamFriends_SetRichPresence := nil;
    SteamFriends_ClearRichPresence := nil;
    SteamFriends_GetFriendRichPresence := nil;
    SteamFriends_GetFriendRichPresenceKeyCount := nil;
    SteamFriends_GetFriendRichPresenceKeyByIndex := nil;
    SteamFriends_RequestFriendRichPresence := nil;
    SteamFriends_InviteUserToGame := nil;
    SteamFriends_GetCoplayFriendCount := nil;
    SteamFriends_GetCoplayFriend := nil;
    SteamFriends_GetFriendCoplayTime := nil;
    SteamFriends_GetFriendCoplayGame := nil;
    SteamFriends_JoinClanChatRoom := nil;
    SteamFriends_LeaveClanChatRoom := nil;
    SteamFriends_GetClanChatMemberCount := nil;
    SteamFriends_GetChatMemberByIndex := nil;
    SteamFriends_SendClanChatMessage := nil;
    SteamFriends_GetClanChatMessage := nil;
    SteamFriends_IsClanChatAdmin := nil;
    SteamFriends_IsClanChatWindowOpenInSteam := nil;
    SteamFriends_OpenClanChatWindowInSteam := nil;
    SteamFriends_CloseClanChatWindowInSteam := nil;
    SteamFriends_SetListenForFriendsMessages := nil;
    SteamFriends_ReplyToFriendMessage := nil;
    SteamFriends_GetFriendMessage := nil;
    SteamFriends_GetFollowerCount := nil;
    SteamFriends_IsFollowing := nil;
    SteamFriends_EnumerateFollowingList := nil;
    SteamController_Init := nil;
    SteamController_Shutdown := nil;
    SteamController_TriggerHapticPulse := nil;
    SteamApps_IsSubscribed := nil;
    SteamApps_IsLowViolence := nil;
    SteamApps_IsCybercafe := nil;
    SteamApps_IsVACBanned := nil;
    SteamApps_GetCurrentGameLanguage := nil;
    SteamApps_GetAvailableGameLanguages := nil;
    SteamApps_IsSubscribedApp := nil;
    SteamApps_IsDlcInstalled := nil;
    SteamApps_GetEarliestPurchaseUnixTime := nil;
    SteamApps_IsSubscribedFromFreeWeekend := nil;
    SteamApps_GetDLCCount := nil;
    SteamApps_GetDLCDataByIndex := nil;
    SteamApps_InstallDLC := nil;
    SteamApps_UninstallDLC := nil;
    SteamApps_RequestAppProofOfPurchaseKey := nil;
    SteamApps_GetCurrentBetaName := nil;
    SteamApps_MarkContentCorrupt := nil;
    SteamApps_GetInstalledDepots := nil;
    SteamApps_GetAppInstallDir := nil;
    SteamApps_IsAppInstalled := nil;
    SteamApps_GetAppOwner := nil;
    SteamApps_GetLaunchQueryParam := nil;
    SteamAppList_GetNumInstalledApps := nil;
    SteamAppList_GetInstalledApps := nil;
    SteamAppList_GetAppName := nil;
    SteamAppList_GetAppInstallDir := nil;
    SteamAppList_GetAppBuildId := nil;
  end;
end;
{ @end $6F3370 }

{ @routine $6F415C IsSteamwrapLoaded }
function IsSteamwrapLoaded: Boolean;
begin
  {$IFNDEF LINUX}
  {$IFDEF CPUX86_64}
  {$IFDEF FPC}
  Result := (SteamWrapHandle <> 0) or (SteamWrapUsingStub64 and Steam64IsLoaded);
  {$ELSE}
  Result := SteamWrapHandle <> 0;
  {$ENDIF}
  {$ELSE}
  Result := SteamWrapHandle <> 0;
  {$ENDIF}
  {$ELSE}
  Result := SteamWrapHandle <> 0;
  {$ENDIF}
end;
{ @end $6F415C }

// @unit-initialization $6F41B4
// @unit-finalization $6F4168
initialization
  {$IFNDEF LINUX}
  SavedSteamControlWord := Default8087CW;
  Set8087CW($133F);
  {$ENDIF}
finalization
  FreeSteamWrap;
  {$IFNDEF LINUX}
  Set8087CW(SavedSteamControlWord);
  {$ENDIF}
end.
