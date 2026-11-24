unit SteamAppScalars;
{$G+}

interface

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

implementation

uses GCSteamAppBindings;

function SteamwrapMarkContentCorrupt(ismissingfilesonly: Boolean): Boolean; stdcall;
begin
  if Assigned(BindSteamApps_MarkContentCorrupt) then
    Result := BindSteamApps_MarkContentCorrupt(ismissingfilesonly)
  else
    Result := False;
end;

function SteamwrapIsAppInstalled(appid: Integer): Boolean; stdcall;
begin
  if Assigned(BindSteamApps_IsAppInstalled) then
    Result := BindSteamApps_IsAppInstalled(appid)
  else
    Result := False;
end;

function SteamwrapFriendsGetFriendCount(friendflags: Integer): Integer; stdcall;
begin
  if Assigned(BindSteamFriends_GetFriendCount) then
    Result := BindSteamFriends_GetFriendCount(friendflags)
  else
    Result := 0;
end;

function SteamwrapIsSubscribedApp(appid: Integer): Boolean; stdcall;
begin
  if Assigned(BindSteamApps_IsSubscribedApp) then
    Result := BindSteamApps_IsSubscribedApp(appid)
  else
    Result := False;
end;

function SteamwrapGetEarliestPurchaseUnixTime(appid: Integer): Integer; stdcall;
begin
  if Assigned(BindSteamApps_GetEarliestPurchaseUnixTime) then
    Result := BindSteamApps_GetEarliestPurchaseUnixTime(appid)
  else
    Result := 0;
end;

function SteamwrapIsDlcInstalled(appid: Integer): Boolean; stdcall;
begin
  if Assigned(BindSteamApps_IsDlcInstalled) then
    Result := BindSteamApps_IsDlcInstalled(appid)
  else
    Result := False;
end;

function SteamwrapAppListGetAppBuildId(nappid: Integer): Integer; stdcall;
begin
  if Assigned(BindSteamAppList_GetAppBuildId) then
    Result := BindSteamAppList_GetAppBuildId(nappid)
  else
    Result := 0;
end;

function SteamwrapRestartAppIfNecessary(ownappid: Integer): Boolean; stdcall;
begin
  if Assigned(BindSystem_RestartAppIfNecessary) then
    Result := BindSystem_RestartAppIfNecessary(ownappid)
  else
    Result := False;
end;

function SteamwrapResetAllStats(achievementstoo: Boolean): Boolean; stdcall;
begin
  if Assigned(BindSteamUserStats_ResetAllStats) then
    Result := BindSteamUserStats_ResetAllStats(achievementstoo)
  else
    Result := False;
end;

procedure SteamwrapInstallDLC(appid: Integer); stdcall;
begin
  if Assigned(BindSteamApps_InstallDLC) then
    BindSteamApps_InstallDLC(appid);
end;

procedure SteamwrapUninstallDLC(appid: Integer); stdcall;
begin
  if Assigned(BindSteamApps_UninstallDLC) then
    BindSteamApps_UninstallDLC(appid);
end;

procedure SteamwrapSetOverlayNotificationPosition(notificationposition: Integer); stdcall;
begin
  if Assigned(BindSteamUtils_SetOverlayNotificationPosition) then
    BindSteamUtils_SetOverlayNotificationPosition(Byte(notificationposition));
end;

end.
