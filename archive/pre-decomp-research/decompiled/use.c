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
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  return (bool)pDVar1->submanager->field_0x1d1;
}


// --- GetUseProgressControlThread  @006b88c8  body=15  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetUseProgressControlThread: boolean */

bool __stdcall GetUseProgressControlThread(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  return (bool)pDVar1->submanager->field_0x1d3;
}


// --- GetUseProgressPlayersThread  @006b88a0  body=15  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetUseProgressPlayersThread: boolean */

bool __stdcall GetUseProgressPlayersThread(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  return (bool)pDVar1->submanager->field_0x1d2;
}


// --- GetUseSoundManagerListenerAsCamera  @006bbd3c  body=42  c=0/3 ---
//   callees: FUN_00835268, GetCameraManager, GetDMScriptRoot


/* DWS-native: function GetUseSoundManagerListenerAsCamera : Boolean */

bool __stdcall GetUseSoundManagerListenerAsCamera(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined *puVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = (undefined *)FUN_00835268(*(undefined4 *)&pDVar1->submanager->field_0x88);
  pDVar1 = GetDMScriptRoot();
  puVar3 = GetCameraManager((undefined *)pDVar1->submanager);
  return puVar2 == puVar3;
}


// --- GetUseSoundManagerListenerAsObject  @006bbdc4  body=46  c=0/3 ---
//   callees: FUN_00835268, GetDMScriptRoot, GetUIRootManager


/* DWS-native: function GetUseSoundManagerListenerAsObject : Boolean */

bool __stdcall GetUseSoundManagerListenerAsObject(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined *puVar3;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00835268(*(undefined4 *)&pDVar1->submanager->field_0x88);
  pDVar1 = GetDMScriptRoot();
  puVar3 = GetUIRootManager((undefined *)pDVar1->submanager);
  return iVar2 == *(int *)(puVar3 + 0xc0);
}


// --- GetUseZLib  @006b6410  body=15  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetUseZLib: Boolean */

bool __stdcall GetUseZLib(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  return (bool)pDVar1->submanager->field_0x1b8;
}


// --- SetUseMultithreadedMode  @006b88d8  body=23  c=0/2 ---
//   callees: FUN_00717ab0, GetDMScriptRoot


/* DWS-native: procedure SetUseMultithreadedMode(const val: boolean) */

void __stdcall SetUseMultithreadedMode(bool val)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_00717ab0(pDVar1->submanager,val);
  return;
}


// --- SetUseProgressControlThread  @006b88b0  body=23  c=0/2 ---
//   callees: FUN_00717ae8, GetDMScriptRoot


/* DWS-native: procedure SetUseProgressControlThread(const val: boolean) */

void __stdcall SetUseProgressControlThread(bool val)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_00717ae8(pDVar1->submanager,val);
  return;
}


// --- SetUseProgressPlayersThread  @006b8888  body=23  c=0/2 ---
//   callees: FUN_00717abc, GetDMScriptRoot


/* DWS-native: procedure SetUseProgressPlayersThread(const val: boolean) */

void __stdcall SetUseProgressPlayersThread(bool val)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_00717abc(pDVar1->submanager,val);
  return;
}


// --- SetUseSoundManagerListenerAsCamera  @006bbd68  body=89  c=0/4 ---
//   callees: FUN_0083524c, GetCameraManager, GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure SetUseSoundManagerListenerAsCamera(const val : Boolean) */

void __stdcall SetUseSoundManagerListenerAsCamera(bool val)

{
  undefined4 uVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  
  if (val) {
    pDVar2 = GetDMScriptRoot();
    puVar3 = GetCameraManager((undefined *)pDVar2->submanager);
    pDVar2 = GetDMScriptRoot();
    FUN_0083524c(*(undefined4 *)&pDVar2->submanager->field_0x88,puVar3);
  }
  else {
    pDVar2 = GetDMScriptRoot();
    puVar3 = GetUIRootManager((undefined *)pDVar2->submanager);
    uVar1 = *(undefined4 *)(puVar3 + 0xc0);
    pDVar2 = GetDMScriptRoot();
    FUN_0083524c(*(undefined4 *)&pDVar2->submanager->field_0x88,uVar1);
  }
  return;
}


// --- SetUseSoundManagerListenerAsObject  @006bbdf4  body=89  c=0/4 ---
//   callees: FUN_0083524c, GetCameraManager, GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure SetUseSoundManagerListenerAsObject(const val : Boolean) */

void __stdcall SetUseSoundManagerListenerAsObject(bool val)

{
  undefined4 uVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  
  if (val) {
    pDVar2 = GetDMScriptRoot();
    puVar3 = GetUIRootManager((undefined *)pDVar2->submanager);
    uVar1 = *(undefined4 *)(puVar3 + 0xc0);
    pDVar2 = GetDMScriptRoot();
    FUN_0083524c(*(undefined4 *)&pDVar2->submanager->field_0x88,uVar1);
  }
  else {
    pDVar2 = GetDMScriptRoot();
    puVar3 = GetCameraManager((undefined *)pDVar2->submanager);
    pDVar2 = GetDMScriptRoot();
    FUN_0083524c(*(undefined4 *)&pDVar2->submanager->field_0x88,puVar3);
  }
  return;
}


// --- SetUseZLib  @006b6420  body=24  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure SetUseZLib(val: Boolean) */

void __stdcall SetUseZLib(bool val)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  pDVar1->submanager->field_0x1b8 = val;
  return;
}


