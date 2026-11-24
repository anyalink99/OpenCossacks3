library GameTemplateBodiesSteamScalars;
uses
  SteamAppScalars;
var Keep: array[0..11] of Pointer;
begin
  Keep[0] := @SteamAppScalars.SteamwrapMarkContentCorrupt;
  Keep[1] := @SteamAppScalars.SteamwrapIsAppInstalled;
  Keep[2] := @SteamAppScalars.SteamwrapFriendsGetFriendCount;
  Keep[3] := @SteamAppScalars.SteamwrapIsSubscribedApp;
  Keep[4] := @SteamAppScalars.SteamwrapGetEarliestPurchaseUnixTime;
  Keep[5] := @SteamAppScalars.SteamwrapIsDlcInstalled;
  Keep[6] := @SteamAppScalars.SteamwrapAppListGetAppBuildId;
  Keep[7] := @SteamAppScalars.SteamwrapRestartAppIfNecessary;
  Keep[8] := @SteamAppScalars.SteamwrapResetAllStats;
  Keep[9] := @SteamAppScalars.SteamwrapInstallDLC;
  Keep[10] := @SteamAppScalars.SteamwrapUninstallDLC;
  Keep[11] := @SteamAppScalars.SteamwrapSetOverlayNotificationPosition;
end.
