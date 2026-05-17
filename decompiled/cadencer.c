// =============================================================== //
// Bucket: cadencer
// Functions: 10
// =============================================================== //
//
// Table of contents:
//   CadencerProgress                                             @ 006b3bc8  body=62, c=0/2
//   CadencerProgressDeltaTime                                    @ 006b3b18  body=62, c=0/2
//   CadencerReset                                                @ 006b3b70  body=62, c=0/2
//   CadencerRestart                                              @ 006b3d08  body=28, c=0/2
//   GetCadencerMode                                              @ 006b3cbc  body=33, c=0/1
//   GetCadencerSleepLength                                       @ 006b3c20  body=30, c=0/1
//   GetCadencerTimeMultiplier                                    @ 006b3c64  body=44, c=0/1
//   SetCadencerMode                                              @ 006b3ce0  body=37, c=0/2
//   SetCadencerSleepLength                                       @ 006b3c40  body=35, c=0/1
//   SetCadencerTimeMultiplier                                    @ 006b3c90  body=44, c=0/2
//
// =============================================================== //

// --- CadencerProgress  @006b3bc8  body=62  c=0/2 ---
//   callees: FUN_0050b090, GetDMScriptRoot


/* DWS-native: procedure CadencerProgress */

void __stdcall CadencerProgress(void)

{
  int iVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006b3c01;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    FUN_0050b090(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x70));
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// --- CadencerProgressDeltaTime  @006b3b18  body=62  c=0/2 ---
//   callees: FUN_0050ae4c, GetDMScriptRoot


/* DWS-native: procedure CadencerProgressDeltaTime */

void __stdcall CadencerProgressDeltaTime(void)

{
  int iVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006b3b51;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    FUN_0050ae4c(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x70));
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// --- CadencerReset  @006b3b70  body=62  c=0/2 ---
//   callees: FUN_0050b6f8, GetDMScriptRoot


/* DWS-native: procedure CadencerReset */

void __stdcall CadencerReset(void)

{
  int iVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006b3ba9;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    FUN_0050b6f8(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x70));
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// --- CadencerRestart  @006b3d08  body=28  c=0/2 ---
//   callees: FUN_0050b72c, GetDMScriptRoot


/* DWS-native: procedure CadencerRestart */

void __stdcall CadencerRestart(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    FUN_0050b72c(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x70));
  }
  return;
}


// --- GetCadencerMode  @006b3cbc  body=33  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetCadencerMode: Integer */

int __stdcall GetCadencerMode(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    return (uint)*(byte *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x70) + 0x48);
  }
  return 1;
}


// --- GetCadencerSleepLength  @006b3c20  body=30  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetCadencerSleepLength: Integer */

int __stdcall GetCadencerSleepLength(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    return *(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x70) + 0x44);
  }
  return -1;
}


// --- GetCadencerTimeMultiplier  @006b3c64  body=44  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetCadencerTimeMultiplier: Float */

float __stdcall GetCadencerTimeMultiplier(void)

{
  float fVar1;
  int iVar2;
  
  fVar1 = (float)GetDMScriptRoot();
  if (*(int *)((int)fVar1 + 0x4c) != 0) {
    iVar2 = GetDMScriptRoot();
    fVar1 = *(float *)(*(int *)(iVar2 + 0x4c) + 0x70);
  }
  return fVar1;
}


// --- SetCadencerMode  @006b3ce0  body=37  c=0/2 ---
//   callees: FUN_0050ae20, GetDMScriptRoot


/* DWS-native: procedure SetCadencerMode(v: Integer) */

void __stdcall SetCadencerMode(int v)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    FUN_0050ae20(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x70),(undefined1)v);
  }
  return;
}


// --- SetCadencerSleepLength  @006b3c40  body=35  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure SetCadencerSleepLength(v: Integer) */

void __stdcall SetCadencerSleepLength(int v)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    *(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x70) + 0x44) = v;
  }
  return;
}


// --- SetCadencerTimeMultiplier  @006b3c90  body=44  c=0/2 ---
//   callees: FUN_0050ad44, GetDMScriptRoot


/* DWS-native: procedure SetCadencerTimeMultiplier(v: Float) */

void __stdcall SetCadencerTimeMultiplier(float v)

{
  int iVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  double dVar2;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    dVar2 = (double)v;
    iVar1 = GetDMScriptRoot();
    FUN_0050ad44(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x70),extraout_EDX,extraout_ECX,dVar2);
  }
  return;
}


