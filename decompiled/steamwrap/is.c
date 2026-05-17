// =============================================================== //
// Bucket: steamwrap/is
// Functions: 15
// =============================================================== //
//
// Table of contents:
//   SteamwrapIsAPICallCompleted                                  @ 006f90b8  body=45, c=0/0
//   SteamwrapIsAppInstalled                                      @ 006facbc  body=35, c=0/0
//   SteamwrapIsBehindNAT                                         @ 006f9758  body=23, c=0/0
//   SteamwrapIsCybercafe                                         @ 006faa04  body=23, c=0/0
//   SteamwrapIsDlcInstalled                                      @ 006faac0  body=35, c=0/0
//   SteamwrapIsLoaded                                            @ 006f8bb0  body=6, c=0/1
//   SteamwrapIsLoggedOn                                          @ 006f9324  body=23, c=0/0
//   SteamwrapIsLowViolence                                       @ 006fa9ec  body=23, c=0/0
//   SteamwrapIsOverlayEnabled                                    @ 006f9188  body=23, c=0/0
//   SteamwrapIsSteamRunning                                      @ 006f8bb8  body=19, c=0/0
//   SteamwrapIsSteamRunningInVR                                  @ 006f92f4  body=23, c=0/0
//   SteamwrapIsSubscribed                                        @ 006fa9d4  body=23, c=0/0
//   SteamwrapIsSubscribedApp                                     @ 006faa9c  body=35, c=0/0
//   SteamwrapIsSubscribedFromFreeWeekend                         @ 006fab08  body=23, c=0/0
//   SteamwrapIsVACBanned                                         @ 006faa1c  body=23, c=0/0
//
// =============================================================== //

// --- SteamwrapIsAPICallCompleted  @006f90b8  body=45  c=0/0 ---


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


// --- SteamwrapIsAppInstalled  @006facbc  body=35  c=0/0 ---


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


// --- SteamwrapIsBehindNAT  @006f9758  body=23  c=0/0 ---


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


// --- SteamwrapIsCybercafe  @006faa04  body=23  c=0/0 ---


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


// --- SteamwrapIsDlcInstalled  @006faac0  body=35  c=0/0 ---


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


// --- SteamwrapIsLoaded  @006f8bb0  body=6  c=0/1 ---
//   callees: FUN_006f415c


/* DWS-native: function SteamwrapIsLoaded: boolean */

bool __stdcall SteamwrapIsLoaded(void)

{
  bool bVar1;
  
  bVar1 = (bool)FUN_006f415c();
  return bVar1;
}


// --- SteamwrapIsLoggedOn  @006f9324  body=23  c=0/0 ---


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


// --- SteamwrapIsLowViolence  @006fa9ec  body=23  c=0/0 ---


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


// --- SteamwrapIsOverlayEnabled  @006f9188  body=23  c=0/0 ---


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


// --- SteamwrapIsSteamRunning  @006f8bb8  body=19  c=0/0 ---


/* DWS-native: function SteamwrapIsSteamRunning: boolean */

bool __stdcall SteamwrapIsSteamRunning(void)

{
  if (*(int *)PTR_DAT_008fc454 != 0) {
    return (bool)DAT_008fa4f4;
  }
  return false;
}


// --- SteamwrapIsSteamRunningInVR  @006f92f4  body=23  c=0/0 ---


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


// --- SteamwrapIsSubscribed  @006fa9d4  body=23  c=0/0 ---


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


// --- SteamwrapIsSubscribedApp  @006faa9c  body=35  c=0/0 ---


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


// --- SteamwrapIsSubscribedFromFreeWeekend  @006fab08  body=23  c=0/0 ---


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


// --- SteamwrapIsVACBanned  @006faa1c  body=23  c=0/0 ---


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


