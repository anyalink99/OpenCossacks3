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
//   callees: GetDMScriptRoot, _TCadencer_Progress


/* DWS-native: procedure CadencerProgress */

void __stdcall CadencerProgress(void)

{
  DMScriptRoot *pDVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006b3c01;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    _TCadencer_Progress(pDVar1->submanager->cadencer);
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// --- CadencerProgressDeltaTime  @006b3b18  body=62  c=0/2 ---
//   callees: FUN_0050ae4c, GetDMScriptRoot


/* DWS-native: procedure CadencerProgressDeltaTime */

void __stdcall CadencerProgressDeltaTime(void)

{
  DMScriptRoot *pDVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006b3b51;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    FUN_0050ae4c(pDVar1->submanager->cadencer);
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// --- CadencerReset  @006b3b70  body=62  c=0/2 ---
//   callees: FUN_0050b6f8, GetDMScriptRoot


/* DWS-native: procedure CadencerReset */

void __stdcall CadencerReset(void)

{
  DMScriptRoot *pDVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006b3ba9;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    FUN_0050b6f8(pDVar1->submanager->cadencer);
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// --- CadencerRestart  @006b3d08  body=28  c=0/2 ---
//   callees: FUN_0050b72c, GetDMScriptRoot


/* DWS-native: procedure CadencerRestart */

void __stdcall CadencerRestart(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    FUN_0050b72c(pDVar1->submanager->cadencer);
  }
  return;
}


// --- GetCadencerMode  @006b3cbc  body=33  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetCadencerMode: Integer */

int __stdcall GetCadencerMode(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    return (uint)pDVar1->submanager->cadencer->mode_byte;
  }
  return 1;
}


// --- GetCadencerSleepLength  @006b3c20  body=30  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetCadencerSleepLength: Integer */

int __stdcall GetCadencerSleepLength(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    return pDVar1->submanager->cadencer->sleep_length_ms;
  }
  return -1;
}


// --- GetCadencerTimeMultiplier  @006b3c64  body=44  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetCadencerTimeMultiplier: Float */

float __stdcall GetCadencerTimeMultiplier(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    pDVar1 = (DMScriptRoot *)pDVar1->submanager->cadencer;
  }
  return (float)pDVar1;
}


// --- SetCadencerMode  @006b3ce0  body=37  c=0/2 ---
//   callees: FUN_0050ae20, GetDMScriptRoot


/* DWS-native: procedure SetCadencerMode(v: Integer) */

void __stdcall SetCadencerMode(int v)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    FUN_0050ae20(pDVar1->submanager->cadencer,(undefined1)v);
  }
  return;
}


// --- SetCadencerSleepLength  @006b3c40  body=35  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure SetCadencerSleepLength(v: Integer) */

void __stdcall SetCadencerSleepLength(int v)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    pDVar1->submanager->cadencer->sleep_length_ms = v;
  }
  return;
}


// --- SetCadencerTimeMultiplier  @006b3c90  body=44  c=0/2 ---
//   callees: FUN_0050ad44, GetDMScriptRoot


/* DWS-native: procedure SetCadencerTimeMultiplier(v: Float) */

void __stdcall SetCadencerTimeMultiplier(float v)

{
  DMScriptRoot *pDVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  double dVar2;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    dVar2 = (double)v;
    pDVar1 = GetDMScriptRoot();
    FUN_0050ad44(pDVar1->submanager->cadencer,extraout_EDX,extraout_ECX,dVar2);
  }
  return;
}


