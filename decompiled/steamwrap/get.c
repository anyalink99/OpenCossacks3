// =============================================================== //
// Bucket: steamwrap/get
// Functions: 67
// =============================================================== //
//
// Table of contents:
//   SteamwrapGetAPICallFailureReason                             @ 006f90e8  body=44, callers=0
//   SteamwrapGetAPICallResult                                    @ 006f9114  body=59, callers=0
//   SteamwrapGetAccountIDFromSteamID                             @ 006f9400  body=23, callers=0
//   SteamwrapGetAccountInstanceFromSteamID                       @ 006f9418  body=23, callers=0
//   SteamwrapGetAccountTypeFromSteamID                           @ 006f9430  body=30, callers=0
//   SteamwrapGetAchievement                                      @ 006f9a80  body=89, callers=0
//   SteamwrapGetAchievementAchievedPercent                       @ 006fa478  body=89, callers=0
//   SteamwrapGetAchievementAndUnlockTime                         @ 006f9bb0  body=93, callers=0
//   SteamwrapGetAchievementDisplayAttribute                      @ 006f9c98  body=122, callers=0
//   SteamwrapGetAchievementIcon                                  @ 006f9c34  body=83, callers=0
//   SteamwrapGetAchievementName                                  @ 006f9da4  body=54, callers=0
//   SteamwrapGetAppID                                            @ 006f9080  body=23, callers=0
//   SteamwrapGetAppInstallDir                                    @ 006fac78  body=65, callers=0
//   SteamwrapGetAppOwner                                         @ 006face0  body=71, callers=0
//   SteamwrapGetAuthSessionTicket                                @ 006f967c  body=47, callers=0
//   SteamwrapGetAvailableGameLanguages                           @ 006faa68  body=49, callers=0
//   SteamwrapGetAvailableVoice                                   @ 006f95a8  body=48, callers=0
//   SteamwrapGetCallbacksAddr                                    @ 006f8d74  body=42, callers=0
//   SteamwrapGetCallbacksPtr                                     @ 006f8da0  body=42, callers=0
//   SteamwrapGetConnectedUniverse                                @ 006f8f84  body=49, callers=0
//   SteamwrapGetCurrentBatteryPower                              @ 006f9064  body=28, callers=0
//   SteamwrapGetCurrentBetaName                                  @ 006fabe4  body=61, callers=0
//   SteamwrapGetCurrentGameLanguage                              @ 006faa34  body=49, callers=0
//   SteamwrapGetDLCCount                                         @ 006fab20  body=23, callers=0
//   SteamwrapGetDLCDataByIndex                                   @ 006fab38  body=73, callers=0
//   SteamwrapGetDownloadedLeaderboardEntry                       @ 006fa2b8  body=88, callers=0
//   SteamwrapGetEarliestPurchaseUnixTime                         @ 006faae4  body=35, callers=0
//   SteamwrapGetEncryptedAppTicket                               @ 006f97e4  body=47, callers=0
//   SteamwrapGetEnteredGamepadTextInput                          @ 006f9258  body=89, callers=0
//   SteamwrapGetEnteredGamepadTextLength                         @ 006f9240  body=23, callers=0
//   SteamwrapGetGameBadgeLevel                                   @ 006f9814  body=41, callers=0
//   SteamwrapGetGlobalStatDouble                                 @ 006fa598  body=108, callers=0
//   SteamwrapGetGlobalStatHistoryDouble                          @ 006fa694  body=112, callers=0
//   SteamwrapGetGlobalStatHistoryInt64                           @ 006fa614  body=112, callers=0
//   SteamwrapGetGlobalStatInt64                                  @ 006fa51c  body=108, callers=0
//   SteamwrapGetIPCCallCount                                     @ 006f9150  body=23, callers=0
//   SteamwrapGetIPCountry                                        @ 006f8fd0  body=49, callers=0
//   SteamwrapGetImageRGBA                                        @ 006f9034  body=47, callers=0
//   SteamwrapGetImageSize                                        @ 006f9004  body=45, callers=0
//   SteamwrapGetInstalledDepots                                  @ 006fac48  body=45, callers=0
//   SteamwrapGetLaunchQueryParam                                 @ 006fad28  body=59, callers=0
//   SteamwrapGetLeaderboardDisplayType                           @ 006fa1d8  body=54, callers=0
//   SteamwrapGetLeaderboardEntryCount                            @ 006fa16c  body=50, callers=0
//   SteamwrapGetLeaderboardName                                  @ 006fa120  body=75, callers=0
//   SteamwrapGetLeaderboardSortMethod                            @ 006fa1a0  body=54, callers=0
//   SteamwrapGetMostAchievedAchievementInfo                      @ 006fa430  body=69, callers=0
//   SteamwrapGetNumAchievements                                  @ 006f9d8c  body=23, callers=0
//   SteamwrapGetNumberOfCurrentPlayers                           @ 006fa3c0  body=55, callers=0
//   SteamwrapGetPlayerSteamLevel                                 @ 006f9840  body=23, callers=0
//   SteamwrapGetProgressCallbacks                                @ 006f8dec  body=51, callers=0
//   SteamwrapGetSecondsSinceAppActive                            @ 006f8e48  body=23, callers=0
//   SteamwrapGetSecondsSinceComputerActive                       @ 006f8e60  body=23, callers=0
//   SteamwrapGetServerRealTime                                   @ 006f8fb8  body=23, callers=0
//   SteamwrapGetStatFloat                                        @ 006f98d8  body=89, callers=0
//   SteamwrapGetStatInt32                                        @ 006f9870  body=89, callers=0
//   SteamwrapGetSteamID                                          @ 006f93b8  body=71, callers=0
//   SteamwrapGetSteamIDAcc                                       @ 006f933c  body=121, callers=0
//   SteamwrapGetSteamUILanguage                                  @ 006f92c0  body=49, callers=0
//   SteamwrapGetSteamUser                                        @ 006f930c  body=23, callers=0
//   SteamwrapGetUniverseFromSteamID                              @ 006f9450  body=30, callers=0
//   SteamwrapGetUserAchievement                                  @ 006f9f14  body=105, callers=0
//   SteamwrapGetUserAchievementAndUnlockTime                     @ 006f9f8c  body=109, callers=0
//   SteamwrapGetUserDataFolder                                   @ 006f9540  body=61, callers=0
//   SteamwrapGetUserStatFloat                                    @ 006f9e9c  body=105, callers=0
//   SteamwrapGetUserStatInt32                                    @ 006f9e24  body=105, callers=0
//   SteamwrapGetVoice                                            @ 006f95d8  body=76, callers=0
//   SteamwrapGetVoiceOptimalSampleRate                           @ 006f9664  body=23, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006f90e8
// name:      SteamwrapGetAPICallFailureReason
// signature: DWS-native: function SteamwrapGetAPICallFailureReason(const steamapicall: pointer): integer
// body_size: 44
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapGetAPICallFailureReason(const steamapicall: pointer): integer */

int __stdcall SteamwrapGetAPICallFailureReason(undefined *steamapicall)

{
  char cVar1;
  int iVar2;
  
  if (*(int *)PTR_DAT_008fc568 == 0) {
    iVar2 = 0;
  }
  else {
    cVar1 = (**(code **)PTR_DAT_008fc568)();
    iVar2 = (int)cVar1;
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006f9114
// name:      SteamwrapGetAPICallResult
// signature: DWS-native: function SteamwrapGetAPICallResult(const steamapicall: pointer; var callback: pointer; ccallback, callbackexpected: integer; var failed: boolean): boolean
// body_size: 59
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapGetAPICallResult(const steamapicall: pointer; var callback:
   pointer; ccallback, callbackexpected: integer; var failed: boolean): boolean */

bool __stdcall
SteamwrapGetAPICallResult
          (undefined *steamapicall,undefined **callback,int ccallback,int callbackexpected,
          bool *failed)

{
  undefined1 uVar1;
  
  if (*(int *)PTR_DAT_008fcac8 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = (**(code **)PTR_DAT_008fcac8)();
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006f9400
// name:      SteamwrapGetAccountIDFromSteamID
// signature: DWS-native: function SteamwrapGetAccountIDFromSteamID(const steamid: pointer): integer
// body_size: 23
// callers (0): (none)
// callees (1): FUN_006ecbe8
// ====================================================================== //


/* DWS-native: function SteamwrapGetAccountIDFromSteamID(const steamid: pointer): integer */

int __stdcall SteamwrapGetAccountIDFromSteamID(undefined *steamid)

{
  int iVar1;
  
  if (steamid == (undefined *)0x0) {
    iVar1 = 0;
  }
  else {
    iVar1 = FUN_006ecbe8();
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006f9418
// name:      SteamwrapGetAccountInstanceFromSteamID
// signature: DWS-native: function SteamwrapGetAccountInstanceFromSteamID(const steamid: pointer): integer
// body_size: 23
// callers (0): (none)
// callees (1): FUN_006ecbec
// ====================================================================== //


/* DWS-native: function SteamwrapGetAccountInstanceFromSteamID(const steamid: pointer): integer */

int __stdcall SteamwrapGetAccountInstanceFromSteamID(undefined *steamid)

{
  int iVar1;
  
  if (steamid == (undefined *)0x0) {
    iVar1 = 0;
  }
  else {
    iVar1 = FUN_006ecbec();
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006f9430
// name:      SteamwrapGetAccountTypeFromSteamID
// signature: DWS-native: function SteamwrapGetAccountTypeFromSteamID(const steamid: pointer): integer
// body_size: 30
// callers (0): (none)
// callees (1): FUN_006ecc04
// ====================================================================== //


/* DWS-native: function SteamwrapGetAccountTypeFromSteamID(const steamid: pointer): integer */

int __stdcall SteamwrapGetAccountTypeFromSteamID(undefined *steamid)

{
  uint uVar1;
  
  if (steamid == (undefined *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_006ecc04(steamid);
    uVar1 = uVar1 & 0x7f;
  }
  return uVar1;
}


// ====================================================================== //
// addr:      006f9a80
// name:      SteamwrapGetAchievement
// signature: DWS-native: function SteamwrapGetAchievement(name: string; var achieved: boolean): boolean
// body_size: 89
// callers (0): (none)
// callees (3): FUN_00405400, FUN_004058b0, thunk_FUN_004058cc
// ====================================================================== //


/* DWS-native: function SteamwrapGetAchievement(name: string; var achieved: boolean): boolean */

bool __stdcall SteamwrapGetAchievement(char *name,bool *achieved)

{
  undefined1 *puVar1;
  undefined1 uVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x6f9a8c;
  FUN_004058b0(name);
  puStack_10 = &LAB_006f9ad9;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  if (*(int *)PTR_DAT_008fcc34 != 0) {
    puStack_c = &stack0xfffffffc;
    thunk_FUN_004058cc(&name);
    (**(code **)PTR_DAT_008fcc34)();
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006f9ae0;
  puStack_10 = (undefined1 *)0x6f9ad8;
  uVar2 = FUN_00405400(&name,uStack_14,puVar1);
  return (bool)uVar2;
}


// ====================================================================== //
// addr:      006fa478
// name:      SteamwrapGetAchievementAchievedPercent
// signature: DWS-native: function SteamwrapGetAchievementAchievedPercent(name: string; var percent: float): boolean
// body_size: 89
// callers (0): (none)
// callees (3): FUN_00405400, FUN_004058b0, thunk_FUN_004058cc
// ====================================================================== //


/* DWS-native: function SteamwrapGetAchievementAchievedPercent(name: string; var percent: float):
   boolean */

bool __stdcall SteamwrapGetAchievementAchievedPercent(char *name,float *percent)

{
  undefined1 *puVar1;
  undefined1 uVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x6fa484;
  FUN_004058b0(name);
  puStack_10 = &LAB_006fa4d1;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  if (*(int *)PTR_DAT_008fc3b8 != 0) {
    puStack_c = &stack0xfffffffc;
    thunk_FUN_004058cc(&name);
    (**(code **)PTR_DAT_008fc3b8)();
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006fa4d8;
  puStack_10 = (undefined1 *)0x6fa4d0;
  uVar2 = FUN_00405400(&name,uStack_14,puVar1);
  return (bool)uVar2;
}


// ====================================================================== //
// addr:      006f9bb0
// name:      SteamwrapGetAchievementAndUnlockTime
// signature: DWS-native: function SteamwrapGetAchievementAndUnlockTime(name: string; var achieved: boolean; var unlocktime: integer): boolean
// body_size: 93
// callers (0): (none)
// callees (3): FUN_00405400, FUN_004058b0, thunk_FUN_004058cc
// ====================================================================== //


/* DWS-native: function SteamwrapGetAchievementAndUnlockTime(name: string; var achieved: boolean;
   var unlocktime: integer): boolean */

bool __stdcall SteamwrapGetAchievementAndUnlockTime(char *name,bool *achieved,int *unlocktime)

{
  undefined1 *puVar1;
  undefined1 uVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x6f9bbc;
  FUN_004058b0(name);
  puStack_10 = &LAB_006f9c0d;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  if (*(int *)PTR_DAT_008fcdd0 != 0) {
    puStack_c = &stack0xfffffffc;
    thunk_FUN_004058cc(&name);
    (**(code **)PTR_DAT_008fcdd0)();
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006f9c14;
  puStack_10 = (undefined1 *)0x6f9c0c;
  uVar2 = FUN_00405400(&name,uStack_14,puVar1);
  return (bool)uVar2;
}


// ====================================================================== //
// addr:      006f9c98
// name:      SteamwrapGetAchievementDisplayAttribute
// signature: DWS-native: function SteamwrapGetAchievementDisplayAttribute(name, key: string): string
// body_size: 122
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405424, FUN_004055f8, FUN_004058b0, thunk_FUN_004058cc
// ====================================================================== //


/* DWS-native: function SteamwrapGetAchievementDisplayAttribute(name, key: string): string */

char * __stdcall SteamwrapGetAchievementDisplayAttribute(char *name,char *key)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  char *pcVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 in_stack_0000000c;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x6f9ca7;
  FUN_004058b0(key);
  puStack_c = (undefined1 *)0x6f9caf;
  FUN_004058b0(in_stack_0000000c);
  puStack_10 = &LAB_006f9d12;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  if (*(int *)PTR_DAT_008fcb90 == 0) {
    puStack_c = &stack0xfffffffc;
    FUN_00405400(name);
  }
  else {
    puStack_c = &stack0xfffffffc;
    thunk_FUN_004058cc(&stack0x0000000c);
    thunk_FUN_004058cc(&key);
    uVar2 = (**(code **)PTR_DAT_008fcb90)();
    FUN_004055f8(name,uVar2);
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006f9d19;
  puStack_10 = (undefined1 *)0x6f9d11;
  pcVar3 = (char *)FUN_00405424(&key,2,puVar1);
  return pcVar3;
}


// ====================================================================== //
// addr:      006f9c34
// name:      SteamwrapGetAchievementIcon
// signature: DWS-native: function SteamwrapGetAchievementIcon(name: string): integer
// body_size: 83
// callers (0): (none)
// callees (3): FUN_00405400, FUN_004058b0, thunk_FUN_004058cc
// ====================================================================== //


/* DWS-native: function SteamwrapGetAchievementIcon(name: string): integer */

int __stdcall SteamwrapGetAchievementIcon(char *name)

{
  undefined1 *puVar1;
  int iVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x6f9c40;
  FUN_004058b0(name);
  puStack_10 = &LAB_006f9c87;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  if (*(int *)PTR_DAT_008fc4b4 != 0) {
    puStack_c = &stack0xfffffffc;
    thunk_FUN_004058cc(&name);
    (**(code **)PTR_DAT_008fc4b4)();
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006f9c8e;
  puStack_10 = (undefined1 *)0x6f9c86;
  iVar2 = FUN_00405400(&name,uStack_14,puVar1);
  return iVar2;
}


// ====================================================================== //
// addr:      006f9da4
// name:      SteamwrapGetAchievementName
// signature: DWS-native: function SteamwrapGetAchievementName(achievement: integer): string
// body_size: 54
// callers (0): (none)
// callees (2): FUN_00405400, FUN_004055f8
// ====================================================================== //


/* DWS-native: function SteamwrapGetAchievementName(achievement: integer): string */

char * __stdcall SteamwrapGetAchievementName(int achievement)

{
  undefined4 uVar1;
  char *pcVar2;
  undefined4 in_stack_00000008;
  
  if (*(int *)PTR_DAT_008fc7e8 == 0) {
    pcVar2 = (char *)FUN_00405400(achievement);
  }
  else {
    uVar1 = (**(code **)PTR_DAT_008fc7e8)();
    pcVar2 = (char *)FUN_004055f8(achievement,uVar1,in_stack_00000008);
  }
  return pcVar2;
}


// ====================================================================== //
// addr:      006f9080
// name:      SteamwrapGetAppID
// signature: DWS-native: function SteamwrapGetAppID: integer
// body_size: 23
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapGetAppID: integer */

int __stdcall SteamwrapGetAppID(void)

{
  int iVar1;
  
  if (*(int *)PTR_DAT_008fc6d4 != 0) {
    iVar1 = (**(code **)PTR_DAT_008fc6d4)();
    return iVar1;
  }
  return 0;
}


// ====================================================================== //
// addr:      006fac78
// name:      SteamwrapGetAppInstallDir
// signature: DWS-native: function SteamwrapGetAppInstallDir(appid: integer; var folder: string; folderpbuffersize: integer): integer
// body_size: 65
// callers (0): (none)
// callees (2): FUN_00405a4c, thunk_FUN_004058cc
// ====================================================================== //


/* DWS-native: function SteamwrapGetAppInstallDir(appid: integer; var folder: string;
   folderpbuffersize: integer): integer */

int __stdcall SteamwrapGetAppInstallDir(int appid,char **folder,int folderpbuffersize)

{
  int iVar1;
  
  if (*(int *)PTR_DAT_008fc9d0 == 0) {
    iVar1 = 0;
  }
  else {
    FUN_00405a4c(folder,folderpbuffersize);
    thunk_FUN_004058cc(folder);
    iVar1 = (**(code **)PTR_DAT_008fc9d0)();
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006face0
// name:      SteamwrapGetAppOwner
// signature: DWS-native: procedure SteamwrapGetAppOwner(var steamid: pointer)
// body_size: 71
// callers (0): (none)
// callees (1): FUN_00402e7c
// ====================================================================== //


/* DWS-native: procedure SteamwrapGetAppOwner(var steamid: pointer) */

void __stdcall SteamwrapGetAppOwner(undefined **steamid)

{
  undefined4 *puVar1;
  undefined *puVar2;
  undefined4 local_c;
  undefined4 local_8;
  
  if (*(int *)PTR_DAT_008fbaa8 != 0) {
    if (*steamid == (undefined *)0x0) {
      puVar2 = (undefined *)FUN_00402e7c(8);
      *steamid = puVar2;
    }
    (**(code **)PTR_DAT_008fbaa8)();
    puVar1 = (undefined4 *)*steamid;
    *puVar1 = local_c;
    puVar1[1] = local_8;
  }
  return;
}


// ====================================================================== //
// addr:      006f967c
// name:      SteamwrapGetAuthSessionTicket
// signature: DWS-native: function SteamwrapGetAuthSessionTicket(var ticket: pointer; maxticket: integer; var cticket: integer): integer
// body_size: 47
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapGetAuthSessionTicket(var ticket: pointer; maxticket: integer; var
   cticket: integer): integer */

int __stdcall SteamwrapGetAuthSessionTicket(undefined **ticket,int maxticket,int *cticket)

{
  int iVar1;
  
  if (*(int *)PTR_DAT_008fc7a8 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = (**(code **)PTR_DAT_008fc7a8)();
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006faa68
// name:      SteamwrapGetAvailableGameLanguages
// signature: DWS-native: function SteamwrapGetAvailableGameLanguages: string
// body_size: 49
// callers (0): (none)
// callees (2): FUN_00405400, FUN_004055f8
// ====================================================================== //


/* DWS-native: function SteamwrapGetAvailableGameLanguages: string */

char * __stdcall SteamwrapGetAvailableGameLanguages(void)

{
  undefined4 uVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  if (*(int *)PTR_DAT_008fc318 == 0) {
    pcVar2 = (char *)FUN_00405400(in_stack_00000004);
  }
  else {
    uVar1 = (**(code **)PTR_DAT_008fc318)();
    pcVar2 = (char *)FUN_004055f8(in_stack_00000004,uVar1);
  }
  return pcVar2;
}


// ====================================================================== //
// addr:      006f95a8
// name:      SteamwrapGetAvailableVoice
// signature: DWS-native: function SteamwrapGetAvailableVoice(var compressed, cuncompressed: integer; uncompressedvoicedesiredsamplerate: integer): integer
// body_size: 48
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapGetAvailableVoice(var compressed, cuncompressed: integer;
   uncompressedvoicedesiredsamplerate: integer): integer */

int __stdcall
SteamwrapGetAvailableVoice(int *compressed,int cuncompressed,int uncompressedvoicedesiredsamplerate)

{
  uint uVar1;
  
  if (*(int *)PTR_DAT_008fc3e0 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = (**(code **)PTR_DAT_008fc3e0)();
    uVar1 = uVar1 & 0x7f;
  }
  return uVar1;
}


// ====================================================================== //
// addr:      006f8d74
// name:      SteamwrapGetCallbacksAddr
// signature: DWS-native: function SteamwrapGetCallbacksAddr(index: integer): integer
// body_size: 42
// callers (0): (none)
// callees (2): FUN_006f415c, FUN_00704758
// ====================================================================== //


/* DWS-native: function SteamwrapGetCallbacksAddr(index: integer): integer */

int __stdcall SteamwrapGetCallbacksAddr(int index)

{
  char cVar1;
  int iVar2;
  
  cVar1 = FUN_006f415c();
  if ((cVar1 == '\0') || (DAT_0090512c == 0)) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_00704758(DAT_0090512c,index);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006f8da0
// name:      SteamwrapGetCallbacksPtr
// signature: DWS-native: function SteamwrapGetCallbacksPtr(index: integer): pointer
// body_size: 42
// callers (0): (none)
// callees (2): FUN_006f415c, FUN_00704738
// ====================================================================== //


/* DWS-native: function SteamwrapGetCallbacksPtr(index: integer): pointer */

undefined * __stdcall SteamwrapGetCallbacksPtr(int index)

{
  char cVar1;
  undefined *puVar2;
  
  cVar1 = FUN_006f415c();
  if ((cVar1 == '\0') || (DAT_0090512c == 0)) {
    puVar2 = (undefined *)0x0;
  }
  else {
    puVar2 = (undefined *)FUN_00704738(DAT_0090512c,index);
  }
  return puVar2;
}


// ====================================================================== //
// addr:      006f8f84
// name:      SteamwrapGetConnectedUniverse
// signature: DWS-native: function SteamwrapGetConnectedUniverse: string
// body_size: 49
// callers (0): (none)
// callees (1): FUN_006f8e78
// ====================================================================== //


/* DWS-native: function SteamwrapGetConnectedUniverse: string */

char * __stdcall SteamwrapGetConnectedUniverse(void)

{
  undefined4 uVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  if (*(int *)PTR_DAT_008fcc1c == 0) {
    pcVar2 = (char *)FUN_006f8e78(0,in_stack_00000004);
  }
  else {
    uVar1 = (**(code **)PTR_DAT_008fcc1c)();
    pcVar2 = (char *)FUN_006f8e78(uVar1,in_stack_00000004);
  }
  return pcVar2;
}


// ====================================================================== //
// addr:      006f9064
// name:      SteamwrapGetCurrentBatteryPower
// signature: DWS-native: function SteamwrapGetCurrentBatteryPower: integer
// body_size: 28
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapGetCurrentBatteryPower: integer */

int __stdcall SteamwrapGetCurrentBatteryPower(void)

{
  uint uVar1;
  
  if (*(int *)PTR_DAT_008fcbc4 != 0) {
    uVar1 = (**(code **)PTR_DAT_008fcbc4)();
    return uVar1 & 0xff;
  }
  return 0;
}


// ====================================================================== //
// addr:      006fabe4
// name:      SteamwrapGetCurrentBetaName
// signature: DWS-native: function SteamwrapGetCurrentBetaName(var name: string; namepbuffersize: integer): boolean
// body_size: 61
// callers (0): (none)
// callees (2): FUN_00405a4c, thunk_FUN_004058cc
// ====================================================================== //


/* DWS-native: function SteamwrapGetCurrentBetaName(var name: string; namepbuffersize: integer):
   boolean */

bool __stdcall SteamwrapGetCurrentBetaName(char **name,int namepbuffersize)

{
  undefined1 uVar1;
  
  if (*(int *)PTR_DAT_008fc120 == 0) {
    uVar1 = 0;
  }
  else {
    FUN_00405a4c(name,namepbuffersize);
    thunk_FUN_004058cc(name);
    uVar1 = (**(code **)PTR_DAT_008fc120)();
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006faa34
// name:      SteamwrapGetCurrentGameLanguage
// signature: DWS-native: function SteamwrapGetCurrentGameLanguage: string
// body_size: 49
// callers (0): (none)
// callees (2): FUN_00405400, FUN_004055f8
// ====================================================================== //


/* DWS-native: function SteamwrapGetCurrentGameLanguage: string */

char * __stdcall SteamwrapGetCurrentGameLanguage(void)

{
  undefined4 uVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  if (*(int *)PTR_DAT_008fccf4 == 0) {
    pcVar2 = (char *)FUN_00405400(in_stack_00000004);
  }
  else {
    uVar1 = (**(code **)PTR_DAT_008fccf4)();
    pcVar2 = (char *)FUN_004055f8(in_stack_00000004,uVar1);
  }
  return pcVar2;
}


// ====================================================================== //
// addr:      006fab20
// name:      SteamwrapGetDLCCount
// signature: DWS-native: function SteamwrapGetDLCCount: integer
// body_size: 23
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapGetDLCCount: integer */

int __stdcall SteamwrapGetDLCCount(void)

{
  int iVar1;
  
  if (*(int *)PTR_DAT_008fc874 != 0) {
    iVar1 = (**(code **)PTR_DAT_008fc874)();
    return iVar1;
  }
  return 0;
}


// ====================================================================== //
// addr:      006fab38
// name:      SteamwrapGetDLCDataByIndex
// signature: DWS-native: function SteamwrapGetDLCDataByIndex(idlc: integer; var appid: integer; var isavailable: boolean; var name: string; namepbuffersize: integer): boolean
// body_size: 73
// callers (0): (none)
// callees (2): FUN_00405a4c, thunk_FUN_004058cc
// ====================================================================== //


/* DWS-native: function SteamwrapGetDLCDataByIndex(idlc: integer; var appid: integer; var
   isavailable: boolean; var name: string; namepbuffersize: integer): boolean */

bool __stdcall
SteamwrapGetDLCDataByIndex(int idlc,int *appid,bool *isavailable,char **name,int namepbuffersize)

{
  undefined1 uVar1;
  
  if (*(int *)PTR_DAT_008fc8c0 == 0) {
    uVar1 = 0;
  }
  else {
    FUN_00405a4c(name,namepbuffersize);
    thunk_FUN_004058cc(name);
    uVar1 = (**(code **)PTR_DAT_008fc8c0)();
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006fa2b8
// name:      SteamwrapGetDownloadedLeaderboardEntry
// signature: DWS-native: function SteamwrapGetDownloadedLeaderboardEntry(const steamleaderboardentries: pointer; index: integer; var leaderboardentry: pointer; var details: integer; detailsmax: integer): boolean
// body_size: 88
// callers (0): (none)
// callees (1): FUN_00402e7c
// ====================================================================== //


/* DWS-native: function SteamwrapGetDownloadedLeaderboardEntry(const steamleaderboardentries:
   pointer; index: integer; var leaderboardentry: pointer; var details: integer; detailsmax:
   integer): boolean */

bool __stdcall
SteamwrapGetDownloadedLeaderboardEntry
          (undefined *steamleaderboardentries,int index,undefined **leaderboardentry,int *details,
          int detailsmax)

{
  undefined1 uVar1;
  undefined *puVar2;
  
  if (*(int *)PTR_DAT_008fc6e8 == 0) {
    uVar1 = 0;
  }
  else if (steamleaderboardentries == (undefined *)0x0) {
    uVar1 = 0;
  }
  else {
    if (*leaderboardentry == (undefined *)0x0) {
      puVar2 = (undefined *)FUN_00402e7c(0x20);
      *leaderboardentry = puVar2;
    }
    uVar1 = (**(code **)PTR_DAT_008fc6e8)();
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006faae4
// name:      SteamwrapGetEarliestPurchaseUnixTime
// signature: DWS-native: function SteamwrapGetEarliestPurchaseUnixTime(appid: integer): integer
// body_size: 35
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapGetEarliestPurchaseUnixTime(appid: integer): integer */

int __stdcall SteamwrapGetEarliestPurchaseUnixTime(int appid)

{
  int iVar1;
  
  if (*(int *)PTR_DAT_008fbe28 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = (**(code **)PTR_DAT_008fbe28)();
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006f97e4
// name:      SteamwrapGetEncryptedAppTicket
// signature: DWS-native: function SteamwrapGetEncryptedAppTicket(var ticket: pointer; maxticket: integer; var cticket: integer): boolean
// body_size: 47
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapGetEncryptedAppTicket(var ticket: pointer; maxticket: integer; var
   cticket: integer): boolean */

bool __stdcall SteamwrapGetEncryptedAppTicket(undefined **ticket,int maxticket,int *cticket)

{
  undefined1 uVar1;
  
  if (*(int *)PTR_DAT_008fbb88 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = (**(code **)PTR_DAT_008fbb88)();
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006f9258
// name:      SteamwrapGetEnteredGamepadTextInput
// signature: DWS-native: function SteamwrapGetEnteredGamepadTextInput(text: string; ctext: integer): boolean
// body_size: 89
// callers (0): (none)
// callees (3): FUN_00405400, FUN_004058b0, thunk_FUN_004058cc
// ====================================================================== //


/* DWS-native: function SteamwrapGetEnteredGamepadTextInput(text: string; ctext: integer): boolean
    */

bool __stdcall SteamwrapGetEnteredGamepadTextInput(char *text,int ctext)

{
  undefined1 *puVar1;
  undefined1 uVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x6f9264;
  FUN_004058b0(text);
  puStack_10 = &LAB_006f92b1;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  if (*(int *)PTR_DAT_008fbfc0 != 0) {
    puStack_c = &stack0xfffffffc;
    thunk_FUN_004058cc(&text);
    (**(code **)PTR_DAT_008fbfc0)();
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006f92b8;
  puStack_10 = (undefined1 *)0x6f92b0;
  uVar2 = FUN_00405400(&text,uStack_14,puVar1);
  return (bool)uVar2;
}


// ====================================================================== //
// addr:      006f9240
// name:      SteamwrapGetEnteredGamepadTextLength
// signature: DWS-native: function SteamwrapGetEnteredGamepadTextLength: integer
// body_size: 23
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapGetEnteredGamepadTextLength: integer */

int __stdcall SteamwrapGetEnteredGamepadTextLength(void)

{
  int iVar1;
  
  if (*(int *)PTR_DAT_008fca44 != 0) {
    iVar1 = (**(code **)PTR_DAT_008fca44)();
    return iVar1;
  }
  return 0;
}


// ====================================================================== //
// addr:      006f9814
// name:      SteamwrapGetGameBadgeLevel
// signature: DWS-native: function SteamwrapGetGameBadgeLevel(series: integer; foil: boolean): integer
// body_size: 41
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapGetGameBadgeLevel(series: integer; foil: boolean): integer */

int __stdcall SteamwrapGetGameBadgeLevel(int series,bool foil)

{
  int iVar1;
  
  if (*(int *)PTR_DAT_008fba3c == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = (**(code **)PTR_DAT_008fba3c)();
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006fa598
// name:      SteamwrapGetGlobalStatDouble
// signature: DWS-native: function SteamwrapGetGlobalStatDouble(statname: string; var data: pointer): boolean
// body_size: 108
// callers (0): (none)
// callees (4): FUN_00402e7c, FUN_00405400, FUN_004058b0, thunk_FUN_004058cc
// ====================================================================== //


/* DWS-native: function SteamwrapGetGlobalStatDouble(statname: string; var data: pointer): boolean
    */

bool __stdcall SteamwrapGetGlobalStatDouble(char *statname,undefined **data)

{
  undefined **ppuVar1;
  undefined1 *puVar2;
  undefined1 uVar3;
  undefined *puVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  ppuVar1 = data;
  puStack_c = (undefined1 *)0x6fa5a7;
  FUN_004058b0(statname);
  puStack_10 = &LAB_006fa604;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  if (*(int *)PTR_DAT_008fccd8 != 0) {
    puStack_c = &stack0xfffffffc;
    if (*ppuVar1 == (undefined *)0x0) {
      puStack_c = &stack0xfffffffc;
      puVar4 = (undefined *)FUN_00402e7c(8);
      *ppuVar1 = puVar4;
    }
    thunk_FUN_004058cc(&statname);
    (**(code **)PTR_DAT_008fccd8)();
  }
  puVar2 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006fa60b;
  puStack_10 = (undefined1 *)0x6fa603;
  uVar3 = FUN_00405400(&statname,uStack_14,puVar2);
  return (bool)uVar3;
}


// ====================================================================== //
// addr:      006fa694
// name:      SteamwrapGetGlobalStatHistoryDouble
// signature: DWS-native: function SteamwrapGetGlobalStatHistoryDouble(statname: string; var data: pointer; cdata: integer): integer
// body_size: 112
// callers (0): (none)
// callees (4): FUN_00402e7c, FUN_00405400, FUN_004058b0, thunk_FUN_004058cc
// ====================================================================== //


/* DWS-native: function SteamwrapGetGlobalStatHistoryDouble(statname: string; var data: pointer;
   cdata: integer): integer */

int __stdcall SteamwrapGetGlobalStatHistoryDouble(char *statname,undefined **data,int cdata)

{
  undefined **ppuVar1;
  undefined1 *puVar2;
  undefined *puVar3;
  int iVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  ppuVar1 = data;
  puStack_c = (undefined1 *)0x6fa6a3;
  FUN_004058b0(statname);
  puStack_10 = &LAB_006fa704;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  if (*(int *)PTR_DAT_008fc124 != 0) {
    puStack_c = &stack0xfffffffc;
    if (*ppuVar1 == (undefined *)0x0) {
      puStack_c = &stack0xfffffffc;
      puVar3 = (undefined *)FUN_00402e7c(8);
      *ppuVar1 = puVar3;
    }
    thunk_FUN_004058cc(&statname);
    (**(code **)PTR_DAT_008fc124)();
  }
  puVar2 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006fa70b;
  puStack_10 = (undefined1 *)0x6fa703;
  iVar4 = FUN_00405400(&statname,uStack_14,puVar2);
  return iVar4;
}


// ====================================================================== //
// addr:      006fa614
// name:      SteamwrapGetGlobalStatHistoryInt64
// signature: DWS-native: function SteamwrapGetGlobalStatHistoryInt64(statname: string; var data: pointer; cdata: integer): integer
// body_size: 112
// callers (0): (none)
// callees (4): FUN_00402e7c, FUN_00405400, FUN_004058b0, thunk_FUN_004058cc
// ====================================================================== //


/* DWS-native: function SteamwrapGetGlobalStatHistoryInt64(statname: string; var data: pointer;
   cdata: integer): integer */

int __stdcall SteamwrapGetGlobalStatHistoryInt64(char *statname,undefined **data,int cdata)

{
  undefined **ppuVar1;
  undefined1 *puVar2;
  undefined *puVar3;
  int iVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  ppuVar1 = data;
  puStack_c = (undefined1 *)0x6fa623;
  FUN_004058b0(statname);
  puStack_10 = &LAB_006fa684;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  if (*(int *)PTR_DAT_008fbb20 != 0) {
    puStack_c = &stack0xfffffffc;
    if (*ppuVar1 == (undefined *)0x0) {
      puStack_c = &stack0xfffffffc;
      puVar3 = (undefined *)FUN_00402e7c(8);
      *ppuVar1 = puVar3;
    }
    thunk_FUN_004058cc(&statname);
    (**(code **)PTR_DAT_008fbb20)();
  }
  puVar2 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006fa68b;
  puStack_10 = (undefined1 *)0x6fa683;
  iVar4 = FUN_00405400(&statname,uStack_14,puVar2);
  return iVar4;
}


// ====================================================================== //
// addr:      006fa51c
// name:      SteamwrapGetGlobalStatInt64
// signature: DWS-native: function SteamwrapGetGlobalStatInt64(statname: string; var data: pointer): boolean
// body_size: 108
// callers (0): (none)
// callees (4): FUN_00402e7c, FUN_00405400, FUN_004058b0, thunk_FUN_004058cc
// ====================================================================== //


/* DWS-native: function SteamwrapGetGlobalStatInt64(statname: string; var data: pointer): boolean */

bool __stdcall SteamwrapGetGlobalStatInt64(char *statname,undefined **data)

{
  undefined **ppuVar1;
  undefined1 *puVar2;
  undefined1 uVar3;
  undefined *puVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  ppuVar1 = data;
  puStack_c = (undefined1 *)0x6fa52b;
  FUN_004058b0(statname);
  puStack_10 = &LAB_006fa588;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  if (*(int *)PTR_DAT_008fc684 != 0) {
    puStack_c = &stack0xfffffffc;
    if (*ppuVar1 == (undefined *)0x0) {
      puStack_c = &stack0xfffffffc;
      puVar4 = (undefined *)FUN_00402e7c(8);
      *ppuVar1 = puVar4;
    }
    thunk_FUN_004058cc(&statname);
    (**(code **)PTR_DAT_008fc684)();
  }
  puVar2 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006fa58f;
  puStack_10 = (undefined1 *)0x6fa587;
  uVar3 = FUN_00405400(&statname,uStack_14,puVar2);
  return (bool)uVar3;
}


// ====================================================================== //
// addr:      006f9150
// name:      SteamwrapGetIPCCallCount
// signature: DWS-native: function SteamwrapGetIPCCallCount: integer
// body_size: 23
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapGetIPCCallCount: integer */

int __stdcall SteamwrapGetIPCCallCount(void)

{
  int iVar1;
  
  if (*(int *)PTR_DAT_008fc378 != 0) {
    iVar1 = (**(code **)PTR_DAT_008fc378)();
    return iVar1;
  }
  return 0;
}


// ====================================================================== //
// addr:      006f8fd0
// name:      SteamwrapGetIPCountry
// signature: DWS-native: function SteamwrapGetIPCountry: string
// body_size: 49
// callers (0): (none)
// callees (2): FUN_00405400, FUN_004055f8
// ====================================================================== //


/* DWS-native: function SteamwrapGetIPCountry: string */

char * __stdcall SteamwrapGetIPCountry(void)

{
  undefined4 uVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  if (*(int *)PTR_DAT_008fc734 == 0) {
    pcVar2 = (char *)FUN_00405400(in_stack_00000004);
  }
  else {
    uVar1 = (**(code **)PTR_DAT_008fc734)();
    pcVar2 = (char *)FUN_004055f8(in_stack_00000004,uVar1);
  }
  return pcVar2;
}


// ====================================================================== //
// addr:      006f9034
// name:      SteamwrapGetImageRGBA
// signature: DWS-native: function SteamwrapGetImageRGBA(image: integer; var dest: pointer; destbuffersize: integer): boolean
// body_size: 47
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapGetImageRGBA(image: integer; var dest: pointer; destbuffersize:
   integer): boolean */

bool __stdcall SteamwrapGetImageRGBA(int image,undefined **dest,int destbuffersize)

{
  undefined1 uVar1;
  
  if (*(int *)PTR_DAT_008fbdc0 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = (**(code **)PTR_DAT_008fbdc0)();
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006f9004
// name:      SteamwrapGetImageSize
// signature: DWS-native: function SteamwrapGetImageSize(image: integer; var width, height: integer): boolean
// body_size: 45
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapGetImageSize(image: integer; var width, height: integer): boolean
    */

bool __stdcall SteamwrapGetImageSize(int image,int *width,int height)

{
  undefined1 uVar1;
  
  if (*(int *)PTR_DAT_008fc2c4 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = (**(code **)PTR_DAT_008fc2c4)();
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006fac48
// name:      SteamwrapGetInstalledDepots
// signature: DWS-native: function SteamwrapGetInstalledDepots(appid: integer; var depots: integer; maxdepots: integer): integer
// body_size: 45
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapGetInstalledDepots(appid: integer; var depots: integer; maxdepots:
   integer): integer */

int __stdcall SteamwrapGetInstalledDepots(int appid,int *depots,int maxdepots)

{
  int iVar1;
  
  if (*(int *)PTR_DAT_008fc828 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = (**(code **)PTR_DAT_008fc828)();
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006fad28
// name:      SteamwrapGetLaunchQueryParam
// signature: DWS-native: function SteamwrapGetLaunchQueryParam(var key: string): string
// body_size: 59
// callers (0): (none)
// callees (3): FUN_00405400, FUN_004055f8, thunk_FUN_004058cc
// ====================================================================== //


/* DWS-native: function SteamwrapGetLaunchQueryParam(var key: string): string */

char * __stdcall SteamwrapGetLaunchQueryParam(char **key)

{
  undefined4 uVar1;
  undefined4 uVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  if (*(int *)PTR_DAT_008fc51c == 0) {
    pcVar3 = (char *)FUN_00405400(key);
  }
  else {
    uVar1 = thunk_FUN_004058cc(in_stack_00000008);
    uVar2 = (**(code **)PTR_DAT_008fc51c)();
    pcVar3 = (char *)FUN_004055f8(key,uVar2,uVar1);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006fa1d8
// name:      SteamwrapGetLeaderboardDisplayType
// signature: DWS-native: function SteamwrapGetLeaderboardDisplayType(const steamleaderboard: pointer): integer
// body_size: 54
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapGetLeaderboardDisplayType(const steamleaderboard: pointer): integer
    */

int __stdcall SteamwrapGetLeaderboardDisplayType(undefined *steamleaderboard)

{
  uint uVar1;
  
  if (*(int *)PTR_DAT_008fc48c == 0) {
    uVar1 = 0;
  }
  else if (steamleaderboard == (undefined *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = (**(code **)PTR_DAT_008fc48c)();
    uVar1 = uVar1 & 0x7f;
  }
  return uVar1;
}


// ====================================================================== //
// addr:      006fa16c
// name:      SteamwrapGetLeaderboardEntryCount
// signature: DWS-native: function SteamwrapGetLeaderboardEntryCount(const steamleaderboard: pointer): integer
// body_size: 50
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapGetLeaderboardEntryCount(const steamleaderboard: pointer): integer
    */

int __stdcall SteamwrapGetLeaderboardEntryCount(undefined *steamleaderboard)

{
  int iVar1;
  
  if (*(int *)PTR_DAT_008fba10 == 0) {
    iVar1 = 0;
  }
  else if (steamleaderboard == (undefined *)0x0) {
    iVar1 = 0;
  }
  else {
    iVar1 = (**(code **)PTR_DAT_008fba10)();
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006fa120
// name:      SteamwrapGetLeaderboardName
// signature: DWS-native: function SteamwrapGetLeaderboardName(const steamleaderboard: pointer): string
// body_size: 75
// callers (0): (none)
// callees (2): FUN_00405400, FUN_004055f8
// ====================================================================== //


/* DWS-native: function SteamwrapGetLeaderboardName(const steamleaderboard: pointer): string */

char * __stdcall SteamwrapGetLeaderboardName(undefined *steamleaderboard)

{
  char *pcVar1;
  undefined4 uVar2;
  int in_stack_00000008;
  
  if (*(int *)PTR_DAT_008fbddc == 0) {
    pcVar1 = (char *)FUN_00405400(steamleaderboard);
  }
  else if (in_stack_00000008 == 0) {
    pcVar1 = (char *)FUN_00405400(steamleaderboard);
  }
  else {
    uVar2 = (**(code **)PTR_DAT_008fbddc)();
    pcVar1 = (char *)FUN_004055f8(steamleaderboard,uVar2);
  }
  return pcVar1;
}


// ====================================================================== //
// addr:      006fa1a0
// name:      SteamwrapGetLeaderboardSortMethod
// signature: DWS-native: function SteamwrapGetLeaderboardSortMethod(const steamleaderboard: pointer): integer
// body_size: 54
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapGetLeaderboardSortMethod(const steamleaderboard: pointer): integer
    */

int __stdcall SteamwrapGetLeaderboardSortMethod(undefined *steamleaderboard)

{
  uint uVar1;
  
  if (*(int *)PTR_DAT_008fcd24 == 0) {
    uVar1 = 0;
  }
  else if (steamleaderboard == (undefined *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = (**(code **)PTR_DAT_008fcd24)();
    uVar1 = uVar1 & 0x7f;
  }
  return uVar1;
}


// ====================================================================== //
// addr:      006fa430
// name:      SteamwrapGetMostAchievedAchievementInfo
// signature: DWS-native: function SteamwrapGetMostAchievedAchievementInfo(var name: string; namebuflen: integer; var percent: float; var achieved: boolean): integer
// body_size: 69
// callers (0): (none)
// callees (2): FUN_00405a4c, thunk_FUN_004058cc
// ====================================================================== //


/* DWS-native: function SteamwrapGetMostAchievedAchievementInfo(var name: string; namebuflen:
   integer; var percent: float; var achieved: boolean): integer */

int __stdcall
SteamwrapGetMostAchievedAchievementInfo(char **name,int namebuflen,float *percent,bool *achieved)

{
  int iVar1;
  
  if (*(int *)PTR_DAT_008fcbc0 == 0) {
    iVar1 = 0;
  }
  else {
    FUN_00405a4c(name,namebuflen);
    thunk_FUN_004058cc(name);
    iVar1 = (**(code **)PTR_DAT_008fcbc0)();
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006f9d8c
// name:      SteamwrapGetNumAchievements
// signature: DWS-native: function SteamwrapGetNumAchievements: integer
// body_size: 23
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapGetNumAchievements: integer */

int __stdcall SteamwrapGetNumAchievements(void)

{
  int iVar1;
  
  if (*(int *)PTR_DAT_008fc2f8 != 0) {
    iVar1 = (**(code **)PTR_DAT_008fc2f8)();
    return iVar1;
  }
  return 0;
}


// ====================================================================== //
// addr:      006fa3c0
// name:      SteamwrapGetNumberOfCurrentPlayers
// signature: DWS-native: procedure SteamwrapGetNumberOfCurrentPlayers(var steamapicall: pointer)
// body_size: 55
// callers (0): (none)
// callees (1): FUN_00402e7c
// ====================================================================== //


/* DWS-native: procedure SteamwrapGetNumberOfCurrentPlayers(var steamapicall: pointer) */

void __stdcall SteamwrapGetNumberOfCurrentPlayers(undefined **steamapicall)

{
  undefined4 *puVar1;
  undefined *puVar2;
  undefined4 uVar3;
  undefined4 extraout_EDX;
  
  if (*(int *)PTR_DAT_008fc3dc != 0) {
    if (*steamapicall == (undefined *)0x0) {
      puVar2 = (undefined *)FUN_00402e7c(8);
      *steamapicall = puVar2;
    }
    uVar3 = (**(code **)PTR_DAT_008fc3dc)();
    puVar1 = (undefined4 *)*steamapicall;
    *puVar1 = uVar3;
    puVar1[1] = extraout_EDX;
  }
  return;
}


// ====================================================================== //
// addr:      006f9840
// name:      SteamwrapGetPlayerSteamLevel
// signature: DWS-native: function SteamwrapGetPlayerSteamLevel: integer
// body_size: 23
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapGetPlayerSteamLevel: integer */

int __stdcall SteamwrapGetPlayerSteamLevel(void)

{
  int iVar1;
  
  if (*(int *)PTR_DAT_008fc988 != 0) {
    iVar1 = (**(code **)PTR_DAT_008fc988)();
    return iVar1;
  }
  return 0;
}


// ====================================================================== //
// addr:      006f8dec
// name:      SteamwrapGetProgressCallbacks
// signature: DWS-native: function SteamwrapGetProgressCallbacks: string
// body_size: 51
// callers (0): (none)
// callees (3): FUN_00405400, FUN_006f415c, FUN_00703ca8
// ====================================================================== //


/* DWS-native: function SteamwrapGetProgressCallbacks: string */

char * __stdcall SteamwrapGetProgressCallbacks(void)

{
  char cVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  cVar1 = FUN_006f415c();
  if ((cVar1 == '\0') || (DAT_0090512c == 0)) {
    pcVar2 = (char *)FUN_00405400(in_stack_00000004);
  }
  else {
    pcVar2 = (char *)FUN_00703ca8(DAT_0090512c,in_stack_00000004);
  }
  return pcVar2;
}


// ====================================================================== //
// addr:      006f8e48
// name:      SteamwrapGetSecondsSinceAppActive
// signature: DWS-native: function SteamwrapGetSecondsSinceAppActive: integer
// body_size: 23
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapGetSecondsSinceAppActive: integer */

int __stdcall SteamwrapGetSecondsSinceAppActive(void)

{
  int iVar1;
  
  if (*(int *)PTR_DAT_008fc068 != 0) {
    iVar1 = (**(code **)PTR_DAT_008fc068)();
    return iVar1;
  }
  return 0;
}


// ====================================================================== //
// addr:      006f8e60
// name:      SteamwrapGetSecondsSinceComputerActive
// signature: DWS-native: function SteamwrapGetSecondsSinceComputerActive: integer
// body_size: 23
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapGetSecondsSinceComputerActive: integer */

int __stdcall SteamwrapGetSecondsSinceComputerActive(void)

{
  int iVar1;
  
  if (*(int *)PTR_DAT_008fc064 != 0) {
    iVar1 = (**(code **)PTR_DAT_008fc064)();
    return iVar1;
  }
  return 0;
}


// ====================================================================== //
// addr:      006f8fb8
// name:      SteamwrapGetServerRealTime
// signature: DWS-native: function SteamwrapGetServerRealTime: integer
// body_size: 23
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapGetServerRealTime: integer */

int __stdcall SteamwrapGetServerRealTime(void)

{
  int iVar1;
  
  if (*(int *)PTR_DAT_008fc31c != 0) {
    iVar1 = (**(code **)PTR_DAT_008fc31c)();
    return iVar1;
  }
  return 0;
}


// ====================================================================== //
// addr:      006f98d8
// name:      SteamwrapGetStatFloat
// signature: DWS-native: function SteamwrapGetStatFloat(name: string; var data: float): boolean
// body_size: 89
// callers (0): (none)
// callees (3): FUN_00405400, FUN_004058b0, thunk_FUN_004058cc
// ====================================================================== //


/* DWS-native: function SteamwrapGetStatFloat(name: string; var data: float): boolean */

bool __stdcall SteamwrapGetStatFloat(char *name,float *data)

{
  undefined1 *puVar1;
  undefined1 uVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x6f98e4;
  FUN_004058b0(name);
  puStack_10 = &LAB_006f9931;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  if (*(int *)PTR_DAT_008fc924 != 0) {
    puStack_c = &stack0xfffffffc;
    thunk_FUN_004058cc(&name);
    (**(code **)PTR_DAT_008fc924)();
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006f9938;
  puStack_10 = (undefined1 *)0x6f9930;
  uVar2 = FUN_00405400(&name,uStack_14,puVar1);
  return (bool)uVar2;
}


// ====================================================================== //
// addr:      006f9870
// name:      SteamwrapGetStatInt32
// signature: DWS-native: function SteamwrapGetStatInt32(name: string; var data: integer): boolean
// body_size: 89
// callers (0): (none)
// callees (3): FUN_00405400, FUN_004058b0, thunk_FUN_004058cc
// ====================================================================== //


/* DWS-native: function SteamwrapGetStatInt32(name: string; var data: integer): boolean */

bool __stdcall SteamwrapGetStatInt32(char *name,int *data)

{
  undefined1 *puVar1;
  undefined1 uVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x6f987c;
  FUN_004058b0(name);
  puStack_10 = &LAB_006f98c9;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  if (*(int *)PTR_DAT_008fc0c0 != 0) {
    puStack_c = &stack0xfffffffc;
    thunk_FUN_004058cc(&name);
    (**(code **)PTR_DAT_008fc0c0)();
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006f98d0;
  puStack_10 = (undefined1 *)0x6f98c8;
  uVar2 = FUN_00405400(&name,uStack_14,puVar1);
  return (bool)uVar2;
}


// ====================================================================== //
// addr:      006f93b8
// name:      SteamwrapGetSteamID
// signature: DWS-native: procedure SteamwrapGetSteamID(var steamid: pointer)
// body_size: 71
// callers (0): (none)
// callees (1): FUN_00402e7c
// ====================================================================== //


/* DWS-native: procedure SteamwrapGetSteamID(var steamid: pointer) */

void __stdcall SteamwrapGetSteamID(undefined **steamid)

{
  undefined4 *puVar1;
  undefined *puVar2;
  undefined4 local_c;
  undefined4 local_8;
  
  if (*(int *)PTR_DAT_008fba70 != 0) {
    if (*steamid == (undefined *)0x0) {
      puVar2 = (undefined *)FUN_00402e7c(8);
      *steamid = puVar2;
    }
    (**(code **)PTR_DAT_008fba70)();
    puVar1 = (undefined4 *)*steamid;
    *puVar1 = local_c;
    puVar1[1] = local_8;
  }
  return;
}


// ====================================================================== //
// addr:      006f933c
// name:      SteamwrapGetSteamIDAcc
// signature: DWS-native: procedure SteamwrapGetSteamIDAcc(var accountid, accountinstance, accounttype, universe: integer)
// body_size: 121
// callers (0): (none)
// callees (4): FUN_006ecbe8, FUN_006ecbec, FUN_006ecc04, FUN_006ecc0c
// ====================================================================== //


/* DWS-native: procedure SteamwrapGetSteamIDAcc(var accountid, accountinstance, accounttype,
   universe: integer) */

void __stdcall
SteamwrapGetSteamIDAcc(int *accountid,int accountinstance,int accounttype,int universe)

{
  int iVar1;
  undefined4 uVar2;
  uint uVar3;
  undefined1 local_c [8];
  
  if (*(int *)PTR_DAT_008fba70 == 0) {
    *accountid = 0;
    *(undefined4 *)accountinstance = 0;
    *(undefined4 *)accounttype = 0;
    *(undefined4 *)universe = 0;
  }
  else {
    (**(code **)PTR_DAT_008fba70)();
    iVar1 = FUN_006ecbe8(local_c);
    *accountid = iVar1;
    uVar2 = FUN_006ecbec(local_c);
    *(undefined4 *)accountinstance = uVar2;
    uVar3 = FUN_006ecc04(local_c);
    *(uint *)accounttype = uVar3 & 0x7f;
    uVar3 = FUN_006ecc0c(local_c);
    *(uint *)universe = uVar3 & 0x7f;
  }
  return;
}


// ====================================================================== //
// addr:      006f92c0
// name:      SteamwrapGetSteamUILanguage
// signature: DWS-native: function SteamwrapGetSteamUILanguage: string
// body_size: 49
// callers (0): (none)
// callees (2): FUN_00405400, FUN_004055f8
// ====================================================================== //


/* DWS-native: function SteamwrapGetSteamUILanguage: string */

char * __stdcall SteamwrapGetSteamUILanguage(void)

{
  undefined4 uVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  if (*(int *)PTR_DAT_008fbd20 == 0) {
    pcVar2 = (char *)FUN_00405400(in_stack_00000004);
  }
  else {
    uVar1 = (**(code **)PTR_DAT_008fbd20)();
    pcVar2 = (char *)FUN_004055f8(in_stack_00000004,uVar1);
  }
  return pcVar2;
}


// ====================================================================== //
// addr:      006f930c
// name:      SteamwrapGetSteamUser
// signature: DWS-native: function SteamwrapGetSteamUser: integer
// body_size: 23
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapGetSteamUser: integer */

int __stdcall SteamwrapGetSteamUser(void)

{
  int iVar1;
  
  if (*(int *)PTR_DAT_008fbd38 != 0) {
    iVar1 = (**(code **)PTR_DAT_008fbd38)();
    return iVar1;
  }
  return 0;
}


// ====================================================================== //
// addr:      006f9450
// name:      SteamwrapGetUniverseFromSteamID
// signature: DWS-native: function SteamwrapGetUniverseFromSteamID(const steamid: pointer): integer
// body_size: 30
// callers (0): (none)
// callees (1): FUN_006ecc0c
// ====================================================================== //


/* DWS-native: function SteamwrapGetUniverseFromSteamID(const steamid: pointer): integer */

int __stdcall SteamwrapGetUniverseFromSteamID(undefined *steamid)

{
  uint uVar1;
  
  if (steamid == (undefined *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_006ecc0c(steamid);
    uVar1 = uVar1 & 0x7f;
  }
  return uVar1;
}


// ====================================================================== //
// addr:      006f9f14
// name:      SteamwrapGetUserAchievement
// signature: DWS-native: function SteamwrapGetUserAchievement(const steamiduser: pointer; name: string; var achieved: boolean): boolean
// body_size: 105
// callers (0): (none)
// callees (3): FUN_00405400, FUN_004058b0, thunk_FUN_004058cc
// ====================================================================== //


/* DWS-native: function SteamwrapGetUserAchievement(const steamiduser: pointer; name: string; var
   achieved: boolean): boolean */

bool __stdcall SteamwrapGetUserAchievement(undefined *steamiduser,char *name,bool *achieved)

{
  undefined1 *puVar1;
  undefined1 uVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x6f9f23;
  FUN_004058b0(name);
  puStack_10 = &LAB_006f9f7d;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  if ((*(int *)PTR_DAT_008fc8ac != 0) &&
     (puStack_c = &stack0xfffffffc, steamiduser != (undefined *)0x0)) {
    puStack_c = &stack0xfffffffc;
    thunk_FUN_004058cc(&name);
    (**(code **)PTR_DAT_008fc8ac)();
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006f9f84;
  puStack_10 = (undefined1 *)0x6f9f7c;
  uVar2 = FUN_00405400(&name,uStack_14,puVar1);
  return (bool)uVar2;
}


// ====================================================================== //
// addr:      006f9f8c
// name:      SteamwrapGetUserAchievementAndUnlockTime
// signature: DWS-native: function SteamwrapGetUserAchievementAndUnlockTime(const steamiduser: pointer; name: string; var achieved: boolean; var unlocktime: integer): boolean
// body_size: 109
// callers (0): (none)
// callees (3): FUN_00405400, FUN_004058b0, thunk_FUN_004058cc
// ====================================================================== //


/* DWS-native: function SteamwrapGetUserAchievementAndUnlockTime(const steamiduser: pointer; name:
   string; var achieved: boolean; var unlocktime: integer): boolean */

bool __stdcall
SteamwrapGetUserAchievementAndUnlockTime
          (undefined *steamiduser,char *name,bool *achieved,int *unlocktime)

{
  undefined1 *puVar1;
  undefined1 uVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x6f9f9b;
  FUN_004058b0(name);
  puStack_10 = &LAB_006f9ff9;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  if ((*(int *)PTR_DAT_008fca40 != 0) &&
     (puStack_c = &stack0xfffffffc, steamiduser != (undefined *)0x0)) {
    puStack_c = &stack0xfffffffc;
    thunk_FUN_004058cc(&name);
    (**(code **)PTR_DAT_008fca40)();
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006fa000;
  puStack_10 = (undefined1 *)0x6f9ff8;
  uVar2 = FUN_00405400(&name,uStack_14,puVar1);
  return (bool)uVar2;
}


// ====================================================================== //
// addr:      006f9540
// name:      SteamwrapGetUserDataFolder
// signature: DWS-native: function SteamwrapGetUserDataFolder(var buffer: string; cbuffer: integer): boolean
// body_size: 61
// callers (0): (none)
// callees (2): FUN_00405a4c, thunk_FUN_004058cc
// ====================================================================== //


/* DWS-native: function SteamwrapGetUserDataFolder(var buffer: string; cbuffer: integer): boolean */

bool __stdcall SteamwrapGetUserDataFolder(char **buffer,int cbuffer)

{
  undefined1 uVar1;
  
  if (*(int *)PTR_DAT_008fc350 == 0) {
    uVar1 = 0;
  }
  else {
    FUN_00405a4c(buffer,cbuffer);
    thunk_FUN_004058cc(buffer);
    uVar1 = (**(code **)PTR_DAT_008fc350)();
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006f9e9c
// name:      SteamwrapGetUserStatFloat
// signature: DWS-native: function SteamwrapGetUserStatFloat(const steamiduser: pointer; name: string; var data: float): boolean
// body_size: 105
// callers (0): (none)
// callees (3): FUN_00405400, FUN_004058b0, thunk_FUN_004058cc
// ====================================================================== //


/* DWS-native: function SteamwrapGetUserStatFloat(const steamiduser: pointer; name: string; var
   data: float): boolean */

bool __stdcall SteamwrapGetUserStatFloat(undefined *steamiduser,char *name,float *data)

{
  undefined1 *puVar1;
  undefined1 uVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x6f9eab;
  FUN_004058b0(name);
  puStack_10 = &LAB_006f9f05;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  if ((*(int *)PTR_DAT_008fc5a8 != 0) &&
     (puStack_c = &stack0xfffffffc, steamiduser != (undefined *)0x0)) {
    puStack_c = &stack0xfffffffc;
    thunk_FUN_004058cc(&name);
    (**(code **)PTR_DAT_008fc5a8)();
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006f9f0c;
  puStack_10 = (undefined1 *)0x6f9f04;
  uVar2 = FUN_00405400(&name,uStack_14,puVar1);
  return (bool)uVar2;
}


// ====================================================================== //
// addr:      006f9e24
// name:      SteamwrapGetUserStatInt32
// signature: DWS-native: function SteamwrapGetUserStatInt32(const steamiduser: pointer; name: string; var data: integer): boolean
// body_size: 105
// callers (0): (none)
// callees (3): FUN_00405400, FUN_004058b0, thunk_FUN_004058cc
// ====================================================================== //


/* DWS-native: function SteamwrapGetUserStatInt32(const steamiduser: pointer; name: string; var
   data: integer): boolean */

bool __stdcall SteamwrapGetUserStatInt32(undefined *steamiduser,char *name,int *data)

{
  undefined1 *puVar1;
  undefined1 uVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x6f9e33;
  FUN_004058b0(name);
  puStack_10 = &LAB_006f9e8d;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  if ((*(int *)PTR_DAT_008fbd70 != 0) &&
     (puStack_c = &stack0xfffffffc, steamiduser != (undefined *)0x0)) {
    puStack_c = &stack0xfffffffc;
    thunk_FUN_004058cc(&name);
    (**(code **)PTR_DAT_008fbd70)();
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006f9e94;
  puStack_10 = (undefined1 *)0x6f9e8c;
  uVar2 = FUN_00405400(&name,uStack_14,puVar1);
  return (bool)uVar2;
}


// ====================================================================== //
// addr:      006f95d8
// name:      SteamwrapGetVoice
// signature: DWS-native: function SteamwrapGetVoice(wantcomp: boolean; var dstbuf: pointer; cdstbufsiz: integer; var bwrt: integer; wantuncomp: boolean; var uncompdstbuf: pointer; cuncompdstbufsiz: integer; var nuncompbwrt: integer; uncompvcedessmprat: integer): integer
// body_size: 76
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapGetVoice(wantcomp: boolean; var dstbuf: pointer; cdstbufsiz:
   integer; var bwrt: integer; wantuncomp: boolean; var uncompdstbuf: pointer; cuncompdstbufsiz:
   integer; var nuncompbwrt: integer; uncompvcedessmprat: integer): integer */

int __stdcall
SteamwrapGetVoice(bool wantcomp,undefined **dstbuf,int cdstbufsiz,int *bwrt,bool wantuncomp,
                 undefined **uncompdstbuf,int cuncompdstbufsiz,int *nuncompbwrt,
                 int uncompvcedessmprat)

{
  uint uVar1;
  
  if (*(int *)PTR_DAT_008fc608 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = (**(code **)PTR_DAT_008fc608)();
    uVar1 = uVar1 & 0x7f;
  }
  return uVar1;
}


// ====================================================================== //
// addr:      006f9664
// name:      SteamwrapGetVoiceOptimalSampleRate
// signature: DWS-native: function SteamwrapGetVoiceOptimalSampleRate: integer
// body_size: 23
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapGetVoiceOptimalSampleRate: integer */

int __stdcall SteamwrapGetVoiceOptimalSampleRate(void)

{
  int iVar1;
  
  if (*(int *)PTR_DAT_008fcccc != 0) {
    iVar1 = (**(code **)PTR_DAT_008fcccc)();
    return iVar1;
  }
  return 0;
}


