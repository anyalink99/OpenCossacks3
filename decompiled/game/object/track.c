// =============================================================== //
// Bucket: game/object/track
// Functions: 76
// =============================================================== //
//
// Table of contents:
//   GameObjectTrackPointAddByHandle                              @ 00646884  body=75, c=0/5
//   GameObjectTrackPointAddFollowPointByHandle                   @ 00647b98  body=64, c=0/4
//   GameObjectTrackPointClearByHandle                            @ 00646804  body=35, c=0/3
//   GameObjectTrackPointClearFollowPointsByHandle                @ 00647bd8  body=35, c=0/3
//   GameObjectTrackPointDeleteByHandle                           @ 006469f4  body=53, c=0/4
//   GameObjectTrackPointInsertByHandle                           @ 00646930  body=78, c=0/5
//   GameObjectTrackPointSetByHandle                              @ 00646980  body=116, c=0/6
//   GetGameObjectTrackPointAnimationNameMoveByHandle             @ 0064644c  body=58, c=0/4
//   GetGameObjectTrackPointAnimationNameStandByHandle            @ 00646554  body=58, c=0/4
//   GetGameObjectTrackPointCoordsByIndexByHandle                 @ 0064da04  body=113, c=0/4
//   GetGameObjectTrackPointCorrectIntervalByHandle               @ 00655ed4  body=40, c=0/2
//   GetGameObjectTrackPointCountByHandle                         @ 0064be54  body=39, c=0/3
//   GetGameObjectTrackPointCurrentPointDirectionXByHandle        @ 0064be7c  body=65, c=0/3
//   GetGameObjectTrackPointCurrentPointDirectionYByHandle        @ 0064bec0  body=63, c=0/3
//   GetGameObjectTrackPointCurrentPointDirectionZByHandle        @ 0064bf00  body=63, c=0/3
//   GetGameObjectTrackPointCurrentPointIndexByHandle             @ 0064638c  body=37, c=0/2
//   GetGameObjectTrackPointCurrentPresetByHandle                 @ 00650568  body=66, c=0/3
//   GetGameObjectTrackPointEndPointIndexByHandle                 @ 00646708  body=39, c=0/3
//   GetGameObjectTrackPointExtPoint                              @ 006506a8  body=56, c=0/2
//   GetGameObjectTrackPointExtPointEnabled                       @ 006504fc  body=37, c=0/2
//   GetGameObjectTrackPointFollowTheFlagmanPointIndexByHandle    @ 00647c24  body=41, c=0/2
//   GetGameObjectTrackPointIndexDirectionXByHandle               @ 0064bf40  body=68, c=0/3
//   GetGameObjectTrackPointIndexDirectionYByHandle               @ 0064bf84  body=66, c=0/3
//   GetGameObjectTrackPointIndexDirectionZByHandle               @ 0064bfc8  body=66, c=0/3
//   GetGameObjectTrackPointMoveStepByHandle                      @ 0064786c  body=48, c=0/2
//   GetGameObjectTrackPointMoveStepIntervalByHandle              @ 00647790  body=37, c=0/2
//   GetGameObjectTrackPointMovementModeByHandle                  @ 00646260  body=62, c=0/4
//   GetGameObjectTrackPointMovementModeIntByHandle               @ 006462cc  body=46, c=0/3
//   GetGameObjectTrackPointNewPresetByHandle                     @ 006505f0  body=66, c=0/3
//   GetGameObjectTrackPointOnStateExtPointReached                @ 006503d4  body=45, c=0/3
//   GetGameObjectTrackPointOnStatePresetSwitchReached            @ 006504a4  body=48, c=0/3
//   GetGameObjectTrackPointPresetFBAnimationByHandle             @ 00650434  body=61, c=0/4
//   GetGameObjectTrackPointRaycastArrow                          @ 00646780  body=43, c=0/2
//   GetGameObjectTrackPointSkipEpsilonByHandle                   @ 006574b8  body=51, c=0/2
//   GetGameObjectTrackPointSkipFactorByHandle                    @ 006573f8  body=51, c=0/2
//   GetGameObjectTrackPointSkipPointsByHandle                    @ 00657344  body=40, c=0/2
//   GetGameObjectTrackPointSkipQuadTreeByHandle                  @ 0065756c  body=40, c=0/2
//   GetGameObjectTrackPointStartPointIndexByHandle               @ 006466b8  body=39, c=0/3
//   GetGameObjectTrackPointTagByIndexByHandle                    @ 006575bc  body=72, c=0/4
//   GetGameObjectTrackPointTurnStepByHandle                      @ 006479c8  body=48, c=0/2
//   GetGameObjectTrackPointTurnStepIntervalByHandle              @ 0064791c  body=37, c=0/2
//   GetGameObjectTrackPointUseAnimationCyclesByHandle            @ 006465bc  body=41, c=0/2
//   GetGameObjectTrackPointVisibleByHandle                       @ 006572a0  body=37, c=0/2
//   SetGameObjectTrackPointAnimationNamesByHandle                @ 006464d4  body=62, c=0/3
//   SetGameObjectTrackPointCorrectIntervalByHandle               @ 00655efc  body=39, c=0/2
//   SetGameObjectTrackPointCurrentPointIndexByHandle             @ 006463e4  body=38, c=0/3
//   SetGameObjectTrackPointCurrentPresetByHandle                 @ 00650524  body=66, c=0/4
//   SetGameObjectTrackPointExtPoint                              @ 00650668  body=64, c=0/4
//   SetGameObjectTrackPointExtPointEnabled                       @ 006504d4  body=38, c=0/3
//   SetGameObjectTrackPointFollowAnimMove                        @ 00647b38  body=47, c=0/3
//   SetGameObjectTrackPointFollowAnimStand                       @ 00647b68  body=47, c=0/3
//   SetGameObjectTrackPointFollowAutoMovement                    @ 00647a48  body=39, c=0/2
//   SetGameObjectTrackPointFollowMaxMoveStep                     @ 00647a98  body=39, c=0/2
//   SetGameObjectTrackPointFollowMaxTurnStep                     @ 00647ae8  body=39, c=0/2
//   SetGameObjectTrackPointFollowMinMoveStep                     @ 00647a70  body=39, c=0/2
//   SetGameObjectTrackPointFollowMinTurnStep                     @ 00647ac0  body=39, c=0/2
//   SetGameObjectTrackPointFollowMoveMaxRange                    @ 00647b10  body=39, c=0/2
//   SetGameObjectTrackPointFollowTheFlagmanByHandle              @ 00647bfc  body=39, c=0/2
//   SetGameObjectTrackPointMoveStepByHandle                      @ 006478cc  body=38, c=0/3
//   SetGameObjectTrackPointMoveStepIntervalByHandle              @ 006477b8  body=36, c=0/2
//   SetGameObjectTrackPointMovementModeByHandle                  @ 00646330  body=49, c=0/4
//   SetGameObjectTrackPointNewPresetByHandle                     @ 006505ac  body=66, c=0/4
//   SetGameObjectTrackPointOnStateExtPointReached                @ 006503a4  body=45, c=0/3
//   SetGameObjectTrackPointOnStatePresetSwitchReached            @ 00650474  body=47, c=0/3
//   SetGameObjectTrackPointPresetFBAnimationByHandle             @ 00650404  body=47, c=0/3
//   SetGameObjectTrackPointPresetForceUpdate                     @ 00650634  body=50, c=0/3
//   SetGameObjectTrackPointRaycastArrow                          @ 00646730  body=75, c=0/2
//   SetGameObjectTrackPointSkipEpsilonByHandle                   @ 006574ec  body=39, c=0/2
//   SetGameObjectTrackPointSkipFactorByHandle                    @ 0065742c  body=39, c=0/2
//   SetGameObjectTrackPointSkipPointsByHandle                    @ 0065736c  body=39, c=0/2
//   SetGameObjectTrackPointSkipQuadTreeByHandle                  @ 00657594  body=39, c=0/2
//   SetGameObjectTrackPointTagByIndexByHandle                    @ 00657604  body=71, c=0/4
//   SetGameObjectTrackPointTurnStepByHandle                      @ 00647a24  body=36, c=0/2
//   SetGameObjectTrackPointTurnStepIntervalByHandle              @ 00647970  body=36, c=0/2
//   SetGameObjectTrackPointUseAnimationCyclesByHandle            @ 00646640  body=75, c=0/2
//   SetGameObjectTrackPointVisibleByHandle                       @ 006572c8  body=36, c=0/2
//
// =============================================================== //

// --- GameObjectTrackPointAddByHandle  @00646884  body=75  c=0/5 ---
//   callees: FUN_007d223c, FUN_007d5a40, GetDMScriptRoot, ValidateGameObjectHandle, _Vector_Init3Reversed


/* DWS-native: procedure GameObjectTrackPointAddByHandle(gohandle: Integer; x: Float; y: Float; z:
   Float) */

void __stdcall GameObjectTrackPointAddByHandle(int gohandle,float x,float y,float z)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined1 local_10 [12];
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    _Vector_Init3Reversed(local_10);
    FUN_007d5a40(*(undefined4 *)&pTVar1->field_0xcc,local_10);
    FUN_007d223c(*(undefined4 *)&pTVar1->field_0xcc);
  }
  return;
}


// --- GameObjectTrackPointAddFollowPointByHandle  @00647b98  body=64  c=0/4 ---
//   callees: FUN_007d5d38, GetDMScriptRoot, ValidateGameObjectHandle, _Vector_Init3Reversed


/* DWS-native: procedure GameObjectTrackPointAddFollowPointByHandle(gohandle: Integer; x, y, z:
   Float) */

void __stdcall GameObjectTrackPointAddFollowPointByHandle(int gohandle,float x,float y,float z)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined1 local_10 [12];
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    _Vector_Init3Reversed(local_10);
    FUN_007d5d38(*(undefined4 *)&pTVar1->field_0xcc,local_10);
  }
  return;
}


// --- GameObjectTrackPointClearByHandle  @00646804  body=35  c=0/3 ---
//   callees: FUN_007d5ac0, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectTrackPointClearByHandle(gohandle: Integer) */

void __stdcall GameObjectTrackPointClearByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007d5ac0(*(undefined4 *)&pTVar1->field_0xcc);
  }
  return;
}


// --- GameObjectTrackPointClearFollowPointsByHandle  @00647bd8  body=35  c=0/3 ---
//   callees: FUN_007d5dc8, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectTrackPointClearFollowPointsByHandle(gohandle: Integer) */

void __stdcall GameObjectTrackPointClearFollowPointsByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007d5dc8(*(undefined4 *)&pTVar1->field_0xcc);
  }
  return;
}


// --- GameObjectTrackPointDeleteByHandle  @006469f4  body=53  c=0/4 ---
//   callees: FUN_007d223c, FUN_007d5a8c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectTrackPointDeleteByHandle(gohandle: Integer; ind: Integer) */

void __stdcall GameObjectTrackPointDeleteByHandle(int gohandle,int ind)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007d5a8c(*(undefined4 *)&pTVar1->field_0xcc,ind);
    FUN_007d223c(*(undefined4 *)&pTVar1->field_0xcc);
  }
  return;
}


// --- GameObjectTrackPointInsertByHandle  @00646930  body=78  c=0/5 ---
//   callees: FUN_007d223c, FUN_007d5a50, GetDMScriptRoot, ValidateGameObjectHandle, _Vector_Init3Reversed


/* DWS-native: procedure GameObjectTrackPointInsertByHandle(gohandle: Integer; ind: Integer; x:
   Float; y: Float; z: Float) */

void __stdcall GameObjectTrackPointInsertByHandle(int gohandle,int ind,float x,float y,float z)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined1 local_10 [12];
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    _Vector_Init3Reversed(local_10);
    FUN_007d5a50(*(undefined4 *)&pTVar1->field_0xcc,ind,local_10);
    FUN_007d223c(*(undefined4 *)&pTVar1->field_0xcc);
  }
  return;
}


// --- GameObjectTrackPointSetByHandle  @00646980  body=116  c=0/6 ---
//   callees: FUN_007d1e20, FUN_007d223c, FUN_007d5a2c, GetDMScriptRoot, ValidateGameObjectHandle, _Vector_Init3Reversed


/* DWS-native: procedure GameObjectTrackPointSetByHandle(gohandle: Integer; ind: Integer; x: Float;
   y: Float; z: Float) */

void __stdcall GameObjectTrackPointSetByHandle(int gohandle,int ind,float x,float y,float z)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if ((pTVar1 != (TGameObject *)0x0) && (-1 < ind)) {
    iVar2 = FUN_007d1e20(*(undefined4 *)&pTVar1->field_0xcc);
    if (ind < iVar2) {
      _Vector_Init3Reversed(&local_10);
      iVar2 = FUN_007d5a2c(*(undefined4 *)&pTVar1->field_0xcc,ind);
      *(undefined4 *)(iVar2 + 4) = local_10;
      *(undefined4 *)(iVar2 + 8) = local_c;
      *(undefined4 *)(iVar2 + 0xc) = local_8;
      FUN_007d223c(*(undefined4 *)&pTVar1->field_0xcc);
    }
  }
  return;
}


// --- GetGameObjectTrackPointAnimationNameMoveByHandle  @0064644c  body=58  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectTrackPointAnimationNameMoveByHandle(gohandle: Integer): String
    */

char * __stdcall GetGameObjectTrackPointAnimationNameMoveByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,in_stack_00000008);
  if (pTVar1 == (TGameObject *)0x0) {
    gohandle = (int)_System_LStrClr((char **)gohandle);
  }
  else {
    _System_LStrAsg((char **)gohandle,*(char **)(*(int *)&pTVar1->field_0xcc + 0x4c));
  }
  return (char *)gohandle;
}


// --- GetGameObjectTrackPointAnimationNameStandByHandle  @00646554  body=58  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectTrackPointAnimationNameStandByHandle(gohandle: Integer): String
    */

char * __stdcall GetGameObjectTrackPointAnimationNameStandByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,in_stack_00000008);
  if (pTVar1 == (TGameObject *)0x0) {
    gohandle = (int)_System_LStrClr((char **)gohandle);
  }
  else {
    _System_LStrAsg((char **)gohandle,*(char **)(*(int *)&pTVar1->field_0xcc + 0x50));
  }
  return (char *)gohandle;
}


// --- GetGameObjectTrackPointCoordsByIndexByHandle  @0064da04  body=113  c=0/4 ---
//   callees: FUN_007d1e20, FUN_007d5a2c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GetGameObjectTrackPointCoordsByIndexByHandle(gohandle: Integer; index:
   Integer; var x: Float; var y: Float; var z: Float) */

void __stdcall
GetGameObjectTrackPointCoordsByIndexByHandle(int gohandle,int index,float *x,float *y,float *z)

{
  float fVar1;
  float fVar2;
  DMScriptRoot *root;
  TGameObject *pTVar3;
  int iVar4;
  
  root = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if ((pTVar3 != (TGameObject *)0x0) && (-1 < index)) {
    iVar4 = FUN_007d1e20(*(undefined4 *)&pTVar3->field_0xcc);
    if (index < iVar4) {
      iVar4 = FUN_007d5a2c(*(undefined4 *)&pTVar3->field_0xcc,index);
      fVar1 = *(float *)(iVar4 + 8);
      fVar2 = *(float *)(iVar4 + 0xc);
      *x = *(float *)(iVar4 + 4);
      *y = fVar1;
      *z = fVar2;
    }
  }
  return;
}


// --- GetGameObjectTrackPointCorrectIntervalByHandle  @00655ed4  body=40  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectTrackPointCorrectIntervalByHandle(const gohnd: Integer):
   Boolean */

bool __stdcall GetGameObjectTrackPointCorrectIntervalByHandle(int gohnd)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar2 == (TGameObject *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(*(int *)&pTVar2->field_0xcc + 0x108);
  }
  return (bool)uVar1;
}


// --- GetGameObjectTrackPointCountByHandle  @0064be54  body=39  c=0/3 ---
//   callees: FUN_007d1e20, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectTrackPointCountByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectTrackPointCountByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007d1e20(*(undefined4 *)&pTVar1->field_0xcc);
  }
  return iVar2;
}


// --- GetGameObjectTrackPointCurrentPointDirectionXByHandle  @0064be7c  body=65  c=0/3 ---
//   callees: FUN_007d4d78, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectTrackPointCurrentPointDirectionXByHandle(gohandle: Integer):
   Float */

float __stdcall GetGameObjectTrackPointCurrentPointDirectionXByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  float local_14 [4];
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    local_14[0] = 0.0;
  }
  else {
    FUN_007d4d78(*(undefined4 *)&pTVar1->field_0xcc,local_14);
  }
  return local_14[0];
}


// --- GetGameObjectTrackPointCurrentPointDirectionYByHandle  @0064bec0  body=63  c=0/3 ---
//   callees: FUN_007d4d78, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectTrackPointCurrentPointDirectionYByHandle(gohandle: Integer):
   Float */

float __stdcall GetGameObjectTrackPointCurrentPointDirectionYByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined1 local_14 [4];
  float local_10;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    local_10 = 0.0;
  }
  else {
    FUN_007d4d78(*(undefined4 *)&pTVar1->field_0xcc,local_14);
  }
  return local_10;
}


// --- GetGameObjectTrackPointCurrentPointDirectionZByHandle  @0064bf00  body=63  c=0/3 ---
//   callees: FUN_007d4d78, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectTrackPointCurrentPointDirectionZByHandle(gohandle: Integer):
   Float */

float __stdcall GetGameObjectTrackPointCurrentPointDirectionZByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined1 local_14 [8];
  float local_c;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    local_c = 0.0;
  }
  else {
    FUN_007d4d78(*(undefined4 *)&pTVar1->field_0xcc,local_14);
  }
  return local_c;
}


// --- GetGameObjectTrackPointCurrentPointIndexByHandle  @0064638c  body=37  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectTrackPointCurrentPointIndexByHandle(gohandle: Integer): Integer
    */

int __stdcall GetGameObjectTrackPointCurrentPointIndexByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(*(int *)&pTVar1->field_0xcc + 0x44);
  }
  return iVar2;
}


// --- GetGameObjectTrackPointCurrentPresetByHandle  @00650568  body=66  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg


/* DWS-native: function GetGameObjectTrackPointCurrentPresetByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectTrackPointCurrentPresetByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  char *pcVar2;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,in_stack_00000008);
  pcVar2 = (char *)0x0;
  if ((pTVar1 != (TGameObject *)0x0) &&
     (pcVar2 = *(char **)&pTVar1->field_0xcc, *(int *)(*(char **)&pTVar1->field_0xcc + 0xec) != 0))
  {
    _System_LStrAsg((char **)gohandle,*(char **)(*(int *)(*(int *)&pTVar1->field_0xcc + 0xec) + 8));
    pcVar2 = (char *)gohandle;
  }
  return pcVar2;
}


// --- GetGameObjectTrackPointEndPointIndexByHandle  @00646708  body=39  c=0/3 ---
//   callees: FUN_007d1e2c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectTrackPointEndPointIndexByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectTrackPointEndPointIndexByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007d1e2c(*(undefined4 *)&pTVar1->field_0xcc);
  }
  return iVar2;
}


// --- GetGameObjectTrackPointExtPoint  @006506a8  body=56  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GetGameObjectTrackPointExtPoint(gohandle: Integer; var x: Float; var y:
   Float; var z: Float) */

void __stdcall GetGameObjectTrackPointExtPoint(int gohandle,float *x,float *y,float *z)

{
  int iVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 != (TGameObject *)0x0) {
    iVar1 = *(int *)&pTVar2->field_0xcc;
    *x = *(float *)(iVar1 + 0x10);
    *y = *(float *)(iVar1 + 0x14);
    *z = *(float *)(iVar1 + 0x18);
  }
  return;
}


// --- GetGameObjectTrackPointExtPointEnabled  @006504fc  body=37  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectTrackPointExtPointEnabled(gohandle: Integer): boolean */

bool __stdcall GetGameObjectTrackPointExtPointEnabled(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined1 unaff_BL;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    unaff_BL = *(undefined1 *)(*(int *)&pTVar1->field_0xcc + 0x1c);
  }
  return (bool)unaff_BL;
}


// --- GetGameObjectTrackPointFollowTheFlagmanPointIndexByHandle  @00647c24  body=41  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectTrackPointFollowTheFlagmanPointIndexByHandle(gohandle:
   Integer): Integer */

int __stdcall GetGameObjectTrackPointFollowTheFlagmanPointIndexByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = -1;
  }
  else {
    iVar2 = *(int *)(*(int *)&pTVar1->field_0xcc + 300);
  }
  return iVar2;
}


// --- GetGameObjectTrackPointIndexDirectionXByHandle  @0064bf40  body=68  c=0/3 ---
//   callees: FUN_007d4c44, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectTrackPointIndexDirectionXByHandle(gohandle: Integer; index:
   Integer): Float */

float __stdcall GetGameObjectTrackPointIndexDirectionXByHandle(int gohandle,int index)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  float local_14 [4];
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    local_14[0] = 0.0;
  }
  else {
    FUN_007d4c44(*(undefined4 *)&pTVar1->field_0xcc,index,local_14);
  }
  return local_14[0];
}


// --- GetGameObjectTrackPointIndexDirectionYByHandle  @0064bf84  body=66  c=0/3 ---
//   callees: FUN_007d4c44, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectTrackPointIndexDirectionYByHandle(gohandle: Integer; index:
   Integer): Float */

float __stdcall GetGameObjectTrackPointIndexDirectionYByHandle(int gohandle,int index)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined1 local_14 [4];
  float local_10;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    local_10 = 0.0;
  }
  else {
    FUN_007d4c44(*(undefined4 *)&pTVar1->field_0xcc,index,local_14);
  }
  return local_10;
}


// --- GetGameObjectTrackPointIndexDirectionZByHandle  @0064bfc8  body=66  c=0/3 ---
//   callees: FUN_007d4c44, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectTrackPointIndexDirectionZByHandle(gohandle: Integer; index:
   Integer): Float */

float __stdcall GetGameObjectTrackPointIndexDirectionZByHandle(int gohandle,int index)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined1 local_14 [8];
  float local_c;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    local_c = 0.0;
  }
  else {
    FUN_007d4c44(*(undefined4 *)&pTVar1->field_0xcc,index,local_14);
  }
  return local_c;
}


// --- GetGameObjectTrackPointMoveStepByHandle  @0064786c  body=48  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectTrackPointMoveStepByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectTrackPointMoveStepByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = *(float *)(*(int *)&pTVar1->field_0xcc + 0x30);
  }
  return fVar2;
}


// --- GetGameObjectTrackPointMoveStepIntervalByHandle  @00647790  body=37  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectTrackPointMoveStepIntervalByHandle(gohandle: Integer): Integer
    */

int __stdcall GetGameObjectTrackPointMoveStepIntervalByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(*(int *)&pTVar1->field_0xcc + 0x2c);
  }
  return iVar2;
}


// --- GetGameObjectTrackPointMovementModeByHandle  @00646260  body=62  c=0/4 ---
//   callees: FUN_007d1cf8, FUN_0084707c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectTrackPointMovementModeByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectTrackPointMovementModeByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined4 uVar2;
  char *pcVar3;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,in_stack_00000008);
  if (pTVar1 == (TGameObject *)0x0) {
    pcVar3 = (char *)FUN_0084707c(0,gohandle);
  }
  else {
    uVar2 = FUN_007d1cf8(*(undefined4 *)&pTVar1->field_0xcc);
    pcVar3 = (char *)FUN_0084707c(uVar2,gohandle);
  }
  return pcVar3;
}


// --- GetGameObjectTrackPointMovementModeIntByHandle  @006462cc  body=46  c=0/3 ---
//   callees: FUN_007d1cf8, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectTrackPointMovementModeIntByHandle(gohandle: Integer): Integer
    */

int __stdcall GetGameObjectTrackPointMovementModeIntByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  uint uVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    uVar2 = 0;
  }
  else {
    uVar2 = FUN_007d1cf8(*(undefined4 *)&pTVar1->field_0xcc);
    uVar2 = uVar2 & 0x7f;
  }
  return uVar2;
}


// --- GetGameObjectTrackPointNewPresetByHandle  @006505f0  body=66  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg


/* DWS-native: function GetGameObjectTrackPointNewPresetByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectTrackPointNewPresetByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  char *pcVar2;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,in_stack_00000008);
  pcVar2 = (char *)0x0;
  if ((pTVar1 != (TGameObject *)0x0) &&
     (pcVar2 = *(char **)&pTVar1->field_0xcc, *(int *)(*(char **)&pTVar1->field_0xcc + 0x11c) != 0))
  {
    _System_LStrAsg((char **)gohandle,*(char **)(*(int *)(*(int *)&pTVar1->field_0xcc + 0x11c) + 8))
    ;
    pcVar2 = (char *)gohandle;
  }
  return pcVar2;
}


// --- GetGameObjectTrackPointOnStateExtPointReached  @006503d4  body=45  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg


/* DWS-native: function GetGameObjectTrackPointOnStateExtPointReached(gohandle: Integer): String */

char * __stdcall GetGameObjectTrackPointOnStateExtPointReached(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  char *pcVar2;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,in_stack_00000008);
  pcVar2 = (char *)0x0;
  if (pTVar1 != (TGameObject *)0x0) {
    _System_LStrAsg((char **)gohandle,*(char **)(*(int *)&pTVar1->field_0xcc + 0x68));
    pcVar2 = (char *)gohandle;
  }
  return pcVar2;
}


// --- GetGameObjectTrackPointOnStatePresetSwitchReached  @006504a4  body=48  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg


/* DWS-native: function GetGameObjectTrackPointOnStatePresetSwitchReached(gohandle: Integer): String
    */

char * __stdcall GetGameObjectTrackPointOnStatePresetSwitchReached(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  char *pcVar2;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,in_stack_00000008);
  pcVar2 = (char *)0x0;
  if (pTVar1 != (TGameObject *)0x0) {
    _System_LStrAsg((char **)gohandle,*(char **)(*(int *)&pTVar1->field_0xcc + 0x118));
    pcVar2 = (char *)gohandle;
  }
  return pcVar2;
}


// --- GetGameObjectTrackPointPresetFBAnimationByHandle  @00650434  body=61  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetGameObjectTrackPointPresetFBAnimationByHandle(gohandle: Integer): String
    */

char * __stdcall GetGameObjectTrackPointPresetFBAnimationByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,in_stack_00000008);
  if (pTVar1 == (TGameObject *)0x0) {
    gohandle = (int)_System_LStrClr((char **)gohandle);
  }
  else {
    _System_LStrAsg((char **)gohandle,*(char **)(*(int *)&pTVar1->field_0xcc + 0x120));
  }
  return (char *)gohandle;
}


// --- GetGameObjectTrackPointRaycastArrow  @00646780  body=43  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectTrackPointRaycastArrow(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectTrackPointRaycastArrow(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  bool bVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    bVar2 = true;
  }
  else {
    bVar2 = (*(byte *)(*(int *)&pTVar1->field_0xcc + 0x49) & 4) == 0;
  }
  return bVar2;
}


// --- GetGameObjectTrackPointSkipEpsilonByHandle  @006574b8  body=51  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectTrackPointSkipEpsilonByHandle(const gohnd: Integer): Float */

float __stdcall GetGameObjectTrackPointSkipEpsilonByHandle(int gohnd)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar1 == (TGameObject *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = *(float *)(*(int *)&pTVar1->field_0xcc + 0x170);
  }
  return fVar2;
}


// --- GetGameObjectTrackPointSkipFactorByHandle  @006573f8  body=51  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectTrackPointSkipFactorByHandle(const gohnd: Integer): Float */

float __stdcall GetGameObjectTrackPointSkipFactorByHandle(int gohnd)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar1 == (TGameObject *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = *(float *)(*(int *)&pTVar1->field_0xcc + 0x16c);
  }
  return fVar2;
}


// --- GetGameObjectTrackPointSkipPointsByHandle  @00657344  body=40  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectTrackPointSkipPointsByHandle(const gohnd: Integer): Boolean */

bool __stdcall GetGameObjectTrackPointSkipPointsByHandle(int gohnd)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar2 == (TGameObject *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(*(int *)&pTVar2->field_0xcc + 0x168);
  }
  return (bool)uVar1;
}


// --- GetGameObjectTrackPointSkipQuadTreeByHandle  @0065756c  body=40  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectTrackPointSkipQuadTreeByHandle(const gohnd: Integer): Integer
    */

int __stdcall GetGameObjectTrackPointSkipQuadTreeByHandle(int gohnd)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(*(int *)&pTVar1->field_0xcc + 0x174);
  }
  return iVar2;
}


// --- GetGameObjectTrackPointStartPointIndexByHandle  @006466b8  body=39  c=0/3 ---
//   callees: FUN_007d1e28, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectTrackPointStartPointIndexByHandle(gohandle: Integer): Integer
    */

int __stdcall GetGameObjectTrackPointStartPointIndexByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007d1e28(*(undefined4 *)&pTVar1->field_0xcc);
  }
  return iVar2;
}


// --- GetGameObjectTrackPointTagByIndexByHandle  @006575bc  body=72  c=0/4 ---
//   callees: FUN_007d1e20, FUN_007d5a2c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectTrackPointTagByIndexByHandle(const gohnd, index: Integer): Byte
    */

byte __stdcall GetGameObjectTrackPointTagByIndexByHandle(int gohnd,int index)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (((pTVar1 != (TGameObject *)0x0) && (-1 < index)) &&
     (iVar2 = FUN_007d1e20(*(undefined4 *)&pTVar1->field_0xcc), index < iVar2)) {
    iVar2 = FUN_007d5a2c(*(undefined4 *)&pTVar1->field_0xcc,index);
    return *(byte *)(iVar2 + 0x14);
  }
  return 0;
}


// --- GetGameObjectTrackPointTurnStepByHandle  @006479c8  body=48  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectTrackPointTurnStepByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectTrackPointTurnStepByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = *(float *)(*(int *)&pTVar1->field_0xcc + 0x38);
  }
  return fVar2;
}


// --- GetGameObjectTrackPointTurnStepIntervalByHandle  @0064791c  body=37  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectTrackPointTurnStepIntervalByHandle(gohandle: Integer): Integer
    */

int __stdcall GetGameObjectTrackPointTurnStepIntervalByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(*(int *)&pTVar1->field_0xcc + 0x34);
  }
  return iVar2;
}


// --- GetGameObjectTrackPointUseAnimationCyclesByHandle  @006465bc  body=41  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectTrackPointUseAnimationCyclesByHandle(gohandle: Integer):
   Boolean */

bool __stdcall GetGameObjectTrackPointUseAnimationCyclesByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  bool bVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    bVar2 = false;
  }
  else {
    bVar2 = (*(byte *)(*(int *)&pTVar1->field_0xcc + 0x49) & 1) != 0;
  }
  return bVar2;
}


// --- GetGameObjectTrackPointVisibleByHandle  @006572a0  body=37  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectTrackPointVisibleByHandle(const gohnd: Integer): Boolean */

bool __stdcall GetGameObjectTrackPointVisibleByHandle(int gohnd)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar2 == (TGameObject *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(*(int *)&pTVar2->field_0xcc + 4);
  }
  return (bool)uVar1;
}


// --- SetGameObjectTrackPointAnimationNamesByHandle  @006464d4  body=62  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg


/* DWS-native: procedure SetGameObjectTrackPointAnimationNamesByHandle(gohandle: Integer; const
   animationnamemove: String; const animationnamestand: String) */

void __stdcall
SetGameObjectTrackPointAnimationNamesByHandle
          (int gohandle,char *animationnamemove,char *animationnamestand)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    _System_LStrAsg((char **)(*(int *)&pTVar1->field_0xcc + 0x4c),animationnamemove);
    _System_LStrAsg((char **)(*(int *)&pTVar1->field_0xcc + 0x50),animationnamestand);
  }
  return;
}


// --- SetGameObjectTrackPointCorrectIntervalByHandle  @00655efc  body=39  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectTrackPointCorrectIntervalByHandle(const gohnd: Integer; const
   val: Boolean) */

void __stdcall SetGameObjectTrackPointCorrectIntervalByHandle(int gohnd,bool val)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar1 != (TGameObject *)0x0) {
    *(bool *)(*(int *)&pTVar1->field_0xcc + 0x108) = val;
  }
  return;
}


// --- SetGameObjectTrackPointCurrentPointIndexByHandle  @006463e4  body=38  c=0/3 ---
//   callees: FUN_007d1d34, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectTrackPointCurrentPointIndexByHandle(gohandle: Integer;
   currentpointindex: Integer) */

void __stdcall SetGameObjectTrackPointCurrentPointIndexByHandle(int gohandle,int currentpointindex)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007d1d34(*(undefined4 *)&pTVar1->field_0xcc,currentpointindex);
  }
  return;
}


// --- SetGameObjectTrackPointCurrentPresetByHandle  @00650524  body=66  c=0/4 ---
//   callees: FUN_007d2144, FUN_00872708, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectTrackPointCurrentPresetByHandle(gohandle: Integer; const
   apreset: string) */

void __stdcall SetGameObjectTrackPointCurrentPresetByHandle(int gohandle,char *apreset)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  undefined4 uVar3;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,gohandle);
  if (pTVar2 != (TGameObject *)0x0) {
    pDVar1 = GetDMScriptRoot();
    uVar3 = FUN_00872708(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x158),apreset);
    FUN_007d2144(*(undefined4 *)&pTVar2->field_0xcc,uVar3);
  }
  return;
}


// --- SetGameObjectTrackPointExtPoint  @00650668  body=64  c=0/4 ---
//   callees: FUN_007d23d8, GetDMScriptRoot, ValidateGameObjectHandle, _Vector_Init3Reversed_Alt


/* DWS-native: procedure SetGameObjectTrackPointExtPoint(gohandle: Integer; x, y, z: Float) */

void __stdcall SetGameObjectTrackPointExtPoint(int gohandle,float x,float y,float z)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined1 local_10 [12];
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    _Vector_Init3Reversed_Alt(local_10);
    FUN_007d23d8(*(undefined4 *)&pTVar1->field_0xcc,local_10);
  }
  return;
}


// --- SetGameObjectTrackPointExtPointEnabled  @006504d4  body=38  c=0/3 ---
//   callees: FUN_007d23cc, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectTrackPointExtPointEnabled(gohandle: Integer; enabled: boolean)
    */

void __stdcall SetGameObjectTrackPointExtPointEnabled(int gohandle,bool enabled)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007d23cc(*(undefined4 *)&pTVar1->field_0xcc,enabled);
  }
  return;
}


// --- SetGameObjectTrackPointFollowAnimMove  @00647b38  body=47  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg


/* DWS-native: procedure SetGameObjectTrackPointFollowAnimMove(gohandle: Integer; const s: String)
    */

void __stdcall SetGameObjectTrackPointFollowAnimMove(int gohandle,char *s)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    _System_LStrAsg((char **)(*(int *)&pTVar1->field_0xcc + 0x14c),s);
  }
  return;
}


// --- SetGameObjectTrackPointFollowAnimStand  @00647b68  body=47  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg


/* DWS-native: procedure SetGameObjectTrackPointFollowAnimStand(gohandle: Integer; const s: String)
    */

void __stdcall SetGameObjectTrackPointFollowAnimStand(int gohandle,char *s)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    _System_LStrAsg((char **)(*(int *)&pTVar1->field_0xcc + 0x150),s);
  }
  return;
}


// --- SetGameObjectTrackPointFollowAutoMovement  @00647a48  body=39  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectTrackPointFollowAutoMovement(gohandle: Integer; bauto:
   Boolean) */

void __stdcall SetGameObjectTrackPointFollowAutoMovement(int gohandle,bool bauto)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    *(bool *)(*(int *)&pTVar1->field_0xcc + 0x134) = bauto;
  }
  return;
}


// --- SetGameObjectTrackPointFollowMaxMoveStep  @00647a98  body=39  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectTrackPointFollowMaxMoveStep(gohandle: Integer; max: Float) */

void __stdcall SetGameObjectTrackPointFollowMaxMoveStep(int gohandle,float max)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    *(float *)(*(int *)&pTVar1->field_0xcc + 0x13c) = max;
  }
  return;
}


// --- SetGameObjectTrackPointFollowMaxTurnStep  @00647ae8  body=39  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectTrackPointFollowMaxTurnStep(gohandle: Integer; max: Float) */

void __stdcall SetGameObjectTrackPointFollowMaxTurnStep(int gohandle,float max)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    *(float *)(*(int *)&pTVar1->field_0xcc + 0x144) = max;
  }
  return;
}


// --- SetGameObjectTrackPointFollowMinMoveStep  @00647a70  body=39  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectTrackPointFollowMinMoveStep(gohandle: Integer; min: Float) */

void __stdcall SetGameObjectTrackPointFollowMinMoveStep(int gohandle,float min)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    *(float *)(*(int *)&pTVar1->field_0xcc + 0x138) = min;
  }
  return;
}


// --- SetGameObjectTrackPointFollowMinTurnStep  @00647ac0  body=39  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectTrackPointFollowMinTurnStep(gohandle: Integer; min: Float) */

void __stdcall SetGameObjectTrackPointFollowMinTurnStep(int gohandle,float min)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    *(float *)(*(int *)&pTVar1->field_0xcc + 0x140) = min;
  }
  return;
}


// --- SetGameObjectTrackPointFollowMoveMaxRange  @00647b10  body=39  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectTrackPointFollowMoveMaxRange(gohandle: Integer; range: Float)
    */

void __stdcall SetGameObjectTrackPointFollowMoveMaxRange(int gohandle,float range)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    *(float *)(*(int *)&pTVar1->field_0xcc + 0x148) = range;
  }
  return;
}


// --- SetGameObjectTrackPointFollowTheFlagmanByHandle  @00647bfc  body=39  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectTrackPointFollowTheFlagmanByHandle(gohandle: Integer; aindex:
   Integer) */

void __stdcall SetGameObjectTrackPointFollowTheFlagmanByHandle(int gohandle,int aindex)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    *(int *)(*(int *)&pTVar1->field_0xcc + 300) = aindex;
  }
  return;
}


// --- SetGameObjectTrackPointMoveStepByHandle  @006478cc  body=38  c=0/3 ---
//   callees: FUN_007d5cf4, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectTrackPointMoveStepByHandle(gohandle: Integer; movestep: Float)
    */

void __stdcall SetGameObjectTrackPointMoveStepByHandle(int gohandle,float movestep)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007d5cf4(*(undefined4 *)&pTVar1->field_0xcc);
  }
  return;
}


// --- SetGameObjectTrackPointMoveStepIntervalByHandle  @006477b8  body=36  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectTrackPointMoveStepIntervalByHandle(gohandle: Integer;
   movestepinterval: Integer) */

void __stdcall SetGameObjectTrackPointMoveStepIntervalByHandle(int gohandle,int movestepinterval)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    *(int *)(*(int *)&pTVar1->field_0xcc + 0x2c) = movestepinterval;
  }
  return;
}


// --- SetGameObjectTrackPointMovementModeByHandle  @00646330  body=49  c=0/4 ---
//   callees: FUN_007d1aa0, FUN_0084709c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectTrackPointMovementModeByHandle(gohandle: Integer; const
   movementmode: String) */

void __stdcall SetGameObjectTrackPointMovementModeByHandle(int gohandle,char *movementmode)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined4 uVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    uVar2 = FUN_0084709c(movementmode);
    FUN_007d1aa0(*(undefined4 *)&pTVar1->field_0xcc,uVar2);
  }
  return;
}


// --- SetGameObjectTrackPointNewPresetByHandle  @006505ac  body=66  c=0/4 ---
//   callees: FUN_007d20f8, FUN_00872708, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectTrackPointNewPresetByHandle(gohandle: Integer; const apreset:
   string) */

void __stdcall SetGameObjectTrackPointNewPresetByHandle(int gohandle,char *apreset)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  undefined4 uVar3;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,gohandle);
  if (pTVar2 != (TGameObject *)0x0) {
    pDVar1 = GetDMScriptRoot();
    uVar3 = FUN_00872708(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x158),apreset);
    FUN_007d20f8(*(undefined4 *)&pTVar2->field_0xcc,uVar3);
  }
  return;
}


// --- SetGameObjectTrackPointOnStateExtPointReached  @006503a4  body=45  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg


/* DWS-native: procedure SetGameObjectTrackPointOnStateExtPointReached(gohandle: Integer; const
   state: string) */

void __stdcall SetGameObjectTrackPointOnStateExtPointReached(int gohandle,char *state)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    _System_LStrAsg((char **)(*(int *)&pTVar1->field_0xcc + 0x68),state);
  }
  return;
}


// --- SetGameObjectTrackPointOnStatePresetSwitchReached  @00650474  body=47  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg


/* DWS-native: procedure SetGameObjectTrackPointOnStatePresetSwitchReached(gohandle: Integer; const
   state: string) */

void __stdcall SetGameObjectTrackPointOnStatePresetSwitchReached(int gohandle,char *state)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    _System_LStrAsg((char **)(*(int *)&pTVar1->field_0xcc + 0x118),state);
  }
  return;
}


// --- SetGameObjectTrackPointPresetFBAnimationByHandle  @00650404  body=47  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrAsg


/* DWS-native: procedure SetGameObjectTrackPointPresetFBAnimationByHandle(gohandle: Integer; const
   aanim: string) */

void __stdcall SetGameObjectTrackPointPresetFBAnimationByHandle(int gohandle,char *aanim)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    _System_LStrAsg((char **)(*(int *)&pTVar1->field_0xcc + 0x120),aanim);
  }
  return;
}


// --- SetGameObjectTrackPointPresetForceUpdate  @00650634  body=50  c=0/3 ---
//   callees: FUN_007d4714, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectTrackPointPresetForceUpdate(gohandle: Integer) */

void __stdcall SetGameObjectTrackPointPresetForceUpdate(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if ((pTVar1 != (TGameObject *)0x0) && (*(int *)(*(int *)&pTVar1->field_0xcc + 0xec) != 0)) {
    FUN_007d4714(*(undefined4 *)&pTVar1->field_0xcc);
  }
  return;
}


// --- SetGameObjectTrackPointRaycastArrow  @00646730  body=75  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectTrackPointRaycastArrow(gohandle: Integer; araycast: Boolean)
    */

void __stdcall SetGameObjectTrackPointRaycastArrow(int gohandle,bool araycast)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    if (araycast) {
      *(byte *)(*(int *)&pTVar1->field_0xcc + 0x49) =
           *(byte *)(*(int *)&pTVar1->field_0xcc + 0x49) & 0xfb;
    }
    else {
      *(byte *)(*(int *)&pTVar1->field_0xcc + 0x49) =
           *(byte *)(*(int *)&pTVar1->field_0xcc + 0x49) | 4;
    }
  }
  return;
}


// --- SetGameObjectTrackPointSkipEpsilonByHandle  @006574ec  body=39  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectTrackPointSkipEpsilonByHandle(const gohnd: Integer; const val:
   Float) */

void __stdcall SetGameObjectTrackPointSkipEpsilonByHandle(int gohnd,float val)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar1 != (TGameObject *)0x0) {
    *(float *)(*(int *)&pTVar1->field_0xcc + 0x170) = val;
  }
  return;
}


// --- SetGameObjectTrackPointSkipFactorByHandle  @0065742c  body=39  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectTrackPointSkipFactorByHandle(const gohnd: Integer; const val:
   Float) */

void __stdcall SetGameObjectTrackPointSkipFactorByHandle(int gohnd,float val)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar1 != (TGameObject *)0x0) {
    *(float *)(*(int *)&pTVar1->field_0xcc + 0x16c) = val;
  }
  return;
}


// --- SetGameObjectTrackPointSkipPointsByHandle  @0065736c  body=39  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectTrackPointSkipPointsByHandle(const gohnd: Integer; const val:
   Boolean) */

void __stdcall SetGameObjectTrackPointSkipPointsByHandle(int gohnd,bool val)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar1 != (TGameObject *)0x0) {
    *(bool *)(*(int *)&pTVar1->field_0xcc + 0x168) = val;
  }
  return;
}


// --- SetGameObjectTrackPointSkipQuadTreeByHandle  @00657594  body=39  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectTrackPointSkipQuadTreeByHandle(const gohnd: Integer; const
   val: Integer) */

void __stdcall SetGameObjectTrackPointSkipQuadTreeByHandle(int gohnd,int val)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar1 != (TGameObject *)0x0) {
    *(int *)(*(int *)&pTVar1->field_0xcc + 0x174) = val;
  }
  return;
}


// --- SetGameObjectTrackPointTagByIndexByHandle  @00657604  body=71  c=0/4 ---
//   callees: FUN_007d1e20, FUN_007d5a2c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectTrackPointTagByIndexByHandle(const gohnd, index: Integer;
   const val: Byte) */

void __stdcall SetGameObjectTrackPointTagByIndexByHandle(int gohnd,int index,byte val)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if ((pTVar1 != (TGameObject *)0x0) && (-1 < index)) {
    iVar2 = FUN_007d1e20(*(undefined4 *)&pTVar1->field_0xcc);
    if (index < iVar2) {
      iVar2 = FUN_007d5a2c(*(undefined4 *)&pTVar1->field_0xcc,index);
      *(byte *)(iVar2 + 0x14) = val;
    }
  }
  return;
}


// --- SetGameObjectTrackPointTurnStepByHandle  @00647a24  body=36  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectTrackPointTurnStepByHandle(gohandle: Integer; turnstep: Float)
    */

void __stdcall SetGameObjectTrackPointTurnStepByHandle(int gohandle,float turnstep)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    *(float *)(*(int *)&pTVar1->field_0xcc + 0x38) = turnstep;
  }
  return;
}


// --- SetGameObjectTrackPointTurnStepIntervalByHandle  @00647970  body=36  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectTrackPointTurnStepIntervalByHandle(gohandle: Integer;
   turnstepinterval: Integer) */

void __stdcall SetGameObjectTrackPointTurnStepIntervalByHandle(int gohandle,int turnstepinterval)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    *(int *)(*(int *)&pTVar1->field_0xcc + 0x34) = turnstepinterval;
  }
  return;
}


// --- SetGameObjectTrackPointUseAnimationCyclesByHandle  @00646640  body=75  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectTrackPointUseAnimationCyclesByHandle(gohandle: Integer;
   useanimationcycles: Boolean) */

void __stdcall
SetGameObjectTrackPointUseAnimationCyclesByHandle(int gohandle,bool useanimationcycles)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    if (useanimationcycles) {
      *(byte *)(*(int *)&pTVar1->field_0xcc + 0x49) =
           *(byte *)(*(int *)&pTVar1->field_0xcc + 0x49) | 1;
    }
    else {
      *(byte *)(*(int *)&pTVar1->field_0xcc + 0x49) =
           *(byte *)(*(int *)&pTVar1->field_0xcc + 0x49) & 0xfe;
    }
  }
  return;
}


// --- SetGameObjectTrackPointVisibleByHandle  @006572c8  body=36  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectTrackPointVisibleByHandle(const gohnd: Integer; const val:
   Boolean) */

void __stdcall SetGameObjectTrackPointVisibleByHandle(int gohnd,bool val)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar1 != (TGameObject *)0x0) {
    *(bool *)(*(int *)&pTVar1->field_0xcc + 4) = val;
  }
  return;
}


