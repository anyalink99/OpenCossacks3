// =============================================================== //
// Bucket: air
// Functions: 22
// =============================================================== //
//
// Table of contents:
//   GetAirActive                                                 @ 0060322c  body=43, c=0/2
//   GetAirWeather                                                @ 00602dd0  body=44, c=0/2
//   GetAirWeatherIntervalTarget                                  @ 00602e90  body=44, c=0/2
//   GetAirWeatherRandom                                          @ 00602ef0  body=43, c=0/2
//   GetAirWeatherRandomEnd                                       @ 00602fb0  body=44, c=0/2
//   GetAirWeatherRandomStart                                     @ 00602f50  body=44, c=0/2
//   GetAirWeatherTarget                                          @ 00602e30  body=44, c=0/2
//   GetAirWindIntervalTarget                                     @ 00603170  body=44, c=0/2
//   GetAirWindRandom                                             @ 006031d0  body=43, c=0/2
//   GetAirWindVector                                             @ 00603028  body=98, c=0/2
//   GetAirWindVectorTarget                                       @ 006030d8  body=98, c=0/2
//   SetAirActive                                                 @ 006031fc  body=48, c=0/2
//   SetAirWeather                                                @ 00602d9c  body=51, c=0/3
//   SetAirWeatherIntervalTarget                                  @ 00602e5c  body=51, c=0/3
//   SetAirWeatherRandom                                          @ 00602ebc  body=50, c=0/3
//   SetAirWeatherRandomEnd                                       @ 00602f7c  body=51, c=0/3
//   SetAirWeatherRandomStart                                     @ 00602f1c  body=51, c=0/3
//   SetAirWeatherTarget                                          @ 00602dfc  body=51, c=0/3
//   SetAirWindIntervalTarget                                     @ 0060313c  body=51, c=0/3
//   SetAirWindRandom                                             @ 0060319c  body=50, c=0/3
//   SetAirWindVector                                             @ 00602fdc  body=73, c=0/3
//   SetAirWindVectorTarget                                       @ 0060308c  body=73, c=0/3
//
// =============================================================== //

// --- GetAirActive  @0060322c  body=43  c=0/2 ---
//   callees: GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: function GetAirActive(): boolean */

bool __stdcall GetAirActive(void)

{
  int iVar1;
  undefined1 unaff_BL;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    unaff_BL = *(undefined1 *)(*(int *)(iVar1 + 0xb0) + 4);
  }
  return (bool)unaff_BL;
}


// --- GetAirWeather  @00602dd0  body=44  c=0/2 ---
//   callees: GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: function GetAirWeather(): Integer */

int __stdcall GetAirWeather(void)

{
  int iVar1;
  uint unaff_EBX;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    unaff_EBX = (uint)*(ushort *)(*(int *)(iVar1 + 0xb0) + 0xc);
  }
  return unaff_EBX;
}


// --- GetAirWeatherIntervalTarget  @00602e90  body=44  c=0/2 ---
//   callees: GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: function GetAirWeatherIntervalTarget(): integer */

int __stdcall GetAirWeatherIntervalTarget(void)

{
  int iVar1;
  uint unaff_EBX;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    unaff_EBX = (uint)*(ushort *)(*(int *)(iVar1 + 0xb0) + 0x10);
  }
  return unaff_EBX;
}


// --- GetAirWeatherRandom  @00602ef0  body=43  c=0/2 ---
//   callees: GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: function GetAirWeatherRandom(): boolean */

bool __stdcall GetAirWeatherRandom(void)

{
  int iVar1;
  undefined1 unaff_BL;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    unaff_BL = *(undefined1 *)(*(int *)(iVar1 + 0xb0) + 0x16);
  }
  return (bool)unaff_BL;
}


// --- GetAirWeatherRandomEnd  @00602fb0  body=44  c=0/2 ---
//   callees: GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: function GetAirWeatherRandomEnd : Integer */

int __stdcall GetAirWeatherRandomEnd(void)

{
  int iVar1;
  uint unaff_EBX;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    unaff_EBX = (uint)*(ushort *)(*(int *)(iVar1 + 0xb0) + 0x14);
  }
  return unaff_EBX;
}


// --- GetAirWeatherRandomStart  @00602f50  body=44  c=0/2 ---
//   callees: GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: function GetAirWeatherRandomStart : Integer */

int __stdcall GetAirWeatherRandomStart(void)

{
  int iVar1;
  uint unaff_EBX;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    unaff_EBX = (uint)*(ushort *)(*(int *)(iVar1 + 0xb0) + 0x12);
  }
  return unaff_EBX;
}


// --- GetAirWeatherTarget  @00602e30  body=44  c=0/2 ---
//   callees: GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: function GetAirWeatherTarget(): Integer */

int __stdcall GetAirWeatherTarget(void)

{
  int iVar1;
  uint unaff_EBX;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    unaff_EBX = (uint)*(ushort *)(*(int *)(iVar1 + 0xb0) + 0xe);
  }
  return unaff_EBX;
}


// --- GetAirWindIntervalTarget  @00603170  body=44  c=0/2 ---
//   callees: GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: function GetAirWindIntervalTarget(): integer */

int __stdcall GetAirWindIntervalTarget(void)

{
  int iVar1;
  uint unaff_EBX;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    unaff_EBX = (uint)*(ushort *)(*(int *)(iVar1 + 0xb0) + 0x38);
  }
  return unaff_EBX;
}


// --- GetAirWindRandom  @006031d0  body=43  c=0/2 ---
//   callees: GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: function GetAirWindRandom(): boolean */

bool __stdcall GetAirWindRandom(void)

{
  int iVar1;
  undefined1 unaff_BL;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    unaff_BL = *(undefined1 *)(*(int *)(iVar1 + 0xb0) + 0x3a);
  }
  return (bool)unaff_BL;
}


// --- GetAirWindVector  @00603028  body=98  c=0/2 ---
//   callees: GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: procedure GetAirWindVector(var x, y, z: Float) */

void __stdcall GetAirWindVector(float *x,float y,float z)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    *x = *(float *)(*(int *)(iVar1 + 0xb0) + 0x18);
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    *(undefined4 *)y = *(undefined4 *)(*(int *)(iVar1 + 0xb0) + 0x1c);
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    *(undefined4 *)z = *(undefined4 *)(*(int *)(iVar1 + 0xb0) + 0x20);
  }
  return;
}


// --- GetAirWindVectorTarget  @006030d8  body=98  c=0/2 ---
//   callees: GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: procedure GetAirWindVectorTarget(var x, y, z: Float) */

void __stdcall GetAirWindVectorTarget(float *x,float y,float z)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    *x = *(float *)(*(int *)(iVar1 + 0xb0) + 0x28);
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    *(undefined4 *)y = *(undefined4 *)(*(int *)(iVar1 + 0xb0) + 0x2c);
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    *(undefined4 *)z = *(undefined4 *)(*(int *)(iVar1 + 0xb0) + 0x30);
  }
  return;
}


// --- SetAirActive  @006031fc  body=48  c=0/2 ---
//   callees: GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: procedure SetAirActive(active: boolean) */

void __stdcall SetAirActive(bool active)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    *(bool *)(*(int *)(iVar1 + 0xb0) + 4) = active;
  }
  return;
}


// --- SetAirWeather  @00602d9c  body=51  c=0/3 ---
//   callees: FUN_0058ead0, GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: procedure SetAirWeather(weather: Integer) */

void __stdcall SetAirWeather(int weather)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    FUN_0058ead0(*(undefined4 *)(iVar1 + 0xb0),(undefined2)weather);
  }
  return;
}


// --- SetAirWeatherIntervalTarget  @00602e5c  body=51  c=0/3 ---
//   callees: FUN_0058eb90, GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: procedure SetAirWeatherIntervalTarget(weatherintervaltarget: integer) */

void __stdcall SetAirWeatherIntervalTarget(int weatherintervaltarget)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    FUN_0058eb90(*(undefined4 *)(iVar1 + 0xb0),(undefined2)weatherintervaltarget);
  }
  return;
}


// --- SetAirWeatherRandom  @00602ebc  body=50  c=0/3 ---
//   callees: FUN_0058ebfc, GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: procedure SetAirWeatherRandom(weatherrandom: boolean) */

void __stdcall SetAirWeatherRandom(bool weatherrandom)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    FUN_0058ebfc(*(undefined4 *)(iVar1 + 0xb0),weatherrandom);
  }
  return;
}


// --- SetAirWeatherRandomEnd  @00602f7c  body=51  c=0/3 ---
//   callees: FUN_0058ec08, GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: procedure SetAirWeatherRandomEnd(weatherrandomend: integer) */

void __stdcall SetAirWeatherRandomEnd(int weatherrandomend)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    FUN_0058ec08(*(undefined4 *)(iVar1 + 0xb0),(undefined2)weatherrandomend);
  }
  return;
}


// --- SetAirWeatherRandomStart  @00602f1c  body=51  c=0/3 ---
//   callees: FUN_0058ec00, GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: procedure SetAirWeatherRandomStart(weatherrandomstart: integer) */

void __stdcall SetAirWeatherRandomStart(int weatherrandomstart)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    FUN_0058ec00(*(undefined4 *)(iVar1 + 0xb0),(undefined2)weatherrandomstart);
  }
  return;
}


// --- SetAirWeatherTarget  @00602dfc  body=51  c=0/3 ---
//   callees: FUN_0058eb00, GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: procedure SetAirWeatherTarget(weathertarget: Integer) */

void __stdcall SetAirWeatherTarget(int weathertarget)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    FUN_0058eb00(*(undefined4 *)(iVar1 + 0xb0),(undefined2)weathertarget);
  }
  return;
}


// --- SetAirWindIntervalTarget  @0060313c  body=51  c=0/3 ---
//   callees: FUN_0058ec94, GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: procedure SetAirWindIntervalTarget(windintervaltarget: integer) */

void __stdcall SetAirWindIntervalTarget(int windintervaltarget)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    FUN_0058ec94(*(undefined4 *)(iVar1 + 0xb0),(undefined2)windintervaltarget);
  }
  return;
}


// --- SetAirWindRandom  @0060319c  body=50  c=0/3 ---
//   callees: FUN_0058ed04, GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: procedure SetAirWindRandom(windrandom: boolean) */

void __stdcall SetAirWindRandom(bool windrandom)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    FUN_0058ed04(*(undefined4 *)(iVar1 + 0xb0),windrandom);
  }
  return;
}


// --- SetAirWindVector  @00602fdc  body=73  c=0/3 ---
//   callees: FUN_0058ec10, GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: procedure SetAirWindVector(x: Float; y: Float; z: Float) */

void __stdcall SetAirWindVector(float x,float y,float z)

{
  int iVar1;
  float local_14;
  float local_10;
  float local_c;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    local_14 = x;
    local_10 = y;
    local_c = z;
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    FUN_0058ec10(*(undefined4 *)(iVar1 + 0xb0),&local_14);
  }
  return;
}


// --- SetAirWindVectorTarget  @0060308c  body=73  c=0/3 ---
//   callees: FUN_0058ec20, GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: procedure SetAirWindVectorTarget(x: Float; y: Float; z: Float) */

void __stdcall SetAirWindVectorTarget(float x,float y,float z)

{
  int iVar1;
  float local_14;
  float local_10;
  float local_c;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    local_14 = x;
    local_10 = y;
    local_c = z;
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    FUN_0058ec20(*(undefined4 *)(iVar1 + 0xb0),&local_14);
  }
  return;
}


