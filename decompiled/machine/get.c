// =============================================================== //
// Bucket: machine/get
// Functions: 23
// =============================================================== //
//
// Table of contents:
//   QueryMachineGetCustomOnAfterLoad                             @ 006e612c  body=28, c=0/3
//   QueryMachineGetCustomOnBeforeSave                            @ 006e6164  body=28, c=0/3
//   QueryMachineGetCustomOnInitial                               @ 006e60f4  body=28, c=0/3
//   QueryMachineGetCustomQueriesHandle                           @ 006e61ac  body=14, c=0/2
//   QueryMachineGetExecutedEvent                                 @ 006e6020  body=41, c=0/3
//   QueryMachineGetExecutedHandle                                @ 006e600c  body=17, c=0/2
//   QueryMachineGetOnAfterLoad                                   @ 006e6084  body=28, c=0/3
//   QueryMachineGetOnBeforeSave                                  @ 006e60bc  body=28, c=0/3
//   QueryMachineGetOnInitial                                     @ 006e604c  body=28, c=0/3
//   QueryMachineGetQueriesHandle                                 @ 006e619c  body=14, c=0/2
//   QueryMachineGetQuestOnAfterBattle                            @ 006e79cc  body=31, c=0/3
//   QueryMachineGetQuestOnAfterLoad                              @ 006e78ec  body=28, c=0/3
//   QueryMachineGetQuestOnBeforeBattle                           @ 006e7a0c  body=31, c=0/3
//   QueryMachineGetQuestOnBeforeSave                             @ 006e7924  body=28, c=0/3
//   QueryMachineGetQuestOnChangeArmy                             @ 006e7a4c  body=31, c=0/3
//   QueryMachineGetQuestOnChangeInventory                        @ 006e7a8c  body=31, c=0/3
//   QueryMachineGetQuestOnCollideObject                          @ 006e7acc  body=31, c=0/3
//   QueryMachineGetQuestOnInitial                                @ 006e78b4  body=28, c=0/3
//   QueryMachineGetQuestOnProgress                               @ 006e796c  body=28, c=0/3
//   QueryMachineGetQuestOnUncollideObject                        @ 006e7b0c  body=31, c=0/3
//   QueryMachineGetQuestProgressInterval                         @ 006e79a4  body=14, c=0/2
//   QueryMachineGetQuestQueriesHandle                            @ 006e795c  body=14, c=0/2
//   QueryMachineGetStateMachineHandle                            @ 006e5f24  body=14, c=0/2
//
// =============================================================== //

// --- QueryMachineGetCustomOnAfterLoad  @006e612c  body=28  c=0/3 ---
//   callees: FUN_00705e48, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function QueryMachineGetCustomOnAfterLoad : String */

char * __stdcall QueryMachineGetCustomOnAfterLoad(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  pcVar2 = (char *)_System_LStrAsg(in_stack_00000004,*(undefined4 *)(iVar1 + 0x5c));
  return pcVar2;
}


// --- QueryMachineGetCustomOnBeforeSave  @006e6164  body=28  c=0/3 ---
//   callees: FUN_00705e48, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function QueryMachineGetCustomOnBeforeSave : String */

char * __stdcall QueryMachineGetCustomOnBeforeSave(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  pcVar2 = (char *)_System_LStrAsg(in_stack_00000004,*(undefined4 *)(iVar1 + 0x60));
  return pcVar2;
}


// --- QueryMachineGetCustomOnInitial  @006e60f4  body=28  c=0/3 ---
//   callees: FUN_00705e48, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function QueryMachineGetCustomOnInitial : String */

char * __stdcall QueryMachineGetCustomOnInitial(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  pcVar2 = (char *)_System_LStrAsg(in_stack_00000004,*(undefined4 *)(iVar1 + 0x58));
  return pcVar2;
}


// --- QueryMachineGetCustomQueriesHandle  @006e61ac  body=14  c=0/2 ---
//   callees: FUN_00705e48, GetDMScriptRoot


/* DWS-native: function QueryMachineGetCustomQueriesHandle : Integer */

int __stdcall QueryMachineGetCustomQueriesHandle(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  return *(int *)(iVar1 + 0x54);
}


// --- QueryMachineGetExecutedEvent  @006e6020  body=41  c=0/3 ---
//   callees: FUN_00705e48, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function QueryMachineGetExecutedEvent : String */

char * __stdcall QueryMachineGetExecutedEvent(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  pcVar2 = (char *)_System_LStrAsg(in_stack_00000004,
                                   *(undefined4 *)
                                    (PTR_PTR_008fcb94 +
                                    (uint)*(byte *)(*(int *)(iVar1 + 0x34) + 8) * 4));
  return pcVar2;
}


// --- QueryMachineGetExecutedHandle  @006e600c  body=17  c=0/2 ---
//   callees: FUN_00705e48, GetDMScriptRoot


/* DWS-native: function QueryMachineGetExecutedHandle : Integer */

int __stdcall QueryMachineGetExecutedHandle(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  return *(int *)(*(int *)(iVar1 + 0x34) + 4);
}


// --- QueryMachineGetOnAfterLoad  @006e6084  body=28  c=0/3 ---
//   callees: FUN_00705e48, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function QueryMachineGetOnAfterLoad : String */

char * __stdcall QueryMachineGetOnAfterLoad(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  pcVar2 = (char *)_System_LStrAsg(in_stack_00000004,*(undefined4 *)(iVar1 + 0x44));
  return pcVar2;
}


// --- QueryMachineGetOnBeforeSave  @006e60bc  body=28  c=0/3 ---
//   callees: FUN_00705e48, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function QueryMachineGetOnBeforeSave : String */

char * __stdcall QueryMachineGetOnBeforeSave(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  pcVar2 = (char *)_System_LStrAsg(in_stack_00000004,*(undefined4 *)(iVar1 + 0x48));
  return pcVar2;
}


// --- QueryMachineGetOnInitial  @006e604c  body=28  c=0/3 ---
//   callees: FUN_00705e48, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function QueryMachineGetOnInitial : String */

char * __stdcall QueryMachineGetOnInitial(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  pcVar2 = (char *)_System_LStrAsg(in_stack_00000004,*(undefined4 *)(iVar1 + 0x40));
  return pcVar2;
}


// --- QueryMachineGetQueriesHandle  @006e619c  body=14  c=0/2 ---
//   callees: FUN_00705e48, GetDMScriptRoot


/* DWS-native: function QueryMachineGetQueriesHandle : Integer */

int __stdcall QueryMachineGetQueriesHandle(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  return *(int *)(iVar1 + 0x4c);
}


// --- QueryMachineGetQuestOnAfterBattle  @006e79cc  body=31  c=0/3 ---
//   callees: FUN_00705e48, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function QueryMachineGetQuestOnAfterBattle : String */

char * __stdcall QueryMachineGetQuestOnAfterBattle(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  pcVar2 = (char *)_System_LStrAsg(in_stack_00000004,*(undefined4 *)(iVar1 + 0x88));
  return pcVar2;
}


// --- QueryMachineGetQuestOnAfterLoad  @006e78ec  body=28  c=0/3 ---
//   callees: FUN_00705e48, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function QueryMachineGetQuestOnAfterLoad : String */

char * __stdcall QueryMachineGetQuestOnAfterLoad(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  pcVar2 = (char *)_System_LStrAsg(in_stack_00000004,*(undefined4 *)(iVar1 + 0x6c));
  return pcVar2;
}


// --- QueryMachineGetQuestOnBeforeBattle  @006e7a0c  body=31  c=0/3 ---
//   callees: FUN_00705e48, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function QueryMachineGetQuestOnBeforeBattle : String */

char * __stdcall QueryMachineGetQuestOnBeforeBattle(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  pcVar2 = (char *)_System_LStrAsg(in_stack_00000004,*(undefined4 *)(iVar1 + 0x8c));
  return pcVar2;
}


// --- QueryMachineGetQuestOnBeforeSave  @006e7924  body=28  c=0/3 ---
//   callees: FUN_00705e48, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function QueryMachineGetQuestOnBeforeSave : String */

char * __stdcall QueryMachineGetQuestOnBeforeSave(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  pcVar2 = (char *)_System_LStrAsg(in_stack_00000004,*(undefined4 *)(iVar1 + 0x70));
  return pcVar2;
}


// --- QueryMachineGetQuestOnChangeArmy  @006e7a4c  body=31  c=0/3 ---
//   callees: FUN_00705e48, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function QueryMachineGetQuestOnChangeArmy : String */

char * __stdcall QueryMachineGetQuestOnChangeArmy(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  pcVar2 = (char *)_System_LStrAsg(in_stack_00000004,*(undefined4 *)(iVar1 + 0x90));
  return pcVar2;
}


// --- QueryMachineGetQuestOnChangeInventory  @006e7a8c  body=31  c=0/3 ---
//   callees: FUN_00705e48, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function QueryMachineGetQuestOnChangeInventory : String */

char * __stdcall QueryMachineGetQuestOnChangeInventory(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  pcVar2 = (char *)_System_LStrAsg(in_stack_00000004,*(undefined4 *)(iVar1 + 0x90));
  return pcVar2;
}


// --- QueryMachineGetQuestOnCollideObject  @006e7acc  body=31  c=0/3 ---
//   callees: FUN_00705e48, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function QueryMachineGetQuestOnCollideObject : String */

char * __stdcall QueryMachineGetQuestOnCollideObject(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  pcVar2 = (char *)_System_LStrAsg(in_stack_00000004,*(undefined4 *)(iVar1 + 0x98));
  return pcVar2;
}


// --- QueryMachineGetQuestOnInitial  @006e78b4  body=28  c=0/3 ---
//   callees: FUN_00705e48, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function QueryMachineGetQuestOnInitial : String */

char * __stdcall QueryMachineGetQuestOnInitial(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  pcVar2 = (char *)_System_LStrAsg(in_stack_00000004,*(undefined4 *)(iVar1 + 0x68));
  return pcVar2;
}


// --- QueryMachineGetQuestOnProgress  @006e796c  body=28  c=0/3 ---
//   callees: FUN_00705e48, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function QueryMachineGetQuestOnProgress : String */

char * __stdcall QueryMachineGetQuestOnProgress(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  pcVar2 = (char *)_System_LStrAsg(in_stack_00000004,*(undefined4 *)(iVar1 + 0x74));
  return pcVar2;
}


// --- QueryMachineGetQuestOnUncollideObject  @006e7b0c  body=31  c=0/3 ---
//   callees: FUN_00705e48, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function QueryMachineGetQuestOnUncollideObject : String */

char * __stdcall QueryMachineGetQuestOnUncollideObject(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  pcVar2 = (char *)_System_LStrAsg(in_stack_00000004,*(undefined4 *)(iVar1 + 0x9c));
  return pcVar2;
}


// --- QueryMachineGetQuestProgressInterval  @006e79a4  body=14  c=0/2 ---
//   callees: FUN_00705e48, GetDMScriptRoot


/* DWS-native: function QueryMachineGetQuestProgressInterval : Integer */

int __stdcall QueryMachineGetQuestProgressInterval(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  return *(int *)(iVar1 + 0x78);
}


// --- QueryMachineGetQuestQueriesHandle  @006e795c  body=14  c=0/2 ---
//   callees: FUN_00705e48, GetDMScriptRoot


/* DWS-native: function QueryMachineGetQuestQueriesHandle : Integer */

int __stdcall QueryMachineGetQuestQueriesHandle(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  return *(int *)(iVar1 + 100);
}


// --- QueryMachineGetStateMachineHandle  @006e5f24  body=14  c=0/2 ---
//   callees: FUN_00705e48, GetDMScriptRoot


/* DWS-native: function QueryMachineGetStateMachineHandle : Integer */

int __stdcall QueryMachineGetStateMachineHandle(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  return *(int *)(iVar1 + 0x30);
}


