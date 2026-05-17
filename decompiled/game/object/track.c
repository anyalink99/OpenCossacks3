// =============================================================== //
// Bucket: game/object/track
// Functions: 76
// =============================================================== //
//
// Table of contents:
//   GameObjectTrackPointAddByHandle                              @ 00646884  body=75, callers=0
//   GameObjectTrackPointAddFollowPointByHandle                   @ 00647b98  body=64, callers=0
//   GameObjectTrackPointClearByHandle                            @ 00646804  body=35, callers=0
//   GameObjectTrackPointClearFollowPointsByHandle                @ 00647bd8  body=35, callers=0
//   GameObjectTrackPointDeleteByHandle                           @ 006469f4  body=53, callers=0
//   GameObjectTrackPointInsertByHandle                           @ 00646930  body=78, callers=0
//   GameObjectTrackPointSetByHandle                              @ 00646980  body=116, callers=0
//   GetGameObjectTrackPointAnimationNameMoveByHandle             @ 0064644c  body=58, callers=0
//   GetGameObjectTrackPointAnimationNameStandByHandle            @ 00646554  body=58, callers=0
//   GetGameObjectTrackPointCoordsByIndexByHandle                 @ 0064da04  body=113, callers=0
//   GetGameObjectTrackPointCorrectIntervalByHandle               @ 00655ed4  body=40, callers=0
//   GetGameObjectTrackPointCountByHandle                         @ 0064be54  body=39, callers=0
//   GetGameObjectTrackPointCurrentPointDirectionXByHandle        @ 0064be7c  body=65, callers=0
//   GetGameObjectTrackPointCurrentPointDirectionYByHandle        @ 0064bec0  body=63, callers=0
//   GetGameObjectTrackPointCurrentPointDirectionZByHandle        @ 0064bf00  body=63, callers=0
//   GetGameObjectTrackPointCurrentPointIndexByHandle             @ 0064638c  body=37, callers=0
//   GetGameObjectTrackPointCurrentPresetByHandle                 @ 00650568  body=66, callers=0
//   GetGameObjectTrackPointEndPointIndexByHandle                 @ 00646708  body=39, callers=0
//   GetGameObjectTrackPointExtPoint                              @ 006506a8  body=56, callers=0
//   GetGameObjectTrackPointExtPointEnabled                       @ 006504fc  body=37, callers=0
//   GetGameObjectTrackPointFollowTheFlagmanPointIndexByHandle    @ 00647c24  body=41, callers=0
//   GetGameObjectTrackPointIndexDirectionXByHandle               @ 0064bf40  body=68, callers=0
//   GetGameObjectTrackPointIndexDirectionYByHandle               @ 0064bf84  body=66, callers=0
//   GetGameObjectTrackPointIndexDirectionZByHandle               @ 0064bfc8  body=66, callers=0
//   GetGameObjectTrackPointMoveStepByHandle                      @ 0064786c  body=48, callers=0
//   GetGameObjectTrackPointMoveStepIntervalByHandle              @ 00647790  body=37, callers=0
//   GetGameObjectTrackPointMovementModeByHandle                  @ 00646260  body=62, callers=0
//   GetGameObjectTrackPointMovementModeIntByHandle               @ 006462cc  body=46, callers=0
//   GetGameObjectTrackPointNewPresetByHandle                     @ 006505f0  body=66, callers=0
//   GetGameObjectTrackPointOnStateExtPointReached                @ 006503d4  body=45, callers=0
//   GetGameObjectTrackPointOnStatePresetSwitchReached            @ 006504a4  body=48, callers=0
//   GetGameObjectTrackPointPresetFBAnimationByHandle             @ 00650434  body=61, callers=0
//   GetGameObjectTrackPointRaycastArrow                          @ 00646780  body=43, callers=0
//   GetGameObjectTrackPointSkipEpsilonByHandle                   @ 006574b8  body=51, callers=0
//   GetGameObjectTrackPointSkipFactorByHandle                    @ 006573f8  body=51, callers=0
//   GetGameObjectTrackPointSkipPointsByHandle                    @ 00657344  body=40, callers=0
//   GetGameObjectTrackPointSkipQuadTreeByHandle                  @ 0065756c  body=40, callers=0
//   GetGameObjectTrackPointStartPointIndexByHandle               @ 006466b8  body=39, callers=0
//   GetGameObjectTrackPointTagByIndexByHandle                    @ 006575bc  body=72, callers=0
//   GetGameObjectTrackPointTurnStepByHandle                      @ 006479c8  body=48, callers=0
//   GetGameObjectTrackPointTurnStepIntervalByHandle              @ 0064791c  body=37, callers=0
//   GetGameObjectTrackPointUseAnimationCyclesByHandle            @ 006465bc  body=41, callers=0
//   GetGameObjectTrackPointVisibleByHandle                       @ 006572a0  body=37, callers=0
//   SetGameObjectTrackPointAnimationNamesByHandle                @ 006464d4  body=62, callers=0
//   SetGameObjectTrackPointCorrectIntervalByHandle               @ 00655efc  body=39, callers=0
//   SetGameObjectTrackPointCurrentPointIndexByHandle             @ 006463e4  body=38, callers=0
//   SetGameObjectTrackPointCurrentPresetByHandle                 @ 00650524  body=66, callers=0
//   SetGameObjectTrackPointExtPoint                              @ 00650668  body=64, callers=0
//   SetGameObjectTrackPointExtPointEnabled                       @ 006504d4  body=38, callers=0
//   SetGameObjectTrackPointFollowAnimMove                        @ 00647b38  body=47, callers=0
//   SetGameObjectTrackPointFollowAnimStand                       @ 00647b68  body=47, callers=0
//   SetGameObjectTrackPointFollowAutoMovement                    @ 00647a48  body=39, callers=0
//   SetGameObjectTrackPointFollowMaxMoveStep                     @ 00647a98  body=39, callers=0
//   SetGameObjectTrackPointFollowMaxTurnStep                     @ 00647ae8  body=39, callers=0
//   SetGameObjectTrackPointFollowMinMoveStep                     @ 00647a70  body=39, callers=0
//   SetGameObjectTrackPointFollowMinTurnStep                     @ 00647ac0  body=39, callers=0
//   SetGameObjectTrackPointFollowMoveMaxRange                    @ 00647b10  body=39, callers=0
//   SetGameObjectTrackPointFollowTheFlagmanByHandle              @ 00647bfc  body=39, callers=0
//   SetGameObjectTrackPointMoveStepByHandle                      @ 006478cc  body=38, callers=0
//   SetGameObjectTrackPointMoveStepIntervalByHandle              @ 006477b8  body=36, callers=0
//   SetGameObjectTrackPointMovementModeByHandle                  @ 00646330  body=49, callers=0
//   SetGameObjectTrackPointNewPresetByHandle                     @ 006505ac  body=66, callers=0
//   SetGameObjectTrackPointOnStateExtPointReached                @ 006503a4  body=45, callers=0
//   SetGameObjectTrackPointOnStatePresetSwitchReached            @ 00650474  body=47, callers=0
//   SetGameObjectTrackPointPresetFBAnimationByHandle             @ 00650404  body=47, callers=0
//   SetGameObjectTrackPointPresetForceUpdate                     @ 00650634  body=50, callers=0
//   SetGameObjectTrackPointRaycastArrow                          @ 00646730  body=75, callers=0
//   SetGameObjectTrackPointSkipEpsilonByHandle                   @ 006574ec  body=39, callers=0
//   SetGameObjectTrackPointSkipFactorByHandle                    @ 0065742c  body=39, callers=0
//   SetGameObjectTrackPointSkipPointsByHandle                    @ 0065736c  body=39, callers=0
//   SetGameObjectTrackPointSkipQuadTreeByHandle                  @ 00657594  body=39, callers=0
//   SetGameObjectTrackPointTagByIndexByHandle                    @ 00657604  body=71, callers=0
//   SetGameObjectTrackPointTurnStepByHandle                      @ 00647a24  body=36, callers=0
//   SetGameObjectTrackPointTurnStepIntervalByHandle              @ 00647970  body=36, callers=0
//   SetGameObjectTrackPointUseAnimationCyclesByHandle            @ 00646640  body=75, callers=0
//   SetGameObjectTrackPointVisibleByHandle                       @ 006572c8  body=36, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      00646884
// name:      GameObjectTrackPointAddByHandle
// signature: DWS-native: procedure GameObjectTrackPointAddByHandle(gohandle: Integer; x: Float; y: Float; z: Float)
// body_size: 75
// callers (0): (none)
// callees (5): FUN_004a2144, FUN_00706090, FUN_007d223c, FUN_007d5a40, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectTrackPointAddByHandle(gohandle: Integer; x: Float; y: Float; z:
   Float) */

void __stdcall GameObjectTrackPointAddByHandle(int gohandle,float x,float y,float z)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 local_10 [12];
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_004a2144(local_10);
    FUN_007d5a40(*(undefined4 *)(iVar2 + 0xcc),local_10);
    FUN_007d223c(*(undefined4 *)(iVar2 + 0xcc));
  }
  return;
}


// ====================================================================== //
// addr:      00647b98
// name:      GameObjectTrackPointAddFollowPointByHandle
// signature: DWS-native: procedure GameObjectTrackPointAddFollowPointByHandle(gohandle: Integer; x, y, z: Float)
// body_size: 64
// callers (0): (none)
// callees (4): FUN_004a2144, FUN_00706090, FUN_007d5d38, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectTrackPointAddFollowPointByHandle(gohandle: Integer; x, y, z:
   Float) */

void __stdcall GameObjectTrackPointAddFollowPointByHandle(int gohandle,float x,float y,float z)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 local_10 [12];
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_004a2144(local_10);
    FUN_007d5d38(*(undefined4 *)(iVar2 + 0xcc),local_10);
  }
  return;
}


// ====================================================================== //
// addr:      00646804
// name:      GameObjectTrackPointClearByHandle
// signature: DWS-native: procedure GameObjectTrackPointClearByHandle(gohandle: Integer)
// body_size: 35
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007d5ac0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectTrackPointClearByHandle(gohandle: Integer) */

void __stdcall GameObjectTrackPointClearByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007d5ac0(*(undefined4 *)(iVar2 + 0xcc));
  }
  return;
}


// ====================================================================== //
// addr:      00647bd8
// name:      GameObjectTrackPointClearFollowPointsByHandle
// signature: DWS-native: procedure GameObjectTrackPointClearFollowPointsByHandle(gohandle: Integer)
// body_size: 35
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007d5dc8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectTrackPointClearFollowPointsByHandle(gohandle: Integer) */

void __stdcall GameObjectTrackPointClearFollowPointsByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007d5dc8(*(undefined4 *)(iVar2 + 0xcc));
  }
  return;
}


// ====================================================================== //
// addr:      006469f4
// name:      GameObjectTrackPointDeleteByHandle
// signature: DWS-native: procedure GameObjectTrackPointDeleteByHandle(gohandle: Integer; ind: Integer)
// body_size: 53
// callers (0): (none)
// callees (4): FUN_00706090, FUN_007d223c, FUN_007d5a8c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectTrackPointDeleteByHandle(gohandle: Integer; ind: Integer) */

void __stdcall GameObjectTrackPointDeleteByHandle(int gohandle,int ind)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007d5a8c(*(undefined4 *)(iVar2 + 0xcc),ind);
    FUN_007d223c(*(undefined4 *)(iVar2 + 0xcc));
  }
  return;
}


// ====================================================================== //
// addr:      00646930
// name:      GameObjectTrackPointInsertByHandle
// signature: DWS-native: procedure GameObjectTrackPointInsertByHandle(gohandle: Integer; ind: Integer; x: Float; y: Float; z: Float)
// body_size: 78
// callers (0): (none)
// callees (5): FUN_004a2144, FUN_00706090, FUN_007d223c, FUN_007d5a50, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectTrackPointInsertByHandle(gohandle: Integer; ind: Integer; x:
   Float; y: Float; z: Float) */

void __stdcall GameObjectTrackPointInsertByHandle(int gohandle,int ind,float x,float y,float z)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 local_10 [12];
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_004a2144(local_10);
    FUN_007d5a50(*(undefined4 *)(iVar2 + 0xcc),ind,local_10);
    FUN_007d223c(*(undefined4 *)(iVar2 + 0xcc));
  }
  return;
}


// ====================================================================== //
// addr:      00646980
// name:      GameObjectTrackPointSetByHandle
// signature: DWS-native: procedure GameObjectTrackPointSetByHandle(gohandle: Integer; ind: Integer; x: Float; y: Float; z: Float)
// body_size: 116
// callers (0): (none)
// callees (6): FUN_004a2144, FUN_00706090, FUN_007d1e20, FUN_007d223c, FUN_007d5a2c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectTrackPointSetByHandle(gohandle: Integer; ind: Integer; x: Float;
   y: Float; z: Float) */

void __stdcall GameObjectTrackPointSetByHandle(int gohandle,int ind,float x,float y,float z)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if ((iVar2 != 0) && (-1 < ind)) {
    iVar3 = FUN_007d1e20(*(undefined4 *)(iVar2 + 0xcc));
    if (ind < iVar3) {
      FUN_004a2144(&local_10);
      iVar3 = FUN_007d5a2c(*(undefined4 *)(iVar2 + 0xcc),ind);
      *(undefined4 *)(iVar3 + 4) = local_10;
      *(undefined4 *)(iVar3 + 8) = local_c;
      *(undefined4 *)(iVar3 + 0xc) = local_8;
      FUN_007d223c(*(undefined4 *)(iVar2 + 0xcc));
    }
  }
  return;
}


// ====================================================================== //
// addr:      0064644c
// name:      GetGameObjectTrackPointAnimationNameMoveByHandle
// signature: DWS-native: function GetGameObjectTrackPointAnimationNameMoveByHandle(gohandle: Integer): String
// body_size: 58
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTrackPointAnimationNameMoveByHandle(gohandle: Integer): String
    */

char * __stdcall GetGameObjectTrackPointAnimationNameMoveByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(gohandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(gohandle,*(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x4c));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00646554
// name:      GetGameObjectTrackPointAnimationNameStandByHandle
// signature: DWS-native: function GetGameObjectTrackPointAnimationNameStandByHandle(gohandle: Integer): String
// body_size: 58
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTrackPointAnimationNameStandByHandle(gohandle: Integer): String
    */

char * __stdcall GetGameObjectTrackPointAnimationNameStandByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(gohandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(gohandle,*(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x50));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0064da04
// name:      GetGameObjectTrackPointCoordsByIndexByHandle
// signature: DWS-native: procedure GetGameObjectTrackPointCoordsByIndexByHandle(gohandle: Integer; index: Integer; var x: Float; var y: Float; var z: Float)
// body_size: 113
// callers (0): (none)
// callees (4): FUN_00706090, FUN_007d1e20, FUN_007d5a2c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGameObjectTrackPointCoordsByIndexByHandle(gohandle: Integer; index:
   Integer; var x: Float; var y: Float; var z: Float) */

void __stdcall
GetGameObjectTrackPointCoordsByIndexByHandle(int gohandle,int index,float *x,float *y,float *z)

{
  float fVar1;
  float fVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_00706090(uVar3,gohandle);
  if ((iVar4 != 0) && (-1 < index)) {
    iVar5 = FUN_007d1e20(*(undefined4 *)(iVar4 + 0xcc));
    if (index < iVar5) {
      iVar4 = FUN_007d5a2c(*(undefined4 *)(iVar4 + 0xcc),index);
      fVar1 = *(float *)(iVar4 + 8);
      fVar2 = *(float *)(iVar4 + 0xc);
      *x = *(float *)(iVar4 + 4);
      *y = fVar1;
      *z = fVar2;
    }
  }
  return;
}


// ====================================================================== //
// addr:      00655ed4
// name:      GetGameObjectTrackPointCorrectIntervalByHandle
// signature: DWS-native: function GetGameObjectTrackPointCorrectIntervalByHandle(const gohnd: Integer): Boolean
// body_size: 40
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTrackPointCorrectIntervalByHandle(const gohnd: Integer):
   Boolean */

bool __stdcall GetGameObjectTrackPointCorrectIntervalByHandle(int gohnd)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohnd);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(*(int *)(iVar3 + 0xcc) + 0x108);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      0064be54
// name:      GetGameObjectTrackPointCountByHandle
// signature: DWS-native: function GetGameObjectTrackPointCountByHandle(gohandle: Integer): Integer
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007d1e20, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTrackPointCountByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectTrackPointCountByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007d1e20(*(undefined4 *)(iVar2 + 0xcc));
  }
  return iVar2;
}


// ====================================================================== //
// addr:      0064be7c
// name:      GetGameObjectTrackPointCurrentPointDirectionXByHandle
// signature: DWS-native: function GetGameObjectTrackPointCurrentPointDirectionXByHandle(gohandle: Integer): Float
// body_size: 65
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007d4d78, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTrackPointCurrentPointDirectionXByHandle(gohandle: Integer):
   Float */

float __stdcall GetGameObjectTrackPointCurrentPointDirectionXByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  float local_14 [4];
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    local_14[0] = 0.0;
  }
  else {
    FUN_007d4d78(*(undefined4 *)(iVar2 + 0xcc),local_14);
  }
  return local_14[0];
}


// ====================================================================== //
// addr:      0064bec0
// name:      GetGameObjectTrackPointCurrentPointDirectionYByHandle
// signature: DWS-native: function GetGameObjectTrackPointCurrentPointDirectionYByHandle(gohandle: Integer): Float
// body_size: 63
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007d4d78, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTrackPointCurrentPointDirectionYByHandle(gohandle: Integer):
   Float */

float __stdcall GetGameObjectTrackPointCurrentPointDirectionYByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 local_14 [4];
  float local_10;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    local_10 = 0.0;
  }
  else {
    FUN_007d4d78(*(undefined4 *)(iVar2 + 0xcc),local_14);
  }
  return local_10;
}


// ====================================================================== //
// addr:      0064bf00
// name:      GetGameObjectTrackPointCurrentPointDirectionZByHandle
// signature: DWS-native: function GetGameObjectTrackPointCurrentPointDirectionZByHandle(gohandle: Integer): Float
// body_size: 63
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007d4d78, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTrackPointCurrentPointDirectionZByHandle(gohandle: Integer):
   Float */

float __stdcall GetGameObjectTrackPointCurrentPointDirectionZByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 local_14 [8];
  float local_c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    local_c = 0.0;
  }
  else {
    FUN_007d4d78(*(undefined4 *)(iVar2 + 0xcc),local_14);
  }
  return local_c;
}


// ====================================================================== //
// addr:      0064638c
// name:      GetGameObjectTrackPointCurrentPointIndexByHandle
// signature: DWS-native: function GetGameObjectTrackPointCurrentPointIndexByHandle(gohandle: Integer): Integer
// body_size: 37
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTrackPointCurrentPointIndexByHandle(gohandle: Integer): Integer
    */

int __stdcall GetGameObjectTrackPointCurrentPointIndexByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(*(int *)(iVar2 + 0xcc) + 0x44);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00650568
// name:      GetGameObjectTrackPointCurrentPresetByHandle
// signature: DWS-native: function GetGameObjectTrackPointCurrentPresetByHandle(gohandle: Integer): String
// body_size: 66
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTrackPointCurrentPresetByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectTrackPointCurrentPresetByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,in_stack_00000008);
  pcVar3 = (char *)0x0;
  if ((iVar2 != 0) && (pcVar3 = *(char **)(iVar2 + 0xcc), *(int *)(pcVar3 + 0xec) != 0)) {
    pcVar3 = (char *)FUN_00405454(gohandle,*(undefined4 *)
                                            (*(int *)(*(int *)(iVar2 + 0xcc) + 0xec) + 8));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00646708
// name:      GetGameObjectTrackPointEndPointIndexByHandle
// signature: DWS-native: function GetGameObjectTrackPointEndPointIndexByHandle(gohandle: Integer): Integer
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007d1e2c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTrackPointEndPointIndexByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectTrackPointEndPointIndexByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007d1e2c(*(undefined4 *)(iVar2 + 0xcc));
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006506a8
// name:      GetGameObjectTrackPointExtPoint
// signature: DWS-native: procedure GetGameObjectTrackPointExtPoint(gohandle: Integer; var x: Float; var y: Float; var z: Float)
// body_size: 56
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGameObjectTrackPointExtPoint(gohandle: Integer; var x: Float; var y:
   Float; var z: Float) */

void __stdcall GetGameObjectTrackPointExtPoint(int gohandle,float *x,float *y,float *z)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    iVar2 = *(int *)(iVar2 + 0xcc);
    *x = *(float *)(iVar2 + 0x10);
    *y = *(float *)(iVar2 + 0x14);
    *z = *(float *)(iVar2 + 0x18);
  }
  return;
}


// ====================================================================== //
// addr:      006504fc
// name:      GetGameObjectTrackPointExtPointEnabled
// signature: DWS-native: function GetGameObjectTrackPointExtPointEnabled(gohandle: Integer): boolean
// body_size: 37
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTrackPointExtPointEnabled(gohandle: Integer): boolean */

bool __stdcall GetGameObjectTrackPointExtPointEnabled(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 unaff_BL;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    unaff_BL = *(undefined1 *)(*(int *)(iVar2 + 0xcc) + 0x1c);
  }
  return (bool)unaff_BL;
}


// ====================================================================== //
// addr:      00647c24
// name:      GetGameObjectTrackPointFollowTheFlagmanPointIndexByHandle
// signature: DWS-native: function GetGameObjectTrackPointFollowTheFlagmanPointIndexByHandle(gohandle: Integer): Integer
// body_size: 41
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTrackPointFollowTheFlagmanPointIndexByHandle(gohandle:
   Integer): Integer */

int __stdcall GetGameObjectTrackPointFollowTheFlagmanPointIndexByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = -1;
  }
  else {
    iVar2 = *(int *)(*(int *)(iVar2 + 0xcc) + 300);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      0064bf40
// name:      GetGameObjectTrackPointIndexDirectionXByHandle
// signature: DWS-native: function GetGameObjectTrackPointIndexDirectionXByHandle(gohandle: Integer; index: Integer): Float
// body_size: 68
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007d4c44, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTrackPointIndexDirectionXByHandle(gohandle: Integer; index:
   Integer): Float */

float __stdcall GetGameObjectTrackPointIndexDirectionXByHandle(int gohandle,int index)

{
  undefined4 uVar1;
  int iVar2;
  float local_14 [4];
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    local_14[0] = 0.0;
  }
  else {
    FUN_007d4c44(*(undefined4 *)(iVar2 + 0xcc),index,local_14);
  }
  return local_14[0];
}


// ====================================================================== //
// addr:      0064bf84
// name:      GetGameObjectTrackPointIndexDirectionYByHandle
// signature: DWS-native: function GetGameObjectTrackPointIndexDirectionYByHandle(gohandle: Integer; index: Integer): Float
// body_size: 66
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007d4c44, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTrackPointIndexDirectionYByHandle(gohandle: Integer; index:
   Integer): Float */

float __stdcall GetGameObjectTrackPointIndexDirectionYByHandle(int gohandle,int index)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 local_14 [4];
  float local_10;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    local_10 = 0.0;
  }
  else {
    FUN_007d4c44(*(undefined4 *)(iVar2 + 0xcc),index,local_14);
  }
  return local_10;
}


// ====================================================================== //
// addr:      0064bfc8
// name:      GetGameObjectTrackPointIndexDirectionZByHandle
// signature: DWS-native: function GetGameObjectTrackPointIndexDirectionZByHandle(gohandle: Integer; index: Integer): Float
// body_size: 66
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007d4c44, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTrackPointIndexDirectionZByHandle(gohandle: Integer; index:
   Integer): Float */

float __stdcall GetGameObjectTrackPointIndexDirectionZByHandle(int gohandle,int index)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 local_14 [8];
  float local_c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    local_c = 0.0;
  }
  else {
    FUN_007d4c44(*(undefined4 *)(iVar2 + 0xcc),index,local_14);
  }
  return local_c;
}


// ====================================================================== //
// addr:      0064786c
// name:      GetGameObjectTrackPointMoveStepByHandle
// signature: DWS-native: function GetGameObjectTrackPointMoveStepByHandle(gohandle: Integer): Float
// body_size: 48
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTrackPointMoveStepByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectTrackPointMoveStepByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(*(int *)(iVar2 + 0xcc) + 0x30);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00647790
// name:      GetGameObjectTrackPointMoveStepIntervalByHandle
// signature: DWS-native: function GetGameObjectTrackPointMoveStepIntervalByHandle(gohandle: Integer): Integer
// body_size: 37
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTrackPointMoveStepIntervalByHandle(gohandle: Integer): Integer
    */

int __stdcall GetGameObjectTrackPointMoveStepIntervalByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(*(int *)(iVar2 + 0xcc) + 0x2c);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00646260
// name:      GetGameObjectTrackPointMovementModeByHandle
// signature: DWS-native: function GetGameObjectTrackPointMovementModeByHandle(gohandle: Integer): String
// body_size: 62
// callers (0): (none)
// callees (4): FUN_00706090, FUN_007d1cf8, FUN_0084707c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTrackPointMovementModeByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectTrackPointMovementModeByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_0084707c(0,gohandle);
  }
  else {
    uVar1 = FUN_007d1cf8(*(undefined4 *)(iVar2 + 0xcc));
    pcVar3 = (char *)FUN_0084707c(uVar1,gohandle);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006462cc
// name:      GetGameObjectTrackPointMovementModeIntByHandle
// signature: DWS-native: function GetGameObjectTrackPointMovementModeIntByHandle(gohandle: Integer): Integer
// body_size: 46
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007d1cf8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTrackPointMovementModeIntByHandle(gohandle: Integer): Integer
    */

int __stdcall GetGameObjectTrackPointMovementModeIntByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    uVar3 = 0;
  }
  else {
    uVar3 = FUN_007d1cf8(*(undefined4 *)(iVar2 + 0xcc));
    uVar3 = uVar3 & 0x7f;
  }
  return uVar3;
}


// ====================================================================== //
// addr:      006505f0
// name:      GetGameObjectTrackPointNewPresetByHandle
// signature: DWS-native: function GetGameObjectTrackPointNewPresetByHandle(gohandle: Integer): String
// body_size: 66
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTrackPointNewPresetByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectTrackPointNewPresetByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,in_stack_00000008);
  pcVar3 = (char *)0x0;
  if ((iVar2 != 0) && (pcVar3 = *(char **)(iVar2 + 0xcc), *(int *)(pcVar3 + 0x11c) != 0)) {
    pcVar3 = (char *)FUN_00405454(gohandle,*(undefined4 *)
                                            (*(int *)(*(int *)(iVar2 + 0xcc) + 0x11c) + 8));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006503d4
// name:      GetGameObjectTrackPointOnStateExtPointReached
// signature: DWS-native: function GetGameObjectTrackPointOnStateExtPointReached(gohandle: Integer): String
// body_size: 45
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTrackPointOnStateExtPointReached(gohandle: Integer): String */

char * __stdcall GetGameObjectTrackPointOnStateExtPointReached(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,in_stack_00000008);
  pcVar3 = (char *)0x0;
  if (iVar2 != 0) {
    pcVar3 = (char *)FUN_00405454(gohandle,*(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x68));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006504a4
// name:      GetGameObjectTrackPointOnStatePresetSwitchReached
// signature: DWS-native: function GetGameObjectTrackPointOnStatePresetSwitchReached(gohandle: Integer): String
// body_size: 48
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTrackPointOnStatePresetSwitchReached(gohandle: Integer): String
    */

char * __stdcall GetGameObjectTrackPointOnStatePresetSwitchReached(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,in_stack_00000008);
  pcVar3 = (char *)0x0;
  if (iVar2 != 0) {
    pcVar3 = (char *)FUN_00405454(gohandle,*(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x118));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00650434
// name:      GetGameObjectTrackPointPresetFBAnimationByHandle
// signature: DWS-native: function GetGameObjectTrackPointPresetFBAnimationByHandle(gohandle: Integer): String
// body_size: 61
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTrackPointPresetFBAnimationByHandle(gohandle: Integer): String
    */

char * __stdcall GetGameObjectTrackPointPresetFBAnimationByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(gohandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(gohandle,*(undefined4 *)(*(int *)(iVar2 + 0xcc) + 0x120));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00646780
// name:      GetGameObjectTrackPointRaycastArrow
// signature: DWS-native: function GetGameObjectTrackPointRaycastArrow(gohandle: Integer): Boolean
// body_size: 43
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTrackPointRaycastArrow(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectTrackPointRaycastArrow(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  bool bVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    bVar3 = true;
  }
  else {
    bVar3 = (*(byte *)(*(int *)(iVar2 + 0xcc) + 0x49) & 4) == 0;
  }
  return bVar3;
}


// ====================================================================== //
// addr:      006574b8
// name:      GetGameObjectTrackPointSkipEpsilonByHandle
// signature: DWS-native: function GetGameObjectTrackPointSkipEpsilonByHandle(const gohnd: Integer): Float
// body_size: 51
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTrackPointSkipEpsilonByHandle(const gohnd: Integer): Float */

float __stdcall GetGameObjectTrackPointSkipEpsilonByHandle(int gohnd)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(*(int *)(iVar2 + 0xcc) + 0x170);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      006573f8
// name:      GetGameObjectTrackPointSkipFactorByHandle
// signature: DWS-native: function GetGameObjectTrackPointSkipFactorByHandle(const gohnd: Integer): Float
// body_size: 51
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTrackPointSkipFactorByHandle(const gohnd: Integer): Float */

float __stdcall GetGameObjectTrackPointSkipFactorByHandle(int gohnd)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(*(int *)(iVar2 + 0xcc) + 0x16c);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00657344
// name:      GetGameObjectTrackPointSkipPointsByHandle
// signature: DWS-native: function GetGameObjectTrackPointSkipPointsByHandle(const gohnd: Integer): Boolean
// body_size: 40
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTrackPointSkipPointsByHandle(const gohnd: Integer): Boolean */

bool __stdcall GetGameObjectTrackPointSkipPointsByHandle(int gohnd)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohnd);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(*(int *)(iVar3 + 0xcc) + 0x168);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      0065756c
// name:      GetGameObjectTrackPointSkipQuadTreeByHandle
// signature: DWS-native: function GetGameObjectTrackPointSkipQuadTreeByHandle(const gohnd: Integer): Integer
// body_size: 40
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTrackPointSkipQuadTreeByHandle(const gohnd: Integer): Integer
    */

int __stdcall GetGameObjectTrackPointSkipQuadTreeByHandle(int gohnd)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(*(int *)(iVar2 + 0xcc) + 0x174);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006466b8
// name:      GetGameObjectTrackPointStartPointIndexByHandle
// signature: DWS-native: function GetGameObjectTrackPointStartPointIndexByHandle(gohandle: Integer): Integer
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007d1e28, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTrackPointStartPointIndexByHandle(gohandle: Integer): Integer
    */

int __stdcall GetGameObjectTrackPointStartPointIndexByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007d1e28(*(undefined4 *)(iVar2 + 0xcc));
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006575bc
// name:      GetGameObjectTrackPointTagByIndexByHandle
// signature: DWS-native: function GetGameObjectTrackPointTagByIndexByHandle(const gohnd, index: Integer): Byte
// body_size: 72
// callers (0): (none)
// callees (4): FUN_00706090, FUN_007d1e20, FUN_007d5a2c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTrackPointTagByIndexByHandle(const gohnd, index: Integer): Byte
    */

byte __stdcall GetGameObjectTrackPointTagByIndexByHandle(int gohnd,int index)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (((iVar2 != 0) && (-1 < index)) &&
     (iVar3 = FUN_007d1e20(*(undefined4 *)(iVar2 + 0xcc)), index < iVar3)) {
    iVar2 = FUN_007d5a2c(*(undefined4 *)(iVar2 + 0xcc),index);
    return *(byte *)(iVar2 + 0x14);
  }
  return 0;
}


// ====================================================================== //
// addr:      006479c8
// name:      GetGameObjectTrackPointTurnStepByHandle
// signature: DWS-native: function GetGameObjectTrackPointTurnStepByHandle(gohandle: Integer): Float
// body_size: 48
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTrackPointTurnStepByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectTrackPointTurnStepByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(*(int *)(iVar2 + 0xcc) + 0x38);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      0064791c
// name:      GetGameObjectTrackPointTurnStepIntervalByHandle
// signature: DWS-native: function GetGameObjectTrackPointTurnStepIntervalByHandle(gohandle: Integer): Integer
// body_size: 37
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTrackPointTurnStepIntervalByHandle(gohandle: Integer): Integer
    */

int __stdcall GetGameObjectTrackPointTurnStepIntervalByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(*(int *)(iVar2 + 0xcc) + 0x34);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006465bc
// name:      GetGameObjectTrackPointUseAnimationCyclesByHandle
// signature: DWS-native: function GetGameObjectTrackPointUseAnimationCyclesByHandle(gohandle: Integer): Boolean
// body_size: 41
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTrackPointUseAnimationCyclesByHandle(gohandle: Integer):
   Boolean */

bool __stdcall GetGameObjectTrackPointUseAnimationCyclesByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  bool bVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    bVar3 = false;
  }
  else {
    bVar3 = (*(byte *)(*(int *)(iVar2 + 0xcc) + 0x49) & 1) != 0;
  }
  return bVar3;
}


// ====================================================================== //
// addr:      006572a0
// name:      GetGameObjectTrackPointVisibleByHandle
// signature: DWS-native: function GetGameObjectTrackPointVisibleByHandle(const gohnd: Integer): Boolean
// body_size: 37
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectTrackPointVisibleByHandle(const gohnd: Integer): Boolean */

bool __stdcall GetGameObjectTrackPointVisibleByHandle(int gohnd)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohnd);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(*(int *)(iVar3 + 0xcc) + 4);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006464d4
// name:      SetGameObjectTrackPointAnimationNamesByHandle
// signature: DWS-native: procedure SetGameObjectTrackPointAnimationNamesByHandle(gohandle: Integer; const animationnamemove: String; const animationnamestand: String)
// body_size: 62
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectTrackPointAnimationNamesByHandle(gohandle: Integer; const
   animationnamemove: String; const animationnamestand: String) */

void __stdcall
SetGameObjectTrackPointAnimationNamesByHandle
          (int gohandle,char *animationnamemove,char *animationnamestand)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_00405454(*(int *)(iVar2 + 0xcc) + 0x4c,animationnamemove);
    FUN_00405454(*(int *)(iVar2 + 0xcc) + 0x50,animationnamestand);
  }
  return;
}


// ====================================================================== //
// addr:      00655efc
// name:      SetGameObjectTrackPointCorrectIntervalByHandle
// signature: DWS-native: procedure SetGameObjectTrackPointCorrectIntervalByHandle(const gohnd: Integer; const val: Boolean)
// body_size: 39
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectTrackPointCorrectIntervalByHandle(const gohnd: Integer; const
   val: Boolean) */

void __stdcall SetGameObjectTrackPointCorrectIntervalByHandle(int gohnd,bool val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 != 0) {
    *(bool *)(*(int *)(iVar2 + 0xcc) + 0x108) = val;
  }
  return;
}


// ====================================================================== //
// addr:      006463e4
// name:      SetGameObjectTrackPointCurrentPointIndexByHandle
// signature: DWS-native: procedure SetGameObjectTrackPointCurrentPointIndexByHandle(gohandle: Integer; currentpointindex: Integer)
// body_size: 38
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007d1d34, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectTrackPointCurrentPointIndexByHandle(gohandle: Integer;
   currentpointindex: Integer) */

void __stdcall SetGameObjectTrackPointCurrentPointIndexByHandle(int gohandle,int currentpointindex)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007d1d34(*(undefined4 *)(iVar2 + 0xcc),currentpointindex);
  }
  return;
}


// ====================================================================== //
// addr:      00650524
// name:      SetGameObjectTrackPointCurrentPresetByHandle
// signature: DWS-native: procedure SetGameObjectTrackPointCurrentPresetByHandle(gohandle: Integer; const apreset: string)
// body_size: 66
// callers (0): (none)
// callees (4): FUN_00706090, FUN_007d2144, FUN_00872708, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectTrackPointCurrentPresetByHandle(gohandle: Integer; const
   apreset: string) */

void __stdcall SetGameObjectTrackPointCurrentPresetByHandle(int gohandle,char *apreset)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    iVar3 = GetDMScriptRoot();
    uVar1 = FUN_00872708(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x158),apreset);
    FUN_007d2144(*(undefined4 *)(iVar2 + 0xcc),uVar1);
  }
  return;
}


// ====================================================================== //
// addr:      00650668
// name:      SetGameObjectTrackPointExtPoint
// signature: DWS-native: procedure SetGameObjectTrackPointExtPoint(gohandle: Integer; x, y, z: Float)
// body_size: 64
// callers (0): (none)
// callees (4): FUN_004a2188, FUN_00706090, FUN_007d23d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectTrackPointExtPoint(gohandle: Integer; x, y, z: Float) */

void __stdcall SetGameObjectTrackPointExtPoint(int gohandle,float x,float y,float z)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 local_10 [12];
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_004a2188(local_10);
    FUN_007d23d8(*(undefined4 *)(iVar2 + 0xcc),local_10);
  }
  return;
}


// ====================================================================== //
// addr:      006504d4
// name:      SetGameObjectTrackPointExtPointEnabled
// signature: DWS-native: procedure SetGameObjectTrackPointExtPointEnabled(gohandle: Integer; enabled: boolean)
// body_size: 38
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007d23cc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectTrackPointExtPointEnabled(gohandle: Integer; enabled: boolean)
    */

void __stdcall SetGameObjectTrackPointExtPointEnabled(int gohandle,bool enabled)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007d23cc(*(undefined4 *)(iVar2 + 0xcc),enabled);
  }
  return;
}


// ====================================================================== //
// addr:      00647b38
// name:      SetGameObjectTrackPointFollowAnimMove
// signature: DWS-native: procedure SetGameObjectTrackPointFollowAnimMove(gohandle: Integer; const s: String)
// body_size: 47
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectTrackPointFollowAnimMove(gohandle: Integer; const s: String)
    */

void __stdcall SetGameObjectTrackPointFollowAnimMove(int gohandle,char *s)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_00405454(*(int *)(iVar2 + 0xcc) + 0x14c,s);
  }
  return;
}


// ====================================================================== //
// addr:      00647b68
// name:      SetGameObjectTrackPointFollowAnimStand
// signature: DWS-native: procedure SetGameObjectTrackPointFollowAnimStand(gohandle: Integer; const s: String)
// body_size: 47
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectTrackPointFollowAnimStand(gohandle: Integer; const s: String)
    */

void __stdcall SetGameObjectTrackPointFollowAnimStand(int gohandle,char *s)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_00405454(*(int *)(iVar2 + 0xcc) + 0x150,s);
  }
  return;
}


// ====================================================================== //
// addr:      00647a48
// name:      SetGameObjectTrackPointFollowAutoMovement
// signature: DWS-native: procedure SetGameObjectTrackPointFollowAutoMovement(gohandle: Integer; bauto: Boolean)
// body_size: 39
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectTrackPointFollowAutoMovement(gohandle: Integer; bauto:
   Boolean) */

void __stdcall SetGameObjectTrackPointFollowAutoMovement(int gohandle,bool bauto)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    *(bool *)(*(int *)(iVar2 + 0xcc) + 0x134) = bauto;
  }
  return;
}


// ====================================================================== //
// addr:      00647a98
// name:      SetGameObjectTrackPointFollowMaxMoveStep
// signature: DWS-native: procedure SetGameObjectTrackPointFollowMaxMoveStep(gohandle: Integer; max: Float)
// body_size: 39
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectTrackPointFollowMaxMoveStep(gohandle: Integer; max: Float) */

void __stdcall SetGameObjectTrackPointFollowMaxMoveStep(int gohandle,float max)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    *(float *)(*(int *)(iVar2 + 0xcc) + 0x13c) = max;
  }
  return;
}


// ====================================================================== //
// addr:      00647ae8
// name:      SetGameObjectTrackPointFollowMaxTurnStep
// signature: DWS-native: procedure SetGameObjectTrackPointFollowMaxTurnStep(gohandle: Integer; max: Float)
// body_size: 39
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectTrackPointFollowMaxTurnStep(gohandle: Integer; max: Float) */

void __stdcall SetGameObjectTrackPointFollowMaxTurnStep(int gohandle,float max)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    *(float *)(*(int *)(iVar2 + 0xcc) + 0x144) = max;
  }
  return;
}


// ====================================================================== //
// addr:      00647a70
// name:      SetGameObjectTrackPointFollowMinMoveStep
// signature: DWS-native: procedure SetGameObjectTrackPointFollowMinMoveStep(gohandle: Integer; min: Float)
// body_size: 39
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectTrackPointFollowMinMoveStep(gohandle: Integer; min: Float) */

void __stdcall SetGameObjectTrackPointFollowMinMoveStep(int gohandle,float min)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    *(float *)(*(int *)(iVar2 + 0xcc) + 0x138) = min;
  }
  return;
}


// ====================================================================== //
// addr:      00647ac0
// name:      SetGameObjectTrackPointFollowMinTurnStep
// signature: DWS-native: procedure SetGameObjectTrackPointFollowMinTurnStep(gohandle: Integer; min: Float)
// body_size: 39
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectTrackPointFollowMinTurnStep(gohandle: Integer; min: Float) */

void __stdcall SetGameObjectTrackPointFollowMinTurnStep(int gohandle,float min)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    *(float *)(*(int *)(iVar2 + 0xcc) + 0x140) = min;
  }
  return;
}


// ====================================================================== //
// addr:      00647b10
// name:      SetGameObjectTrackPointFollowMoveMaxRange
// signature: DWS-native: procedure SetGameObjectTrackPointFollowMoveMaxRange(gohandle: Integer; range: Float)
// body_size: 39
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectTrackPointFollowMoveMaxRange(gohandle: Integer; range: Float)
    */

void __stdcall SetGameObjectTrackPointFollowMoveMaxRange(int gohandle,float range)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    *(float *)(*(int *)(iVar2 + 0xcc) + 0x148) = range;
  }
  return;
}


// ====================================================================== //
// addr:      00647bfc
// name:      SetGameObjectTrackPointFollowTheFlagmanByHandle
// signature: DWS-native: procedure SetGameObjectTrackPointFollowTheFlagmanByHandle(gohandle: Integer; aindex: Integer)
// body_size: 39
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectTrackPointFollowTheFlagmanByHandle(gohandle: Integer; aindex:
   Integer) */

void __stdcall SetGameObjectTrackPointFollowTheFlagmanByHandle(int gohandle,int aindex)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    *(int *)(*(int *)(iVar2 + 0xcc) + 300) = aindex;
  }
  return;
}


// ====================================================================== //
// addr:      006478cc
// name:      SetGameObjectTrackPointMoveStepByHandle
// signature: DWS-native: procedure SetGameObjectTrackPointMoveStepByHandle(gohandle: Integer; movestep: Float)
// body_size: 38
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007d5cf4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectTrackPointMoveStepByHandle(gohandle: Integer; movestep: Float)
    */

void __stdcall SetGameObjectTrackPointMoveStepByHandle(int gohandle,float movestep)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007d5cf4(*(undefined4 *)(iVar2 + 0xcc));
  }
  return;
}


// ====================================================================== //
// addr:      006477b8
// name:      SetGameObjectTrackPointMoveStepIntervalByHandle
// signature: DWS-native: procedure SetGameObjectTrackPointMoveStepIntervalByHandle(gohandle: Integer; movestepinterval: Integer)
// body_size: 36
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectTrackPointMoveStepIntervalByHandle(gohandle: Integer;
   movestepinterval: Integer) */

void __stdcall SetGameObjectTrackPointMoveStepIntervalByHandle(int gohandle,int movestepinterval)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    *(int *)(*(int *)(iVar2 + 0xcc) + 0x2c) = movestepinterval;
  }
  return;
}


// ====================================================================== //
// addr:      00646330
// name:      SetGameObjectTrackPointMovementModeByHandle
// signature: DWS-native: procedure SetGameObjectTrackPointMovementModeByHandle(gohandle: Integer; const movementmode: String)
// body_size: 49
// callers (0): (none)
// callees (4): FUN_00706090, FUN_007d1aa0, FUN_0084709c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectTrackPointMovementModeByHandle(gohandle: Integer; const
   movementmode: String) */

void __stdcall SetGameObjectTrackPointMovementModeByHandle(int gohandle,char *movementmode)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    uVar1 = FUN_0084709c(movementmode);
    FUN_007d1aa0(*(undefined4 *)(iVar2 + 0xcc),uVar1);
  }
  return;
}


// ====================================================================== //
// addr:      006505ac
// name:      SetGameObjectTrackPointNewPresetByHandle
// signature: DWS-native: procedure SetGameObjectTrackPointNewPresetByHandle(gohandle: Integer; const apreset: string)
// body_size: 66
// callers (0): (none)
// callees (4): FUN_00706090, FUN_007d20f8, FUN_00872708, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectTrackPointNewPresetByHandle(gohandle: Integer; const apreset:
   string) */

void __stdcall SetGameObjectTrackPointNewPresetByHandle(int gohandle,char *apreset)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    iVar3 = GetDMScriptRoot();
    uVar1 = FUN_00872708(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x50) + 0x158),apreset);
    FUN_007d20f8(*(undefined4 *)(iVar2 + 0xcc),uVar1);
  }
  return;
}


// ====================================================================== //
// addr:      006503a4
// name:      SetGameObjectTrackPointOnStateExtPointReached
// signature: DWS-native: procedure SetGameObjectTrackPointOnStateExtPointReached(gohandle: Integer; const state: string)
// body_size: 45
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectTrackPointOnStateExtPointReached(gohandle: Integer; const
   state: string) */

void __stdcall SetGameObjectTrackPointOnStateExtPointReached(int gohandle,char *state)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_00405454(*(int *)(iVar2 + 0xcc) + 0x68,state);
  }
  return;
}


// ====================================================================== //
// addr:      00650474
// name:      SetGameObjectTrackPointOnStatePresetSwitchReached
// signature: DWS-native: procedure SetGameObjectTrackPointOnStatePresetSwitchReached(gohandle: Integer; const state: string)
// body_size: 47
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectTrackPointOnStatePresetSwitchReached(gohandle: Integer; const
   state: string) */

void __stdcall SetGameObjectTrackPointOnStatePresetSwitchReached(int gohandle,char *state)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_00405454(*(int *)(iVar2 + 0xcc) + 0x118,state);
  }
  return;
}


// ====================================================================== //
// addr:      00650404
// name:      SetGameObjectTrackPointPresetFBAnimationByHandle
// signature: DWS-native: procedure SetGameObjectTrackPointPresetFBAnimationByHandle(gohandle: Integer; const aanim: string)
// body_size: 47
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectTrackPointPresetFBAnimationByHandle(gohandle: Integer; const
   aanim: string) */

void __stdcall SetGameObjectTrackPointPresetFBAnimationByHandle(int gohandle,char *aanim)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_00405454(*(int *)(iVar2 + 0xcc) + 0x120,aanim);
  }
  return;
}


// ====================================================================== //
// addr:      00650634
// name:      SetGameObjectTrackPointPresetForceUpdate
// signature: DWS-native: procedure SetGameObjectTrackPointPresetForceUpdate(gohandle: Integer)
// body_size: 50
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007d4714, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectTrackPointPresetForceUpdate(gohandle: Integer) */

void __stdcall SetGameObjectTrackPointPresetForceUpdate(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if ((iVar2 != 0) && (*(int *)(*(int *)(iVar2 + 0xcc) + 0xec) != 0)) {
    FUN_007d4714(*(undefined4 *)(iVar2 + 0xcc));
  }
  return;
}


// ====================================================================== //
// addr:      00646730
// name:      SetGameObjectTrackPointRaycastArrow
// signature: DWS-native: procedure SetGameObjectTrackPointRaycastArrow(gohandle: Integer; araycast: Boolean)
// body_size: 75
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectTrackPointRaycastArrow(gohandle: Integer; araycast: Boolean)
    */

void __stdcall SetGameObjectTrackPointRaycastArrow(int gohandle,bool araycast)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    if (araycast) {
      *(byte *)(*(int *)(iVar2 + 0xcc) + 0x49) = *(byte *)(*(int *)(iVar2 + 0xcc) + 0x49) & 0xfb;
    }
    else {
      *(byte *)(*(int *)(iVar2 + 0xcc) + 0x49) = *(byte *)(*(int *)(iVar2 + 0xcc) + 0x49) | 4;
    }
  }
  return;
}


// ====================================================================== //
// addr:      006574ec
// name:      SetGameObjectTrackPointSkipEpsilonByHandle
// signature: DWS-native: procedure SetGameObjectTrackPointSkipEpsilonByHandle(const gohnd: Integer; const val: Float)
// body_size: 39
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectTrackPointSkipEpsilonByHandle(const gohnd: Integer; const val:
   Float) */

void __stdcall SetGameObjectTrackPointSkipEpsilonByHandle(int gohnd,float val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 != 0) {
    *(float *)(*(int *)(iVar2 + 0xcc) + 0x170) = val;
  }
  return;
}


// ====================================================================== //
// addr:      0065742c
// name:      SetGameObjectTrackPointSkipFactorByHandle
// signature: DWS-native: procedure SetGameObjectTrackPointSkipFactorByHandle(const gohnd: Integer; const val: Float)
// body_size: 39
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectTrackPointSkipFactorByHandle(const gohnd: Integer; const val:
   Float) */

void __stdcall SetGameObjectTrackPointSkipFactorByHandle(int gohnd,float val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 != 0) {
    *(float *)(*(int *)(iVar2 + 0xcc) + 0x16c) = val;
  }
  return;
}


// ====================================================================== //
// addr:      0065736c
// name:      SetGameObjectTrackPointSkipPointsByHandle
// signature: DWS-native: procedure SetGameObjectTrackPointSkipPointsByHandle(const gohnd: Integer; const val: Boolean)
// body_size: 39
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectTrackPointSkipPointsByHandle(const gohnd: Integer; const val:
   Boolean) */

void __stdcall SetGameObjectTrackPointSkipPointsByHandle(int gohnd,bool val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 != 0) {
    *(bool *)(*(int *)(iVar2 + 0xcc) + 0x168) = val;
  }
  return;
}


// ====================================================================== //
// addr:      00657594
// name:      SetGameObjectTrackPointSkipQuadTreeByHandle
// signature: DWS-native: procedure SetGameObjectTrackPointSkipQuadTreeByHandle(const gohnd: Integer; const val: Integer)
// body_size: 39
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectTrackPointSkipQuadTreeByHandle(const gohnd: Integer; const
   val: Integer) */

void __stdcall SetGameObjectTrackPointSkipQuadTreeByHandle(int gohnd,int val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 != 0) {
    *(int *)(*(int *)(iVar2 + 0xcc) + 0x174) = val;
  }
  return;
}


// ====================================================================== //
// addr:      00657604
// name:      SetGameObjectTrackPointTagByIndexByHandle
// signature: DWS-native: procedure SetGameObjectTrackPointTagByIndexByHandle(const gohnd, index: Integer; const val: Byte)
// body_size: 71
// callers (0): (none)
// callees (4): FUN_00706090, FUN_007d1e20, FUN_007d5a2c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectTrackPointTagByIndexByHandle(const gohnd, index: Integer;
   const val: Byte) */

void __stdcall SetGameObjectTrackPointTagByIndexByHandle(int gohnd,int index,byte val)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if ((iVar2 != 0) && (-1 < index)) {
    iVar3 = FUN_007d1e20(*(undefined4 *)(iVar2 + 0xcc));
    if (index < iVar3) {
      iVar2 = FUN_007d5a2c(*(undefined4 *)(iVar2 + 0xcc),index);
      *(byte *)(iVar2 + 0x14) = val;
    }
  }
  return;
}


// ====================================================================== //
// addr:      00647a24
// name:      SetGameObjectTrackPointTurnStepByHandle
// signature: DWS-native: procedure SetGameObjectTrackPointTurnStepByHandle(gohandle: Integer; turnstep: Float)
// body_size: 36
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectTrackPointTurnStepByHandle(gohandle: Integer; turnstep: Float)
    */

void __stdcall SetGameObjectTrackPointTurnStepByHandle(int gohandle,float turnstep)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    *(float *)(*(int *)(iVar2 + 0xcc) + 0x38) = turnstep;
  }
  return;
}


// ====================================================================== //
// addr:      00647970
// name:      SetGameObjectTrackPointTurnStepIntervalByHandle
// signature: DWS-native: procedure SetGameObjectTrackPointTurnStepIntervalByHandle(gohandle: Integer; turnstepinterval: Integer)
// body_size: 36
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectTrackPointTurnStepIntervalByHandle(gohandle: Integer;
   turnstepinterval: Integer) */

void __stdcall SetGameObjectTrackPointTurnStepIntervalByHandle(int gohandle,int turnstepinterval)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    *(int *)(*(int *)(iVar2 + 0xcc) + 0x34) = turnstepinterval;
  }
  return;
}


// ====================================================================== //
// addr:      00646640
// name:      SetGameObjectTrackPointUseAnimationCyclesByHandle
// signature: DWS-native: procedure SetGameObjectTrackPointUseAnimationCyclesByHandle(gohandle: Integer; useanimationcycles: Boolean)
// body_size: 75
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectTrackPointUseAnimationCyclesByHandle(gohandle: Integer;
   useanimationcycles: Boolean) */

void __stdcall
SetGameObjectTrackPointUseAnimationCyclesByHandle(int gohandle,bool useanimationcycles)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    if (useanimationcycles) {
      *(byte *)(*(int *)(iVar2 + 0xcc) + 0x49) = *(byte *)(*(int *)(iVar2 + 0xcc) + 0x49) | 1;
    }
    else {
      *(byte *)(*(int *)(iVar2 + 0xcc) + 0x49) = *(byte *)(*(int *)(iVar2 + 0xcc) + 0x49) & 0xfe;
    }
  }
  return;
}


// ====================================================================== //
// addr:      006572c8
// name:      SetGameObjectTrackPointVisibleByHandle
// signature: DWS-native: procedure SetGameObjectTrackPointVisibleByHandle(const gohnd: Integer; const val: Boolean)
// body_size: 36
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectTrackPointVisibleByHandle(const gohnd: Integer; const val:
   Boolean) */

void __stdcall SetGameObjectTrackPointVisibleByHandle(int gohnd,bool val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 != 0) {
    *(bool *)(*(int *)(iVar2 + 0xcc) + 4) = val;
  }
  return;
}


