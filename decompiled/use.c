// =============================================================== //
// Bucket: use
// Functions: 12
// =============================================================== //
//
// Table of contents:
//   GetUseMultithreadedMode                                      @ 006b88f0  body=15, c=0/1
//   GetUseProgressControlThread                                  @ 006b88c8  body=15, c=0/1
//   GetUseProgressPlayersThread                                  @ 006b88a0  body=15, c=0/1
//   GetUseSoundManagerListenerAsCamera                           @ 006bbd3c  body=42, c=0/3
//   GetUseSoundManagerListenerAsObject                           @ 006bbdc4  body=46, c=0/3
//   GetUseZLib                                                   @ 006b6410  body=15, c=0/1
//   SetUseMultithreadedMode                                      @ 006b88d8  body=23, c=0/2
//   SetUseProgressControlThread                                  @ 006b88b0  body=23, c=0/2
//   SetUseProgressPlayersThread                                  @ 006b8888  body=23, c=0/2
//   SetUseSoundManagerListenerAsCamera                           @ 006bbd68  body=89, c=0/4
//   SetUseSoundManagerListenerAsObject                           @ 006bbdf4  body=89, c=0/4
//   SetUseZLib                                                   @ 006b6420  body=24, c=0/1
//
// =============================================================== //

// --- GetUseMultithreadedMode  @006b88f0  body=15  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetUseMultithreadedMode: boolean */

bool __stdcall GetUseMultithreadedMode(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(puVar1 + 0x4c) + 0x1d1);
}


// --- GetUseProgressControlThread  @006b88c8  body=15  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetUseProgressControlThread: boolean */

bool __stdcall GetUseProgressControlThread(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(puVar1 + 0x4c) + 0x1d3);
}


// --- GetUseProgressPlayersThread  @006b88a0  body=15  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetUseProgressPlayersThread: boolean */

bool __stdcall GetUseProgressPlayersThread(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(puVar1 + 0x4c) + 0x1d2);
}


// --- GetUseSoundManagerListenerAsCamera  @006bbd3c  body=42  c=0/3 ---
//   callees: FUN_00835268, GetCameraManager, GetDMScriptRoot


/* DWS-native: function GetUseSoundManagerListenerAsCamera : Boolean */

bool __stdcall GetUseSoundManagerListenerAsCamera(void)

{
  undefined *puVar1;
  undefined *puVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = (undefined *)FUN_00835268(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x88));
  puVar2 = GetDMScriptRoot();
  puVar2 = GetCameraManager(*(undefined **)(puVar2 + 0x4c));
  return puVar1 == puVar2;
}


// --- GetUseSoundManagerListenerAsObject  @006bbdc4  body=46  c=0/3 ---
//   callees: FUN_007101f0, FUN_00835268, GetDMScriptRoot


/* DWS-native: function GetUseSoundManagerListenerAsObject : Boolean */

bool __stdcall GetUseSoundManagerListenerAsObject(void)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_00835268(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x88));
  puVar1 = GetDMScriptRoot();
  iVar3 = FUN_007101f0(*(undefined4 *)(puVar1 + 0x4c));
  return iVar2 == *(int *)(iVar3 + 0xc0);
}


// --- GetUseZLib  @006b6410  body=15  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetUseZLib: Boolean */

bool __stdcall GetUseZLib(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(puVar1 + 0x4c) + 0x1b8);
}


// --- SetUseMultithreadedMode  @006b88d8  body=23  c=0/2 ---
//   callees: FUN_00717ab0, GetDMScriptRoot


/* DWS-native: procedure SetUseMultithreadedMode(const val: boolean) */

void __stdcall SetUseMultithreadedMode(bool val)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  FUN_00717ab0(*(undefined4 *)(puVar1 + 0x4c),val);
  return;
}


// --- SetUseProgressControlThread  @006b88b0  body=23  c=0/2 ---
//   callees: FUN_00717ae8, GetDMScriptRoot


/* DWS-native: procedure SetUseProgressControlThread(const val: boolean) */

void __stdcall SetUseProgressControlThread(bool val)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  FUN_00717ae8(*(undefined4 *)(puVar1 + 0x4c),val);
  return;
}


// --- SetUseProgressPlayersThread  @006b8888  body=23  c=0/2 ---
//   callees: FUN_00717abc, GetDMScriptRoot


/* DWS-native: procedure SetUseProgressPlayersThread(const val: boolean) */

void __stdcall SetUseProgressPlayersThread(bool val)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  FUN_00717abc(*(undefined4 *)(puVar1 + 0x4c),val);
  return;
}


// --- SetUseSoundManagerListenerAsCamera  @006bbd68  body=89  c=0/4 ---
//   callees: FUN_007101f0, FUN_0083524c, GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetUseSoundManagerListenerAsCamera(const val : Boolean) */

void __stdcall SetUseSoundManagerListenerAsCamera(bool val)

{
  undefined4 uVar1;
  undefined *puVar2;
  undefined *puVar3;
  int iVar4;
  
  if (val) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCameraManager(*(undefined **)(puVar2 + 0x4c));
    puVar3 = GetDMScriptRoot();
    FUN_0083524c(*(undefined4 *)(*(int *)(puVar3 + 0x4c) + 0x88),puVar2);
  }
  else {
    puVar2 = GetDMScriptRoot();
    iVar4 = FUN_007101f0(*(undefined4 *)(puVar2 + 0x4c));
    uVar1 = *(undefined4 *)(iVar4 + 0xc0);
    puVar2 = GetDMScriptRoot();
    FUN_0083524c(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x88),uVar1);
  }
  return;
}


// --- SetUseSoundManagerListenerAsObject  @006bbdf4  body=89  c=0/4 ---
//   callees: FUN_007101f0, FUN_0083524c, GetCameraManager, GetDMScriptRoot


/* DWS-native: procedure SetUseSoundManagerListenerAsObject(const val : Boolean) */

void __stdcall SetUseSoundManagerListenerAsObject(bool val)

{
  undefined4 uVar1;
  undefined *puVar2;
  int iVar3;
  undefined *puVar4;
  
  if (val) {
    puVar2 = GetDMScriptRoot();
    iVar3 = FUN_007101f0(*(undefined4 *)(puVar2 + 0x4c));
    uVar1 = *(undefined4 *)(iVar3 + 0xc0);
    puVar2 = GetDMScriptRoot();
    FUN_0083524c(*(undefined4 *)(*(int *)(puVar2 + 0x4c) + 0x88),uVar1);
  }
  else {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCameraManager(*(undefined **)(puVar2 + 0x4c));
    puVar4 = GetDMScriptRoot();
    FUN_0083524c(*(undefined4 *)(*(int *)(puVar4 + 0x4c) + 0x88),puVar2);
  }
  return;
}


// --- SetUseZLib  @006b6420  body=24  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure SetUseZLib(val: Boolean) */

void __stdcall SetUseZLib(bool val)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)(puVar1 + 0x4c) + 0x1b8) = val;
  return;
}


