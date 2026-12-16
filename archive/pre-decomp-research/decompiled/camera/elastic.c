// =============================================================== //
// Bucket: camera/elastic
// Functions: 19
// =============================================================== //
//
// Table of contents:
//   GetCameraElasticAbsoluteHeightByXZ                           @ 005ff7a8  body=101, c=0/5
//   GetCameraElasticDistance                                     @ 005ff600  body=28, c=0/2
//   GetCameraElasticRestrict                                     @ 00600664  body=77, c=0/2
//   GetCameraElasticTargetAngle                                  @ 0060071c  body=28, c=0/3
//   GetCameraElasticTargetDistance                               @ 006006e4  body=28, c=0/3
//   GetCameraElasticTargetObject                                 @ 005ff794  body=20, c=0/2
//   SetCameraElasticDistance                                     @ 005ff664  body=28, c=0/3
//   SetCameraElasticModesCameraRayCast                           @ 006008d4  body=28, c=0/3
//   SetCameraElasticModesTargetRayCast                           @ 006008b8  body=28, c=0/3
//   SetCameraElasticMoveDirection                                @ 005ff61c  body=72, c=0/5
//   SetCameraElasticMoveFactor                                   @ 005ff6e8  body=29, c=0/2
//   SetCameraElasticMoveTurnOff                                  @ 005ff708  body=21, c=0/3
//   SetCameraElasticRestrict                                     @ 00600608  body=90, c=0/3
//   SetCameraElasticRotateFactor                                 @ 005ff680  body=49, c=0/3
//   SetCameraElasticRotationTurnOff                              @ 005ff720  body=41, c=0/4
//   SetCameraElasticTargetAngle                                  @ 00600700  body=28, c=0/3
//   SetCameraElasticTargetDistance                               @ 006006c8  body=28, c=0/3
//   SetCameraElasticTargetObject                                 @ 005ff74c  body=70, c=0/4
//   SetCameraElasticVRotateFactor                                @ 005ff6b4  body=49, c=0/3
//
// =============================================================== //

// --- GetCameraElasticAbsoluteHeightByXZ  @005ff7a8  body=101  c=0/5 ---
//   callees: FUN_007101f8, FUN_007ac19c, FUN_0080ffe0, GetCameraManager, GetDMScriptRoot


/* DWS-native: function GetCameraElasticAbsoluteHeightByXZ(x: Float; z: Float): Float */

float __stdcall GetCameraElasticAbsoluteHeightByXZ(float x,float z)

{
  DMScriptRoot *pDVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  float10 in_ST0;
  float10 in_ST1;
  float fVar2;
  
  pDVar1 = GetDMScriptRoot();
  GetCameraManager((undefined *)pDVar1->submanager);
  FUN_007ac19c();
  fVar2 = -z;
  pDVar1 = GetDMScriptRoot();
  FUN_007101f8(pDVar1->submanager,extraout_EDX,extraout_ECX,fVar2,x);
  FUN_0080ffe0();
  return (float)(in_ST1 + (float10)(float)in_ST0);
}


// --- GetCameraElasticDistance  @005ff600  body=28  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: function GetCameraElasticDistance(): Float */

float __stdcall GetCameraElasticDistance(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  return *(float *)(puVar2 + 0x294);
}


// --- GetCameraElasticRestrict  @00600664  body=77  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure GetCameraElasticRestrict(var leftx: Float; var topy: Float; var rightx:
   Float; var bottomy: Float) */

void __stdcall GetCameraElasticRestrict(float *leftx,float *topy,float *rightx,float *bottomy)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  float *pfVar4;
  float *pfVar5;
  byte bVar6;
  float local_28;
  float local_24;
  float local_20;
  float local_1c;
  
  bVar6 = 0;
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  pfVar4 = (float *)(puVar2 + 0x1f0);
  pfVar5 = &local_28;
  for (iVar3 = 9; iVar3 != 0; iVar3 = iVar3 + -1) {
    *pfVar5 = *pfVar4;
    pfVar4 = pfVar4 + (uint)bVar6 * -2 + 1;
    pfVar5 = pfVar5 + (uint)bVar6 * -2 + 1;
  }
  *leftx = local_28;
  *rightx = local_24;
  *topy = local_20;
  *bottomy = local_1c;
  return;
}


// --- GetCameraElasticTargetAngle  @0060071c  body=28  c=0/3 ---
//   callees: FUN_007af0dc, GetCameraManager, GetDMScriptRoot


/* DWS-native: function GetCameraElasticTargetAngle(): Float */

float __stdcall GetCameraElasticTargetAngle(void)

{
  DMScriptRoot *pDVar1;
  float fVar2;
  
  pDVar1 = GetDMScriptRoot();
  GetCameraManager((undefined *)pDVar1->submanager);
  fVar2 = (float)FUN_007af0dc();
  return fVar2;
}


// --- GetCameraElasticTargetDistance  @006006e4  body=28  c=0/3 ---
//   callees: FUN_007af120, GetCameraManager, GetDMScriptRoot


/* DWS-native: function GetCameraElasticTargetDistance(): Float */

float __stdcall GetCameraElasticTargetDistance(void)

{
  DMScriptRoot *pDVar1;
  float fVar2;
  
  pDVar1 = GetDMScriptRoot();
  GetCameraManager((undefined *)pDVar1->submanager);
  fVar2 = (float)FUN_007af120();
  return fVar2;
}


// --- GetCameraElasticTargetObject  @005ff794  body=20  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: function GetCameraElasticTargetObject(): Integer */

int __stdcall GetCameraElasticTargetObject(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  return *(int *)(puVar2 + 0x2f0);
}


// --- SetCameraElasticDistance  @005ff664  body=28  c=0/3 ---
//   callees: FUN_007ab56c, GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraElasticDistance(dist: Float) */

void __stdcall SetCameraElasticDistance(float dist)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  GetCameraManager((undefined *)pDVar1->submanager);
  FUN_007ab56c();
  return;
}


// --- SetCameraElasticModesCameraRayCast  @006008d4  body=28  c=0/3 ---
//   callees: FUN_007ae994, GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraElasticModesCameraRayCast(val : Boolean) */

void __stdcall SetCameraElasticModesCameraRayCast(bool val)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  FUN_007ae994(puVar2,val);
  return;
}


// --- SetCameraElasticModesTargetRayCast  @006008b8  body=28  c=0/3 ---
//   callees: FUN_007ae9d0, GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraElasticModesTargetRayCast(val : Boolean) */

void __stdcall SetCameraElasticModesTargetRayCast(bool val)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  FUN_007ae9d0(puVar2,val);
  return;
}


// --- SetCameraElasticMoveDirection  @005ff61c  body=72  c=0/5 ---
//   callees: FUN_007a8c3c, FUN_007aeac4, GetCameraManager, GetDMScriptRoot, _Vector_Init3Reversed


/* DWS-native: procedure SetCameraElasticMoveDirection(x: Float; y: Float; z: Float) */

void __stdcall SetCameraElasticMoveDirection(float x,float y,float z)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined4 in_ECX;
  undefined4 in_EDX;
  undefined1 *puVar3;
  undefined1 local_10 [12];
  
  _Vector_Init3Reversed(local_10,in_EDX,in_ECX,z,y,x);
  puVar3 = local_10;
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  FUN_007aeac4(puVar2,puVar3);
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  FUN_007a8c3c(puVar2,1);
  return;
}


// --- SetCameraElasticMoveFactor  @005ff6e8  body=29  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraElasticMoveFactor(factor: Float) */

void __stdcall SetCameraElasticMoveFactor(float factor)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  *(float *)(puVar2 + 0x2a8) = factor;
  return;
}


// --- SetCameraElasticMoveTurnOff  @005ff708  body=21  c=0/3 ---
//   callees: FUN_007a8c3c, GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraElasticMoveTurnOff() */

void __stdcall SetCameraElasticMoveTurnOff(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  FUN_007a8c3c(puVar2,0);
  return;
}


// --- SetCameraElasticRestrict  @00600608  body=90  c=0/3 ---
//   callees: FUN_007ab648, GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraElasticRestrict(leftx: Float; topy: Float; rightx: Float; bottomy:
   Float) */

void __stdcall SetCameraElasticRestrict(float leftx,float topy,float rightx,float bottomy)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  float *pfVar4;
  float *pfVar5;
  byte bVar6;
  float local_28;
  float local_24;
  float local_20;
  float local_1c;
  
  bVar6 = 0;
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  pfVar4 = (float *)(puVar2 + 0x1f0);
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
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  FUN_007ab648(puVar2,&local_28);
  return;
}


// --- SetCameraElasticRotateFactor  @005ff680  body=49  c=0/3 ---
//   callees: FUN_007aea4c, GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraElasticRotateFactor(factor: Float) */

void __stdcall SetCameraElasticRotateFactor(float factor)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  *(float *)(puVar2 + 0x2a0) = factor;
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  FUN_007aea4c(puVar2,1);
  return;
}


// --- SetCameraElasticRotationTurnOff  @005ff720  body=41  c=0/4 ---
//   callees: FUN_007aea4c, FUN_007aea88, GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraElasticRotationTurnOff() */

void __stdcall SetCameraElasticRotationTurnOff(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  FUN_007aea4c(puVar2,0);
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  FUN_007aea88(puVar2,0);
  return;
}


// --- SetCameraElasticTargetAngle  @00600700  body=28  c=0/3 ---
//   callees: FUN_007af154, GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraElasticTargetAngle(angle: Float) */

void __stdcall SetCameraElasticTargetAngle(float angle)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  GetCameraManager((undefined *)pDVar1->submanager);
  FUN_007af154();
  return;
}


// --- SetCameraElasticTargetDistance  @006006c8  body=28  c=0/3 ---
//   callees: FUN_007af1e8, GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraElasticTargetDistance(dist: Float) */

void __stdcall SetCameraElasticTargetDistance(float dist)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  GetCameraManager((undefined *)pDVar1->submanager);
  FUN_007af1e8();
  return;
}


// --- SetCameraElasticTargetObject  @005ff74c  body=70  c=0/4 ---
//   callees: FUN_007aef44, GetCameraManager, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetCameraElasticTargetObject(gohandle: Integer) */

void __stdcall SetCameraElasticTargetObject(int gohandle)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  undefined *puVar3;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,gohandle);
  if (pTVar2 == (TGameObject *)0x0) {
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetCameraManager((undefined *)pDVar1->submanager);
    FUN_007aef44(puVar3,0);
  }
  else {
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetCameraManager((undefined *)pDVar1->submanager);
    FUN_007aef44(puVar3,pTVar2);
  }
  return;
}


// --- SetCameraElasticVRotateFactor  @005ff6b4  body=49  c=0/3 ---
//   callees: FUN_007aea88, GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraElasticVRotateFactor(factor: Float) */

void __stdcall SetCameraElasticVRotateFactor(float factor)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  *(float *)(puVar2 + 0x2a4) = factor;
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  FUN_007aea88(puVar2,1);
  return;
}


