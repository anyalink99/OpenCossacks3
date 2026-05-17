// =============================================================== //
// Bucket: steamwrap/_misc
// Functions: 49
// =============================================================== //
//
// Table of contents:
//   SteamwrapAdvertiseGame                                       @ 006f9770  body=46, callers=0
//   SteamwrapAppListGetAppBuildId                                @ 006fae30  body=35, callers=0
//   SteamwrapAppListGetAppInstallDir                             @ 006fadec  body=66, callers=0
//   SteamwrapAppListGetAppName                                   @ 006fada8  body=66, callers=0
//   SteamwrapAppListGetInstalledApps                             @ 006fad7c  body=41, callers=0
//   SteamwrapAppListGetNumInstalledApps                          @ 006fad64  body=23, callers=0
//   SteamwrapAttachLeaderboardUGC                                @ 006fa368  body=86, callers=0
//   SteamwrapBeginAuthSession                                    @ 006f96ac  body=52, callers=0
//   SteamwrapCancelAuthTicket                                    @ 006f9708  body=31, callers=0
//   SteamwrapClearAchievement                                    @ 006f9b4c  body=83, callers=0
//   SteamwrapClearCallbacks                                      @ 006f8dcc  body=29, callers=0
//   SteamwrapDecompressVoice                                     @ 006f9624  body=62, callers=0
//   SteamwrapDownloadLeaderboardEntries                          @ 006fa210  body=84, callers=0
//   SteamwrapDownloadLeaderboardEntriesForUsers                  @ 006fa264  body=82, callers=0
//   SteamwrapEndAuthSession                                      @ 006f96e0  body=37, callers=0
//   SteamwrapFindLeaderboard                                     @ 006fa0ac  body=104, callers=0
//   SteamwrapFindOrCreateLeaderboard                             @ 006fa02c  body=114, callers=0
//   SteamwrapFree                                                @ 006f8b88  body=37, callers=0
//   SteamwrapIndicateAchievementProgress                         @ 006f9d20  body=93, callers=0
//   SteamwrapInit                                                @ 006f8a04  body=128, callers=0
//   SteamwrapInitCallbacksManager                                @ 006f8bcc  body=18, callers=0
//   SteamwrapInitSafe                                            @ 006f8a94  body=215, callers=0
//   SteamwrapInitiateGameConnection                              @ 006f9470  body=64, callers=0
//   SteamwrapInstallDLC                                          @ 006fab84  body=31, callers=0
//   SteamwrapMarkContentCorrupt                                  @ 006fac24  body=35, callers=0
//   SteamwrapOverlayNeedsPresent                                 @ 006f91a0  body=23, callers=0
//   SteamwrapProgressCallbacks                                   @ 006f8ccc  body=29, callers=0
//   SteamwrapRequestAppProofOfPurchaseKey                        @ 006fabc4  body=31, callers=0
//   SteamwrapRequestCurrentStats                                 @ 006f9858  body=23, callers=0
//   SteamwrapRequestEncryptedAppTicket                           @ 006f97a0  body=68, callers=0
//   SteamwrapRequestGlobalAchievementPercentages                 @ 006fa3f8  body=55, callers=0
//   SteamwrapRequestGlobalStats                                  @ 006fa4e0  body=60, callers=0
//   SteamwrapRequestUserStats                                    @ 006f9ddc  body=72, callers=0
//   SteamwrapResetAllStats                                       @ 006fa008  body=35, callers=0
//   SteamwrapRestartAppIfNecessary                               @ 006f8be0  body=35, callers=0
//   SteamwrapSetupCallbacks                                      @ 006f8cec  body=41, callers=0
//   SteamwrapShowGamepadTextInput                                @ 006f91b8  body=122, callers=0
//   SteamwrapStartVoiceRecording                                 @ 006f9580  body=20, callers=0
//   SteamwrapStopVoiceRecording                                  @ 006f9594  body=20, callers=0
//   SteamwrapStoreStats                                          @ 006f9c1c  body=23, callers=0
//   SteamwrapSubscribeCallbacks                                  @ 006f8c88  body=65, callers=0
//   SteamwrapTerminateGameConnection                             @ 006f94b0  body=38, callers=0
//   SteamwrapTrackAppUsageEvent                                  @ 006f94d8  body=90, callers=0
//   SteamwrapUninstallDLC                                        @ 006faba4  body=31, callers=0
//   SteamwrapUpdateAvgRateStat                                   @ 006f9a10  body=98, callers=0
//   SteamwrapUploadLeaderboardScore                              @ 006fa310  body=88, callers=0
//   SteamwrapUserHasLicenseForApp                                @ 006f9728  body=48, callers=0
//   SteamwrapWarningMessageHookToLog                             @ 006f8c54  body=52, callers=0
//   SteamwrapWriteMiniDump                                       @ 006f8c04  body=43, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006f9770
// name:      SteamwrapAdvertiseGame
// signature: DWS-native: procedure SteamwrapAdvertiseGame(steamidgameserver: pointer; ipserver: integer; portserver: integer)
// body_size: 46
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure SteamwrapAdvertiseGame(steamidgameserver: pointer; ipserver: integer;
   portserver: integer) */

void __stdcall SteamwrapAdvertiseGame(undefined *steamidgameserver,int ipserver,int portserver)

{
  if (*(int *)PTR_DAT_008fbfbc != 0) {
    (**(code **)PTR_DAT_008fbfbc)();
  }
  return;
}


// ====================================================================== //
// addr:      006fae30
// name:      SteamwrapAppListGetAppBuildId
// signature: DWS-native: function SteamwrapAppListGetAppBuildId(nappid: integer): integer
// body_size: 35
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapAppListGetAppBuildId(nappid: integer): integer */

int __stdcall SteamwrapAppListGetAppBuildId(int nappid)

{
  int iVar1;
  
  if (*(int *)PTR_DAT_008fcaf0 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = (**(code **)PTR_DAT_008fcaf0)();
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006fadec
// name:      SteamwrapAppListGetAppInstallDir
// signature: DWS-native: function SteamwrapAppListGetAppInstallDir(nappid: integer; var directory: string; namemax: integer): integer
// body_size: 66
// callers (0): (none)
// callees (2): FUN_00405a4c, thunk_FUN_004058cc
// ====================================================================== //


/* DWS-native: function SteamwrapAppListGetAppInstallDir(nappid: integer; var directory: string;
   namemax: integer): integer */

int __stdcall SteamwrapAppListGetAppInstallDir(int nappid,char **directory,int namemax)

{
  int iVar1;
  
  if (*(int *)PTR_DAT_008fc220 == 0) {
    iVar1 = -1;
  }
  else {
    FUN_00405a4c(directory,namemax);
    thunk_FUN_004058cc(directory);
    iVar1 = (**(code **)PTR_DAT_008fc220)();
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006fada8
// name:      SteamwrapAppListGetAppName
// signature: DWS-native: function SteamwrapAppListGetAppName(nappid: integer; var name: string; namemax: integer): integer
// body_size: 66
// callers (0): (none)
// callees (2): FUN_00405a4c, thunk_FUN_004058cc
// ====================================================================== //


/* DWS-native: function SteamwrapAppListGetAppName(nappid: integer; var name: string; namemax:
   integer): integer */

int __stdcall SteamwrapAppListGetAppName(int nappid,char **name,int namemax)

{
  int iVar1;
  
  if (*(int *)PTR_DAT_008fc374 == 0) {
    iVar1 = -1;
  }
  else {
    FUN_00405a4c(name,namemax);
    thunk_FUN_004058cc(name);
    iVar1 = (**(code **)PTR_DAT_008fc374)();
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006fad7c
// name:      SteamwrapAppListGetInstalledApps
// signature: DWS-native: function SteamwrapAppListGetInstalledApps(var appid: integer; unmaxappids: integer): integer
// body_size: 41
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapAppListGetInstalledApps(var appid: integer; unmaxappids: integer):
   integer */

int __stdcall SteamwrapAppListGetInstalledApps(int *appid,int unmaxappids)

{
  int iVar1;
  
  if (*(int *)PTR_DAT_008fc7a4 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = (**(code **)PTR_DAT_008fc7a4)();
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006fad64
// name:      SteamwrapAppListGetNumInstalledApps
// signature: DWS-native: function SteamwrapAppListGetNumInstalledApps: integer
// body_size: 23
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapAppListGetNumInstalledApps: integer */

int __stdcall SteamwrapAppListGetNumInstalledApps(void)

{
  int iVar1;
  
  if (*(int *)PTR_DAT_008fc6e4 != 0) {
    iVar1 = (**(code **)PTR_DAT_008fc6e4)();
    return iVar1;
  }
  return 0;
}


// ====================================================================== //
// addr:      006fa368
// name:      SteamwrapAttachLeaderboardUGC
// signature: DWS-native: procedure SteamwrapAttachLeaderboardUGC(const steamleaderboard: pointer; const ugc: pointer; var steamapicall: pointer)
// body_size: 86
// callers (0): (none)
// callees (1): FUN_00402e7c
// ====================================================================== //


/* DWS-native: procedure SteamwrapAttachLeaderboardUGC(const steamleaderboard: pointer; const ugc:
   pointer; var steamapicall: pointer) */

void __stdcall
SteamwrapAttachLeaderboardUGC(undefined *steamleaderboard,undefined *ugc,undefined **steamapicall)

{
  undefined4 *puVar1;
  undefined *puVar2;
  undefined4 uVar3;
  undefined4 extraout_EDX;
  
  if (((*(int *)PTR_DAT_008fc15c != 0) && (steamleaderboard != (undefined *)0x0)) &&
     (ugc != (undefined *)0x0)) {
    if (*steamapicall == (undefined *)0x0) {
      puVar2 = (undefined *)FUN_00402e7c(8);
      *steamapicall = puVar2;
    }
    uVar3 = (**(code **)PTR_DAT_008fc15c)();
    puVar1 = (undefined4 *)*steamapicall;
    *puVar1 = uVar3;
    puVar1[1] = extraout_EDX;
  }
  return;
}


// ====================================================================== //
// addr:      006f96ac
// name:      SteamwrapBeginAuthSession
// signature: DWS-native: function SteamwrapBeginAuthSession(const authticket: pointer; cauthticket: integer; const steamid: pointer): integer
// body_size: 52
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapBeginAuthSession(const authticket: pointer; cauthticket: integer;
   const steamid: pointer): integer */

int __stdcall SteamwrapBeginAuthSession(undefined *authticket,int cauthticket,undefined *steamid)

{
  uint uVar1;
  
  if (*(int *)PTR_DAT_008fbc5c == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = (**(code **)PTR_DAT_008fbc5c)();
    uVar1 = uVar1 & 0x7f;
  }
  return uVar1;
}


// ====================================================================== //
// addr:      006f9708
// name:      SteamwrapCancelAuthTicket
// signature: DWS-native: procedure SteamwrapCancelAuthTicket(authticket: integer)
// body_size: 31
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure SteamwrapCancelAuthTicket(authticket: integer) */

void __stdcall SteamwrapCancelAuthTicket(int authticket)

{
  if (*(int *)PTR_DAT_008fc480 != 0) {
    (**(code **)PTR_DAT_008fc480)();
  }
  return;
}


// ====================================================================== //
// addr:      006f9b4c
// name:      SteamwrapClearAchievement
// signature: DWS-native: function SteamwrapClearAchievement(name: string): boolean
// body_size: 83
// callers (0): (none)
// callees (3): FUN_00405400, FUN_004058b0, thunk_FUN_004058cc
// ====================================================================== //


/* DWS-native: function SteamwrapClearAchievement(name: string): boolean */

bool __stdcall SteamwrapClearAchievement(char *name)

{
  undefined1 *puVar1;
  undefined1 uVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x6f9b58;
  FUN_004058b0(name);
  puStack_10 = &LAB_006f9b9f;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  if (*(int *)PTR_DAT_008fbf6c != 0) {
    puStack_c = &stack0xfffffffc;
    thunk_FUN_004058cc(&name);
    (**(code **)PTR_DAT_008fbf6c)();
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006f9ba6;
  puStack_10 = (undefined1 *)0x6f9b9e;
  uVar2 = FUN_00405400(&name,uStack_14,puVar1);
  return (bool)uVar2;
}


// ====================================================================== //
// addr:      006f8dcc
// name:      SteamwrapClearCallbacks
// signature: DWS-native: procedure SteamwrapClearCallbacks
// body_size: 29
// callers (0): (none)
// callees (2): FUN_006f415c, FUN_00704778
// ====================================================================== //


/* DWS-native: procedure SteamwrapClearCallbacks */

void __stdcall SteamwrapClearCallbacks(void)

{
  char cVar1;
  
  cVar1 = FUN_006f415c();
  if ((cVar1 != '\0') && (DAT_0090512c != 0)) {
    FUN_00704778(DAT_0090512c);
  }
  return;
}


// ====================================================================== //
// addr:      006f9624
// name:      SteamwrapDecompressVoice
// signature: DWS-native: function SteamwrapDecompressVoice(const compressed: pointer; ccompressed: integer; var destbuffer: pointer; destbuffersize: integer; var byteswritten: integer; desiredsamplerate: integer): integer
// body_size: 62
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapDecompressVoice(const compressed: pointer; ccompressed: integer;
   var destbuffer: pointer; destbuffersize: integer; var byteswritten: integer; desiredsamplerate:
   integer): integer */

int __stdcall
SteamwrapDecompressVoice
          (undefined *compressed,int ccompressed,undefined **destbuffer,int destbuffersize,
          int *byteswritten,int desiredsamplerate)

{
  uint uVar1;
  
  if (*(int *)PTR_DAT_008fc484 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = (**(code **)PTR_DAT_008fc484)();
    uVar1 = uVar1 & 0x7f;
  }
  return uVar1;
}


// ====================================================================== //
// addr:      006fa210
// name:      SteamwrapDownloadLeaderboardEntries
// signature: DWS-native: procedure SteamwrapDownloadLeaderboardEntries(const steamleaderboard: pointer; leaderboarddatarequest, rangestart, rangeend: integer; var steamapicall: pointer)
// body_size: 84
// callers (0): (none)
// callees (1): FUN_00402e7c
// ====================================================================== //


/* DWS-native: procedure SteamwrapDownloadLeaderboardEntries(const steamleaderboard: pointer;
   leaderboarddatarequest, rangestart, rangeend: integer; var steamapicall: pointer) */

void __stdcall
SteamwrapDownloadLeaderboardEntries
          (undefined *steamleaderboard,int leaderboarddatarequest,int rangestart,int rangeend,
          undefined **steamapicall)

{
  undefined4 *puVar1;
  undefined *puVar2;
  undefined4 uVar3;
  undefined4 extraout_EDX;
  
  if ((*(int *)PTR_DAT_008fc760 != 0) && (steamleaderboard != (undefined *)0x0)) {
    if (*steamapicall == (undefined *)0x0) {
      puVar2 = (undefined *)FUN_00402e7c(8);
      *steamapicall = puVar2;
    }
    uVar3 = (**(code **)PTR_DAT_008fc760)();
    puVar1 = (undefined4 *)*steamapicall;
    *puVar1 = uVar3;
    puVar1[1] = extraout_EDX;
  }
  return;
}


// ====================================================================== //
// addr:      006fa264
// name:      SteamwrapDownloadLeaderboardEntriesForUsers
// signature: DWS-native: procedure SteamwrapDownloadLeaderboardEntriesForUsers(const steamleaderboard: pointer; var users: pointer; cusers: integer; var steamapicall: pointer)
// body_size: 82
// callers (0): (none)
// callees (1): FUN_00402e7c
// ====================================================================== //


/* DWS-native: procedure SteamwrapDownloadLeaderboardEntriesForUsers(const steamleaderboard:
   pointer; var users: pointer; cusers: integer; var steamapicall: pointer) */

void __stdcall
SteamwrapDownloadLeaderboardEntriesForUsers
          (undefined *steamleaderboard,undefined **users,int cusers,undefined **steamapicall)

{
  undefined4 *puVar1;
  undefined *puVar2;
  undefined4 uVar3;
  undefined4 extraout_EDX;
  
  if ((*(int *)PTR_DAT_008fcd20 != 0) && (steamleaderboard != (undefined *)0x0)) {
    if (*steamapicall == (undefined *)0x0) {
      puVar2 = (undefined *)FUN_00402e7c(8);
      *steamapicall = puVar2;
    }
    uVar3 = (**(code **)PTR_DAT_008fcd20)();
    puVar1 = (undefined4 *)*steamapicall;
    *puVar1 = uVar3;
    puVar1[1] = extraout_EDX;
  }
  return;
}


// ====================================================================== //
// addr:      006f96e0
// name:      SteamwrapEndAuthSession
// signature: DWS-native: procedure SteamwrapEndAuthSession(const steamid: pointer)
// body_size: 37
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure SteamwrapEndAuthSession(const steamid: pointer) */

void __stdcall SteamwrapEndAuthSession(undefined *steamid)

{
  if (*(int *)PTR_DAT_008fcd94 != 0) {
    (**(code **)PTR_DAT_008fcd94)();
  }
  return;
}


// ====================================================================== //
// addr:      006fa0ac
// name:      SteamwrapFindLeaderboard
// signature: DWS-native: procedure SteamwrapFindLeaderboard(leaderboardname: string; var steamapicall: pointer)
// body_size: 104
// callers (0): (none)
// callees (4): FUN_00402e7c, FUN_00405400, FUN_004058b0, thunk_FUN_004058cc
// ====================================================================== //


/* DWS-native: procedure SteamwrapFindLeaderboard(leaderboardname: string; var steamapicall:
   pointer) */

void __stdcall SteamwrapFindLeaderboard(char *leaderboardname,undefined **steamapicall)

{
  undefined4 *puVar1;
  undefined **ppuVar2;
  undefined1 *puVar3;
  undefined *puVar4;
  undefined4 uVar5;
  undefined4 extraout_EDX;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  ppuVar2 = steamapicall;
  puStack_c = (undefined1 *)0x6fa0bb;
  FUN_004058b0(leaderboardname);
  puStack_10 = &LAB_006fa114;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  if (*(int *)PTR_DAT_008fc0fc != 0) {
    puStack_c = &stack0xfffffffc;
    if (*ppuVar2 == (undefined *)0x0) {
      puStack_c = &stack0xfffffffc;
      puVar4 = (undefined *)FUN_00402e7c(8);
      *ppuVar2 = puVar4;
    }
    thunk_FUN_004058cc(&leaderboardname);
    uVar5 = (**(code **)PTR_DAT_008fc0fc)();
    puVar1 = (undefined4 *)*ppuVar2;
    *puVar1 = uVar5;
    puVar1[1] = extraout_EDX;
  }
  puVar3 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006fa11b;
  puStack_10 = (undefined1 *)0x6fa113;
  FUN_00405400(&leaderboardname,uStack_14,puVar3);
  return;
}


// ====================================================================== //
// addr:      006fa02c
// name:      SteamwrapFindOrCreateLeaderboard
// signature: DWS-native: procedure SteamwrapFindOrCreateLeaderboard(leaderboardname: string; leaderboardsortmethod: integer; leaderboarddisplaytype: integer; var steamapicall: pointer)
// body_size: 114
// callers (0): (none)
// callees (4): FUN_00402e7c, FUN_00405400, FUN_004058b0, thunk_FUN_004058cc
// ====================================================================== //


/* DWS-native: procedure SteamwrapFindOrCreateLeaderboard(leaderboardname: string;
   leaderboardsortmethod: integer; leaderboarddisplaytype: integer; var steamapicall: pointer) */

void __stdcall
SteamwrapFindOrCreateLeaderboard
          (char *leaderboardname,int leaderboardsortmethod,int leaderboarddisplaytype,
          undefined **steamapicall)

{
  undefined4 *puVar1;
  undefined **ppuVar2;
  undefined1 *puVar3;
  undefined *puVar4;
  undefined4 uVar5;
  undefined4 extraout_EDX;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  ppuVar2 = steamapicall;
  puStack_c = (undefined1 *)0x6fa03b;
  FUN_004058b0(leaderboardname);
  puStack_10 = &LAB_006fa09e;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  if (*(int *)PTR_DAT_008fc64c != 0) {
    puStack_c = &stack0xfffffffc;
    if (*ppuVar2 == (undefined *)0x0) {
      puStack_c = &stack0xfffffffc;
      puVar4 = (undefined *)FUN_00402e7c(8);
      *ppuVar2 = puVar4;
    }
    thunk_FUN_004058cc(&leaderboardname);
    uVar5 = (**(code **)PTR_DAT_008fc64c)();
    puVar1 = (undefined4 *)*ppuVar2;
    *puVar1 = uVar5;
    puVar1[1] = extraout_EDX;
  }
  puVar3 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006fa0a5;
  puStack_10 = (undefined1 *)0x6fa09d;
  FUN_00405400(&leaderboardname,uStack_14,puVar3);
  return;
}


// ====================================================================== //
// addr:      006f8b88
// name:      SteamwrapFree
// signature: DWS-native: procedure SteamwrapFree
// body_size: 37
// callers (0): (none)
// callees (2): FUN_006f3370, FUN_00703c60
// ====================================================================== //


/* DWS-native: procedure SteamwrapFree */

void __stdcall SteamwrapFree(void)

{
  DAT_008fa4f4 = 0;
  FUN_00703c60();
  if (*(int *)PTR_DAT_008fc5dc != 0) {
    (**(code **)PTR_DAT_008fc5dc)();
  }
  FUN_006f3370();
  return;
}


// ====================================================================== //
// addr:      006f9d20
// name:      SteamwrapIndicateAchievementProgress
// signature: DWS-native: function SteamwrapIndicateAchievementProgress(name: string; curprogress, maxprogress: integer): boolean
// body_size: 93
// callers (0): (none)
// callees (3): FUN_00405400, FUN_004058b0, thunk_FUN_004058cc
// ====================================================================== //


/* DWS-native: function SteamwrapIndicateAchievementProgress(name: string; curprogress, maxprogress:
   integer): boolean */

bool __stdcall SteamwrapIndicateAchievementProgress(char *name,int curprogress,int maxprogress)

{
  undefined1 *puVar1;
  undefined1 uVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x6f9d2c;
  FUN_004058b0(name);
  puStack_10 = &LAB_006f9d7d;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  if (*(int *)PTR_DAT_008fcdc0 != 0) {
    puStack_c = &stack0xfffffffc;
    thunk_FUN_004058cc(&name);
    (**(code **)PTR_DAT_008fcdc0)();
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006f9d84;
  puStack_10 = (undefined1 *)0x6f9d7c;
  uVar2 = FUN_00405400(&name,uStack_14,puVar1);
  return (bool)uVar2;
}


// ====================================================================== //
// addr:      006f8a04
// name:      SteamwrapInit
// signature: DWS-native: function SteamwrapInit(libname: string): boolean
// body_size: 128
// callers (0): (none)
// callees (6): FUN_00405400, FUN_004058b0, FUN_006ed1f0, FUN_006f415c, FUN_00703c04, FUN_00703c60
// ====================================================================== //


/* DWS-native: function SteamwrapInit(libname: string): boolean */

bool __stdcall SteamwrapInit(char *libname)

{
  bool bVar1;
  undefined1 *puVar2;
  char cVar3;
  undefined1 uVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x6f8a10;
  FUN_004058b0(libname);
  puStack_10 = &LAB_006f8a84;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  DAT_008fa4f4 = 0;
  puStack_c = &stack0xfffffffc;
  FUN_00703c60();
  cVar3 = FUN_006f415c();
  if (cVar3 == '\0') {
    cVar3 = FUN_006ed1f0(libname);
    if (cVar3 != '\0') goto LAB_006f8a3f;
  }
  else {
LAB_006f8a3f:
    if (*(int *)PTR_DAT_008fc698 != 0) {
      cVar3 = (**(code **)PTR_DAT_008fc698)();
      if (cVar3 != '\0') {
        bVar1 = true;
        goto LAB_006f8a5c;
      }
    }
  }
  bVar1 = false;
LAB_006f8a5c:
  if (bVar1) {
    DAT_008fa4f4 = 1;
    FUN_00703c04(0);
  }
  puVar2 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006f8a8b;
  puStack_10 = (undefined1 *)0x6f8a83;
  uVar4 = FUN_00405400(&libname,uStack_14,puVar2);
  return (bool)uVar4;
}


// ====================================================================== //
// addr:      006f8bcc
// name:      SteamwrapInitCallbacksManager
// signature: DWS-native: function SteamwrapInitCallbacksManager: boolean
// body_size: 18
// callers (0): (none)
// callees (1): FUN_00703c04
// ====================================================================== //


/* DWS-native: function SteamwrapInitCallbacksManager: boolean */

bool __stdcall SteamwrapInitCallbacksManager(void)

{
  FUN_00703c04(0);
  return DAT_0090512c != 0;
}


// ====================================================================== //
// addr:      006f8a94
// name:      SteamwrapInitSafe
// signature: DWS-native: function SteamwrapInitSafe(libname: string; var error: integer): boolean
// body_size: 215
// callers (0): (none)
// callees (6): FUN_00405400, FUN_004058b0, FUN_006ed1f0, FUN_006f415c, FUN_00703c04, FUN_00703c60
// ====================================================================== //


/* DWS-native: function SteamwrapInitSafe(libname: string; var error: integer): boolean */

bool __stdcall SteamwrapInitSafe(char *libname,int *error)

{
  int *piVar1;
  undefined1 *puVar2;
  char cVar3;
  undefined1 uVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_28;
  undefined1 *puStack_24;
  undefined1 *puStack_20;
  undefined4 local_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  piVar1 = error;
  puStack_14 = (undefined1 *)0x6f8aa5;
  FUN_004058b0(libname);
  puStack_18 = &LAB_006f8b77;
  local_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &local_1c;
  puStack_24 = &LAB_006f8b55;
  uStack_28 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_28;
  *piVar1 = 1;
  DAT_008fa4f4 = 0;
  puStack_20 = &stack0xfffffffc;
  puStack_14 = &stack0xfffffffc;
  FUN_00703c60();
  *piVar1 = 2;
  cVar3 = FUN_006f415c();
  if (cVar3 == '\0') {
    cVar3 = FUN_006ed1f0(libname);
    if (cVar3 == '\0') {
      *in_FS_OFFSET = uStack_28;
      goto LAB_006f8b61;
    }
  }
  *piVar1 = 3;
  if (*(int *)PTR_DAT_008fc698 == 0) {
    *in_FS_OFFSET = uStack_28;
  }
  else {
    *piVar1 = 4;
    cVar3 = (**(code **)PTR_DAT_008fc698)();
    if (cVar3 == '\0') {
      *in_FS_OFFSET = uStack_28;
    }
    else {
      *piVar1 = 5;
      FUN_00703c04(0);
      DAT_008fa4f4 = 1;
      *piVar1 = 0;
      *in_FS_OFFSET = uStack_28;
    }
  }
LAB_006f8b61:
  puVar2 = puStack_14;
  *in_FS_OFFSET = local_1c;
  puStack_14 = &LAB_006f8b7e;
  puStack_18 = (undefined1 *)0x6f8b76;
  uVar4 = FUN_00405400(&libname,local_1c,puVar2);
  return (bool)uVar4;
}


// ====================================================================== //
// addr:      006f9470
// name:      SteamwrapInitiateGameConnection
// signature: DWS-native: function SteamwrapInitiateGameConnection(var authblob: pointer; maxauthblob: integer; const steamidgameserver: pointer; ipserver, portserver: integer; secure: boolean): integer
// body_size: 64
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapInitiateGameConnection(var authblob: pointer; maxauthblob: integer;
   const steamidgameserver: pointer; ipserver, portserver: integer; secure: boolean): integer */

int __stdcall
SteamwrapInitiateGameConnection
          (undefined **authblob,int maxauthblob,undefined *steamidgameserver,int ipserver,
          int portserver,bool secure)

{
  int iVar1;
  
  if (*(int *)PTR_DAT_008fc66c == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = (**(code **)PTR_DAT_008fc66c)();
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006fab84
// name:      SteamwrapInstallDLC
// signature: DWS-native: procedure SteamwrapInstallDLC(appid: integer)
// body_size: 31
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure SteamwrapInstallDLC(appid: integer) */

void __stdcall SteamwrapInstallDLC(int appid)

{
  if (*(int *)PTR_DAT_008fc7e0 != 0) {
    (**(code **)PTR_DAT_008fc7e0)();
  }
  return;
}


// ====================================================================== //
// addr:      006fac24
// name:      SteamwrapMarkContentCorrupt
// signature: DWS-native: function SteamwrapMarkContentCorrupt(ismissingfilesonly: boolean): boolean
// body_size: 35
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapMarkContentCorrupt(ismissingfilesonly: boolean): boolean */

bool __stdcall SteamwrapMarkContentCorrupt(bool ismissingfilesonly)

{
  undefined1 uVar1;
  
  if (*(int *)PTR_DAT_008fc9f0 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = (**(code **)PTR_DAT_008fc9f0)();
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006f91a0
// name:      SteamwrapOverlayNeedsPresent
// signature: DWS-native: function SteamwrapOverlayNeedsPresent: boolean
// body_size: 23
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapOverlayNeedsPresent: boolean */

bool __stdcall SteamwrapOverlayNeedsPresent(void)

{
  undefined1 uVar1;
  
  if (*(int *)PTR_DAT_008fccf8 != 0) {
    uVar1 = (**(code **)PTR_DAT_008fccf8)();
    return (bool)uVar1;
  }
  return false;
}


// ====================================================================== //
// addr:      006f8ccc
// name:      SteamwrapProgressCallbacks
// signature: DWS-native: procedure SteamwrapProgressCallbacks
// body_size: 29
// callers (0): (none)
// callees (2): FUN_006f415c, FUN_00704534
// ====================================================================== //


/* DWS-native: procedure SteamwrapProgressCallbacks */

void __stdcall SteamwrapProgressCallbacks(void)

{
  char cVar1;
  
  cVar1 = FUN_006f415c();
  if ((cVar1 != '\0') && (DAT_0090512c != 0)) {
    FUN_00704534(DAT_0090512c);
  }
  return;
}


// ====================================================================== //
// addr:      006fabc4
// name:      SteamwrapRequestAppProofOfPurchaseKey
// signature: DWS-native: procedure SteamwrapRequestAppProofOfPurchaseKey(appid: integer)
// body_size: 31
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure SteamwrapRequestAppProofOfPurchaseKey(appid: integer) */

void __stdcall SteamwrapRequestAppProofOfPurchaseKey(int appid)

{
  if (*(int *)PTR_DAT_008fc730 != 0) {
    (**(code **)PTR_DAT_008fc730)();
  }
  return;
}


// ====================================================================== //
// addr:      006f9858
// name:      SteamwrapRequestCurrentStats
// signature: DWS-native: function SteamwrapRequestCurrentStats: boolean
// body_size: 23
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapRequestCurrentStats: boolean */

bool __stdcall SteamwrapRequestCurrentStats(void)

{
  undefined1 uVar1;
  
  if (*(int *)PTR_DAT_008fc928 != 0) {
    uVar1 = (**(code **)PTR_DAT_008fc928)();
    return (bool)uVar1;
  }
  return false;
}


// ====================================================================== //
// addr:      006f97a0
// name:      SteamwrapRequestEncryptedAppTicket
// signature: DWS-native: procedure SteamwrapRequestEncryptedAppTicket(var datatoinclude: pointer; cdatatoinclude: integer; var steamapicall: pointer)
// body_size: 68
// callers (0): (none)
// callees (1): FUN_00402e7c
// ====================================================================== //


/* DWS-native: procedure SteamwrapRequestEncryptedAppTicket(var datatoinclude: pointer;
   cdatatoinclude: integer; var steamapicall: pointer) */

void __stdcall
SteamwrapRequestEncryptedAppTicket
          (undefined **datatoinclude,int cdatatoinclude,undefined **steamapicall)

{
  undefined4 *puVar1;
  undefined *puVar2;
  undefined4 uVar3;
  undefined4 extraout_EDX;
  
  if (*(int *)PTR_DAT_008fba40 != 0) {
    if (*steamapicall == (undefined *)0x0) {
      puVar2 = (undefined *)FUN_00402e7c(8);
      *steamapicall = puVar2;
    }
    uVar3 = (**(code **)PTR_DAT_008fba40)();
    puVar1 = (undefined4 *)*steamapicall;
    *puVar1 = uVar3;
    puVar1[1] = extraout_EDX;
  }
  return;
}


// ====================================================================== //
// addr:      006fa3f8
// name:      SteamwrapRequestGlobalAchievementPercentages
// signature: DWS-native: procedure SteamwrapRequestGlobalAchievementPercentages(var steamapicall: pointer)
// body_size: 55
// callers (0): (none)
// callees (1): FUN_00402e7c
// ====================================================================== //


/* DWS-native: procedure SteamwrapRequestGlobalAchievementPercentages(var steamapicall: pointer) */

void __stdcall SteamwrapRequestGlobalAchievementPercentages(undefined **steamapicall)

{
  undefined4 *puVar1;
  undefined *puVar2;
  undefined4 uVar3;
  undefined4 extraout_EDX;
  
  if (*(int *)PTR_DAT_008fc1d8 != 0) {
    if (*steamapicall == (undefined *)0x0) {
      puVar2 = (undefined *)FUN_00402e7c(8);
      *steamapicall = puVar2;
    }
    uVar3 = (**(code **)PTR_DAT_008fc1d8)();
    puVar1 = (undefined4 *)*steamapicall;
    *puVar1 = uVar3;
    puVar1[1] = extraout_EDX;
  }
  return;
}


// ====================================================================== //
// addr:      006fa4e0
// name:      SteamwrapRequestGlobalStats
// signature: DWS-native: procedure SteamwrapRequestGlobalStats(historydays: integer; var steamapicall: pointer)
// body_size: 60
// callers (0): (none)
// callees (1): FUN_00402e7c
// ====================================================================== //


/* DWS-native: procedure SteamwrapRequestGlobalStats(historydays: integer; var steamapicall:
   pointer) */

void __stdcall SteamwrapRequestGlobalStats(int historydays,undefined **steamapicall)

{
  undefined4 *puVar1;
  undefined *puVar2;
  undefined4 uVar3;
  undefined4 extraout_EDX;
  
  if (*(int *)PTR_DAT_008fc4ec != 0) {
    if (*steamapicall == (undefined *)0x0) {
      puVar2 = (undefined *)FUN_00402e7c(8);
      *steamapicall = puVar2;
    }
    uVar3 = (**(code **)PTR_DAT_008fc4ec)();
    puVar1 = (undefined4 *)*steamapicall;
    *puVar1 = uVar3;
    puVar1[1] = extraout_EDX;
  }
  return;
}


// ====================================================================== //
// addr:      006f9ddc
// name:      SteamwrapRequestUserStats
// signature: DWS-native: procedure SteamwrapRequestUserStats(const steamiduser: pointer; var steamapicall: pointer)
// body_size: 72
// callers (0): (none)
// callees (1): FUN_00402e7c
// ====================================================================== //


/* DWS-native: procedure SteamwrapRequestUserStats(const steamiduser: pointer; var steamapicall:
   pointer) */

void __stdcall SteamwrapRequestUserStats(undefined *steamiduser,undefined **steamapicall)

{
  undefined4 *puVar1;
  undefined *puVar2;
  undefined4 uVar3;
  undefined4 extraout_EDX;
  
  if ((*(int *)PTR_DAT_008fc630 != 0) && (steamiduser != (undefined *)0x0)) {
    if (*steamapicall == (undefined *)0x0) {
      puVar2 = (undefined *)FUN_00402e7c(8);
      *steamapicall = puVar2;
    }
    uVar3 = (**(code **)PTR_DAT_008fc630)();
    puVar1 = (undefined4 *)*steamapicall;
    *puVar1 = uVar3;
    puVar1[1] = extraout_EDX;
  }
  return;
}


// ====================================================================== //
// addr:      006fa008
// name:      SteamwrapResetAllStats
// signature: DWS-native: function SteamwrapResetAllStats(achievementstoo: boolean): boolean
// body_size: 35
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapResetAllStats(achievementstoo: boolean): boolean */

bool __stdcall SteamwrapResetAllStats(bool achievementstoo)

{
  undefined1 uVar1;
  
  if (*(int *)PTR_DAT_008fcc18 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = (**(code **)PTR_DAT_008fcc18)();
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006f8be0
// name:      SteamwrapRestartAppIfNecessary
// signature: DWS-native: function SteamwrapRestartAppIfNecessary(ownappid: integer): boolean
// body_size: 35
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapRestartAppIfNecessary(ownappid: integer): boolean */

bool __stdcall SteamwrapRestartAppIfNecessary(int ownappid)

{
  undefined1 uVar1;
  
  if (*(int *)PTR_DAT_008fbf74 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = (**(code **)PTR_DAT_008fbf74)();
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006f8cec
// name:      SteamwrapSetupCallbacks
// signature: DWS-native: procedure SteamwrapSetupCallbacks(index: integer; const addr: pointer)
// body_size: 41
// callers (0): (none)
// callees (2): FUN_006f415c, FUN_00704658
// ====================================================================== //


/* DWS-native: procedure SteamwrapSetupCallbacks(index: integer; const addr: pointer) */

void __stdcall SteamwrapSetupCallbacks(int index,undefined *addr)

{
  char cVar1;
  
  cVar1 = FUN_006f415c();
  if ((cVar1 != '\0') && (DAT_0090512c != 0)) {
    FUN_00704658(DAT_0090512c,index,addr);
  }
  return;
}


// ====================================================================== //
// addr:      006f91b8
// name:      SteamwrapShowGamepadTextInput
// signature: DWS-native: function SteamwrapShowGamepadTextInput(inputmode, lineinputmode: integer; description: string; charmax: integer; existingtext: string): boolean
// body_size: 122
// callers (0): (none)
// callees (3): FUN_00405400, FUN_004058b0, thunk_FUN_004058cc
// ====================================================================== //


/* DWS-native: function SteamwrapShowGamepadTextInput(inputmode, lineinputmode: integer;
   description: string; charmax: integer; existingtext: string): boolean */

bool __stdcall
SteamwrapShowGamepadTextInput
          (int inputmode,int lineinputmode,char *description,int charmax,char *existingtext)

{
  undefined1 *puVar1;
  undefined1 uVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x6f91c4;
  FUN_004058b0(description);
  puStack_c = (undefined1 *)0x6f91cc;
  FUN_004058b0(existingtext);
  puStack_10 = &LAB_006f9232;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  if (*(int *)PTR_DAT_008fbd24 != 0) {
    puStack_c = &stack0xfffffffc;
    thunk_FUN_004058cc(&existingtext);
    thunk_FUN_004058cc(&description);
    (**(code **)PTR_DAT_008fbd24)();
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006f9239;
  puStack_10 = (undefined1 *)0x6f9229;
  FUN_00405400(&description,uStack_14,puVar1);
  puStack_10 = (undefined1 *)0x6f9231;
  uVar2 = FUN_00405400(&existingtext);
  return (bool)uVar2;
}


// ====================================================================== //
// addr:      006f9580
// name:      SteamwrapStartVoiceRecording
// signature: DWS-native: procedure SteamwrapStartVoiceRecording
// body_size: 20
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure SteamwrapStartVoiceRecording */

void __stdcall SteamwrapStartVoiceRecording(void)

{
  if (*(int *)PTR_DAT_008fc7c8 != 0) {
    (**(code **)PTR_DAT_008fc7c8)();
  }
  return;
}


// ====================================================================== //
// addr:      006f9594
// name:      SteamwrapStopVoiceRecording
// signature: DWS-native: procedure SteamwrapStopVoiceRecording
// body_size: 20
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure SteamwrapStopVoiceRecording */

void __stdcall SteamwrapStopVoiceRecording(void)

{
  if (*(int *)PTR_DAT_008fc29c != 0) {
    (**(code **)PTR_DAT_008fc29c)();
  }
  return;
}


// ====================================================================== //
// addr:      006f9c1c
// name:      SteamwrapStoreStats
// signature: DWS-native: function SteamwrapStoreStats: boolean
// body_size: 23
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapStoreStats: boolean */

bool __stdcall SteamwrapStoreStats(void)

{
  undefined1 uVar1;
  
  if (*(int *)PTR_DAT_008fbd48 != 0) {
    uVar1 = (**(code **)PTR_DAT_008fbd48)();
    return (bool)uVar1;
  }
  return false;
}


// ====================================================================== //
// addr:      006f8c88
// name:      SteamwrapSubscribeCallbacks
// signature: DWS-native: procedure SteamwrapSubscribeCallbacks(enabled: boolean)
// body_size: 65
// callers (0): (none)
// callees (2): FUN_006f415c, FUN_00703cfc
// ====================================================================== //


/* DWS-native: procedure SteamwrapSubscribeCallbacks(enabled: boolean) */

void __stdcall SteamwrapSubscribeCallbacks(bool enabled)

{
  char cVar1;
  
  cVar1 = FUN_006f415c();
  if ((cVar1 != '\0') && (DAT_0090512c != 0)) {
    if (enabled) {
      FUN_00703cfc(DAT_0090512c,*(undefined4 *)(*(int *)PTR_DAT_008fc414 + 0x70));
    }
    else {
      FUN_00703cfc(DAT_0090512c,0);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006f94b0
// name:      SteamwrapTerminateGameConnection
// signature: DWS-native: procedure SteamwrapTerminateGameConnection(ipserver, portserver: integer)
// body_size: 38
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure SteamwrapTerminateGameConnection(ipserver, portserver: integer) */

void __stdcall SteamwrapTerminateGameConnection(int ipserver,int portserver)

{
  if (*(int *)PTR_DAT_008fbea4 != 0) {
    (**(code **)PTR_DAT_008fbea4)();
  }
  return;
}


// ====================================================================== //
// addr:      006f94d8
// name:      SteamwrapTrackAppUsageEvent
// signature: DWS-native: procedure SteamwrapTrackAppUsageEvent(const gameid: pointer; appusageevent: integer; extrainfo: string)
// body_size: 90
// callers (0): (none)
// callees (3): FUN_00405400, FUN_004058b0, thunk_FUN_004058cc
// ====================================================================== //


/* DWS-native: procedure SteamwrapTrackAppUsageEvent(const gameid: pointer; appusageevent: integer;
   extrainfo: string) */

void __stdcall SteamwrapTrackAppUsageEvent(undefined *gameid,int appusageevent,char *extrainfo)

{
  undefined1 *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = (undefined1 *)0x6f94e3;
  FUN_004058b0(extrainfo);
  puStack_c = &LAB_006f9532;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  puStack_8 = &stack0xfffffffc;
  if (*(int *)PTR_DAT_008fbb58 != 0) {
    puStack_8 = &stack0xfffffffc;
    thunk_FUN_004058cc(&extrainfo);
    (**(code **)PTR_DAT_008fbb58)();
  }
  puVar1 = puStack_8;
  *in_FS_OFFSET = uStack_10;
  puStack_8 = &LAB_006f9539;
  puStack_c = (undefined1 *)0x6f9531;
  FUN_00405400(&extrainfo,uStack_10,puVar1);
  return;
}


// ====================================================================== //
// addr:      006faba4
// name:      SteamwrapUninstallDLC
// signature: DWS-native: procedure SteamwrapUninstallDLC(appid: integer)
// body_size: 31
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure SteamwrapUninstallDLC(appid: integer) */

void __stdcall SteamwrapUninstallDLC(int appid)

{
  if (*(int *)PTR_DAT_008fc1d4 != 0) {
    (**(code **)PTR_DAT_008fc1d4)();
  }
  return;
}


// ====================================================================== //
// addr:      006f9a10
// name:      SteamwrapUpdateAvgRateStat
// signature: DWS-native: function SteamwrapUpdateAvgRateStat(name: string; countthissession, sessionlength: float): boolean
// body_size: 98
// callers (0): (none)
// callees (3): FUN_00405400, FUN_004058b0, thunk_FUN_004058cc
// ====================================================================== //


/* DWS-native: function SteamwrapUpdateAvgRateStat(name: string; countthissession, sessionlength:
   float): boolean */

bool __stdcall SteamwrapUpdateAvgRateStat(char *name,float countthissession,float sessionlength)

{
  undefined1 *puVar1;
  undefined1 uVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x6f9a1c;
  FUN_004058b0(name);
  puStack_10 = &LAB_006f9a72;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  if (*(int *)PTR_DAT_008fc6ec != 0) {
    puStack_c = &stack0xfffffffc;
    thunk_FUN_004058cc(&name);
    (**(code **)PTR_DAT_008fc6ec)();
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006f9a79;
  puStack_10 = (undefined1 *)0x6f9a71;
  uVar2 = FUN_00405400(&name,uStack_14,puVar1);
  return (bool)uVar2;
}


// ====================================================================== //
// addr:      006fa310
// name:      SteamwrapUploadLeaderboardScore
// signature: DWS-native: procedure SteamwrapUploadLeaderboardScore(const steamleaderboard: pointer; leaderboarduploadscoremethod: integer; score: integer; var scoredetails: integer; scoredetailscount: integer; var steamapicall: pointer)
// body_size: 88
// callers (0): (none)
// callees (1): FUN_00402e7c
// ====================================================================== //


/* DWS-native: procedure SteamwrapUploadLeaderboardScore(const steamleaderboard: pointer;
   leaderboarduploadscoremethod: integer; score: integer; var scoredetails: integer;
   scoredetailscount: integer; var steamapicall: pointer) */

void __stdcall
SteamwrapUploadLeaderboardScore
          (undefined *steamleaderboard,int leaderboarduploadscoremethod,int score,int *scoredetails,
          int scoredetailscount,undefined **steamapicall)

{
  undefined4 *puVar1;
  undefined *puVar2;
  undefined4 uVar3;
  undefined4 extraout_EDX;
  
  if ((*(int *)PTR_DAT_008fbdd0 != 0) && (steamleaderboard != (undefined *)0x0)) {
    if (*steamapicall == (undefined *)0x0) {
      puVar2 = (undefined *)FUN_00402e7c(8);
      *steamapicall = puVar2;
    }
    uVar3 = (**(code **)PTR_DAT_008fbdd0)();
    puVar1 = (undefined4 *)*steamapicall;
    *puVar1 = uVar3;
    puVar1[1] = extraout_EDX;
  }
  return;
}


// ====================================================================== //
// addr:      006f9728
// name:      SteamwrapUserHasLicenseForApp
// signature: DWS-native: function SteamwrapUserHasLicenseForApp(const steamid: pointer; appid: integer): integer
// body_size: 48
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapUserHasLicenseForApp(const steamid: pointer; appid: integer):
   integer */

int __stdcall SteamwrapUserHasLicenseForApp(undefined *steamid,int appid)

{
  uint uVar1;
  
  if (*(int *)PTR_DAT_008fc134 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = (**(code **)PTR_DAT_008fc134)();
    uVar1 = uVar1 & 0x7f;
  }
  return uVar1;
}


// ====================================================================== //
// addr:      006f8c54
// name:      SteamwrapWarningMessageHookToLog
// signature: DWS-native: procedure SteamwrapWarningMessageHookToLog(val: boolean)
// body_size: 52
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure SteamwrapWarningMessageHookToLog(val: boolean) */

void __stdcall SteamwrapWarningMessageHookToLog(bool val)

{
  if (*(int *)PTR_DAT_008fc858 == 0) {
    if (val) {
      (**(code **)PTR_DAT_008fc858)();
    }
    else {
      (**(code **)PTR_DAT_008fc858)();
    }
  }
  return;
}


// ====================================================================== //
// addr:      006f8c04
// name:      SteamwrapWriteMiniDump
// signature: DWS-native: procedure SteamwrapWriteMiniDump(structuredexceptioncode: integer; var exceptioninfo: pointer; buildid: integer)
// body_size: 43
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure SteamwrapWriteMiniDump(structuredexceptioncode: integer; var exceptioninfo:
   pointer; buildid: integer) */

void __stdcall
SteamwrapWriteMiniDump(int structuredexceptioncode,undefined **exceptioninfo,int buildid)

{
  if (*(int *)PTR_DAT_008fc37c != 0) {
    (**(code **)PTR_DAT_008fc37c)();
  }
  return;
}


