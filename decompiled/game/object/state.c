// =============================================================== //
// Bucket: game/object/state
// Functions: 13
// =============================================================== //
//
// Table of contents:
//   GetGameObjectStateCollisionObjectByHandle                    @ 0064d664  body=34, c=0/2
//   GetGameObjectStateMachineActiveByHandle                      @ 006461b0  body=33, c=0/3
//   GetGameObjectStateMachineEnabledByHandle                     @ 0064d994  body=33, c=0/3
//   GetGameObjectStateMachineHandle                              @ 006c52dc  body=39, c=0/3
//   GetGameObjectStateMachineIntervalByHandle                    @ 00648000  body=33, c=0/3
//   GetGameObjectStateNameByHandle                               @ 006480a0  body=51, c=0/4
//   GetGameObjectStateTargetPositionXByHandle                    @ 00647e40  body=45, c=0/2
//   GetGameObjectStateTargetPositionYByHandle                    @ 00647e70  body=45, c=0/2
//   GetGameObjectStateTargetPositionZByHandle                    @ 00647ea0  body=45, c=0/2
//   SetGameObjectStateCollisionObjectByHandle                    @ 0064d688  body=47, c=0/2
//   SetGameObjectStateMachineActiveByHandle                      @ 006461fc  body=32, c=0/3
//   SetGameObjectStateMachineIntervalByHandle                    @ 0064804c  body=32, c=0/3
//   SetGameObjectStateTargetPositionByHandle                     @ 00647fa0  body=60, c=0/4
//
// =============================================================== //

// --- GetGameObjectStateCollisionObjectByHandle  @0064d664  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectStateCollisionObjectByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectStateCollisionObjectByHandle(int gohandle)

{
  undefined *root;
  int iVar1;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,gohandle);
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = *(int *)(iVar1 + 0xb4);
  }
  return iVar1;
}


// --- GetGameObjectStateMachineActiveByHandle  @006461b0  body=33  c=0/3 ---
//   callees: FUN_007c3328, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectStateMachineActiveByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectStateMachineActiveByHandle(int gohandle)

{
  undefined1 uVar1;
  undefined *root;
  int iVar2;
  
  root = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(root,gohandle);
  if (iVar2 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007c3328();
  }
  return (bool)uVar1;
}


// --- GetGameObjectStateMachineEnabledByHandle  @0064d994  body=33  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _TGameObject_IsSyncContextValid


/* DWS-native: function GetGameObjectStateMachineEnabledByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectStateMachineEnabledByHandle(int gohandle)

{
  undefined1 uVar1;
  undefined *root;
  int iVar2;
  
  root = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(root,gohandle);
  if (iVar2 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = _TGameObject_IsSyncContextValid();
  }
  return (bool)uVar1;
}


// --- GetGameObjectStateMachineHandle  @006c52dc  body=39  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _TGameObject_GetSyncContext


/* DWS-native: function GetGameObjectStateMachineHandle(const gohnd: Integer): Integer */

int __stdcall GetGameObjectStateMachineHandle(int gohnd)

{
  undefined *root;
  int iVar1;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,gohnd);
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = _TGameObject_GetSyncContext(iVar1);
  }
  return iVar1;
}


// --- GetGameObjectStateMachineIntervalByHandle  @00648000  body=33  c=0/3 ---
//   callees: FUN_007c3384, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectStateMachineIntervalByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectStateMachineIntervalByHandle(int gohandle)

{
  undefined *root;
  int iVar1;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,gohandle);
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = FUN_007c3384();
  }
  return iVar1;
}


// --- GetGameObjectStateNameByHandle  @006480a0  body=51  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrClr, _TGameObject_GetStateName


/* DWS-native: function GetGameObjectStateNameByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectStateNameByHandle(int gohandle)

{
  undefined *root;
  int iVar1;
  char *pcVar2;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,in_stack_00000008);
  if (iVar1 == 0) {
    pcVar2 = _System_LStrClr((char **)gohandle);
  }
  else {
    pcVar2 = (char *)_TGameObject_GetStateName(iVar1,gohandle);
  }
  return pcVar2;
}


// --- GetGameObjectStateTargetPositionXByHandle  @00647e40  body=45  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectStateTargetPositionXByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectStateTargetPositionXByHandle(int gohandle)

{
  undefined *root;
  int iVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,gohandle);
  if (iVar1 == 0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = *(float *)(iVar1 + 0xb8);
  }
  return fVar2;
}


// --- GetGameObjectStateTargetPositionYByHandle  @00647e70  body=45  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectStateTargetPositionYByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectStateTargetPositionYByHandle(int gohandle)

{
  undefined *root;
  int iVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,gohandle);
  if (iVar1 == 0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = *(float *)(iVar1 + 0xbc);
  }
  return fVar2;
}


// --- GetGameObjectStateTargetPositionZByHandle  @00647ea0  body=45  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectStateTargetPositionZByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectStateTargetPositionZByHandle(int gohandle)

{
  undefined *root;
  int iVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,gohandle);
  if (iVar1 == 0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = *(float *)(iVar1 + 0xc0);
  }
  return fVar2;
}


// --- SetGameObjectStateCollisionObjectByHandle  @0064d688  body=47  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectStateCollisionObjectByHandle(gohandle, goscohandle: Integer)
    */

void __stdcall SetGameObjectStateCollisionObjectByHandle(int gohandle,int goscohandle)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(puVar1,gohandle);
  puVar1 = GetDMScriptRoot();
  iVar3 = ValidateGameObjectHandle(puVar1,goscohandle);
  if (iVar2 != 0) {
    *(int *)(iVar2 + 0xb4) = iVar3;
  }
  return;
}


// --- SetGameObjectStateMachineActiveByHandle  @006461fc  body=32  c=0/3 ---
//   callees: FUN_007c3338, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectStateMachineActiveByHandle(gohandle: Integer; active: Boolean)
    */

void __stdcall SetGameObjectStateMachineActiveByHandle(int gohandle,bool active)

{
  undefined *root;
  int iVar1;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,gohandle);
  if (iVar1 != 0) {
    FUN_007c3338(iVar1,active);
  }
  return;
}


// --- SetGameObjectStateMachineIntervalByHandle  @0064804c  body=32  c=0/3 ---
//   callees: FUN_007c33e0, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectStateMachineIntervalByHandle(gohandle: Integer; interval:
   Integer) */

void __stdcall SetGameObjectStateMachineIntervalByHandle(int gohandle,int interval)

{
  undefined *root;
  int iVar1;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,gohandle);
  if (iVar1 != 0) {
    FUN_007c33e0(iVar1,interval);
  }
  return;
}


// --- SetGameObjectStateTargetPositionByHandle  @00647fa0  body=60  c=0/4 ---
//   callees: FUN_004a2144, FUN_007ca574, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectStateTargetPositionByHandle(gohandle: Integer; x: Float; y:
   Float; z: Float) */

void __stdcall SetGameObjectStateTargetPositionByHandle(int gohandle,float x,float y,float z)

{
  undefined *root;
  int iVar1;
  undefined1 local_10 [12];
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,gohandle);
  if (iVar1 != 0) {
    FUN_004a2144(local_10);
    FUN_007ca574(iVar1,local_10);
  }
  return;
}


