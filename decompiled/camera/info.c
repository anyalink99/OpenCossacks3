// =============================================================== //
// Bucket: camera/info
// Functions: 18
// =============================================================== //
//
// Table of contents:
//   AddCameraInfo                                                @ 005ffe40  body=60, callers=0
//   CameraInfoAssignFromCamera                                   @ 00600450  body=183, callers=0
//   CameraInfoLoadToCurrentView                                  @ 00600390  body=192, callers=0
//   CameraInfoLoadWithProperties                                 @ 00600094  body=331, callers=0
//   CameraInfoNormalizeToElastic                                 @ 005fffac  body=114, callers=0
//   CameraInfoNormalizeToFreeRotation                            @ 00600020  body=114, callers=0
//   CameraInfoReadDepthOfView                                    @ 006008f0  body=126, callers=0
//   CameraInfoReadProperties                                     @ 006002dc  body=180, callers=0
//   CameraInfoSaveFromCurrentView                                @ 005ffee0  body=202, callers=0
//   CameraInfoSaveWithProperties                                 @ 006001e0  body=250, callers=0
//   CameraInfoWriteDepthOfView                                   @ 00600970  body=118, callers=0
//   DeleteCameraInfo                                             @ 00600508  body=106, callers=0
//   GetCameraInfoCount                                           @ 005ffe7c  body=17, callers=0
//   GetCameraInfoNameByIndex                                     @ 005ffe90  body=77, callers=0
//   GetCameraInfoSmoothingChange                                 @ 006005f4  body=20, callers=0
//   GetCameraInfoSmoothingTime                                   @ 006005d8  body=28, callers=0
//   SetCameraInfoSmoothingChange                                 @ 006005b8  body=29, callers=0
//   SetCameraInfoSmoothingTime                                   @ 00600580  body=51, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      005ffe40
// name:      AddCameraInfo
// signature: DWS-native: procedure AddCameraInfo(const cameraname: String)
// body_size: 60
// callers (0): (none)
// callees (4): FUN_0040569c, FUN_00710270, FUN_007aa0ec, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure AddCameraInfo(const cameraname: String) */

void __stdcall AddCameraInfo(char *cameraname)

{
  int iVar1;
  undefined4 uVar2;
  undefined1 local_104 [256];
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710270(*(undefined4 *)(iVar1 + 0x4c));
  FUN_0040569c(local_104,cameraname,0xff);
  FUN_007aa0ec(uVar2,local_104);
  return;
}


// ====================================================================== //
// addr:      00600450
// name:      CameraInfoAssignFromCamera
// signature: DWS-native: procedure CameraInfoAssignFromCamera(const cameraname, fromcameraname: String)
// body_size: 183
// callers (0): (none)
// callees (6): FUN_0040569c, FUN_00710270, FUN_007aa044, FUN_007aa1b8, FUN_007aa1cc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure CameraInfoAssignFromCamera(const cameraname, fromcameraname: String) */

void __stdcall CameraInfoAssignFromCamera(char *cameraname,char *fromcameraname)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  undefined4 uVar5;
  undefined4 uVar6;
  undefined1 local_104 [256];
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710270(*(undefined4 *)(iVar1 + 0x4c));
  FUN_0040569c(local_104,cameraname,0xff);
  iVar1 = FUN_007aa044(uVar2,local_104);
  iVar3 = GetDMScriptRoot();
  uVar2 = FUN_00710270(*(undefined4 *)(iVar3 + 0x4c));
  FUN_0040569c(local_104,fromcameraname,0xff);
  iVar3 = FUN_007aa044(uVar2,local_104);
  if ((-1 < iVar1) && (-1 < iVar3)) {
    iVar4 = GetDMScriptRoot();
    uVar2 = FUN_00710270(*(undefined4 *)(iVar4 + 0x4c));
    uVar2 = FUN_007aa1b8(uVar2,iVar1);
    iVar1 = GetDMScriptRoot();
    uVar5 = FUN_00710270(*(undefined4 *)(iVar1 + 0x4c));
    uVar5 = FUN_007aa1b8(uVar5,iVar3);
    iVar1 = GetDMScriptRoot();
    uVar6 = FUN_00710270(*(undefined4 *)(iVar1 + 0x4c));
    FUN_007aa1cc(uVar6,uVar5,uVar2);
  }
  return;
}


// ====================================================================== //
// addr:      00600390
// name:      CameraInfoLoadToCurrentView
// signature: DWS-native: procedure CameraInfoLoadToCurrentView(const cameraname: String)
// body_size: 192
// callers (0): (none)
// callees (6): FUN_0040569c, FUN_00710270, FUN_007aa044, FUN_007aa1b8, FUN_007aa23c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure CameraInfoLoadToCurrentView(const cameraname: String) */

void __stdcall CameraInfoLoadToCurrentView(char *cameraname)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 uVar4;
  undefined1 local_104 [256];
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710270(*(undefined4 *)(iVar1 + 0x4c));
  FUN_0040569c(local_104,cameraname,0xff);
  iVar1 = FUN_007aa044(uVar2,local_104);
  if (-1 < iVar1) {
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_00710270(*(undefined4 *)(iVar3 + 0x4c));
    if (*(char *)(*(int *)(iVar3 + 0x11c) + 0x1cb) == '\0') {
      iVar3 = GetDMScriptRoot();
      iVar3 = FUN_00710270(*(undefined4 *)(iVar3 + 0x4c));
      if (*(char *)(*(int *)(iVar3 + 0x11c) + 0x1c9) == '\0') {
        iVar3 = GetDMScriptRoot();
        iVar3 = FUN_00710270(*(undefined4 *)(iVar3 + 0x4c));
        if (*(char *)(*(int *)(iVar3 + 0x11c) + 0x1ca) == '\0') {
          iVar3 = GetDMScriptRoot();
          uVar2 = FUN_00710270(*(undefined4 *)(iVar3 + 0x4c));
          uVar2 = FUN_007aa1b8(uVar2,iVar1);
          iVar1 = GetDMScriptRoot();
          uVar4 = FUN_00710270(*(undefined4 *)(iVar1 + 0x4c));
          FUN_007aa23c(uVar4,uVar2);
        }
      }
    }
  }
  return;
}


// ====================================================================== //
// addr:      00600094
// name:      CameraInfoLoadWithProperties
// signature: DWS-native: function CameraInfoLoadWithProperties(tx: Float; ty: Float; tz: Float; cx: Float; cy: Float; cz: Float): Boolean
// body_size: 331
// callers (0): (none)
// callees (7): FUN_004a2188, FUN_004a2504, FUN_00710270, FUN_00710280, FUN_007a5d44, FUN_00890d00, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function CameraInfoLoadWithProperties(tx: Float; ty: Float; tz: Float; cx: Float; cy:
   Float; cz: Float): Boolean */

bool __stdcall CameraInfoLoadWithProperties(float tx,float ty,float tz,float cx,float cy,float cz)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 local_28;
  undefined4 local_24;
  undefined4 local_20;
  undefined4 local_1c;
  undefined4 local_18;
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
  if (*(char *)(iVar1 + 0x1cb) == '\0') {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
    if (*(char *)(iVar1 + 0x1c9) == '\0') {
      iVar1 = GetDMScriptRoot();
      iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
      if (*(char *)(iVar1 + 0x1ca) == '\0') {
        FUN_004a2188(&local_10);
        FUN_004a2188(&local_1c);
        FUN_004a2504(&local_1c,&local_10,&local_28);
        local_1c = local_28;
        local_18 = local_24;
        local_14 = local_20;
        iVar1 = GetDMScriptRoot();
        iVar1 = FUN_00710270(*(undefined4 *)(iVar1 + 0x4c));
        if (*(char *)(iVar1 + 0x110) == '\0') {
          iVar1 = GetDMScriptRoot();
          iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
          FUN_00890d00(*(undefined4 *)(*(int *)(iVar1 + 0xb4) + 0x44),&local_10);
          iVar1 = GetDMScriptRoot();
          iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
          FUN_00890d00(*(undefined4 *)(iVar1 + 0x44),&local_1c);
        }
        else {
          iVar1 = GetDMScriptRoot();
          iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
          *(undefined4 *)(iVar1 + 0x158) = local_10;
          *(undefined4 *)(iVar1 + 0x15c) = local_c;
          *(undefined4 *)(iVar1 + 0x160) = local_8;
          iVar1 = GetDMScriptRoot();
          iVar1 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
          *(undefined4 *)(iVar1 + 0x14c) = local_1c;
          *(undefined4 *)(iVar1 + 0x150) = local_18;
          *(undefined4 *)(iVar1 + 0x154) = local_14;
          iVar1 = GetDMScriptRoot();
          uVar2 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
          FUN_007a5d44(uVar2,1);
        }
        return true;
      }
    }
  }
  return false;
}


// ====================================================================== //
// addr:      005fffac
// name:      CameraInfoNormalizeToElastic
// signature: DWS-native: procedure CameraInfoNormalizeToElastic(const cameraname: String)
// body_size: 114
// callers (0): (none)
// callees (6): FUN_0040569c, FUN_00710270, FUN_007aa044, FUN_007aa1b8, FUN_007aeb98, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure CameraInfoNormalizeToElastic(const cameraname: String) */

void __stdcall CameraInfoNormalizeToElastic(char *cameraname)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  undefined1 local_104 [256];
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710270(*(undefined4 *)(iVar1 + 0x4c));
  FUN_0040569c(local_104,cameraname,0xff);
  iVar1 = FUN_007aa044(uVar2,local_104);
  if (-1 < iVar1) {
    iVar3 = GetDMScriptRoot();
    uVar2 = FUN_00710270(*(undefined4 *)(iVar3 + 0x4c));
    uVar2 = FUN_007aa1b8(uVar2,iVar1);
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_00710270(*(undefined4 *)(iVar1 + 0x4c));
    FUN_007aeb98(*(undefined4 *)(iVar1 + 0x11c),uVar2);
  }
  return;
}


// ====================================================================== //
// addr:      00600020
// name:      CameraInfoNormalizeToFreeRotation
// signature: DWS-native: procedure CameraInfoNormalizeToFreeRotation(const cameraname: String)
// body_size: 114
// callers (0): (none)
// callees (6): FUN_0040569c, FUN_00710270, FUN_007aa044, FUN_007aa1b8, FUN_007aedfc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure CameraInfoNormalizeToFreeRotation(const cameraname: String) */

void __stdcall CameraInfoNormalizeToFreeRotation(char *cameraname)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  undefined1 local_104 [256];
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710270(*(undefined4 *)(iVar1 + 0x4c));
  FUN_0040569c(local_104,cameraname,0xff);
  iVar1 = FUN_007aa044(uVar2,local_104);
  if (-1 < iVar1) {
    iVar3 = GetDMScriptRoot();
    uVar2 = FUN_00710270(*(undefined4 *)(iVar3 + 0x4c));
    uVar2 = FUN_007aa1b8(uVar2,iVar1);
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_00710270(*(undefined4 *)(iVar1 + 0x4c));
    FUN_007aedfc(*(undefined4 *)(iVar1 + 0x11c),uVar2);
  }
  return;
}


// ====================================================================== //
// addr:      006008f0
// name:      CameraInfoReadDepthOfView
// signature: DWS-native: function CameraInfoReadDepthOfView(const cameraname: String) : Float
// body_size: 126
// callers (0): (none)
// callees (5): FUN_0040569c, FUN_00710270, FUN_007aa044, FUN_007aa198, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function CameraInfoReadDepthOfView(const cameraname: String) : Float */

float __stdcall CameraInfoReadDepthOfView(char *cameraname)

{
  int iVar1;
  undefined4 uVar2;
  float fVar3;
  undefined1 local_108 [256];
  undefined4 local_8;
  
  local_8 = 0;
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710270(*(undefined4 *)(iVar1 + 0x4c));
  FUN_0040569c(local_108,cameraname,0xff);
  fVar3 = (float)FUN_007aa044(uVar2,local_108);
  if (-1 < (int)fVar3) {
    iVar1 = GetDMScriptRoot();
    uVar2 = FUN_00710270(*(undefined4 *)(iVar1 + 0x4c));
    FUN_0040569c(local_108,cameraname,0xff);
    iVar1 = FUN_007aa198(uVar2,local_108);
    fVar3 = *(float *)(iVar1 + 0x4c);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      006002dc
// name:      CameraInfoReadProperties
// signature: DWS-native: function CameraInfoReadProperties(const cameraname: String; var tx, ty, tz, cx, cy, cz: Float): Boolean
// body_size: 180
// callers (0): (none)
// callees (5): FUN_0040569c, FUN_00710270, FUN_007aa044, FUN_007aa198, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function CameraInfoReadProperties(const cameraname: String; var tx, ty, tz, cx, cy,
   cz: Float): Boolean */

bool __stdcall
CameraInfoReadProperties(char *cameraname,float *tx,float ty,float tz,float cx,float cy,float cz)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  undefined1 local_104 [256];
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710270(*(undefined4 *)(iVar1 + 0x4c));
  FUN_0040569c(local_104,cameraname,0xff);
  iVar1 = FUN_007aa044(uVar2,local_104);
  if (-1 < iVar1) {
    iVar3 = GetDMScriptRoot();
    uVar2 = FUN_00710270(*(undefined4 *)(iVar3 + 0x4c));
    FUN_0040569c(local_104,cameraname,0xff);
    iVar3 = FUN_007aa198(uVar2,local_104);
    *tx = *(float *)(iVar3 + 0x18);
    *(undefined4 *)ty = *(undefined4 *)(iVar3 + 0x1c);
    *(undefined4 *)tz = *(undefined4 *)(iVar3 + 0x20);
    *(float *)cx = *(float *)(iVar3 + 0x18) + *(float *)(iVar3 + 0x24);
    *(float *)cy = *(float *)(iVar3 + 0x1c) + *(float *)(iVar3 + 0x28);
    *(float *)cz = *(float *)(iVar3 + 0x20) + *(float *)(iVar3 + 0x2c);
  }
  return -1 < iVar1;
}


// ====================================================================== //
// addr:      005ffee0
// name:      CameraInfoSaveFromCurrentView
// signature: DWS-native: procedure CameraInfoSaveFromCurrentView(const cameraname: String)
// body_size: 202
// callers (0): (none)
// callees (6): FUN_0040569c, FUN_00710270, FUN_007a95e8, FUN_007aa044, FUN_007aa1b8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure CameraInfoSaveFromCurrentView(const cameraname: String) */

void __stdcall CameraInfoSaveFromCurrentView(char *cameraname)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  undefined1 local_104 [256];
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710270(*(undefined4 *)(iVar1 + 0x4c));
  FUN_0040569c(local_104,cameraname,0xff);
  iVar1 = FUN_007aa044(uVar2,local_104);
  if (-1 < iVar1) {
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_00710270(*(undefined4 *)(iVar3 + 0x4c));
    if (*(char *)(*(int *)(iVar3 + 0x11c) + 0x1cb) == '\0') {
      iVar3 = GetDMScriptRoot();
      iVar3 = FUN_00710270(*(undefined4 *)(iVar3 + 0x4c));
      if (*(char *)(*(int *)(iVar3 + 0x11c) + 0x1c9) == '\0') {
        iVar3 = GetDMScriptRoot();
        iVar3 = FUN_00710270(*(undefined4 *)(iVar3 + 0x4c));
        if (*(char *)(*(int *)(iVar3 + 0x11c) + 0x1ca) == '\0') {
          iVar3 = GetDMScriptRoot();
          uVar2 = FUN_00710270(*(undefined4 *)(iVar3 + 0x4c));
          uVar2 = FUN_007aa1b8(uVar2,iVar1);
          iVar1 = GetDMScriptRoot();
          iVar1 = FUN_00710270(*(undefined4 *)(iVar1 + 0x4c));
          FUN_007a95e8(*(undefined4 *)(iVar1 + 0x11c),uVar2);
        }
      }
    }
  }
  return;
}


// ====================================================================== //
// addr:      006001e0
// name:      CameraInfoSaveWithProperties
// signature: DWS-native: function CameraInfoSaveWithProperties(const cameraname: String; tx: Float; ty: Float; tz: Float; cx: Float; cy: Float; cz: Float): Boolean
// body_size: 250
// callers (0): (none)
// callees (8): FUN_0040569c, FUN_004a2188, FUN_004a2504, FUN_00710270, FUN_007a95e8, FUN_007aa044, FUN_007aa198, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function CameraInfoSaveWithProperties(const cameraname: String; tx: Float; ty: Float;
   tz: Float; cx: Float; cy: Float; cz: Float): Boolean */

bool __stdcall
CameraInfoSaveWithProperties(char *cameraname,float tx,float ty,float tz,float cx,float cy,float cz)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  undefined4 in_ECX;
  undefined4 in_EDX;
  undefined1 local_128 [256];
  undefined4 local_28;
  undefined4 local_24;
  undefined4 local_20;
  undefined4 local_1c;
  undefined4 local_18;
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  FUN_004a2188(&local_10,in_EDX,in_ECX,tz,ty,tx);
  FUN_004a2188(&local_1c);
  FUN_004a2504(&local_1c,&local_10,&local_28);
  local_1c = local_28;
  local_18 = local_24;
  local_14 = local_20;
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710270(*(undefined4 *)(iVar1 + 0x4c));
  FUN_0040569c(local_128,cameraname,0xff);
  iVar1 = FUN_007aa044(uVar2,local_128);
  if (-1 < iVar1) {
    iVar3 = GetDMScriptRoot();
    uVar2 = FUN_00710270(*(undefined4 *)(iVar3 + 0x4c));
    FUN_0040569c(local_128,cameraname,0xff);
    iVar3 = FUN_007aa198(uVar2,local_128);
    iVar4 = GetDMScriptRoot();
    iVar4 = FUN_00710270(*(undefined4 *)(iVar4 + 0x4c));
    FUN_007a95e8(*(undefined4 *)(iVar4 + 0x11c),iVar3);
    *(undefined4 *)(iVar3 + 0x18) = local_10;
    *(undefined4 *)(iVar3 + 0x1c) = local_c;
    *(undefined4 *)(iVar3 + 0x20) = local_8;
    *(undefined4 *)(iVar3 + 0x24) = local_1c;
    *(undefined4 *)(iVar3 + 0x28) = local_18;
    *(undefined4 *)(iVar3 + 0x2c) = local_14;
  }
  return -1 < iVar1;
}


// ====================================================================== //
// addr:      00600970
// name:      CameraInfoWriteDepthOfView
// signature: DWS-native: procedure CameraInfoWriteDepthOfView(const cameraname: String; const d : Float)
// body_size: 118
// callers (0): (none)
// callees (5): FUN_0040569c, FUN_00710270, FUN_007aa044, FUN_007aa198, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure CameraInfoWriteDepthOfView(const cameraname: String; const d : Float) */

void __stdcall CameraInfoWriteDepthOfView(char *cameraname,float d)

{
  int iVar1;
  undefined4 uVar2;
  undefined1 local_104 [256];
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710270(*(undefined4 *)(iVar1 + 0x4c));
  FUN_0040569c(local_104,cameraname,0xff);
  iVar1 = FUN_007aa044(uVar2,local_104);
  if (-1 < iVar1) {
    iVar1 = GetDMScriptRoot();
    uVar2 = FUN_00710270(*(undefined4 *)(iVar1 + 0x4c));
    FUN_0040569c(local_104,cameraname,0xff);
    iVar1 = FUN_007aa198(uVar2,local_104);
    *(float *)(iVar1 + 0x4c) = d;
  }
  return;
}


// ====================================================================== //
// addr:      00600508
// name:      DeleteCameraInfo
// signature: DWS-native: procedure DeleteCameraInfo(const cameraname: String)
// body_size: 106
// callers (0): (none)
// callees (6): FUN_00405400, FUN_00405498, FUN_0040569c, FUN_00710270, FUN_007aa178, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure DeleteCameraInfo(const cameraname: String) */

void __stdcall DeleteCameraInfo(char *cameraname)

{
  undefined1 *puVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_114;
  undefined1 *puStack_110;
  undefined1 *puStack_10c;
  undefined1 local_108 [256];
  undefined4 local_8;
  
  puStack_10c = &stack0xfffffffc;
  local_8 = 0;
  puStack_110 = &LAB_00600572;
  uStack_114 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_114;
  FUN_00405498(&local_8,cameraname);
  iVar2 = GetDMScriptRoot();
  uVar3 = FUN_00710270(*(undefined4 *)(iVar2 + 0x4c));
  FUN_0040569c(local_108,local_8,0xff);
  FUN_007aa178(uVar3,local_108);
  puVar1 = puStack_10c;
  *in_FS_OFFSET = uStack_114;
  puStack_10c = &LAB_00600579;
  puStack_110 = (undefined1 *)0x600571;
  FUN_00405400(&local_8,uStack_114,puVar1);
  return;
}


// ====================================================================== //
// addr:      005ffe7c
// name:      GetCameraInfoCount
// signature: DWS-native: function GetCameraInfoCount: Integer
// body_size: 17
// callers (0): (none)
// callees (2): FUN_00710270, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraInfoCount: Integer */

int __stdcall GetCameraInfoCount(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710270(*(undefined4 *)(iVar1 + 0x4c));
  return *(int *)(iVar1 + 8);
}


// ====================================================================== //
// addr:      005ffe90
// name:      GetCameraInfoNameByIndex
// signature: DWS-native: function GetCameraInfoNameByIndex(const index : Integer) : String
// body_size: 77
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405664, FUN_00710270, FUN_007aa1b8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraInfoNameByIndex(const index : Integer) : String */

char * __stdcall GetCameraInfoNameByIndex(int index)

{
  int iVar1;
  undefined4 uVar2;
  char *pcVar3;
  int in_stack_00000008;
  
  if (-1 < in_stack_00000008) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_00710270(*(undefined4 *)(iVar1 + 0x4c));
    if (in_stack_00000008 < *(int *)(iVar1 + 8)) {
      iVar1 = GetDMScriptRoot();
      uVar2 = FUN_00710270(*(undefined4 *)(iVar1 + 0x4c));
      uVar2 = FUN_007aa1b8(uVar2,in_stack_00000008);
      pcVar3 = (char *)FUN_00405664(index,uVar2);
      return pcVar3;
    }
  }
  pcVar3 = (char *)FUN_00405400(index);
  return pcVar3;
}


// ====================================================================== //
// addr:      006005f4
// name:      GetCameraInfoSmoothingChange
// signature: DWS-native: function GetCameraInfoSmoothingChange(): Boolean
// body_size: 20
// callers (0): (none)
// callees (2): FUN_00710270, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraInfoSmoothingChange(): Boolean */

bool __stdcall GetCameraInfoSmoothingChange(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710270(*(undefined4 *)(iVar1 + 0x4c));
  return (bool)*(undefined1 *)(iVar1 + 0x110);
}


// ====================================================================== //
// addr:      006005d8
// name:      GetCameraInfoSmoothingTime
// signature: DWS-native: function GetCameraInfoSmoothingTime(): Float
// body_size: 28
// callers (0): (none)
// callees (2): FUN_00710270, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCameraInfoSmoothingTime(): Float */

float __stdcall GetCameraInfoSmoothingTime(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710270(*(undefined4 *)(iVar1 + 0x4c));
  return *(float *)(iVar1 + 0x114);
}


// ====================================================================== //
// addr:      006005b8
// name:      SetCameraInfoSmoothingChange
// signature: DWS-native: procedure SetCameraInfoSmoothingChange(change: Boolean)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_00710270, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraInfoSmoothingChange(change: Boolean) */

void __stdcall SetCameraInfoSmoothingChange(bool change)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710270(*(undefined4 *)(iVar1 + 0x4c));
  *(bool *)(iVar1 + 0x110) = change;
  return;
}


// ====================================================================== //
// addr:      00600580
// name:      SetCameraInfoSmoothingTime
// signature: DWS-native: procedure SetCameraInfoSmoothingTime(time: Float)
// body_size: 51
// callers (0): (none)
// callees (2): FUN_00710270, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetCameraInfoSmoothingTime(time: Float) */

void __stdcall SetCameraInfoSmoothingTime(float time)

{
  int iVar1;
  
  if (0.0 < time) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_00710270(*(undefined4 *)(iVar1 + 0x4c));
    *(float *)(iVar1 + 0x114) = time;
  }
  return;
}


