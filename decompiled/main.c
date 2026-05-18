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
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetCameraManager(*(undefined **)(puVar1 + 0x4c));
  return (bool)puVar1[0x114];
}


// --- GetMainCameraMoveToTargetSpeed  @005ff434  body=28  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: function GetMainCameraMoveToTargetSpeed: Float */

float __stdcall GetMainCameraMoveToTargetSpeed(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetCameraManager(*(undefined **)(puVar1 + 0x4c));
  return *(float *)(puVar1 + 0x11c);
}


// --- SetMainCameraMoveToTarget  @005ff3e4  body=28  c=0/3 ---
//   callees: FUN_007a60b8, GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetMainCameraMoveToTarget(val: Boolean) */

void __stdcall SetMainCameraMoveToTarget(bool val)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetCameraManager(*(undefined **)(puVar1 + 0x4c));
  FUN_007a60b8(puVar1,val);
  return;
}


// --- SetMainCameraMoveToTargetSpeed  @005ff414  body=29  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetMainCameraMoveToTargetSpeed(val: Float) */

void __stdcall SetMainCameraMoveToTargetSpeed(float val)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetCameraManager(*(undefined **)(puVar1 + 0x4c));
  *(float *)(puVar1 + 0x11c) = val;
  return;
}


// --- SetMainCameraMoveToTargetXZ  @005ff39c  body=71  c=0/3 ---
//   callees: FUN_007a60b8, GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetMainCameraMoveToTargetXZ(x: Float; z: Float) */

void __stdcall SetMainCameraMoveToTargetXZ(float x,float z)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetCameraManager(*(undefined **)(puVar1 + 0x4c));
  *(float *)(puVar1 + 0x10c) = x;
  puVar1 = GetDMScriptRoot();
  puVar1 = GetCameraManager(*(undefined **)(puVar1 + 0x4c));
  *(float *)(puVar1 + 0x110) = z;
  puVar1 = GetDMScriptRoot();
  puVar1 = GetCameraManager(*(undefined **)(puVar1 + 0x4c));
  FUN_007a60b8(puVar1,1);
  return;
}


// --- SetMainCameraPositionXZ  @005ff368  body=49  c=0/4 ---
//   callees: FUN_007a5c08, FUN_007a5c30, GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetMainCameraPositionXZ(x: Float; z: Float) */

void __stdcall SetMainCameraPositionXZ(float x,float z)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  GetCameraManager(*(undefined **)(puVar1 + 0x4c));
  FUN_007a5c08();
  puVar1 = GetDMScriptRoot();
  GetCameraManager(*(undefined **)(puVar1 + 0x4c));
  FUN_007a5c30();
  return;
}


// --- SetMainCameraRotateToTargetDir  @005ff348  body=29  c=0/2 ---
//   callees: GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetMainCameraRotateToTargetDir(rotatetotargetdir: Boolean) */

void __stdcall SetMainCameraRotateToTargetDir(bool rotatetotargetdir)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetCameraManager(*(undefined **)(puVar1 + 0x4c));
  puVar1[0x120] = rotatetotargetdir;
  return;
}


// --- SetMainCameraRotateXYZ  @005ff300  body=69  c=0/3 ---
//   callees: FUN_004a2188, GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetMainCameraRotateXYZ(x: Float; y: Float; z: Float) */

void __stdcall SetMainCameraRotateXYZ(float x,float y,float z)

{
  undefined *puVar1;
  undefined4 in_ECX;
  undefined4 in_EDX;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  FUN_004a2188(&local_10,in_EDX,in_ECX,z,y,x);
  puVar1 = GetDMScriptRoot();
  puVar1 = GetCameraManager(*(undefined **)(puVar1 + 0x4c));
  *(undefined4 *)(puVar1 + 0x124) = local_10;
  *(undefined4 *)(puVar1 + 0x128) = local_c;
  *(undefined4 *)(puVar1 + 300) = local_8;
  return;
}


