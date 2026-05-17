// =============================================================== //
// Bucket: camera/elastic
// Functions: 19
// =============================================================== //
//
// Table of contents:
//   GetCameraElasticAbsoluteHeightByXZ                           @ 005ff7a8  body=101, callers=0
//   GetCameraElasticDistance                                     @ 005ff600  body=28, callers=0
//   GetCameraElasticRestrict                                     @ 00600664  body=77, callers=0
//   GetCameraElasticTargetAngle                                  @ 0060071c  body=28, callers=0
//   GetCameraElasticTargetDistance                               @ 006006e4  body=28, callers=0
//   GetCameraElasticTargetObject                                 @ 005ff794  body=20, callers=0
//   SetCameraElasticDistance                                     @ 005ff664  body=28, callers=0
//   SetCameraElasticModesCameraRayCast                           @ 006008d4  body=28, callers=0
//   SetCameraElasticModesTargetRayCast                           @ 006008b8  body=28, callers=0
//   SetCameraElasticMoveDirection                                @ 005ff61c  body=72, callers=0
//   SetCameraElasticMoveFactor                                   @ 005ff6e8  body=29, callers=0
//   SetCameraElasticMoveTurnOff                                  @ 005ff708  body=21, callers=0
//   SetCameraElasticRestrict                                     @ 00600608  body=90, callers=0
//   SetCameraElasticRotateFactor                                 @ 005ff680  body=49, callers=0
//   SetCameraElasticRotationTurnOff                              @ 005ff720  body=41, callers=0
//   SetCameraElasticTargetAngle                                  @ 00600700  body=28, callers=0
//   SetCameraElasticTargetDistance                               @ 006006c8  body=28, callers=0
//   SetCameraElasticTargetObject                                 @ 005ff74c  body=70, callers=0
//   SetCameraElasticVRotateFactor                                @ 005ff6b4  body=49, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      005ff7a8
// name:      GetCameraElasticAbsoluteHeightByXZ
// signature: DWS-native: function GetCameraElasticAbsoluteHeightByXZ(x: Float; z: Float): Float
// body_size: 101
// callers (0): (none)
// callees (5): FUN_007101f8, FUN_00710280, FUN_007ac19c, FUN_0080ffe0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraElasticAbsoluteHeightByXZ(x: Float; z: Float): Float */

float __stdcall GetCameraElasticAbsoluteHeightByXZ(float x,float z)

{
  int iVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 extraout_EDX;
  undefined4 extraout_EDX_00;
  float10 in_ST0;
  float10 in_ST1;
  float fVar2;
  float fVar3;
  
  fVar2 = z;
  fVar3 = x;
  iVar1 = GetDMScriptRoot();
  FUN_00710280(*(undefined4 *)(iVar1 + 0x4c),extraout_EDX,extraout_ECX,fVar2,fVar3);
  FUN_007ac19c();
  fVar2 = -z;
  iVar1 = GetDMScriptRoot();
  FUN_007101f8(*(undefined4 *)(iVar1 + 0x4c),extraout_EDX_00,extraout_ECX_00,fVar2,x);
  FUN_0080ffe0();
  return (float)(in_ST1 + (float10)(float)in_ST0);
}


// ====================================================================== //
// addr:      005ff600
// name:      GetCameraElasticDistance
// signature: DWS-native: function GetCameraElasticDistance(): Float
// body_size: 28
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraElasticDistance(): Float */

float __stdcall GetCameraElasticDistance(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  return *(float *)(iVar1 + 0x294);
}


// ====================================================================== //
// addr:      00600664
// name:      GetCameraElasticRestrict
// signature: DWS-native: procedure GetCameraElasticRestrict(var leftx: Float; var topy: Float; var rightx: Float; var bottomy: Float)
// body_size: 77
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetCameraElasticRestrict(var leftx: Float; var topy: Float; var rightx:
   Float; var bottomy: Float) */

void __stdcall GetCameraElasticRestrict(float *leftx,float *topy,float *rightx,float *bottomy)

{
  int iVar1;
  int iVar2;
  float *pfVar3;
  float *pfVar4;
  byte bVar5;
  float local_28;
  float local_24;
  float local_20;
  float local_1c;
  
  bVar5 = 0;
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  pfVar3 = (float *)(iVar1 + 0x1f0);
  pfVar4 = &local_28;
  for (iVar2 = 9; iVar2 != 0; iVar2 = iVar2 + -1) {
    *pfVar4 = *pfVar3;
    pfVar3 = pfVar3 + (uint)bVar5 * -2 + 1;
    pfVar4 = pfVar4 + (uint)bVar5 * -2 + 1;
  }
  *leftx = local_28;
  *rightx = local_24;
  *topy = local_20;
  *bottomy = local_1c;
  return;
}


// ====================================================================== //
// addr:      0060071c
// name:      GetCameraElasticTargetAngle
// signature: DWS-native: function GetCameraElasticTargetAngle(): Float
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00710280, FUN_007af0dc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraElasticTargetAngle(): Float */

float __stdcall GetCameraElasticTargetAngle(void)

{
  int iVar1;
  float fVar2;
  
  iVar1 = GetDMScriptRoot();
  FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  fVar2 = (float)FUN_007af0dc();
  return fVar2;
}


// ====================================================================== //
// addr:      006006e4
// name:      GetCameraElasticTargetDistance
// signature: DWS-native: function GetCameraElasticTargetDistance(): Float
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00710280, FUN_007af120, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraElasticTargetDistance(): Float */

float __stdcall GetCameraElasticTargetDistance(void)

{
  int iVar1;
  float fVar2;
  
  iVar1 = GetDMScriptRoot();
  FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  fVar2 = (float)FUN_007af120();
  return fVar2;
}


// ====================================================================== //
// addr:      005ff794
// name:      GetCameraElasticTargetObject
// signature: DWS-native: function GetCameraElasticTargetObject(): Integer
// body_size: 20
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraElasticTargetObject(): Integer */

int __stdcall GetCameraElasticTargetObject(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  return *(int *)(iVar1 + 0x2f0);
}


// ====================================================================== //
// addr:      005ff664
// name:      SetCameraElasticDistance
// signature: DWS-native: procedure SetCameraElasticDistance(dist: Float)
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00710280, FUN_007ab56c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraElasticDistance(dist: Float) */

void __stdcall SetCameraElasticDistance(float dist)

{
  int iVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  iVar1 = GetDMScriptRoot();
  FUN_00710280(*(undefined4 *)(iVar1 + 0x4c),extraout_EDX,extraout_ECX,dist);
  FUN_007ab56c();
  return;
}


// ====================================================================== //
// addr:      006008d4
// name:      SetCameraElasticModesCameraRayCast
// signature: DWS-native: procedure SetCameraElasticModesCameraRayCast(val : Boolean)
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00710280, FUN_007ae994, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraElasticModesCameraRayCast(val : Boolean) */

void __stdcall SetCameraElasticModesCameraRayCast(bool val)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  FUN_007ae994(uVar2,val);
  return;
}


// ====================================================================== //
// addr:      006008b8
// name:      SetCameraElasticModesTargetRayCast
// signature: DWS-native: procedure SetCameraElasticModesTargetRayCast(val : Boolean)
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00710280, FUN_007ae9d0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraElasticModesTargetRayCast(val : Boolean) */

void __stdcall SetCameraElasticModesTargetRayCast(bool val)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  FUN_007ae9d0(uVar2,val);
  return;
}


// ====================================================================== //
// addr:      005ff61c
// name:      SetCameraElasticMoveDirection
// signature: DWS-native: procedure SetCameraElasticMoveDirection(x: Float; y: Float; z: Float)
// body_size: 72
// callers (0): (none)
// callees (5): FUN_004a2144, FUN_00710280, FUN_007a8c3c, FUN_007aeac4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraElasticMoveDirection(x: Float; y: Float; z: Float) */

void __stdcall SetCameraElasticMoveDirection(float x,float y,float z)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 in_ECX;
  undefined4 in_EDX;
  undefined1 *puVar3;
  undefined1 local_10 [12];
  
  FUN_004a2144(local_10,in_EDX,in_ECX,z,y,x);
  puVar3 = local_10;
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  FUN_007aeac4(uVar2,puVar3);
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  FUN_007a8c3c(uVar2,1);
  return;
}


// ====================================================================== //
// addr:      005ff6e8
// name:      SetCameraElasticMoveFactor
// signature: DWS-native: procedure SetCameraElasticMoveFactor(factor: Float)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraElasticMoveFactor(factor: Float) */

void __stdcall SetCameraElasticMoveFactor(float factor)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  *(float *)(iVar1 + 0x2a8) = factor;
  return;
}


// ====================================================================== //
// addr:      005ff708
// name:      SetCameraElasticMoveTurnOff
// signature: DWS-native: procedure SetCameraElasticMoveTurnOff()
// body_size: 21
// callers (0): (none)
// callees (3): FUN_00710280, FUN_007a8c3c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraElasticMoveTurnOff() */

void __stdcall SetCameraElasticMoveTurnOff(void)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  FUN_007a8c3c(uVar2,0);
  return;
}


// ====================================================================== //
// addr:      00600608
// name:      SetCameraElasticRestrict
// signature: DWS-native: procedure SetCameraElasticRestrict(leftx: Float; topy: Float; rightx: Float; bottomy: Float)
// body_size: 90
// callers (0): (none)
// callees (3): FUN_00710280, FUN_007ab648, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraElasticRestrict(leftx: Float; topy: Float; rightx: Float; bottomy:
   Float) */

void __stdcall SetCameraElasticRestrict(float leftx,float topy,float rightx,float bottomy)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  float *pfVar4;
  float *pfVar5;
  byte bVar6;
  float local_28;
  float local_24;
  float local_20;
  float local_1c;
  
  bVar6 = 0;
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  pfVar4 = (float *)(iVar1 + 0x1f0);
  pfVar5 = &local_28;
  for (iVar3 = 9; iVar3 != 0; iVar3 = iVar3 + -1) {
    *pfVar5 = *pfVar4;
    pfVar4 = pfVar4 + (uint)bVar6 * -2 + 1;
    pfVar5 = pfVar5 + (uint)bVar6 * -2 + 1;
  }
  local_28 = leftx;
  local_24 = rightx;
  local_20 = topy;
  local_1c = bottomy;
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  FUN_007ab648(uVar2,&local_28);
  return;
}


// ====================================================================== //
// addr:      005ff680
// name:      SetCameraElasticRotateFactor
// signature: DWS-native: procedure SetCameraElasticRotateFactor(factor: Float)
// body_size: 49
// callers (0): (none)
// callees (3): FUN_00710280, FUN_007aea4c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraElasticRotateFactor(factor: Float) */

void __stdcall SetCameraElasticRotateFactor(float factor)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  *(float *)(iVar1 + 0x2a0) = factor;
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  FUN_007aea4c(uVar2,1);
  return;
}


// ====================================================================== //
// addr:      005ff720
// name:      SetCameraElasticRotationTurnOff
// signature: DWS-native: procedure SetCameraElasticRotationTurnOff()
// body_size: 41
// callers (0): (none)
// callees (4): FUN_00710280, FUN_007aea4c, FUN_007aea88, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraElasticRotationTurnOff() */

void __stdcall SetCameraElasticRotationTurnOff(void)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  FUN_007aea4c(uVar2,0);
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  FUN_007aea88(uVar2,0);
  return;
}


// ====================================================================== //
// addr:      00600700
// name:      SetCameraElasticTargetAngle
// signature: DWS-native: procedure SetCameraElasticTargetAngle(angle: Float)
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00710280, FUN_007af154, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraElasticTargetAngle(angle: Float) */

void __stdcall SetCameraElasticTargetAngle(float angle)

{
  int iVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  iVar1 = GetDMScriptRoot();
  FUN_00710280(*(undefined4 *)(iVar1 + 0x4c),extraout_EDX,extraout_ECX,angle);
  FUN_007af154();
  return;
}


// ====================================================================== //
// addr:      006006c8
// name:      SetCameraElasticTargetDistance
// signature: DWS-native: procedure SetCameraElasticTargetDistance(dist: Float)
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00710280, FUN_007af1e8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraElasticTargetDistance(dist: Float) */

void __stdcall SetCameraElasticTargetDistance(float dist)

{
  int iVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  iVar1 = GetDMScriptRoot();
  FUN_00710280(*(undefined4 *)(iVar1 + 0x4c),extraout_EDX,extraout_ECX,dist);
  FUN_007af1e8();
  return;
}


// ====================================================================== //
// addr:      005ff74c
// name:      SetCameraElasticTargetObject
// signature: DWS-native: procedure SetCameraElasticTargetObject(gohandle: Integer)
// body_size: 70
// callers (0): (none)
// callees (4): FUN_00706090, FUN_00710280, FUN_007aef44, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraElasticTargetObject(gohandle: Integer) */

void __stdcall SetCameraElasticTargetObject(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = GetDMScriptRoot();
    uVar1 = FUN_00710280(*(undefined4 *)(iVar2 + 0x4c));
    FUN_007aef44(uVar1,0);
  }
  else {
    iVar3 = GetDMScriptRoot();
    uVar1 = FUN_00710280(*(undefined4 *)(iVar3 + 0x4c));
    FUN_007aef44(uVar1,iVar2);
  }
  return;
}


// ====================================================================== //
// addr:      005ff6b4
// name:      SetCameraElasticVRotateFactor
// signature: DWS-native: procedure SetCameraElasticVRotateFactor(factor: Float)
// body_size: 49
// callers (0): (none)
// callees (3): FUN_00710280, FUN_007aea88, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraElasticVRotateFactor(factor: Float) */

void __stdcall SetCameraElasticVRotateFactor(float factor)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  *(float *)(iVar1 + 0x2a4) = factor;
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  FUN_007aea88(uVar2,1);
  return;
}


