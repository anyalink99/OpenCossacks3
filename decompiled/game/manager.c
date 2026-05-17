// =============================================================== //
// Bucket: game/manager
// Functions: 21
// =============================================================== //
//
// Table of contents:
//   ClearGameManagerPickedObjects                                @ 006aadb0  body=34, callers=0
//   DoGameManagerSelectionRebuildGUI                             @ 006b7f74  body=17, callers=0
//   GameManagerBeginSelection                                    @ 006ae584  body=17, callers=0
//   GameManagerCancelBrush                                       @ 006ae460  body=51, callers=0
//   GameManagerCancelSelection                                   @ 006ae55c  body=19, callers=0
//   GameManagerEndSelection                                      @ 006ae598  body=17, callers=0
//   GameManagerIsBrushMode                                       @ 006ae4c4  body=50, callers=1
//   GameManagerIsSelectionMode                                   @ 006ae570  body=19, callers=0
//   GameManagerIsStretchBrushMode                                @ 006ae494  body=48, callers=0
//   GameManagerStartBrush                                        @ 006ae4f8  body=35, callers=0
//   GameManagerStartSelection                                    @ 006ae538  body=33, callers=0
//   GetGameManagerPickingMode                                    @ 006ae5ac  body=32, callers=0
//   GetGameManagerRestrictSelection                              @ 006ae5cc  body=18, callers=0
//   GetGameManagerSelectionRebuildGUICommands                    @ 006b7f60  body=18, callers=0
//   GetGameManagerSelectionSettings                              @ 006b7edc  body=104, callers=0
//   GetGameManagerSelectionUseStep                               @ 006ae5fc  body=26, callers=0
//   SetGameManagerRestrictSelection                              @ 006ae5e0  body=27, callers=0
//   SetGameManagerSelectionRebuildGUICommands                    @ 006b7f44  body=27, callers=0
//   SetGameManagerSelectionSettings                              @ 006b7e7c  body=96, callers=0
//   SetGameManagerSelectionUseStep                               @ 006ae618  body=35, callers=0
//   SetGameManagerStretchTargetMode                              @ 006ae51c  body=26, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006aadb0
// name:      ClearGameManagerPickedObjects
// signature: DWS-native: procedure ClearGameManagerPickedObjects()
// body_size: 34
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ClearGameManagerPickedObjects() */

void __stdcall ClearGameManagerPickedObjects(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    (**(code **)(**(int **)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0xf0) + 0xc))();
  }
  return;
}


// ====================================================================== //
// addr:      006b7f74
// name:      DoGameManagerSelectionRebuildGUI
// signature: DWS-native: procedure DoGameManagerSelectionRebuildGUI()
// body_size: 17
// callers (0): (none)
// callees (2): FUN_00741c90, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure DoGameManagerSelectionRebuildGUI() */

void __stdcall DoGameManagerSelectionRebuildGUI(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00741c90(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x68));
  return;
}


// ====================================================================== //
// addr:      006ae584
// name:      GameManagerBeginSelection
// signature: DWS-native: procedure GameManagerBeginSelection
// body_size: 17
// callers (0): (none)
// callees (2): FUN_007425e0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameManagerBeginSelection */

void __stdcall GameManagerBeginSelection(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_007425e0(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x68));
  return;
}


// ====================================================================== //
// addr:      006ae460
// name:      GameManagerCancelBrush
// signature: DWS-native: procedure GameManagerCancelBrush
// body_size: 51
// callers (0): (none)
// callees (5): FUN_00742070, FUN_00742890, FUN_00795ccc, GameManagerIsBrushMode, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameManagerCancelBrush */

void __stdcall GameManagerCancelBrush(void)

{
  bool bVar1;
  int iVar2;
  undefined4 uVar3;
  
  bVar1 = GameManagerIsBrushMode();
  if (bVar1) {
    iVar2 = GetDMScriptRoot();
    uVar3 = FUN_00742070(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x68));
    FUN_00795ccc(uVar3,1);
  }
  iVar2 = GetDMScriptRoot();
  FUN_00742890(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x68),1);
  return;
}


// ====================================================================== //
// addr:      006ae55c
// name:      GameManagerCancelSelection
// signature: DWS-native: procedure GameManagerCancelSelection
// body_size: 19
// callers (0): (none)
// callees (2): FUN_00742628, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameManagerCancelSelection */

void __stdcall GameManagerCancelSelection(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00742628(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x68),1);
  return;
}


// ====================================================================== //
// addr:      006ae598
// name:      GameManagerEndSelection
// signature: DWS-native: procedure GameManagerEndSelection
// body_size: 17
// callers (0): (none)
// callees (2): FUN_00742600, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameManagerEndSelection */

void __stdcall GameManagerEndSelection(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00742600(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x68));
  return;
}


// ====================================================================== //
// addr:      006ae4c4
// name:      GameManagerIsBrushMode
// signature: DWS-native: function GameManagerIsBrushMode:Boolean
// body_size: 50
// callers (1): GameManagerCancelBrush
// callees (2): FUN_007415a0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GameManagerIsBrushMode:Boolean */

bool __stdcall GameManagerIsBrushMode(void)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  cVar1 = FUN_007415a0(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x68),2);
  if (cVar1 == '\0') {
    iVar2 = GetDMScriptRoot();
    cVar1 = FUN_007415a0(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x68),1);
    if (cVar1 == '\0') {
      return false;
    }
  }
  return true;
}


// ====================================================================== //
// addr:      006ae570
// name:      GameManagerIsSelectionMode
// signature: DWS-native: function GameManagerIsSelectionMode:Boolean
// body_size: 19
// callers (0): (none)
// callees (2): FUN_007415a0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GameManagerIsSelectionMode:Boolean */

bool __stdcall GameManagerIsSelectionMode(void)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  uVar1 = FUN_007415a0(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x68),3);
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006ae494
// name:      GameManagerIsStretchBrushMode
// signature: DWS-native: function GameManagerIsStretchBrushMode:Boolean
// body_size: 48
// callers (0): (none)
// callees (3): FUN_007415a0, FUN_00742a48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GameManagerIsStretchBrushMode:Boolean */

bool __stdcall GameManagerIsStretchBrushMode(void)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  cVar1 = FUN_007415a0(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x68),2);
  if (cVar1 != '\0') {
    iVar2 = GetDMScriptRoot();
    cVar1 = FUN_00742a48(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x68));
    if (cVar1 != '\0') {
      return true;
    }
  }
  return false;
}


// ====================================================================== //
// addr:      006ae4f8
// name:      GameManagerStartBrush
// signature: DWS-native: procedure GameManagerStartBrush
// body_size: 35
// callers (0): (none)
// callees (3): FUN_00742688, FUN_00742a2c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameManagerStartBrush */

void __stdcall GameManagerStartBrush(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00742a2c(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x68),0);
  iVar1 = GetDMScriptRoot();
  FUN_00742688(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x68));
  return;
}


// ====================================================================== //
// addr:      006ae538
// name:      GameManagerStartSelection
// signature: DWS-native: procedure GameManagerStartSelection(const smode: String)
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00742518, FUN_00846f5c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameManagerStartSelection(const smode: String) */

void __stdcall GameManagerStartSelection(char *smode)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = FUN_00846f5c(smode);
  iVar2 = GetDMScriptRoot();
  FUN_00742518(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x68),uVar1);
  return;
}


// ====================================================================== //
// addr:      006ae5ac
// name:      GetGameManagerPickingMode
// signature: DWS-native: function GetGameManagerPickingMode: String
// body_size: 32
// callers (0): (none)
// callees (2): FUN_00846f3c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameManagerPickingMode: String */

char * __stdcall GetGameManagerPickingMode(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = *(int *)(*(int *)(iVar1 + 0x4c) + 0x68);
  pcVar2 = (char *)FUN_00846f3c(CONCAT31((int3)((uint)iVar1 >> 8),*(undefined1 *)(iVar1 + 0x119)),
                                in_stack_00000004);
  return pcVar2;
}


// ====================================================================== //
// addr:      006ae5cc
// name:      GetGameManagerRestrictSelection
// signature: DWS-native: function GetGameManagerRestrictSelection(): boolean
// body_size: 18
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameManagerRestrictSelection(): boolean */

bool __stdcall GetGameManagerRestrictSelection(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x11b);
}


// ====================================================================== //
// addr:      006b7f60
// name:      GetGameManagerSelectionRebuildGUICommands
// signature: DWS-native: function GetGameManagerSelectionRebuildGUICommands(): Boolean
// body_size: 18
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameManagerSelectionRebuildGUICommands(): Boolean */

bool __stdcall GetGameManagerSelectionRebuildGUICommands(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 400);
}


// ====================================================================== //
// addr:      006b7edc
// name:      GetGameManagerSelectionSettings
// signature: DWS-native: procedure GetGameManagerSelectionSettings(var pickgroups, pickgamemanagerplayer, pickplayableObject, pickfrustum: Boolean)
// body_size: 104
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGameManagerSelectionSettings(var pickgroups, pickgamemanagerplayer,
   pickplayableObject, pickfrustum: Boolean) */

void __stdcall
GetGameManagerSelectionSettings
          (bool *pickgroups,bool pickgamemanagerplayer,bool pickplayableObject,bool pickfrustum)

{
  int iVar1;
  undefined3 in_stack_00000009;
  undefined3 in_stack_0000000d;
  undefined3 in_stack_00000011;
  
  iVar1 = GetDMScriptRoot();
  *pickgroups = *(bool *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0xf0) + 0x10);
  iVar1 = GetDMScriptRoot();
  *_pickgamemanagerplayer =
       *(undefined1 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0xf0) + 0x11);
  iVar1 = GetDMScriptRoot();
  *_pickplayableObject =
       *(undefined1 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0xf0) + 0x12);
  iVar1 = GetDMScriptRoot();
  *_pickfrustum = *(undefined1 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x11a);
  return;
}


// ====================================================================== //
// addr:      006ae5fc
// name:      GetGameManagerSelectionUseStep
// signature: DWS-native: function GetGameManagerSelectionUseStep(): boolean
// body_size: 26
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameManagerSelectionUseStep(): boolean */

bool __stdcall GetGameManagerSelectionUseStep(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  return (bool)*(undefined1 *)(*(int *)(iVar1 + 200) + 0xd0);
}


// ====================================================================== //
// addr:      006ae5e0
// name:      SetGameManagerRestrictSelection
// signature: DWS-native: procedure SetGameManagerRestrictSelection(value: boolean)
// body_size: 27
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameManagerRestrictSelection(value: boolean) */

void __stdcall SetGameManagerRestrictSelection(bool value)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x11b) = value;
  return;
}


// ====================================================================== //
// addr:      006b7f44
// name:      SetGameManagerSelectionRebuildGUICommands
// signature: DWS-native: procedure SetGameManagerSelectionRebuildGUICommands(const rebuild: Boolean)
// body_size: 27
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameManagerSelectionRebuildGUICommands(const rebuild: Boolean) */

void __stdcall SetGameManagerSelectionRebuildGUICommands(bool rebuild)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 400) = rebuild;
  return;
}


// ====================================================================== //
// addr:      006b7e7c
// name:      SetGameManagerSelectionSettings
// signature: DWS-native: procedure SetGameManagerSelectionSettings(const pickgroups, pickgamemanagerplayer, pickplayableObject, pickfrustum: Boolean)
// body_size: 96
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameManagerSelectionSettings(const pickgroups, pickgamemanagerplayer,
   pickplayableObject, pickfrustum: Boolean) */

void __stdcall
SetGameManagerSelectionSettings
          (bool pickgroups,bool pickgamemanagerplayer,bool pickplayableObject,bool pickfrustum)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0xf0) + 0x10) = pickgroups;
  iVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0xf0) + 0x11) = pickgamemanagerplayer
  ;
  iVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0xf0) + 0x12) = pickplayableObject;
  iVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x11a) = pickfrustum;
  return;
}


// ====================================================================== //
// addr:      006ae618
// name:      SetGameManagerSelectionUseStep
// signature: DWS-native: procedure SetGameManagerSelectionUseStep(value: boolean)
// body_size: 35
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameManagerSelectionUseStep(value: boolean) */

void __stdcall SetGameManagerSelectionUseStep(bool value)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(bool *)(*(int *)(iVar1 + 200) + 0xd0) = value;
  return;
}


// ====================================================================== //
// addr:      006ae51c
// name:      SetGameManagerStretchTargetMode
// signature: DWS-native: procedure SetGameManagerStretchTargetMode(btargetmode: Boolean)
// body_size: 26
// callers (0): (none)
// callees (2): FUN_00742a2c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameManagerStretchTargetMode(btargetmode: Boolean) */

void __stdcall SetGameManagerStretchTargetMode(bool btargetmode)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00742a2c(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x68),btargetmode);
  return;
}


