// =============================================================== //
// Bucket: players
// Functions: 18
// =============================================================== //
//
// Table of contents:
//   ClearPlayers                                                 @ 00694c50  body=17, callers=0
//   GetPlayersDistKoef                                           @ 00697390  body=36, callers=0
//   GetPlayersGlobalStateMachineEnabled                          @ 00698460  body=31, callers=0
//   GetPlayersInitialArmyDist                                    @ 0069734c  body=36, callers=0
//   GetPlayersLogicPointMaxAngle                                 @ 00698150  body=25, callers=0
//   GetPlayersLogicPointMaxDistance                              @ 00697d50  body=25, callers=0
//   GetPlayersSLogicFrmPoint                                     @ 0069884c  body=70, callers=0
//   GetPlayersStretchLogicLinesWallMode                          @ 00699304  body=34, callers=0
//   GetPlayersStretchTransferDist                                @ 00699350  body=42, callers=0
//   SetPlayersDistKoef                                           @ 006973b4  body=30, callers=0
//   SetPlayersGlobalStateMachineEnabled                          @ 00698480  body=30, callers=0
//   SetPlayersInitialArmyDist                                    @ 00697370  body=30, callers=0
//   SetPlayersLogicPointMaxAngle                                 @ 0069816c  body=26, callers=0
//   SetPlayersLogicPointMaxDistance                              @ 00698134  body=26, callers=0
//   SetPlayersSLogicFrmPoint                                     @ 0069880c  body=64, callers=0
//   SetPlayersStretchBrushesMinDistance                          @ 006960c0  body=267, callers=0
//   SetPlayersStretchLogicLinesWallMode                          @ 00699328  body=40, callers=0
//   SetPlayersStretchTransferDist                                @ 0069937c  body=42, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      00694c50
// name:      ClearPlayers
// signature: DWS-native: procedure ClearPlayers()
// body_size: 17
// callers (0): (none)
// callees (2): FUN_0078ffb0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ClearPlayers() */

void __stdcall ClearPlayers(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_0078ffb0(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x60));
  return;
}


// ====================================================================== //
// addr:      00697390
// name:      GetPlayersDistKoef
// signature: DWS-native: function GetPlayersDistKoef(): Float
// body_size: 36
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetPlayersDistKoef(): Float */

float __stdcall GetPlayersDistKoef(void)

{
  int iVar1;
  float fVar2;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 == 0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = *(float *)(iVar1 + 0x84);
  }
  return fVar2;
}


// ====================================================================== //
// addr:      00698460
// name:      GetPlayersGlobalStateMachineEnabled
// signature: DWS-native: function GetPlayersGlobalStateMachineEnabled(plhandle: Integer): Boolean
// body_size: 31
// callers (0): (none)
// callees (2): FUN_00706180, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayersGlobalStateMachineEnabled(plhandle: Integer): Boolean */

bool __stdcall GetPlayersGlobalStateMachineEnabled(int plhandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x2c);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      0069734c
// name:      GetPlayersInitialArmyDist
// signature: DWS-native: function GetPlayersInitialArmyDist(): Float
// body_size: 36
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetPlayersInitialArmyDist(): Float */

float __stdcall GetPlayersInitialArmyDist(void)

{
  int iVar1;
  float fVar2;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 == 0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = *(float *)(iVar1 + 0x80);
  }
  return fVar2;
}


// ====================================================================== //
// addr:      00698150
// name:      GetPlayersLogicPointMaxAngle
// signature: DWS-native: function GetPlayersLogicPointMaxAngle: Float
// body_size: 25
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetPlayersLogicPointMaxAngle: Float */

float __stdcall GetPlayersLogicPointMaxAngle(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  return *(float *)(*(int *)(iVar1 + 0x74) + 0x50);
}


// ====================================================================== //
// addr:      00697d50
// name:      GetPlayersLogicPointMaxDistance
// signature: DWS-native: function GetPlayersLogicPointMaxDistance: Float
// body_size: 25
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetPlayersLogicPointMaxDistance: Float */

float __stdcall GetPlayersLogicPointMaxDistance(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  return *(float *)(*(int *)(iVar1 + 0x74) + 0x48);
}


// ====================================================================== //
// addr:      0069884c
// name:      GetPlayersSLogicFrmPoint
// signature: DWS-native: procedure GetPlayersSLogicFrmPoint(var mindistance: Float; var maxdistance: Float; var maxangle: Float)
// body_size: 70
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure GetPlayersSLogicFrmPoint(var mindistance: Float; var maxdistance: Float;
   var maxangle: Float) */

void __stdcall GetPlayersSLogicFrmPoint(float *mindistance,float *maxdistance,float *maxangle)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  *mindistance = *(float *)(*(int *)(iVar1 + 0x74) + 0x4c);
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  *maxdistance = *(float *)(*(int *)(iVar1 + 0x74) + 0x48);
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  *maxangle = *(float *)(*(int *)(iVar1 + 0x74) + 0x50);
  return;
}


// ====================================================================== //
// addr:      00699304
// name:      GetPlayersStretchLogicLinesWallMode
// signature: DWS-native: function GetPlayersStretchLogicLinesWallMode: Boolean
// body_size: 34
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetPlayersStretchLogicLinesWallMode: Boolean */

bool __stdcall GetPlayersStretchLogicLinesWallMode(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    return (bool)*(undefined1 *)(*(int *)(iVar1 + 0x48) + 0x48);
  }
  return false;
}


// ====================================================================== //
// addr:      00699350
// name:      GetPlayersStretchTransferDist
// signature: DWS-native: function GetPlayersStretchTransferDist: Float
// body_size: 42
// callers (0): (none)
// callees (3): FUN_0079abd4, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetPlayersStretchTransferDist: Float */

float __stdcall GetPlayersStretchTransferDist(void)

{
  int iVar1;
  float fVar2;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  fVar2 = 0.0;
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    fVar2 = (float)FUN_0079abd4(*(undefined4 *)(iVar1 + 0x48));
  }
  return fVar2;
}


// ====================================================================== //
// addr:      006973b4
// name:      SetPlayersDistKoef
// signature: DWS-native: procedure SetPlayersDistKoef(value: Float)
// body_size: 30
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure SetPlayersDistKoef(value: Float) */

void __stdcall SetPlayersDistKoef(float value)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    *(float *)(iVar1 + 0x84) = value;
  }
  return;
}


// ====================================================================== //
// addr:      00698480
// name:      SetPlayersGlobalStateMachineEnabled
// signature: DWS-native: procedure SetPlayersGlobalStateMachineEnabled(plhandle: Integer; enabled: boolean)
// body_size: 30
// callers (0): (none)
// callees (2): FUN_00706180, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPlayersGlobalStateMachineEnabled(plhandle: Integer; enabled: boolean) */

void __stdcall SetPlayersGlobalStateMachineEnabled(int plhandle,bool enabled)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x2c) = enabled;
  }
  return;
}


// ====================================================================== //
// addr:      00697370
// name:      SetPlayersInitialArmyDist
// signature: DWS-native: procedure SetPlayersInitialArmyDist(value: Float)
// body_size: 30
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure SetPlayersInitialArmyDist(value: Float) */

void __stdcall SetPlayersInitialArmyDist(float value)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    *(float *)(iVar1 + 0x80) = value;
  }
  return;
}


// ====================================================================== //
// addr:      0069816c
// name:      SetPlayersLogicPointMaxAngle
// signature: DWS-native: procedure SetPlayersLogicPointMaxAngle(amaxangle: Float)
// body_size: 26
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure SetPlayersLogicPointMaxAngle(amaxangle: Float) */

void __stdcall SetPlayersLogicPointMaxAngle(float amaxangle)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  *(float *)(*(int *)(iVar1 + 0x74) + 0x50) = amaxangle;
  return;
}


// ====================================================================== //
// addr:      00698134
// name:      SetPlayersLogicPointMaxDistance
// signature: DWS-native: procedure SetPlayersLogicPointMaxDistance(amaxdistance: Float)
// body_size: 26
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure SetPlayersLogicPointMaxDistance(amaxdistance: Float) */

void __stdcall SetPlayersLogicPointMaxDistance(float amaxdistance)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  *(float *)(*(int *)(iVar1 + 0x74) + 0x48) = amaxdistance;
  return;
}


// ====================================================================== //
// addr:      0069880c
// name:      SetPlayersSLogicFrmPoint
// signature: DWS-native: procedure SetPlayersSLogicFrmPoint(mindistance, maxdistance, maxangle: Float)
// body_size: 64
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure SetPlayersSLogicFrmPoint(mindistance, maxdistance, maxangle: Float) */

void __stdcall SetPlayersSLogicFrmPoint(float mindistance,float maxdistance,float maxangle)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  *(float *)(*(int *)(iVar1 + 0x74) + 0x4c) = mindistance;
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  *(float *)(*(int *)(iVar1 + 0x74) + 0x48) = maxdistance;
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  *(float *)(*(int *)(iVar1 + 0x74) + 0x50) = maxangle;
  return;
}


// ====================================================================== //
// addr:      006960c0
// name:      SetPlayersStretchBrushesMinDistance
// signature: DWS-native: procedure SetPlayersStretchBrushesMinDistance(mindistance: Float)
// body_size: 267
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPlayersStretchBrushesMinDistance(mindistance: Float) */

void __stdcall SetPlayersStretchBrushesMinDistance(float mindistance)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(float *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x60) + 0x48) + 4) = mindistance;
  iVar1 = GetDMScriptRoot();
  *(float *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x60) + 0x4c) + 4) = mindistance;
  iVar1 = GetDMScriptRoot();
  *(float *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x60) + 0x50) + 4) = mindistance;
  iVar1 = GetDMScriptRoot();
  *(float *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x60) + 0x54) + 4) = mindistance;
  iVar1 = GetDMScriptRoot();
  *(float *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x60) + 0x58) + 4) = mindistance;
  iVar1 = GetDMScriptRoot();
  *(float *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x60) + 0x5c) + 4) = mindistance;
  iVar1 = GetDMScriptRoot();
  *(float *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x60) + 0x60) + 4) = mindistance;
  iVar1 = GetDMScriptRoot();
  *(float *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x60) + 100) + 4) = mindistance;
  iVar1 = GetDMScriptRoot();
  *(float *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x60) + 0x68) + 4) = mindistance;
  iVar1 = GetDMScriptRoot();
  *(float *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x60) + 0x6c) + 4) = mindistance;
  iVar1 = GetDMScriptRoot();
  *(float *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x60) + 0x70) + 4) = mindistance;
  iVar1 = GetDMScriptRoot();
  *(float *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x60) + 0x74) + 0x4c) = mindistance;
  iVar1 = GetDMScriptRoot();
  *(float *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x60) + 0x78) + 4) = mindistance;
  return;
}


// ====================================================================== //
// addr:      00699328
// name:      SetPlayersStretchLogicLinesWallMode
// signature: DWS-native: procedure SetPlayersStretchLogicLinesWallMode(awallmode: Boolean)
// body_size: 40
// callers (0): (none)
// callees (2): GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure SetPlayersStretchLogicLinesWallMode(awallmode: Boolean) */

void __stdcall SetPlayersStretchLogicLinesWallMode(bool awallmode)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    *(bool *)(*(int *)(iVar1 + 0x48) + 0x48) = awallmode;
  }
  return;
}


// ====================================================================== //
// addr:      0069937c
// name:      SetPlayersStretchTransferDist
// signature: DWS-native: procedure SetPlayersStretchTransferDist(adist: Float)
// body_size: 42
// callers (0): (none)
// callees (3): FUN_0079abe4, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure SetPlayersStretchTransferDist(adist: Float) */

void __stdcall SetPlayersStretchTransferDist(float adist)

{
  int iVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetPlayersCollection();
    FUN_0079abe4(*(undefined4 *)(iVar1 + 0x48),extraout_EDX,extraout_ECX,adist);
  }
  return;
}


