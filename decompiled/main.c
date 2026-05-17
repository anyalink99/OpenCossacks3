// =============================================================== //
// Bucket: main
// Functions: 8
// =============================================================== //
//
// Table of contents:
//   GetMainCameraMoveToTarget                                    @ 005ff400  body=20, callers=0
//   GetMainCameraMoveToTargetSpeed                               @ 005ff434  body=28, callers=0
//   SetMainCameraMoveToTarget                                    @ 005ff3e4  body=28, callers=0
//   SetMainCameraMoveToTargetSpeed                               @ 005ff414  body=29, callers=0
//   SetMainCameraMoveToTargetXZ                                  @ 005ff39c  body=71, callers=0
//   SetMainCameraPositionXZ                                      @ 005ff368  body=49, callers=0
//   SetMainCameraRotateToTargetDir                               @ 005ff348  body=29, callers=0
//   SetMainCameraRotateXYZ                                       @ 005ff300  body=69, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      005ff400
// name:      GetMainCameraMoveToTarget
// signature: DWS-native: function GetMainCameraMoveToTarget: Boolean
// body_size: 20
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetMainCameraMoveToTarget: Boolean */

bool __stdcall GetMainCameraMoveToTarget(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  return (bool)*(undefined1 *)(iVar1 + 0x114);
}


// ====================================================================== //
// addr:      005ff434
// name:      GetMainCameraMoveToTargetSpeed
// signature: DWS-native: function GetMainCameraMoveToTargetSpeed: Float
// body_size: 28
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetMainCameraMoveToTargetSpeed: Float */

float __stdcall GetMainCameraMoveToTargetSpeed(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  return *(float *)(iVar1 + 0x11c);
}


// ====================================================================== //
// addr:      005ff3e4
// name:      SetMainCameraMoveToTarget
// signature: DWS-native: procedure SetMainCameraMoveToTarget(val: Boolean)
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00710280, FUN_007a60b8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetMainCameraMoveToTarget(val: Boolean) */

void __stdcall SetMainCameraMoveToTarget(bool val)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  FUN_007a60b8(uVar2,val);
  return;
}


// ====================================================================== //
// addr:      005ff414
// name:      SetMainCameraMoveToTargetSpeed
// signature: DWS-native: procedure SetMainCameraMoveToTargetSpeed(val: Float)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetMainCameraMoveToTargetSpeed(val: Float) */

void __stdcall SetMainCameraMoveToTargetSpeed(float val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  *(float *)(iVar1 + 0x11c) = val;
  return;
}


// ====================================================================== //
// addr:      005ff39c
// name:      SetMainCameraMoveToTargetXZ
// signature: DWS-native: procedure SetMainCameraMoveToTargetXZ(x: Float; z: Float)
// body_size: 71
// callers (0): (none)
// callees (3): FUN_00710280, FUN_007a60b8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetMainCameraMoveToTargetXZ(x: Float; z: Float) */

void __stdcall SetMainCameraMoveToTargetXZ(float x,float z)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  *(float *)(iVar1 + 0x10c) = x;
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  *(float *)(iVar1 + 0x110) = z;
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  FUN_007a60b8(uVar2,1);
  return;
}


// ====================================================================== //
// addr:      005ff368
// name:      SetMainCameraPositionXZ
// signature: DWS-native: procedure SetMainCameraPositionXZ(x: Float; z: Float)
// body_size: 49
// callers (0): (none)
// callees (4): FUN_00710280, FUN_007a5c08, FUN_007a5c30, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetMainCameraPositionXZ(x: Float; z: Float) */

void __stdcall SetMainCameraPositionXZ(float x,float z)

{
  int iVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 extraout_EDX;
  undefined4 extraout_EDX_00;
  
  iVar1 = GetDMScriptRoot();
  FUN_00710280(*(undefined4 *)(iVar1 + 0x4c),extraout_EDX,extraout_ECX,x);
  FUN_007a5c08();
  iVar1 = GetDMScriptRoot();
  FUN_00710280(*(undefined4 *)(iVar1 + 0x4c),extraout_EDX_00,extraout_ECX_00,z);
  FUN_007a5c30();
  return;
}


// ====================================================================== //
// addr:      005ff348
// name:      SetMainCameraRotateToTargetDir
// signature: DWS-native: procedure SetMainCameraRotateToTargetDir(rotatetotargetdir: Boolean)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetMainCameraRotateToTargetDir(rotatetotargetdir: Boolean) */

void __stdcall SetMainCameraRotateToTargetDir(bool rotatetotargetdir)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  *(bool *)(iVar1 + 0x120) = rotatetotargetdir;
  return;
}


// ====================================================================== //
// addr:      005ff300
// name:      SetMainCameraRotateXYZ
// signature: DWS-native: procedure SetMainCameraRotateXYZ(x: Float; y: Float; z: Float)
// body_size: 69
// callers (0): (none)
// callees (3): FUN_004a2188, FUN_00710280, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetMainCameraRotateXYZ(x: Float; y: Float; z: Float) */

void __stdcall SetMainCameraRotateXYZ(float x,float y,float z)

{
  int iVar1;
  undefined4 in_ECX;
  undefined4 in_EDX;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  FUN_004a2188(&local_10,in_EDX,in_ECX,z,y,x);
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  *(undefined4 *)(iVar1 + 0x124) = local_10;
  *(undefined4 *)(iVar1 + 0x128) = local_c;
  *(undefined4 *)(iVar1 + 300) = local_8;
  return;
}


