// =============================================================== //
// Bucket: steamwrap/is
// Functions: 15
// =============================================================== //
//
// Table of contents:
//   SteamwrapIsAPICallCompleted                                  @ 006f90b8  body=45, callers=0
//   SteamwrapIsAppInstalled                                      @ 006facbc  body=35, callers=0
//   SteamwrapIsBehindNAT                                         @ 006f9758  body=23, callers=0
//   SteamwrapIsCybercafe                                         @ 006faa04  body=23, callers=0
//   SteamwrapIsDlcInstalled                                      @ 006faac0  body=35, callers=0
//   SteamwrapIsLoaded                                            @ 006f8bb0  body=6, callers=0
//   SteamwrapIsLoggedOn                                          @ 006f9324  body=23, callers=0
//   SteamwrapIsLowViolence                                       @ 006fa9ec  body=23, callers=0
//   SteamwrapIsOverlayEnabled                                    @ 006f9188  body=23, callers=0
//   SteamwrapIsSteamRunning                                      @ 006f8bb8  body=19, callers=0
//   SteamwrapIsSteamRunningInVR                                  @ 006f92f4  body=23, callers=0
//   SteamwrapIsSubscribed                                        @ 006fa9d4  body=23, callers=0
//   SteamwrapIsSubscribedApp                                     @ 006faa9c  body=35, callers=0
//   SteamwrapIsSubscribedFromFreeWeekend                         @ 006fab08  body=23, callers=0
//   SteamwrapIsVACBanned                                         @ 006faa1c  body=23, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006f90b8
// name:      SteamwrapIsAPICallCompleted
// signature: DWS-native: function SteamwrapIsAPICallCompleted(const steamapicall: pointer; var failed: boolean): boolean
// body_size: 45
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapIsAPICallCompleted(const steamapicall: pointer; var failed:
   boolean): boolean */

bool __stdcall SteamwrapIsAPICallCompleted(undefined *steamapicall,bool *failed)

{
  undefined1 uVar1;
  
  if (*(int *)PTR_DAT_008fc650 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = (**(code **)PTR_DAT_008fc650)();
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006facbc
// name:      SteamwrapIsAppInstalled
// signature: DWS-native: function SteamwrapIsAppInstalled(appid: integer): boolean
// body_size: 35
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapIsAppInstalled(appid: integer): boolean */

bool __stdcall SteamwrapIsAppInstalled(int appid)

{
  undefined1 uVar1;
  
  if (*(int *)PTR_DAT_008fbce4 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = (**(code **)PTR_DAT_008fbce4)();
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006f9758
// name:      SteamwrapIsBehindNAT
// signature: DWS-native: function SteamwrapIsBehindNAT: boolean
// body_size: 23
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapIsBehindNAT: boolean */

bool __stdcall SteamwrapIsBehindNAT(void)

{
  undefined1 uVar1;
  
  if (*(int *)PTR_DAT_008fbe2c != 0) {
    uVar1 = (**(code **)PTR_DAT_008fbe2c)();
    return (bool)uVar1;
  }
  return false;
}


// ====================================================================== //
// addr:      006faa04
// name:      SteamwrapIsCybercafe
// signature: DWS-native: function SteamwrapIsCybercafe: boolean
// body_size: 23
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapIsCybercafe: boolean */

bool __stdcall SteamwrapIsCybercafe(void)

{
  undefined1 uVar1;
  
  if (*(int *)PTR_DAT_008fc7e4 != 0) {
    uVar1 = (**(code **)PTR_DAT_008fc7e4)();
    return (bool)uVar1;
  }
  return false;
}


// ====================================================================== //
// addr:      006faac0
// name:      SteamwrapIsDlcInstalled
// signature: DWS-native: function SteamwrapIsDlcInstalled(appid: integer): boolean
// body_size: 35
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapIsDlcInstalled(appid: integer): boolean */

bool __stdcall SteamwrapIsDlcInstalled(int appid)

{
  undefined1 uVar1;
  
  if (*(int *)PTR_DAT_008fcbbc == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = (**(code **)PTR_DAT_008fcbbc)();
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006f8bb0
// name:      SteamwrapIsLoaded
// signature: DWS-native: function SteamwrapIsLoaded: boolean
// body_size: 6
// callers (0): (none)
// callees (1): FUN_006f415c
// ====================================================================== //


/* DWS-native: function SteamwrapIsLoaded: boolean */

bool __stdcall SteamwrapIsLoaded(void)

{
  bool bVar1;
  
  bVar1 = (bool)FUN_006f415c();
  return bVar1;
}


// ====================================================================== //
// addr:      006f9324
// name:      SteamwrapIsLoggedOn
// signature: DWS-native: function SteamwrapIsLoggedOn: boolean
// body_size: 23
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapIsLoggedOn: boolean */

bool __stdcall SteamwrapIsLoggedOn(void)

{
  undefined1 uVar1;
  
  if (*(int *)PTR_DAT_008fc2a0 != 0) {
    uVar1 = (**(code **)PTR_DAT_008fc2a0)();
    return (bool)uVar1;
  }
  return false;
}


// ====================================================================== //
// addr:      006fa9ec
// name:      SteamwrapIsLowViolence
// signature: DWS-native: function SteamwrapIsLowViolence: boolean
// body_size: 23
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapIsLowViolence: boolean */

bool __stdcall SteamwrapIsLowViolence(void)

{
  undefined1 uVar1;
  
  if (*(int *)PTR_DAT_008fc3d8 != 0) {
    uVar1 = (**(code **)PTR_DAT_008fc3d8)();
    return (bool)uVar1;
  }
  return false;
}


// ====================================================================== //
// addr:      006f9188
// name:      SteamwrapIsOverlayEnabled
// signature: DWS-native: function SteamwrapIsOverlayEnabled: boolean
// body_size: 23
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapIsOverlayEnabled: boolean */

bool __stdcall SteamwrapIsOverlayEnabled(void)

{
  undefined1 uVar1;
  
  if (*(int *)PTR_DAT_008fc520 != 0) {
    uVar1 = (**(code **)PTR_DAT_008fc520)();
    return (bool)uVar1;
  }
  return false;
}


// ====================================================================== //
// addr:      006f8bb8
// name:      SteamwrapIsSteamRunning
// signature: DWS-native: function SteamwrapIsSteamRunning: boolean
// body_size: 19
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapIsSteamRunning: boolean */

bool __stdcall SteamwrapIsSteamRunning(void)

{
  if (*(int *)PTR_DAT_008fc454 != 0) {
    return (bool)DAT_008fa4f4;
  }
  return false;
}


// ====================================================================== //
// addr:      006f92f4
// name:      SteamwrapIsSteamRunningInVR
// signature: DWS-native: function SteamwrapIsSteamRunningInVR: boolean
// body_size: 23
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapIsSteamRunningInVR: boolean */

bool __stdcall SteamwrapIsSteamRunningInVR(void)

{
  undefined1 uVar1;
  
  if (*(int *)PTR_DAT_008fc280 != 0) {
    uVar1 = (**(code **)PTR_DAT_008fc280)();
    return (bool)uVar1;
  }
  return false;
}


// ====================================================================== //
// addr:      006fa9d4
// name:      SteamwrapIsSubscribed
// signature: DWS-native: function SteamwrapIsSubscribed: boolean
// body_size: 23
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapIsSubscribed: boolean */

bool __stdcall SteamwrapIsSubscribed(void)

{
  undefined1 uVar1;
  
  if (*(int *)PTR_DAT_008fc408 != 0) {
    uVar1 = (**(code **)PTR_DAT_008fc408)();
    return (bool)uVar1;
  }
  return false;
}


// ====================================================================== //
// addr:      006faa9c
// name:      SteamwrapIsSubscribedApp
// signature: DWS-native: function SteamwrapIsSubscribedApp(appid: integer): boolean
// body_size: 35
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapIsSubscribedApp(appid: integer): boolean */

bool __stdcall SteamwrapIsSubscribedApp(int appid)

{
  undefined1 uVar1;
  
  if (*(int *)PTR_DAT_008fc61c == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = (**(code **)PTR_DAT_008fc61c)();
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006fab08
// name:      SteamwrapIsSubscribedFromFreeWeekend
// signature: DWS-native: function SteamwrapIsSubscribedFromFreeWeekend: boolean
// body_size: 23
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapIsSubscribedFromFreeWeekend: boolean */

bool __stdcall SteamwrapIsSubscribedFromFreeWeekend(void)

{
  undefined1 uVar1;
  
  if (*(int *)PTR_DAT_008fc0f8 != 0) {
    uVar1 = (**(code **)PTR_DAT_008fc0f8)();
    return (bool)uVar1;
  }
  return false;
}


// ====================================================================== //
// addr:      006faa1c
// name:      SteamwrapIsVACBanned
// signature: DWS-native: function SteamwrapIsVACBanned: boolean
// body_size: 23
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function SteamwrapIsVACBanned: boolean */

bool __stdcall SteamwrapIsVACBanned(void)

{
  undefined1 uVar1;
  
  if (*(int *)PTR_DAT_008fbb44 != 0) {
    uVar1 = (**(code **)PTR_DAT_008fbb44)();
    return (bool)uVar1;
  }
  return false;
}


