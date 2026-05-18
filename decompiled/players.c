// =============================================================== //
// Bucket: players
// Functions: 18
// =============================================================== //
//
// Table of contents:
//   ClearPlayers                                                 @ 00694c50  body=17, c=0/2
//   GetPlayersDistKoef                                           @ 00697390  body=36, c=0/2
//   GetPlayersGlobalStateMachineEnabled                          @ 00698460  body=31, c=0/2
//   GetPlayersInitialArmyDist                                    @ 0069734c  body=36, c=0/2
//   GetPlayersLogicPointMaxAngle                                 @ 00698150  body=25, c=0/2
//   GetPlayersLogicPointMaxDistance                              @ 00697d50  body=25, c=0/2
//   GetPlayersSLogicFrmPoint                                     @ 0069884c  body=70, c=0/2
//   GetPlayersStretchLogicLinesWallMode                          @ 00699304  body=34, c=0/2
//   GetPlayersStretchTransferDist                                @ 00699350  body=42, c=0/3
//   SetPlayersDistKoef                                           @ 006973b4  body=30, c=0/2
//   SetPlayersGlobalStateMachineEnabled                          @ 00698480  body=30, c=0/2
//   SetPlayersInitialArmyDist                                    @ 00697370  body=30, c=0/2
//   SetPlayersLogicPointMaxAngle                                 @ 0069816c  body=26, c=0/2
//   SetPlayersLogicPointMaxDistance                              @ 00698134  body=26, c=0/2
//   SetPlayersSLogicFrmPoint                                     @ 0069880c  body=64, c=0/2
//   SetPlayersStretchBrushesMinDistance                          @ 006960c0  body=267, c=0/1
//   SetPlayersStretchLogicLinesWallMode                          @ 00699328  body=40, c=0/2
//   SetPlayersStretchTransferDist                                @ 0069937c  body=42, c=0/3
//
// =============================================================== //

// --- ClearPlayers  @00694c50  body=17  c=0/2 ---
//   callees: FUN_0078ffb0, GetDMScriptRoot


/* DWS-native: procedure ClearPlayers() */

void __stdcall ClearPlayers(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  FUN_0078ffb0(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60));
  return;
}


// --- GetPlayersDistKoef  @00697390  body=36  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: function GetPlayersDistKoef(): Float */

float __stdcall GetPlayersDistKoef(void)

{
  undefined *puVar1;
  float fVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 == (undefined *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = *(float *)(puVar1 + 0x84);
  }
  return fVar2;
}


// --- GetPlayersGlobalStateMachineEnabled  @00698460  body=31  c=0/2 ---
//   callees: GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayersGlobalStateMachineEnabled(plhandle: Integer): Boolean */

bool __stdcall GetPlayersGlobalStateMachineEnabled(int plhandle)

{
  undefined1 uVar1;
  undefined *root;
  TPlayer *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle(root,plhandle);
  if (pTVar2 == (TPlayer *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = pTVar2->field_0x2c;
  }
  return (bool)uVar1;
}


// --- GetPlayersInitialArmyDist  @0069734c  body=36  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: function GetPlayersInitialArmyDist(): Float */

float __stdcall GetPlayersInitialArmyDist(void)

{
  undefined *puVar1;
  float fVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 == (undefined *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = *(float *)(puVar1 + 0x80);
  }
  return fVar2;
}


// --- GetPlayersLogicPointMaxAngle  @00698150  body=25  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: function GetPlayersLogicPointMaxAngle: Float */

float __stdcall GetPlayersLogicPointMaxAngle(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  return *(float *)(*(int *)(puVar1 + 0x74) + 0x50);
}


// --- GetPlayersLogicPointMaxDistance  @00697d50  body=25  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: function GetPlayersLogicPointMaxDistance: Float */

float __stdcall GetPlayersLogicPointMaxDistance(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  return *(float *)(*(int *)(puVar1 + 0x74) + 0x48);
}


// --- GetPlayersSLogicFrmPoint  @0069884c  body=70  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure GetPlayersSLogicFrmPoint(var mindistance: Float; var maxdistance: Float;
   var maxangle: Float) */

void __stdcall GetPlayersSLogicFrmPoint(float *mindistance,float *maxdistance,float *maxangle)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  *mindistance = *(float *)(*(int *)(puVar1 + 0x74) + 0x4c);
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  *maxdistance = *(float *)(*(int *)(puVar1 + 0x74) + 0x48);
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  *maxangle = *(float *)(*(int *)(puVar1 + 0x74) + 0x50);
  return;
}


// --- GetPlayersStretchLogicLinesWallMode  @00699304  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: function GetPlayersStretchLogicLinesWallMode: Boolean */

bool __stdcall GetPlayersStretchLogicLinesWallMode(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 != (undefined *)0x0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    return (bool)*(undefined1 *)(*(int *)(puVar1 + 0x48) + 0x48);
  }
  return false;
}


// --- GetPlayersStretchTransferDist  @00699350  body=42  c=0/3 ---
//   callees: FUN_0079abd4, GetDMScriptRoot, GetPlayersCollection


/* DWS-native: function GetPlayersStretchTransferDist: Float */

float __stdcall GetPlayersStretchTransferDist(void)

{
  undefined *puVar1;
  float fVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  fVar2 = 0.0;
  if (puVar1 != (undefined *)0x0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    fVar2 = (float)FUN_0079abd4(*(undefined4 *)(puVar1 + 0x48));
  }
  return fVar2;
}


// --- SetPlayersDistKoef  @006973b4  body=30  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SetPlayersDistKoef(value: Float) */

void __stdcall SetPlayersDistKoef(float value)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 != (undefined *)0x0) {
    *(float *)(puVar1 + 0x84) = value;
  }
  return;
}


// --- SetPlayersGlobalStateMachineEnabled  @00698480  body=30  c=0/2 ---
//   callees: GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure SetPlayersGlobalStateMachineEnabled(plhandle: Integer; enabled: boolean) */

void __stdcall SetPlayersGlobalStateMachineEnabled(int plhandle,bool enabled)

{
  undefined *root;
  TPlayer *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle(root,plhandle);
  if (pTVar1 != (TPlayer *)0x0) {
    pTVar1->field_0x2c = enabled;
  }
  return;
}


// --- SetPlayersInitialArmyDist  @00697370  body=30  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SetPlayersInitialArmyDist(value: Float) */

void __stdcall SetPlayersInitialArmyDist(float value)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 != (undefined *)0x0) {
    *(float *)(puVar1 + 0x80) = value;
  }
  return;
}


// --- SetPlayersLogicPointMaxAngle  @0069816c  body=26  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SetPlayersLogicPointMaxAngle(amaxangle: Float) */

void __stdcall SetPlayersLogicPointMaxAngle(float amaxangle)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  *(float *)(*(int *)(puVar1 + 0x74) + 0x50) = amaxangle;
  return;
}


// --- SetPlayersLogicPointMaxDistance  @00698134  body=26  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SetPlayersLogicPointMaxDistance(amaxdistance: Float) */

void __stdcall SetPlayersLogicPointMaxDistance(float amaxdistance)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  *(float *)(*(int *)(puVar1 + 0x74) + 0x48) = amaxdistance;
  return;
}


// --- SetPlayersSLogicFrmPoint  @0069880c  body=64  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SetPlayersSLogicFrmPoint(mindistance, maxdistance, maxangle: Float) */

void __stdcall SetPlayersSLogicFrmPoint(float mindistance,float maxdistance,float maxangle)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  *(float *)(*(int *)(puVar1 + 0x74) + 0x4c) = mindistance;
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  *(float *)(*(int *)(puVar1 + 0x74) + 0x48) = maxdistance;
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  *(float *)(*(int *)(puVar1 + 0x74) + 0x50) = maxangle;
  return;
}


// --- SetPlayersStretchBrushesMinDistance  @006960c0  body=267  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure SetPlayersStretchBrushesMinDistance(mindistance: Float) */

void __stdcall SetPlayersStretchBrushesMinDistance(float mindistance)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  *(float *)(*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x60) + 0x48) + 4) = mindistance;
  puVar1 = GetDMScriptRoot();
  *(float *)(*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x60) + 0x4c) + 4) = mindistance;
  puVar1 = GetDMScriptRoot();
  *(float *)(*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x60) + 0x50) + 4) = mindistance;
  puVar1 = GetDMScriptRoot();
  *(float *)(*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x60) + 0x54) + 4) = mindistance;
  puVar1 = GetDMScriptRoot();
  *(float *)(*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x60) + 0x58) + 4) = mindistance;
  puVar1 = GetDMScriptRoot();
  *(float *)(*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x60) + 0x5c) + 4) = mindistance;
  puVar1 = GetDMScriptRoot();
  *(float *)(*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x60) + 0x60) + 4) = mindistance;
  puVar1 = GetDMScriptRoot();
  *(float *)(*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x60) + 100) + 4) = mindistance;
  puVar1 = GetDMScriptRoot();
  *(float *)(*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x60) + 0x68) + 4) = mindistance;
  puVar1 = GetDMScriptRoot();
  *(float *)(*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x60) + 0x6c) + 4) = mindistance;
  puVar1 = GetDMScriptRoot();
  *(float *)(*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x60) + 0x70) + 4) = mindistance;
  puVar1 = GetDMScriptRoot();
  *(float *)(*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x60) + 0x74) + 0x4c) = mindistance;
  puVar1 = GetDMScriptRoot();
  *(float *)(*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x60) + 0x78) + 4) = mindistance;
  return;
}


// --- SetPlayersStretchLogicLinesWallMode  @00699328  body=40  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SetPlayersStretchLogicLinesWallMode(awallmode: Boolean) */

void __stdcall SetPlayersStretchLogicLinesWallMode(bool awallmode)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 != (undefined *)0x0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    *(bool *)(*(int *)(puVar1 + 0x48) + 0x48) = awallmode;
  }
  return;
}


// --- SetPlayersStretchTransferDist  @0069937c  body=42  c=0/3 ---
//   callees: FUN_0079abe4, GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SetPlayersStretchTransferDist(adist: Float) */

void __stdcall SetPlayersStretchTransferDist(float adist)

{
  undefined *puVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 != (undefined *)0x0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    FUN_0079abe4(*(undefined4 *)(puVar1 + 0x48),extraout_EDX,extraout_ECX,adist);
  }
  return;
}


