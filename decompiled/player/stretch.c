// =============================================================== //
// Bucket: player/stretch
// Functions: 35
// =============================================================== //
//
// Table of contents:
//   AddPlayerStretchBrushGroupHandle                             @ 006950c8  body=66, callers=0
//   ApplyPlayerStretchBrush                                      @ 00695168  body=75, callers=0
//   ClearPlayerStretchBrushGroups                                @ 00695148  body=32, callers=0
//   GetPlayerStretchBrushAdditiveMode                            @ 006954d4  body=34, callers=0
//   GetPlayerStretchBrushCompleted                               @ 00695270  body=34, callers=0
//   GetPlayerStretchBrushGroupCols                               @ 006952b8  body=37, callers=0
//   GetPlayerStretchBrushGroupHandleByIndex                      @ 00695228  body=72, callers=0
//   GetPlayerStretchBrushGroupRows                               @ 006952e0  body=36, callers=0
//   GetPlayerStretchBrushGroupTargetAngle                        @ 00695304  body=45, callers=0
//   GetPlayerStretchBrushGroupTargetPositionX                    @ 00695334  body=47, callers=0
//   GetPlayerStretchBrushGroupTargetPositionY                    @ 00695364  body=47, callers=0
//   GetPlayerStretchBrushGroupWallMode                           @ 0069548c  body=34, callers=0
//   GetPlayerStretchBrushGroupsCount                             @ 00695294  body=36, callers=0
//   GetPlayerStretchBrushRestrictLTPoint                         @ 00698578  body=60, callers=0
//   GetPlayerStretchBrushRestrictMode                            @ 006984c4  body=34, callers=0
//   GetPlayerStretchBrushRestrictRBPoint                         @ 006985b4  body=60, callers=0
//   GetPlayerStretchBrushRowsCount                               @ 0069507c  body=36, callers=0
//   GetPlayerStretchBrushUseOffset                               @ 006988c8  body=61, callers=0
//   GetPlayerStretchLogicLinesGO                                 @ 0069929c  body=44, callers=0
//   PlayerStretchBrushRayTrace                                   @ 006951f8  body=47, callers=0
//   ProcessPlayerStretchBrushLogicLines                          @ 00695f74  body=200, callers=0
//   SetPlayerStretchBrushAdditiveMode                            @ 006954b0  body=33, callers=0
//   SetPlayerStretchBrushCompleted                               @ 006951d4  body=33, callers=0
//   SetPlayerStretchBrushGroupCols                               @ 00695394  body=33, callers=0
//   SetPlayerStretchBrushGroupHandle                             @ 0069510c  body=60, callers=0
//   SetPlayerStretchBrushGroupTargetAngle                        @ 006953b8  body=96, callers=0
//   SetPlayerStretchBrushGroupTargetPosition                     @ 0069541c  body=76, callers=0
//   SetPlayerStretchBrushGroupWallMode                           @ 00695468  body=33, callers=0
//   SetPlayerStretchBrushRestrictLTPoint                         @ 006984e8  body=70, callers=0
//   SetPlayerStretchBrushRestrictMode                            @ 006984a0  body=33, callers=0
//   SetPlayerStretchBrushRestrictRBPoint                         @ 00698530  body=70, callers=0
//   SetPlayerStretchBrushRowPriority                             @ 006950a0  body=38, callers=0
//   SetPlayerStretchBrushRowsCount                               @ 00695058  body=35, callers=0
//   SetPlayerStretchBrushUseOffset                               @ 00698894  body=51, callers=0
//   SetPlayerStretchLogicLinesGO                                 @ 006992c8  body=57, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006950c8
// name:      AddPlayerStretchBrushGroupHandle
// signature: DWS-native: procedure AddPlayerStretchBrushGroupHandle(grhandle: Integer)
// body_size: 66
// callers (0): (none)
// callees (4): FUN_007060d8, FUN_0079b014, FUN_007b049c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure AddPlayerStretchBrushGroupHandle(grhandle: Integer) */

void __stdcall AddPlayerStretchBrushGroupHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    iVar3 = FUN_007b049c(iVar2);
    iVar3 = FUN_0079b014(*(undefined4 *)(iVar3 + 0x48),iVar2);
    if (iVar3 < 0) {
      iVar3 = FUN_007b049c(iVar2);
      (**(code **)(**(int **)(iVar3 + 0x48) + 8))(*(int **)(iVar3 + 0x48),iVar2);
    }
  }
  return;
}


// ====================================================================== //
// addr:      00695168
// name:      ApplyPlayerStretchBrush
// signature: DWS-native: procedure ApplyPlayerStretchBrush(plhandle: Integer)
// body_size: 75
// callers (0): (none)
// callees (5): FUN_00706180, FUN_0079af38, FUN_0079af6c, FUN_007b50b8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ApplyPlayerStretchBrush(plhandle: Integer) */

void __stdcall ApplyPlayerStretchBrush(int plhandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if ((iVar2 != 0) && (*(char *)(*(int *)(iVar2 + 0x48) + 8) != '\0')) {
    iVar3 = FUN_0079af6c(*(int *)(iVar2 + 0x48));
    iVar3 = iVar3 + -1;
    if (-1 < iVar3) {
      do {
        FUN_0079af38(*(undefined4 *)(iVar2 + 0x48),iVar3);
        FUN_007b50b8();
        iVar3 = iVar3 + -1;
      } while (iVar3 != -1);
    }
  }
  return;
}


// ====================================================================== //
// addr:      00695148
// name:      ClearPlayerStretchBrushGroups
// signature: DWS-native: procedure ClearPlayerStretchBrushGroups(plhandle: Integer)
// body_size: 32
// callers (0): (none)
// callees (2): FUN_00706180, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ClearPlayerStretchBrushGroups(plhandle: Integer) */

void __stdcall ClearPlayerStretchBrushGroups(int plhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    (**(code **)(**(int **)(iVar2 + 0x48) + 0x14))();
  }
  return;
}


// ====================================================================== //
// addr:      006954d4
// name:      GetPlayerStretchBrushAdditiveMode
// signature: DWS-native: function GetPlayerStretchBrushAdditiveMode(plhandle: Integer): Boolean
// body_size: 34
// callers (0): (none)
// callees (2): FUN_00706180, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerStretchBrushAdditiveMode(plhandle: Integer): Boolean */

bool __stdcall GetPlayerStretchBrushAdditiveMode(int plhandle)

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
    uVar1 = *(undefined1 *)(*(int *)(iVar3 + 0x48) + 0x14);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00695270
// name:      GetPlayerStretchBrushCompleted
// signature: DWS-native: function GetPlayerStretchBrushCompleted(plhandle: Integer): Boolean
// body_size: 34
// callers (0): (none)
// callees (2): FUN_00706180, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerStretchBrushCompleted(plhandle: Integer): Boolean */

bool __stdcall GetPlayerStretchBrushCompleted(int plhandle)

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
    uVar1 = *(undefined1 *)(*(int *)(iVar3 + 0x48) + 8);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006952b8
// name:      GetPlayerStretchBrushGroupCols
// signature: DWS-native: function GetPlayerStretchBrushGroupCols(grhandle: Integer): Integer
// body_size: 37
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerStretchBrushGroupCols(grhandle: Integer): Integer */

int __stdcall GetPlayerStretchBrushGroupCols(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 1;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0xe4);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00695228
// name:      GetPlayerStretchBrushGroupHandleByIndex
// signature: DWS-native: function GetPlayerStretchBrushGroupHandleByIndex(plhandle: Integer; index: Integer): Integer
// body_size: 72
// callers (0): (none)
// callees (5): FUN_00706180, FUN_0079af38, FUN_0079af6c, FUN_007b03c0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerStretchBrushGroupHandleByIndex(plhandle: Integer; index: Integer):
   Integer */

int __stdcall GetPlayerStretchBrushGroupHandleByIndex(int plhandle,int index)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (((iVar2 != 0) && (-1 < index)) &&
     (iVar3 = FUN_0079af6c(*(undefined4 *)(iVar2 + 0x48)), index < iVar3)) {
    FUN_0079af38(*(undefined4 *)(iVar2 + 0x48),index);
    iVar2 = FUN_007b03c0();
    return iVar2;
  }
  return 0;
}


// ====================================================================== //
// addr:      006952e0
// name:      GetPlayerStretchBrushGroupRows
// signature: DWS-native: function GetPlayerStretchBrushGroupRows(grhandle: Integer): Integer
// body_size: 36
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b4f2c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerStretchBrushGroupRows(grhandle: Integer): Integer */

int __stdcall GetPlayerStretchBrushGroupRows(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = 1;
  }
  else {
    iVar2 = FUN_007b4f2c();
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00695304
// name:      GetPlayerStretchBrushGroupTargetAngle
// signature: DWS-native: function GetPlayerStretchBrushGroupTargetAngle(grhandle: Integer): Float
// body_size: 45
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerStretchBrushGroupTargetAngle(grhandle: Integer): Float */

float __stdcall GetPlayerStretchBrushGroupTargetAngle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(iVar2 + 0xf4);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00695334
// name:      GetPlayerStretchBrushGroupTargetPositionX
// signature: DWS-native: function GetPlayerStretchBrushGroupTargetPositionX(grhandle: Integer): Float
// body_size: 47
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerStretchBrushGroupTargetPositionX(grhandle: Integer): Float */

float __stdcall GetPlayerStretchBrushGroupTargetPositionX(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(iVar2 + 0xe8);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00695364
// name:      GetPlayerStretchBrushGroupTargetPositionY
// signature: DWS-native: function GetPlayerStretchBrushGroupTargetPositionY(grhandle: Integer): Float
// body_size: 47
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerStretchBrushGroupTargetPositionY(grhandle: Integer): Float */

float __stdcall GetPlayerStretchBrushGroupTargetPositionY(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(iVar2 + 0xf0);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      0069548c
// name:      GetPlayerStretchBrushGroupWallMode
// signature: DWS-native: function GetPlayerStretchBrushGroupWallMode(grhandle: Integer): Boolean
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerStretchBrushGroupWallMode(grhandle: Integer): Boolean */

bool __stdcall GetPlayerStretchBrushGroupWallMode(int grhandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar2,grhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x1a0);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00695294
// name:      GetPlayerStretchBrushGroupsCount
// signature: DWS-native: function GetPlayerStretchBrushGroupsCount(plhandle: Integer): Integer
// body_size: 36
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0079af6c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerStretchBrushGroupsCount(plhandle: Integer): Integer */

int __stdcall GetPlayerStretchBrushGroupsCount(int plhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_0079af6c(*(undefined4 *)(iVar2 + 0x48));
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00698578
// name:      GetPlayerStretchBrushRestrictLTPoint
// signature: DWS-native: procedure GetPlayerStretchBrushRestrictLTPoint(plhandle: Integer; var ltpointx: Float; var ltpointy: Float)
// body_size: 60
// callers (0): (none)
// callees (2): FUN_00706180, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetPlayerStretchBrushRestrictLTPoint(plhandle: Integer; var ltpointx:
   Float; var ltpointy: Float) */

void __stdcall GetPlayerStretchBrushRestrictLTPoint(int plhandle,float *ltpointx,float *ltpointy)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 == 0) {
    *ltpointx = 0.0;
    *ltpointy = 0.0;
  }
  else {
    *ltpointx = *(float *)(*(int *)(iVar2 + 0x48) + 0x18);
    *ltpointy = *(float *)(*(int *)(iVar2 + 0x48) + 0x20);
  }
  return;
}


// ====================================================================== //
// addr:      006984c4
// name:      GetPlayerStretchBrushRestrictMode
// signature: DWS-native: function GetPlayerStretchBrushRestrictMode(plhandle: Integer): Boolean
// body_size: 34
// callers (0): (none)
// callees (2): FUN_00706180, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerStretchBrushRestrictMode(plhandle: Integer): Boolean */

bool __stdcall GetPlayerStretchBrushRestrictMode(int plhandle)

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
    uVar1 = *(undefined1 *)(*(int *)(iVar3 + 0x48) + 0x15);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006985b4
// name:      GetPlayerStretchBrushRestrictRBPoint
// signature: DWS-native: procedure GetPlayerStretchBrushRestrictRBPoint(plhandle: Integer; var rbpointx: Float; var rbpointy: Float)
// body_size: 60
// callers (0): (none)
// callees (2): FUN_00706180, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetPlayerStretchBrushRestrictRBPoint(plhandle: Integer; var rbpointx:
   Float; var rbpointy: Float) */

void __stdcall GetPlayerStretchBrushRestrictRBPoint(int plhandle,float *rbpointx,float *rbpointy)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 == 0) {
    *rbpointx = 0.0;
    *rbpointy = 0.0;
  }
  else {
    *rbpointx = *(float *)(*(int *)(iVar2 + 0x48) + 0x24);
    *rbpointy = *(float *)(*(int *)(iVar2 + 0x48) + 0x2c);
  }
  return;
}


// ====================================================================== //
// addr:      0069507c
// name:      GetPlayerStretchBrushRowsCount
// signature: DWS-native: function GetPlayerStretchBrushRowsCount(plhandle: Integer): Integer
// body_size: 36
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0079afac, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerStretchBrushRowsCount(plhandle: Integer): Integer */

int __stdcall GetPlayerStretchBrushRowsCount(int plhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_0079afac(*(undefined4 *)(iVar2 + 0x48));
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006988c8
// name:      GetPlayerStretchBrushUseOffset
// signature: DWS-native: procedure GetPlayerStretchBrushUseOffset(plhandle: Integer; var useoffset: Boolean; var offsetx: Float; var offsety: Float; var offsetz: Float)
// body_size: 61
// callers (0): (none)
// callees (2): FUN_00706180, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetPlayerStretchBrushUseOffset(plhandle: Integer; var useoffset: Boolean;
   var offsetx: Float; var offsety: Float; var offsetz: Float) */

void __stdcall
GetPlayerStretchBrushUseOffset
          (int plhandle,bool *useoffset,float *offsetx,float *offsety,float *offsetz)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    iVar2 = *(int *)(iVar2 + 0x48);
    *useoffset = *(bool *)(iVar2 + 0x30);
    *offsetx = *(float *)(iVar2 + 0x34);
    *offsety = *(float *)(iVar2 + 0x38);
    *offsetz = *(float *)(iVar2 + 0x3c);
  }
  return;
}


// ====================================================================== //
// addr:      0069929c
// name:      GetPlayerStretchLogicLinesGO
// signature: DWS-native: function GetPlayerStretchLogicLinesGO(plhandle: Integer): Integer
// body_size: 44
// callers (0): (none)
// callees (3): FUN_00706180, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetPlayerStretchLogicLinesGO(plhandle: Integer): Integer */

int __stdcall GetPlayerStretchLogicLinesGO(int plhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    GetDMScriptRoot();
    iVar2 = GetPlayersCollection();
    iVar2 = *(int *)(*(int *)(iVar2 + 0x48) + 0x4c);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006951f8
// name:      PlayerStretchBrushRayTrace
// signature: DWS-native: procedure PlayerStretchBrushRayTrace(plhandle: Integer)
// body_size: 47
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0073fc60, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure PlayerStretchBrushRayTrace(plhandle: Integer) */

void __stdcall PlayerStretchBrushRayTrace(int plhandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    iVar3 = GetDMScriptRoot();
    FUN_0073fc60(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x68),*(undefined4 *)(iVar2 + 0x48));
  }
  return;
}


// ====================================================================== //
// addr:      00695f74
// name:      ProcessPlayerStretchBrushLogicLines
// signature: DWS-native: function ProcessPlayerStretchBrushLogicLines(plhandle: Integer; fromx: Float; fromy: Float; tox: Float; toy: Float): Boolean
// body_size: 200
// callers (0): (none)
// callees (6): FUN_004a2144, FUN_00706180, FUN_0079b1e0, FUN_0079b24c, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function ProcessPlayerStretchBrushLogicLines(plhandle: Integer; fromx: Float; fromy:
   Float; tox: Float; toy: Float): Boolean */

bool __stdcall
ProcessPlayerStretchBrushLogicLines(int plhandle,float fromx,float fromy,float tox,float toy)

{
  int *piVar1;
  undefined1 uVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  int local_10;
  int local_c;
  int local_8;
  
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_00706180(uVar3,plhandle);
  if (iVar4 == 0) {
    uVar2 = 0;
  }
  else {
    GetDMScriptRoot();
    iVar5 = GetPlayersCollection();
    piVar1 = *(int **)(iVar5 + 0x48);
    FUN_0079b1e0(*(undefined4 *)(iVar4 + 0x48));
    FUN_0079b24c(*(undefined4 *)(iVar4 + 0x48));
    FUN_0079b1e0(*(undefined4 *)(iVar4 + 0x48));
    FUN_0079b24c(*(undefined4 *)(iVar4 + 0x48));
    FUN_004a2144(&local_10);
    piVar1[8] = local_10;
    piVar1[9] = local_c;
    piVar1[10] = local_8;
    FUN_004a2144(&local_10);
    piVar1[0xb] = local_10;
    piVar1[0xc] = local_c;
    piVar1[0xd] = local_8;
    (**(code **)(*piVar1 + 4))(piVar1,*(undefined4 *)(iVar4 + 0x48));
    uVar2 = *(undefined1 *)(*(int *)(iVar4 + 0x48) + 8);
  }
  return (bool)uVar2;
}


// ====================================================================== //
// addr:      006954b0
// name:      SetPlayerStretchBrushAdditiveMode
// signature: DWS-native: procedure SetPlayerStretchBrushAdditiveMode(plhandle: Integer; aval: Boolean)
// body_size: 33
// callers (0): (none)
// callees (2): FUN_00706180, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPlayerStretchBrushAdditiveMode(plhandle: Integer; aval: Boolean) */

void __stdcall SetPlayerStretchBrushAdditiveMode(int plhandle,bool aval)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    *(bool *)(*(int *)(iVar2 + 0x48) + 0x14) = aval;
  }
  return;
}


// ====================================================================== //
// addr:      006951d4
// name:      SetPlayerStretchBrushCompleted
// signature: DWS-native: procedure SetPlayerStretchBrushCompleted(plhandle: Integer; value: Boolean)
// body_size: 33
// callers (0): (none)
// callees (2): FUN_00706180, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPlayerStretchBrushCompleted(plhandle: Integer; value: Boolean) */

void __stdcall SetPlayerStretchBrushCompleted(int plhandle,bool value)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    *(bool *)(*(int *)(iVar2 + 0x48) + 8) = value;
  }
  return;
}


// ====================================================================== //
// addr:      00695394
// name:      SetPlayerStretchBrushGroupCols
// signature: DWS-native: procedure SetPlayerStretchBrushGroupCols(grhandle: Integer; cols: Integer)
// body_size: 33
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPlayerStretchBrushGroupCols(grhandle: Integer; cols: Integer) */

void __stdcall SetPlayerStretchBrushGroupCols(int grhandle,int cols)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    *(int *)(iVar2 + 0xe4) = cols;
  }
  return;
}


// ====================================================================== //
// addr:      0069510c
// name:      SetPlayerStretchBrushGroupHandle
// signature: DWS-native: procedure SetPlayerStretchBrushGroupHandle(grhandle: Integer)
// body_size: 60
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007b049c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPlayerStretchBrushGroupHandle(grhandle: Integer) */

void __stdcall SetPlayerStretchBrushGroupHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    iVar3 = FUN_007b049c(iVar2);
    (**(code **)(**(int **)(iVar3 + 0x48) + 0x14))();
    iVar3 = FUN_007b049c(iVar2);
    (**(code **)(**(int **)(iVar3 + 0x48) + 8))(*(int **)(iVar3 + 0x48),iVar2);
  }
  return;
}


// ====================================================================== //
// addr:      006953b8
// name:      SetPlayerStretchBrushGroupTargetAngle
// signature: DWS-native: procedure SetPlayerStretchBrushGroupTargetAngle(grhandle: Integer; angle: Float)
// body_size: 96
// callers (0): (none)
// callees (3): FUN_00510464, FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPlayerStretchBrushGroupTargetAngle(grhandle: Integer; angle: Float) */

void __stdcall SetPlayerStretchBrushGroupTargetAngle(int grhandle,float angle)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    *(float *)(iVar2 + 0xf4) = angle;
    FUN_00510464(&local_10);
    *(undefined4 *)(iVar2 + 0xf8) = local_10;
    *(undefined4 *)(iVar2 + 0xfc) = local_c;
    *(undefined4 *)(iVar2 + 0x100) = local_8;
  }
  return;
}


// ====================================================================== //
// addr:      0069541c
// name:      SetPlayerStretchBrushGroupTargetPosition
// signature: DWS-native: procedure SetPlayerStretchBrushGroupTargetPosition(grhandle: Integer; x: Float; z: Float)
// body_size: 76
// callers (0): (none)
// callees (3): FUN_004a2144, FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPlayerStretchBrushGroupTargetPosition(grhandle: Integer; x: Float; z:
   Float) */

void __stdcall SetPlayerStretchBrushGroupTargetPosition(int grhandle,float x,float z)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_004a2144(&local_10);
    *(undefined4 *)(iVar2 + 0xe8) = local_10;
    *(undefined4 *)(iVar2 + 0xec) = local_c;
    *(undefined4 *)(iVar2 + 0xf0) = local_8;
  }
  return;
}


// ====================================================================== //
// addr:      00695468
// name:      SetPlayerStretchBrushGroupWallMode
// signature: DWS-native: procedure SetPlayerStretchBrushGroupWallMode(grhandle: Integer; aval: Boolean)
// body_size: 33
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPlayerStretchBrushGroupWallMode(grhandle: Integer; aval: Boolean) */

void __stdcall SetPlayerStretchBrushGroupWallMode(int grhandle,bool aval)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x1a0) = aval;
  }
  return;
}


// ====================================================================== //
// addr:      006984e8
// name:      SetPlayerStretchBrushRestrictLTPoint
// signature: DWS-native: procedure SetPlayerStretchBrushRestrictLTPoint(plhandle: Integer; ltpointx, ltpointy: Float)
// body_size: 70
// callers (0): (none)
// callees (3): FUN_004a2188, FUN_00706180, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPlayerStretchBrushRestrictLTPoint(plhandle: Integer; ltpointx, ltpointy:
   Float) */

void __stdcall SetPlayerStretchBrushRestrictLTPoint(int plhandle,float ltpointx,float ltpointy)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    FUN_004a2188(&local_10);
    iVar2 = *(int *)(iVar2 + 0x48);
    *(undefined4 *)(iVar2 + 0x18) = local_10;
    *(undefined4 *)(iVar2 + 0x1c) = local_c;
    *(undefined4 *)(iVar2 + 0x20) = local_8;
  }
  return;
}


// ====================================================================== //
// addr:      006984a0
// name:      SetPlayerStretchBrushRestrictMode
// signature: DWS-native: procedure SetPlayerStretchBrushRestrictMode(plhandle: Integer; value: Boolean)
// body_size: 33
// callers (0): (none)
// callees (2): FUN_00706180, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPlayerStretchBrushRestrictMode(plhandle: Integer; value: Boolean) */

void __stdcall SetPlayerStretchBrushRestrictMode(int plhandle,bool value)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    *(bool *)(*(int *)(iVar2 + 0x48) + 0x15) = value;
  }
  return;
}


// ====================================================================== //
// addr:      00698530
// name:      SetPlayerStretchBrushRestrictRBPoint
// signature: DWS-native: procedure SetPlayerStretchBrushRestrictRBPoint(plhandle: Integer; rbpointx, rbpointy: Float)
// body_size: 70
// callers (0): (none)
// callees (3): FUN_004a2188, FUN_00706180, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPlayerStretchBrushRestrictRBPoint(plhandle: Integer; rbpointx, rbpointy:
   Float) */

void __stdcall SetPlayerStretchBrushRestrictRBPoint(int plhandle,float rbpointx,float rbpointy)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    FUN_004a2188(&local_10);
    iVar2 = *(int *)(iVar2 + 0x48);
    *(undefined4 *)(iVar2 + 0x24) = local_10;
    *(undefined4 *)(iVar2 + 0x28) = local_c;
    *(undefined4 *)(iVar2 + 0x2c) = local_8;
  }
  return;
}


// ====================================================================== //
// addr:      006950a0
// name:      SetPlayerStretchBrushRowPriority
// signature: DWS-native: procedure SetPlayerStretchBrushRowPriority(plhandle: Integer; row: Integer; priority: Integer)
// body_size: 38
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0079aff4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPlayerStretchBrushRowPriority(plhandle: Integer; row: Integer; priority:
   Integer) */

void __stdcall SetPlayerStretchBrushRowPriority(int plhandle,int row,int priority)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    FUN_0079aff4(*(undefined4 *)(iVar2 + 0x48),row,priority);
  }
  return;
}


// ====================================================================== //
// addr:      00695058
// name:      SetPlayerStretchBrushRowsCount
// signature: DWS-native: procedure SetPlayerStretchBrushRowsCount(plhandle: Integer; count: Integer)
// body_size: 35
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0079afbc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPlayerStretchBrushRowsCount(plhandle: Integer; count: Integer) */

void __stdcall SetPlayerStretchBrushRowsCount(int plhandle,int count)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    FUN_0079afbc(*(undefined4 *)(iVar2 + 0x48),count);
  }
  return;
}


// ====================================================================== //
// addr:      00698894
// name:      SetPlayerStretchBrushUseOffset
// signature: DWS-native: procedure SetPlayerStretchBrushUseOffset(plhandle: Integer; useoffset: Boolean; offsetx, offsety, offsetz: Float)
// body_size: 51
// callers (0): (none)
// callees (2): FUN_00706180, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPlayerStretchBrushUseOffset(plhandle: Integer; useoffset: Boolean;
   offsetx, offsety, offsetz: Float) */

void __stdcall
SetPlayerStretchBrushUseOffset
          (int plhandle,bool useoffset,float offsetx,float offsety,float offsetz)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    iVar2 = *(int *)(iVar2 + 0x48);
    *(bool *)(iVar2 + 0x30) = useoffset;
    *(float *)(iVar2 + 0x34) = offsetx;
    *(float *)(iVar2 + 0x38) = offsety;
    *(float *)(iVar2 + 0x3c) = offsetz;
  }
  return;
}


// ====================================================================== //
// addr:      006992c8
// name:      SetPlayerStretchLogicLinesGO
// signature: DWS-native: procedure SetPlayerStretchLogicLinesGO(plhandle: Integer; gohandle: Integer)
// body_size: 57
// callers (0): (none)
// callees (4): FUN_00706090, FUN_00706180, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure SetPlayerStretchLogicLinesGO(plhandle: Integer; gohandle: Integer) */

void __stdcall SetPlayerStretchLogicLinesGO(int plhandle,int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    uVar1 = GetDMScriptRoot();
    uVar1 = FUN_00706090(uVar1,gohandle);
    GetDMScriptRoot();
    iVar2 = GetPlayersCollection();
    *(undefined4 *)(*(int *)(iVar2 + 0x48) + 0x4c) = uVar1;
  }
  return;
}


