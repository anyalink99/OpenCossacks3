// =============================================================== //
// Bucket: game/object/state
// Functions: 13
// =============================================================== //
//
// Table of contents:
//   GetGameObjectStateCollisionObjectByHandle                    @ 0064d664  body=34, callers=0
//   GetGameObjectStateMachineActiveByHandle                      @ 006461b0  body=33, callers=0
//   GetGameObjectStateMachineEnabledByHandle                     @ 0064d994  body=33, callers=0
//   GetGameObjectStateMachineHandle                              @ 006c52dc  body=39, callers=0
//   GetGameObjectStateMachineIntervalByHandle                    @ 00648000  body=33, callers=0
//   GetGameObjectStateNameByHandle                               @ 006480a0  body=51, callers=0
//   GetGameObjectStateTargetPositionXByHandle                    @ 00647e40  body=45, callers=0
//   GetGameObjectStateTargetPositionYByHandle                    @ 00647e70  body=45, callers=0
//   GetGameObjectStateTargetPositionZByHandle                    @ 00647ea0  body=45, callers=0
//   SetGameObjectStateCollisionObjectByHandle                    @ 0064d688  body=47, callers=0
//   SetGameObjectStateMachineActiveByHandle                      @ 006461fc  body=32, callers=0
//   SetGameObjectStateMachineIntervalByHandle                    @ 0064804c  body=32, callers=0
//   SetGameObjectStateTargetPositionByHandle                     @ 00647fa0  body=60, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      0064d664
// name:      GetGameObjectStateCollisionObjectByHandle
// signature: DWS-native: function GetGameObjectStateCollisionObjectByHandle(gohandle: Integer): Integer
// body_size: 34
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectStateCollisionObjectByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectStateCollisionObjectByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0xb4);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006461b0
// name:      GetGameObjectStateMachineActiveByHandle
// signature: DWS-native: function GetGameObjectStateMachineActiveByHandle(gohandle: Integer): Boolean
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007c3328, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectStateMachineActiveByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectStateMachineActiveByHandle(int gohandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007c3328();
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      0064d994
// name:      GetGameObjectStateMachineEnabledByHandle
// signature: DWS-native: function GetGameObjectStateMachineEnabledByHandle(gohandle: Integer): Boolean
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007c330c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectStateMachineEnabledByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectStateMachineEnabledByHandle(int gohandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007c330c();
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006c52dc
// name:      GetGameObjectStateMachineHandle
// signature: DWS-native: function GetGameObjectStateMachineHandle(const gohnd: Integer): Integer
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007c32ec, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectStateMachineHandle(const gohnd: Integer): Integer */

int __stdcall GetGameObjectStateMachineHandle(int gohnd)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007c32ec(iVar2);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00648000
// name:      GetGameObjectStateMachineIntervalByHandle
// signature: DWS-native: function GetGameObjectStateMachineIntervalByHandle(gohandle: Integer): Integer
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007c3384, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectStateMachineIntervalByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectStateMachineIntervalByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007c3384();
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006480a0
// name:      GetGameObjectStateNameByHandle
// signature: DWS-native: function GetGameObjectStateNameByHandle(gohandle: Integer): String
// body_size: 51
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00706090, FUN_007c342c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectStateNameByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectStateNameByHandle(int gohandle)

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
    pcVar3 = (char *)FUN_007c342c(iVar2,gohandle);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00647e40
// name:      GetGameObjectStateTargetPositionXByHandle
// signature: DWS-native: function GetGameObjectStateTargetPositionXByHandle(gohandle: Integer): Float
// body_size: 45
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectStateTargetPositionXByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectStateTargetPositionXByHandle(int gohandle)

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
    fVar3 = *(float *)(iVar2 + 0xb8);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00647e70
// name:      GetGameObjectStateTargetPositionYByHandle
// signature: DWS-native: function GetGameObjectStateTargetPositionYByHandle(gohandle: Integer): Float
// body_size: 45
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectStateTargetPositionYByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectStateTargetPositionYByHandle(int gohandle)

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
    fVar3 = *(float *)(iVar2 + 0xbc);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00647ea0
// name:      GetGameObjectStateTargetPositionZByHandle
// signature: DWS-native: function GetGameObjectStateTargetPositionZByHandle(gohandle: Integer): Float
// body_size: 45
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectStateTargetPositionZByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectStateTargetPositionZByHandle(int gohandle)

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
    fVar3 = *(float *)(iVar2 + 0xc0);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      0064d688
// name:      SetGameObjectStateCollisionObjectByHandle
// signature: DWS-native: procedure SetGameObjectStateCollisionObjectByHandle(gohandle, goscohandle: Integer)
// body_size: 47
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectStateCollisionObjectByHandle(gohandle, goscohandle: Integer)
    */

void __stdcall SetGameObjectStateCollisionObjectByHandle(int gohandle,int goscohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  uVar1 = GetDMScriptRoot();
  uVar1 = FUN_00706090(uVar1,goscohandle);
  if (iVar2 != 0) {
    *(undefined4 *)(iVar2 + 0xb4) = uVar1;
  }
  return;
}


// ====================================================================== //
// addr:      006461fc
// name:      SetGameObjectStateMachineActiveByHandle
// signature: DWS-native: procedure SetGameObjectStateMachineActiveByHandle(gohandle: Integer; active: Boolean)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007c3338, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectStateMachineActiveByHandle(gohandle: Integer; active: Boolean)
    */

void __stdcall SetGameObjectStateMachineActiveByHandle(int gohandle,bool active)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007c3338(iVar2,active);
  }
  return;
}


// ====================================================================== //
// addr:      0064804c
// name:      SetGameObjectStateMachineIntervalByHandle
// signature: DWS-native: procedure SetGameObjectStateMachineIntervalByHandle(gohandle: Integer; interval: Integer)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007c33e0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectStateMachineIntervalByHandle(gohandle: Integer; interval:
   Integer) */

void __stdcall SetGameObjectStateMachineIntervalByHandle(int gohandle,int interval)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_007c33e0(iVar2,interval);
  }
  return;
}


// ====================================================================== //
// addr:      00647fa0
// name:      SetGameObjectStateTargetPositionByHandle
// signature: DWS-native: procedure SetGameObjectStateTargetPositionByHandle(gohandle: Integer; x: Float; y: Float; z: Float)
// body_size: 60
// callers (0): (none)
// callees (4): FUN_004a2144, FUN_00706090, FUN_007ca574, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectStateTargetPositionByHandle(gohandle: Integer; x: Float; y:
   Float; z: Float) */

void __stdcall SetGameObjectStateTargetPositionByHandle(int gohandle,float x,float y,float z)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 local_10 [12];
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_004a2144(local_10);
    FUN_007ca574(iVar2,local_10);
  }
  return;
}


