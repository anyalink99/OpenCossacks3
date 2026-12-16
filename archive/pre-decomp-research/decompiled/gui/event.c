// =============================================================== //
// Bucket: gui/event
// Functions: 70
// =============================================================== //
//
// Table of contents:
//   GUIEventAccepted                                             @ 0067dc08  body=48, c=0/4
//   GUIEventInfo                                                 @ 0067dc6c  body=44, c=0/3
//   GUIEventSender                                               @ 0067dc98  body=20, c=0/2
//   GUIEventToInherited                                          @ 0067dbd4  body=52, c=0/4
//   GUIEventToParent                                             @ 0067dba0  body=52, c=0/4
//   GetGUIEventMouseWheelDelta                                   @ 0067de00  body=20, c=0/2
//   GetGUIEventStateOnAfterFullLoadMap                           @ 0067c0a4  body=34, c=0/3
//   GetGUIEventStateOnAfterLoadMap                               @ 0067c080  body=34, c=0/3
//   GetGUIEventStateOnAfterSaveMap                               @ 0067c0ec  body=34, c=0/3
//   GetGUIEventStateOnBeforeCmdExecute                           @ 0067bf3c  body=34, c=0/3
//   GetGUIEventStateOnBeforeLoadMap                              @ 0067c05c  body=34, c=0/3
//   GetGUIEventStateOnBeforeSaveMap                              @ 0067c0c8  body=34, c=0/3
//   GetGUIEventStateOnBeginSelection                             @ 0067be88  body=34, c=0/3
//   GetGUIEventStateOnCameraDistance                             @ 0067bef4  body=34, c=0/3
//   GetGUIEventStateOnCameraRotate                               @ 0067bed0  body=34, c=0/3
//   GetGUIEventStateOnChange                                     @ 0067bff0  body=34, c=0/3
//   GetGUIEventStateOnClickGUI                                   @ 0067bd68  body=34, c=0/3
//   GetGUIEventStateOnCmdExecute                                 @ 0067bf18  body=34, c=0/3
//   GetGUIEventStateOnCreateGUI                                  @ 0067bcb4  body=34, c=0/3
//   GetGUIEventStateOnDestroyGUI                                 @ 0067bcd8  body=34, c=0/3
//   GetGUIEventStateOnEndSelection                               @ 0067beac  body=34, c=0/3
//   GetGUIEventStateOnGUIHookEvent                               @ 0067c038  body=34, c=0/3
//   GetGUIEventStateOnHintGUI                                    @ 0067be40  body=34, c=0/3
//   GetGUIEventStateOnKeyDown                                    @ 0067bfcc  body=34, c=0/3
//   GetGUIEventStateOnLanChange                                  @ 0067c014  body=34, c=0/3
//   GetGUIEventStateOnMouseDown                                  @ 0067bdf8  body=34, c=0/3
//   GetGUIEventStateOnMouseEnterGUI                              @ 0067bd8c  body=34, c=0/3
//   GetGUIEventStateOnMouseLeaveGUI                              @ 0067bdb0  body=34, c=0/3
//   GetGUIEventStateOnMouseMove                                  @ 0067bdd4  body=34, c=0/3
//   GetGUIEventStateOnMouseUp                                    @ 0067be1c  body=34, c=0/3
//   GetGUIEventStateOnMouseWheel                                 @ 0067ddb8  body=34, c=0/3
//   GetGUIEventStateOnPressGUI                                   @ 0067bd20  body=34, c=0/3
//   GetGUIEventStateOnPressMiniMap                               @ 0067bf84  body=34, c=0/3
//   GetGUIEventStateOnProcessSelection                           @ 0067be64  body=34, c=0/3
//   GetGUIEventStateOnProgressGUI                                @ 0067bf60  body=34, c=0/3
//   GetGUIEventStateOnResizeGUI                                  @ 0067bfa8  body=34, c=0/3
//   GetGUIEventStateOnUnPressGUI                                 @ 0067bd44  body=34, c=0/3
//   GetGUIEventStateOnUpdateGUI                                  @ 0067bcfc  body=34, c=0/3
//   SetGUIEventStateOnAfterFullLoadMap                           @ 0067c500  body=33, c=0/3
//   SetGUIEventStateOnAfterLoadMap                               @ 0067c4dc  body=33, c=0/3
//   SetGUIEventStateOnAfterSaveMap                               @ 0067c548  body=33, c=0/3
//   SetGUIEventStateOnBeforeCmdExecute                           @ 0067c398  body=33, c=0/3
//   SetGUIEventStateOnBeforeLoadMap                              @ 0067c4b8  body=33, c=0/3
//   SetGUIEventStateOnBeforeSaveMap                              @ 0067c524  body=33, c=0/3
//   SetGUIEventStateOnBeginSelection                             @ 0067c2e4  body=33, c=0/3
//   SetGUIEventStateOnCameraDistance                             @ 0067c350  body=33, c=0/3
//   SetGUIEventStateOnCameraRotate                               @ 0067c32c  body=33, c=0/3
//   SetGUIEventStateOnChange                                     @ 0067c44c  body=33, c=0/3
//   SetGUIEventStateOnClickGUI                                   @ 0067c1c4  body=33, c=0/3
//   SetGUIEventStateOnCmdExecute                                 @ 0067c374  body=33, c=0/3
//   SetGUIEventStateOnCreateGUI                                  @ 0067c110  body=33, c=0/3
//   SetGUIEventStateOnDestroyGUI                                 @ 0067c134  body=33, c=0/3
//   SetGUIEventStateOnEndSelection                               @ 0067c308  body=33, c=0/3
//   SetGUIEventStateOnGUIHookEvent                               @ 0067c494  body=33, c=0/3
//   SetGUIEventStateOnHintGUI                                    @ 0067c29c  body=33, c=0/3
//   SetGUIEventStateOnKeyDown                                    @ 0067c428  body=33, c=0/3
//   SetGUIEventStateOnLanChange                                  @ 0067c470  body=33, c=0/3
//   SetGUIEventStateOnMouseDown                                  @ 0067c254  body=33, c=0/3
//   SetGUIEventStateOnMouseEnterGUI                              @ 0067c1e8  body=33, c=0/3
//   SetGUIEventStateOnMouseLeaveGUI                              @ 0067c20c  body=33, c=0/3
//   SetGUIEventStateOnMouseMove                                  @ 0067c230  body=33, c=0/3
//   SetGUIEventStateOnMouseUp                                    @ 0067c278  body=33, c=0/3
//   SetGUIEventStateOnMouseWheel                                 @ 0067dddc  body=33, c=0/3
//   SetGUIEventStateOnPressGUI                                   @ 0067c17c  body=33, c=0/3
//   SetGUIEventStateOnPressMiniMap                               @ 0067c3e0  body=33, c=0/3
//   SetGUIEventStateOnProcessSelection                           @ 0067c2c0  body=33, c=0/3
//   SetGUIEventStateOnProgressGUI                                @ 0067c3bc  body=33, c=0/3
//   SetGUIEventStateOnResizeGUI                                  @ 0067c404  body=33, c=0/3
//   SetGUIEventStateOnUnPressGUI                                 @ 0067c1a0  body=33, c=0/3
//   SetGUIEventStateOnUpdateGUI                                  @ 0067c158  body=33, c=0/3
//
// =============================================================== //

// --- GUIEventAccepted  @0067dc08  body=48  c=0/4 ---
//   callees: FUN_00770ff0, GetCollectionItemByIndex, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUIEventAccepted(index: Integer) */

void __stdcall GUIEventAccepted(int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined *puVar3;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = GetCollectionItemByIndex(pDVar1,index);
  if (iVar2 != 0) {
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetGUIRoot((undefined *)pDVar1->submanager);
    FUN_00770ff0(puVar3,iVar2);
  }
  return;
}


// --- GUIEventInfo  @0067dc6c  body=44  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: function GUIEventInfo: String */

char * __stdcall GUIEventInfo(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg(in_stack_00000004,*(char **)(PTR_PTR_008fbae0 + (uint)(byte)puVar2[0x390] * 4));
  return (char *)in_stack_00000004;
}


// --- GUIEventSender  @0067dc98  body=20  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GUIEventSender: Integer */

int __stdcall GUIEventSender(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  return *(int *)(puVar2 + 0x398);
}


// --- GUIEventToInherited  @0067dbd4  body=52  c=0/4 ---
//   callees: FUN_00770f4c, GetCollectionItemByIndex, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GUIEventToInherited(index: Integer): Boolean */

bool __stdcall GUIEventToInherited(int index)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  undefined *puVar4;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = GetCollectionItemByIndex(pDVar2,index);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    pDVar2 = GetDMScriptRoot();
    puVar4 = GetGUIRoot((undefined *)pDVar2->submanager);
    uVar1 = FUN_00770f4c(puVar4,iVar3);
  }
  return (bool)uVar1;
}


// --- GUIEventToParent  @0067dba0  body=52  c=0/4 ---
//   callees: FUN_00770ed4, GetCollectionItemByIndex, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GUIEventToParent(index: Integer): Boolean */

bool __stdcall GUIEventToParent(int index)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  undefined *puVar4;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = GetCollectionItemByIndex(pDVar2,index);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    pDVar2 = GetDMScriptRoot();
    puVar4 = GetGUIRoot((undefined *)pDVar2->submanager);
    uVar1 = FUN_00770ed4(puVar4,iVar3);
  }
  return (bool)uVar1;
}


// --- GetGUIEventMouseWheelDelta  @0067de00  body=20  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIEventMouseWheelDelta: Integer */

int __stdcall GetGUIEventMouseWheelDelta(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  return *(int *)(puVar2 + 0x3a4);
}


// --- GetGUIEventStateOnAfterFullLoadMap  @0067c0a4  body=34  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: function GetGUIEventStateOnAfterFullLoadMap: String */

char * __stdcall GetGUIEventStateOnAfterFullLoadMap(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg(in_stack_00000004,*(char **)(puVar2 + 0x33c));
  return (char *)in_stack_00000004;
}


// --- GetGUIEventStateOnAfterLoadMap  @0067c080  body=34  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: function GetGUIEventStateOnAfterLoadMap: String */

char * __stdcall GetGUIEventStateOnAfterLoadMap(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg(in_stack_00000004,*(char **)(puVar2 + 0x338));
  return (char *)in_stack_00000004;
}


// --- GetGUIEventStateOnAfterSaveMap  @0067c0ec  body=34  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: function GetGUIEventStateOnAfterSaveMap: String */

char * __stdcall GetGUIEventStateOnAfterSaveMap(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg(in_stack_00000004,*(char **)(puVar2 + 0x344));
  return (char *)in_stack_00000004;
}


// --- GetGUIEventStateOnBeforeCmdExecute  @0067bf3c  body=34  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: function GetGUIEventStateOnBeforeCmdExecute: String */

char * __stdcall GetGUIEventStateOnBeforeCmdExecute(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg(in_stack_00000004,*(char **)(puVar2 + 0x31c));
  return (char *)in_stack_00000004;
}


// --- GetGUIEventStateOnBeforeLoadMap  @0067c05c  body=34  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: function GetGUIEventStateOnBeforeLoadMap: String */

char * __stdcall GetGUIEventStateOnBeforeLoadMap(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg(in_stack_00000004,*(char **)(puVar2 + 0x334));
  return (char *)in_stack_00000004;
}


// --- GetGUIEventStateOnBeforeSaveMap  @0067c0c8  body=34  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: function GetGUIEventStateOnBeforeSaveMap: String */

char * __stdcall GetGUIEventStateOnBeforeSaveMap(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg(in_stack_00000004,*(char **)(puVar2 + 0x340));
  return (char *)in_stack_00000004;
}


// --- GetGUIEventStateOnBeginSelection  @0067be88  body=34  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: function GetGUIEventStateOnBeginSelection: String */

char * __stdcall GetGUIEventStateOnBeginSelection(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg(in_stack_00000004,*(char **)(puVar2 + 0x308));
  return (char *)in_stack_00000004;
}


// --- GetGUIEventStateOnCameraDistance  @0067bef4  body=34  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: function GetGUIEventStateOnCameraDistance: String */

char * __stdcall GetGUIEventStateOnCameraDistance(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg(in_stack_00000004,*(char **)(puVar2 + 0x314));
  return (char *)in_stack_00000004;
}


// --- GetGUIEventStateOnCameraRotate  @0067bed0  body=34  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: function GetGUIEventStateOnCameraRotate: String */

char * __stdcall GetGUIEventStateOnCameraRotate(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg(in_stack_00000004,*(char **)(puVar2 + 0x310));
  return (char *)in_stack_00000004;
}


// --- GetGUIEventStateOnChange  @0067bff0  body=34  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: function GetGUIEventStateOnChange: String */

char * __stdcall GetGUIEventStateOnChange(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg(in_stack_00000004,*(char **)(puVar2 + 0x328));
  return (char *)in_stack_00000004;
}


// --- GetGUIEventStateOnClickGUI  @0067bd68  body=34  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: function GetGUIEventStateOnClickGUI: String */

char * __stdcall GetGUIEventStateOnClickGUI(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg(in_stack_00000004,*(char **)(puVar2 + 0x2d8));
  return (char *)in_stack_00000004;
}


// --- GetGUIEventStateOnCmdExecute  @0067bf18  body=34  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: function GetGUIEventStateOnCmdExecute: String */

char * __stdcall GetGUIEventStateOnCmdExecute(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg(in_stack_00000004,*(char **)(puVar2 + 0x318));
  return (char *)in_stack_00000004;
}


// --- GetGUIEventStateOnCreateGUI  @0067bcb4  body=34  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: function GetGUIEventStateOnCreateGUI: String */

char * __stdcall GetGUIEventStateOnCreateGUI(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg(in_stack_00000004,*(char **)(puVar2 + 0x2c4));
  return (char *)in_stack_00000004;
}


// --- GetGUIEventStateOnDestroyGUI  @0067bcd8  body=34  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: function GetGUIEventStateOnDestroyGUI: String */

char * __stdcall GetGUIEventStateOnDestroyGUI(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg(in_stack_00000004,*(char **)(puVar2 + 0x2c8));
  return (char *)in_stack_00000004;
}


// --- GetGUIEventStateOnEndSelection  @0067beac  body=34  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: function GetGUIEventStateOnEndSelection: String */

char * __stdcall GetGUIEventStateOnEndSelection(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg(in_stack_00000004,*(char **)(puVar2 + 0x30c));
  return (char *)in_stack_00000004;
}


// --- GetGUIEventStateOnGUIHookEvent  @0067c038  body=34  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: function GetGUIEventStateOnGUIHookEvent: String */

char * __stdcall GetGUIEventStateOnGUIHookEvent(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg(in_stack_00000004,*(char **)(puVar2 + 0x330));
  return (char *)in_stack_00000004;
}


// --- GetGUIEventStateOnHintGUI  @0067be40  body=34  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: function GetGUIEventStateOnHintGUI: String */

char * __stdcall GetGUIEventStateOnHintGUI(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg(in_stack_00000004,*(char **)(puVar2 + 0x2fc));
  return (char *)in_stack_00000004;
}


// --- GetGUIEventStateOnKeyDown  @0067bfcc  body=34  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: function GetGUIEventStateOnKeyDown: String */

char * __stdcall GetGUIEventStateOnKeyDown(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg(in_stack_00000004,*(char **)(puVar2 + 0x324));
  return (char *)in_stack_00000004;
}


// --- GetGUIEventStateOnLanChange  @0067c014  body=34  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: function GetGUIEventStateOnLanChange: String */

char * __stdcall GetGUIEventStateOnLanChange(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg(in_stack_00000004,*(char **)(puVar2 + 0x32c));
  return (char *)in_stack_00000004;
}


// --- GetGUIEventStateOnMouseDown  @0067bdf8  body=34  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: function GetGUIEventStateOnMouseDown: String */

char * __stdcall GetGUIEventStateOnMouseDown(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg(in_stack_00000004,*(char **)(puVar2 + 0x2f4));
  return (char *)in_stack_00000004;
}


// --- GetGUIEventStateOnMouseEnterGUI  @0067bd8c  body=34  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: function GetGUIEventStateOnMouseEnterGUI: String */

char * __stdcall GetGUIEventStateOnMouseEnterGUI(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg(in_stack_00000004,*(char **)(puVar2 + 0x2e8));
  return (char *)in_stack_00000004;
}


// --- GetGUIEventStateOnMouseLeaveGUI  @0067bdb0  body=34  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: function GetGUIEventStateOnMouseLeaveGUI: String */

char * __stdcall GetGUIEventStateOnMouseLeaveGUI(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg(in_stack_00000004,*(char **)(puVar2 + 0x2ec));
  return (char *)in_stack_00000004;
}


// --- GetGUIEventStateOnMouseMove  @0067bdd4  body=34  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: function GetGUIEventStateOnMouseMove: String */

char * __stdcall GetGUIEventStateOnMouseMove(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg(in_stack_00000004,*(char **)(puVar2 + 0x2f0));
  return (char *)in_stack_00000004;
}


// --- GetGUIEventStateOnMouseUp  @0067be1c  body=34  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: function GetGUIEventStateOnMouseUp: String */

char * __stdcall GetGUIEventStateOnMouseUp(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg(in_stack_00000004,*(char **)(puVar2 + 0x2f8));
  return (char *)in_stack_00000004;
}


// --- GetGUIEventStateOnMouseWheel  @0067ddb8  body=34  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: function GetGUIEventStateOnMouseWheel: String */

char * __stdcall GetGUIEventStateOnMouseWheel(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg(in_stack_00000004,*(char **)(puVar2 + 0x3a0));
  return (char *)in_stack_00000004;
}


// --- GetGUIEventStateOnPressGUI  @0067bd20  body=34  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: function GetGUIEventStateOnPressGUI: String */

char * __stdcall GetGUIEventStateOnPressGUI(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg(in_stack_00000004,*(char **)(puVar2 + 0x2d0));
  return (char *)in_stack_00000004;
}


// --- GetGUIEventStateOnPressMiniMap  @0067bf84  body=34  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: function GetGUIEventStateOnPressMiniMap: String */

char * __stdcall GetGUIEventStateOnPressMiniMap(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg(in_stack_00000004,*(char **)(puVar2 + 0x2e0));
  return (char *)in_stack_00000004;
}


// --- GetGUIEventStateOnProcessSelection  @0067be64  body=34  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: function GetGUIEventStateOnProcessSelection: String */

char * __stdcall GetGUIEventStateOnProcessSelection(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg(in_stack_00000004,*(char **)(puVar2 + 0x304));
  return (char *)in_stack_00000004;
}


// --- GetGUIEventStateOnProgressGUI  @0067bf60  body=34  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: function GetGUIEventStateOnProgressGUI: String */

char * __stdcall GetGUIEventStateOnProgressGUI(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg(in_stack_00000004,*(char **)(puVar2 + 0x2dc));
  return (char *)in_stack_00000004;
}


// --- GetGUIEventStateOnResizeGUI  @0067bfa8  body=34  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: function GetGUIEventStateOnResizeGUI: String */

char * __stdcall GetGUIEventStateOnResizeGUI(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg(in_stack_00000004,*(char **)(puVar2 + 0x2e4));
  return (char *)in_stack_00000004;
}


// --- GetGUIEventStateOnUnPressGUI  @0067bd44  body=34  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: function GetGUIEventStateOnUnPressGUI: String */

char * __stdcall GetGUIEventStateOnUnPressGUI(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg(in_stack_00000004,*(char **)(puVar2 + 0x2d4));
  return (char *)in_stack_00000004;
}


// --- GetGUIEventStateOnUpdateGUI  @0067bcfc  body=34  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: function GetGUIEventStateOnUpdateGUI: String */

char * __stdcall GetGUIEventStateOnUpdateGUI(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg(in_stack_00000004,*(char **)(puVar2 + 0x2cc));
  return (char *)in_stack_00000004;
}


// --- SetGUIEventStateOnAfterFullLoadMap  @0067c500  body=33  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: procedure SetGUIEventStateOnAfterFullLoadMap(const aname: String) */

void __stdcall SetGUIEventStateOnAfterFullLoadMap(char *aname)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg((char **)(puVar2 + 0x33c),aname);
  return;
}


// --- SetGUIEventStateOnAfterLoadMap  @0067c4dc  body=33  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: procedure SetGUIEventStateOnAfterLoadMap(const aname: String) */

void __stdcall SetGUIEventStateOnAfterLoadMap(char *aname)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg((char **)(puVar2 + 0x338),aname);
  return;
}


// --- SetGUIEventStateOnAfterSaveMap  @0067c548  body=33  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: procedure SetGUIEventStateOnAfterSaveMap(const aname: String) */

void __stdcall SetGUIEventStateOnAfterSaveMap(char *aname)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg((char **)(puVar2 + 0x344),aname);
  return;
}


// --- SetGUIEventStateOnBeforeCmdExecute  @0067c398  body=33  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: procedure SetGUIEventStateOnBeforeCmdExecute(const aname: String) */

void __stdcall SetGUIEventStateOnBeforeCmdExecute(char *aname)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg((char **)(puVar2 + 0x31c),aname);
  return;
}


// --- SetGUIEventStateOnBeforeLoadMap  @0067c4b8  body=33  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: procedure SetGUIEventStateOnBeforeLoadMap(const aname: String) */

void __stdcall SetGUIEventStateOnBeforeLoadMap(char *aname)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg((char **)(puVar2 + 0x334),aname);
  return;
}


// --- SetGUIEventStateOnBeforeSaveMap  @0067c524  body=33  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: procedure SetGUIEventStateOnBeforeSaveMap(const aname: String) */

void __stdcall SetGUIEventStateOnBeforeSaveMap(char *aname)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg((char **)(puVar2 + 0x340),aname);
  return;
}


// --- SetGUIEventStateOnBeginSelection  @0067c2e4  body=33  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: procedure SetGUIEventStateOnBeginSelection(const aname: String) */

void __stdcall SetGUIEventStateOnBeginSelection(char *aname)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg((char **)(puVar2 + 0x308),aname);
  return;
}


// --- SetGUIEventStateOnCameraDistance  @0067c350  body=33  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: procedure SetGUIEventStateOnCameraDistance(const aname: String) */

void __stdcall SetGUIEventStateOnCameraDistance(char *aname)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg((char **)(puVar2 + 0x314),aname);
  return;
}


// --- SetGUIEventStateOnCameraRotate  @0067c32c  body=33  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: procedure SetGUIEventStateOnCameraRotate(const aname: String) */

void __stdcall SetGUIEventStateOnCameraRotate(char *aname)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg((char **)(puVar2 + 0x310),aname);
  return;
}


// --- SetGUIEventStateOnChange  @0067c44c  body=33  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: procedure SetGUIEventStateOnChange(const aname: String) */

void __stdcall SetGUIEventStateOnChange(char *aname)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg((char **)(puVar2 + 0x328),aname);
  return;
}


// --- SetGUIEventStateOnClickGUI  @0067c1c4  body=33  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: procedure SetGUIEventStateOnClickGUI(const aname: String) */

void __stdcall SetGUIEventStateOnClickGUI(char *aname)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg((char **)(puVar2 + 0x2d8),aname);
  return;
}


// --- SetGUIEventStateOnCmdExecute  @0067c374  body=33  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: procedure SetGUIEventStateOnCmdExecute(const aname: String) */

void __stdcall SetGUIEventStateOnCmdExecute(char *aname)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg((char **)(puVar2 + 0x318),aname);
  return;
}


// --- SetGUIEventStateOnCreateGUI  @0067c110  body=33  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: procedure SetGUIEventStateOnCreateGUI(const aname: String) */

void __stdcall SetGUIEventStateOnCreateGUI(char *aname)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg((char **)(puVar2 + 0x2c4),aname);
  return;
}


// --- SetGUIEventStateOnDestroyGUI  @0067c134  body=33  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: procedure SetGUIEventStateOnDestroyGUI(const aname: String) */

void __stdcall SetGUIEventStateOnDestroyGUI(char *aname)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg((char **)(puVar2 + 0x2c8),aname);
  return;
}


// --- SetGUIEventStateOnEndSelection  @0067c308  body=33  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: procedure SetGUIEventStateOnEndSelection(const aname: String) */

void __stdcall SetGUIEventStateOnEndSelection(char *aname)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg((char **)(puVar2 + 0x30c),aname);
  return;
}


// --- SetGUIEventStateOnGUIHookEvent  @0067c494  body=33  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: procedure SetGUIEventStateOnGUIHookEvent(const aname: String) */

void __stdcall SetGUIEventStateOnGUIHookEvent(char *aname)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg((char **)(puVar2 + 0x330),aname);
  return;
}


// --- SetGUIEventStateOnHintGUI  @0067c29c  body=33  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: procedure SetGUIEventStateOnHintGUI(const aname: String) */

void __stdcall SetGUIEventStateOnHintGUI(char *aname)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg((char **)(puVar2 + 0x2fc),aname);
  return;
}


// --- SetGUIEventStateOnKeyDown  @0067c428  body=33  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: procedure SetGUIEventStateOnKeyDown(const aname: String) */

void __stdcall SetGUIEventStateOnKeyDown(char *aname)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg((char **)(puVar2 + 0x324),aname);
  return;
}


// --- SetGUIEventStateOnLanChange  @0067c470  body=33  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: procedure SetGUIEventStateOnLanChange(const aname: String) */

void __stdcall SetGUIEventStateOnLanChange(char *aname)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg((char **)(puVar2 + 0x32c),aname);
  return;
}


// --- SetGUIEventStateOnMouseDown  @0067c254  body=33  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: procedure SetGUIEventStateOnMouseDown(const aname: String) */

void __stdcall SetGUIEventStateOnMouseDown(char *aname)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg((char **)(puVar2 + 0x2f4),aname);
  return;
}


// --- SetGUIEventStateOnMouseEnterGUI  @0067c1e8  body=33  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: procedure SetGUIEventStateOnMouseEnterGUI(const aname: String) */

void __stdcall SetGUIEventStateOnMouseEnterGUI(char *aname)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg((char **)(puVar2 + 0x2e8),aname);
  return;
}


// --- SetGUIEventStateOnMouseLeaveGUI  @0067c20c  body=33  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: procedure SetGUIEventStateOnMouseLeaveGUI(const aname: String) */

void __stdcall SetGUIEventStateOnMouseLeaveGUI(char *aname)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg((char **)(puVar2 + 0x2ec),aname);
  return;
}


// --- SetGUIEventStateOnMouseMove  @0067c230  body=33  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: procedure SetGUIEventStateOnMouseMove(const aname: String) */

void __stdcall SetGUIEventStateOnMouseMove(char *aname)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg((char **)(puVar2 + 0x2f0),aname);
  return;
}


// --- SetGUIEventStateOnMouseUp  @0067c278  body=33  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: procedure SetGUIEventStateOnMouseUp(const aname: String) */

void __stdcall SetGUIEventStateOnMouseUp(char *aname)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg((char **)(puVar2 + 0x2f4),aname);
  return;
}


// --- SetGUIEventStateOnMouseWheel  @0067dddc  body=33  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: procedure SetGUIEventStateOnMouseWheel(const state: String) */

void __stdcall SetGUIEventStateOnMouseWheel(char *state)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg((char **)(puVar2 + 0x3a0),state);
  return;
}


// --- SetGUIEventStateOnPressGUI  @0067c17c  body=33  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: procedure SetGUIEventStateOnPressGUI(const aname: String) */

void __stdcall SetGUIEventStateOnPressGUI(char *aname)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg((char **)(puVar2 + 0x2d0),aname);
  return;
}


// --- SetGUIEventStateOnPressMiniMap  @0067c3e0  body=33  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: procedure SetGUIEventStateOnPressMiniMap(const aname: String) */

void __stdcall SetGUIEventStateOnPressMiniMap(char *aname)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg((char **)(puVar2 + 0x2e0),aname);
  return;
}


// --- SetGUIEventStateOnProcessSelection  @0067c2c0  body=33  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: procedure SetGUIEventStateOnProcessSelection(const aname: String) */

void __stdcall SetGUIEventStateOnProcessSelection(char *aname)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg((char **)(puVar2 + 0x304),aname);
  return;
}


// --- SetGUIEventStateOnProgressGUI  @0067c3bc  body=33  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: procedure SetGUIEventStateOnProgressGUI(const aname: String) */

void __stdcall SetGUIEventStateOnProgressGUI(char *aname)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg((char **)(puVar2 + 0x2dc),aname);
  return;
}


// --- SetGUIEventStateOnResizeGUI  @0067c404  body=33  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: procedure SetGUIEventStateOnResizeGUI(const aname: String) */

void __stdcall SetGUIEventStateOnResizeGUI(char *aname)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg((char **)(puVar2 + 0x2e4),aname);
  return;
}


// --- SetGUIEventStateOnUnPressGUI  @0067c1a0  body=33  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: procedure SetGUIEventStateOnUnPressGUI(const aname: String) */

void __stdcall SetGUIEventStateOnUnPressGUI(char *aname)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg((char **)(puVar2 + 0x2d4),aname);
  return;
}


// --- SetGUIEventStateOnUpdateGUI  @0067c158  body=33  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: procedure SetGUIEventStateOnUpdateGUI(const aname: String) */

void __stdcall SetGUIEventStateOnUpdateGUI(char *aname)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg((char **)(puVar2 + 0x2cc),aname);
  return;
}


