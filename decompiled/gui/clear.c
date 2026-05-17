// =============================================================== //
// Bucket: gui/clear
// Functions: 9
// =============================================================== //
//
// Table of contents:
//   GUIClearAllPlayersGroupDataViewerSelection                   @ 0067904c  body=25, callers=0
//   GUIClearDataViewerZones                                      @ 0067bb9c  body=31, callers=0
//   GUIClearDelayStates                                          @ 0067c9ec  body=19, callers=0
//   GUIClearElements                                             @ 00674194  body=19, callers=0
//   GUIClearGroupDataViewer                                      @ 00678ef4  body=31, callers=0
//   GUIClearGroupDataViewerCurrentSelection                      @ 00679068  body=59, callers=0
//   GUIClearGroupDataViewerFixed                                 @ 00678ed4  body=31, callers=0
//   GUIClearGroupDataViewerZones                                 @ 00678ff8  body=31, callers=0
//   GUIClearPlayerDataViewerZones                                @ 0067b8fc  body=31, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      0067904c
// name:      GUIClearAllPlayersGroupDataViewerSelection
// signature: DWS-native: procedure GUIClearAllPlayersGroupDataViewerSelection
// body_size: 25
// callers (0): (none)
// callees (3): FUN_005d84a8, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIClearAllPlayersGroupDataViewerSelection */

void __stdcall GUIClearAllPlayersGroupDataViewerSelection(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  FUN_005d84a8(*(undefined4 *)(iVar1 + 0xe8));
  return;
}


// ====================================================================== //
// addr:      0067bb9c
// name:      GUIClearDataViewerZones
// signature: DWS-native: procedure GUIClearDataViewerZones
// body_size: 31
// callers (0): (none)
// callees (3): FUN_00425d38, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIClearDataViewerZones */

void __stdcall GUIClearDataViewerZones(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00425d38(*(undefined4 *)(*(int *)(iVar1 + 0xe8) + 0xb8));
  return;
}


// ====================================================================== //
// addr:      0067c9ec
// name:      GUIClearDelayStates
// signature: DWS-native: procedure GUIClearDelayStates
// body_size: 19
// callers (0): (none)
// callees (3): FUN_00710248, FUN_00770dd0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIClearDelayStates */

void __stdcall GUIClearDelayStates(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00770dd0();
  return;
}


// ====================================================================== //
// addr:      00674194
// name:      GUIClearElements
// signature: DWS-native: procedure GUIClearElements()
// body_size: 19
// callers (0): (none)
// callees (3): FUN_00710248, FUN_0076fd10, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIClearElements() */

void __stdcall GUIClearElements(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_0076fd10();
  return;
}


// ====================================================================== //
// addr:      00678ef4
// name:      GUIClearGroupDataViewer
// signature: DWS-native: procedure GUIClearGroupDataViewer()
// body_size: 31
// callers (0): (none)
// callees (3): FUN_00425d38, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIClearGroupDataViewer() */

void __stdcall GUIClearGroupDataViewer(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00425d38(*(undefined4 *)(*(int *)(iVar1 + 0xe8) + 0xa4));
  return;
}


// ====================================================================== //
// addr:      00679068
// name:      GUIClearGroupDataViewerCurrentSelection
// signature: DWS-native: procedure GUIClearGroupDataViewerCurrentSelection
// body_size: 59
// callers (0): (none)
// callees (3): FUN_005d89b8, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIClearGroupDataViewerCurrentSelection */

void __stdcall GUIClearGroupDataViewerCurrentSelection(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  if (*(int *)(*(int *)(iVar1 + 0xe8) + 0xf8) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
    FUN_005d89b8(*(undefined4 *)(*(int *)(iVar1 + 0xe8) + 0xf8));
  }
  return;
}


// ====================================================================== //
// addr:      00678ed4
// name:      GUIClearGroupDataViewerFixed
// signature: DWS-native: procedure GUIClearGroupDataViewerFixed
// body_size: 31
// callers (0): (none)
// callees (3): FUN_00425d38, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIClearGroupDataViewerFixed */

void __stdcall GUIClearGroupDataViewerFixed(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00425d38(*(undefined4 *)(*(int *)(iVar1 + 0xe8) + 0xac));
  return;
}


// ====================================================================== //
// addr:      00678ff8
// name:      GUIClearGroupDataViewerZones
// signature: DWS-native: procedure GUIClearGroupDataViewerZones
// body_size: 31
// callers (0): (none)
// callees (3): FUN_00425d38, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIClearGroupDataViewerZones */

void __stdcall GUIClearGroupDataViewerZones(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00425d38(*(undefined4 *)(*(int *)(iVar1 + 0xe8) + 0xb4));
  return;
}


// ====================================================================== //
// addr:      0067b8fc
// name:      GUIClearPlayerDataViewerZones
// signature: DWS-native: procedure GUIClearPlayerDataViewerZones
// body_size: 31
// callers (0): (none)
// callees (3): FUN_00425d38, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIClearPlayerDataViewerZones */

void __stdcall GUIClearPlayerDataViewerZones(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00425d38(*(undefined4 *)(*(int *)(iVar1 + 0xe8) + 0xb8));
  return;
}


