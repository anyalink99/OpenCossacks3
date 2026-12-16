// =============================================================== //
// Bucket: editor
// Functions: 72
// =============================================================== //
//
// Table of contents:
//   AddEditorControl                                             @ 005fb29c  body=32, c=0/2
//   AddEditorControlValue                                        @ 005fb2d4  body=24, c=0/2
//   AddEditorFormInput                                           @ 005fb194  body=27, c=0/2
//   EditorBrushAddTargetObject                                   @ 005fb828  body=31, c=0/3
//   EditorBrushClearTargetObjects                                @ 005fb810  body=22, c=0/3
//   EditorBrushGetMode                                           @ 005fb688  body=24, c=0/2
//   EditorBrushGetShowBoundingBox                                @ 005fb750  body=23, c=0/2
//   EditorBrushGetShowCustAABBinSP                               @ 005fb788  body=23, c=0/2
//   EditorBrushGetShowGroupTransform                             @ 005fb6e0  body=23, c=0/2
//   EditorBrushGetShowTerrainBrush                               @ 005fb7c0  body=23, c=0/2
//   EditorBrushGetShowTrackPoints                                @ 005fb7f8  body=23, c=0/2
//   EditorBrushGetShowWorldTransform                             @ 005fb718  body=23, c=0/2
//   EditorBrushGetVisible                                        @ 005fb654  body=20, c=0/2
//   EditorBrushIndexOfTargetObject                               @ 005fb868  body=31, c=0/3
//   EditorBrushRemoveTargetObject                                @ 005fb848  body=31, c=0/3
//   EditorBrushSetMode                                           @ 005fb6a0  body=32, c=0/2
//   EditorBrushSetShowBoundingBox                                @ 005fb730  body=32, c=0/2
//   EditorBrushSetShowCustAABBinSP                               @ 005fb768  body=32, c=0/2
//   EditorBrushSetShowGroupTransform                             @ 005fb6c0  body=32, c=0/2
//   EditorBrushSetShowTerrainBrush                               @ 005fb7a0  body=32, c=0/2
//   EditorBrushSetShowTrackPoints                                @ 005fb7d8  body=32, c=0/2
//   EditorBrushSetShowWorldTransform                             @ 005fb6f8  body=32, c=0/2
//   EditorBrushSetVisible                                        @ 005fb668  body=31, c=0/2
//   EditorExecuteMenu                                            @ 005fad04  body=9, c=0/0
//   EditorExecuteShortCut                                        @ 005faf68  body=532, c=0/6
//   EditorFormClear                                              @ 005fb1b0  body=45, c=0/4
//   EditorFormExecute                                            @ 005fb25c  body=11, c=0/2
//   EditorGetCaptureMode                                         @ 005fb384  body=1, c=0/0
//   EditorGetWorldViewerCollisionColor                           @ 005fb4d4  body=127, c=0/2
//   EditorGetWorldViewerCollisionOffset                          @ 005fb444  body=34, c=0/2
//   EditorGetWorldViewerCollisionVisible                         @ 005fb3c4  body=26, c=0/2
//   EditorGetWorldViewerTopologyColor                            @ 005fb594  body=127, c=0/2
//   EditorGetWorldViewerTopologyOffset                           @ 005fb48c  body=34, c=0/2
//   EditorGetWorldViewerTopologyVisible                          @ 005fb404  body=26, c=0/2
//   EditorGetWorldViewerVisible                                  @ 005fb388  body=23, c=0/2
//   EditorKeyboardType                                           @ 005faf54  body=17, c=0/1
//   EditorLoadMap                                                @ 005fad10  body=7, c=0/0
//   EditorMouseMove                                              @ 005fade0  body=29, c=0/1
//   EditorMousePress                                             @ 005fae00  body=337, c=0/5
//   EditorPlayerArmiesExportToFile                               @ 005fada8  body=40, c=0/4
//   EditorPlayerArmiesImportFromFile                             @ 005fad80  body=40, c=0/4
//   EditorPlayerExportToFile                                     @ 005fad58  body=37, c=0/4
//   EditorPlayerImportFromFile                                   @ 005fad24  body=50, c=0/5
//   EditorProfManagerCreateProfiler                              @ 005fb324  body=20, c=0/2
//   EditorProfManagerDestroyProfiler                             @ 005fb338  body=25, c=0/3
//   EditorProfManagerGetProfilerHandleByName                     @ 005fb310  body=20, c=0/2
//   EditorProfManagerShowReport                                  @ 005fb304  body=11, c=0/2
//   EditorProfManagerStart                                       @ 005fb2ec  body=11, c=0/2
//   EditorProfManagerStop                                        @ 005fb2f8  body=11, c=0/2
//   EditorProfilerBegin                                          @ 005fb354  body=19, c=0/1
//   EditorProfilerEnd                                            @ 005fb368  body=19, c=0/1
//   EditorRegisterMenu                                           @ 005fadd0  body=7, c=0/0
//   EditorSaveMap                                                @ 005fad18  body=1, c=0/0
//   EditorSaveMapAs                                              @ 005fad1c  body=7, c=0/0
//   EditorSetWindowSize                                          @ 005fb888  body=7, c=0/0
//   EditorSetWorldViewerCollisionColor                           @ 005fb554  body=61, c=0/4
//   EditorSetWorldViewerCollisionOffset                          @ 005fb468  body=34, c=0/3
//   EditorSetWorldViewerCollisionVisible                         @ 005fb3e0  body=35, c=0/2
//   EditorSetWorldViewerTopologyColor                            @ 005fb614  body=61, c=0/4
//   EditorSetWorldViewerTopologyOffset                           @ 005fb4b0  body=34, c=0/3
//   EditorSetWorldViewerTopologyVisible                          @ 005fb420  body=35, c=0/2
//   EditorSetWorldViewerVisible                                  @ 005fb3a0  body=34, c=0/2
//   EditorShowMessage                                            @ 005fb18c  body=7, c=0/0
//   EditorStartCapture                                           @ 005fb37c  body=1, c=0/0
//   EditorStopCapture                                            @ 005fb380  body=1, c=0/0
//   EditorUnRegisterMenu                                         @ 005fadd8  body=7, c=0/0
//   GetEditorFormValue                                           @ 005fb268  body=23, c=0/2
//   IsEditor                                                     @ 006b467c  body=3, c=0/0
//   IsEditorAIX                                                  @ 006b4684  body=3, c=0/0
//   SetEditorControlValue                                        @ 005fb2bc  body=24, c=0/2
//   SetEditorCurrentControl                                      @ 005fb280  body=25, c=0/2
//   SetEditorFormButtonNames                                     @ 005fb1fc  body=95, c=1/3
//
// =============================================================== //

// --- AddEditorControl  @005fb29c  body=32  c=0/2 ---
//   callees: FUN_005fa86c, FUN_005face0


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


// --- AddEditorControlValue  @005fb2d4  body=24  c=0/2 ---
//   callees: FUN_005fab9c, FUN_005face0


/* DWS-native: function AddEditorControlValue(const svalue: String): Boolean */

bool __stdcall AddEditorControlValue(char *svalue)

{
  FUN_005face0();
  FUN_005fab9c();
  return true;
}


// --- AddEditorFormInput  @005fb194  body=27  c=0/2 ---
//   callees: FUN_005fa5d8, FUN_005face0


/* DWS-native: procedure AddEditorFormInput(const skey: String; const slabel: String; const
   sdefault: String) */

void __stdcall AddEditorFormInput(char *skey,char *slabel,char *sdefault)

{
  undefined4 uVar1;
  
  uVar1 = FUN_005face0();
  FUN_005fa5d8(uVar1,skey,slabel,sdefault);
  return;
}


// --- EditorBrushAddTargetObject  @005fb828  body=31  c=0/3 ---
//   callees: FUN_0073e6c4, FUN_00743da8, GetDMScriptRoot


/* DWS-native: procedure EditorBrushAddTargetObject(const hnd: Integer) */

void __stdcall EditorBrushAddTargetObject(int hnd)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  
  pDVar1 = GetDMScriptRoot();
  uVar2 = FUN_0073e6c4(*(undefined4 *)&pDVar1->submanager->field_0x64);
  FUN_00743da8(uVar2,hnd);
  return;
}


// --- EditorBrushClearTargetObjects  @005fb810  body=22  c=0/3 ---
//   callees: FUN_0073e6c4, FUN_00743d9c, GetDMScriptRoot


/* DWS-native: procedure EditorBrushClearTargetObjects */

void __stdcall EditorBrushClearTargetObjects(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_0073e6c4(*(undefined4 *)&pDVar1->submanager->field_0x64);
  FUN_00743d9c();
  return;
}


// --- EditorBrushGetMode  @005fb688  body=24  c=0/2 ---
//   callees: FUN_0073e6c4, GetDMScriptRoot


/* DWS-native: function EditorBrushGetMode: Integer */

int __stdcall EditorBrushGetMode(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0073e6c4(*(undefined4 *)&pDVar1->submanager->field_0x64);
  return (uint)*(byte *)(iVar2 + 0x130);
}


// --- EditorBrushGetShowBoundingBox  @005fb750  body=23  c=0/2 ---
//   callees: FUN_0073e6c4, GetDMScriptRoot


/* DWS-native: function EditorBrushGetShowBoundingBox: Boolean */

bool __stdcall EditorBrushGetShowBoundingBox(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0073e6c4(*(undefined4 *)&pDVar1->submanager->field_0x64);
  return (bool)*(undefined1 *)(iVar2 + 0x210);
}


// --- EditorBrushGetShowCustAABBinSP  @005fb788  body=23  c=0/2 ---
//   callees: FUN_0073e6c4, GetDMScriptRoot


/* DWS-native: function EditorBrushGetShowCustAABBinSP: Boolean */

bool __stdcall EditorBrushGetShowCustAABBinSP(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0073e6c4(*(undefined4 *)&pDVar1->submanager->field_0x64);
  return (bool)*(undefined1 *)(iVar2 + 0x211);
}


// --- EditorBrushGetShowGroupTransform  @005fb6e0  body=23  c=0/2 ---
//   callees: FUN_0073e6c4, GetDMScriptRoot


/* DWS-native: function EditorBrushGetShowGroupTransform: Boolean */

bool __stdcall EditorBrushGetShowGroupTransform(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0073e6c4(*(undefined4 *)&pDVar1->submanager->field_0x64);
  return (bool)*(undefined1 *)(iVar2 + 0x131);
}


// --- EditorBrushGetShowTerrainBrush  @005fb7c0  body=23  c=0/2 ---
//   callees: FUN_0073e6c4, GetDMScriptRoot


/* DWS-native: function EditorBrushGetShowTerrainBrush: Boolean */

bool __stdcall EditorBrushGetShowTerrainBrush(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0073e6c4(*(undefined4 *)&pDVar1->submanager->field_0x64);
  return (bool)*(undefined1 *)(iVar2 + 0x218);
}


// --- EditorBrushGetShowTrackPoints  @005fb7f8  body=23  c=0/2 ---
//   callees: FUN_0073e6c4, GetDMScriptRoot


/* DWS-native: function EditorBrushGetShowTrackPoints: Boolean */

bool __stdcall EditorBrushGetShowTrackPoints(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0073e6c4(*(undefined4 *)&pDVar1->submanager->field_0x64);
  return (bool)*(undefined1 *)(iVar2 + 0x219);
}


// --- EditorBrushGetShowWorldTransform  @005fb718  body=23  c=0/2 ---
//   callees: FUN_0073e6c4, GetDMScriptRoot


/* DWS-native: function EditorBrushGetShowWorldTransform: Boolean */

bool __stdcall EditorBrushGetShowWorldTransform(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0073e6c4(*(undefined4 *)&pDVar1->submanager->field_0x64);
  return (bool)*(undefined1 *)(iVar2 + 0x132);
}


// --- EditorBrushGetVisible  @005fb654  body=20  c=0/2 ---
//   callees: FUN_0073e6c4, GetDMScriptRoot


/* DWS-native: function EditorBrushGetVisible: Boolean */

bool __stdcall EditorBrushGetVisible(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0073e6c4(*(undefined4 *)&pDVar1->submanager->field_0x64);
  return (bool)*(undefined1 *)(iVar2 + 100);
}


// --- EditorBrushIndexOfTargetObject  @005fb868  body=31  c=0/3 ---
//   callees: FUN_0073e6c4, FUN_00743de8, GetDMScriptRoot


/* DWS-native: function EditorBrushIndexOfTargetObject(const hnd: Integer): Integer */

int __stdcall EditorBrushIndexOfTargetObject(int hnd)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  uVar2 = FUN_0073e6c4(*(undefined4 *)&pDVar1->submanager->field_0x64);
  iVar3 = FUN_00743de8(uVar2,hnd);
  return iVar3;
}


// --- EditorBrushRemoveTargetObject  @005fb848  body=31  c=0/3 ---
//   callees: FUN_0073e6c4, FUN_00743e6c, GetDMScriptRoot


/* DWS-native: procedure EditorBrushRemoveTargetObject(const hnd: Integer) */

void __stdcall EditorBrushRemoveTargetObject(int hnd)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  
  pDVar1 = GetDMScriptRoot();
  uVar2 = FUN_0073e6c4(*(undefined4 *)&pDVar1->submanager->field_0x64);
  FUN_00743e6c(uVar2,hnd);
  return;
}


// --- EditorBrushSetMode  @005fb6a0  body=32  c=0/2 ---
//   callees: FUN_0073e6c4, GetDMScriptRoot


/* DWS-native: procedure EditorBrushSetMode(const val: Integer) */

void __stdcall EditorBrushSetMode(int val)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0073e6c4(*(undefined4 *)&pDVar1->submanager->field_0x64);
  *(undefined1 *)(iVar2 + 0x130) = (undefined1)val;
  return;
}


// --- EditorBrushSetShowBoundingBox  @005fb730  body=32  c=0/2 ---
//   callees: FUN_0073e6c4, GetDMScriptRoot


/* DWS-native: procedure EditorBrushSetShowBoundingBox(const val: Boolean) */

void __stdcall EditorBrushSetShowBoundingBox(bool val)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0073e6c4(*(undefined4 *)&pDVar1->submanager->field_0x64);
  *(bool *)(iVar2 + 0x210) = val;
  return;
}


// --- EditorBrushSetShowCustAABBinSP  @005fb768  body=32  c=0/2 ---
//   callees: FUN_0073e6c4, GetDMScriptRoot


/* DWS-native: procedure EditorBrushSetShowCustAABBinSP(const val: Boolean) */

void __stdcall EditorBrushSetShowCustAABBinSP(bool val)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0073e6c4(*(undefined4 *)&pDVar1->submanager->field_0x64);
  *(bool *)(iVar2 + 0x211) = val;
  return;
}


// --- EditorBrushSetShowGroupTransform  @005fb6c0  body=32  c=0/2 ---
//   callees: FUN_0073e6c4, GetDMScriptRoot


/* DWS-native: procedure EditorBrushSetShowGroupTransform(const val: Boolean) */

void __stdcall EditorBrushSetShowGroupTransform(bool val)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0073e6c4(*(undefined4 *)&pDVar1->submanager->field_0x64);
  *(bool *)(iVar2 + 0x131) = val;
  return;
}


// --- EditorBrushSetShowTerrainBrush  @005fb7a0  body=32  c=0/2 ---
//   callees: FUN_0073e6c4, GetDMScriptRoot


/* DWS-native: procedure EditorBrushSetShowTerrainBrush(const val: Boolean) */

void __stdcall EditorBrushSetShowTerrainBrush(bool val)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0073e6c4(*(undefined4 *)&pDVar1->submanager->field_0x64);
  *(bool *)(iVar2 + 0x218) = val;
  return;
}


// --- EditorBrushSetShowTrackPoints  @005fb7d8  body=32  c=0/2 ---
//   callees: FUN_0073e6c4, GetDMScriptRoot


/* DWS-native: procedure EditorBrushSetShowTrackPoints(const val: Boolean) */

void __stdcall EditorBrushSetShowTrackPoints(bool val)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0073e6c4(*(undefined4 *)&pDVar1->submanager->field_0x64);
  *(bool *)(iVar2 + 0x219) = val;
  return;
}


// --- EditorBrushSetShowWorldTransform  @005fb6f8  body=32  c=0/2 ---
//   callees: FUN_0073e6c4, GetDMScriptRoot


/* DWS-native: procedure EditorBrushSetShowWorldTransform(const val: Boolean) */

void __stdcall EditorBrushSetShowWorldTransform(bool val)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0073e6c4(*(undefined4 *)&pDVar1->submanager->field_0x64);
  *(bool *)(iVar2 + 0x132) = val;
  return;
}


// --- EditorBrushSetVisible  @005fb668  body=31  c=0/2 ---
//   callees: FUN_0073e6c4, GetDMScriptRoot


/* DWS-native: procedure EditorBrushSetVisible(const val: Boolean) */

void __stdcall EditorBrushSetVisible(bool val)

{
  DMScriptRoot *pDVar1;
  int *piVar2;
  
  pDVar1 = GetDMScriptRoot();
  piVar2 = (int *)FUN_0073e6c4(*(undefined4 *)&pDVar1->submanager->field_0x64);
  (**(code **)(*piVar2 + 0x38))(piVar2,val);
  return;
}


// --- EditorExecuteMenu  @005fad04  body=9  c=0/0 ---


/* DWS-native: function EditorExecuteMenu(const smenu: String):Boolean */

bool __stdcall EditorExecuteMenu(char *smenu)

{
  return false;
}


// --- EditorExecuteShortCut  @005faf68  body=532  c=0/6 ---
//   callees: FUN_004055e8, FUN_005a2340, FUN_005a261c, MapVirtualKeyA, _System_LStrClr, keybd_event


/* DWS-native: procedure EditorExecuteShortCut(const sshortcut: String) */

void __stdcall EditorExecuteShortCut(char *sshortcut)

{
  char cVar1;
  BYTE bVk;
  UINT UVar2;
  int *in_FS_OFFSET;
  DWORD DVar3;
  ULONG_PTR UVar4;
  int iStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  char *local_c;
  byte local_6;
  undefined1 local_5;
  
  puStack_18 = &stack0xfffffffc;
  local_c = (char *)0x0;
  puStack_1c = &LAB_005fb17c;
  iStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = (int)&iStack_20;
  cVar1 = FUN_005a261c(&PTR_LAB_005a21d0,sshortcut,&local_6);
  if (cVar1 != '\0') {
    UVar4 = 0;
    DVar3 = 2;
    UVar2 = MapVirtualKeyA(1,0);
    keybd_event('\x01',(BYTE)UVar2,DVar3,UVar4);
    UVar4 = 0;
    DVar3 = 2;
    UVar2 = MapVirtualKeyA(2,0);
    keybd_event('\x02',(BYTE)UVar2,DVar3,UVar4);
    UVar4 = 0;
    DVar3 = 2;
    UVar2 = MapVirtualKeyA(4,0);
    keybd_event('\x04',(BYTE)UVar2,DVar3,UVar4);
    UVar4 = 0;
    DVar3 = 2;
    UVar2 = MapVirtualKeyA(0x10,0);
    keybd_event('\x10',(BYTE)UVar2,DVar3,UVar4);
    UVar4 = 0;
    DVar3 = 2;
    UVar2 = MapVirtualKeyA(0x11,0);
    keybd_event('\x11',(BYTE)UVar2,DVar3,UVar4);
    UVar4 = 0;
    DVar3 = 2;
    UVar2 = MapVirtualKeyA(0x12,0);
    keybd_event('\x12',(BYTE)UVar2,DVar3,UVar4);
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
      UVar4 = 0;
      DVar3 = 2;
      UVar2 = MapVirtualKeyA(1,0);
      keybd_event('\x01',(BYTE)UVar2,DVar3,UVar4);
    }
    if ((local_6 & 0x10) != 0) {
      UVar4 = 0;
      DVar3 = 2;
      UVar2 = MapVirtualKeyA(2,0);
      keybd_event('\x02',(BYTE)UVar2,DVar3,UVar4);
    }
    if ((local_6 & 0x20) != 0) {
      UVar4 = 0;
      DVar3 = 2;
      UVar2 = MapVirtualKeyA(4,0);
      keybd_event('\x04',(BYTE)UVar2,DVar3,UVar4);
    }
    if ((local_6 & 1) != 0) {
      UVar4 = 0;
      DVar3 = 2;
      UVar2 = MapVirtualKeyA(0x10,0);
      keybd_event('\x10',(BYTE)UVar2,DVar3,UVar4);
    }
    if ((local_6 & 4) != 0) {
      UVar4 = 0;
      DVar3 = 2;
      UVar2 = MapVirtualKeyA(0x11,0);
      keybd_event('\x11',(BYTE)UVar2,DVar3,UVar4);
    }
    if ((local_6 & 2) != 0) {
      UVar4 = 0;
      DVar3 = 2;
      UVar2 = MapVirtualKeyA(0x12,0);
      keybd_event('\x12',(BYTE)UVar2,DVar3,UVar4);
    }
  }
  *in_FS_OFFSET = (int)&local_5;
  puStack_1c = &LAB_005fb183;
  iStack_20 = 0x5fb17b;
  _System_LStrClr(&local_c);
  return;
}


// --- EditorFormClear  @005fb1b0  body=45  c=0/4 ---
//   callees: FUN_0048bb64, FUN_005fa69c, FUN_005face0, SetEditorFormButtonNames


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


// --- EditorFormExecute  @005fb25c  body=11  c=0/2 ---
//   callees: FUN_005fa6c8, FUN_005face0


/* DWS-native: function EditorFormExecute: Boolean */

bool __stdcall EditorFormExecute(void)

{
  bool bVar1;
  
  FUN_005face0();
  bVar1 = (bool)FUN_005fa6c8();
  return bVar1;
}


// --- EditorGetCaptureMode  @005fb384  body=1  c=0/0 ---


/* DWS-native: function EditorGetCaptureMode : Integer */

int __stdcall EditorGetCaptureMode(void)

{
  int in_EAX;
  
  return in_EAX;
}


// --- EditorGetWorldViewerCollisionColor  @005fb4d4  body=127  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure EditorGetWorldViewerCollisionColor(var r, g, b, a: Float) */

void __stdcall EditorGetWorldViewerCollisionColor(float *r,float g,float b,float a)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  *r = *(float *)(*(int *)(puVar2 + 0xd8) + 0xb0);
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  *(undefined4 *)g = *(undefined4 *)(*(int *)(puVar2 + 0xd8) + 0xb4);
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  *(undefined4 *)b = *(undefined4 *)(*(int *)(puVar2 + 0xd8) + 0xb8);
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  *(undefined4 *)a = *(undefined4 *)(*(int *)(puVar2 + 0xd8) + 0xbc);
  return;
}


// --- EditorGetWorldViewerCollisionOffset  @005fb444  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: function EditorGetWorldViewerCollisionOffset: Float */

float __stdcall EditorGetWorldViewerCollisionOffset(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  return *(float *)(*(int *)(puVar2 + 0xd8) + 0xac);
}


// --- EditorGetWorldViewerCollisionVisible  @005fb3c4  body=26  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: function EditorGetWorldViewerCollisionVisible: Boolean */

bool __stdcall EditorGetWorldViewerCollisionVisible(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  return (bool)*(undefined1 *)(*(int *)(puVar2 + 0xd8) + 0xd8);
}


// --- EditorGetWorldViewerTopologyColor  @005fb594  body=127  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure EditorGetWorldViewerTopologyColor(var r, g, b, a: Float) */

void __stdcall EditorGetWorldViewerTopologyColor(float *r,float g,float b,float a)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  *r = *(float *)(*(int *)(puVar2 + 0xd8) + 200);
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  *(undefined4 *)g = *(undefined4 *)(*(int *)(puVar2 + 0xd8) + 0xcc);
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  *(undefined4 *)b = *(undefined4 *)(*(int *)(puVar2 + 0xd8) + 0xd0);
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  *(undefined4 *)a = *(undefined4 *)(*(int *)(puVar2 + 0xd8) + 0xd4);
  return;
}


// --- EditorGetWorldViewerTopologyOffset  @005fb48c  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: function EditorGetWorldViewerTopologyOffset: Float */

float __stdcall EditorGetWorldViewerTopologyOffset(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  return *(float *)(*(int *)(puVar2 + 0xd8) + 0xc4);
}


// --- EditorGetWorldViewerTopologyVisible  @005fb404  body=26  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: function EditorGetWorldViewerTopologyVisible: Boolean */

bool __stdcall EditorGetWorldViewerTopologyVisible(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  return (bool)*(undefined1 *)(*(int *)(puVar2 + 0xd8) + 0xd9);
}


// --- EditorGetWorldViewerVisible  @005fb388  body=23  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: function EditorGetWorldViewerVisible: Boolean */

bool __stdcall EditorGetWorldViewerVisible(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  return (bool)*(undefined1 *)(*(int *)(puVar2 + 0xd8) + 100);
}


// --- EditorKeyboardType  @005faf54  body=17  c=0/1 ---
//   callees: FUN_005f9f3c


/* DWS-native: procedure EditorKeyboardType(const avalue: String) */

void __stdcall EditorKeyboardType(char *avalue)

{
  FUN_005f9f3c(avalue,0);
  return;
}


// --- EditorLoadMap  @005fad10  body=7  c=0/0 ---


/* DWS-native: procedure EditorLoadMap(const sMap: String) */

void __stdcall EditorLoadMap(char *sMap)

{
  return;
}


// --- EditorMouseMove  @005fade0  body=29  c=0/1 ---
//   callees: mouse_event


/* DWS-native: procedure EditorMouseMove(x, y: Integer) */

void __stdcall EditorMouseMove(int x,int y)

{
  mouse_event(0x8001,x,y,0,0);
  return;
}


// --- EditorMousePress  @005fae00  body=337  c=0/5 ---
//   callees: FUN_0047a1c4, FUN_0047a1d0, FUN_00496c34, _System_RoundFloatToInt, mouse_event


/* DWS-native: procedure EditorMousePress(btn: Integer; press: Integer) */

void __stdcall EditorMousePress(int btn,int press)

{
  DWORD dx;
  DWORD dy;
  undefined1 local_c [8];
  
  FUN_00496c34(*(undefined4 *)PTR_DAT_008fcc3c,local_c);
  FUN_0047a1d0(*(undefined4 *)PTR_DAT_008fcd5c);
  dx = _System_RoundFloatToInt();
  FUN_00496c34(*(undefined4 *)PTR_DAT_008fcc3c,local_c);
  FUN_0047a1c4(*(undefined4 *)PTR_DAT_008fcd5c);
  dy = _System_RoundFloatToInt();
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


// --- EditorPlayerArmiesExportToFile  @005fada8  body=40  c=0/4 ---
//   callees: FUN_0078a1bc, GetDMScriptRoot, GetPlayersCollection, _PlayersCollection_FindByName


/* DWS-native: procedure EditorPlayerArmiesExportToFile(const cplayername, cfilename : String) */

void __stdcall EditorPlayerArmiesExportToFile(char *cplayername,char *cfilename)

{
  TGameSubManager *submanager;
  undefined *puVar1;
  int iVar2;
  
  submanager = (TGameSubManager *)GetDMScriptRoot();
  puVar1 = GetPlayersCollection(submanager);
  iVar2 = _PlayersCollection_FindByName(puVar1,cplayername);
  if (iVar2 != 0) {
    FUN_0078a1bc(*(undefined4 *)(iVar2 + 0x68),cfilename);
  }
  return;
}


// --- EditorPlayerArmiesImportFromFile  @005fad80  body=40  c=0/4 ---
//   callees: FUN_0078a21c, GetDMScriptRoot, GetPlayersCollection, _PlayersCollection_FindByName


/* DWS-native: procedure EditorPlayerArmiesImportFromFile(const cplayername, cfilename : String) */

void __stdcall EditorPlayerArmiesImportFromFile(char *cplayername,char *cfilename)

{
  TGameSubManager *submanager;
  undefined *puVar1;
  int iVar2;
  
  submanager = (TGameSubManager *)GetDMScriptRoot();
  puVar1 = GetPlayersCollection(submanager);
  iVar2 = _PlayersCollection_FindByName(puVar1,cplayername);
  if (iVar2 != 0) {
    FUN_0078a21c(*(undefined4 *)(iVar2 + 0x68),cfilename);
  }
  return;
}


// --- EditorPlayerExportToFile  @005fad58  body=37  c=0/4 ---
//   callees: FUN_0078eec4, GetDMScriptRoot, GetPlayersCollection, _PlayersCollection_FindByName


/* DWS-native: procedure EditorPlayerExportToFile(const cplayername, cfilename : String) */

void __stdcall EditorPlayerExportToFile(char *cplayername,char *cfilename)

{
  TGameSubManager *submanager;
  undefined *puVar1;
  int iVar2;
  
  submanager = (TGameSubManager *)GetDMScriptRoot();
  puVar1 = GetPlayersCollection(submanager);
  iVar2 = _PlayersCollection_FindByName(puVar1,cplayername);
  if (iVar2 != 0) {
    FUN_0078eec4(iVar2,cfilename);
  }
  return;
}


// --- EditorPlayerImportFromFile  @005fad24  body=50  c=0/5 ---
//   callees: FUN_0078edbc, FUN_0078ef14, GetDMScriptRoot, GetPlayersCollection, _PlayersCollection_FindByName


/* DWS-native: procedure EditorPlayerImportFromFile(const cplayername, cfilename : String) */

void __stdcall EditorPlayerImportFromFile(char *cplayername,char *cfilename)

{
  TGameSubManager *submanager;
  undefined *puVar1;
  int iVar2;
  
  submanager = (TGameSubManager *)GetDMScriptRoot();
  puVar1 = GetPlayersCollection(submanager);
  iVar2 = _PlayersCollection_FindByName(puVar1,cplayername);
  if (iVar2 != 0) {
    FUN_0078edbc(iVar2);
    FUN_0078ef14(iVar2,cfilename);
  }
  return;
}


// --- EditorProfManagerCreateProfiler  @005fb324  body=20  c=0/2 ---
//   callees: FUN_005f0a7c, FUN_005f0cc0


/* DWS-native: function EditorProfManagerCreateProfiler(const sname: String): Integer */

int __stdcall EditorProfManagerCreateProfiler(char *sname)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = FUN_005f0a7c();
  iVar2 = FUN_005f0cc0(uVar1,sname);
  return iVar2;
}


// --- EditorProfManagerDestroyProfiler  @005fb338  body=25  c=0/3 ---
//   callees: FUN_005f0a7c, FUN_005f0d28, _TObject_Free


/* DWS-native: procedure EditorProfManagerDestroyProfiler(const sname: String) */

void __stdcall EditorProfManagerDestroyProfiler(char *sname)

{
  undefined4 uVar1;
  undefined *obj;
  
  uVar1 = FUN_005f0a7c();
  obj = (undefined *)FUN_005f0d28(uVar1,sname);
  _TObject_Free(obj);
  return;
}


// --- EditorProfManagerGetProfilerHandleByName  @005fb310  body=20  c=0/2 ---
//   callees: FUN_005f0a7c, FUN_005f0d28


/* DWS-native: function EditorProfManagerGetProfilerHandleByName(const sname: String): Integer */

int __stdcall EditorProfManagerGetProfilerHandleByName(char *sname)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = FUN_005f0a7c();
  iVar2 = FUN_005f0d28(uVar1,sname);
  return iVar2;
}


// --- EditorProfManagerShowReport  @005fb304  body=11  c=0/2 ---
//   callees: FUN_005f0a7c, FUN_005f0da0


/* DWS-native: procedure EditorProfManagerShowReport */

void __stdcall EditorProfManagerShowReport(void)

{
  FUN_005f0a7c();
  FUN_005f0da0();
  return;
}


// --- EditorProfManagerStart  @005fb2ec  body=11  c=0/2 ---
//   callees: FUN_005f0a7c, FUN_005f1210


/* DWS-native: procedure EditorProfManagerStart */

void __stdcall EditorProfManagerStart(void)

{
  FUN_005f0a7c();
  FUN_005f1210();
  return;
}


// --- EditorProfManagerStop  @005fb2f8  body=11  c=0/2 ---
//   callees: FUN_005f0a7c, FUN_005f1244


/* DWS-native: procedure EditorProfManagerStop */

void __stdcall EditorProfManagerStop(void)

{
  FUN_005f0a7c();
  FUN_005f1244();
  return;
}


// --- EditorProfilerBegin  @005fb354  body=19  c=0/1 ---
//   callees: FUN_005f0a9c


/* DWS-native: procedure EditorProfilerBegin(profhandle: Integer) */

void __stdcall EditorProfilerBegin(int profhandle)

{
  if (profhandle != 0) {
    FUN_005f0a9c();
  }
  return;
}


// --- EditorProfilerEnd  @005fb368  body=19  c=0/1 ---
//   callees: FUN_005f0ab0


/* DWS-native: procedure EditorProfilerEnd(profhandle: Integer) */

void __stdcall EditorProfilerEnd(int profhandle)

{
  if (profhandle != 0) {
    FUN_005f0ab0();
  }
  return;
}


// --- EditorRegisterMenu  @005fadd0  body=7  c=0/0 ---


/* DWS-native: procedure EditorRegisterMenu(const smenu: String; const sstate: String; const
   sshortcut: String) */

void __stdcall EditorRegisterMenu(char *smenu,char *sstate,char *sshortcut)

{
  return;
}


// --- EditorSaveMap  @005fad18  body=1  c=0/0 ---


/* DWS-native: procedure EditorSaveMap */

void __stdcall EditorSaveMap(void)

{
  return;
}


// --- EditorSaveMapAs  @005fad1c  body=7  c=0/0 ---


/* DWS-native: procedure EditorSaveMapAs(const map : String) */

void __stdcall EditorSaveMapAs(char *map)

{
  return;
}


// --- EditorSetWindowSize  @005fb888  body=7  c=0/0 ---


/* DWS-native: procedure EditorSetWindowSize(left, top, width, height: Integer) */

void __stdcall EditorSetWindowSize(int left,int top,int width,int height)

{
  return;
}


// --- EditorSetWorldViewerCollisionColor  @005fb554  body=61  c=0/4 ---
//   callees: FUN_00777604, GetDMScriptRoot, GetUIRootManager, _Vector_Init4Reversed


/* DWS-native: procedure EditorSetWorldViewerCollisionColor(r, g, b, a: Float) */

void __stdcall EditorSetWorldViewerCollisionColor(float r,float g,float b,float a)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined4 in_ECX;
  undefined4 in_EDX;
  undefined1 *puVar3;
  undefined1 local_14 [16];
  
  _Vector_Init4Reversed(local_14,in_EDX,in_ECX,a,b,g,r);
  puVar3 = local_14;
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  FUN_00777604(*(undefined4 *)(puVar2 + 0xd8),puVar3);
  return;
}


// --- EditorSetWorldViewerCollisionOffset  @005fb468  body=34  c=0/3 ---
//   callees: FUN_007775f4, GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure EditorSetWorldViewerCollisionOffset(val: Float) */

void __stdcall EditorSetWorldViewerCollisionOffset(float val)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  FUN_007775f4(*(undefined4 *)(puVar2 + 0xd8),extraout_EDX,extraout_ECX,val);
  return;
}


// --- EditorSetWorldViewerCollisionVisible  @005fb3e0  body=35  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure EditorSetWorldViewerCollisionVisible(val: Boolean) */

void __stdcall EditorSetWorldViewerCollisionVisible(bool val)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  *(bool *)(*(int *)(puVar2 + 0xd8) + 0xd8) = val;
  return;
}


// --- EditorSetWorldViewerTopologyColor  @005fb614  body=61  c=0/4 ---
//   callees: FUN_00777634, GetDMScriptRoot, GetUIRootManager, _Vector_Init4Reversed


/* DWS-native: procedure EditorSetWorldViewerTopologyColor(r, g, b, a: Float) */

void __stdcall EditorSetWorldViewerTopologyColor(float r,float g,float b,float a)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined4 in_ECX;
  undefined4 in_EDX;
  undefined1 *puVar3;
  undefined1 local_14 [16];
  
  _Vector_Init4Reversed(local_14,in_EDX,in_ECX,a,b,g,r);
  puVar3 = local_14;
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  FUN_00777634(*(undefined4 *)(puVar2 + 0xd8),puVar3);
  return;
}


// --- EditorSetWorldViewerTopologyOffset  @005fb4b0  body=34  c=0/3 ---
//   callees: FUN_00777624, GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure EditorSetWorldViewerTopologyOffset(val: Float) */

void __stdcall EditorSetWorldViewerTopologyOffset(float val)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  FUN_00777624(*(undefined4 *)(puVar2 + 0xd8),extraout_EDX,extraout_ECX,val);
  return;
}


// --- EditorSetWorldViewerTopologyVisible  @005fb420  body=35  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure EditorSetWorldViewerTopologyVisible(val: Boolean) */

void __stdcall EditorSetWorldViewerTopologyVisible(bool val)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  *(bool *)(*(int *)(puVar2 + 0xd8) + 0xd9) = val;
  return;
}


// --- EditorSetWorldViewerVisible  @005fb3a0  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure EditorSetWorldViewerVisible(val: Boolean) */

void __stdcall EditorSetWorldViewerVisible(bool val)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  (**(code **)(**(int **)(puVar2 + 0xd8) + 0x38))(*(int **)(puVar2 + 0xd8),val);
  return;
}


// --- EditorShowMessage  @005fb18c  body=7  c=0/0 ---


/* DWS-native: procedure EditorShowMessage(const smsg: String) */

void __stdcall EditorShowMessage(char *smsg)

{
  return;
}


// --- EditorStartCapture  @005fb37c  body=1  c=0/0 ---


/* DWS-native: procedure EditorStartCapture */

void __stdcall EditorStartCapture(void)

{
  return;
}


// --- EditorStopCapture  @005fb380  body=1  c=0/0 ---


/* DWS-native: procedure EditorStopCapture */

void __stdcall EditorStopCapture(void)

{
  return;
}


// --- EditorUnRegisterMenu  @005fadd8  body=7  c=0/0 ---


/* DWS-native: procedure EditorUnRegisterMenu(const smenu: String) */

void __stdcall EditorUnRegisterMenu(char *smenu)

{
  return;
}


// --- GetEditorFormValue  @005fb268  body=23  c=0/2 ---
//   callees: FUN_005fa61c, FUN_005face0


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


// --- IsEditor  @006b467c  body=3  c=0/0 ---


/* DWS-native: function IsEditor: Boolean */

bool __stdcall IsEditor(void)

{
  return false;
}


// --- IsEditorAIX  @006b4684  body=3  c=0/0 ---


/* DWS-native: function IsEditorAIX: Boolean */

bool __stdcall IsEditorAIX(void)

{
  return false;
}


// --- SetEditorControlValue  @005fb2bc  body=24  c=0/2 ---
//   callees: FUN_005fac50, FUN_005face0


/* DWS-native: function SetEditorControlValue(const svalue: String): Boolean */

bool __stdcall SetEditorControlValue(char *svalue)

{
  FUN_005face0();
  FUN_005fac50();
  return true;
}


// --- SetEditorCurrentControl  @005fb280  body=25  c=0/2 ---
//   callees: FUN_005fac34, FUN_005face0


/* DWS-native: function SetEditorCurrentControl(const skey: String): Boolean */

bool __stdcall SetEditorCurrentControl(char *skey)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = FUN_005face0();
  iVar2 = FUN_005fac34(uVar1,skey);
  return iVar2 != 0;
}


// --- SetEditorFormButtonNames  @005fb1fc  body=95  c=1/3 ---
//   callees: FUN_0048ba54, FUN_0048bb64, FUN_005face0
//   callers: EditorFormClear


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


