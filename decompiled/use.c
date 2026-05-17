// =============================================================== //
// Bucket: use
// Functions: 12
// =============================================================== //
//
// Table of contents:
//   GetUseMultithreadedMode                                      @ 006b88f0  body=15, callers=0
//   GetUseProgressControlThread                                  @ 006b88c8  body=15, callers=0
//   GetUseProgressPlayersThread                                  @ 006b88a0  body=15, callers=0
//   GetUseSoundManagerListenerAsCamera                           @ 006bbd3c  body=42, callers=0
//   GetUseSoundManagerListenerAsObject                           @ 006bbdc4  body=46, callers=0
//   GetUseZLib                                                   @ 006b6410  body=15, callers=0
//   SetUseMultithreadedMode                                      @ 006b88d8  body=23, callers=0
//   SetUseProgressControlThread                                  @ 006b88b0  body=23, callers=0
//   SetUseProgressPlayersThread                                  @ 006b8888  body=23, callers=0
//   SetUseSoundManagerListenerAsCamera                           @ 006bbd68  body=89, callers=0
//   SetUseSoundManagerListenerAsObject                           @ 006bbdf4  body=89, callers=0
//   SetUseZLib                                                   @ 006b6420  body=24, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006b88f0
// name:      GetUseMultithreadedMode
// signature: DWS-native: function GetUseMultithreadedMode: boolean
// body_size: 15
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetUseMultithreadedMode: boolean */

bool __stdcall GetUseMultithreadedMode(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(iVar1 + 0x4c) + 0x1d1);
}


// ====================================================================== //
// addr:      006b88c8
// name:      GetUseProgressControlThread
// signature: DWS-native: function GetUseProgressControlThread: boolean
// body_size: 15
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetUseProgressControlThread: boolean */

bool __stdcall GetUseProgressControlThread(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(iVar1 + 0x4c) + 0x1d3);
}


// ====================================================================== //
// addr:      006b88a0
// name:      GetUseProgressPlayersThread
// signature: DWS-native: function GetUseProgressPlayersThread: boolean
// body_size: 15
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetUseProgressPlayersThread: boolean */

bool __stdcall GetUseProgressPlayersThread(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(iVar1 + 0x4c) + 0x1d2);
}


// ====================================================================== //
// addr:      006bbd3c
// name:      GetUseSoundManagerListenerAsCamera
// signature: DWS-native: function GetUseSoundManagerListenerAsCamera : Boolean
// body_size: 42
// callers (0): (none)
// callees (3): FUN_00710280, FUN_00835268, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetUseSoundManagerListenerAsCamera : Boolean */

bool __stdcall GetUseSoundManagerListenerAsCamera(void)

{
  int iVar1;
  int iVar2;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00835268(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x88));
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_00710280(*(undefined4 *)(iVar2 + 0x4c));
  return iVar1 == iVar2;
}


// ====================================================================== //
// addr:      006bbdc4
// name:      GetUseSoundManagerListenerAsObject
// signature: DWS-native: function GetUseSoundManagerListenerAsObject : Boolean
// body_size: 46
// callers (0): (none)
// callees (3): FUN_007101f0, FUN_00835268, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetUseSoundManagerListenerAsObject : Boolean */

bool __stdcall GetUseSoundManagerListenerAsObject(void)

{
  int iVar1;
  int iVar2;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00835268(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x88));
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_007101f0(*(undefined4 *)(iVar2 + 0x4c));
  return iVar1 == *(int *)(iVar2 + 0xc0);
}


// ====================================================================== //
// addr:      006b6410
// name:      GetUseZLib
// signature: DWS-native: function GetUseZLib: Boolean
// body_size: 15
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetUseZLib: Boolean */

bool __stdcall GetUseZLib(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(iVar1 + 0x4c) + 0x1b8);
}


// ====================================================================== //
// addr:      006b88d8
// name:      SetUseMultithreadedMode
// signature: DWS-native: procedure SetUseMultithreadedMode(const val: boolean)
// body_size: 23
// callers (0): (none)
// callees (2): FUN_00717ab0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetUseMultithreadedMode(const val: boolean) */

void __stdcall SetUseMultithreadedMode(bool val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00717ab0(*(undefined4 *)(iVar1 + 0x4c),val);
  return;
}


// ====================================================================== //
// addr:      006b88b0
// name:      SetUseProgressControlThread
// signature: DWS-native: procedure SetUseProgressControlThread(const val: boolean)
// body_size: 23
// callers (0): (none)
// callees (2): FUN_00717ae8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetUseProgressControlThread(const val: boolean) */

void __stdcall SetUseProgressControlThread(bool val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00717ae8(*(undefined4 *)(iVar1 + 0x4c),val);
  return;
}


// ====================================================================== //
// addr:      006b8888
// name:      SetUseProgressPlayersThread
// signature: DWS-native: procedure SetUseProgressPlayersThread(const val: boolean)
// body_size: 23
// callers (0): (none)
// callees (2): FUN_00717abc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetUseProgressPlayersThread(const val: boolean) */

void __stdcall SetUseProgressPlayersThread(bool val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00717abc(*(undefined4 *)(iVar1 + 0x4c),val);
  return;
}


// ====================================================================== //
// addr:      006bbd68
// name:      SetUseSoundManagerListenerAsCamera
// signature: DWS-native: procedure SetUseSoundManagerListenerAsCamera(const val : Boolean)
// body_size: 89
// callers (0): (none)
// callees (4): FUN_007101f0, FUN_00710280, FUN_0083524c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetUseSoundManagerListenerAsCamera(const val : Boolean) */

void __stdcall SetUseSoundManagerListenerAsCamera(bool val)

{
  int iVar1;
  undefined4 uVar2;
  
  if (val) {
    iVar1 = GetDMScriptRoot();
    uVar2 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
    iVar1 = GetDMScriptRoot();
    FUN_0083524c(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x88),uVar2);
  }
  else {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
    uVar2 = *(undefined4 *)(iVar1 + 0xc0);
    iVar1 = GetDMScriptRoot();
    FUN_0083524c(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x88),uVar2);
  }
  return;
}


// ====================================================================== //
// addr:      006bbdf4
// name:      SetUseSoundManagerListenerAsObject
// signature: DWS-native: procedure SetUseSoundManagerListenerAsObject(const val : Boolean)
// body_size: 89
// callers (0): (none)
// callees (4): FUN_007101f0, FUN_00710280, FUN_0083524c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetUseSoundManagerListenerAsObject(const val : Boolean) */

void __stdcall SetUseSoundManagerListenerAsObject(bool val)

{
  int iVar1;
  undefined4 uVar2;
  
  if (val) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
    uVar2 = *(undefined4 *)(iVar1 + 0xc0);
    iVar1 = GetDMScriptRoot();
    FUN_0083524c(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x88),uVar2);
  }
  else {
    iVar1 = GetDMScriptRoot();
    uVar2 = FUN_00710280(*(undefined4 *)(iVar1 + 0x4c));
    iVar1 = GetDMScriptRoot();
    FUN_0083524c(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x88),uVar2);
  }
  return;
}


// ====================================================================== //
// addr:      006b6420
// name:      SetUseZLib
// signature: DWS-native: procedure SetUseZLib(val: Boolean)
// body_size: 24
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetUseZLib(val: Boolean) */

void __stdcall SetUseZLib(bool val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)(iVar1 + 0x4c) + 0x1b8) = val;
  return;
}


