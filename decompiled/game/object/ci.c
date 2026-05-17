// =============================================================== //
// Bucket: game/object/ci
// Functions: 30
// =============================================================== //
//
// Table of contents:
//   GetGameObjectCIAvoidPointMaxAngleByHandle                    @ 00651c88  body=59, callers=0
//   GetGameObjectCIBuildExtPointsByHandle                        @ 00652c30  body=37, callers=0
//   GetGameObjectCIDeltaStepByHandle                             @ 0065293c  body=57, callers=0
//   GetGameObjectCIDistExtPointEpsilonByHandle                   @ 00652bc4  body=57, callers=0
//   GetGameObjectCIEpsilonAngleByHandle                          @ 00652a80  body=57, callers=0
//   GetGameObjectCIEpsilonMoveByHandle                           @ 00652b58  body=57, callers=0
//   GetGameObjectCIEpsilonShiftByHandle                          @ 00652aec  body=57, callers=0
//   GetGameObjectCIIntersectRadiusByHandle                       @ 00651d60  body=57, callers=0
//   GetGameObjectCIMassByHandle                                  @ 00651cf4  body=57, callers=0
//   GetGameObjectCIMaxCollideCounterByHandle                     @ 00651e2c  body=46, callers=0
//   GetGameObjectCIMaxDistKoefByHandle                           @ 006528d0  body=57, callers=0
//   GetGameObjectCIMaxProcessObjectByHandle                      @ 00651e8c  body=46, callers=0
//   GetGameObjectCIMovableByHandle                               @ 00651dcc  body=46, callers=0
//   GetGameObjectCIRotationSpeedByHandle                         @ 006529a8  body=57, callers=0
//   GetGameObjectCIStuckAngleByHandle                            @ 00652a14  body=57, callers=0
//   SetGameObjectCIAvoidPointMaxAngleByHandle                    @ 00651cc4  body=45, callers=0
//   SetGameObjectCIBuildExtPointsByHandle                        @ 00652c58  body=36, callers=0
//   SetGameObjectCIDeltaStepByHandle                             @ 00652978  body=45, callers=0
//   SetGameObjectCIDistExtPointEpsilonByHandle                   @ 00652c00  body=45, callers=0
//   SetGameObjectCIEpsilonAngleByHandle                          @ 00652abc  body=45, callers=0
//   SetGameObjectCIEpsilonMoveByHandle                           @ 00652b94  body=45, callers=0
//   SetGameObjectCIEpsilonShiftByHandle                          @ 00652b28  body=45, callers=0
//   SetGameObjectCIIntersectRadiusByHandle                       @ 00651d9c  body=45, callers=0
//   SetGameObjectCIMassByHandle                                  @ 00651d30  body=45, callers=0
//   SetGameObjectCIMaxCollideCounterByHandle                     @ 00651e5c  body=45, callers=0
//   SetGameObjectCIMaxDistKoefByHandle                           @ 0065290c  body=45, callers=0
//   SetGameObjectCIMaxProcessObjectByHandle                      @ 00651ebc  body=45, callers=0
//   SetGameObjectCIMovableByHandle                               @ 00651dfc  body=45, callers=0
//   SetGameObjectCIRotationSpeedByHandle                         @ 006529e4  body=45, callers=0
//   SetGameObjectCIStuckAngleByHandle                            @ 00652a50  body=45, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      00651c88
// name:      GetGameObjectCIAvoidPointMaxAngleByHandle
// signature: DWS-native: function GetGameObjectCIAvoidPointMaxAngleByHandle(const gohandle: Integer): Float
// body_size: 59
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectCIAvoidPointMaxAngleByHandle(const gohandle: Integer): Float */

float __stdcall GetGameObjectCIAvoidPointMaxAngleByHandle(int gohandle)

{
  undefined4 uVar1;
  float fVar2;
  
  uVar1 = GetDMScriptRoot();
  fVar2 = (float)FUN_00706090(uVar1,gohandle);
  if ((fVar2 != 0.0) && (*(char *)((int)fVar2 + 0x19c) != '\0')) {
    fVar2 = *(float *)(*(int *)((int)fVar2 + 0x198) + 0x34);
  }
  return fVar2;
}


// ====================================================================== //
// addr:      00652c30
// name:      GetGameObjectCIBuildExtPointsByHandle
// signature: DWS-native: function GetGameObjectCIBuildExtPointsByHandle(const gohandle: Integer): Boolean
// body_size: 37
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectCIBuildExtPointsByHandle(const gohandle: Integer): Boolean */

bool __stdcall GetGameObjectCIBuildExtPointsByHandle(int gohandle)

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
    uVar1 = *(undefined1 *)(*(int *)(iVar3 + 0x198) + 0x3c);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      0065293c
// name:      GetGameObjectCIDeltaStepByHandle
// signature: DWS-native: function GetGameObjectCIDeltaStepByHandle(const gohnd: Integer): Float
// body_size: 57
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectCIDeltaStepByHandle(const gohnd: Integer): Float */

float __stdcall GetGameObjectCIDeltaStepByHandle(int gohnd)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if ((iVar2 == 0) || (*(char *)(iVar2 + 0x19c) == '\0')) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(*(int *)(iVar2 + 0x198) + 0x18);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00652bc4
// name:      GetGameObjectCIDistExtPointEpsilonByHandle
// signature: DWS-native: function GetGameObjectCIDistExtPointEpsilonByHandle(const gohnd: Integer): Float
// body_size: 57
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectCIDistExtPointEpsilonByHandle(const gohnd: Integer): Float */

float __stdcall GetGameObjectCIDistExtPointEpsilonByHandle(int gohnd)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if ((iVar2 == 0) || (*(char *)(iVar2 + 0x19c) == '\0')) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(*(int *)(iVar2 + 0x198) + 0x30);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00652a80
// name:      GetGameObjectCIEpsilonAngleByHandle
// signature: DWS-native: function GetGameObjectCIEpsilonAngleByHandle(const gohnd: Integer): Float
// body_size: 57
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectCIEpsilonAngleByHandle(const gohnd: Integer): Float */

float __stdcall GetGameObjectCIEpsilonAngleByHandle(int gohnd)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if ((iVar2 == 0) || (*(char *)(iVar2 + 0x19c) == '\0')) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(*(int *)(iVar2 + 0x198) + 0x24);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00652b58
// name:      GetGameObjectCIEpsilonMoveByHandle
// signature: DWS-native: function GetGameObjectCIEpsilonMoveByHandle(const gohnd: Integer): Float
// body_size: 57
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectCIEpsilonMoveByHandle(const gohnd: Integer): Float */

float __stdcall GetGameObjectCIEpsilonMoveByHandle(int gohnd)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if ((iVar2 == 0) || (*(char *)(iVar2 + 0x19c) == '\0')) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(*(int *)(iVar2 + 0x198) + 0x2c);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00652aec
// name:      GetGameObjectCIEpsilonShiftByHandle
// signature: DWS-native: function GetGameObjectCIEpsilonShiftByHandle(const gohnd: Integer): Float
// body_size: 57
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectCIEpsilonShiftByHandle(const gohnd: Integer): Float */

float __stdcall GetGameObjectCIEpsilonShiftByHandle(int gohnd)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if ((iVar2 == 0) || (*(char *)(iVar2 + 0x19c) == '\0')) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(*(int *)(iVar2 + 0x198) + 0x28);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00651d60
// name:      GetGameObjectCIIntersectRadiusByHandle
// signature: DWS-native: function GetGameObjectCIIntersectRadiusByHandle(const gohandle: Integer): Float
// body_size: 57
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectCIIntersectRadiusByHandle(const gohandle: Integer): Float */

float __stdcall GetGameObjectCIIntersectRadiusByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if ((iVar2 == 0) || (*(char *)(iVar2 + 0x19c) == '\0')) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(*(int *)(iVar2 + 0x198) + 0x10);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00651cf4
// name:      GetGameObjectCIMassByHandle
// signature: DWS-native: function GetGameObjectCIMassByHandle(const gohandle: Integer): Float
// body_size: 57
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectCIMassByHandle(const gohandle: Integer): Float */

float __stdcall GetGameObjectCIMassByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if ((iVar2 == 0) || (*(char *)(iVar2 + 0x19c) == '\0')) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(*(int *)(iVar2 + 0x198) + 0xc);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00651e2c
// name:      GetGameObjectCIMaxCollideCounterByHandle
// signature: DWS-native: function GetGameObjectCIMaxCollideCounterByHandle(const gohandle: Integer): Integer
// body_size: 46
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectCIMaxCollideCounterByHandle(const gohandle: Integer): Integer
    */

int __stdcall GetGameObjectCIMaxCollideCounterByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if ((iVar2 == 0) || (*(char *)(iVar2 + 0x19c) == '\0')) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(*(int *)(iVar2 + 0x198) + 0x38);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006528d0
// name:      GetGameObjectCIMaxDistKoefByHandle
// signature: DWS-native: function GetGameObjectCIMaxDistKoefByHandle(const gohnd: Integer): Float
// body_size: 57
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectCIMaxDistKoefByHandle(const gohnd: Integer): Float */

float __stdcall GetGameObjectCIMaxDistKoefByHandle(int gohnd)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if ((iVar2 == 0) || (*(char *)(iVar2 + 0x19c) == '\0')) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(*(int *)(iVar2 + 0x198) + 0x14);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00651e8c
// name:      GetGameObjectCIMaxProcessObjectByHandle
// signature: DWS-native: function GetGameObjectCIMaxProcessObjectByHandle(const hnd: Integer): Integer
// body_size: 46
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectCIMaxProcessObjectByHandle(const hnd: Integer): Integer */

int __stdcall GetGameObjectCIMaxProcessObjectByHandle(int hnd)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,hnd);
  if ((iVar2 == 0) || (*(char *)(iVar2 + 0x19c) == '\0')) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(*(int *)(iVar2 + 0x198) + 0x40);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00651dcc
// name:      GetGameObjectCIMovableByHandle
// signature: DWS-native: function GetGameObjectCIMovableByHandle(const gohandle: Integer): Boolean
// body_size: 46
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectCIMovableByHandle(const gohandle: Integer): Boolean */

bool __stdcall GetGameObjectCIMovableByHandle(int gohandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if ((iVar3 == 0) || (*(char *)(iVar3 + 0x19c) == '\0')) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(*(int *)(iVar3 + 0x198) + 8);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006529a8
// name:      GetGameObjectCIRotationSpeedByHandle
// signature: DWS-native: function GetGameObjectCIRotationSpeedByHandle(const gohnd: Integer): Float
// body_size: 57
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectCIRotationSpeedByHandle(const gohnd: Integer): Float */

float __stdcall GetGameObjectCIRotationSpeedByHandle(int gohnd)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if ((iVar2 == 0) || (*(char *)(iVar2 + 0x19c) == '\0')) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(*(int *)(iVar2 + 0x198) + 0x1c);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00652a14
// name:      GetGameObjectCIStuckAngleByHandle
// signature: DWS-native: function GetGameObjectCIStuckAngleByHandle(const gohnd: Integer): Float
// body_size: 57
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectCIStuckAngleByHandle(const gohnd: Integer): Float */

float __stdcall GetGameObjectCIStuckAngleByHandle(int gohnd)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if ((iVar2 == 0) || (*(char *)(iVar2 + 0x19c) == '\0')) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(*(int *)(iVar2 + 0x198) + 0x20);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00651cc4
// name:      SetGameObjectCIAvoidPointMaxAngleByHandle
// signature: DWS-native: procedure SetGameObjectCIAvoidPointMaxAngleByHandle(const gohandle: Integer; maxangle: Float)
// body_size: 45
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectCIAvoidPointMaxAngleByHandle(const gohandle: Integer;
   maxangle: Float) */

void __stdcall SetGameObjectCIAvoidPointMaxAngleByHandle(int gohandle,float maxangle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if ((iVar2 != 0) && (*(char *)(iVar2 + 0x19c) != '\0')) {
    *(float *)(*(int *)(iVar2 + 0x198) + 0x34) = maxangle;
  }
  return;
}


// ====================================================================== //
// addr:      00652c58
// name:      SetGameObjectCIBuildExtPointsByHandle
// signature: DWS-native: procedure SetGameObjectCIBuildExtPointsByHandle(const gohandle: Integer; build: Boolean)
// body_size: 36
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectCIBuildExtPointsByHandle(const gohandle: Integer; build:
   Boolean) */

void __stdcall SetGameObjectCIBuildExtPointsByHandle(int gohandle,bool build)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    *(bool *)(*(int *)(iVar2 + 0x198) + 0x3c) = build;
  }
  return;
}


// ====================================================================== //
// addr:      00652978
// name:      SetGameObjectCIDeltaStepByHandle
// signature: DWS-native: procedure SetGameObjectCIDeltaStepByHandle(const gohnd: Integer; val: Float)
// body_size: 45
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectCIDeltaStepByHandle(const gohnd: Integer; val: Float) */

void __stdcall SetGameObjectCIDeltaStepByHandle(int gohnd,float val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if ((iVar2 != 0) && (*(char *)(iVar2 + 0x19c) != '\0')) {
    *(float *)(*(int *)(iVar2 + 0x198) + 0x18) = val;
  }
  return;
}


// ====================================================================== //
// addr:      00652c00
// name:      SetGameObjectCIDistExtPointEpsilonByHandle
// signature: DWS-native: procedure SetGameObjectCIDistExtPointEpsilonByHandle(const gohnd: Integer; val: Float)
// body_size: 45
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectCIDistExtPointEpsilonByHandle(const gohnd: Integer; val:
   Float) */

void __stdcall SetGameObjectCIDistExtPointEpsilonByHandle(int gohnd,float val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if ((iVar2 != 0) && (*(char *)(iVar2 + 0x19c) != '\0')) {
    *(float *)(*(int *)(iVar2 + 0x198) + 0x30) = val;
  }
  return;
}


// ====================================================================== //
// addr:      00652abc
// name:      SetGameObjectCIEpsilonAngleByHandle
// signature: DWS-native: procedure SetGameObjectCIEpsilonAngleByHandle(const gohnd: Integer; val: Float)
// body_size: 45
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectCIEpsilonAngleByHandle(const gohnd: Integer; val: Float) */

void __stdcall SetGameObjectCIEpsilonAngleByHandle(int gohnd,float val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if ((iVar2 != 0) && (*(char *)(iVar2 + 0x19c) != '\0')) {
    *(float *)(*(int *)(iVar2 + 0x198) + 0x24) = val;
  }
  return;
}


// ====================================================================== //
// addr:      00652b94
// name:      SetGameObjectCIEpsilonMoveByHandle
// signature: DWS-native: procedure SetGameObjectCIEpsilonMoveByHandle(const gohnd: Integer; val: Float)
// body_size: 45
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectCIEpsilonMoveByHandle(const gohnd: Integer; val: Float) */

void __stdcall SetGameObjectCIEpsilonMoveByHandle(int gohnd,float val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if ((iVar2 != 0) && (*(char *)(iVar2 + 0x19c) != '\0')) {
    *(float *)(*(int *)(iVar2 + 0x198) + 0x2c) = val;
  }
  return;
}


// ====================================================================== //
// addr:      00652b28
// name:      SetGameObjectCIEpsilonShiftByHandle
// signature: DWS-native: procedure SetGameObjectCIEpsilonShiftByHandle(const gohnd: Integer; val: Float)
// body_size: 45
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectCIEpsilonShiftByHandle(const gohnd: Integer; val: Float) */

void __stdcall SetGameObjectCIEpsilonShiftByHandle(int gohnd,float val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if ((iVar2 != 0) && (*(char *)(iVar2 + 0x19c) != '\0')) {
    *(float *)(*(int *)(iVar2 + 0x198) + 0x28) = val;
  }
  return;
}


// ====================================================================== //
// addr:      00651d9c
// name:      SetGameObjectCIIntersectRadiusByHandle
// signature: DWS-native: procedure SetGameObjectCIIntersectRadiusByHandle(const gohandle: Integer; radius: Float)
// body_size: 45
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectCIIntersectRadiusByHandle(const gohandle: Integer; radius:
   Float) */

void __stdcall SetGameObjectCIIntersectRadiusByHandle(int gohandle,float radius)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if ((iVar2 != 0) && (*(char *)(iVar2 + 0x19c) != '\0')) {
    *(float *)(*(int *)(iVar2 + 0x198) + 0x10) = radius;
  }
  return;
}


// ====================================================================== //
// addr:      00651d30
// name:      SetGameObjectCIMassByHandle
// signature: DWS-native: procedure SetGameObjectCIMassByHandle(const gohandle: Integer; mass: Float)
// body_size: 45
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectCIMassByHandle(const gohandle: Integer; mass: Float) */

void __stdcall SetGameObjectCIMassByHandle(int gohandle,float mass)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if ((iVar2 != 0) && (*(char *)(iVar2 + 0x19c) != '\0')) {
    *(float *)(*(int *)(iVar2 + 0x198) + 0xc) = mass;
  }
  return;
}


// ====================================================================== //
// addr:      00651e5c
// name:      SetGameObjectCIMaxCollideCounterByHandle
// signature: DWS-native: procedure SetGameObjectCIMaxCollideCounterByHandle(const gohandle, maxcollidecounter: Integer)
// body_size: 45
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectCIMaxCollideCounterByHandle(const gohandle, maxcollidecounter:
   Integer) */

void __stdcall SetGameObjectCIMaxCollideCounterByHandle(int gohandle,int maxcollidecounter)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if ((iVar2 != 0) && (*(char *)(iVar2 + 0x19c) != '\0')) {
    *(int *)(*(int *)(iVar2 + 0x198) + 0x38) = maxcollidecounter;
  }
  return;
}


// ====================================================================== //
// addr:      0065290c
// name:      SetGameObjectCIMaxDistKoefByHandle
// signature: DWS-native: procedure SetGameObjectCIMaxDistKoefByHandle(const gohnd: Integer; val: Float)
// body_size: 45
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectCIMaxDistKoefByHandle(const gohnd: Integer; val: Float) */

void __stdcall SetGameObjectCIMaxDistKoefByHandle(int gohnd,float val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if ((iVar2 != 0) && (*(char *)(iVar2 + 0x19c) != '\0')) {
    *(float *)(*(int *)(iVar2 + 0x198) + 0x14) = val;
  }
  return;
}


// ====================================================================== //
// addr:      00651ebc
// name:      SetGameObjectCIMaxProcessObjectByHandle
// signature: DWS-native: procedure SetGameObjectCIMaxProcessObjectByHandle(const hnd, val: Integer)
// body_size: 45
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectCIMaxProcessObjectByHandle(const hnd, val: Integer) */

void __stdcall SetGameObjectCIMaxProcessObjectByHandle(int hnd,int val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,hnd);
  if ((iVar2 != 0) && (*(char *)(iVar2 + 0x19c) != '\0')) {
    *(int *)(*(int *)(iVar2 + 0x198) + 0x40) = val;
  }
  return;
}


// ====================================================================== //
// addr:      00651dfc
// name:      SetGameObjectCIMovableByHandle
// signature: DWS-native: procedure SetGameObjectCIMovableByHandle(const gohandle: Integer; movable: Boolean)
// body_size: 45
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectCIMovableByHandle(const gohandle: Integer; movable: Boolean)
    */

void __stdcall SetGameObjectCIMovableByHandle(int gohandle,bool movable)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if ((iVar2 != 0) && (*(char *)(iVar2 + 0x19c) != '\0')) {
    *(bool *)(*(int *)(iVar2 + 0x198) + 8) = movable;
  }
  return;
}


// ====================================================================== //
// addr:      006529e4
// name:      SetGameObjectCIRotationSpeedByHandle
// signature: DWS-native: procedure SetGameObjectCIRotationSpeedByHandle(const gohnd: Integer; val: Float)
// body_size: 45
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectCIRotationSpeedByHandle(const gohnd: Integer; val: Float) */

void __stdcall SetGameObjectCIRotationSpeedByHandle(int gohnd,float val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if ((iVar2 != 0) && (*(char *)(iVar2 + 0x19c) != '\0')) {
    *(float *)(*(int *)(iVar2 + 0x198) + 0x1c) = val;
  }
  return;
}


// ====================================================================== //
// addr:      00652a50
// name:      SetGameObjectCIStuckAngleByHandle
// signature: DWS-native: procedure SetGameObjectCIStuckAngleByHandle(const gohnd: Integer; val: Float)
// body_size: 45
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectCIStuckAngleByHandle(const gohnd: Integer; val: Float) */

void __stdcall SetGameObjectCIStuckAngleByHandle(int gohnd,float val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if ((iVar2 != 0) && (*(char *)(iVar2 + 0x19c) != '\0')) {
    *(float *)(*(int *)(iVar2 + 0x198) + 0x20) = val;
  }
  return;
}


