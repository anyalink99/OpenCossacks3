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
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_0078ffb0(pDVar1->submanager->players_collection);
  return;
}


// --- GetPlayersDistKoef  @00697390  body=36  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: function GetPlayersDistKoef(): Float */

float __stdcall GetPlayersDistKoef(void)

{
  TGameSubManager *submanager;
  undefined *puVar1;
  float fVar2;
  
  submanager = (TGameSubManager *)GetDMScriptRoot();
  puVar1 = GetPlayersCollection(submanager);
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
  DMScriptRoot *root;
  TPlayer *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)root,plhandle);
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
  TGameSubManager *submanager;
  undefined *puVar1;
  float fVar2;
  
  submanager = (TGameSubManager *)GetDMScriptRoot();
  puVar1 = GetPlayersCollection(submanager);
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
  TGameSubManager *submanager;
  undefined *puVar1;
  
  submanager = (TGameSubManager *)GetDMScriptRoot();
  puVar1 = GetPlayersCollection(submanager);
  return *(float *)(*(int *)(puVar1 + 0x74) + 0x50);
}


// --- GetPlayersLogicPointMaxDistance  @00697d50  body=25  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: function GetPlayersLogicPointMaxDistance: Float */

float __stdcall GetPlayersLogicPointMaxDistance(void)

{
  TGameSubManager *submanager;
  undefined *puVar1;
  
  submanager = (TGameSubManager *)GetDMScriptRoot();
  puVar1 = GetPlayersCollection(submanager);
  return *(float *)(*(int *)(puVar1 + 0x74) + 0x48);
}


// --- GetPlayersSLogicFrmPoint  @0069884c  body=70  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure GetPlayersSLogicFrmPoint(var mindistance: Float; var maxdistance: Float;
   var maxangle: Float) */

void __stdcall GetPlayersSLogicFrmPoint(float *mindistance,float *maxdistance,float *maxangle)

{
  TGameSubManager *pTVar1;
  undefined *puVar2;
  
  pTVar1 = (TGameSubManager *)GetDMScriptRoot();
  puVar2 = GetPlayersCollection(pTVar1);
  *mindistance = *(float *)(*(int *)(puVar2 + 0x74) + 0x4c);
  pTVar1 = (TGameSubManager *)GetDMScriptRoot();
  puVar2 = GetPlayersCollection(pTVar1);
  *maxdistance = *(float *)(*(int *)(puVar2 + 0x74) + 0x48);
  pTVar1 = (TGameSubManager *)GetDMScriptRoot();
  puVar2 = GetPlayersCollection(pTVar1);
  *maxangle = *(float *)(*(int *)(puVar2 + 0x74) + 0x50);
  return;
}


// --- GetPlayersStretchLogicLinesWallMode  @00699304  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: function GetPlayersStretchLogicLinesWallMode: Boolean */

bool __stdcall GetPlayersStretchLogicLinesWallMode(void)

{
  TGameSubManager *pTVar1;
  undefined *puVar2;
  
  pTVar1 = (TGameSubManager *)GetDMScriptRoot();
  puVar2 = GetPlayersCollection(pTVar1);
  if (puVar2 != (undefined *)0x0) {
    pTVar1 = (TGameSubManager *)GetDMScriptRoot();
    puVar2 = GetPlayersCollection(pTVar1);
    return (bool)*(undefined1 *)(*(int *)(puVar2 + 0x48) + 0x48);
  }
  return false;
}


// --- GetPlayersStretchTransferDist  @00699350  body=42  c=0/3 ---
//   callees: FUN_0079abd4, GetDMScriptRoot, GetPlayersCollection


/* DWS-native: function GetPlayersStretchTransferDist: Float */

float __stdcall GetPlayersStretchTransferDist(void)

{
  TGameSubManager *pTVar1;
  undefined *puVar2;
  float fVar3;
  
  pTVar1 = (TGameSubManager *)GetDMScriptRoot();
  puVar2 = GetPlayersCollection(pTVar1);
  fVar3 = 0.0;
  if (puVar2 != (undefined *)0x0) {
    pTVar1 = (TGameSubManager *)GetDMScriptRoot();
    puVar2 = GetPlayersCollection(pTVar1);
    fVar3 = (float)FUN_0079abd4(*(undefined4 *)(puVar2 + 0x48));
  }
  return fVar3;
}


// --- SetPlayersDistKoef  @006973b4  body=30  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SetPlayersDistKoef(value: Float) */

void __stdcall SetPlayersDistKoef(float value)

{
  TGameSubManager *submanager;
  undefined *puVar1;
  
  submanager = (TGameSubManager *)GetDMScriptRoot();
  puVar1 = GetPlayersCollection(submanager);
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
  DMScriptRoot *root;
  TPlayer *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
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
  TGameSubManager *submanager;
  undefined *puVar1;
  
  submanager = (TGameSubManager *)GetDMScriptRoot();
  puVar1 = GetPlayersCollection(submanager);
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
  TGameSubManager *submanager;
  undefined *puVar1;
  
  submanager = (TGameSubManager *)GetDMScriptRoot();
  puVar1 = GetPlayersCollection(submanager);
  *(float *)(*(int *)(puVar1 + 0x74) + 0x50) = amaxangle;
  return;
}


// --- SetPlayersLogicPointMaxDistance  @00698134  body=26  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SetPlayersLogicPointMaxDistance(amaxdistance: Float) */

void __stdcall SetPlayersLogicPointMaxDistance(float amaxdistance)

{
  TGameSubManager *submanager;
  undefined *puVar1;
  
  submanager = (TGameSubManager *)GetDMScriptRoot();
  puVar1 = GetPlayersCollection(submanager);
  *(float *)(*(int *)(puVar1 + 0x74) + 0x48) = amaxdistance;
  return;
}


// --- SetPlayersSLogicFrmPoint  @0069880c  body=64  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SetPlayersSLogicFrmPoint(mindistance, maxdistance, maxangle: Float) */

void __stdcall SetPlayersSLogicFrmPoint(float mindistance,float maxdistance,float maxangle)

{
  TGameSubManager *pTVar1;
  undefined *puVar2;
  
  pTVar1 = (TGameSubManager *)GetDMScriptRoot();
  puVar2 = GetPlayersCollection(pTVar1);
  *(float *)(*(int *)(puVar2 + 0x74) + 0x4c) = mindistance;
  pTVar1 = (TGameSubManager *)GetDMScriptRoot();
  puVar2 = GetPlayersCollection(pTVar1);
  *(float *)(*(int *)(puVar2 + 0x74) + 0x48) = maxdistance;
  pTVar1 = (TGameSubManager *)GetDMScriptRoot();
  puVar2 = GetPlayersCollection(pTVar1);
  *(float *)(*(int *)(puVar2 + 0x74) + 0x50) = maxangle;
  return;
}


// --- SetPlayersStretchBrushesMinDistance  @006960c0  body=267  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure SetPlayersStretchBrushesMinDistance(mindistance: Float) */

void __stdcall SetPlayersStretchBrushesMinDistance(float mindistance)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  *(float *)(*(int *)(pDVar1->submanager->players_collection + 0x48) + 4) = mindistance;
  pDVar1 = GetDMScriptRoot();
  *(float *)(*(int *)(pDVar1->submanager->players_collection + 0x4c) + 4) = mindistance;
  pDVar1 = GetDMScriptRoot();
  *(float *)(*(int *)(pDVar1->submanager->players_collection + 0x50) + 4) = mindistance;
  pDVar1 = GetDMScriptRoot();
  *(float *)(*(int *)(pDVar1->submanager->players_collection + 0x54) + 4) = mindistance;
  pDVar1 = GetDMScriptRoot();
  *(float *)(*(int *)(pDVar1->submanager->players_collection + 0x58) + 4) = mindistance;
  pDVar1 = GetDMScriptRoot();
  *(float *)(*(int *)(pDVar1->submanager->players_collection + 0x5c) + 4) = mindistance;
  pDVar1 = GetDMScriptRoot();
  *(float *)(*(int *)(pDVar1->submanager->players_collection + 0x60) + 4) = mindistance;
  pDVar1 = GetDMScriptRoot();
  *(float *)(*(int *)(pDVar1->submanager->players_collection + 100) + 4) = mindistance;
  pDVar1 = GetDMScriptRoot();
  *(float *)(*(int *)(pDVar1->submanager->players_collection + 0x68) + 4) = mindistance;
  pDVar1 = GetDMScriptRoot();
  *(float *)(*(int *)(pDVar1->submanager->players_collection + 0x6c) + 4) = mindistance;
  pDVar1 = GetDMScriptRoot();
  *(float *)(*(int *)(pDVar1->submanager->players_collection + 0x70) + 4) = mindistance;
  pDVar1 = GetDMScriptRoot();
  *(float *)(*(int *)(pDVar1->submanager->players_collection + 0x74) + 0x4c) = mindistance;
  pDVar1 = GetDMScriptRoot();
  *(float *)(*(int *)(pDVar1->submanager->players_collection + 0x78) + 4) = mindistance;
  return;
}


// --- SetPlayersStretchLogicLinesWallMode  @00699328  body=40  c=0/2 ---
//   callees: GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SetPlayersStretchLogicLinesWallMode(awallmode: Boolean) */

void __stdcall SetPlayersStretchLogicLinesWallMode(bool awallmode)

{
  TGameSubManager *pTVar1;
  undefined *puVar2;
  
  pTVar1 = (TGameSubManager *)GetDMScriptRoot();
  puVar2 = GetPlayersCollection(pTVar1);
  if (puVar2 != (undefined *)0x0) {
    pTVar1 = (TGameSubManager *)GetDMScriptRoot();
    puVar2 = GetPlayersCollection(pTVar1);
    *(bool *)(*(int *)(puVar2 + 0x48) + 0x48) = awallmode;
  }
  return;
}


// --- SetPlayersStretchTransferDist  @0069937c  body=42  c=0/3 ---
//   callees: FUN_0079abe4, GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SetPlayersStretchTransferDist(adist: Float) */

void __stdcall SetPlayersStretchTransferDist(float adist)

{
  TGameSubManager *pTVar1;
  undefined *puVar2;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  pTVar1 = (TGameSubManager *)GetDMScriptRoot();
  puVar2 = GetPlayersCollection(pTVar1);
  if (puVar2 != (undefined *)0x0) {
    pTVar1 = (TGameSubManager *)GetDMScriptRoot();
    puVar2 = GetPlayersCollection(pTVar1);
    FUN_0079abe4(*(undefined4 *)(puVar2 + 0x48),extraout_EDX,extraout_ECX,adist);
  }
  return;
}


