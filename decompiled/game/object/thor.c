// =============================================================== //
// Bucket: game/object/thor
// Functions: 14
// =============================================================== //
//
// Table of contents:
//   GameObjectThorFXCore                                         @ 0065696c  body=90, c=0/4
//   GameObjectThorFXCoreBlendingMode                             @ 00656b98  body=113, c=0/5
//   GameObjectThorFXCoreColor                                    @ 006568d8  body=147, c=0/5
//   GameObjectThorFXGlow                                         @ 006569c8  body=90, c=0/4
//   GameObjectThorFXGlowBlendingMode                             @ 00656c0c  body=113, c=0/5
//   GameObjectThorFXGlowSizeByHandle                             @ 006566f8  body=90, c=0/4
//   GameObjectThorFXInnerColor                                   @ 006567b0  body=147, c=0/5
//   GameObjectThorFXOnCalcPointState                             @ 00656b38  body=95, c=0/5
//   GameObjectThorFXOuterColor                                   @ 00656844  body=147, c=0/5
//   GameObjectThorFXTargetByHandle                               @ 00656674  body=131, c=0/5
//   GameObjectThorFXVibrate                                      @ 00656754  body=90, c=0/4
//   GameObjectThorFXWildness                                     @ 00656a24  body=90, c=0/4
//   GameObjectThorFXZTest                                        @ 00656adc  body=90, c=0/4
//   GameObjectThorFXZWrite                                       @ 00656a80  body=90, c=0/4
//
// =============================================================== //

// --- GameObjectThorFXCore  @0065696c  body=90  c=0/4 ---
//   callees: FUN_007609a4, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: function GameObjectThorFXCore(const gohnd: Integer; const managername, key: String;
   const core: Boolean): Integer */

int __stdcall GameObjectThorFXCore(int gohnd,char *managername,char *key,bool core)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  iVar4 = 0;
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateGameObjectHandle(uVar2,gohnd);
  if (iVar3 != 0) {
    iVar4 = GetDMScriptRoot();
    iVar4 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x50) + 0x88),iVar3,
                         managername,key);
    cVar1 = _System_IsClass(iVar4,&PTR_FUN_0087df88);
    if (cVar1 != '\0') {
      *(bool *)(iVar4 + 0x3c) = core;
    }
  }
  return iVar4;
}


// --- GameObjectThorFXCoreBlendingMode  @00656b98  body=113  c=0/5 ---
//   callees: FUN_007609a4, FUN_00895358, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: function GameObjectThorFXCoreBlendingMode(const gohnd: Integer; const managername,
   key: String; const coreblendingmode: String): Integer */

int __stdcall
GameObjectThorFXCoreBlendingMode(int gohnd,char *managername,char *key,char *coreblendingmode)

{
  char cVar1;
  undefined1 uVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  
  iVar5 = 0;
  uVar3 = GetDMScriptRoot();
  iVar4 = ValidateGameObjectHandle(uVar3,gohnd);
  if (iVar4 != 0) {
    iVar5 = GetDMScriptRoot();
    iVar5 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar5 + 0x4c) + 0x50) + 0x88),iVar4,
                         managername,key);
    cVar1 = _System_IsClass(iVar5,&PTR_FUN_0087df88);
    if (cVar1 != '\0') {
      uVar2 = FUN_00895358(PTR_PTR_008fc658,5,coreblendingmode,*(undefined1 *)(iVar5 + 0x48));
      *(undefined1 *)(iVar5 + 0x48) = uVar2;
    }
  }
  return iVar5;
}


// --- GameObjectThorFXCoreColor  @006568d8  body=147  c=0/5 ---
//   callees: FUN_004e9a9c, FUN_007609a4, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: function GameObjectThorFXCoreColor(const gohnd: Integer; const managername, key:
   String; const r, g, b, a: Float): Integer */

int __stdcall
GameObjectThorFXCoreColor(int gohnd,char *managername,char *key,float r,float g,float b,float a)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  iVar4 = 0;
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateGameObjectHandle(uVar2,gohnd);
  if (iVar3 != 0) {
    iVar4 = GetDMScriptRoot();
    iVar4 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x50) + 0x88),iVar3,
                         managername,key);
    cVar1 = _System_IsClass(iVar4,&PTR_FUN_0087df88);
    if (cVar1 != '\0') {
      FUN_004e9a9c(*(undefined4 *)(iVar4 + 0x38),0);
      FUN_004e9a9c(*(undefined4 *)(iVar4 + 0x38),1);
      FUN_004e9a9c(*(undefined4 *)(iVar4 + 0x38),2);
      FUN_004e9a9c(*(undefined4 *)(iVar4 + 0x38),3);
    }
  }
  return iVar4;
}


// --- GameObjectThorFXGlow  @006569c8  body=90  c=0/4 ---
//   callees: FUN_007609a4, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: function GameObjectThorFXGlow(const gohnd: Integer; const managername, key: String;
   const glow: Boolean): Integer */

int __stdcall GameObjectThorFXGlow(int gohnd,char *managername,char *key,bool glow)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  iVar4 = 0;
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateGameObjectHandle(uVar2,gohnd);
  if (iVar3 != 0) {
    iVar4 = GetDMScriptRoot();
    iVar4 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x50) + 0x88),iVar3,
                         managername,key);
    cVar1 = _System_IsClass(iVar4,&PTR_FUN_0087df88);
    if (cVar1 != '\0') {
      *(bool *)(iVar4 + 0x3d) = glow;
    }
  }
  return iVar4;
}


// --- GameObjectThorFXGlowBlendingMode  @00656c0c  body=113  c=0/5 ---
//   callees: FUN_007609a4, FUN_00895358, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: function GameObjectThorFXGlowBlendingMode(const gohnd: Integer; const managername,
   key: String; const glowblendingmode: String): Integer */

int __stdcall
GameObjectThorFXGlowBlendingMode(int gohnd,char *managername,char *key,char *glowblendingmode)

{
  char cVar1;
  undefined1 uVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  
  iVar5 = 0;
  uVar3 = GetDMScriptRoot();
  iVar4 = ValidateGameObjectHandle(uVar3,gohnd);
  if (iVar4 != 0) {
    iVar5 = GetDMScriptRoot();
    iVar5 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar5 + 0x4c) + 0x50) + 0x88),iVar4,
                         managername,key);
    cVar1 = _System_IsClass(iVar5,&PTR_FUN_0087df88);
    if (cVar1 != '\0') {
      uVar2 = FUN_00895358(PTR_PTR_008fc658,5,glowblendingmode,*(undefined1 *)(iVar5 + 0x49));
      *(undefined1 *)(iVar5 + 0x49) = uVar2;
    }
  }
  return iVar5;
}


// --- GameObjectThorFXGlowSizeByHandle  @006566f8  body=90  c=0/4 ---
//   callees: FUN_007609a4, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: function GameObjectThorFXGlowSizeByHandle(const gohnd: Integer; const managername,
   key: String; const glowsize: Float): Integer */

int __stdcall GameObjectThorFXGlowSizeByHandle(int gohnd,char *managername,char *key,float glowsize)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  iVar4 = 0;
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateGameObjectHandle(uVar2,gohnd);
  if (iVar3 != 0) {
    iVar4 = GetDMScriptRoot();
    iVar4 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x50) + 0x88),iVar3,
                         managername,key);
    cVar1 = _System_IsClass(iVar4,&PTR_FUN_0087df88);
    if (cVar1 != '\0') {
      *(float *)(iVar4 + 0x20) = glowsize;
    }
  }
  return iVar4;
}


// --- GameObjectThorFXInnerColor  @006567b0  body=147  c=0/5 ---
//   callees: FUN_004e9a9c, FUN_007609a4, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: function GameObjectThorFXInnerColor(const gohnd: Integer; const managername, key:
   String; const r, g, b, a: Float): Integer */

int __stdcall
GameObjectThorFXInnerColor(int gohnd,char *managername,char *key,float r,float g,float b,float a)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  iVar4 = 0;
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateGameObjectHandle(uVar2,gohnd);
  if (iVar3 != 0) {
    iVar4 = GetDMScriptRoot();
    iVar4 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x50) + 0x88),iVar3,
                         managername,key);
    cVar1 = _System_IsClass(iVar4,&PTR_FUN_0087df88);
    if (cVar1 != '\0') {
      FUN_004e9a9c(*(undefined4 *)(iVar4 + 0x30),0);
      FUN_004e9a9c(*(undefined4 *)(iVar4 + 0x30),1);
      FUN_004e9a9c(*(undefined4 *)(iVar4 + 0x30),2);
      FUN_004e9a9c(*(undefined4 *)(iVar4 + 0x30),3);
    }
  }
  return iVar4;
}


// --- GameObjectThorFXOnCalcPointState  @00656b38  body=95  c=0/5 ---
//   callees: FUN_007609a4, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass, _System_LStrAsg


/* DWS-native: function GameObjectThorFXOnCalcPointState(const gohnd: Integer; const managername,
   key: String; const oncalcpointstate: String): Integer */

int __stdcall
GameObjectThorFXOnCalcPointState(int gohnd,char *managername,char *key,char *oncalcpointstate)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  iVar4 = 0;
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateGameObjectHandle(uVar2,gohnd);
  if (iVar3 != 0) {
    iVar4 = GetDMScriptRoot();
    iVar4 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x50) + 0x88),iVar3,
                         managername,key);
    cVar1 = _System_IsClass(iVar4,&PTR_FUN_0087df88);
    if (cVar1 != '\0') {
      _System_LStrAsg(iVar4 + 0x4c,oncalcpointstate);
    }
  }
  return iVar4;
}


// --- GameObjectThorFXOuterColor  @00656844  body=147  c=0/5 ---
//   callees: FUN_004e9a9c, FUN_007609a4, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: function GameObjectThorFXOuterColor(const gohnd: Integer; const managername, key:
   String; const r, g, b, a: Float): Integer */

int __stdcall
GameObjectThorFXOuterColor(int gohnd,char *managername,char *key,float r,float g,float b,float a)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  iVar4 = 0;
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateGameObjectHandle(uVar2,gohnd);
  if (iVar3 != 0) {
    iVar4 = GetDMScriptRoot();
    iVar4 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x50) + 0x88),iVar3,
                         managername,key);
    cVar1 = _System_IsClass(iVar4,&PTR_FUN_0087df88);
    if (cVar1 != '\0') {
      FUN_004e9a9c(*(undefined4 *)(iVar4 + 0x34),0);
      FUN_004e9a9c(*(undefined4 *)(iVar4 + 0x34),1);
      FUN_004e9a9c(*(undefined4 *)(iVar4 + 0x34),2);
      FUN_004e9a9c(*(undefined4 *)(iVar4 + 0x34),3);
    }
  }
  return iVar4;
}


// --- GameObjectThorFXTargetByHandle  @00656674  body=131  c=0/5 ---
//   callees: FUN_007609a4, FUN_00890d34, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: function GameObjectThorFXTargetByHandle(const gohnd: Integer; const managername, key:
   String; const x, y, z: Float): Integer */

int __stdcall
GameObjectThorFXTargetByHandle(int gohnd,char *managername,char *key,float x,float y,float z)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  iVar4 = 0;
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateGameObjectHandle(uVar2,gohnd);
  if (iVar3 != 0) {
    iVar4 = GetDMScriptRoot();
    iVar4 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x50) + 0x88),iVar3,
                         managername,key);
    cVar1 = _System_IsClass(iVar4,&PTR_FUN_0087df88);
    if (cVar1 != '\0') {
      FUN_00890d34(*(undefined4 *)(iVar4 + 0x14),0);
      FUN_00890d34(*(undefined4 *)(iVar4 + 0x14),1);
      FUN_00890d34(*(undefined4 *)(iVar4 + 0x14),2);
    }
  }
  return iVar4;
}


// --- GameObjectThorFXVibrate  @00656754  body=90  c=0/4 ---
//   callees: FUN_007609a4, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: function GameObjectThorFXVibrate(const gohnd: Integer; const managername, key:
   String; const vibrate: Float): Integer */

int __stdcall GameObjectThorFXVibrate(int gohnd,char *managername,char *key,float vibrate)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  iVar4 = 0;
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateGameObjectHandle(uVar2,gohnd);
  if (iVar3 != 0) {
    iVar4 = GetDMScriptRoot();
    iVar4 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x50) + 0x88),iVar3,
                         managername,key);
    cVar1 = _System_IsClass(iVar4,&PTR_FUN_0087df88);
    if (cVar1 != '\0') {
      *(float *)(iVar4 + 0x28) = vibrate;
    }
  }
  return iVar4;
}


// --- GameObjectThorFXWildness  @00656a24  body=90  c=0/4 ---
//   callees: FUN_007609a4, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: function GameObjectThorFXWildness(const gohnd: Integer; const managername, key:
   String; const wildness: Float): Integer */

int __stdcall GameObjectThorFXWildness(int gohnd,char *managername,char *key,float wildness)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  iVar4 = 0;
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateGameObjectHandle(uVar2,gohnd);
  if (iVar3 != 0) {
    iVar4 = GetDMScriptRoot();
    iVar4 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x50) + 0x88),iVar3,
                         managername,key);
    cVar1 = _System_IsClass(iVar4,&PTR_FUN_0087df88);
    if (cVar1 != '\0') {
      *(float *)(iVar4 + 0x2c) = wildness;
    }
  }
  return iVar4;
}


// --- GameObjectThorFXZTest  @00656adc  body=90  c=0/4 ---
//   callees: FUN_007609a4, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: function GameObjectThorFXZTest(const gohnd: Integer; const managername, key: String;
   const ztest: Boolean): Integer */

int __stdcall GameObjectThorFXZTest(int gohnd,char *managername,char *key,bool ztest)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  iVar4 = 0;
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateGameObjectHandle(uVar2,gohnd);
  if (iVar3 != 0) {
    iVar4 = GetDMScriptRoot();
    iVar4 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x50) + 0x88),iVar3,
                         managername,key);
    cVar1 = _System_IsClass(iVar4,&PTR_FUN_0087df88);
    if (cVar1 != '\0') {
      *(bool *)(iVar4 + 0x3f) = ztest;
    }
  }
  return iVar4;
}


// --- GameObjectThorFXZWrite  @00656a80  body=90  c=0/4 ---
//   callees: FUN_007609a4, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: function GameObjectThorFXZWrite(const gohnd: Integer; const managername, key: String;
   const zwrite: Boolean): Integer */

int __stdcall GameObjectThorFXZWrite(int gohnd,char *managername,char *key,bool zwrite)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  iVar4 = 0;
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateGameObjectHandle(uVar2,gohnd);
  if (iVar3 != 0) {
    iVar4 = GetDMScriptRoot();
    iVar4 = FUN_007609a4(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x4c) + 0x50) + 0x88),iVar3,
                         managername,key);
    cVar1 = _System_IsClass(iVar4,&PTR_FUN_0087df88);
    if (cVar1 != '\0') {
      *(bool *)(iVar4 + 0x3e) = zwrite;
    }
  }
  return iVar4;
}


