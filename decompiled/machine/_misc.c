// =============================================================== //
// Bucket: machine/_misc
// Functions: 17
// =============================================================== //
//
// Table of contents:
//   MachineLibrarySaveSerialsToFile                              @ 006c56c0  body=25, callers=0
//   MachineLibraryToSerialTypes                                  @ 006c56dc  body=20, callers=0
//   QueryMachineDestroy                                          @ 006e5e14  body=11, callers=0
//   QueryMachineExecuteQuestOnAfterBattle                        @ 006e7b4c  body=57, callers=0
//   QueryMachineExecuteQuestOnBeforeBattle                       @ 006e7b88  body=57, callers=0
//   QueryMachineExecuteQuestOnChangeArmy                         @ 006e7bc4  body=57, callers=0
//   QueryMachineExecuteQuestOnChangeInventory                    @ 006e7c00  body=57, callers=0
//   QueryMachineExecuteQuestOnCollideObject                      @ 006e7c3c  body=57, callers=0
//   QueryMachineExecuteQuestOnUncollideObject                    @ 006e7c78  body=57, callers=0
//   QueryMachineExecuteState                                     @ 006e5f34  body=137, callers=0
//   QueryMachineIsExecutedEvent                                  @ 006e5ff8  body=18, callers=0
//   QueryMachineIsQueryHandle                                    @ 006e5fdc  body=25, callers=0
//   QueryMachineIsResultHandle                                   @ 006e5fc0  body=25, callers=0
//   QueryMachineLoadFromParserFile                               @ 006e5e3c  body=25, callers=0
//   QueryMachineLoadRuntimeFromParserFile                        @ 006e5de8  body=44, callers=0
//   QueryMachineSaveRuntimeToParserFile                          @ 006e5dbc  body=44, callers=0
//   QueryMachineSaveToParserFile                                 @ 006e5e20  body=25, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006c56c0
// name:      MachineLibrarySaveSerialsToFile
// signature: DWS-native: procedure MachineLibrarySaveSerialsToFile(const filename: String)
// body_size: 25
// callers (0): (none)
// callees (3): FUN_0056ad58, FUN_00705e7c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MachineLibrarySaveSerialsToFile(const filename: String) */

void __stdcall MachineLibrarySaveSerialsToFile(char *filename)

{
  undefined4 uVar1;
  
  GetDMScriptRoot();
  uVar1 = FUN_00705e7c();
  FUN_0056ad58(uVar1,filename);
  return;
}


// ====================================================================== //
// addr:      006c56dc
// name:      MachineLibraryToSerialTypes
// signature: DWS-native: procedure MachineLibraryToSerialTypes(const clean: Boolean)
// body_size: 20
// callers (0): (none)
// callees (2): FUN_0070bef0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MachineLibraryToSerialTypes(const clean: Boolean) */

void __stdcall MachineLibraryToSerialTypes(bool clean)

{
  undefined4 uVar1;
  
  uVar1 = GetDMScriptRoot();
  FUN_0070bef0(uVar1,clean);
  return;
}


// ====================================================================== //
// addr:      006e5e14
// name:      QueryMachineDestroy
// signature: DWS-native: procedure QueryMachineDestroy
// body_size: 11
// callers (0): (none)
// callees (2): FUN_00705e8c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineDestroy */

void __stdcall QueryMachineDestroy(void)

{
  GetDMScriptRoot();
  FUN_00705e8c();
  return;
}


// ====================================================================== //
// addr:      006e7b4c
// name:      QueryMachineExecuteQuestOnAfterBattle
// signature: DWS-native: procedure QueryMachineExecuteQuestOnAfterBattle
// body_size: 57
// callers (0): (none)
// callees (3): FUN_005e2ae0, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineExecuteQuestOnAfterBattle */

void __stdcall QueryMachineExecuteQuestOnAfterBattle(void)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  
  GetDMScriptRoot();
  iVar2 = FUN_00705e48();
  if (*(int *)(iVar2 + 0x88) != 0) {
    uVar4 = 0;
    GetDMScriptRoot();
    iVar2 = FUN_00705e48();
    uVar1 = *(undefined4 *)(iVar2 + 0x88);
    GetDMScriptRoot();
    uVar3 = FUN_00705e48();
    FUN_005e2ae0(uVar3,uVar1,0,uVar4);
  }
  return;
}


// ====================================================================== //
// addr:      006e7b88
// name:      QueryMachineExecuteQuestOnBeforeBattle
// signature: DWS-native: procedure QueryMachineExecuteQuestOnBeforeBattle
// body_size: 57
// callers (0): (none)
// callees (3): FUN_005e2ae0, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineExecuteQuestOnBeforeBattle */

void __stdcall QueryMachineExecuteQuestOnBeforeBattle(void)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  
  GetDMScriptRoot();
  iVar2 = FUN_00705e48();
  if (*(int *)(iVar2 + 0x8c) != 0) {
    uVar4 = 0;
    GetDMScriptRoot();
    iVar2 = FUN_00705e48();
    uVar1 = *(undefined4 *)(iVar2 + 0x8c);
    GetDMScriptRoot();
    uVar3 = FUN_00705e48();
    FUN_005e2ae0(uVar3,uVar1,0,uVar4);
  }
  return;
}


// ====================================================================== //
// addr:      006e7bc4
// name:      QueryMachineExecuteQuestOnChangeArmy
// signature: DWS-native: procedure QueryMachineExecuteQuestOnChangeArmy
// body_size: 57
// callers (0): (none)
// callees (3): FUN_005e2ae0, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineExecuteQuestOnChangeArmy */

void __stdcall QueryMachineExecuteQuestOnChangeArmy(void)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  
  GetDMScriptRoot();
  iVar2 = FUN_00705e48();
  if (*(int *)(iVar2 + 0x90) != 0) {
    uVar4 = 0;
    GetDMScriptRoot();
    iVar2 = FUN_00705e48();
    uVar1 = *(undefined4 *)(iVar2 + 0x90);
    GetDMScriptRoot();
    uVar3 = FUN_00705e48();
    FUN_005e2ae0(uVar3,uVar1,0,uVar4);
  }
  return;
}


// ====================================================================== //
// addr:      006e7c00
// name:      QueryMachineExecuteQuestOnChangeInventory
// signature: DWS-native: procedure QueryMachineExecuteQuestOnChangeInventory
// body_size: 57
// callers (0): (none)
// callees (3): FUN_005e2ae0, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineExecuteQuestOnChangeInventory */

void __stdcall QueryMachineExecuteQuestOnChangeInventory(void)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  
  GetDMScriptRoot();
  iVar2 = FUN_00705e48();
  if (*(int *)(iVar2 + 0x94) != 0) {
    uVar4 = 0;
    GetDMScriptRoot();
    iVar2 = FUN_00705e48();
    uVar1 = *(undefined4 *)(iVar2 + 0x94);
    GetDMScriptRoot();
    uVar3 = FUN_00705e48();
    FUN_005e2ae0(uVar3,uVar1,0,uVar4);
  }
  return;
}


// ====================================================================== //
// addr:      006e7c3c
// name:      QueryMachineExecuteQuestOnCollideObject
// signature: DWS-native: procedure QueryMachineExecuteQuestOnCollideObject
// body_size: 57
// callers (0): (none)
// callees (3): FUN_005e2ae0, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineExecuteQuestOnCollideObject */

void __stdcall QueryMachineExecuteQuestOnCollideObject(void)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  
  GetDMScriptRoot();
  iVar2 = FUN_00705e48();
  if (*(int *)(iVar2 + 0x98) != 0) {
    uVar4 = 5;
    GetDMScriptRoot();
    iVar2 = FUN_00705e48();
    uVar1 = *(undefined4 *)(iVar2 + 0x98);
    GetDMScriptRoot();
    uVar3 = FUN_00705e48();
    FUN_005e2ae0(uVar3,uVar1,0,uVar4);
  }
  return;
}


// ====================================================================== //
// addr:      006e7c78
// name:      QueryMachineExecuteQuestOnUncollideObject
// signature: DWS-native: procedure QueryMachineExecuteQuestOnUncollideObject
// body_size: 57
// callers (0): (none)
// callees (3): FUN_005e2ae0, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineExecuteQuestOnUncollideObject */

void __stdcall QueryMachineExecuteQuestOnUncollideObject(void)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  
  GetDMScriptRoot();
  iVar2 = FUN_00705e48();
  if (*(int *)(iVar2 + 0x9c) != 0) {
    uVar4 = 6;
    GetDMScriptRoot();
    iVar2 = FUN_00705e48();
    uVar1 = *(undefined4 *)(iVar2 + 0x9c);
    GetDMScriptRoot();
    uVar3 = FUN_00705e48();
    FUN_005e2ae0(uVar3,uVar1,0,uVar4);
  }
  return;
}


// ====================================================================== //
// addr:      006e5f34
// name:      QueryMachineExecuteState
// signature: DWS-native: procedure QueryMachineExecuteState(const state : String; const exechandle : Integer; const execevent : String)
// body_size: 137
// callers (0): (none)
// callees (6): FUN_005e2ae0, FUN_00705e48, FUN_00705f70, FUN_00705fb8, FUN_00895358, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineExecuteState(const state : String; const exechandle : Integer;
   const execevent : String) */

void __stdcall QueryMachineExecuteState(char *state,int exechandle,char *execevent)

{
  undefined4 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar1 = FUN_00895358(PTR_PTR_008fcb94,7,execevent,0);
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00705fb8(uVar2,exechandle);
  if (iVar3 == 0) {
    uVar2 = GetDMScriptRoot();
    iVar3 = FUN_00705f70(uVar2,exechandle);
    if (iVar3 == 0) {
      GetDMScriptRoot();
      uVar2 = FUN_00705e48();
      FUN_005e2ae0(uVar2,state,0,uVar1);
    }
    else {
      GetDMScriptRoot();
      uVar2 = FUN_00705e48();
      FUN_005e2ae0(uVar2,state,exechandle,uVar1);
    }
  }
  else {
    GetDMScriptRoot();
    uVar2 = FUN_00705e48();
    FUN_005e2ae0(uVar2,state,exechandle,uVar1);
  }
  return;
}


// ====================================================================== //
// addr:      006e5ff8
// name:      QueryMachineIsExecutedEvent
// signature: DWS-native: function QueryMachineIsExecutedEvent : Boolean
// body_size: 18
// callers (0): (none)
// callees (2): FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineIsExecutedEvent : Boolean */

bool __stdcall QueryMachineIsExecutedEvent(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  return *(int *)(iVar1 + 0x34) != 0;
}


// ====================================================================== //
// addr:      006e5fdc
// name:      QueryMachineIsQueryHandle
// signature: DWS-native: function QueryMachineIsQueryHandle(const handle : Integer) : Boolean
// body_size: 25
// callers (0): (none)
// callees (2): FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineIsQueryHandle(const handle : Integer) : Boolean */

bool __stdcall QueryMachineIsQueryHandle(int handle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,handle);
  return iVar2 != 0;
}


// ====================================================================== //
// addr:      006e5fc0
// name:      QueryMachineIsResultHandle
// signature: DWS-native: function QueryMachineIsResultHandle(const handle : Integer) : Boolean
// body_size: 25
// callers (0): (none)
// callees (2): FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineIsResultHandle(const handle : Integer) : Boolean */

bool __stdcall QueryMachineIsResultHandle(int handle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,handle);
  return iVar2 != 0;
}


// ====================================================================== //
// addr:      006e5e3c
// name:      QueryMachineLoadFromParserFile
// signature: DWS-native: procedure QueryMachineLoadFromParserFile(const filename : String)
// body_size: 25
// callers (0): (none)
// callees (3): FUN_005e3574, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineLoadFromParserFile(const filename : String) */

void __stdcall QueryMachineLoadFromParserFile(char *filename)

{
  undefined4 uVar1;
  
  GetDMScriptRoot();
  uVar1 = FUN_00705e48();
  FUN_005e3574(uVar1,filename);
  return;
}


// ====================================================================== //
// addr:      006e5de8
// name:      QueryMachineLoadRuntimeFromParserFile
// signature: DWS-native: procedure QueryMachineLoadRuntimeFromParserFile(const filename : String; states, variables, queries, custom, quest : Boolean)
// body_size: 44
// callers (0): (none)
// callees (3): FUN_005e4594, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineLoadRuntimeFromParserFile(const filename : String; states,
   variables, queries, custom, quest : Boolean) */

void __stdcall
QueryMachineLoadRuntimeFromParserFile
          (char *filename,bool states,bool variables,bool queries,bool custom,bool quest)

{
  uint uVar1;
  uint uVar2;
  uint uVar3;
  uint uVar4;
  undefined4 uVar5;
  
  uVar1 = (uint)variables;
  uVar2 = (uint)queries;
  uVar3 = (uint)custom;
  uVar4 = (uint)quest;
  GetDMScriptRoot();
  uVar5 = FUN_00705e48();
  FUN_005e4594(uVar5,filename,states,uVar4,uVar3,uVar2,uVar1);
  return;
}


// ====================================================================== //
// addr:      006e5dbc
// name:      QueryMachineSaveRuntimeToParserFile
// signature: DWS-native: procedure QueryMachineSaveRuntimeToParserFile(const filename : String; states, variables, queries, custom, quest : Boolean)
// body_size: 44
// callers (0): (none)
// callees (3): FUN_005e40e8, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineSaveRuntimeToParserFile(const filename : String; states,
   variables, queries, custom, quest : Boolean) */

void __stdcall
QueryMachineSaveRuntimeToParserFile
          (char *filename,bool states,bool variables,bool queries,bool custom,bool quest)

{
  uint uVar1;
  uint uVar2;
  uint uVar3;
  uint uVar4;
  undefined4 uVar5;
  
  uVar1 = (uint)variables;
  uVar2 = (uint)queries;
  uVar3 = (uint)custom;
  uVar4 = (uint)quest;
  GetDMScriptRoot();
  uVar5 = FUN_00705e48();
  FUN_005e40e8(uVar5,filename,states,uVar4,uVar3,uVar2,uVar1);
  return;
}


// ====================================================================== //
// addr:      006e5e20
// name:      QueryMachineSaveToParserFile
// signature: DWS-native: procedure QueryMachineSaveToParserFile(const filename : String)
// body_size: 25
// callers (0): (none)
// callees (3): FUN_005e3518, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineSaveToParserFile(const filename : String) */

void __stdcall QueryMachineSaveToParserFile(char *filename)

{
  undefined4 uVar1;
  
  GetDMScriptRoot();
  uVar1 = FUN_00705e48();
  FUN_005e3518(uVar1,filename);
  return;
}


