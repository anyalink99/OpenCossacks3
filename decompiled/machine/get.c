// =============================================================== //
// Bucket: machine/get
// Functions: 23
// =============================================================== //
//
// Table of contents:
//   QueryMachineGetCustomOnAfterLoad                             @ 006e612c  body=28, callers=0
//   QueryMachineGetCustomOnBeforeSave                            @ 006e6164  body=28, callers=0
//   QueryMachineGetCustomOnInitial                               @ 006e60f4  body=28, callers=0
//   QueryMachineGetCustomQueriesHandle                           @ 006e61ac  body=14, callers=0
//   QueryMachineGetExecutedEvent                                 @ 006e6020  body=41, callers=0
//   QueryMachineGetExecutedHandle                                @ 006e600c  body=17, callers=0
//   QueryMachineGetOnAfterLoad                                   @ 006e6084  body=28, callers=0
//   QueryMachineGetOnBeforeSave                                  @ 006e60bc  body=28, callers=0
//   QueryMachineGetOnInitial                                     @ 006e604c  body=28, callers=0
//   QueryMachineGetQueriesHandle                                 @ 006e619c  body=14, callers=0
//   QueryMachineGetQuestOnAfterBattle                            @ 006e79cc  body=31, callers=0
//   QueryMachineGetQuestOnAfterLoad                              @ 006e78ec  body=28, callers=0
//   QueryMachineGetQuestOnBeforeBattle                           @ 006e7a0c  body=31, callers=0
//   QueryMachineGetQuestOnBeforeSave                             @ 006e7924  body=28, callers=0
//   QueryMachineGetQuestOnChangeArmy                             @ 006e7a4c  body=31, callers=0
//   QueryMachineGetQuestOnChangeInventory                        @ 006e7a8c  body=31, callers=0
//   QueryMachineGetQuestOnCollideObject                          @ 006e7acc  body=31, callers=0
//   QueryMachineGetQuestOnInitial                                @ 006e78b4  body=28, callers=0
//   QueryMachineGetQuestOnProgress                               @ 006e796c  body=28, callers=0
//   QueryMachineGetQuestOnUncollideObject                        @ 006e7b0c  body=31, callers=0
//   QueryMachineGetQuestProgressInterval                         @ 006e79a4  body=14, callers=0
//   QueryMachineGetQuestQueriesHandle                            @ 006e795c  body=14, callers=0
//   QueryMachineGetStateMachineHandle                            @ 006e5f24  body=14, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006e612c
// name:      QueryMachineGetCustomOnAfterLoad
// signature: DWS-native: function QueryMachineGetCustomOnAfterLoad : String
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineGetCustomOnAfterLoad : String */

char * __stdcall QueryMachineGetCustomOnAfterLoad(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x5c));
  return pcVar2;
}


// ====================================================================== //
// addr:      006e6164
// name:      QueryMachineGetCustomOnBeforeSave
// signature: DWS-native: function QueryMachineGetCustomOnBeforeSave : String
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineGetCustomOnBeforeSave : String */

char * __stdcall QueryMachineGetCustomOnBeforeSave(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x60));
  return pcVar2;
}


// ====================================================================== //
// addr:      006e60f4
// name:      QueryMachineGetCustomOnInitial
// signature: DWS-native: function QueryMachineGetCustomOnInitial : String
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineGetCustomOnInitial : String */

char * __stdcall QueryMachineGetCustomOnInitial(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x58));
  return pcVar2;
}


// ====================================================================== //
// addr:      006e61ac
// name:      QueryMachineGetCustomQueriesHandle
// signature: DWS-native: function QueryMachineGetCustomQueriesHandle : Integer
// body_size: 14
// callers (0): (none)
// callees (2): FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineGetCustomQueriesHandle : Integer */

int __stdcall QueryMachineGetCustomQueriesHandle(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  return *(int *)(iVar1 + 0x54);
}


// ====================================================================== //
// addr:      006e6020
// name:      QueryMachineGetExecutedEvent
// signature: DWS-native: function QueryMachineGetExecutedEvent : String
// body_size: 41
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineGetExecutedEvent : String */

char * __stdcall QueryMachineGetExecutedEvent(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,
                                *(undefined4 *)
                                 (PTR_PTR_008fcb94 + (uint)*(byte *)(*(int *)(iVar1 + 0x34) + 8) * 4
                                 ));
  return pcVar2;
}


// ====================================================================== //
// addr:      006e600c
// name:      QueryMachineGetExecutedHandle
// signature: DWS-native: function QueryMachineGetExecutedHandle : Integer
// body_size: 17
// callers (0): (none)
// callees (2): FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineGetExecutedHandle : Integer */

int __stdcall QueryMachineGetExecutedHandle(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  return *(int *)(*(int *)(iVar1 + 0x34) + 4);
}


// ====================================================================== //
// addr:      006e6084
// name:      QueryMachineGetOnAfterLoad
// signature: DWS-native: function QueryMachineGetOnAfterLoad : String
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineGetOnAfterLoad : String */

char * __stdcall QueryMachineGetOnAfterLoad(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x44));
  return pcVar2;
}


// ====================================================================== //
// addr:      006e60bc
// name:      QueryMachineGetOnBeforeSave
// signature: DWS-native: function QueryMachineGetOnBeforeSave : String
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineGetOnBeforeSave : String */

char * __stdcall QueryMachineGetOnBeforeSave(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x48));
  return pcVar2;
}


// ====================================================================== //
// addr:      006e604c
// name:      QueryMachineGetOnInitial
// signature: DWS-native: function QueryMachineGetOnInitial : String
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineGetOnInitial : String */

char * __stdcall QueryMachineGetOnInitial(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x40));
  return pcVar2;
}


// ====================================================================== //
// addr:      006e619c
// name:      QueryMachineGetQueriesHandle
// signature: DWS-native: function QueryMachineGetQueriesHandle : Integer
// body_size: 14
// callers (0): (none)
// callees (2): FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineGetQueriesHandle : Integer */

int __stdcall QueryMachineGetQueriesHandle(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  return *(int *)(iVar1 + 0x4c);
}


// ====================================================================== //
// addr:      006e79cc
// name:      QueryMachineGetQuestOnAfterBattle
// signature: DWS-native: function QueryMachineGetQuestOnAfterBattle : String
// body_size: 31
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineGetQuestOnAfterBattle : String */

char * __stdcall QueryMachineGetQuestOnAfterBattle(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x88));
  return pcVar2;
}


// ====================================================================== //
// addr:      006e78ec
// name:      QueryMachineGetQuestOnAfterLoad
// signature: DWS-native: function QueryMachineGetQuestOnAfterLoad : String
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineGetQuestOnAfterLoad : String */

char * __stdcall QueryMachineGetQuestOnAfterLoad(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x6c));
  return pcVar2;
}


// ====================================================================== //
// addr:      006e7a0c
// name:      QueryMachineGetQuestOnBeforeBattle
// signature: DWS-native: function QueryMachineGetQuestOnBeforeBattle : String
// body_size: 31
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineGetQuestOnBeforeBattle : String */

char * __stdcall QueryMachineGetQuestOnBeforeBattle(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x8c));
  return pcVar2;
}


// ====================================================================== //
// addr:      006e7924
// name:      QueryMachineGetQuestOnBeforeSave
// signature: DWS-native: function QueryMachineGetQuestOnBeforeSave : String
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineGetQuestOnBeforeSave : String */

char * __stdcall QueryMachineGetQuestOnBeforeSave(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x70));
  return pcVar2;
}


// ====================================================================== //
// addr:      006e7a4c
// name:      QueryMachineGetQuestOnChangeArmy
// signature: DWS-native: function QueryMachineGetQuestOnChangeArmy : String
// body_size: 31
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineGetQuestOnChangeArmy : String */

char * __stdcall QueryMachineGetQuestOnChangeArmy(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x90));
  return pcVar2;
}


// ====================================================================== //
// addr:      006e7a8c
// name:      QueryMachineGetQuestOnChangeInventory
// signature: DWS-native: function QueryMachineGetQuestOnChangeInventory : String
// body_size: 31
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineGetQuestOnChangeInventory : String */

char * __stdcall QueryMachineGetQuestOnChangeInventory(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x90));
  return pcVar2;
}


// ====================================================================== //
// addr:      006e7acc
// name:      QueryMachineGetQuestOnCollideObject
// signature: DWS-native: function QueryMachineGetQuestOnCollideObject : String
// body_size: 31
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineGetQuestOnCollideObject : String */

char * __stdcall QueryMachineGetQuestOnCollideObject(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x98));
  return pcVar2;
}


// ====================================================================== //
// addr:      006e78b4
// name:      QueryMachineGetQuestOnInitial
// signature: DWS-native: function QueryMachineGetQuestOnInitial : String
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineGetQuestOnInitial : String */

char * __stdcall QueryMachineGetQuestOnInitial(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x68));
  return pcVar2;
}


// ====================================================================== //
// addr:      006e796c
// name:      QueryMachineGetQuestOnProgress
// signature: DWS-native: function QueryMachineGetQuestOnProgress : String
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineGetQuestOnProgress : String */

char * __stdcall QueryMachineGetQuestOnProgress(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x74));
  return pcVar2;
}


// ====================================================================== //
// addr:      006e7b0c
// name:      QueryMachineGetQuestOnUncollideObject
// signature: DWS-native: function QueryMachineGetQuestOnUncollideObject : String
// body_size: 31
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineGetQuestOnUncollideObject : String */

char * __stdcall QueryMachineGetQuestOnUncollideObject(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(iVar1 + 0x9c));
  return pcVar2;
}


// ====================================================================== //
// addr:      006e79a4
// name:      QueryMachineGetQuestProgressInterval
// signature: DWS-native: function QueryMachineGetQuestProgressInterval : Integer
// body_size: 14
// callers (0): (none)
// callees (2): FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineGetQuestProgressInterval : Integer */

int __stdcall QueryMachineGetQuestProgressInterval(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  return *(int *)(iVar1 + 0x78);
}


// ====================================================================== //
// addr:      006e795c
// name:      QueryMachineGetQuestQueriesHandle
// signature: DWS-native: function QueryMachineGetQuestQueriesHandle : Integer
// body_size: 14
// callers (0): (none)
// callees (2): FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineGetQuestQueriesHandle : Integer */

int __stdcall QueryMachineGetQuestQueriesHandle(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  return *(int *)(iVar1 + 100);
}


// ====================================================================== //
// addr:      006e5f24
// name:      QueryMachineGetStateMachineHandle
// signature: DWS-native: function QueryMachineGetStateMachineHandle : Integer
// body_size: 14
// callers (0): (none)
// callees (2): FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineGetStateMachineHandle : Integer */

int __stdcall QueryMachineGetStateMachineHandle(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  return *(int *)(iVar1 + 0x30);
}


