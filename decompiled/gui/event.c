// =============================================================== //
// Bucket: gui/event
// Functions: 70
// =============================================================== //
//
// Table of contents:
//   GUIEventAccepted                                             @ 0067dc08  body=48, callers=0
//   GUIEventInfo                                                 @ 0067dc6c  body=44, callers=0
//   GUIEventSender                                               @ 0067dc98  body=20, callers=0
//   GUIEventToInherited                                          @ 0067dbd4  body=52, callers=0
//   GUIEventToParent                                             @ 0067dba0  body=52, callers=0
//   GetGUIEventMouseWheelDelta                                   @ 0067de00  body=20, callers=0
//   GetGUIEventStateOnAfterFullLoadMap                           @ 0067c0a4  body=34, callers=0
//   GetGUIEventStateOnAfterLoadMap                               @ 0067c080  body=34, callers=0
//   GetGUIEventStateOnAfterSaveMap                               @ 0067c0ec  body=34, callers=0
//   GetGUIEventStateOnBeforeCmdExecute                           @ 0067bf3c  body=34, callers=0
//   GetGUIEventStateOnBeforeLoadMap                              @ 0067c05c  body=34, callers=0
//   GetGUIEventStateOnBeforeSaveMap                              @ 0067c0c8  body=34, callers=0
//   GetGUIEventStateOnBeginSelection                             @ 0067be88  body=34, callers=0
//   GetGUIEventStateOnCameraDistance                             @ 0067bef4  body=34, callers=0
//   GetGUIEventStateOnCameraRotate                               @ 0067bed0  body=34, callers=0
//   GetGUIEventStateOnChange                                     @ 0067bff0  body=34, callers=0
//   GetGUIEventStateOnClickGUI                                   @ 0067bd68  body=34, callers=0
//   GetGUIEventStateOnCmdExecute                                 @ 0067bf18  body=34, callers=0
//   GetGUIEventStateOnCreateGUI                                  @ 0067bcb4  body=34, callers=0
//   GetGUIEventStateOnDestroyGUI                                 @ 0067bcd8  body=34, callers=0
//   GetGUIEventStateOnEndSelection                               @ 0067beac  body=34, callers=0
//   GetGUIEventStateOnGUIHookEvent                               @ 0067c038  body=34, callers=0
//   GetGUIEventStateOnHintGUI                                    @ 0067be40  body=34, callers=0
//   GetGUIEventStateOnKeyDown                                    @ 0067bfcc  body=34, callers=0
//   GetGUIEventStateOnLanChange                                  @ 0067c014  body=34, callers=0
//   GetGUIEventStateOnMouseDown                                  @ 0067bdf8  body=34, callers=0
//   GetGUIEventStateOnMouseEnterGUI                              @ 0067bd8c  body=34, callers=0
//   GetGUIEventStateOnMouseLeaveGUI                              @ 0067bdb0  body=34, callers=0
//   GetGUIEventStateOnMouseMove                                  @ 0067bdd4  body=34, callers=0
//   GetGUIEventStateOnMouseUp                                    @ 0067be1c  body=34, callers=0
//   GetGUIEventStateOnMouseWheel                                 @ 0067ddb8  body=34, callers=0
//   GetGUIEventStateOnPressGUI                                   @ 0067bd20  body=34, callers=0
//   GetGUIEventStateOnPressMiniMap                               @ 0067bf84  body=34, callers=0
//   GetGUIEventStateOnProcessSelection                           @ 0067be64  body=34, callers=0
//   GetGUIEventStateOnProgressGUI                                @ 0067bf60  body=34, callers=0
//   GetGUIEventStateOnResizeGUI                                  @ 0067bfa8  body=34, callers=0
//   GetGUIEventStateOnUnPressGUI                                 @ 0067bd44  body=34, callers=0
//   GetGUIEventStateOnUpdateGUI                                  @ 0067bcfc  body=34, callers=0
//   SetGUIEventStateOnAfterFullLoadMap                           @ 0067c500  body=33, callers=0
//   SetGUIEventStateOnAfterLoadMap                               @ 0067c4dc  body=33, callers=0
//   SetGUIEventStateOnAfterSaveMap                               @ 0067c548  body=33, callers=0
//   SetGUIEventStateOnBeforeCmdExecute                           @ 0067c398  body=33, callers=0
//   SetGUIEventStateOnBeforeLoadMap                              @ 0067c4b8  body=33, callers=0
//   SetGUIEventStateOnBeforeSaveMap                              @ 0067c524  body=33, callers=0
//   SetGUIEventStateOnBeginSelection                             @ 0067c2e4  body=33, callers=0
//   SetGUIEventStateOnCameraDistance                             @ 0067c350  body=33, callers=0
//   SetGUIEventStateOnCameraRotate                               @ 0067c32c  body=33, callers=0
//   SetGUIEventStateOnChange                                     @ 0067c44c  body=33, callers=0
//   SetGUIEventStateOnClickGUI                                   @ 0067c1c4  body=33, callers=0
//   SetGUIEventStateOnCmdExecute                                 @ 0067c374  body=33, callers=0
//   SetGUIEventStateOnCreateGUI                                  @ 0067c110  body=33, callers=0
//   SetGUIEventStateOnDestroyGUI                                 @ 0067c134  body=33, callers=0
//   SetGUIEventStateOnEndSelection                               @ 0067c308  body=33, callers=0
//   SetGUIEventStateOnGUIHookEvent                               @ 0067c494  body=33, callers=0
//   SetGUIEventStateOnHintGUI                                    @ 0067c29c  body=33, callers=0
//   SetGUIEventStateOnKeyDown                                    @ 0067c428  body=33, callers=0
//   SetGUIEventStateOnLanChange                                  @ 0067c470  body=33, callers=0
//   SetGUIEventStateOnMouseDown                                  @ 0067c254  body=33, callers=0
//   SetGUIEventStateOnMouseEnterGUI                              @ 0067c1e8  body=33, callers=0
//   SetGUIEventStateOnMouseLeaveGUI                              @ 0067c20c  body=33, callers=0
//   SetGUIEventStateOnMouseMove                                  @ 0067c230  body=33, callers=0
//   SetGUIEventStateOnMouseUp                                    @ 0067c278  body=33, callers=0
//   SetGUIEventStateOnMouseWheel                                 @ 0067dddc  body=33, callers=0
//   SetGUIEventStateOnPressGUI                                   @ 0067c17c  body=33, callers=0
//   SetGUIEventStateOnPressMiniMap                               @ 0067c3e0  body=33, callers=0
//   SetGUIEventStateOnProcessSelection                           @ 0067c2c0  body=33, callers=0
//   SetGUIEventStateOnProgressGUI                                @ 0067c3bc  body=33, callers=0
//   SetGUIEventStateOnResizeGUI                                  @ 0067c404  body=33, callers=0
//   SetGUIEventStateOnUnPressGUI                                 @ 0067c1a0  body=33, callers=0
//   SetGUIEventStateOnUpdateGUI                                  @ 0067c158  body=33, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      0067dc08
// name:      GUIEventAccepted
// signature: DWS-native: procedure GUIEventAccepted(index: Integer)
// body_size: 48
// callers (0): (none)
// callees (4): FUN_007061c8, FUN_00710248, FUN_00770ff0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIEventAccepted(index: Integer) */

void __stdcall GUIEventAccepted(int index)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007061c8(uVar1,index);
  if (iVar2 != 0) {
    iVar3 = GetDMScriptRoot();
    uVar1 = FUN_00710248(*(undefined4 *)(iVar3 + 0x4c));
    FUN_00770ff0(uVar1,iVar2);
  }
  return;
}


// ====================================================================== //
// addr:      0067dc6c
// name:      GUIEventInfo
// signature: DWS-native: function GUIEventInfo: String
// body_size: 44
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GUIEventInfo: String */

char * __stdcall GUIEventInfo(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,
                                *(undefined4 *)
                                 (PTR_PTR_008fbae0 + (uint)*(byte *)(iVar1 + 0x390) * 4));
  return pcVar2;
}


// ====================================================================== //
// addr:      0067dc98
// name:      GUIEventSender
// signature: DWS-native: function GUIEventSender: Integer
// body_size: 20
// callers (0): (none)
// callees (2): FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GUIEventSender: Integer */

int __stdcall GUIEventSender(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  return *(int *)(iVar1 + 0x398);
}


// ====================================================================== //
// addr:      0067dbd4
// name:      GUIEventToInherited
// signature: DWS-native: function GUIEventToInherited(index: Integer): Boolean
// body_size: 52
// callers (0): (none)
// callees (4): FUN_007061c8, FUN_00710248, FUN_00770f4c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GUIEventToInherited(index: Integer): Boolean */

bool __stdcall GUIEventToInherited(int index)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    iVar4 = GetDMScriptRoot();
    uVar2 = FUN_00710248(*(undefined4 *)(iVar4 + 0x4c));
    uVar1 = FUN_00770f4c(uVar2,iVar3);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      0067dba0
// name:      GUIEventToParent
// signature: DWS-native: function GUIEventToParent(index: Integer): Boolean
// body_size: 52
// callers (0): (none)
// callees (4): FUN_007061c8, FUN_00710248, FUN_00770ed4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GUIEventToParent(index: Integer): Boolean */

bool __stdcall GUIEventToParent(int index)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    iVar4 = GetDMScriptRoot();
    uVar2 = FUN_00710248(*(undefined4 *)(iVar4 + 0x4c));
    uVar1 = FUN_00770ed4(uVar2,iVar3);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      0067de00
// name:      GetGUIEventMouseWheelDelta
// signature: DWS-native: function GetGUIEventMouseWheelDelta: Integer
// body_size: 20
// callers (0): (none)
// callees (2): FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIEventMouseWheelDelta: Integer */

int __stdcall GetGUIEventMouseWheelDelta(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  return *(int *)(iVar1 + 0x3a4);
}


// ====================================================================== //
// addr:      0067c0a4
// name:      GetGUIEventStateOnAfterFullLoadMap
// signature: DWS-native: function GetGUIEventStateOnAfterFullLoadMap: String
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIEventStateOnAfterFullLoadMap: String */

char * __stdcall GetGUIEventStateOnAfterFullLoadMap(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x33c));
  return pcVar2;
}


// ====================================================================== //
// addr:      0067c080
// name:      GetGUIEventStateOnAfterLoadMap
// signature: DWS-native: function GetGUIEventStateOnAfterLoadMap: String
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIEventStateOnAfterLoadMap: String */

char * __stdcall GetGUIEventStateOnAfterLoadMap(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x338));
  return pcVar2;
}


// ====================================================================== //
// addr:      0067c0ec
// name:      GetGUIEventStateOnAfterSaveMap
// signature: DWS-native: function GetGUIEventStateOnAfterSaveMap: String
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIEventStateOnAfterSaveMap: String */

char * __stdcall GetGUIEventStateOnAfterSaveMap(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x344));
  return pcVar2;
}


// ====================================================================== //
// addr:      0067bf3c
// name:      GetGUIEventStateOnBeforeCmdExecute
// signature: DWS-native: function GetGUIEventStateOnBeforeCmdExecute: String
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIEventStateOnBeforeCmdExecute: String */

char * __stdcall GetGUIEventStateOnBeforeCmdExecute(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x31c));
  return pcVar2;
}


// ====================================================================== //
// addr:      0067c05c
// name:      GetGUIEventStateOnBeforeLoadMap
// signature: DWS-native: function GetGUIEventStateOnBeforeLoadMap: String
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIEventStateOnBeforeLoadMap: String */

char * __stdcall GetGUIEventStateOnBeforeLoadMap(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x334));
  return pcVar2;
}


// ====================================================================== //
// addr:      0067c0c8
// name:      GetGUIEventStateOnBeforeSaveMap
// signature: DWS-native: function GetGUIEventStateOnBeforeSaveMap: String
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIEventStateOnBeforeSaveMap: String */

char * __stdcall GetGUIEventStateOnBeforeSaveMap(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x340));
  return pcVar2;
}


// ====================================================================== //
// addr:      0067be88
// name:      GetGUIEventStateOnBeginSelection
// signature: DWS-native: function GetGUIEventStateOnBeginSelection: String
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIEventStateOnBeginSelection: String */

char * __stdcall GetGUIEventStateOnBeginSelection(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x308));
  return pcVar2;
}


// ====================================================================== //
// addr:      0067bef4
// name:      GetGUIEventStateOnCameraDistance
// signature: DWS-native: function GetGUIEventStateOnCameraDistance: String
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIEventStateOnCameraDistance: String */

char * __stdcall GetGUIEventStateOnCameraDistance(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x314));
  return pcVar2;
}


// ====================================================================== //
// addr:      0067bed0
// name:      GetGUIEventStateOnCameraRotate
// signature: DWS-native: function GetGUIEventStateOnCameraRotate: String
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIEventStateOnCameraRotate: String */

char * __stdcall GetGUIEventStateOnCameraRotate(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x310));
  return pcVar2;
}


// ====================================================================== //
// addr:      0067bff0
// name:      GetGUIEventStateOnChange
// signature: DWS-native: function GetGUIEventStateOnChange: String
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIEventStateOnChange: String */

char * __stdcall GetGUIEventStateOnChange(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x328));
  return pcVar2;
}


// ====================================================================== //
// addr:      0067bd68
// name:      GetGUIEventStateOnClickGUI
// signature: DWS-native: function GetGUIEventStateOnClickGUI: String
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIEventStateOnClickGUI: String */

char * __stdcall GetGUIEventStateOnClickGUI(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x2d8));
  return pcVar2;
}


// ====================================================================== //
// addr:      0067bf18
// name:      GetGUIEventStateOnCmdExecute
// signature: DWS-native: function GetGUIEventStateOnCmdExecute: String
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIEventStateOnCmdExecute: String */

char * __stdcall GetGUIEventStateOnCmdExecute(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x318));
  return pcVar2;
}


// ====================================================================== //
// addr:      0067bcb4
// name:      GetGUIEventStateOnCreateGUI
// signature: DWS-native: function GetGUIEventStateOnCreateGUI: String
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIEventStateOnCreateGUI: String */

char * __stdcall GetGUIEventStateOnCreateGUI(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x2c4));
  return pcVar2;
}


// ====================================================================== //
// addr:      0067bcd8
// name:      GetGUIEventStateOnDestroyGUI
// signature: DWS-native: function GetGUIEventStateOnDestroyGUI: String
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIEventStateOnDestroyGUI: String */

char * __stdcall GetGUIEventStateOnDestroyGUI(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x2c8));
  return pcVar2;
}


// ====================================================================== //
// addr:      0067beac
// name:      GetGUIEventStateOnEndSelection
// signature: DWS-native: function GetGUIEventStateOnEndSelection: String
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIEventStateOnEndSelection: String */

char * __stdcall GetGUIEventStateOnEndSelection(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x30c));
  return pcVar2;
}


// ====================================================================== //
// addr:      0067c038
// name:      GetGUIEventStateOnGUIHookEvent
// signature: DWS-native: function GetGUIEventStateOnGUIHookEvent: String
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIEventStateOnGUIHookEvent: String */

char * __stdcall GetGUIEventStateOnGUIHookEvent(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x330));
  return pcVar2;
}


// ====================================================================== //
// addr:      0067be40
// name:      GetGUIEventStateOnHintGUI
// signature: DWS-native: function GetGUIEventStateOnHintGUI: String
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIEventStateOnHintGUI: String */

char * __stdcall GetGUIEventStateOnHintGUI(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x2fc));
  return pcVar2;
}


// ====================================================================== //
// addr:      0067bfcc
// name:      GetGUIEventStateOnKeyDown
// signature: DWS-native: function GetGUIEventStateOnKeyDown: String
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIEventStateOnKeyDown: String */

char * __stdcall GetGUIEventStateOnKeyDown(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x324));
  return pcVar2;
}


// ====================================================================== //
// addr:      0067c014
// name:      GetGUIEventStateOnLanChange
// signature: DWS-native: function GetGUIEventStateOnLanChange: String
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIEventStateOnLanChange: String */

char * __stdcall GetGUIEventStateOnLanChange(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x32c));
  return pcVar2;
}


// ====================================================================== //
// addr:      0067bdf8
// name:      GetGUIEventStateOnMouseDown
// signature: DWS-native: function GetGUIEventStateOnMouseDown: String
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIEventStateOnMouseDown: String */

char * __stdcall GetGUIEventStateOnMouseDown(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x2f4));
  return pcVar2;
}


// ====================================================================== //
// addr:      0067bd8c
// name:      GetGUIEventStateOnMouseEnterGUI
// signature: DWS-native: function GetGUIEventStateOnMouseEnterGUI: String
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIEventStateOnMouseEnterGUI: String */

char * __stdcall GetGUIEventStateOnMouseEnterGUI(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x2e8));
  return pcVar2;
}


// ====================================================================== //
// addr:      0067bdb0
// name:      GetGUIEventStateOnMouseLeaveGUI
// signature: DWS-native: function GetGUIEventStateOnMouseLeaveGUI: String
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIEventStateOnMouseLeaveGUI: String */

char * __stdcall GetGUIEventStateOnMouseLeaveGUI(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x2ec));
  return pcVar2;
}


// ====================================================================== //
// addr:      0067bdd4
// name:      GetGUIEventStateOnMouseMove
// signature: DWS-native: function GetGUIEventStateOnMouseMove: String
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIEventStateOnMouseMove: String */

char * __stdcall GetGUIEventStateOnMouseMove(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x2f0));
  return pcVar2;
}


// ====================================================================== //
// addr:      0067be1c
// name:      GetGUIEventStateOnMouseUp
// signature: DWS-native: function GetGUIEventStateOnMouseUp: String
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIEventStateOnMouseUp: String */

char * __stdcall GetGUIEventStateOnMouseUp(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x2f8));
  return pcVar2;
}


// ====================================================================== //
// addr:      0067ddb8
// name:      GetGUIEventStateOnMouseWheel
// signature: DWS-native: function GetGUIEventStateOnMouseWheel: String
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIEventStateOnMouseWheel: String */

char * __stdcall GetGUIEventStateOnMouseWheel(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x3a0));
  return pcVar2;
}


// ====================================================================== //
// addr:      0067bd20
// name:      GetGUIEventStateOnPressGUI
// signature: DWS-native: function GetGUIEventStateOnPressGUI: String
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIEventStateOnPressGUI: String */

char * __stdcall GetGUIEventStateOnPressGUI(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x2d0));
  return pcVar2;
}


// ====================================================================== //
// addr:      0067bf84
// name:      GetGUIEventStateOnPressMiniMap
// signature: DWS-native: function GetGUIEventStateOnPressMiniMap: String
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIEventStateOnPressMiniMap: String */

char * __stdcall GetGUIEventStateOnPressMiniMap(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x2e0));
  return pcVar2;
}


// ====================================================================== //
// addr:      0067be64
// name:      GetGUIEventStateOnProcessSelection
// signature: DWS-native: function GetGUIEventStateOnProcessSelection: String
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIEventStateOnProcessSelection: String */

char * __stdcall GetGUIEventStateOnProcessSelection(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x304));
  return pcVar2;
}


// ====================================================================== //
// addr:      0067bf60
// name:      GetGUIEventStateOnProgressGUI
// signature: DWS-native: function GetGUIEventStateOnProgressGUI: String
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIEventStateOnProgressGUI: String */

char * __stdcall GetGUIEventStateOnProgressGUI(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x2dc));
  return pcVar2;
}


// ====================================================================== //
// addr:      0067bfa8
// name:      GetGUIEventStateOnResizeGUI
// signature: DWS-native: function GetGUIEventStateOnResizeGUI: String
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIEventStateOnResizeGUI: String */

char * __stdcall GetGUIEventStateOnResizeGUI(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x2e4));
  return pcVar2;
}


// ====================================================================== //
// addr:      0067bd44
// name:      GetGUIEventStateOnUnPressGUI
// signature: DWS-native: function GetGUIEventStateOnUnPressGUI: String
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIEventStateOnUnPressGUI: String */

char * __stdcall GetGUIEventStateOnUnPressGUI(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x2d4));
  return pcVar2;
}


// ====================================================================== //
// addr:      0067bcfc
// name:      GetGUIEventStateOnUpdateGUI
// signature: DWS-native: function GetGUIEventStateOnUpdateGUI: String
// body_size: 34
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIEventStateOnUpdateGUI: String */

char * __stdcall GetGUIEventStateOnUpdateGUI(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x2cc));
  return pcVar2;
}


// ====================================================================== //
// addr:      0067c500
// name:      SetGUIEventStateOnAfterFullLoadMap
// signature: DWS-native: procedure SetGUIEventStateOnAfterFullLoadMap(const aname: String)
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIEventStateOnAfterFullLoadMap(const aname: String) */

void __stdcall SetGUIEventStateOnAfterFullLoadMap(char *aname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00405454(iVar1 + 0x33c,aname);
  return;
}


// ====================================================================== //
// addr:      0067c4dc
// name:      SetGUIEventStateOnAfterLoadMap
// signature: DWS-native: procedure SetGUIEventStateOnAfterLoadMap(const aname: String)
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIEventStateOnAfterLoadMap(const aname: String) */

void __stdcall SetGUIEventStateOnAfterLoadMap(char *aname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00405454(iVar1 + 0x338,aname);
  return;
}


// ====================================================================== //
// addr:      0067c548
// name:      SetGUIEventStateOnAfterSaveMap
// signature: DWS-native: procedure SetGUIEventStateOnAfterSaveMap(const aname: String)
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIEventStateOnAfterSaveMap(const aname: String) */

void __stdcall SetGUIEventStateOnAfterSaveMap(char *aname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00405454(iVar1 + 0x344,aname);
  return;
}


// ====================================================================== //
// addr:      0067c398
// name:      SetGUIEventStateOnBeforeCmdExecute
// signature: DWS-native: procedure SetGUIEventStateOnBeforeCmdExecute(const aname: String)
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIEventStateOnBeforeCmdExecute(const aname: String) */

void __stdcall SetGUIEventStateOnBeforeCmdExecute(char *aname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00405454(iVar1 + 0x31c,aname);
  return;
}


// ====================================================================== //
// addr:      0067c4b8
// name:      SetGUIEventStateOnBeforeLoadMap
// signature: DWS-native: procedure SetGUIEventStateOnBeforeLoadMap(const aname: String)
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIEventStateOnBeforeLoadMap(const aname: String) */

void __stdcall SetGUIEventStateOnBeforeLoadMap(char *aname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00405454(iVar1 + 0x334,aname);
  return;
}


// ====================================================================== //
// addr:      0067c524
// name:      SetGUIEventStateOnBeforeSaveMap
// signature: DWS-native: procedure SetGUIEventStateOnBeforeSaveMap(const aname: String)
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIEventStateOnBeforeSaveMap(const aname: String) */

void __stdcall SetGUIEventStateOnBeforeSaveMap(char *aname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00405454(iVar1 + 0x340,aname);
  return;
}


// ====================================================================== //
// addr:      0067c2e4
// name:      SetGUIEventStateOnBeginSelection
// signature: DWS-native: procedure SetGUIEventStateOnBeginSelection(const aname: String)
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIEventStateOnBeginSelection(const aname: String) */

void __stdcall SetGUIEventStateOnBeginSelection(char *aname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00405454(iVar1 + 0x308,aname);
  return;
}


// ====================================================================== //
// addr:      0067c350
// name:      SetGUIEventStateOnCameraDistance
// signature: DWS-native: procedure SetGUIEventStateOnCameraDistance(const aname: String)
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIEventStateOnCameraDistance(const aname: String) */

void __stdcall SetGUIEventStateOnCameraDistance(char *aname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00405454(iVar1 + 0x314,aname);
  return;
}


// ====================================================================== //
// addr:      0067c32c
// name:      SetGUIEventStateOnCameraRotate
// signature: DWS-native: procedure SetGUIEventStateOnCameraRotate(const aname: String)
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIEventStateOnCameraRotate(const aname: String) */

void __stdcall SetGUIEventStateOnCameraRotate(char *aname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00405454(iVar1 + 0x310,aname);
  return;
}


// ====================================================================== //
// addr:      0067c44c
// name:      SetGUIEventStateOnChange
// signature: DWS-native: procedure SetGUIEventStateOnChange(const aname: String)
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIEventStateOnChange(const aname: String) */

void __stdcall SetGUIEventStateOnChange(char *aname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00405454(iVar1 + 0x328,aname);
  return;
}


// ====================================================================== //
// addr:      0067c1c4
// name:      SetGUIEventStateOnClickGUI
// signature: DWS-native: procedure SetGUIEventStateOnClickGUI(const aname: String)
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIEventStateOnClickGUI(const aname: String) */

void __stdcall SetGUIEventStateOnClickGUI(char *aname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00405454(iVar1 + 0x2d8,aname);
  return;
}


// ====================================================================== //
// addr:      0067c374
// name:      SetGUIEventStateOnCmdExecute
// signature: DWS-native: procedure SetGUIEventStateOnCmdExecute(const aname: String)
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIEventStateOnCmdExecute(const aname: String) */

void __stdcall SetGUIEventStateOnCmdExecute(char *aname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00405454(iVar1 + 0x318,aname);
  return;
}


// ====================================================================== //
// addr:      0067c110
// name:      SetGUIEventStateOnCreateGUI
// signature: DWS-native: procedure SetGUIEventStateOnCreateGUI(const aname: String)
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIEventStateOnCreateGUI(const aname: String) */

void __stdcall SetGUIEventStateOnCreateGUI(char *aname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00405454(iVar1 + 0x2c4,aname);
  return;
}


// ====================================================================== //
// addr:      0067c134
// name:      SetGUIEventStateOnDestroyGUI
// signature: DWS-native: procedure SetGUIEventStateOnDestroyGUI(const aname: String)
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIEventStateOnDestroyGUI(const aname: String) */

void __stdcall SetGUIEventStateOnDestroyGUI(char *aname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00405454(iVar1 + 0x2c8,aname);
  return;
}


// ====================================================================== //
// addr:      0067c308
// name:      SetGUIEventStateOnEndSelection
// signature: DWS-native: procedure SetGUIEventStateOnEndSelection(const aname: String)
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIEventStateOnEndSelection(const aname: String) */

void __stdcall SetGUIEventStateOnEndSelection(char *aname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00405454(iVar1 + 0x30c,aname);
  return;
}


// ====================================================================== //
// addr:      0067c494
// name:      SetGUIEventStateOnGUIHookEvent
// signature: DWS-native: procedure SetGUIEventStateOnGUIHookEvent(const aname: String)
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIEventStateOnGUIHookEvent(const aname: String) */

void __stdcall SetGUIEventStateOnGUIHookEvent(char *aname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00405454(iVar1 + 0x330,aname);
  return;
}


// ====================================================================== //
// addr:      0067c29c
// name:      SetGUIEventStateOnHintGUI
// signature: DWS-native: procedure SetGUIEventStateOnHintGUI(const aname: String)
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIEventStateOnHintGUI(const aname: String) */

void __stdcall SetGUIEventStateOnHintGUI(char *aname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00405454(iVar1 + 0x2fc,aname);
  return;
}


// ====================================================================== //
// addr:      0067c428
// name:      SetGUIEventStateOnKeyDown
// signature: DWS-native: procedure SetGUIEventStateOnKeyDown(const aname: String)
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIEventStateOnKeyDown(const aname: String) */

void __stdcall SetGUIEventStateOnKeyDown(char *aname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00405454(iVar1 + 0x324,aname);
  return;
}


// ====================================================================== //
// addr:      0067c470
// name:      SetGUIEventStateOnLanChange
// signature: DWS-native: procedure SetGUIEventStateOnLanChange(const aname: String)
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIEventStateOnLanChange(const aname: String) */

void __stdcall SetGUIEventStateOnLanChange(char *aname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00405454(iVar1 + 0x32c,aname);
  return;
}


// ====================================================================== //
// addr:      0067c254
// name:      SetGUIEventStateOnMouseDown
// signature: DWS-native: procedure SetGUIEventStateOnMouseDown(const aname: String)
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIEventStateOnMouseDown(const aname: String) */

void __stdcall SetGUIEventStateOnMouseDown(char *aname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00405454(iVar1 + 0x2f4,aname);
  return;
}


// ====================================================================== //
// addr:      0067c1e8
// name:      SetGUIEventStateOnMouseEnterGUI
// signature: DWS-native: procedure SetGUIEventStateOnMouseEnterGUI(const aname: String)
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIEventStateOnMouseEnterGUI(const aname: String) */

void __stdcall SetGUIEventStateOnMouseEnterGUI(char *aname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00405454(iVar1 + 0x2e8,aname);
  return;
}


// ====================================================================== //
// addr:      0067c20c
// name:      SetGUIEventStateOnMouseLeaveGUI
// signature: DWS-native: procedure SetGUIEventStateOnMouseLeaveGUI(const aname: String)
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIEventStateOnMouseLeaveGUI(const aname: String) */

void __stdcall SetGUIEventStateOnMouseLeaveGUI(char *aname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00405454(iVar1 + 0x2ec,aname);
  return;
}


// ====================================================================== //
// addr:      0067c230
// name:      SetGUIEventStateOnMouseMove
// signature: DWS-native: procedure SetGUIEventStateOnMouseMove(const aname: String)
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIEventStateOnMouseMove(const aname: String) */

void __stdcall SetGUIEventStateOnMouseMove(char *aname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00405454(iVar1 + 0x2f0,aname);
  return;
}


// ====================================================================== //
// addr:      0067c278
// name:      SetGUIEventStateOnMouseUp
// signature: DWS-native: procedure SetGUIEventStateOnMouseUp(const aname: String)
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIEventStateOnMouseUp(const aname: String) */

void __stdcall SetGUIEventStateOnMouseUp(char *aname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00405454(iVar1 + 0x2f4,aname);
  return;
}


// ====================================================================== //
// addr:      0067dddc
// name:      SetGUIEventStateOnMouseWheel
// signature: DWS-native: procedure SetGUIEventStateOnMouseWheel(const state: String)
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIEventStateOnMouseWheel(const state: String) */

void __stdcall SetGUIEventStateOnMouseWheel(char *state)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00405454(iVar1 + 0x3a0,state);
  return;
}


// ====================================================================== //
// addr:      0067c17c
// name:      SetGUIEventStateOnPressGUI
// signature: DWS-native: procedure SetGUIEventStateOnPressGUI(const aname: String)
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIEventStateOnPressGUI(const aname: String) */

void __stdcall SetGUIEventStateOnPressGUI(char *aname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00405454(iVar1 + 0x2d0,aname);
  return;
}


// ====================================================================== //
// addr:      0067c3e0
// name:      SetGUIEventStateOnPressMiniMap
// signature: DWS-native: procedure SetGUIEventStateOnPressMiniMap(const aname: String)
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIEventStateOnPressMiniMap(const aname: String) */

void __stdcall SetGUIEventStateOnPressMiniMap(char *aname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00405454(iVar1 + 0x2e0,aname);
  return;
}


// ====================================================================== //
// addr:      0067c2c0
// name:      SetGUIEventStateOnProcessSelection
// signature: DWS-native: procedure SetGUIEventStateOnProcessSelection(const aname: String)
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIEventStateOnProcessSelection(const aname: String) */

void __stdcall SetGUIEventStateOnProcessSelection(char *aname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00405454(iVar1 + 0x304,aname);
  return;
}


// ====================================================================== //
// addr:      0067c3bc
// name:      SetGUIEventStateOnProgressGUI
// signature: DWS-native: procedure SetGUIEventStateOnProgressGUI(const aname: String)
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIEventStateOnProgressGUI(const aname: String) */

void __stdcall SetGUIEventStateOnProgressGUI(char *aname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00405454(iVar1 + 0x2dc,aname);
  return;
}


// ====================================================================== //
// addr:      0067c404
// name:      SetGUIEventStateOnResizeGUI
// signature: DWS-native: procedure SetGUIEventStateOnResizeGUI(const aname: String)
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIEventStateOnResizeGUI(const aname: String) */

void __stdcall SetGUIEventStateOnResizeGUI(char *aname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00405454(iVar1 + 0x2e4,aname);
  return;
}


// ====================================================================== //
// addr:      0067c1a0
// name:      SetGUIEventStateOnUnPressGUI
// signature: DWS-native: procedure SetGUIEventStateOnUnPressGUI(const aname: String)
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIEventStateOnUnPressGUI(const aname: String) */

void __stdcall SetGUIEventStateOnUnPressGUI(char *aname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00405454(iVar1 + 0x2d4,aname);
  return;
}


// ====================================================================== //
// addr:      0067c158
// name:      SetGUIEventStateOnUpdateGUI
// signature: DWS-native: procedure SetGUIEventStateOnUpdateGUI(const aname: String)
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIEventStateOnUpdateGUI(const aname: String) */

void __stdcall SetGUIEventStateOnUpdateGUI(char *aname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00405454(iVar1 + 0x2cc,aname);
  return;
}


