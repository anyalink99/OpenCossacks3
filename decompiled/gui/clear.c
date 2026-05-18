// =============================================================== //
// Bucket: gui/clear
// Functions: 9
// =============================================================== //
//
// Table of contents:
//   GUIClearAllPlayersGroupDataViewerSelection                   @ 0067904c  body=25, c=0/3
//   GUIClearDataViewerZones                                      @ 0067bb9c  body=31, c=0/3
//   GUIClearDelayStates                                          @ 0067c9ec  body=19, c=0/3
//   GUIClearElements                                             @ 00674194  body=19, c=0/3
//   GUIClearGroupDataViewer                                      @ 00678ef4  body=31, c=0/3
//   GUIClearGroupDataViewerCurrentSelection                      @ 00679068  body=59, c=0/3
//   GUIClearGroupDataViewerFixed                                 @ 00678ed4  body=31, c=0/3
//   GUIClearGroupDataViewerZones                                 @ 00678ff8  body=31, c=0/3
//   GUIClearPlayerDataViewerZones                                @ 0067b8fc  body=31, c=0/3
//
// =============================================================== //

// --- GUIClearAllPlayersGroupDataViewerSelection  @0067904c  body=25  c=0/3 ---
//   callees: FUN_005d84a8, FUN_007101f0, GetDMScriptRoot


/* DWS-native: procedure GUIClearAllPlayersGroupDataViewerSelection */

void __stdcall GUIClearAllPlayersGroupDataViewerSelection(void)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007101f0(*(undefined4 *)(puVar1 + 0x4c));
  FUN_005d84a8(*(undefined4 *)(iVar2 + 0xe8));
  return;
}


// --- GUIClearDataViewerZones  @0067bb9c  body=31  c=0/3 ---
//   callees: FUN_00425d38, FUN_007101f0, GetDMScriptRoot


/* DWS-native: procedure GUIClearDataViewerZones */

void __stdcall GUIClearDataViewerZones(void)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007101f0(*(undefined4 *)(puVar1 + 0x4c));
  FUN_00425d38(*(undefined4 *)(*(int *)(iVar2 + 0xe8) + 0xb8));
  return;
}


// --- GUIClearDelayStates  @0067c9ec  body=19  c=0/3 ---
//   callees: FUN_00770dd0, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUIClearDelayStates */

void __stdcall GUIClearDelayStates(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  FUN_00770dd0();
  return;
}


// --- GUIClearElements  @00674194  body=19  c=0/3 ---
//   callees: FUN_0076fd10, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUIClearElements() */

void __stdcall GUIClearElements(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  FUN_0076fd10();
  return;
}


// --- GUIClearGroupDataViewer  @00678ef4  body=31  c=0/3 ---
//   callees: FUN_00425d38, FUN_007101f0, GetDMScriptRoot


/* DWS-native: procedure GUIClearGroupDataViewer() */

void __stdcall GUIClearGroupDataViewer(void)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007101f0(*(undefined4 *)(puVar1 + 0x4c));
  FUN_00425d38(*(undefined4 *)(*(int *)(iVar2 + 0xe8) + 0xa4));
  return;
}


// --- GUIClearGroupDataViewerCurrentSelection  @00679068  body=59  c=0/3 ---
//   callees: FUN_005d89b8, FUN_007101f0, GetDMScriptRoot


/* DWS-native: procedure GUIClearGroupDataViewerCurrentSelection */

void __stdcall GUIClearGroupDataViewerCurrentSelection(void)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007101f0(*(undefined4 *)(puVar1 + 0x4c));
  if (*(int *)(*(int *)(iVar2 + 0xe8) + 0xf8) != 0) {
    puVar1 = GetDMScriptRoot();
    iVar2 = FUN_007101f0(*(undefined4 *)(puVar1 + 0x4c));
    FUN_005d89b8(*(undefined4 *)(*(int *)(iVar2 + 0xe8) + 0xf8));
  }
  return;
}


// --- GUIClearGroupDataViewerFixed  @00678ed4  body=31  c=0/3 ---
//   callees: FUN_00425d38, FUN_007101f0, GetDMScriptRoot


/* DWS-native: procedure GUIClearGroupDataViewerFixed */

void __stdcall GUIClearGroupDataViewerFixed(void)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007101f0(*(undefined4 *)(puVar1 + 0x4c));
  FUN_00425d38(*(undefined4 *)(*(int *)(iVar2 + 0xe8) + 0xac));
  return;
}


// --- GUIClearGroupDataViewerZones  @00678ff8  body=31  c=0/3 ---
//   callees: FUN_00425d38, FUN_007101f0, GetDMScriptRoot


/* DWS-native: procedure GUIClearGroupDataViewerZones */

void __stdcall GUIClearGroupDataViewerZones(void)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007101f0(*(undefined4 *)(puVar1 + 0x4c));
  FUN_00425d38(*(undefined4 *)(*(int *)(iVar2 + 0xe8) + 0xb4));
  return;
}


// --- GUIClearPlayerDataViewerZones  @0067b8fc  body=31  c=0/3 ---
//   callees: FUN_00425d38, FUN_007101f0, GetDMScriptRoot


/* DWS-native: procedure GUIClearPlayerDataViewerZones */

void __stdcall GUIClearPlayerDataViewerZones(void)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007101f0(*(undefined4 *)(puVar1 + 0x4c));
  FUN_00425d38(*(undefined4 *)(*(int *)(iVar2 + 0xe8) + 0xb8));
  return;
}


