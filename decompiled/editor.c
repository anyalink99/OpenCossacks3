// =============================================================== //
// Bucket: editor
// Functions: 72
// =============================================================== //
//
// Table of contents:
//   AddEditorControl                                             @ 005fb29c  body=32, callers=0
//   AddEditorControlValue                                        @ 005fb2d4  body=24, callers=0
//   AddEditorFormInput                                           @ 005fb194  body=27, callers=0
//   EditorBrushAddTargetObject                                   @ 005fb828  body=31, callers=0
//   EditorBrushClearTargetObjects                                @ 005fb810  body=22, callers=0
//   EditorBrushGetMode                                           @ 005fb688  body=24, callers=0
//   EditorBrushGetShowBoundingBox                                @ 005fb750  body=23, callers=0
//   EditorBrushGetShowCustAABBinSP                               @ 005fb788  body=23, callers=0
//   EditorBrushGetShowGroupTransform                             @ 005fb6e0  body=23, callers=0
//   EditorBrushGetShowTerrainBrush                               @ 005fb7c0  body=23, callers=0
//   EditorBrushGetShowTrackPoints                                @ 005fb7f8  body=23, callers=0
//   EditorBrushGetShowWorldTransform                             @ 005fb718  body=23, callers=0
//   EditorBrushGetVisible                                        @ 005fb654  body=20, callers=0
//   EditorBrushIndexOfTargetObject                               @ 005fb868  body=31, callers=0
//   EditorBrushRemoveTargetObject                                @ 005fb848  body=31, callers=0
//   EditorBrushSetMode                                           @ 005fb6a0  body=32, callers=0
//   EditorBrushSetShowBoundingBox                                @ 005fb730  body=32, callers=0
//   EditorBrushSetShowCustAABBinSP                               @ 005fb768  body=32, callers=0
//   EditorBrushSetShowGroupTransform                             @ 005fb6c0  body=32, callers=0
//   EditorBrushSetShowTerrainBrush                               @ 005fb7a0  body=32, callers=0
//   EditorBrushSetShowTrackPoints                                @ 005fb7d8  body=32, callers=0
//   EditorBrushSetShowWorldTransform                             @ 005fb6f8  body=32, callers=0
//   EditorBrushSetVisible                                        @ 005fb668  body=31, callers=0
//   EditorExecuteMenu                                            @ 005fad04  body=9, callers=0
//   EditorExecuteShortCut                                        @ 005faf68  body=532, callers=0
//   EditorFormClear                                              @ 005fb1b0  body=45, callers=0
//   EditorFormExecute                                            @ 005fb25c  body=11, callers=0
//   EditorGetCaptureMode                                         @ 005fb384  body=1, callers=0
//   EditorGetWorldViewerCollisionColor                           @ 005fb4d4  body=127, callers=0
//   EditorGetWorldViewerCollisionOffset                          @ 005fb444  body=34, callers=0
//   EditorGetWorldViewerCollisionVisible                         @ 005fb3c4  body=26, callers=0
//   EditorGetWorldViewerTopologyColor                            @ 005fb594  body=127, callers=0
//   EditorGetWorldViewerTopologyOffset                           @ 005fb48c  body=34, callers=0
//   EditorGetWorldViewerTopologyVisible                          @ 005fb404  body=26, callers=0
//   EditorGetWorldViewerVisible                                  @ 005fb388  body=23, callers=0
//   EditorKeyboardType                                           @ 005faf54  body=17, callers=0
//   EditorLoadMap                                                @ 005fad10  body=7, callers=0
//   EditorMouseMove                                              @ 005fade0  body=29, callers=0
//   EditorMousePress                                             @ 005fae00  body=337, callers=0
//   EditorPlayerArmiesExportToFile                               @ 005fada8  body=40, callers=0
//   EditorPlayerArmiesImportFromFile                             @ 005fad80  body=40, callers=0
//   EditorPlayerExportToFile                                     @ 005fad58  body=37, callers=0
//   EditorPlayerImportFromFile                                   @ 005fad24  body=50, callers=0
//   EditorProfManagerCreateProfiler                              @ 005fb324  body=20, callers=0
//   EditorProfManagerDestroyProfiler                             @ 005fb338  body=25, callers=0
//   EditorProfManagerGetProfilerHandleByName                     @ 005fb310  body=20, callers=0
//   EditorProfManagerShowReport                                  @ 005fb304  body=11, callers=0
//   EditorProfManagerStart                                       @ 005fb2ec  body=11, callers=0
//   EditorProfManagerStop                                        @ 005fb2f8  body=11, callers=0
//   EditorProfilerBegin                                          @ 005fb354  body=19, callers=0
//   EditorProfilerEnd                                            @ 005fb368  body=19, callers=0
//   EditorRegisterMenu                                           @ 005fadd0  body=7, callers=0
//   EditorSaveMap                                                @ 005fad18  body=1, callers=0
//   EditorSaveMapAs                                              @ 005fad1c  body=7, callers=0
//   EditorSetWindowSize                                          @ 005fb888  body=7, callers=0
//   EditorSetWorldViewerCollisionColor                           @ 005fb554  body=61, callers=0
//   EditorSetWorldViewerCollisionOffset                          @ 005fb468  body=34, callers=0
//   EditorSetWorldViewerCollisionVisible                         @ 005fb3e0  body=35, callers=0
//   EditorSetWorldViewerTopologyColor                            @ 005fb614  body=61, callers=0
//   EditorSetWorldViewerTopologyOffset                           @ 005fb4b0  body=34, callers=0
//   EditorSetWorldViewerTopologyVisible                          @ 005fb420  body=35, callers=0
//   EditorSetWorldViewerVisible                                  @ 005fb3a0  body=34, callers=0
//   EditorShowMessage                                            @ 005fb18c  body=7, callers=0
//   EditorStartCapture                                           @ 005fb37c  body=1, callers=0
//   EditorStopCapture                                            @ 005fb380  body=1, callers=0
//   EditorUnRegisterMenu                                         @ 005fadd8  body=7, callers=0
//   GetEditorFormValue                                           @ 005fb268  body=23, callers=0
//   IsEditor                                                     @ 006b467c  body=3, callers=0
//   IsEditorAIX                                                  @ 006b4684  body=3, callers=0
//   SetEditorControlValue                                        @ 005fb2bc  body=24, callers=0
//   SetEditorCurrentControl                                      @ 005fb280  body=25, callers=0
//   SetEditorFormButtonNames                                     @ 005fb1fc  body=95, callers=1
//
// =============================================================== //

// ====================================================================== //
// addr:      005fb29c
// name:      AddEditorControl
// signature: DWS-native: function AddEditorControl(const skey: String; const slabel: String; const sclass: String): Boolean
// body_size: 32
// callers (0): (none)
// callees (2): FUN_005fa86c, FUN_005face0
// ====================================================================== //


/* DWS-native: function AddEditorControl(const skey: String; const slabel: String; const sclass:
   String): Boolean */

bool __stdcall AddEditorControl(char *skey,char *slabel,char *sclass)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = FUN_005face0();
  iVar2 = FUN_005fa86c(uVar1,skey,slabel,sclass);
  return iVar2 != 0;
}


// ====================================================================== //
// addr:      005fb2d4
// name:      AddEditorControlValue
// signature: DWS-native: function AddEditorControlValue(const svalue: String): Boolean
// body_size: 24
// callers (0): (none)
// callees (2): FUN_005fab9c, FUN_005face0
// ====================================================================== //


/* DWS-native: function AddEditorControlValue(const svalue: String): Boolean */

bool __stdcall AddEditorControlValue(char *svalue)

{
  FUN_005face0();
  FUN_005fab9c();
  return true;
}


// ====================================================================== //
// addr:      005fb194
// name:      AddEditorFormInput
// signature: DWS-native: procedure AddEditorFormInput(const skey: String; const slabel: String; const sdefault: String)
// body_size: 27
// callers (0): (none)
// callees (2): FUN_005fa5d8, FUN_005face0
// ====================================================================== //


/* DWS-native: procedure AddEditorFormInput(const skey: String; const slabel: String; const
   sdefault: String) */

void __stdcall AddEditorFormInput(char *skey,char *slabel,char *sdefault)

{
  undefined4 uVar1;
  
  uVar1 = FUN_005face0();
  FUN_005fa5d8(uVar1,skey,slabel,sdefault);
  return;
}


// ====================================================================== //
// addr:      005fb828
// name:      EditorBrushAddTargetObject
// signature: DWS-native: procedure EditorBrushAddTargetObject(const hnd: Integer)
// body_size: 31
// callers (0): (none)
// callees (3): FUN_0073e6c4, FUN_00743da8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure EditorBrushAddTargetObject(const hnd: Integer) */

void __stdcall EditorBrushAddTargetObject(int hnd)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_0073e6c4(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 100));
  FUN_00743da8(uVar2,hnd);
  return;
}


// ====================================================================== //
// addr:      005fb810
// name:      EditorBrushClearTargetObjects
// signature: DWS-native: procedure EditorBrushClearTargetObjects
// body_size: 22
// callers (0): (none)
// callees (3): FUN_0073e6c4, FUN_00743d9c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure EditorBrushClearTargetObjects */

void __stdcall EditorBrushClearTargetObjects(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_0073e6c4(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 100));
  FUN_00743d9c();
  return;
}


// ====================================================================== //
// addr:      005fb688
// name:      EditorBrushGetMode
// signature: DWS-native: function EditorBrushGetMode: Integer
// body_size: 24
// callers (0): (none)
// callees (2): FUN_0073e6c4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function EditorBrushGetMode: Integer */

int __stdcall EditorBrushGetMode(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0073e6c4(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 100));
  return (uint)*(byte *)(iVar1 + 0x130);
}


// ====================================================================== //
// addr:      005fb750
// name:      EditorBrushGetShowBoundingBox
// signature: DWS-native: function EditorBrushGetShowBoundingBox: Boolean
// body_size: 23
// callers (0): (none)
// callees (2): FUN_0073e6c4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function EditorBrushGetShowBoundingBox: Boolean */

bool __stdcall EditorBrushGetShowBoundingBox(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0073e6c4(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 100));
  return (bool)*(undefined1 *)(iVar1 + 0x210);
}


// ====================================================================== //
// addr:      005fb788
// name:      EditorBrushGetShowCustAABBinSP
// signature: DWS-native: function EditorBrushGetShowCustAABBinSP: Boolean
// body_size: 23
// callers (0): (none)
// callees (2): FUN_0073e6c4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function EditorBrushGetShowCustAABBinSP: Boolean */

bool __stdcall EditorBrushGetShowCustAABBinSP(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0073e6c4(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 100));
  return (bool)*(undefined1 *)(iVar1 + 0x211);
}


// ====================================================================== //
// addr:      005fb6e0
// name:      EditorBrushGetShowGroupTransform
// signature: DWS-native: function EditorBrushGetShowGroupTransform: Boolean
// body_size: 23
// callers (0): (none)
// callees (2): FUN_0073e6c4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function EditorBrushGetShowGroupTransform: Boolean */

bool __stdcall EditorBrushGetShowGroupTransform(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0073e6c4(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 100));
  return (bool)*(undefined1 *)(iVar1 + 0x131);
}


// ====================================================================== //
// addr:      005fb7c0
// name:      EditorBrushGetShowTerrainBrush
// signature: DWS-native: function EditorBrushGetShowTerrainBrush: Boolean
// body_size: 23
// callers (0): (none)
// callees (2): FUN_0073e6c4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function EditorBrushGetShowTerrainBrush: Boolean */

bool __stdcall EditorBrushGetShowTerrainBrush(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0073e6c4(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 100));
  return (bool)*(undefined1 *)(iVar1 + 0x218);
}


// ====================================================================== //
// addr:      005fb7f8
// name:      EditorBrushGetShowTrackPoints
// signature: DWS-native: function EditorBrushGetShowTrackPoints: Boolean
// body_size: 23
// callers (0): (none)
// callees (2): FUN_0073e6c4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function EditorBrushGetShowTrackPoints: Boolean */

bool __stdcall EditorBrushGetShowTrackPoints(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0073e6c4(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 100));
  return (bool)*(undefined1 *)(iVar1 + 0x219);
}


// ====================================================================== //
// addr:      005fb718
// name:      EditorBrushGetShowWorldTransform
// signature: DWS-native: function EditorBrushGetShowWorldTransform: Boolean
// body_size: 23
// callers (0): (none)
// callees (2): FUN_0073e6c4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function EditorBrushGetShowWorldTransform: Boolean */

bool __stdcall EditorBrushGetShowWorldTransform(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0073e6c4(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 100));
  return (bool)*(undefined1 *)(iVar1 + 0x132);
}


// ====================================================================== //
// addr:      005fb654
// name:      EditorBrushGetVisible
// signature: DWS-native: function EditorBrushGetVisible: Boolean
// body_size: 20
// callers (0): (none)
// callees (2): FUN_0073e6c4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function EditorBrushGetVisible: Boolean */

bool __stdcall EditorBrushGetVisible(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0073e6c4(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 100));
  return (bool)*(undefined1 *)(iVar1 + 100);
}


// ====================================================================== //
// addr:      005fb868
// name:      EditorBrushIndexOfTargetObject
// signature: DWS-native: function EditorBrushIndexOfTargetObject(const hnd: Integer): Integer
// body_size: 31
// callers (0): (none)
// callees (3): FUN_0073e6c4, FUN_00743de8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function EditorBrushIndexOfTargetObject(const hnd: Integer): Integer */

int __stdcall EditorBrushIndexOfTargetObject(int hnd)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_0073e6c4(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 100));
  iVar1 = FUN_00743de8(uVar2,hnd);
  return iVar1;
}


// ====================================================================== //
// addr:      005fb848
// name:      EditorBrushRemoveTargetObject
// signature: DWS-native: procedure EditorBrushRemoveTargetObject(const hnd: Integer)
// body_size: 31
// callers (0): (none)
// callees (3): FUN_0073e6c4, FUN_00743e6c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure EditorBrushRemoveTargetObject(const hnd: Integer) */

void __stdcall EditorBrushRemoveTargetObject(int hnd)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_0073e6c4(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 100));
  FUN_00743e6c(uVar2,hnd);
  return;
}


// ====================================================================== //
// addr:      005fb6a0
// name:      EditorBrushSetMode
// signature: DWS-native: procedure EditorBrushSetMode(const val: Integer)
// body_size: 32
// callers (0): (none)
// callees (2): FUN_0073e6c4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure EditorBrushSetMode(const val: Integer) */

void __stdcall EditorBrushSetMode(int val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0073e6c4(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 100));
  *(undefined1 *)(iVar1 + 0x130) = (undefined1)val;
  return;
}


// ====================================================================== //
// addr:      005fb730
// name:      EditorBrushSetShowBoundingBox
// signature: DWS-native: procedure EditorBrushSetShowBoundingBox(const val: Boolean)
// body_size: 32
// callers (0): (none)
// callees (2): FUN_0073e6c4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure EditorBrushSetShowBoundingBox(const val: Boolean) */

void __stdcall EditorBrushSetShowBoundingBox(bool val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0073e6c4(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 100));
  *(bool *)(iVar1 + 0x210) = val;
  return;
}


// ====================================================================== //
// addr:      005fb768
// name:      EditorBrushSetShowCustAABBinSP
// signature: DWS-native: procedure EditorBrushSetShowCustAABBinSP(const val: Boolean)
// body_size: 32
// callers (0): (none)
// callees (2): FUN_0073e6c4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure EditorBrushSetShowCustAABBinSP(const val: Boolean) */

void __stdcall EditorBrushSetShowCustAABBinSP(bool val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0073e6c4(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 100));
  *(bool *)(iVar1 + 0x211) = val;
  return;
}


// ====================================================================== //
// addr:      005fb6c0
// name:      EditorBrushSetShowGroupTransform
// signature: DWS-native: procedure EditorBrushSetShowGroupTransform(const val: Boolean)
// body_size: 32
// callers (0): (none)
// callees (2): FUN_0073e6c4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure EditorBrushSetShowGroupTransform(const val: Boolean) */

void __stdcall EditorBrushSetShowGroupTransform(bool val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0073e6c4(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 100));
  *(bool *)(iVar1 + 0x131) = val;
  return;
}


// ====================================================================== //
// addr:      005fb7a0
// name:      EditorBrushSetShowTerrainBrush
// signature: DWS-native: procedure EditorBrushSetShowTerrainBrush(const val: Boolean)
// body_size: 32
// callers (0): (none)
// callees (2): FUN_0073e6c4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure EditorBrushSetShowTerrainBrush(const val: Boolean) */

void __stdcall EditorBrushSetShowTerrainBrush(bool val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0073e6c4(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 100));
  *(bool *)(iVar1 + 0x218) = val;
  return;
}


// ====================================================================== //
// addr:      005fb7d8
// name:      EditorBrushSetShowTrackPoints
// signature: DWS-native: procedure EditorBrushSetShowTrackPoints(const val: Boolean)
// body_size: 32
// callers (0): (none)
// callees (2): FUN_0073e6c4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure EditorBrushSetShowTrackPoints(const val: Boolean) */

void __stdcall EditorBrushSetShowTrackPoints(bool val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0073e6c4(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 100));
  *(bool *)(iVar1 + 0x219) = val;
  return;
}


// ====================================================================== //
// addr:      005fb6f8
// name:      EditorBrushSetShowWorldTransform
// signature: DWS-native: procedure EditorBrushSetShowWorldTransform(const val: Boolean)
// body_size: 32
// callers (0): (none)
// callees (2): FUN_0073e6c4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure EditorBrushSetShowWorldTransform(const val: Boolean) */

void __stdcall EditorBrushSetShowWorldTransform(bool val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0073e6c4(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 100));
  *(bool *)(iVar1 + 0x132) = val;
  return;
}


// ====================================================================== //
// addr:      005fb668
// name:      EditorBrushSetVisible
// signature: DWS-native: procedure EditorBrushSetVisible(const val: Boolean)
// body_size: 31
// callers (0): (none)
// callees (2): FUN_0073e6c4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure EditorBrushSetVisible(const val: Boolean) */

void __stdcall EditorBrushSetVisible(bool val)

{
  int iVar1;
  int *piVar2;
  
  iVar1 = GetDMScriptRoot();
  piVar2 = (int *)FUN_0073e6c4(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 100));
  (**(code **)(*piVar2 + 0x38))(piVar2,val);
  return;
}


// ====================================================================== //
// addr:      005fad04
// name:      EditorExecuteMenu
// signature: DWS-native: function EditorExecuteMenu(const smenu: String):Boolean
// body_size: 9
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function EditorExecuteMenu(const smenu: String):Boolean */

bool __stdcall EditorExecuteMenu(char *smenu)

{
  return false;
}


// ====================================================================== //
// addr:      005faf68
// name:      EditorExecuteShortCut
// signature: DWS-native: procedure EditorExecuteShortCut(const sshortcut: String)
// body_size: 532
// callers (0): (none)
// callees (6): FUN_00405400, FUN_004055e8, FUN_005a2340, FUN_005a261c, MapVirtualKeyA, keybd_event
// ====================================================================== //


/* DWS-native: procedure EditorExecuteShortCut(const sshortcut: String) */

void __stdcall EditorExecuteShortCut(char *sshortcut)

{
  undefined1 *puVar1;
  char cVar2;
  BYTE bVk;
  UINT UVar3;
  int *in_FS_OFFSET;
  DWORD DVar4;
  ULONG_PTR UVar5;
  int iStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  undefined4 local_c;
  byte local_6;
  undefined1 local_5;
  
  puStack_18 = &stack0xfffffffc;
  local_c = 0;
  puStack_1c = &LAB_005fb17c;
  iStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = (int)&iStack_20;
  cVar2 = FUN_005a261c(&PTR_LAB_005a21d0,sshortcut,&local_6);
  if (cVar2 != '\0') {
    UVar5 = 0;
    DVar4 = 2;
    UVar3 = MapVirtualKeyA(1,0);
    keybd_event('\x01',(BYTE)UVar3,DVar4,UVar5);
    UVar5 = 0;
    DVar4 = 2;
    UVar3 = MapVirtualKeyA(2,0);
    keybd_event('\x02',(BYTE)UVar3,DVar4,UVar5);
    UVar5 = 0;
    DVar4 = 2;
    UVar3 = MapVirtualKeyA(4,0);
    keybd_event('\x04',(BYTE)UVar3,DVar4,UVar5);
    UVar5 = 0;
    DVar4 = 2;
    UVar3 = MapVirtualKeyA(0x10,0);
    keybd_event('\x10',(BYTE)UVar3,DVar4,UVar5);
    UVar5 = 0;
    DVar4 = 2;
    UVar3 = MapVirtualKeyA(0x11,0);
    keybd_event('\x11',(BYTE)UVar3,DVar4,UVar5);
    UVar5 = 0;
    DVar4 = 2;
    UVar3 = MapVirtualKeyA(0x12,0);
    keybd_event('\x12',(BYTE)UVar3,DVar4,UVar5);
    if ((local_6 & 8) != 0) {
      keybd_event('\x01','\0',0,0);
    }
    if ((local_6 & 0x10) != 0) {
      keybd_event('\x02','\0',0,0);
    }
    if ((local_6 & 0x20) != 0) {
      keybd_event('\x04','\0',0,0);
    }
    if ((local_6 & 1) != 0) {
      keybd_event('\x10','\0',0,0);
    }
    if ((local_6 & 4) != 0) {
      keybd_event('\x11','\0',0,0);
    }
    if ((local_6 & 2) != 0) {
      keybd_event('\x12','\0',0,0);
    }
    FUN_004055e8(&local_c,local_5);
    bVk = FUN_005a2340(&PTR_LAB_005a21d0,local_c);
    keybd_event(bVk,' ',0,0);
    keybd_event(bVk,' ',2,0);
    if ((local_6 & 8) != 0) {
      UVar5 = 0;
      DVar4 = 2;
      UVar3 = MapVirtualKeyA(1,0);
      keybd_event('\x01',(BYTE)UVar3,DVar4,UVar5);
    }
    if ((local_6 & 0x10) != 0) {
      UVar5 = 0;
      DVar4 = 2;
      UVar3 = MapVirtualKeyA(2,0);
      keybd_event('\x02',(BYTE)UVar3,DVar4,UVar5);
    }
    if ((local_6 & 0x20) != 0) {
      UVar5 = 0;
      DVar4 = 2;
      UVar3 = MapVirtualKeyA(4,0);
      keybd_event('\x04',(BYTE)UVar3,DVar4,UVar5);
    }
    if ((local_6 & 1) != 0) {
      UVar5 = 0;
      DVar4 = 2;
      UVar3 = MapVirtualKeyA(0x10,0);
      keybd_event('\x10',(BYTE)UVar3,DVar4,UVar5);
    }
    if ((local_6 & 4) != 0) {
      UVar5 = 0;
      DVar4 = 2;
      UVar3 = MapVirtualKeyA(0x11,0);
      keybd_event('\x11',(BYTE)UVar3,DVar4,UVar5);
    }
    if ((local_6 & 2) != 0) {
      UVar5 = 0;
      DVar4 = 2;
      UVar3 = MapVirtualKeyA(0x12,0);
      keybd_event('\x12',(BYTE)UVar3,DVar4,UVar5);
    }
  }
  puVar1 = puStack_1c;
  *in_FS_OFFSET = (int)&local_5;
  puStack_1c = &LAB_005fb183;
  iStack_20 = 0x5fb17b;
  FUN_00405400(&local_c,&local_5,puVar1);
  return;
}


// ====================================================================== //
// addr:      005fb1b0
// name:      EditorFormClear
// signature: DWS-native: procedure EditorFormClear(const scaption: String)
// body_size: 45
// callers (0): (none)
// callees (4): FUN_0048bb64, FUN_005fa69c, FUN_005face0, SetEditorFormButtonNames
// ====================================================================== //


/* DWS-native: procedure EditorFormClear(const scaption: String) */

void __stdcall EditorFormClear(char *scaption)

{
  undefined4 uVar1;
  
  FUN_005face0();
  FUN_005fa69c();
  uVar1 = FUN_005face0();
  FUN_0048bb64(uVar1,scaption);
  SetEditorFormButtonNames("Ok","Cancel");
  return;
}


// ====================================================================== //
// addr:      005fb25c
// name:      EditorFormExecute
// signature: DWS-native: function EditorFormExecute: Boolean
// body_size: 11
// callers (0): (none)
// callees (2): FUN_005fa6c8, FUN_005face0
// ====================================================================== //


/* DWS-native: function EditorFormExecute: Boolean */

bool __stdcall EditorFormExecute(void)

{
  bool bVar1;
  
  FUN_005face0();
  bVar1 = (bool)FUN_005fa6c8();
  return bVar1;
}


// ====================================================================== //
// addr:      005fb384
// name:      EditorGetCaptureMode
// signature: DWS-native: function EditorGetCaptureMode : Integer
// body_size: 1
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function EditorGetCaptureMode : Integer */

int __stdcall EditorGetCaptureMode(void)

{
  int in_EAX;
  
  return in_EAX;
}


// ====================================================================== //
// addr:      005fb4d4
// name:      EditorGetWorldViewerCollisionColor
// signature: DWS-native: procedure EditorGetWorldViewerCollisionColor(var r, g, b, a: Float)
// body_size: 127
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure EditorGetWorldViewerCollisionColor(var r, g, b, a: Float) */

void __stdcall EditorGetWorldViewerCollisionColor(float *r,float g,float b,float a)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *r = *(float *)(*(int *)(iVar1 + 0xd8) + 0xb0);
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(undefined4 *)g = *(undefined4 *)(*(int *)(iVar1 + 0xd8) + 0xb4);
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(undefined4 *)b = *(undefined4 *)(*(int *)(iVar1 + 0xd8) + 0xb8);
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(undefined4 *)a = *(undefined4 *)(*(int *)(iVar1 + 0xd8) + 0xbc);
  return;
}


// ====================================================================== //
// addr:      005fb444
// name:      EditorGetWorldViewerCollisionOffset
// signature: DWS-native: function EditorGetWorldViewerCollisionOffset: Float
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function EditorGetWorldViewerCollisionOffset: Float */

float __stdcall EditorGetWorldViewerCollisionOffset(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  return *(float *)(*(int *)(iVar1 + 0xd8) + 0xac);
}


// ====================================================================== //
// addr:      005fb3c4
// name:      EditorGetWorldViewerCollisionVisible
// signature: DWS-native: function EditorGetWorldViewerCollisionVisible: Boolean
// body_size: 26
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function EditorGetWorldViewerCollisionVisible: Boolean */

bool __stdcall EditorGetWorldViewerCollisionVisible(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  return (bool)*(undefined1 *)(*(int *)(iVar1 + 0xd8) + 0xd8);
}


// ====================================================================== //
// addr:      005fb594
// name:      EditorGetWorldViewerTopologyColor
// signature: DWS-native: procedure EditorGetWorldViewerTopologyColor(var r, g, b, a: Float)
// body_size: 127
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure EditorGetWorldViewerTopologyColor(var r, g, b, a: Float) */

void __stdcall EditorGetWorldViewerTopologyColor(float *r,float g,float b,float a)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *r = *(float *)(*(int *)(iVar1 + 0xd8) + 200);
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(undefined4 *)g = *(undefined4 *)(*(int *)(iVar1 + 0xd8) + 0xcc);
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(undefined4 *)b = *(undefined4 *)(*(int *)(iVar1 + 0xd8) + 0xd0);
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(undefined4 *)a = *(undefined4 *)(*(int *)(iVar1 + 0xd8) + 0xd4);
  return;
}


// ====================================================================== //
// addr:      005fb48c
// name:      EditorGetWorldViewerTopologyOffset
// signature: DWS-native: function EditorGetWorldViewerTopologyOffset: Float
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function EditorGetWorldViewerTopologyOffset: Float */

float __stdcall EditorGetWorldViewerTopologyOffset(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  return *(float *)(*(int *)(iVar1 + 0xd8) + 0xc4);
}


// ====================================================================== //
// addr:      005fb404
// name:      EditorGetWorldViewerTopologyVisible
// signature: DWS-native: function EditorGetWorldViewerTopologyVisible: Boolean
// body_size: 26
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function EditorGetWorldViewerTopologyVisible: Boolean */

bool __stdcall EditorGetWorldViewerTopologyVisible(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  return (bool)*(undefined1 *)(*(int *)(iVar1 + 0xd8) + 0xd9);
}


// ====================================================================== //
// addr:      005fb388
// name:      EditorGetWorldViewerVisible
// signature: DWS-native: function EditorGetWorldViewerVisible: Boolean
// body_size: 23
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function EditorGetWorldViewerVisible: Boolean */

bool __stdcall EditorGetWorldViewerVisible(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  return (bool)*(undefined1 *)(*(int *)(iVar1 + 0xd8) + 100);
}


// ====================================================================== //
// addr:      005faf54
// name:      EditorKeyboardType
// signature: DWS-native: procedure EditorKeyboardType(const avalue: String)
// body_size: 17
// callers (0): (none)
// callees (1): FUN_005f9f3c
// ====================================================================== //


/* DWS-native: procedure EditorKeyboardType(const avalue: String) */

void __stdcall EditorKeyboardType(char *avalue)

{
  FUN_005f9f3c(avalue,0);
  return;
}


// ====================================================================== //
// addr:      005fad10
// name:      EditorLoadMap
// signature: DWS-native: procedure EditorLoadMap(const sMap: String)
// body_size: 7
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure EditorLoadMap(const sMap: String) */

void __stdcall EditorLoadMap(char *sMap)

{
  return;
}


// ====================================================================== //
// addr:      005fade0
// name:      EditorMouseMove
// signature: DWS-native: procedure EditorMouseMove(x, y: Integer)
// body_size: 29
// callers (0): (none)
// callees (1): mouse_event
// ====================================================================== //


/* DWS-native: procedure EditorMouseMove(x, y: Integer) */

void __stdcall EditorMouseMove(int x,int y)

{
  mouse_event(0x8001,x,y,0,0);
  return;
}


// ====================================================================== //
// addr:      005fae00
// name:      EditorMousePress
// signature: DWS-native: procedure EditorMousePress(btn: Integer; press: Integer)
// body_size: 337
// callers (0): (none)
// callees (5): FUN_0047a1c4, FUN_0047a1d0, FUN_00496c34, FUN_004a6a5c, mouse_event
// ====================================================================== //


/* DWS-native: procedure EditorMousePress(btn: Integer; press: Integer) */

void __stdcall EditorMousePress(int btn,int press)

{
  DWORD dx;
  DWORD dy;
  undefined1 local_c [8];
  
  FUN_00496c34(*(undefined4 *)PTR_DAT_008fcc3c,local_c);
  FUN_0047a1d0(*(undefined4 *)PTR_DAT_008fcd5c);
  dx = FUN_004a6a5c();
  FUN_00496c34(*(undefined4 *)PTR_DAT_008fcc3c,local_c);
  FUN_0047a1c4(*(undefined4 *)PTR_DAT_008fcd5c);
  dy = FUN_004a6a5c();
  if (btn == 0) {
    if ((press == 0) || (press == 1)) {
      mouse_event(0x8002,dx,dy,0,0);
    }
    if ((press == 0) || (press == 2)) {
      mouse_event(0x8004,dx,dy,0,0);
    }
  }
  else if (btn == 1) {
    if ((press == 0) || (press == 1)) {
      mouse_event(0x8008,dx,dy,0,0);
    }
    if ((press == 0) || (press == 2)) {
      mouse_event(0x8010,dx,dy,0,0);
    }
  }
  else if (btn == 2) {
    if ((press == 0) || (press == 1)) {
      mouse_event(0x8020,dx,dy,0,0);
    }
    if ((press == 0) || (press == 2)) {
      mouse_event(0x8040,dx,dy,0,0);
    }
  }
  return;
}


// ====================================================================== //
// addr:      005fada8
// name:      EditorPlayerArmiesExportToFile
// signature: DWS-native: procedure EditorPlayerArmiesExportToFile(const cplayername, cfilename : String)
// body_size: 40
// callers (0): (none)
// callees (4): FUN_0078a1bc, FUN_0078f90c, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure EditorPlayerArmiesExportToFile(const cplayername, cfilename : String) */

void __stdcall EditorPlayerArmiesExportToFile(char *cplayername,char *cfilename)

{
  undefined4 uVar1;
  int iVar2;
  
  GetDMScriptRoot();
  uVar1 = GetPlayersCollection();
  iVar2 = FUN_0078f90c(uVar1,cplayername);
  if (iVar2 != 0) {
    FUN_0078a1bc(*(undefined4 *)(iVar2 + 0x68),cfilename);
  }
  return;
}


// ====================================================================== //
// addr:      005fad80
// name:      EditorPlayerArmiesImportFromFile
// signature: DWS-native: procedure EditorPlayerArmiesImportFromFile(const cplayername, cfilename : String)
// body_size: 40
// callers (0): (none)
// callees (4): FUN_0078a21c, FUN_0078f90c, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure EditorPlayerArmiesImportFromFile(const cplayername, cfilename : String) */

void __stdcall EditorPlayerArmiesImportFromFile(char *cplayername,char *cfilename)

{
  undefined4 uVar1;
  int iVar2;
  
  GetDMScriptRoot();
  uVar1 = GetPlayersCollection();
  iVar2 = FUN_0078f90c(uVar1,cplayername);
  if (iVar2 != 0) {
    FUN_0078a21c(*(undefined4 *)(iVar2 + 0x68),cfilename);
  }
  return;
}


// ====================================================================== //
// addr:      005fad58
// name:      EditorPlayerExportToFile
// signature: DWS-native: procedure EditorPlayerExportToFile(const cplayername, cfilename : String)
// body_size: 37
// callers (0): (none)
// callees (4): FUN_0078eec4, FUN_0078f90c, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure EditorPlayerExportToFile(const cplayername, cfilename : String) */

void __stdcall EditorPlayerExportToFile(char *cplayername,char *cfilename)

{
  undefined4 uVar1;
  int iVar2;
  
  GetDMScriptRoot();
  uVar1 = GetPlayersCollection();
  iVar2 = FUN_0078f90c(uVar1,cplayername);
  if (iVar2 != 0) {
    FUN_0078eec4(iVar2,cfilename);
  }
  return;
}


// ====================================================================== //
// addr:      005fad24
// name:      EditorPlayerImportFromFile
// signature: DWS-native: procedure EditorPlayerImportFromFile(const cplayername, cfilename : String)
// body_size: 50
// callers (0): (none)
// callees (5): FUN_0078edbc, FUN_0078ef14, FUN_0078f90c, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure EditorPlayerImportFromFile(const cplayername, cfilename : String) */

void __stdcall EditorPlayerImportFromFile(char *cplayername,char *cfilename)

{
  undefined4 uVar1;
  int iVar2;
  
  GetDMScriptRoot();
  uVar1 = GetPlayersCollection();
  iVar2 = FUN_0078f90c(uVar1,cplayername);
  if (iVar2 != 0) {
    FUN_0078edbc(iVar2);
    FUN_0078ef14(iVar2,cfilename);
  }
  return;
}


// ====================================================================== //
// addr:      005fb324
// name:      EditorProfManagerCreateProfiler
// signature: DWS-native: function EditorProfManagerCreateProfiler(const sname: String): Integer
// body_size: 20
// callers (0): (none)
// callees (2): FUN_005f0a7c, FUN_005f0cc0
// ====================================================================== //


/* DWS-native: function EditorProfManagerCreateProfiler(const sname: String): Integer */

int __stdcall EditorProfManagerCreateProfiler(char *sname)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = FUN_005f0a7c();
  iVar2 = FUN_005f0cc0(uVar1,sname);
  return iVar2;
}


// ====================================================================== //
// addr:      005fb338
// name:      EditorProfManagerDestroyProfiler
// signature: DWS-native: procedure EditorProfManagerDestroyProfiler(const sname: String)
// body_size: 25
// callers (0): (none)
// callees (3): FUN_00404574, FUN_005f0a7c, FUN_005f0d28
// ====================================================================== //


/* DWS-native: procedure EditorProfManagerDestroyProfiler(const sname: String) */

void __stdcall EditorProfManagerDestroyProfiler(char *sname)

{
  undefined4 uVar1;
  
  uVar1 = FUN_005f0a7c();
  FUN_005f0d28(uVar1,sname);
  FUN_00404574();
  return;
}


// ====================================================================== //
// addr:      005fb310
// name:      EditorProfManagerGetProfilerHandleByName
// signature: DWS-native: function EditorProfManagerGetProfilerHandleByName(const sname: String): Integer
// body_size: 20
// callers (0): (none)
// callees (2): FUN_005f0a7c, FUN_005f0d28
// ====================================================================== //


/* DWS-native: function EditorProfManagerGetProfilerHandleByName(const sname: String): Integer */

int __stdcall EditorProfManagerGetProfilerHandleByName(char *sname)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = FUN_005f0a7c();
  iVar2 = FUN_005f0d28(uVar1,sname);
  return iVar2;
}


// ====================================================================== //
// addr:      005fb304
// name:      EditorProfManagerShowReport
// signature: DWS-native: procedure EditorProfManagerShowReport
// body_size: 11
// callers (0): (none)
// callees (2): FUN_005f0a7c, FUN_005f0da0
// ====================================================================== //


/* DWS-native: procedure EditorProfManagerShowReport */

void __stdcall EditorProfManagerShowReport(void)

{
  FUN_005f0a7c();
  FUN_005f0da0();
  return;
}


// ====================================================================== //
// addr:      005fb2ec
// name:      EditorProfManagerStart
// signature: DWS-native: procedure EditorProfManagerStart
// body_size: 11
// callers (0): (none)
// callees (2): FUN_005f0a7c, FUN_005f1210
// ====================================================================== //


/* DWS-native: procedure EditorProfManagerStart */

void __stdcall EditorProfManagerStart(void)

{
  FUN_005f0a7c();
  FUN_005f1210();
  return;
}


// ====================================================================== //
// addr:      005fb2f8
// name:      EditorProfManagerStop
// signature: DWS-native: procedure EditorProfManagerStop
// body_size: 11
// callers (0): (none)
// callees (2): FUN_005f0a7c, FUN_005f1244
// ====================================================================== //


/* DWS-native: procedure EditorProfManagerStop */

void __stdcall EditorProfManagerStop(void)

{
  FUN_005f0a7c();
  FUN_005f1244();
  return;
}


// ====================================================================== //
// addr:      005fb354
// name:      EditorProfilerBegin
// signature: DWS-native: procedure EditorProfilerBegin(profhandle: Integer)
// body_size: 19
// callers (0): (none)
// callees (1): FUN_005f0a9c
// ====================================================================== //


/* DWS-native: procedure EditorProfilerBegin(profhandle: Integer) */

void __stdcall EditorProfilerBegin(int profhandle)

{
  if (profhandle != 0) {
    FUN_005f0a9c();
  }
  return;
}


// ====================================================================== //
// addr:      005fb368
// name:      EditorProfilerEnd
// signature: DWS-native: procedure EditorProfilerEnd(profhandle: Integer)
// body_size: 19
// callers (0): (none)
// callees (1): FUN_005f0ab0
// ====================================================================== //


/* DWS-native: procedure EditorProfilerEnd(profhandle: Integer) */

void __stdcall EditorProfilerEnd(int profhandle)

{
  if (profhandle != 0) {
    FUN_005f0ab0();
  }
  return;
}


// ====================================================================== //
// addr:      005fadd0
// name:      EditorRegisterMenu
// signature: DWS-native: procedure EditorRegisterMenu(const smenu: String; const sstate: String; const sshortcut: String)
// body_size: 7
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure EditorRegisterMenu(const smenu: String; const sstate: String; const
   sshortcut: String) */

void __stdcall EditorRegisterMenu(char *smenu,char *sstate,char *sshortcut)

{
  return;
}


// ====================================================================== //
// addr:      005fad18
// name:      EditorSaveMap
// signature: DWS-native: procedure EditorSaveMap
// body_size: 1
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure EditorSaveMap */

void __stdcall EditorSaveMap(void)

{
  return;
}


// ====================================================================== //
// addr:      005fad1c
// name:      EditorSaveMapAs
// signature: DWS-native: procedure EditorSaveMapAs(const map : String)
// body_size: 7
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure EditorSaveMapAs(const map : String) */

void __stdcall EditorSaveMapAs(char *map)

{
  return;
}


// ====================================================================== //
// addr:      005fb888
// name:      EditorSetWindowSize
// signature: DWS-native: procedure EditorSetWindowSize(left, top, width, height: Integer)
// body_size: 7
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure EditorSetWindowSize(left, top, width, height: Integer) */

void __stdcall EditorSetWindowSize(int left,int top,int width,int height)

{
  return;
}


// ====================================================================== //
// addr:      005fb554
// name:      EditorSetWorldViewerCollisionColor
// signature: DWS-native: procedure EditorSetWorldViewerCollisionColor(r, g, b, a: Float)
// body_size: 61
// callers (0): (none)
// callees (4): FUN_004a21e8, FUN_007101f0, FUN_00777604, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure EditorSetWorldViewerCollisionColor(r, g, b, a: Float) */

void __stdcall EditorSetWorldViewerCollisionColor(float r,float g,float b,float a)

{
  int iVar1;
  undefined4 in_ECX;
  undefined4 in_EDX;
  undefined1 *puVar2;
  undefined1 local_14 [16];
  
  FUN_004a21e8(local_14,in_EDX,in_ECX,a,b,g,r);
  puVar2 = local_14;
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00777604(*(undefined4 *)(iVar1 + 0xd8),puVar2);
  return;
}


// ====================================================================== //
// addr:      005fb468
// name:      EditorSetWorldViewerCollisionOffset
// signature: DWS-native: procedure EditorSetWorldViewerCollisionOffset(val: Float)
// body_size: 34
// callers (0): (none)
// callees (3): FUN_007101f0, FUN_007775f4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure EditorSetWorldViewerCollisionOffset(val: Float) */

void __stdcall EditorSetWorldViewerCollisionOffset(float val)

{
  int iVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 extraout_EDX;
  undefined4 extraout_EDX_00;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c),extraout_EDX,extraout_ECX,val);
  FUN_007775f4(*(undefined4 *)(iVar1 + 0xd8),extraout_EDX_00,extraout_ECX_00,val);
  return;
}


// ====================================================================== //
// addr:      005fb3e0
// name:      EditorSetWorldViewerCollisionVisible
// signature: DWS-native: procedure EditorSetWorldViewerCollisionVisible(val: Boolean)
// body_size: 35
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure EditorSetWorldViewerCollisionVisible(val: Boolean) */

void __stdcall EditorSetWorldViewerCollisionVisible(bool val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(bool *)(*(int *)(iVar1 + 0xd8) + 0xd8) = val;
  return;
}


// ====================================================================== //
// addr:      005fb614
// name:      EditorSetWorldViewerTopologyColor
// signature: DWS-native: procedure EditorSetWorldViewerTopologyColor(r, g, b, a: Float)
// body_size: 61
// callers (0): (none)
// callees (4): FUN_004a21e8, FUN_007101f0, FUN_00777634, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure EditorSetWorldViewerTopologyColor(r, g, b, a: Float) */

void __stdcall EditorSetWorldViewerTopologyColor(float r,float g,float b,float a)

{
  int iVar1;
  undefined4 in_ECX;
  undefined4 in_EDX;
  undefined1 *puVar2;
  undefined1 local_14 [16];
  
  FUN_004a21e8(local_14,in_EDX,in_ECX,a,b,g,r);
  puVar2 = local_14;
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00777634(*(undefined4 *)(iVar1 + 0xd8),puVar2);
  return;
}


// ====================================================================== //
// addr:      005fb4b0
// name:      EditorSetWorldViewerTopologyOffset
// signature: DWS-native: procedure EditorSetWorldViewerTopologyOffset(val: Float)
// body_size: 34
// callers (0): (none)
// callees (3): FUN_007101f0, FUN_00777624, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure EditorSetWorldViewerTopologyOffset(val: Float) */

void __stdcall EditorSetWorldViewerTopologyOffset(float val)

{
  int iVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 extraout_EDX;
  undefined4 extraout_EDX_00;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c),extraout_EDX,extraout_ECX,val);
  FUN_00777624(*(undefined4 *)(iVar1 + 0xd8),extraout_EDX_00,extraout_ECX_00,val);
  return;
}


// ====================================================================== //
// addr:      005fb420
// name:      EditorSetWorldViewerTopologyVisible
// signature: DWS-native: procedure EditorSetWorldViewerTopologyVisible(val: Boolean)
// body_size: 35
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure EditorSetWorldViewerTopologyVisible(val: Boolean) */

void __stdcall EditorSetWorldViewerTopologyVisible(bool val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(bool *)(*(int *)(iVar1 + 0xd8) + 0xd9) = val;
  return;
}


// ====================================================================== //
// addr:      005fb3a0
// name:      EditorSetWorldViewerVisible
// signature: DWS-native: procedure EditorSetWorldViewerVisible(val: Boolean)
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure EditorSetWorldViewerVisible(val: Boolean) */

void __stdcall EditorSetWorldViewerVisible(bool val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  (**(code **)(**(int **)(iVar1 + 0xd8) + 0x38))(*(int **)(iVar1 + 0xd8),val);
  return;
}


// ====================================================================== //
// addr:      005fb18c
// name:      EditorShowMessage
// signature: DWS-native: procedure EditorShowMessage(const smsg: String)
// body_size: 7
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure EditorShowMessage(const smsg: String) */

void __stdcall EditorShowMessage(char *smsg)

{
  return;
}


// ====================================================================== //
// addr:      005fb37c
// name:      EditorStartCapture
// signature: DWS-native: procedure EditorStartCapture
// body_size: 1
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure EditorStartCapture */

void __stdcall EditorStartCapture(void)

{
  return;
}


// ====================================================================== //
// addr:      005fb380
// name:      EditorStopCapture
// signature: DWS-native: procedure EditorStopCapture
// body_size: 1
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure EditorStopCapture */

void __stdcall EditorStopCapture(void)

{
  return;
}


// ====================================================================== //
// addr:      005fadd8
// name:      EditorUnRegisterMenu
// signature: DWS-native: procedure EditorUnRegisterMenu(const smenu: String)
// body_size: 7
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure EditorUnRegisterMenu(const smenu: String) */

void __stdcall EditorUnRegisterMenu(char *smenu)

{
  return;
}


// ====================================================================== //
// addr:      005fb268
// name:      GetEditorFormValue
// signature: DWS-native: function GetEditorFormValue(const skey: String): String
// body_size: 23
// callers (0): (none)
// callees (2): FUN_005fa61c, FUN_005face0
// ====================================================================== //


/* DWS-native: function GetEditorFormValue(const skey: String): String */

char * __stdcall GetEditorFormValue(char *skey)

{
  undefined4 uVar1;
  char *pcVar2;
  undefined4 in_stack_00000008;
  
  uVar1 = FUN_005face0();
  pcVar2 = (char *)FUN_005fa61c(uVar1,in_stack_00000008,skey);
  return pcVar2;
}


// ====================================================================== //
// addr:      006b467c
// name:      IsEditor
// signature: DWS-native: function IsEditor: Boolean
// body_size: 3
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function IsEditor: Boolean */

bool __stdcall IsEditor(void)

{
  return false;
}


// ====================================================================== //
// addr:      006b4684
// name:      IsEditorAIX
// signature: DWS-native: function IsEditorAIX: Boolean
// body_size: 3
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function IsEditorAIX: Boolean */

bool __stdcall IsEditorAIX(void)

{
  return false;
}


// ====================================================================== //
// addr:      005fb2bc
// name:      SetEditorControlValue
// signature: DWS-native: function SetEditorControlValue(const svalue: String): Boolean
// body_size: 24
// callers (0): (none)
// callees (2): FUN_005fac50, FUN_005face0
// ====================================================================== //


/* DWS-native: function SetEditorControlValue(const svalue: String): Boolean */

bool __stdcall SetEditorControlValue(char *svalue)

{
  FUN_005face0();
  FUN_005fac50();
  return true;
}


// ====================================================================== //
// addr:      005fb280
// name:      SetEditorCurrentControl
// signature: DWS-native: function SetEditorCurrentControl(const skey: String): Boolean
// body_size: 25
// callers (0): (none)
// callees (2): FUN_005fac34, FUN_005face0
// ====================================================================== //


/* DWS-native: function SetEditorCurrentControl(const skey: String): Boolean */

bool __stdcall SetEditorCurrentControl(char *skey)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = FUN_005face0();
  iVar2 = FUN_005fac34(uVar1,skey);
  return iVar2 != 0;
}


// ====================================================================== //
// addr:      005fb1fc
// name:      SetEditorFormButtonNames
// signature: DWS-native: procedure SetEditorFormButtonNames(const sok, scancel: String)
// body_size: 95
// callers (1): EditorFormClear
// callees (3): FUN_0048ba54, FUN_0048bb64, FUN_005face0
// ====================================================================== //


/* DWS-native: procedure SetEditorFormButtonNames(const sok, scancel: String) */

void __stdcall SetEditorFormButtonNames(char *sok,char *scancel)

{
  int iVar1;
  
  iVar1 = FUN_005face0();
  FUN_0048bb64(*(undefined4 *)(iVar1 + 0x2fc),sok);
  iVar1 = FUN_005face0();
  FUN_0048ba54(*(undefined4 *)(iVar1 + 0x2fc),sok != (char *)0x0);
  iVar1 = FUN_005face0();
  FUN_0048bb64(*(undefined4 *)(iVar1 + 0x300),scancel);
  iVar1 = FUN_005face0();
  FUN_0048ba54(*(undefined4 *)(iVar1 + 0x300),sok != (char *)0x0);
  return;
}


