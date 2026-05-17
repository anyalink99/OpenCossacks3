// =============================================================== //
// Bucket: air
// Functions: 22
// =============================================================== //
//
// Table of contents:
//   GetAirActive                                                 @ 0060322c  body=43, callers=0
//   GetAirWeather                                                @ 00602dd0  body=44, callers=0
//   GetAirWeatherIntervalTarget                                  @ 00602e90  body=44, callers=0
//   GetAirWeatherRandom                                          @ 00602ef0  body=43, callers=0
//   GetAirWeatherRandomEnd                                       @ 00602fb0  body=44, callers=0
//   GetAirWeatherRandomStart                                     @ 00602f50  body=44, callers=0
//   GetAirWeatherTarget                                          @ 00602e30  body=44, callers=0
//   GetAirWindIntervalTarget                                     @ 00603170  body=44, callers=0
//   GetAirWindRandom                                             @ 006031d0  body=43, callers=0
//   GetAirWindVector                                             @ 00603028  body=98, callers=0
//   GetAirWindVectorTarget                                       @ 006030d8  body=98, callers=0
//   SetAirActive                                                 @ 006031fc  body=48, callers=0
//   SetAirWeather                                                @ 00602d9c  body=51, callers=0
//   SetAirWeatherIntervalTarget                                  @ 00602e5c  body=51, callers=0
//   SetAirWeatherRandom                                          @ 00602ebc  body=50, callers=0
//   SetAirWeatherRandomEnd                                       @ 00602f7c  body=51, callers=0
//   SetAirWeatherRandomStart                                     @ 00602f1c  body=51, callers=0
//   SetAirWeatherTarget                                          @ 00602dfc  body=51, callers=0
//   SetAirWindIntervalTarget                                     @ 0060313c  body=51, callers=0
//   SetAirWindRandom                                             @ 0060319c  body=50, callers=0
//   SetAirWindVector                                             @ 00602fdc  body=73, callers=0
//   SetAirWindVectorTarget                                       @ 0060308c  body=73, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      0060322c
// name:      GetAirActive
// signature: DWS-native: function GetAirActive(): boolean
// body_size: 43
// callers (0): (none)
// callees (2): FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetAirActive(): boolean */

bool __stdcall GetAirActive(void)

{
  int iVar1;
  undefined1 unaff_BL;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    unaff_BL = *(undefined1 *)(*(int *)(iVar1 + 0xb0) + 4);
  }
  return (bool)unaff_BL;
}


// ====================================================================== //
// addr:      00602dd0
// name:      GetAirWeather
// signature: DWS-native: function GetAirWeather(): Integer
// body_size: 44
// callers (0): (none)
// callees (2): FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetAirWeather(): Integer */

int __stdcall GetAirWeather(void)

{
  int iVar1;
  uint unaff_EBX;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    unaff_EBX = (uint)*(ushort *)(*(int *)(iVar1 + 0xb0) + 0xc);
  }
  return unaff_EBX;
}


// ====================================================================== //
// addr:      00602e90
// name:      GetAirWeatherIntervalTarget
// signature: DWS-native: function GetAirWeatherIntervalTarget(): integer
// body_size: 44
// callers (0): (none)
// callees (2): FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetAirWeatherIntervalTarget(): integer */

int __stdcall GetAirWeatherIntervalTarget(void)

{
  int iVar1;
  uint unaff_EBX;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    unaff_EBX = (uint)*(ushort *)(*(int *)(iVar1 + 0xb0) + 0x10);
  }
  return unaff_EBX;
}


// ====================================================================== //
// addr:      00602ef0
// name:      GetAirWeatherRandom
// signature: DWS-native: function GetAirWeatherRandom(): boolean
// body_size: 43
// callers (0): (none)
// callees (2): FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetAirWeatherRandom(): boolean */

bool __stdcall GetAirWeatherRandom(void)

{
  int iVar1;
  undefined1 unaff_BL;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    unaff_BL = *(undefined1 *)(*(int *)(iVar1 + 0xb0) + 0x16);
  }
  return (bool)unaff_BL;
}


// ====================================================================== //
// addr:      00602fb0
// name:      GetAirWeatherRandomEnd
// signature: DWS-native: function GetAirWeatherRandomEnd : Integer
// body_size: 44
// callers (0): (none)
// callees (2): FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetAirWeatherRandomEnd : Integer */

int __stdcall GetAirWeatherRandomEnd(void)

{
  int iVar1;
  uint unaff_EBX;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    unaff_EBX = (uint)*(ushort *)(*(int *)(iVar1 + 0xb0) + 0x14);
  }
  return unaff_EBX;
}


// ====================================================================== //
// addr:      00602f50
// name:      GetAirWeatherRandomStart
// signature: DWS-native: function GetAirWeatherRandomStart : Integer
// body_size: 44
// callers (0): (none)
// callees (2): FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetAirWeatherRandomStart : Integer */

int __stdcall GetAirWeatherRandomStart(void)

{
  int iVar1;
  uint unaff_EBX;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    unaff_EBX = (uint)*(ushort *)(*(int *)(iVar1 + 0xb0) + 0x12);
  }
  return unaff_EBX;
}


// ====================================================================== //
// addr:      00602e30
// name:      GetAirWeatherTarget
// signature: DWS-native: function GetAirWeatherTarget(): Integer
// body_size: 44
// callers (0): (none)
// callees (2): FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetAirWeatherTarget(): Integer */

int __stdcall GetAirWeatherTarget(void)

{
  int iVar1;
  uint unaff_EBX;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    unaff_EBX = (uint)*(ushort *)(*(int *)(iVar1 + 0xb0) + 0xe);
  }
  return unaff_EBX;
}


// ====================================================================== //
// addr:      00603170
// name:      GetAirWindIntervalTarget
// signature: DWS-native: function GetAirWindIntervalTarget(): integer
// body_size: 44
// callers (0): (none)
// callees (2): FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetAirWindIntervalTarget(): integer */

int __stdcall GetAirWindIntervalTarget(void)

{
  int iVar1;
  uint unaff_EBX;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    unaff_EBX = (uint)*(ushort *)(*(int *)(iVar1 + 0xb0) + 0x38);
  }
  return unaff_EBX;
}


// ====================================================================== //
// addr:      006031d0
// name:      GetAirWindRandom
// signature: DWS-native: function GetAirWindRandom(): boolean
// body_size: 43
// callers (0): (none)
// callees (2): FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetAirWindRandom(): boolean */

bool __stdcall GetAirWindRandom(void)

{
  int iVar1;
  undefined1 unaff_BL;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    unaff_BL = *(undefined1 *)(*(int *)(iVar1 + 0xb0) + 0x3a);
  }
  return (bool)unaff_BL;
}


// ====================================================================== //
// addr:      00603028
// name:      GetAirWindVector
// signature: DWS-native: procedure GetAirWindVector(var x, y, z: Float)
// body_size: 98
// callers (0): (none)
// callees (2): FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetAirWindVector(var x, y, z: Float) */

void __stdcall GetAirWindVector(float *x,float y,float z)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    *x = *(float *)(*(int *)(iVar1 + 0xb0) + 0x18);
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    *(undefined4 *)y = *(undefined4 *)(*(int *)(iVar1 + 0xb0) + 0x1c);
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    *(undefined4 *)z = *(undefined4 *)(*(int *)(iVar1 + 0xb0) + 0x20);
  }
  return;
}


// ====================================================================== //
// addr:      006030d8
// name:      GetAirWindVectorTarget
// signature: DWS-native: procedure GetAirWindVectorTarget(var x, y, z: Float)
// body_size: 98
// callers (0): (none)
// callees (2): FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetAirWindVectorTarget(var x, y, z: Float) */

void __stdcall GetAirWindVectorTarget(float *x,float y,float z)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    *x = *(float *)(*(int *)(iVar1 + 0xb0) + 0x28);
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    *(undefined4 *)y = *(undefined4 *)(*(int *)(iVar1 + 0xb0) + 0x2c);
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    *(undefined4 *)z = *(undefined4 *)(*(int *)(iVar1 + 0xb0) + 0x30);
  }
  return;
}


// ====================================================================== //
// addr:      006031fc
// name:      SetAirActive
// signature: DWS-native: procedure SetAirActive(active: boolean)
// body_size: 48
// callers (0): (none)
// callees (2): FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetAirActive(active: boolean) */

void __stdcall SetAirActive(bool active)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    *(bool *)(*(int *)(iVar1 + 0xb0) + 4) = active;
  }
  return;
}


// ====================================================================== //
// addr:      00602d9c
// name:      SetAirWeather
// signature: DWS-native: procedure SetAirWeather(weather: Integer)
// body_size: 51
// callers (0): (none)
// callees (3): FUN_0058ead0, FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetAirWeather(weather: Integer) */

void __stdcall SetAirWeather(int weather)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    FUN_0058ead0(*(undefined4 *)(iVar1 + 0xb0),(undefined2)weather);
  }
  return;
}


// ====================================================================== //
// addr:      00602e5c
// name:      SetAirWeatherIntervalTarget
// signature: DWS-native: procedure SetAirWeatherIntervalTarget(weatherintervaltarget: integer)
// body_size: 51
// callers (0): (none)
// callees (3): FUN_0058eb90, FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetAirWeatherIntervalTarget(weatherintervaltarget: integer) */

void __stdcall SetAirWeatherIntervalTarget(int weatherintervaltarget)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    FUN_0058eb90(*(undefined4 *)(iVar1 + 0xb0),(undefined2)weatherintervaltarget);
  }
  return;
}


// ====================================================================== //
// addr:      00602ebc
// name:      SetAirWeatherRandom
// signature: DWS-native: procedure SetAirWeatherRandom(weatherrandom: boolean)
// body_size: 50
// callers (0): (none)
// callees (3): FUN_0058ebfc, FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetAirWeatherRandom(weatherrandom: boolean) */

void __stdcall SetAirWeatherRandom(bool weatherrandom)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    FUN_0058ebfc(*(undefined4 *)(iVar1 + 0xb0),weatherrandom);
  }
  return;
}


// ====================================================================== //
// addr:      00602f7c
// name:      SetAirWeatherRandomEnd
// signature: DWS-native: procedure SetAirWeatherRandomEnd(weatherrandomend: integer)
// body_size: 51
// callers (0): (none)
// callees (3): FUN_0058ec08, FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetAirWeatherRandomEnd(weatherrandomend: integer) */

void __stdcall SetAirWeatherRandomEnd(int weatherrandomend)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    FUN_0058ec08(*(undefined4 *)(iVar1 + 0xb0),(undefined2)weatherrandomend);
  }
  return;
}


// ====================================================================== //
// addr:      00602f1c
// name:      SetAirWeatherRandomStart
// signature: DWS-native: procedure SetAirWeatherRandomStart(weatherrandomstart: integer)
// body_size: 51
// callers (0): (none)
// callees (3): FUN_0058ec00, FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetAirWeatherRandomStart(weatherrandomstart: integer) */

void __stdcall SetAirWeatherRandomStart(int weatherrandomstart)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    FUN_0058ec00(*(undefined4 *)(iVar1 + 0xb0),(undefined2)weatherrandomstart);
  }
  return;
}


// ====================================================================== //
// addr:      00602dfc
// name:      SetAirWeatherTarget
// signature: DWS-native: procedure SetAirWeatherTarget(weathertarget: Integer)
// body_size: 51
// callers (0): (none)
// callees (3): FUN_0058eb00, FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetAirWeatherTarget(weathertarget: Integer) */

void __stdcall SetAirWeatherTarget(int weathertarget)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    FUN_0058eb00(*(undefined4 *)(iVar1 + 0xb0),(undefined2)weathertarget);
  }
  return;
}


// ====================================================================== //
// addr:      0060313c
// name:      SetAirWindIntervalTarget
// signature: DWS-native: procedure SetAirWindIntervalTarget(windintervaltarget: integer)
// body_size: 51
// callers (0): (none)
// callees (3): FUN_0058ec94, FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetAirWindIntervalTarget(windintervaltarget: integer) */

void __stdcall SetAirWindIntervalTarget(int windintervaltarget)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    FUN_0058ec94(*(undefined4 *)(iVar1 + 0xb0),(undefined2)windintervaltarget);
  }
  return;
}


// ====================================================================== //
// addr:      0060319c
// name:      SetAirWindRandom
// signature: DWS-native: procedure SetAirWindRandom(windrandom: boolean)
// body_size: 50
// callers (0): (none)
// callees (3): FUN_0058ed04, FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetAirWindRandom(windrandom: boolean) */

void __stdcall SetAirWindRandom(bool windrandom)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    FUN_0058ed04(*(undefined4 *)(iVar1 + 0xb0),windrandom);
  }
  return;
}


// ====================================================================== //
// addr:      00602fdc
// name:      SetAirWindVector
// signature: DWS-native: procedure SetAirWindVector(x: Float; y: Float; z: Float)
// body_size: 73
// callers (0): (none)
// callees (3): FUN_0058ec10, FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetAirWindVector(x: Float; y: Float; z: Float) */

void __stdcall SetAirWindVector(float x,float y,float z)

{
  int iVar1;
  float local_14;
  float local_10;
  float local_c;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    local_14 = x;
    local_10 = y;
    local_c = z;
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    FUN_0058ec10(*(undefined4 *)(iVar1 + 0xb0),&local_14);
  }
  return;
}


// ====================================================================== //
// addr:      0060308c
// name:      SetAirWindVectorTarget
// signature: DWS-native: procedure SetAirWindVectorTarget(x: Float; y: Float; z: Float)
// body_size: 73
// callers (0): (none)
// callees (3): FUN_0058ec20, FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetAirWindVectorTarget(x: Float; y: Float; z: Float) */

void __stdcall SetAirWindVectorTarget(float x,float y,float z)

{
  int iVar1;
  float local_14;
  float local_10;
  float local_c;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 0xb0) != 0) {
    local_14 = x;
    local_10 = y;
    local_c = z;
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    FUN_0058ec20(*(undefined4 *)(iVar1 + 0xb0),&local_14);
  }
  return;
}


