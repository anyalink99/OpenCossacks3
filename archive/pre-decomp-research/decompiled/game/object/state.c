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
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = pTVar1->state_collision_object_handle;
  }
  return iVar2;
}


// --- GetGameObjectStateMachineActiveByHandle  @006461b0  body=33  c=0/3 ---
//   callees: FUN_007c3328, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectStateMachineActiveByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectStateMachineActiveByHandle(int gohandle)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 == (TGameObject *)0x0) {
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
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 == (TGameObject *)0x0) {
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
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohnd);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = _TGameObject_GetSyncContext(pTVar1);
  }
  return iVar2;
}


// --- GetGameObjectStateMachineIntervalByHandle  @00648000  body=33  c=0/3 ---
//   callees: FUN_007c3384, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectStateMachineIntervalByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectStateMachineIntervalByHandle(int gohandle)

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
    iVar2 = FUN_007c3384();
  }
  return iVar2;
}


// --- GetGameObjectStateNameByHandle  @006480a0  body=51  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrClr, _TGameObject_GetStateName


/* DWS-native: function GetGameObjectStateNameByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectStateNameByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  char *pcVar2;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,in_stack_00000008);
  if (pTVar1 == (TGameObject *)0x0) {
    pcVar2 = _System_LStrClr((char **)gohandle);
  }
  else {
    pcVar2 = (char *)_TGameObject_GetStateName(pTVar1,gohandle);
  }
  return pcVar2;
}


// --- GetGameObjectStateTargetPositionXByHandle  @00647e40  body=45  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectStateTargetPositionXByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectStateTargetPositionXByHandle(int gohandle)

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
    fVar2 = *(float *)&pTVar1->field_0xb8;
  }
  return fVar2;
}


// --- GetGameObjectStateTargetPositionYByHandle  @00647e70  body=45  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectStateTargetPositionYByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectStateTargetPositionYByHandle(int gohandle)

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
    fVar2 = *(float *)&pTVar1->field_0xbc;
  }
  return fVar2;
}


// --- GetGameObjectStateTargetPositionZByHandle  @00647ea0  body=45  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectStateTargetPositionZByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectStateTargetPositionZByHandle(int gohandle)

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
    fVar2 = *(float *)&pTVar1->field_0xc0;
  }
  return fVar2;
}


// --- SetGameObjectStateCollisionObjectByHandle  @0064d688  body=47  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectStateCollisionObjectByHandle(gohandle, goscohandle: Integer)
    */

void __stdcall SetGameObjectStateCollisionObjectByHandle(int gohandle,int goscohandle)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  TGameObject *pTVar3;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,gohandle);
  pDVar1 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar1,goscohandle);
  if (pTVar2 != (TGameObject *)0x0) {
    pTVar2->state_collision_object_handle = (int)pTVar3;
  }
  return;
}


// --- SetGameObjectStateMachineActiveByHandle  @006461fc  body=32  c=0/3 ---
//   callees: FUN_007c3338, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectStateMachineActiveByHandle(gohandle: Integer; active: Boolean)
    */

void __stdcall SetGameObjectStateMachineActiveByHandle(int gohandle,bool active)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007c3338(pTVar1,active);
  }
  return;
}


// --- SetGameObjectStateMachineIntervalByHandle  @0064804c  body=32  c=0/3 ---
//   callees: FUN_007c33e0, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectStateMachineIntervalByHandle(gohandle: Integer; interval:
   Integer) */

void __stdcall SetGameObjectStateMachineIntervalByHandle(int gohandle,int interval)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_007c33e0(pTVar1,interval);
  }
  return;
}


// --- SetGameObjectStateTargetPositionByHandle  @00647fa0  body=60  c=0/4 ---
//   callees: FUN_007ca574, GetDMScriptRoot, ValidateGameObjectHandle, _Vector_Init3Reversed


/* DWS-native: procedure SetGameObjectStateTargetPositionByHandle(gohandle: Integer; x: Float; y:
   Float; z: Float) */

void __stdcall SetGameObjectStateTargetPositionByHandle(int gohandle,float x,float y,float z)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined1 local_10 [12];
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    _Vector_Init3Reversed(local_10);
    FUN_007ca574(pTVar1,local_10);
  }
  return;
}


