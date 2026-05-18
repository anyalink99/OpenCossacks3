// =============================================================== //
// Bucket: game/object/ci
// Functions: 30
// =============================================================== //
//
// Table of contents:
//   GetGameObjectCIAvoidPointMaxAngleByHandle                    @ 00651c88  body=59, c=0/2
//   GetGameObjectCIBuildExtPointsByHandle                        @ 00652c30  body=37, c=0/2
//   GetGameObjectCIDeltaStepByHandle                             @ 0065293c  body=57, c=0/2
//   GetGameObjectCIDistExtPointEpsilonByHandle                   @ 00652bc4  body=57, c=0/2
//   GetGameObjectCIEpsilonAngleByHandle                          @ 00652a80  body=57, c=0/2
//   GetGameObjectCIEpsilonMoveByHandle                           @ 00652b58  body=57, c=0/2
//   GetGameObjectCIEpsilonShiftByHandle                          @ 00652aec  body=57, c=0/2
//   GetGameObjectCIIntersectRadiusByHandle                       @ 00651d60  body=57, c=0/2
//   GetGameObjectCIMassByHandle                                  @ 00651cf4  body=57, c=0/2
//   GetGameObjectCIMaxCollideCounterByHandle                     @ 00651e2c  body=46, c=0/2
//   GetGameObjectCIMaxDistKoefByHandle                           @ 006528d0  body=57, c=0/2
//   GetGameObjectCIMaxProcessObjectByHandle                      @ 00651e8c  body=46, c=0/2
//   GetGameObjectCIMovableByHandle                               @ 00651dcc  body=46, c=0/2
//   GetGameObjectCIRotationSpeedByHandle                         @ 006529a8  body=57, c=0/2
//   GetGameObjectCIStuckAngleByHandle                            @ 00652a14  body=57, c=0/2
//   SetGameObjectCIAvoidPointMaxAngleByHandle                    @ 00651cc4  body=45, c=0/2
//   SetGameObjectCIBuildExtPointsByHandle                        @ 00652c58  body=36, c=0/2
//   SetGameObjectCIDeltaStepByHandle                             @ 00652978  body=45, c=0/2
//   SetGameObjectCIDistExtPointEpsilonByHandle                   @ 00652c00  body=45, c=0/2
//   SetGameObjectCIEpsilonAngleByHandle                          @ 00652abc  body=45, c=0/2
//   SetGameObjectCIEpsilonMoveByHandle                           @ 00652b94  body=45, c=0/2
//   SetGameObjectCIEpsilonShiftByHandle                          @ 00652b28  body=45, c=0/2
//   SetGameObjectCIIntersectRadiusByHandle                       @ 00651d9c  body=45, c=0/2
//   SetGameObjectCIMassByHandle                                  @ 00651d30  body=45, c=0/2
//   SetGameObjectCIMaxCollideCounterByHandle                     @ 00651e5c  body=45, c=0/2
//   SetGameObjectCIMaxDistKoefByHandle                           @ 0065290c  body=45, c=0/2
//   SetGameObjectCIMaxProcessObjectByHandle                      @ 00651ebc  body=45, c=0/2
//   SetGameObjectCIMovableByHandle                               @ 00651dfc  body=45, c=0/2
//   SetGameObjectCIRotationSpeedByHandle                         @ 006529e4  body=45, c=0/2
//   SetGameObjectCIStuckAngleByHandle                            @ 00652a50  body=45, c=0/2
//
// =============================================================== //

// --- GetGameObjectCIAvoidPointMaxAngleByHandle  @00651c88  body=59  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectCIAvoidPointMaxAngleByHandle(const gohandle: Integer): Float */

float __stdcall GetGameObjectCIAvoidPointMaxAngleByHandle(int gohandle)

{
  undefined *root;
  float fVar1;
  
  root = GetDMScriptRoot();
  fVar1 = (float)ValidateGameObjectHandle(root,gohandle);
  if ((fVar1 != 0.0) && (*(char *)((int)fVar1 + 0x19c) != '\0')) {
    fVar1 = *(float *)(*(int *)((int)fVar1 + 0x198) + 0x34);
  }
  return fVar1;
}


// --- GetGameObjectCIBuildExtPointsByHandle  @00652c30  body=37  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectCIBuildExtPointsByHandle(const gohandle: Integer): Boolean */

bool __stdcall GetGameObjectCIBuildExtPointsByHandle(int gohandle)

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
    uVar1 = *(undefined1 *)(*(int *)(iVar2 + 0x198) + 0x3c);
  }
  return (bool)uVar1;
}


// --- GetGameObjectCIDeltaStepByHandle  @0065293c  body=57  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectCIDeltaStepByHandle(const gohnd: Integer): Float */

float __stdcall GetGameObjectCIDeltaStepByHandle(int gohnd)

{
  undefined *root;
  int iVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,gohnd);
  if ((iVar1 == 0) || (*(char *)(iVar1 + 0x19c) == '\0')) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = *(float *)(*(int *)(iVar1 + 0x198) + 0x18);
  }
  return fVar2;
}


// --- GetGameObjectCIDistExtPointEpsilonByHandle  @00652bc4  body=57  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectCIDistExtPointEpsilonByHandle(const gohnd: Integer): Float */

float __stdcall GetGameObjectCIDistExtPointEpsilonByHandle(int gohnd)

{
  undefined *root;
  int iVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,gohnd);
  if ((iVar1 == 0) || (*(char *)(iVar1 + 0x19c) == '\0')) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = *(float *)(*(int *)(iVar1 + 0x198) + 0x30);
  }
  return fVar2;
}


// --- GetGameObjectCIEpsilonAngleByHandle  @00652a80  body=57  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectCIEpsilonAngleByHandle(const gohnd: Integer): Float */

float __stdcall GetGameObjectCIEpsilonAngleByHandle(int gohnd)

{
  undefined *root;
  int iVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,gohnd);
  if ((iVar1 == 0) || (*(char *)(iVar1 + 0x19c) == '\0')) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = *(float *)(*(int *)(iVar1 + 0x198) + 0x24);
  }
  return fVar2;
}


// --- GetGameObjectCIEpsilonMoveByHandle  @00652b58  body=57  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectCIEpsilonMoveByHandle(const gohnd: Integer): Float */

float __stdcall GetGameObjectCIEpsilonMoveByHandle(int gohnd)

{
  undefined *root;
  int iVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,gohnd);
  if ((iVar1 == 0) || (*(char *)(iVar1 + 0x19c) == '\0')) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = *(float *)(*(int *)(iVar1 + 0x198) + 0x2c);
  }
  return fVar2;
}


// --- GetGameObjectCIEpsilonShiftByHandle  @00652aec  body=57  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectCIEpsilonShiftByHandle(const gohnd: Integer): Float */

float __stdcall GetGameObjectCIEpsilonShiftByHandle(int gohnd)

{
  undefined *root;
  int iVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,gohnd);
  if ((iVar1 == 0) || (*(char *)(iVar1 + 0x19c) == '\0')) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = *(float *)(*(int *)(iVar1 + 0x198) + 0x28);
  }
  return fVar2;
}


// --- GetGameObjectCIIntersectRadiusByHandle  @00651d60  body=57  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectCIIntersectRadiusByHandle(const gohandle: Integer): Float */

float __stdcall GetGameObjectCIIntersectRadiusByHandle(int gohandle)

{
  undefined *root;
  int iVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,gohandle);
  if ((iVar1 == 0) || (*(char *)(iVar1 + 0x19c) == '\0')) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = *(float *)(*(int *)(iVar1 + 0x198) + 0x10);
  }
  return fVar2;
}


// --- GetGameObjectCIMassByHandle  @00651cf4  body=57  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectCIMassByHandle(const gohandle: Integer): Float */

float __stdcall GetGameObjectCIMassByHandle(int gohandle)

{
  undefined *root;
  int iVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,gohandle);
  if ((iVar1 == 0) || (*(char *)(iVar1 + 0x19c) == '\0')) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = *(float *)(*(int *)(iVar1 + 0x198) + 0xc);
  }
  return fVar2;
}


// --- GetGameObjectCIMaxCollideCounterByHandle  @00651e2c  body=46  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectCIMaxCollideCounterByHandle(const gohandle: Integer): Integer
    */

int __stdcall GetGameObjectCIMaxCollideCounterByHandle(int gohandle)

{
  undefined *root;
  int iVar1;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,gohandle);
  if ((iVar1 == 0) || (*(char *)(iVar1 + 0x19c) == '\0')) {
    iVar1 = 0;
  }
  else {
    iVar1 = *(int *)(*(int *)(iVar1 + 0x198) + 0x38);
  }
  return iVar1;
}


// --- GetGameObjectCIMaxDistKoefByHandle  @006528d0  body=57  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectCIMaxDistKoefByHandle(const gohnd: Integer): Float */

float __stdcall GetGameObjectCIMaxDistKoefByHandle(int gohnd)

{
  undefined *root;
  int iVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,gohnd);
  if ((iVar1 == 0) || (*(char *)(iVar1 + 0x19c) == '\0')) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = *(float *)(*(int *)(iVar1 + 0x198) + 0x14);
  }
  return fVar2;
}


// --- GetGameObjectCIMaxProcessObjectByHandle  @00651e8c  body=46  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectCIMaxProcessObjectByHandle(const hnd: Integer): Integer */

int __stdcall GetGameObjectCIMaxProcessObjectByHandle(int hnd)

{
  undefined *root;
  int iVar1;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,hnd);
  if ((iVar1 == 0) || (*(char *)(iVar1 + 0x19c) == '\0')) {
    iVar1 = 0;
  }
  else {
    iVar1 = *(int *)(*(int *)(iVar1 + 0x198) + 0x40);
  }
  return iVar1;
}


// --- GetGameObjectCIMovableByHandle  @00651dcc  body=46  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectCIMovableByHandle(const gohandle: Integer): Boolean */

bool __stdcall GetGameObjectCIMovableByHandle(int gohandle)

{
  undefined1 uVar1;
  undefined *root;
  int iVar2;
  
  root = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(root,gohandle);
  if ((iVar2 == 0) || (*(char *)(iVar2 + 0x19c) == '\0')) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(*(int *)(iVar2 + 0x198) + 8);
  }
  return (bool)uVar1;
}


// --- GetGameObjectCIRotationSpeedByHandle  @006529a8  body=57  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectCIRotationSpeedByHandle(const gohnd: Integer): Float */

float __stdcall GetGameObjectCIRotationSpeedByHandle(int gohnd)

{
  undefined *root;
  int iVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,gohnd);
  if ((iVar1 == 0) || (*(char *)(iVar1 + 0x19c) == '\0')) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = *(float *)(*(int *)(iVar1 + 0x198) + 0x1c);
  }
  return fVar2;
}


// --- GetGameObjectCIStuckAngleByHandle  @00652a14  body=57  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectCIStuckAngleByHandle(const gohnd: Integer): Float */

float __stdcall GetGameObjectCIStuckAngleByHandle(int gohnd)

{
  undefined *root;
  int iVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,gohnd);
  if ((iVar1 == 0) || (*(char *)(iVar1 + 0x19c) == '\0')) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = *(float *)(*(int *)(iVar1 + 0x198) + 0x20);
  }
  return fVar2;
}


// --- SetGameObjectCIAvoidPointMaxAngleByHandle  @00651cc4  body=45  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectCIAvoidPointMaxAngleByHandle(const gohandle: Integer;
   maxangle: Float) */

void __stdcall SetGameObjectCIAvoidPointMaxAngleByHandle(int gohandle,float maxangle)

{
  undefined *root;
  int iVar1;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,gohandle);
  if ((iVar1 != 0) && (*(char *)(iVar1 + 0x19c) != '\0')) {
    *(float *)(*(int *)(iVar1 + 0x198) + 0x34) = maxangle;
  }
  return;
}


// --- SetGameObjectCIBuildExtPointsByHandle  @00652c58  body=36  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectCIBuildExtPointsByHandle(const gohandle: Integer; build:
   Boolean) */

void __stdcall SetGameObjectCIBuildExtPointsByHandle(int gohandle,bool build)

{
  undefined *root;
  int iVar1;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,gohandle);
  if (iVar1 != 0) {
    *(bool *)(*(int *)(iVar1 + 0x198) + 0x3c) = build;
  }
  return;
}


// --- SetGameObjectCIDeltaStepByHandle  @00652978  body=45  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectCIDeltaStepByHandle(const gohnd: Integer; val: Float) */

void __stdcall SetGameObjectCIDeltaStepByHandle(int gohnd,float val)

{
  undefined *root;
  int iVar1;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,gohnd);
  if ((iVar1 != 0) && (*(char *)(iVar1 + 0x19c) != '\0')) {
    *(float *)(*(int *)(iVar1 + 0x198) + 0x18) = val;
  }
  return;
}


// --- SetGameObjectCIDistExtPointEpsilonByHandle  @00652c00  body=45  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectCIDistExtPointEpsilonByHandle(const gohnd: Integer; val:
   Float) */

void __stdcall SetGameObjectCIDistExtPointEpsilonByHandle(int gohnd,float val)

{
  undefined *root;
  int iVar1;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,gohnd);
  if ((iVar1 != 0) && (*(char *)(iVar1 + 0x19c) != '\0')) {
    *(float *)(*(int *)(iVar1 + 0x198) + 0x30) = val;
  }
  return;
}


// --- SetGameObjectCIEpsilonAngleByHandle  @00652abc  body=45  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectCIEpsilonAngleByHandle(const gohnd: Integer; val: Float) */

void __stdcall SetGameObjectCIEpsilonAngleByHandle(int gohnd,float val)

{
  undefined *root;
  int iVar1;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,gohnd);
  if ((iVar1 != 0) && (*(char *)(iVar1 + 0x19c) != '\0')) {
    *(float *)(*(int *)(iVar1 + 0x198) + 0x24) = val;
  }
  return;
}


// --- SetGameObjectCIEpsilonMoveByHandle  @00652b94  body=45  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectCIEpsilonMoveByHandle(const gohnd: Integer; val: Float) */

void __stdcall SetGameObjectCIEpsilonMoveByHandle(int gohnd,float val)

{
  undefined *root;
  int iVar1;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,gohnd);
  if ((iVar1 != 0) && (*(char *)(iVar1 + 0x19c) != '\0')) {
    *(float *)(*(int *)(iVar1 + 0x198) + 0x2c) = val;
  }
  return;
}


// --- SetGameObjectCIEpsilonShiftByHandle  @00652b28  body=45  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectCIEpsilonShiftByHandle(const gohnd: Integer; val: Float) */

void __stdcall SetGameObjectCIEpsilonShiftByHandle(int gohnd,float val)

{
  undefined *root;
  int iVar1;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,gohnd);
  if ((iVar1 != 0) && (*(char *)(iVar1 + 0x19c) != '\0')) {
    *(float *)(*(int *)(iVar1 + 0x198) + 0x28) = val;
  }
  return;
}


// --- SetGameObjectCIIntersectRadiusByHandle  @00651d9c  body=45  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectCIIntersectRadiusByHandle(const gohandle: Integer; radius:
   Float) */

void __stdcall SetGameObjectCIIntersectRadiusByHandle(int gohandle,float radius)

{
  undefined *root;
  int iVar1;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,gohandle);
  if ((iVar1 != 0) && (*(char *)(iVar1 + 0x19c) != '\0')) {
    *(float *)(*(int *)(iVar1 + 0x198) + 0x10) = radius;
  }
  return;
}


// --- SetGameObjectCIMassByHandle  @00651d30  body=45  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectCIMassByHandle(const gohandle: Integer; mass: Float) */

void __stdcall SetGameObjectCIMassByHandle(int gohandle,float mass)

{
  undefined *root;
  int iVar1;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,gohandle);
  if ((iVar1 != 0) && (*(char *)(iVar1 + 0x19c) != '\0')) {
    *(float *)(*(int *)(iVar1 + 0x198) + 0xc) = mass;
  }
  return;
}


// --- SetGameObjectCIMaxCollideCounterByHandle  @00651e5c  body=45  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectCIMaxCollideCounterByHandle(const gohandle, maxcollidecounter:
   Integer) */

void __stdcall SetGameObjectCIMaxCollideCounterByHandle(int gohandle,int maxcollidecounter)

{
  undefined *root;
  int iVar1;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,gohandle);
  if ((iVar1 != 0) && (*(char *)(iVar1 + 0x19c) != '\0')) {
    *(int *)(*(int *)(iVar1 + 0x198) + 0x38) = maxcollidecounter;
  }
  return;
}


// --- SetGameObjectCIMaxDistKoefByHandle  @0065290c  body=45  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectCIMaxDistKoefByHandle(const gohnd: Integer; val: Float) */

void __stdcall SetGameObjectCIMaxDistKoefByHandle(int gohnd,float val)

{
  undefined *root;
  int iVar1;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,gohnd);
  if ((iVar1 != 0) && (*(char *)(iVar1 + 0x19c) != '\0')) {
    *(float *)(*(int *)(iVar1 + 0x198) + 0x14) = val;
  }
  return;
}


// --- SetGameObjectCIMaxProcessObjectByHandle  @00651ebc  body=45  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectCIMaxProcessObjectByHandle(const hnd, val: Integer) */

void __stdcall SetGameObjectCIMaxProcessObjectByHandle(int hnd,int val)

{
  undefined *root;
  int iVar1;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,hnd);
  if ((iVar1 != 0) && (*(char *)(iVar1 + 0x19c) != '\0')) {
    *(int *)(*(int *)(iVar1 + 0x198) + 0x40) = val;
  }
  return;
}


// --- SetGameObjectCIMovableByHandle  @00651dfc  body=45  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectCIMovableByHandle(const gohandle: Integer; movable: Boolean)
    */

void __stdcall SetGameObjectCIMovableByHandle(int gohandle,bool movable)

{
  undefined *root;
  int iVar1;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,gohandle);
  if ((iVar1 != 0) && (*(char *)(iVar1 + 0x19c) != '\0')) {
    *(bool *)(*(int *)(iVar1 + 0x198) + 8) = movable;
  }
  return;
}


// --- SetGameObjectCIRotationSpeedByHandle  @006529e4  body=45  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectCIRotationSpeedByHandle(const gohnd: Integer; val: Float) */

void __stdcall SetGameObjectCIRotationSpeedByHandle(int gohnd,float val)

{
  undefined *root;
  int iVar1;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,gohnd);
  if ((iVar1 != 0) && (*(char *)(iVar1 + 0x19c) != '\0')) {
    *(float *)(*(int *)(iVar1 + 0x198) + 0x1c) = val;
  }
  return;
}


// --- SetGameObjectCIStuckAngleByHandle  @00652a50  body=45  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectCIStuckAngleByHandle(const gohnd: Integer; val: Float) */

void __stdcall SetGameObjectCIStuckAngleByHandle(int gohnd,float val)

{
  undefined *root;
  int iVar1;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,gohnd);
  if ((iVar1 != 0) && (*(char *)(iVar1 + 0x19c) != '\0')) {
    *(float *)(*(int *)(iVar1 + 0x198) + 0x20) = val;
  }
  return;
}


