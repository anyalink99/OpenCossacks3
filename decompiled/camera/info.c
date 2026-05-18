// =============================================================== //
// Bucket: camera/info
// Functions: 18
// =============================================================== //
//
// Table of contents:
//   AddCameraInfo                                                @ 005ffe40  body=60, c=0/4
//   CameraInfoAssignFromCamera                                   @ 00600450  body=183, c=0/6
//   CameraInfoLoadToCurrentView                                  @ 00600390  body=192, c=0/6
//   CameraInfoLoadWithProperties                                 @ 00600094  body=331, c=0/7
//   CameraInfoNormalizeToElastic                                 @ 005fffac  body=114, c=0/6
//   CameraInfoNormalizeToFreeRotation                            @ 00600020  body=114, c=0/6
//   CameraInfoReadDepthOfView                                    @ 006008f0  body=126, c=0/5
//   CameraInfoReadProperties                                     @ 006002dc  body=180, c=0/5
//   CameraInfoSaveFromCurrentView                                @ 005ffee0  body=202, c=0/6
//   CameraInfoSaveWithProperties                                 @ 006001e0  body=250, c=0/8
//   CameraInfoWriteDepthOfView                                   @ 00600970  body=118, c=0/5
//   DeleteCameraInfo                                             @ 00600508  body=106, c=0/6
//   GetCameraInfoCount                                           @ 005ffe7c  body=17, c=0/2
//   GetCameraInfoNameByIndex                                     @ 005ffe90  body=77, c=0/5
//   GetCameraInfoSmoothingChange                                 @ 006005f4  body=20, c=0/2
//   GetCameraInfoSmoothingTime                                   @ 006005d8  body=28, c=0/2
//   SetCameraInfoSmoothingChange                                 @ 006005b8  body=29, c=0/2
//   SetCameraInfoSmoothingTime                                   @ 00600580  body=51, c=0/2
//
// =============================================================== //

// --- AddCameraInfo  @005ffe40  body=60  c=0/4 ---
//   callees: FUN_0040569c, FUN_007aa0ec, GetCameraInfoManager, GetDMScriptRoot


/* DWS-native: procedure AddCameraInfo(const cameraname: String) */

void __stdcall AddCameraInfo(char *cameraname)

{
  undefined *puVar1;
  undefined1 local_104 [256];
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetCameraInfoManager(*(undefined **)(puVar1 + 0x4c));
  FUN_0040569c(local_104,cameraname,0xff);
  FUN_007aa0ec(puVar1,local_104);
  return;
}


// --- CameraInfoAssignFromCamera  @00600450  body=183  c=0/6 ---
//   callees: FUN_0040569c, FUN_007aa044, FUN_007aa1b8, FUN_007aa1cc, GetCameraInfoManager, GetDMScriptRoot


/* DWS-native: procedure CameraInfoAssignFromCamera(const cameraname, fromcameraname: String) */

void __stdcall CameraInfoAssignFromCamera(char *cameraname,char *fromcameraname)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  undefined1 local_104 [256];
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetCameraInfoManager(*(undefined **)(puVar1 + 0x4c));
  FUN_0040569c(local_104,cameraname,0xff);
  iVar2 = FUN_007aa044(puVar1,local_104);
  puVar1 = GetDMScriptRoot();
  puVar1 = GetCameraInfoManager(*(undefined **)(puVar1 + 0x4c));
  FUN_0040569c(local_104,fromcameraname,0xff);
  iVar3 = FUN_007aa044(puVar1,local_104);
  if ((-1 < iVar2) && (-1 < iVar3)) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetCameraInfoManager(*(undefined **)(puVar1 + 0x4c));
    uVar4 = FUN_007aa1b8(puVar1,iVar2);
    puVar1 = GetDMScriptRoot();
    puVar1 = GetCameraInfoManager(*(undefined **)(puVar1 + 0x4c));
    uVar5 = FUN_007aa1b8(puVar1,iVar3);
    puVar1 = GetDMScriptRoot();
    puVar1 = GetCameraInfoManager(*(undefined **)(puVar1 + 0x4c));
    FUN_007aa1cc(puVar1,uVar5,uVar4);
  }
  return;
}


// --- CameraInfoLoadToCurrentView  @00600390  body=192  c=0/6 ---
//   callees: FUN_0040569c, FUN_007aa044, FUN_007aa1b8, FUN_007aa23c, GetCameraInfoManager, GetDMScriptRoot


/* DWS-native: procedure CameraInfoLoadToCurrentView(const cameraname: String) */

void __stdcall CameraInfoLoadToCurrentView(char *cameraname)

{
  undefined *puVar1;
  int iVar2;
  undefined4 uVar3;
  undefined1 local_104 [256];
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetCameraInfoManager(*(undefined **)(puVar1 + 0x4c));
  FUN_0040569c(local_104,cameraname,0xff);
  iVar2 = FUN_007aa044(puVar1,local_104);
  if (-1 < iVar2) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetCameraInfoManager(*(undefined **)(puVar1 + 0x4c));
    if (*(char *)(*(int *)(puVar1 + 0x11c) + 0x1cb) == '\0') {
      puVar1 = GetDMScriptRoot();
      puVar1 = GetCameraInfoManager(*(undefined **)(puVar1 + 0x4c));
      if (*(char *)(*(int *)(puVar1 + 0x11c) + 0x1c9) == '\0') {
        puVar1 = GetDMScriptRoot();
        puVar1 = GetCameraInfoManager(*(undefined **)(puVar1 + 0x4c));
        if (*(char *)(*(int *)(puVar1 + 0x11c) + 0x1ca) == '\0') {
          puVar1 = GetDMScriptRoot();
          puVar1 = GetCameraInfoManager(*(undefined **)(puVar1 + 0x4c));
          uVar3 = FUN_007aa1b8(puVar1,iVar2);
          puVar1 = GetDMScriptRoot();
          puVar1 = GetCameraInfoManager(*(undefined **)(puVar1 + 0x4c));
          FUN_007aa23c(puVar1,uVar3);
        }
      }
    }
  }
  return;
}


// --- CameraInfoLoadWithProperties  @00600094  body=331  c=0/7 ---
//   callees: FUN_004a2188, FUN_004a2504, FUN_007a5d44, FUN_00890d00, GetCameraInfoManager, GetCameraManager, GetDMScriptRoot


/* DWS-native: function CameraInfoLoadWithProperties(tx: Float; ty: Float; tz: Float; cx: Float; cy:
   Float; cz: Float): Boolean */

bool __stdcall CameraInfoLoadWithProperties(float tx,float ty,float tz,float cx,float cy,float cz)

{
  undefined *puVar1;
  undefined4 local_28;
  undefined4 local_24;
  undefined4 local_20;
  undefined4 local_1c;
  undefined4 local_18;
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetCameraManager(*(undefined **)(puVar1 + 0x4c));
  if (puVar1[0x1cb] == '\0') {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetCameraManager(*(undefined **)(puVar1 + 0x4c));
    if (puVar1[0x1c9] == '\0') {
      puVar1 = GetDMScriptRoot();
      puVar1 = GetCameraManager(*(undefined **)(puVar1 + 0x4c));
      if (puVar1[0x1ca] == '\0') {
        FUN_004a2188(&local_10);
        FUN_004a2188(&local_1c);
        FUN_004a2504(&local_1c,&local_10,&local_28);
        local_1c = local_28;
        local_18 = local_24;
        local_14 = local_20;
        puVar1 = GetDMScriptRoot();
        puVar1 = GetCameraInfoManager(*(undefined **)(puVar1 + 0x4c));
        if (puVar1[0x110] == '\0') {
          puVar1 = GetDMScriptRoot();
          puVar1 = GetCameraManager(*(undefined **)(puVar1 + 0x4c));
          FUN_00890d00(*(undefined4 *)(*(int *)(puVar1 + 0xb4) + 0x44),&local_10);
          puVar1 = GetDMScriptRoot();
          puVar1 = GetCameraManager(*(undefined **)(puVar1 + 0x4c));
          FUN_00890d00(*(undefined4 *)(puVar1 + 0x44),&local_1c);
        }
        else {
          puVar1 = GetDMScriptRoot();
          puVar1 = GetCameraManager(*(undefined **)(puVar1 + 0x4c));
          *(undefined4 *)(puVar1 + 0x158) = local_10;
          *(undefined4 *)(puVar1 + 0x15c) = local_c;
          *(undefined4 *)(puVar1 + 0x160) = local_8;
          puVar1 = GetDMScriptRoot();
          puVar1 = GetCameraManager(*(undefined **)(puVar1 + 0x4c));
          *(undefined4 *)(puVar1 + 0x14c) = local_1c;
          *(undefined4 *)(puVar1 + 0x150) = local_18;
          *(undefined4 *)(puVar1 + 0x154) = local_14;
          puVar1 = GetDMScriptRoot();
          puVar1 = GetCameraManager(*(undefined **)(puVar1 + 0x4c));
          FUN_007a5d44(puVar1,1);
        }
        return true;
      }
    }
  }
  return false;
}


// --- CameraInfoNormalizeToElastic  @005fffac  body=114  c=0/6 ---
//   callees: FUN_0040569c, FUN_007aa044, FUN_007aa1b8, FUN_007aeb98, GetCameraInfoManager, GetDMScriptRoot


/* DWS-native: procedure CameraInfoNormalizeToElastic(const cameraname: String) */

void __stdcall CameraInfoNormalizeToElastic(char *cameraname)

{
  undefined *puVar1;
  int iVar2;
  undefined4 uVar3;
  undefined1 local_104 [256];
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetCameraInfoManager(*(undefined **)(puVar1 + 0x4c));
  FUN_0040569c(local_104,cameraname,0xff);
  iVar2 = FUN_007aa044(puVar1,local_104);
  if (-1 < iVar2) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetCameraInfoManager(*(undefined **)(puVar1 + 0x4c));
    uVar3 = FUN_007aa1b8(puVar1,iVar2);
    puVar1 = GetDMScriptRoot();
    puVar1 = GetCameraInfoManager(*(undefined **)(puVar1 + 0x4c));
    FUN_007aeb98(*(undefined4 *)(puVar1 + 0x11c),uVar3);
  }
  return;
}


// --- CameraInfoNormalizeToFreeRotation  @00600020  body=114  c=0/6 ---
//   callees: FUN_0040569c, FUN_007aa044, FUN_007aa1b8, FUN_007aedfc, GetCameraInfoManager, GetDMScriptRoot


/* DWS-native: procedure CameraInfoNormalizeToFreeRotation(const cameraname: String) */

void __stdcall CameraInfoNormalizeToFreeRotation(char *cameraname)

{
  undefined *puVar1;
  int iVar2;
  undefined4 uVar3;
  undefined1 local_104 [256];
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetCameraInfoManager(*(undefined **)(puVar1 + 0x4c));
  FUN_0040569c(local_104,cameraname,0xff);
  iVar2 = FUN_007aa044(puVar1,local_104);
  if (-1 < iVar2) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetCameraInfoManager(*(undefined **)(puVar1 + 0x4c));
    uVar3 = FUN_007aa1b8(puVar1,iVar2);
    puVar1 = GetDMScriptRoot();
    puVar1 = GetCameraInfoManager(*(undefined **)(puVar1 + 0x4c));
    FUN_007aedfc(*(undefined4 *)(puVar1 + 0x11c),uVar3);
  }
  return;
}


// --- CameraInfoReadDepthOfView  @006008f0  body=126  c=0/5 ---
//   callees: FUN_0040569c, FUN_007aa044, FUN_007aa198, GetCameraInfoManager, GetDMScriptRoot


/* DWS-native: function CameraInfoReadDepthOfView(const cameraname: String) : Float */

float __stdcall CameraInfoReadDepthOfView(char *cameraname)

{
  undefined *puVar1;
  float fVar2;
  int iVar3;
  undefined1 local_108 [256];
  undefined4 local_8;
  
  local_8 = 0;
  puVar1 = GetDMScriptRoot();
  puVar1 = GetCameraInfoManager(*(undefined **)(puVar1 + 0x4c));
  FUN_0040569c(local_108,cameraname,0xff);
  fVar2 = (float)FUN_007aa044(puVar1,local_108);
  if (-1 < (int)fVar2) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetCameraInfoManager(*(undefined **)(puVar1 + 0x4c));
    FUN_0040569c(local_108,cameraname,0xff);
    iVar3 = FUN_007aa198(puVar1,local_108);
    fVar2 = *(float *)(iVar3 + 0x4c);
  }
  return fVar2;
}


// --- CameraInfoReadProperties  @006002dc  body=180  c=0/5 ---
//   callees: FUN_0040569c, FUN_007aa044, FUN_007aa198, GetCameraInfoManager, GetDMScriptRoot


/* DWS-native: function CameraInfoReadProperties(const cameraname: String; var tx, ty, tz, cx, cy,
   cz: Float): Boolean */

bool __stdcall
CameraInfoReadProperties(char *cameraname,float *tx,float ty,float tz,float cx,float cy,float cz)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
  undefined1 local_104 [256];
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetCameraInfoManager(*(undefined **)(puVar1 + 0x4c));
  FUN_0040569c(local_104,cameraname,0xff);
  iVar2 = FUN_007aa044(puVar1,local_104);
  if (-1 < iVar2) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetCameraInfoManager(*(undefined **)(puVar1 + 0x4c));
    FUN_0040569c(local_104,cameraname,0xff);
    iVar3 = FUN_007aa198(puVar1,local_104);
    *tx = *(float *)(iVar3 + 0x18);
    *(undefined4 *)ty = *(undefined4 *)(iVar3 + 0x1c);
    *(undefined4 *)tz = *(undefined4 *)(iVar3 + 0x20);
    *(float *)cx = *(float *)(iVar3 + 0x18) + *(float *)(iVar3 + 0x24);
    *(float *)cy = *(float *)(iVar3 + 0x1c) + *(float *)(iVar3 + 0x28);
    *(float *)cz = *(float *)(iVar3 + 0x20) + *(float *)(iVar3 + 0x2c);
  }
  return -1 < iVar2;
}


// --- CameraInfoSaveFromCurrentView  @005ffee0  body=202  c=0/6 ---
//   callees: FUN_0040569c, FUN_007a95e8, FUN_007aa044, FUN_007aa1b8, GetCameraInfoManager, GetDMScriptRoot


/* DWS-native: procedure CameraInfoSaveFromCurrentView(const cameraname: String) */

void __stdcall CameraInfoSaveFromCurrentView(char *cameraname)

{
  undefined *puVar1;
  int iVar2;
  undefined4 uVar3;
  undefined1 local_104 [256];
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetCameraInfoManager(*(undefined **)(puVar1 + 0x4c));
  FUN_0040569c(local_104,cameraname,0xff);
  iVar2 = FUN_007aa044(puVar1,local_104);
  if (-1 < iVar2) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetCameraInfoManager(*(undefined **)(puVar1 + 0x4c));
    if (*(char *)(*(int *)(puVar1 + 0x11c) + 0x1cb) == '\0') {
      puVar1 = GetDMScriptRoot();
      puVar1 = GetCameraInfoManager(*(undefined **)(puVar1 + 0x4c));
      if (*(char *)(*(int *)(puVar1 + 0x11c) + 0x1c9) == '\0') {
        puVar1 = GetDMScriptRoot();
        puVar1 = GetCameraInfoManager(*(undefined **)(puVar1 + 0x4c));
        if (*(char *)(*(int *)(puVar1 + 0x11c) + 0x1ca) == '\0') {
          puVar1 = GetDMScriptRoot();
          puVar1 = GetCameraInfoManager(*(undefined **)(puVar1 + 0x4c));
          uVar3 = FUN_007aa1b8(puVar1,iVar2);
          puVar1 = GetDMScriptRoot();
          puVar1 = GetCameraInfoManager(*(undefined **)(puVar1 + 0x4c));
          FUN_007a95e8(*(undefined4 *)(puVar1 + 0x11c),uVar3);
        }
      }
    }
  }
  return;
}


// --- CameraInfoSaveWithProperties  @006001e0  body=250  c=0/8 ---
//   callees: FUN_0040569c, FUN_004a2188, FUN_004a2504, FUN_007a95e8, FUN_007aa044, FUN_007aa198, GetCameraInfoManager, GetDMScriptRoot


/* DWS-native: function CameraInfoSaveWithProperties(const cameraname: String; tx: Float; ty: Float;
   tz: Float; cx: Float; cy: Float; cz: Float): Boolean */

bool __stdcall
CameraInfoSaveWithProperties(char *cameraname,float tx,float ty,float tz,float cx,float cy,float cz)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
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
  puVar1 = GetDMScriptRoot();
  puVar1 = GetCameraInfoManager(*(undefined **)(puVar1 + 0x4c));
  FUN_0040569c(local_128,cameraname,0xff);
  iVar2 = FUN_007aa044(puVar1,local_128);
  if (-1 < iVar2) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetCameraInfoManager(*(undefined **)(puVar1 + 0x4c));
    FUN_0040569c(local_128,cameraname,0xff);
    iVar3 = FUN_007aa198(puVar1,local_128);
    puVar1 = GetDMScriptRoot();
    puVar1 = GetCameraInfoManager(*(undefined **)(puVar1 + 0x4c));
    FUN_007a95e8(*(undefined4 *)(puVar1 + 0x11c),iVar3);
    *(undefined4 *)(iVar3 + 0x18) = local_10;
    *(undefined4 *)(iVar3 + 0x1c) = local_c;
    *(undefined4 *)(iVar3 + 0x20) = local_8;
    *(undefined4 *)(iVar3 + 0x24) = local_1c;
    *(undefined4 *)(iVar3 + 0x28) = local_18;
    *(undefined4 *)(iVar3 + 0x2c) = local_14;
  }
  return -1 < iVar2;
}


// --- CameraInfoWriteDepthOfView  @00600970  body=118  c=0/5 ---
//   callees: FUN_0040569c, FUN_007aa044, FUN_007aa198, GetCameraInfoManager, GetDMScriptRoot


/* DWS-native: procedure CameraInfoWriteDepthOfView(const cameraname: String; const d : Float) */

void __stdcall CameraInfoWriteDepthOfView(char *cameraname,float d)

{
  undefined *puVar1;
  int iVar2;
  undefined1 local_104 [256];
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetCameraInfoManager(*(undefined **)(puVar1 + 0x4c));
  FUN_0040569c(local_104,cameraname,0xff);
  iVar2 = FUN_007aa044(puVar1,local_104);
  if (-1 < iVar2) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetCameraInfoManager(*(undefined **)(puVar1 + 0x4c));
    FUN_0040569c(local_104,cameraname,0xff);
    iVar2 = FUN_007aa198(puVar1,local_104);
    *(float *)(iVar2 + 0x4c) = d;
  }
  return;
}


// --- DeleteCameraInfo  @00600508  body=106  c=0/6 ---
//   callees: FUN_00405498, FUN_0040569c, FUN_007aa178, GetCameraInfoManager, GetDMScriptRoot, _System_LStrClr


/* DWS-native: procedure DeleteCameraInfo(const cameraname: String) */

void __stdcall DeleteCameraInfo(char *cameraname)

{
  undefined *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_114;
  undefined1 *puStack_110;
  undefined1 *puStack_10c;
  undefined1 local_108 [256];
  char *local_8;
  
  puStack_10c = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_110 = &LAB_00600572;
  uStack_114 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_114;
  FUN_00405498(&local_8,cameraname);
  puVar1 = GetDMScriptRoot();
  puVar1 = GetCameraInfoManager(*(undefined **)(puVar1 + 0x4c));
  FUN_0040569c(local_108,local_8,0xff);
  FUN_007aa178(puVar1,local_108);
  *in_FS_OFFSET = uStack_114;
  puStack_10c = &LAB_00600579;
  puStack_110 = (undefined1 *)0x600571;
  _System_LStrClr(&local_8);
  return;
}


// --- GetCameraInfoCount  @005ffe7c  body=17  c=0/2 ---
//   callees: GetCameraInfoManager, GetDMScriptRoot


/* DWS-native: function GetCameraInfoCount: Integer */

int __stdcall GetCameraInfoCount(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetCameraInfoManager(*(undefined **)(puVar1 + 0x4c));
  return *(int *)(puVar1 + 8);
}


// --- GetCameraInfoNameByIndex  @005ffe90  body=77  c=0/5 ---
//   callees: FUN_00405664, FUN_007aa1b8, GetCameraInfoManager, GetDMScriptRoot, _System_LStrClr


/* DWS-native: function GetCameraInfoNameByIndex(const index : Integer) : String */

char * __stdcall GetCameraInfoNameByIndex(int index)

{
  undefined *puVar1;
  undefined4 uVar2;
  char *pcVar3;
  int in_stack_00000008;
  
  if (-1 < in_stack_00000008) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetCameraInfoManager(*(undefined **)(puVar1 + 0x4c));
    if (in_stack_00000008 < *(int *)(puVar1 + 8)) {
      puVar1 = GetDMScriptRoot();
      puVar1 = GetCameraInfoManager(*(undefined **)(puVar1 + 0x4c));
      uVar2 = FUN_007aa1b8(puVar1,in_stack_00000008);
      pcVar3 = (char *)FUN_00405664(index,uVar2);
      return pcVar3;
    }
  }
  pcVar3 = _System_LStrClr((char **)index);
  return pcVar3;
}


// --- GetCameraInfoSmoothingChange  @006005f4  body=20  c=0/2 ---
//   callees: GetCameraInfoManager, GetDMScriptRoot


/* DWS-native: function GetCameraInfoSmoothingChange(): Boolean */

bool __stdcall GetCameraInfoSmoothingChange(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetCameraInfoManager(*(undefined **)(puVar1 + 0x4c));
  return (bool)puVar1[0x110];
}


// --- GetCameraInfoSmoothingTime  @006005d8  body=28  c=0/2 ---
//   callees: GetCameraInfoManager, GetDMScriptRoot


/* DWS-native: function GetCameraInfoSmoothingTime(): Float */

float __stdcall GetCameraInfoSmoothingTime(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetCameraInfoManager(*(undefined **)(puVar1 + 0x4c));
  return *(float *)(puVar1 + 0x114);
}


// --- SetCameraInfoSmoothingChange  @006005b8  body=29  c=0/2 ---
//   callees: GetCameraInfoManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraInfoSmoothingChange(change: Boolean) */

void __stdcall SetCameraInfoSmoothingChange(bool change)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetCameraInfoManager(*(undefined **)(puVar1 + 0x4c));
  puVar1[0x110] = change;
  return;
}


// --- SetCameraInfoSmoothingTime  @00600580  body=51  c=0/2 ---
//   callees: GetCameraInfoManager, GetDMScriptRoot


/* DWS-native: procedure SetCameraInfoSmoothingTime(time: Float) */

void __stdcall SetCameraInfoSmoothingTime(float time)

{
  undefined *puVar1;
  
  if (0.0 < time) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetCameraInfoManager(*(undefined **)(puVar1 + 0x4c));
    *(float *)(puVar1 + 0x114) = time;
  }
  return;
}


