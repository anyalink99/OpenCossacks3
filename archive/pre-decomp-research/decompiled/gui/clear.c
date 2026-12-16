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
//   callees: FUN_005d84a8, GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure GUIClearAllPlayersGroupDataViewerSelection */

void __stdcall GUIClearAllPlayersGroupDataViewerSelection(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  FUN_005d84a8(*(undefined4 *)(puVar2 + 0xe8));
  return;
}


// --- GUIClearDataViewerZones  @0067bb9c  body=31  c=0/3 ---
//   callees: FUN_00425d38, GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure GUIClearDataViewerZones */

void __stdcall GUIClearDataViewerZones(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  FUN_00425d38(*(undefined4 *)(*(int *)(puVar2 + 0xe8) + 0xb8));
  return;
}


// --- GUIClearDelayStates  @0067c9ec  body=19  c=0/3 ---
//   callees: FUN_00770dd0, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUIClearDelayStates */

void __stdcall GUIClearDelayStates(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  GetGUIRoot((undefined *)pDVar1->submanager);
  FUN_00770dd0();
  return;
}


// --- GUIClearElements  @00674194  body=19  c=0/3 ---
//   callees: FUN_0076fd10, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUIClearElements() */

void __stdcall GUIClearElements(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  GetGUIRoot((undefined *)pDVar1->submanager);
  FUN_0076fd10();
  return;
}


// --- GUIClearGroupDataViewer  @00678ef4  body=31  c=0/3 ---
//   callees: FUN_00425d38, GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure GUIClearGroupDataViewer() */

void __stdcall GUIClearGroupDataViewer(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  FUN_00425d38(*(undefined4 *)(*(int *)(puVar2 + 0xe8) + 0xa4));
  return;
}


// --- GUIClearGroupDataViewerCurrentSelection  @00679068  body=59  c=0/3 ---
//   callees: FUN_005d89b8, GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure GUIClearGroupDataViewerCurrentSelection */

void __stdcall GUIClearGroupDataViewerCurrentSelection(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  if (*(int *)(*(int *)(puVar2 + 0xe8) + 0xf8) != 0) {
    pDVar1 = GetDMScriptRoot();
    puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
    FUN_005d89b8(*(undefined4 *)(*(int *)(puVar2 + 0xe8) + 0xf8));
  }
  return;
}


// --- GUIClearGroupDataViewerFixed  @00678ed4  body=31  c=0/3 ---
//   callees: FUN_00425d38, GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure GUIClearGroupDataViewerFixed */

void __stdcall GUIClearGroupDataViewerFixed(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  FUN_00425d38(*(undefined4 *)(*(int *)(puVar2 + 0xe8) + 0xac));
  return;
}


// --- GUIClearGroupDataViewerZones  @00678ff8  body=31  c=0/3 ---
//   callees: FUN_00425d38, GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure GUIClearGroupDataViewerZones */

void __stdcall GUIClearGroupDataViewerZones(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  FUN_00425d38(*(undefined4 *)(*(int *)(puVar2 + 0xe8) + 0xb4));
  return;
}


// --- GUIClearPlayerDataViewerZones  @0067b8fc  body=31  c=0/3 ---
//   callees: FUN_00425d38, GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure GUIClearPlayerDataViewerZones */

void __stdcall GUIClearPlayerDataViewerZones(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  FUN_00425d38(*(undefined4 *)(*(int *)(puVar2 + 0xe8) + 0xb8));
  return;
}


