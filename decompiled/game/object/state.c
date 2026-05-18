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
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0xb4);
  }
  return iVar2;
}


// --- GetGameObjectStateMachineActiveByHandle  @006461b0  body=33  c=0/3 ---
//   callees: FUN_007c3328, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectStateMachineActiveByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectStateMachineActiveByHandle(int gohandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateGameObjectHandle(uVar2,gohandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007c3328();
  }
  return (bool)uVar1;
}


// --- GetGameObjectStateMachineEnabledByHandle  @0064d994  body=33  c=0/3 ---
//   callees: FUN_007c330c, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectStateMachineEnabledByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectStateMachineEnabledByHandle(int gohandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateGameObjectHandle(uVar2,gohandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007c330c();
  }
  return (bool)uVar1;
}


// --- GetGameObjectStateMachineHandle  @006c52dc  body=39  c=0/3 ---
//   callees: FUN_007c32ec, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectStateMachineHandle(const gohnd: Integer): Integer */

int __stdcall GetGameObjectStateMachineHandle(int gohnd)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohnd);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007c32ec(iVar2);
  }
  return iVar2;
}


// --- GetGameObjectStateMachineIntervalByHandle  @00648000  body=33  c=0/3 ---
//   callees: FUN_007c3384, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectStateMachineIntervalByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectStateMachineIntervalByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007c3384();
  }
  return iVar2;
}


// --- GetGameObjectStateNameByHandle  @006480a0  body=51  c=0/4 ---
//   callees: FUN_007c342c, GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrClr


/* DWS-native: function GetGameObjectStateNameByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectStateNameByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)_System_LStrClr(gohandle);
  }
  else {
    pcVar3 = (char *)FUN_007c342c(iVar2,gohandle);
  }
  return pcVar3;
}


// --- GetGameObjectStateTargetPositionXByHandle  @00647e40  body=45  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectStateTargetPositionXByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectStateTargetPositionXByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(iVar2 + 0xb8);
  }
  return fVar3;
}


// --- GetGameObjectStateTargetPositionYByHandle  @00647e70  body=45  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectStateTargetPositionYByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectStateTargetPositionYByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(iVar2 + 0xbc);
  }
  return fVar3;
}


// --- GetGameObjectStateTargetPositionZByHandle  @00647ea0  body=45  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectStateTargetPositionZByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectStateTargetPositionZByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(iVar2 + 0xc0);
  }
  return fVar3;
}


// --- SetGameObjectStateCollisionObjectByHandle  @0064d688  body=47  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectStateCollisionObjectByHandle(gohandle, goscohandle: Integer)
    */

void __stdcall SetGameObjectStateCollisionObjectByHandle(int gohandle,int goscohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  uVar1 = GetDMScriptRoot();
  uVar1 = ValidateGameObjectHandle(uVar1,goscohandle);
  if (iVar2 != 0) {
    *(undefined4 *)(iVar2 + 0xb4) = uVar1;
  }
  return;
}


// --- SetGameObjectStateMachineActiveByHandle  @006461fc  body=32  c=0/3 ---
//   callees: FUN_007c3338, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectStateMachineActiveByHandle(gohandle: Integer; active: Boolean)
    */

void __stdcall SetGameObjectStateMachineActiveByHandle(int gohandle,bool active)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007c3338(iVar2,active);
  }
  return;
}


// --- SetGameObjectStateMachineIntervalByHandle  @0064804c  body=32  c=0/3 ---
//   callees: FUN_007c33e0, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectStateMachineIntervalByHandle(gohandle: Integer; interval:
   Integer) */

void __stdcall SetGameObjectStateMachineIntervalByHandle(int gohandle,int interval)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007c33e0(iVar2,interval);
  }
  return;
}


// --- SetGameObjectStateTargetPositionByHandle  @00647fa0  body=60  c=0/4 ---
//   callees: FUN_004a2144, FUN_007ca574, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectStateTargetPositionByHandle(gohandle: Integer; x: Float; y:
   Float; z: Float) */

void __stdcall SetGameObjectStateTargetPositionByHandle(int gohandle,float x,float y,float z)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 local_10 [12];
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_004a2144(local_10);
    FUN_007ca574(iVar2,local_10);
  }
  return;
}


