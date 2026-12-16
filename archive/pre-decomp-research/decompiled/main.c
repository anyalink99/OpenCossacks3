// =============================================================== //
// Bucket: main
// Functions: 8
// =============================================================== //
//
// Table of contents:
//   GetMainCameraMoveToTarget                                    @ 005ff400  body=20, c=0/2
//   GetMainCameraMoveToTargetSpeed                               @ 005ff434  body=28, c=0/2
//   SetMainCameraMoveToTarget                                    @ 005ff3e4  body=28, c=0/3
//   SetMainCameraMoveToTargetSpeed                               @ 005ff414  body=29, c=0/2
//   SetMainCameraMoveToTargetXZ                                  @ 005ff39c  body=71, c=0/3
//   SetMainCameraPositionXZ                                      @ 005ff368  body=49, c=0/4
//   SetMainCameraRotateToTargetDir                               @ 005ff348  body=29, c=0/2
//   SetMainCameraRotateXYZ                                       @ 005ff300  body=69, c=0/3
//
// =============================================================== //

// --- GetMainCameraMoveToTarget  @005ff400  body=20  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: function GetMainCameraMoveToTarget: Boolean */

bool __stdcall GetMainCameraMoveToTarget(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  return (bool)puVar2[0x114];
}


// --- GetMainCameraMoveToTargetSpeed  @005ff434  body=28  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: function GetMainCameraMoveToTargetSpeed: Float */

float __stdcall GetMainCameraMoveToTargetSpeed(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  return *(float *)(puVar2 + 0x11c);
}


// --- SetMainCameraMoveToTarget  @005ff3e4  body=28  c=0/3 ---
//   callees: FUN_007a60b8, GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetMainCameraMoveToTarget(val: Boolean) */

void __stdcall SetMainCameraMoveToTarget(bool val)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  FUN_007a60b8(puVar2,val);
  return;
}


// --- SetMainCameraMoveToTargetSpeed  @005ff414  body=29  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetMainCameraMoveToTargetSpeed(val: Float) */

void __stdcall SetMainCameraMoveToTargetSpeed(float val)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  *(float *)(puVar2 + 0x11c) = val;
  return;
}


// --- SetMainCameraMoveToTargetXZ  @005ff39c  body=71  c=0/3 ---
//   callees: FUN_007a60b8, GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetMainCameraMoveToTargetXZ(x: Float; z: Float) */

void __stdcall SetMainCameraMoveToTargetXZ(float x,float z)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  *(float *)(puVar2 + 0x10c) = x;
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  *(float *)(puVar2 + 0x110) = z;
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  FUN_007a60b8(puVar2,1);
  return;
}


// --- SetMainCameraPositionXZ  @005ff368  body=49  c=0/4 ---
//   callees: FUN_007a5c08, FUN_007a5c30, GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetMainCameraPositionXZ(x: Float; z: Float) */

void __stdcall SetMainCameraPositionXZ(float x,float z)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  GetCameraManager((undefined *)pDVar1->submanager);
  FUN_007a5c08();
  pDVar1 = GetDMScriptRoot();
  GetCameraManager((undefined *)pDVar1->submanager);
  FUN_007a5c30();
  return;
}


// --- SetMainCameraRotateToTargetDir  @005ff348  body=29  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetMainCameraRotateToTargetDir(rotatetotargetdir: Boolean) */

void __stdcall SetMainCameraRotateToTargetDir(bool rotatetotargetdir)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  puVar2[0x120] = rotatetotargetdir;
  return;
}


// --- SetMainCameraRotateXYZ  @005ff300  body=69  c=0/3 ---
//   callees: GetCameraManager, GetDMScriptRoot, _Vector_Init3Reversed_Alt


/* DWS-native: procedure SetMainCameraRotateXYZ(x: Float; y: Float; z: Float) */

void __stdcall SetMainCameraRotateXYZ(float x,float y,float z)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined4 in_ECX;
  undefined4 in_EDX;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  _Vector_Init3Reversed_Alt(&local_10,in_EDX,in_ECX,z,y,x);
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetCameraManager((undefined *)pDVar1->submanager);
  *(undefined4 *)(puVar2 + 0x124) = local_10;
  *(undefined4 *)(puVar2 + 0x128) = local_c;
  *(undefined4 *)(puVar2 + 300) = local_8;
  return;
}


