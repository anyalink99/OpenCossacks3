// addr:     00402e7c
// name:     FUN_00402e7c
// signature: (none)
// body_size: 45
// callers:   FUN_0040450c, FUN_004054c4, FUN_00406698, FUN_00406ba4, FUN_00406d7c, FUN_00407484, FUN_0040bc58, FUN_0040d8f4, FUN_00411674, FUN_0042550c, FUN_00425ec0, FUN_00427f00, FUN_004288f4, FUN_0042c358, FUN_00430b98, FUN_0043594c, FUN_00435a1c, FUN_00435f44, FUN_00435fd0, FUN_0043675c, FUN_00437d74, FUN_00439364, FUN_0047a4e8, FUN_0047c704, FUN_00488de4, FUN_004a9688, FUN_004ab9ec, FUN_004abfe8, FUN_004aede8, FUN_004af500, FUN_004af6cc, FUN_004c29a4, FUN_004c96f4, FUN_004ca154, FUN_004ca27c, FUN_004d1608, FUN_004d2f20, FUN_004e9a58, FUN_004fba80, FUN_005380a0, FUN_005422c0, FUN_00547edc, FUN_0054f314, FUN_0054fbec, FUN_00550448, FUN_0055e240, FUN_0057230c, FUN_00581c48, FUN_00597fcc, FUN_005ef648, FUN_00605438, FUN_007075f4, FUN_0070da80, FUN_007d9fc4, FUN_007ffb50, FUN_0082f5cc, FUN_00866bb4, FUN_00879a0c, FUN_0088d934, FUN_0088ec6c, FUN_00890910, FUN_00891004, FUN_00891cf0, FUN_008921b4, FUN_008a0848, FUN_008ac94c, FUN_008b32d0, FUN_008d3e98, FUN_008d507c, GetMem, SteamwrapAttachLeaderboardUGC, SteamwrapDownloadLeaderboardEntries, SteamwrapDownloadLeaderboardEntriesForUsers, SteamwrapFindLeaderboard, SteamwrapFindOrCreateLeaderboard, SteamwrapFriendsGetFriendByIndex, SteamwrapFriendsGetFriendGamePlayed, SteamwrapGetAppOwner, SteamwrapGetDownloadedLeaderboardEntry, SteamwrapGetGlobalStatDouble, SteamwrapGetGlobalStatHistoryDouble, SteamwrapGetGlobalStatHistoryInt64, SteamwrapGetGlobalStatInt64, SteamwrapGetNumberOfCurrentPlayers, SteamwrapGetSteamID, SteamwrapRequestEncryptedAppTicket, SteamwrapRequestGlobalAchievementPercentages, SteamwrapRequestGlobalStats, SteamwrapRequestUserStats, SteamwrapUploadLeaderboardScore, _System_BeginThread
// callees:   FUN_00402528, FUN_00403064
// ----------------------------------------------------------------------


int FUN_00402e7c(int param_1,undefined4 param_2,undefined4 param_3)

{
  int iVar1;
  
  if (param_1 < 1) {
    iVar1 = 0;
  }
  else {
    iVar1 = (*(code *)PTR_FUN_008f2044)(param_1,param_2,param_3,param_3);
    if (iVar1 == 0) {
      FUN_00403064(1);
    }
  }
  return iVar1;
}

