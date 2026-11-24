unit GCSteamAppBindings;

interface

type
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

var
  BindSteamApps_MarkContentCorrupt: TSteamApps_MarkContentCorrupt;
  BindSteamApps_IsAppInstalled: TSteamApps_IsAppInstalled;
  BindSteamFriends_GetFriendCount: TSteamFriends_GetFriendCount;
  BindSteamApps_IsSubscribedApp: TSteamApps_IsSubscribedApp;
  BindSteamApps_GetEarliestPurchaseUnixTime: TSteamApps_GetEarliestPurchaseUnixTime;
  BindSteamApps_IsDlcInstalled: TSteamApps_IsDlcInstalled;
  BindSteamAppList_GetAppBuildId: TSteamAppList_GetAppBuildId;
  BindSystem_RestartAppIfNecessary: TSystem_RestartAppIfNecessary;
  BindSteamUserStats_ResetAllStats: TSteamUserStats_ResetAllStats;
  BindSteamApps_InstallDLC: TSteamApps_InstallDLC;
  BindSteamApps_UninstallDLC: TSteamApps_UninstallDLC;
  BindSteamUtils_SetOverlayNotificationPosition: TSteamUtils_SetOverlayNotificationPosition;

implementation

end.
