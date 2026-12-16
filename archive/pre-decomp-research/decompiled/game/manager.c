// =============================================================== //
// Bucket: game/manager
// Functions: 21
// =============================================================== //
//
// Table of contents:
//   ClearGameManagerPickedObjects                                @ 006aadb0  body=34, c=0/1
//   DoGameManagerSelectionRebuildGUI                             @ 006b7f74  body=17, c=0/2
//   GameManagerBeginSelection                                    @ 006ae584  body=17, c=0/2
//   GameManagerCancelBrush                                       @ 006ae460  body=51, c=0/5
//   GameManagerCancelSelection                                   @ 006ae55c  body=19, c=0/2
//   GameManagerEndSelection                                      @ 006ae598  body=17, c=0/2
//   GameManagerIsBrushMode                                       @ 006ae4c4  body=50, c=1/2
//   GameManagerIsSelectionMode                                   @ 006ae570  body=19, c=0/2
//   GameManagerIsStretchBrushMode                                @ 006ae494  body=48, c=0/3
//   GameManagerStartBrush                                        @ 006ae4f8  body=35, c=0/3
//   GameManagerStartSelection                                    @ 006ae538  body=33, c=0/3
//   GetGameManagerPickingMode                                    @ 006ae5ac  body=32, c=0/2
//   GetGameManagerRestrictSelection                              @ 006ae5cc  body=18, c=0/1
//   GetGameManagerSelectionRebuildGUICommands                    @ 006b7f60  body=18, c=0/1
//   GetGameManagerSelectionSettings                              @ 006b7edc  body=104, c=0/1
//   GetGameManagerSelectionUseStep                               @ 006ae5fc  body=26, c=0/2
//   SetGameManagerRestrictSelection                              @ 006ae5e0  body=27, c=0/1
//   SetGameManagerSelectionRebuildGUICommands                    @ 006b7f44  body=27, c=0/1
//   SetGameManagerSelectionSettings                              @ 006b7e7c  body=96, c=0/1
//   SetGameManagerSelectionUseStep                               @ 006ae618  body=35, c=0/2
//   SetGameManagerStretchTargetMode                              @ 006ae51c  body=26, c=0/2
//
// =============================================================== //

// --- ClearGameManagerPickedObjects  @006aadb0  body=34  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure ClearGameManagerPickedObjects() */

void __stdcall ClearGameManagerPickedObjects(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    (**(code **)(**(int **)(*(int *)&pDVar1->submanager->field_0x68 + 0xf0) + 0xc))();
  }
  return;
}


// --- DoGameManagerSelectionRebuildGUI  @006b7f74  body=17  c=0/2 ---
//   callees: FUN_00741c90, GetDMScriptRoot


/* DWS-native: procedure DoGameManagerSelectionRebuildGUI() */

void __stdcall DoGameManagerSelectionRebuildGUI(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_00741c90(*(undefined4 *)&pDVar1->submanager->field_0x68);
  return;
}


// --- GameManagerBeginSelection  @006ae584  body=17  c=0/2 ---
//   callees: FUN_007425e0, GetDMScriptRoot


/* DWS-native: procedure GameManagerBeginSelection */

void __stdcall GameManagerBeginSelection(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_007425e0(*(undefined4 *)&pDVar1->submanager->field_0x68);
  return;
}


// --- GameManagerCancelBrush  @006ae460  body=51  c=0/5 ---
//   callees: FUN_00742070, FUN_00742890, FUN_00795ccc, GameManagerIsBrushMode, GetDMScriptRoot


/* DWS-native: procedure GameManagerCancelBrush */

void __stdcall GameManagerCancelBrush(void)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined4 uVar3;
  
  bVar1 = GameManagerIsBrushMode();
  if (bVar1) {
    pDVar2 = GetDMScriptRoot();
    uVar3 = FUN_00742070(*(undefined4 *)&pDVar2->submanager->field_0x68);
    FUN_00795ccc(uVar3,1);
  }
  pDVar2 = GetDMScriptRoot();
  FUN_00742890(*(undefined4 *)&pDVar2->submanager->field_0x68,1);
  return;
}


// --- GameManagerCancelSelection  @006ae55c  body=19  c=0/2 ---
//   callees: FUN_00742628, GetDMScriptRoot


/* DWS-native: procedure GameManagerCancelSelection */

void __stdcall GameManagerCancelSelection(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_00742628(*(undefined4 *)&pDVar1->submanager->field_0x68,1);
  return;
}


// --- GameManagerEndSelection  @006ae598  body=17  c=0/2 ---
//   callees: FUN_00742600, GetDMScriptRoot


/* DWS-native: procedure GameManagerEndSelection */

void __stdcall GameManagerEndSelection(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_00742600(*(undefined4 *)&pDVar1->submanager->field_0x68);
  return;
}


// --- GameManagerIsBrushMode  @006ae4c4  body=50  c=1/2 ---
//   callees: FUN_007415a0, GetDMScriptRoot
//   callers: GameManagerCancelBrush


/* DWS-native: function GameManagerIsBrushMode:Boolean */

bool __stdcall GameManagerIsBrushMode(void)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  cVar1 = FUN_007415a0(*(undefined4 *)&pDVar2->submanager->field_0x68,2);
  if (cVar1 == '\0') {
    pDVar2 = GetDMScriptRoot();
    cVar1 = FUN_007415a0(*(undefined4 *)&pDVar2->submanager->field_0x68,1);
    if (cVar1 == '\0') {
      return false;
    }
  }
  return true;
}


// --- GameManagerIsSelectionMode  @006ae570  body=19  c=0/2 ---
//   callees: FUN_007415a0, GetDMScriptRoot


/* DWS-native: function GameManagerIsSelectionMode:Boolean */

bool __stdcall GameManagerIsSelectionMode(void)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  uVar1 = FUN_007415a0(*(undefined4 *)&pDVar2->submanager->field_0x68,3);
  return (bool)uVar1;
}


// --- GameManagerIsStretchBrushMode  @006ae494  body=48  c=0/3 ---
//   callees: FUN_007415a0, FUN_00742a48, GetDMScriptRoot


/* DWS-native: function GameManagerIsStretchBrushMode:Boolean */

bool __stdcall GameManagerIsStretchBrushMode(void)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  cVar1 = FUN_007415a0(*(undefined4 *)&pDVar2->submanager->field_0x68,2);
  if (cVar1 != '\0') {
    pDVar2 = GetDMScriptRoot();
    cVar1 = FUN_00742a48(*(undefined4 *)&pDVar2->submanager->field_0x68);
    if (cVar1 != '\0') {
      return true;
    }
  }
  return false;
}


// --- GameManagerStartBrush  @006ae4f8  body=35  c=0/3 ---
//   callees: FUN_00742688, FUN_00742a2c, GetDMScriptRoot


/* DWS-native: procedure GameManagerStartBrush */

void __stdcall GameManagerStartBrush(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_00742a2c(*(undefined4 *)&pDVar1->submanager->field_0x68,0);
  pDVar1 = GetDMScriptRoot();
  FUN_00742688(*(undefined4 *)&pDVar1->submanager->field_0x68);
  return;
}


// --- GameManagerStartSelection  @006ae538  body=33  c=0/3 ---
//   callees: FUN_00742518, FUN_00846f5c, GetDMScriptRoot


/* DWS-native: procedure GameManagerStartSelection(const smode: String) */

void __stdcall GameManagerStartSelection(char *smode)

{
  undefined4 uVar1;
  DMScriptRoot *pDVar2;
  
  uVar1 = FUN_00846f5c(smode);
  pDVar2 = GetDMScriptRoot();
  FUN_00742518(*(undefined4 *)&pDVar2->submanager->field_0x68,uVar1);
  return;
}


// --- GetGameManagerPickingMode  @006ae5ac  body=32  c=0/2 ---
//   callees: FUN_00846f3c, GetDMScriptRoot


/* DWS-native: function GetGameManagerPickingMode: String */

char * __stdcall GetGameManagerPickingMode(void)

{
  int iVar1;
  DMScriptRoot *pDVar2;
  char *pcVar3;
  undefined4 in_stack_00000004;
  
  pDVar2 = GetDMScriptRoot();
  iVar1 = *(int *)&pDVar2->submanager->field_0x68;
  pcVar3 = (char *)FUN_00846f3c(CONCAT31((int3)((uint)iVar1 >> 8),*(undefined1 *)(iVar1 + 0x119)),
                                in_stack_00000004);
  return pcVar3;
}


// --- GetGameManagerRestrictSelection  @006ae5cc  body=18  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetGameManagerRestrictSelection(): boolean */

bool __stdcall GetGameManagerRestrictSelection(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)&pDVar1->submanager->field_0x68 + 0x11b);
}


// --- GetGameManagerSelectionRebuildGUICommands  @006b7f60  body=18  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetGameManagerSelectionRebuildGUICommands(): Boolean */

bool __stdcall GetGameManagerSelectionRebuildGUICommands(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)&pDVar1->submanager->field_0x68 + 400);
}


// --- GetGameManagerSelectionSettings  @006b7edc  body=104  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure GetGameManagerSelectionSettings(var pickgroups, pickgamemanagerplayer,
   pickplayableObject, pickfrustum: Boolean) */

void __stdcall
GetGameManagerSelectionSettings
          (bool *pickgroups,bool pickgamemanagerplayer,bool pickplayableObject,bool pickfrustum)

{
  DMScriptRoot *pDVar1;
  undefined3 in_stack_00000009;
  undefined3 in_stack_0000000d;
  undefined3 in_stack_00000011;
  
  pDVar1 = GetDMScriptRoot();
  *pickgroups = *(bool *)(*(int *)(*(int *)&pDVar1->submanager->field_0x68 + 0xf0) + 0x10);
  pDVar1 = GetDMScriptRoot();
  *_pickgamemanagerplayer =
       *(undefined1 *)(*(int *)(*(int *)&pDVar1->submanager->field_0x68 + 0xf0) + 0x11);
  pDVar1 = GetDMScriptRoot();
  *_pickplayableObject =
       *(undefined1 *)(*(int *)(*(int *)&pDVar1->submanager->field_0x68 + 0xf0) + 0x12);
  pDVar1 = GetDMScriptRoot();
  *_pickfrustum = *(undefined1 *)(*(int *)&pDVar1->submanager->field_0x68 + 0x11a);
  return;
}


// --- GetGameManagerSelectionUseStep  @006ae5fc  body=26  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: function GetGameManagerSelectionUseStep(): boolean */

bool __stdcall GetGameManagerSelectionUseStep(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  return (bool)*(undefined1 *)(*(int *)(puVar2 + 200) + 0xd0);
}


// --- SetGameManagerRestrictSelection  @006ae5e0  body=27  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure SetGameManagerRestrictSelection(value: boolean) */

void __stdcall SetGameManagerRestrictSelection(bool value)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)&pDVar1->submanager->field_0x68 + 0x11b) = value;
  return;
}


// --- SetGameManagerSelectionRebuildGUICommands  @006b7f44  body=27  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure SetGameManagerSelectionRebuildGUICommands(const rebuild: Boolean) */

void __stdcall SetGameManagerSelectionRebuildGUICommands(bool rebuild)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)&pDVar1->submanager->field_0x68 + 400) = rebuild;
  return;
}


// --- SetGameManagerSelectionSettings  @006b7e7c  body=96  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure SetGameManagerSelectionSettings(const pickgroups, pickgamemanagerplayer,
   pickplayableObject, pickfrustum: Boolean) */

void __stdcall
SetGameManagerSelectionSettings
          (bool pickgroups,bool pickgamemanagerplayer,bool pickplayableObject,bool pickfrustum)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)(*(int *)&pDVar1->submanager->field_0x68 + 0xf0) + 0x10) = pickgroups;
  pDVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)(*(int *)&pDVar1->submanager->field_0x68 + 0xf0) + 0x11) = pickgamemanagerplayer
  ;
  pDVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)(*(int *)&pDVar1->submanager->field_0x68 + 0xf0) + 0x12) = pickplayableObject;
  pDVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)&pDVar1->submanager->field_0x68 + 0x11a) = pickfrustum;
  return;
}


// --- SetGameManagerSelectionUseStep  @006ae618  body=35  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure SetGameManagerSelectionUseStep(value: boolean) */

void __stdcall SetGameManagerSelectionUseStep(bool value)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  *(bool *)(*(int *)(puVar2 + 200) + 0xd0) = value;
  return;
}


// --- SetGameManagerStretchTargetMode  @006ae51c  body=26  c=0/2 ---
//   callees: FUN_00742a2c, GetDMScriptRoot


/* DWS-native: procedure SetGameManagerStretchTargetMode(btargetmode: Boolean) */

void __stdcall SetGameManagerStretchTargetMode(bool btargetmode)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_00742a2c(*(undefined4 *)&pDVar1->submanager->field_0x68,btargetmode);
  return;
}


