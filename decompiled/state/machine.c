// =============================================================== //
// Bucket: state/machine
// Functions: 74
// =============================================================== //
//
// Table of contents:
//   GetStateMachineFileName                                      @ 006c3af4  body=40, callers=0
//   StateMachineClear                                            @ 006c3a18  body=27, callers=0
//   StateMachineClearStates                                      @ 006c3a34  body=27, callers=0
//   StateMachineClearVariables                                   @ 006c39fc  body=28, callers=0
//   StateMachineCurrentState                                     @ 006c3ba8  body=61, callers=0
//   StateMachineDeleteVariableByIndex                            @ 006c3ebc  body=35, callers=0
//   StateMachineExecuteByInd                                     @ 006c4d3c  body=32, callers=0
//   StateMachineExecuteState                                     @ 006c3c08  body=52, callers=0
//   StateMachineGetArgDataByInd                                  @ 006c4f8c  body=45, callers=0
//   StateMachineGetArgIndByKey                                   @ 006c4e70  body=49, callers=0
//   StateMachineGetArgInfoByInd                                  @ 006c4ef8  body=147, callers=0
//   StateMachineGetArgKeyByInd                                   @ 006c4ea4  body=82, callers=0
//   StateMachineGetArgsCount                                     @ 006c4e44  body=42, callers=0
//   StateMachineGetBoolValueByIndex                              @ 006c3e74  body=36, callers=0
//   StateMachineGetBoolValueByName                               @ 006c3d34  body=36, callers=0
//   StateMachineGetFileScript                                    @ 006c3fa0  body=52, callers=0
//   StateMachineGetFloatValueByIndex                             @ 006c3dd8  body=48, callers=0
//   StateMachineGetFloatValueByName                              @ 006c3c98  body=48, callers=0
//   StateMachineGetGUISMHandle                                   @ 006c4b00  body=20, callers=0
//   StateMachineGetGrpSMHandle                                   @ 006c4b14  body=39, callers=0
//   StateMachineGetGrpSMHandleByRaceInd                          @ 006c4bb4  body=39, callers=0
//   StateMachineGetIndexByName                                   @ 006c3ee0  body=41, callers=0
//   StateMachineGetIntValueByIndex                               @ 006c3e2c  body=36, callers=0
//   StateMachineGetIntValueByName                                @ 006c3cec  body=36, callers=0
//   StateMachineGetMapSMHandle                                   @ 006c4af0  body=15, callers=0
//   StateMachineGetNameByIndex                                   @ 006c3f0c  body=41, callers=0
//   StateMachineGetObjSMHandle                                   @ 006c4b64  body=80, callers=0
//   StateMachineGetObjSMHandleByRaceInd                          @ 006c4c04  body=93, callers=0
//   StateMachineGetOwnerHndByHandle                              @ 006c4c64  body=31, callers=0
//   StateMachineGetPlrSMHandle                                   @ 006c4b3c  body=39, callers=0
//   StateMachineGetPlrSMHandleByRaceInd                          @ 006c4bdc  body=39, callers=0
//   StateMachineGetStateHndByInd                                 @ 006c4ce4  body=42, callers=0
//   StateMachineGetStateHndByName                                @ 006c4d10  body=42, callers=0
//   StateMachineGetStateIndByName                                @ 006c4cbc  body=37, callers=0
//   StateMachineGetStateNameByInd                                @ 006c4c84  body=54, callers=0
//   StateMachineGetValueByIndex                                  @ 006c3d7c  body=54, callers=0
//   StateMachineGetValueByName                                   @ 006c3c3c  body=54, callers=0
//   StateMachineGetVarsCount                                     @ 006c3f7c  body=33, callers=0
//   StateMachineGlobalCodeSize                                   @ 006c4040  body=14, callers=0
//   StateMachineGlobalInstrSize                                  @ 006c4030  body=14, callers=0
//   StateMachineGlobalVariablesLoadFromParser                    @ 006c4318  body=51, callers=0
//   StateMachineGlobalVariablesLoadFromStack                     @ 006c434c  body=48, callers=0
//   StateMachineGlobalVariablesSaveToParser                      @ 006c42e0  body=53, callers=0
//   StateMachineGlobalVariablesSaveToStack                       @ 006c437c  body=48, callers=0
//   StateMachineLibraryCodeMD5Checksum                           @ 006c3ff8  body=23, callers=0
//   StateMachineLibraryCodeSize                                  @ 006c4020  body=14, callers=0
//   StateMachineLibraryCompile                                   @ 006c4050  body=147, callers=0
//   StateMachineLibraryFlush                                     @ 006c40e4  body=147, callers=0
//   StateMachineLibraryGet                                       @ 006c3b1c  body=26, callers=0
//   StateMachineLibraryGetOrAdd                                  @ 006c3b38  body=26, callers=0
//   StateMachineLibraryGetOrAddExt                               @ 006c3b54  body=82, callers=0
//   StateMachineLibraryInstrMD5Checksum                          @ 006c3fe0  body=23, callers=0
//   StateMachineLibraryInstrSize                                 @ 006c4010  body=14, callers=0
//   StateMachineLoadFromFile                                     @ 006c3ad0  body=34, callers=0
//   StateMachineLoadGlobal                                       @ 006c4178  body=178, callers=0
//   StateMachineRegisterUnitsToLog                               @ 006c4660  body=462, callers=0
//   StateMachineReloadGUI                                        @ 006c48fc  body=255, callers=0
//   StateMachineReloadGlobal                                     @ 006c422c  body=178, callers=0
//   StateMachineReloadLibrary                                    @ 006c48e8  body=17, callers=0
//   StateMachineReloadScript                                     @ 006c48cc  body=26, callers=0
//   StateMachineSetArgDataByInd                                  @ 006c4fbc  body=77, callers=0
//   StateMachineSetBoolValueByIndex                              @ 006c3e98  body=35, callers=0
//   StateMachineSetBoolValueByName                               @ 006c3d58  body=35, callers=0
//   StateMachineSetFloatValueByIndex                             @ 006c3e08  body=35, callers=0
//   StateMachineSetFloatValueByName                              @ 006c3cc8  body=35, callers=0
//   StateMachineSetIntValueByIndex                               @ 006c3e50  body=35, callers=0
//   StateMachineSetIntValueByName                                @ 006c3d10  body=35, callers=0
//   StateMachineSetNameByIndex                                   @ 006c3f38  body=35, callers=0
//   StateMachineSetValueByIndex                                  @ 006c3db4  body=35, callers=0
//   StateMachineSetValueByName                                   @ 006c3c74  body=35, callers=0
//   StateMachineSetVarsCount                                     @ 006c3f5c  body=32, callers=0
//   StateMachineStateAdd                                         @ 006c3a50  body=48, callers=0
//   StateMachineStateAddCodeLine                                 @ 006c3a80  body=78, callers=0
//   StateMachineSwitchTo                                         @ 006c3be8  body=32, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006c3af4
// name:      GetStateMachineFileName
// signature: DWS-native: function GetStateMachineFileName(const handle: Integer): String
// body_size: 40
// callers (0): (none)
// callees (2): FUN_00405400, FUN_00405454
// ====================================================================== //


/* DWS-native: function GetStateMachineFileName(const handle: Integer): String */

char * __stdcall GetStateMachineFileName(int handle)

{
  char *pcVar1;
  int in_stack_00000008;
  
  if (in_stack_00000008 == 0) {
    pcVar1 = (char *)FUN_00405400(handle);
  }
  else {
    pcVar1 = (char *)FUN_00405454(handle,*(undefined4 *)(in_stack_00000008 + 0x20));
  }
  return pcVar1;
}


// ====================================================================== //
// addr:      006c3a18
// name:      StateMachineClear
// signature: DWS-native: procedure StateMachineClear(const handle: Integer)
// body_size: 27
// callers (0): (none)
// callees (1): FUN_008628bc
// ====================================================================== //


/* DWS-native: procedure StateMachineClear(const handle: Integer) */

void __stdcall StateMachineClear(int handle)

{
  undefined4 uVar1;
  
  uVar1 = *(undefined4 *)(handle + 0x10);
  FUN_008628bc(handle);
  *(undefined4 *)(handle + 0x10) = uVar1;
  return;
}


// ====================================================================== //
// addr:      006c3a34
// name:      StateMachineClearStates
// signature: DWS-native: procedure StateMachineClearStates(const handle: Integer)
// body_size: 27
// callers (0): (none)
// callees (1): FUN_008628f4
// ====================================================================== //


/* DWS-native: procedure StateMachineClearStates(const handle: Integer) */

void __stdcall StateMachineClearStates(int handle)

{
  undefined4 uVar1;
  
  uVar1 = *(undefined4 *)(handle + 0x10);
  FUN_008628f4(handle);
  *(undefined4 *)(handle + 0x10) = uVar1;
  return;
}


// ====================================================================== //
// addr:      006c39fc
// name:      StateMachineClearVariables
// signature: DWS-native: procedure StateMachineClearVariables(const handle: Integer)
// body_size: 28
// callers (0): (none)
// callees (1): FUN_00865314
// ====================================================================== //


/* DWS-native: procedure StateMachineClearVariables(const handle: Integer) */

void __stdcall StateMachineClearVariables(int handle)

{
  undefined4 uVar1;
  
  uVar1 = *(undefined4 *)(handle + 0x10);
  FUN_00865314(*(undefined4 *)(handle + 0x18));
  *(undefined4 *)(handle + 0x10) = uVar1;
  return;
}


// ====================================================================== //
// addr:      006c3ba8
// name:      StateMachineCurrentState
// signature: DWS-native: function StateMachineCurrentState(const handle: Integer): String
// body_size: 61
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00706000, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateMachineCurrentState(const handle: Integer): String */

char * __stdcall StateMachineCurrentState(int handle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706000(uVar1,in_stack_00000008);
  if ((iVar2 == 0) || (*(int *)(iVar2 + 8) == 0)) {
    pcVar3 = (char *)FUN_00405400(handle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(handle,*(undefined4 *)(*(int *)(iVar2 + 8) + 8));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006c3ebc
// name:      StateMachineDeleteVariableByIndex
// signature: DWS-native: procedure StateMachineDeleteVariableByIndex(const handle: Integer; const index: Integer)
// body_size: 35
// callers (0): (none)
// callees (3): FUN_00706000, FUN_0086581c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure StateMachineDeleteVariableByIndex(const handle: Integer; const index:
   Integer) */

void __stdcall StateMachineDeleteVariableByIndex(int handle,int index)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706000(uVar1,handle);
  if (iVar2 != 0) {
    FUN_0086581c(*(undefined4 *)(iVar2 + 0x18),index);
  }
  return;
}


// ====================================================================== //
// addr:      006c4d3c
// name:      StateMachineExecuteByInd
// signature: DWS-native: procedure StateMachineExecuteByInd(const smhnd, stateind: Integer)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_00706000, FUN_00863934, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure StateMachineExecuteByInd(const smhnd, stateind: Integer) */

void __stdcall StateMachineExecuteByInd(int smhnd,int stateind)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706000(uVar1,smhnd);
  if (iVar2 != 0) {
    FUN_00863934(iVar2,stateind);
  }
  return;
}


// ====================================================================== //
// addr:      006c3c08
// name:      StateMachineExecuteState
// signature: DWS-native: procedure StateMachineExecuteState(const handle: Integer; const state: String; const taghandle: Integer)
// body_size: 52
// callers (0): (none)
// callees (3): FUN_00706000, FUN_008638e0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure StateMachineExecuteState(const handle: Integer; const state: String; const
   taghandle: Integer) */

void __stdcall StateMachineExecuteState(int handle,char *state,int taghandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706000(uVar1,handle);
  if (iVar2 != 0) {
    uVar1 = *(undefined4 *)(iVar2 + 0x10);
    *(int *)(iVar2 + 0x10) = taghandle;
    FUN_008638e0(iVar2,state);
    *(undefined4 *)(iVar2 + 0x10) = uVar1;
  }
  return;
}


// ====================================================================== //
// addr:      006c4f8c
// name:      StateMachineGetArgDataByInd
// signature: DWS-native: function StateMachineGetArgDataByInd(const smhnd, argind: Integer): Pointer
// body_size: 45
// callers (0): (none)
// callees (3): FUN_00706000, FUN_00866b98, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateMachineGetArgDataByInd(const smhnd, argind: Integer): Pointer */

undefined * __stdcall StateMachineGetArgDataByInd(int smhnd,int argind)

{
  undefined4 uVar1;
  int iVar2;
  undefined *puVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706000(uVar1,smhnd);
  if ((iVar2 == 0) || (*(int *)(iVar2 + 0x1c) == 0)) {
    puVar3 = (undefined *)0x0;
  }
  else {
    puVar3 = (undefined *)FUN_00866b98(*(undefined4 *)(iVar2 + 0x1c),argind);
  }
  return puVar3;
}


// ====================================================================== //
// addr:      006c4e70
// name:      StateMachineGetArgIndByKey
// signature: DWS-native: function StateMachineGetArgIndByKey(const smhnd: Integer; const key: String; const size: Integer): Integer
// body_size: 49
// callers (0): (none)
// callees (3): FUN_00706000, FUN_00866d60, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateMachineGetArgIndByKey(const smhnd: Integer; const key: String; const
   size: Integer): Integer */

int __stdcall StateMachineGetArgIndByKey(int smhnd,char *key,int size)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706000(uVar1,smhnd);
  if ((iVar2 == 0) || (*(int *)(iVar2 + 0x1c) == 0)) {
    iVar2 = -1;
  }
  else {
    iVar2 = FUN_00866d60(*(undefined4 *)(iVar2 + 0x1c),key,size);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006c4ef8
// name:      StateMachineGetArgInfoByInd
// signature: DWS-native: procedure StateMachineGetArgInfoByInd(const smhnd, argind: Integer; var key: String; var size: Integer; var typ: String; var enbl: Boolean)
// body_size: 147
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_00706000, FUN_00866d3c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure StateMachineGetArgInfoByInd(const smhnd, argind: Integer; var key: String;
   var size: Integer; var typ: String; var enbl: Boolean) */

void __stdcall
StateMachineGetArgInfoByInd(int smhnd,int argind,char **key,int *size,char **typ,bool *enbl)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706000(uVar1,smhnd);
  if ((iVar2 == 0) || (*(int *)(iVar2 + 0x1c) == 0)) {
    FUN_00405400(key);
    *size = 0;
    FUN_00405400(typ);
    *enbl = false;
  }
  else {
    iVar2 = FUN_00866d3c(*(undefined4 *)(iVar2 + 0x1c),argind);
    if (iVar2 == 0) {
      FUN_00405400(key);
      *size = 0;
      FUN_00405400(typ);
      *enbl = false;
    }
    else {
      FUN_00405454(key,*(undefined4 *)(iVar2 + 4));
      *size = *(int *)(iVar2 + 8);
      FUN_00405454(typ,*(undefined4 *)(iVar2 + 0x10));
      *enbl = *(bool *)(iVar2 + 0xc);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006c4ea4
// name:      StateMachineGetArgKeyByInd
// signature: DWS-native: function StateMachineGetArgKeyByInd(const smhnd, argind: Integer): String
// body_size: 82
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_00706000, FUN_00866d3c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateMachineGetArgKeyByInd(const smhnd, argind: Integer): String */

char * __stdcall StateMachineGetArgKeyByInd(int smhnd,int argind)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_0000000c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706000(uVar1,argind);
  if ((iVar2 == 0) || (*(int *)(iVar2 + 0x1c) == 0)) {
    pcVar3 = (char *)FUN_00405400(smhnd);
  }
  else {
    iVar2 = FUN_00866d3c(*(undefined4 *)(iVar2 + 0x1c),in_stack_0000000c);
    if (iVar2 == 0) {
      pcVar3 = (char *)FUN_00405400(smhnd);
    }
    else {
      pcVar3 = (char *)FUN_00405454(smhnd,*(undefined4 *)(iVar2 + 4));
    }
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006c4e44
// name:      StateMachineGetArgsCount
// signature: DWS-native: function StateMachineGetArgsCount(const smhnd: Integer): Integer
// body_size: 42
// callers (0): (none)
// callees (3): FUN_00706000, FUN_00866cf0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateMachineGetArgsCount(const smhnd: Integer): Integer */

int __stdcall StateMachineGetArgsCount(int smhnd)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706000(uVar1,smhnd);
  if ((iVar2 == 0) || (*(int *)(iVar2 + 0x1c) == 0)) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_00866cf0(*(undefined4 *)(iVar2 + 0x1c));
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006c3e74
// name:      StateMachineGetBoolValueByIndex
// signature: DWS-native: function StateMachineGetBoolValueByIndex(const handle: Integer; const index: Integer): Boolean
// body_size: 36
// callers (0): (none)
// callees (3): FUN_00706000, FUN_008643a8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateMachineGetBoolValueByIndex(const handle: Integer; const index:
   Integer): Boolean */

bool __stdcall StateMachineGetBoolValueByIndex(int handle,int index)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706000(uVar2,handle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_008643a8(iVar3,index);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006c3d34
// name:      StateMachineGetBoolValueByName
// signature: DWS-native: function StateMachineGetBoolValueByName(const handle: Integer; const name: String): Boolean
// body_size: 36
// callers (0): (none)
// callees (3): FUN_00706000, FUN_0086414c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateMachineGetBoolValueByName(const handle: Integer; const name: String):
   Boolean */

bool __stdcall StateMachineGetBoolValueByName(int handle,char *name)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706000(uVar2,handle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_0086414c(iVar3,name);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006c3fa0
// name:      StateMachineGetFileScript
// signature: DWS-native: function StateMachineGetFileScript(const handle: Integer): String
// body_size: 52
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00706000, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateMachineGetFileScript(const handle: Integer): String */

char * __stdcall StateMachineGetFileScript(int handle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706000(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(handle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(handle,*(undefined4 *)(iVar2 + 0x20));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006c3dd8
// name:      StateMachineGetFloatValueByIndex
// signature: DWS-native: function StateMachineGetFloatValueByIndex(const handle: Integer; const index: Integer): Float
// body_size: 48
// callers (0): (none)
// callees (3): FUN_00706000, FUN_00864238, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateMachineGetFloatValueByIndex(const handle: Integer; const index:
   Integer): Float */

float __stdcall StateMachineGetFloatValueByIndex(int handle,int index)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706000(uVar1,handle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = (float)FUN_00864238(iVar2,index);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      006c3c98
// name:      StateMachineGetFloatValueByName
// signature: DWS-native: function StateMachineGetFloatValueByName(const handle: Integer; const name: String): Float
// body_size: 48
// callers (0): (none)
// callees (3): FUN_00706000, FUN_00863fdc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateMachineGetFloatValueByName(const handle: Integer; const name: String):
   Float */

float __stdcall StateMachineGetFloatValueByName(int handle,char *name)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706000(uVar1,handle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = (float)FUN_00863fdc(iVar2,name);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      006c4b00
// name:      StateMachineGetGUISMHandle
// signature: DWS-native: function StateMachineGetGUISMHandle: Integer
// body_size: 20
// callers (0): (none)
// callees (2): FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateMachineGetGUISMHandle: Integer */

int __stdcall StateMachineGetGUISMHandle(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  return *(int *)(iVar1 + 0x2c0);
}


// ====================================================================== //
// addr:      006c4b14
// name:      StateMachineGetGrpSMHandle
// signature: DWS-native: function StateMachineGetGrpSMHandle(const racename: String): Integer
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00572df0, FUN_00710068, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateMachineGetGrpSMHandle(const racename: String): Integer */

int __stdcall StateMachineGetGrpSMHandle(char *racename)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710068(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_00572df0(uVar2,racename);
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = *(int *)(iVar1 + 0x24);
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006c4bb4
// name:      StateMachineGetGrpSMHandleByRaceInd
// signature: DWS-native: function StateMachineGetGrpSMHandleByRaceInd(const raceind: Integer): Integer
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00572ddc, FUN_00710068, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateMachineGetGrpSMHandleByRaceInd(const raceind: Integer): Integer */

int __stdcall StateMachineGetGrpSMHandleByRaceInd(int raceind)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710068(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_00572ddc(uVar2,raceind);
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = *(int *)(iVar1 + 0x24);
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006c3ee0
// name:      StateMachineGetIndexByName
// signature: DWS-native: function StateMachineGetIndexByName(const handle: Integer; const name: String): Integer
// body_size: 41
// callers (0): (none)
// callees (3): FUN_00706000, FUN_00865338, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateMachineGetIndexByName(const handle: Integer; const name: String):
   Integer */

int __stdcall StateMachineGetIndexByName(int handle,char *name)

{
  undefined4 uVar1;
  int iVar2;
  int unaff_EBX;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706000(uVar1,handle);
  if (iVar2 != 0) {
    unaff_EBX = FUN_00865338(*(undefined4 *)(iVar2 + 0x18),name);
  }
  return unaff_EBX;
}


// ====================================================================== //
// addr:      006c3e2c
// name:      StateMachineGetIntValueByIndex
// signature: DWS-native: function StateMachineGetIntValueByIndex(const handle: Integer; const index: Integer): Integer
// body_size: 36
// callers (0): (none)
// callees (3): FUN_00706000, FUN_008642f8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateMachineGetIntValueByIndex(const handle: Integer; const index: Integer):
   Integer */

int __stdcall StateMachineGetIntValueByIndex(int handle,int index)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706000(uVar1,handle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_008642f8(iVar2,index);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006c3cec
// name:      StateMachineGetIntValueByName
// signature: DWS-native: function StateMachineGetIntValueByName(const handle: Integer; const name: String): Integer
// body_size: 36
// callers (0): (none)
// callees (3): FUN_00706000, FUN_0086409c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateMachineGetIntValueByName(const handle: Integer; const name: String):
   Integer */

int __stdcall StateMachineGetIntValueByName(int handle,char *name)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706000(uVar1,handle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_0086409c(iVar2,name);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006c4af0
// name:      StateMachineGetMapSMHandle
// signature: DWS-native: function StateMachineGetMapSMHandle: Integer
// body_size: 15
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateMachineGetMapSMHandle: Integer */

int __stdcall StateMachineGetMapSMHandle(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x58);
}


// ====================================================================== //
// addr:      006c3f0c
// name:      StateMachineGetNameByIndex
// signature: DWS-native: function StateMachineGetNameByIndex(const handle: Integer; const index: Integer): String
// body_size: 41
// callers (0): (none)
// callees (3): FUN_00706000, FUN_00864484, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateMachineGetNameByIndex(const handle: Integer; const index: Integer):
   String */

char * __stdcall StateMachineGetNameByIndex(int handle,int index)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_0000000c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706000(uVar1,index);
  pcVar3 = (char *)0x0;
  if (iVar2 != 0) {
    pcVar3 = (char *)FUN_00864484(iVar2,in_stack_0000000c,handle);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006c4b64
// name:      StateMachineGetObjSMHandle
// signature: DWS-native: function StateMachineGetObjSMHandle(const racename, basename: String): Integer
// body_size: 80
// callers (0): (none)
// callees (4): FUN_00572e40, FUN_00573ad8, FUN_00710068, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateMachineGetObjSMHandle(const racename, basename: String): Integer */

int __stdcall StateMachineGetObjSMHandle(char *racename,char *basename)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710068(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_00572e40(uVar2,racename,basename);
  if (((iVar1 != 0) && (iVar3 = FUN_00573ad8(iVar1), iVar3 != 0)) &&
     (iVar3 = FUN_00573ad8(iVar1), *(int *)(iVar3 + 0x28) != 0)) {
    iVar1 = FUN_00573ad8(iVar1);
    return *(int *)(*(int *)(iVar1 + 0x28) + 0x10);
  }
  return 0;
}


// ====================================================================== //
// addr:      006c4c04
// name:      StateMachineGetObjSMHandleByRaceInd
// signature: DWS-native: function StateMachineGetObjSMHandleByRaceInd(const raceind: Integer; const basename: String): Integer
// body_size: 93
// callers (0): (none)
// callees (5): FUN_00572b04, FUN_00572ddc, FUN_00573ad8, FUN_00710068, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateMachineGetObjSMHandleByRaceInd(const raceind: Integer; const basename:
   String): Integer */

int __stdcall StateMachineGetObjSMHandleByRaceInd(int raceind,char *basename)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710068(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_00572ddc(uVar2,raceind);
  if ((((iVar1 != 0) && (iVar1 = FUN_00572b04(iVar1,basename), iVar1 != 0)) &&
      (iVar3 = FUN_00573ad8(iVar1), iVar3 != 0)) &&
     (iVar3 = FUN_00573ad8(iVar1), *(int *)(iVar3 + 0x28) != 0)) {
    iVar1 = FUN_00573ad8(iVar1);
    return *(int *)(*(int *)(iVar1 + 0x28) + 0x10);
  }
  return 0;
}


// ====================================================================== //
// addr:      006c4c64
// name:      StateMachineGetOwnerHndByHandle
// signature: DWS-native: function StateMachineGetOwnerHndByHandle(const smhnd: Integer): Integer
// body_size: 31
// callers (0): (none)
// callees (2): FUN_00706000, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateMachineGetOwnerHndByHandle(const smhnd: Integer): Integer */

int __stdcall StateMachineGetOwnerHndByHandle(int smhnd)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706000(uVar1,smhnd);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 4);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006c4b3c
// name:      StateMachineGetPlrSMHandle
// signature: DWS-native: function StateMachineGetPlrSMHandle(const racename: String): Integer
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00572df0, FUN_00710068, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateMachineGetPlrSMHandle(const racename: String): Integer */

int __stdcall StateMachineGetPlrSMHandle(char *racename)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710068(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_00572df0(uVar2,racename);
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = *(int *)(iVar1 + 0x20);
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006c4bdc
// name:      StateMachineGetPlrSMHandleByRaceInd
// signature: DWS-native: function StateMachineGetPlrSMHandleByRaceInd(const raceind: Integer): Integer
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00572ddc, FUN_00710068, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateMachineGetPlrSMHandleByRaceInd(const raceind: Integer): Integer */

int __stdcall StateMachineGetPlrSMHandleByRaceInd(int raceind)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710068(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_00572ddc(uVar2,raceind);
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = *(int *)(iVar1 + 0x20);
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006c4ce4
// name:      StateMachineGetStateHndByInd
// signature: DWS-native: function StateMachineGetStateHndByInd(const smhnd, stateind: Integer): Integer
// body_size: 42
// callers (0): (none)
// callees (3): FUN_00706000, FUN_00863aa0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateMachineGetStateHndByInd(const smhnd, stateind: Integer): Integer */

int __stdcall StateMachineGetStateHndByInd(int smhnd,int stateind)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706000(uVar1,smhnd);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_00863aa0(iVar2,stateind);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006c4d10
// name:      StateMachineGetStateHndByName
// signature: DWS-native: function StateMachineGetStateHndByName(const smhnd: Integer; const statename: String): Integer
// body_size: 42
// callers (0): (none)
// callees (3): FUN_00706000, FUN_00863d4c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateMachineGetStateHndByName(const smhnd: Integer; const statename:
   String): Integer */

int __stdcall StateMachineGetStateHndByName(int smhnd,char *statename)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706000(uVar1,smhnd);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_00863d4c(iVar2,statename);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006c4cbc
// name:      StateMachineGetStateIndByName
// signature: DWS-native: function StateMachineGetStateIndByName(const smhnd: Integer; const statename: String): Integer
// body_size: 37
// callers (0): (none)
// callees (3): FUN_00706000, FUN_00863c3c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateMachineGetStateIndByName(const smhnd: Integer; const statename:
   String): Integer */

int __stdcall StateMachineGetStateIndByName(int smhnd,char *statename)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706000(uVar1,smhnd);
  if (iVar2 == 0) {
    iVar2 = -1;
  }
  else {
    iVar2 = FUN_00863c3c(iVar2,statename);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006c4c84
// name:      StateMachineGetStateNameByInd
// signature: DWS-native: function StateMachineGetStateNameByInd(const smhnd, stateind: Integer): String
// body_size: 54
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00706000, FUN_00863e74, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateMachineGetStateNameByInd(const smhnd, stateind: Integer): String */

char * __stdcall StateMachineGetStateNameByInd(int smhnd,int stateind)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_0000000c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706000(uVar1,stateind);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(smhnd);
  }
  else {
    pcVar3 = (char *)FUN_00863e74(iVar2,in_stack_0000000c,smhnd);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006c3d7c
// name:      StateMachineGetValueByIndex
// signature: DWS-native: function StateMachineGetValueByIndex(const handle: Integer; const index: Integer): String
// body_size: 54
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00706000, FUN_00864210, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateMachineGetValueByIndex(const handle: Integer; const index: Integer):
   String */

char * __stdcall StateMachineGetValueByIndex(int handle,int index)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_0000000c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706000(uVar1,index);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(handle);
  }
  else {
    pcVar3 = (char *)FUN_00864210(iVar2,in_stack_0000000c,handle);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006c3c3c
// name:      StateMachineGetValueByName
// signature: DWS-native: function StateMachineGetValueByName(const handle: Integer; const name: String): String
// body_size: 54
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00706000, FUN_00863fb4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateMachineGetValueByName(const handle: Integer; const name: String):
   String */

char * __stdcall StateMachineGetValueByName(int handle,char *name)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_0000000c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706000(uVar1,name);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(handle);
  }
  else {
    pcVar3 = (char *)FUN_00863fb4(iVar2,in_stack_0000000c,handle);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006c3f7c
// name:      StateMachineGetVarsCount
// signature: DWS-native: function StateMachineGetVarsCount(const handle: Integer): Integer
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00706000, FUN_008644ac, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateMachineGetVarsCount(const handle: Integer): Integer */

int __stdcall StateMachineGetVarsCount(int handle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706000(uVar1,handle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_008644ac();
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006c4040
// name:      StateMachineGlobalCodeSize
// signature: DWS-native: function StateMachineGlobalCodeSize(): Integer
// body_size: 14
// callers (0): (none)
// callees (2): FUN_0071828c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateMachineGlobalCodeSize(): Integer */

int __stdcall StateMachineGlobalCodeSize(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0071828c(*(undefined4 *)(iVar1 + 0x4c));
  return iVar1;
}


// ====================================================================== //
// addr:      006c4030
// name:      StateMachineGlobalInstrSize
// signature: DWS-native: function StateMachineGlobalInstrSize(): Integer
// body_size: 14
// callers (0): (none)
// callees (2): FUN_0071827c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateMachineGlobalInstrSize(): Integer */

int __stdcall StateMachineGlobalInstrSize(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0071827c(*(undefined4 *)(iVar1 + 0x4c));
  return iVar1;
}


// ====================================================================== //
// addr:      006c4318
// name:      StateMachineGlobalVariablesLoadFromParser
// signature: DWS-native: procedure StateMachineGlobalVariablesLoadFromParser(const handle: Integer; const justkey: String; const excludeprivate, findkey: Boolean)
// body_size: 51
// callers (0): (none)
// callees (3): FUN_0070643c, FUN_0070a708, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure StateMachineGlobalVariablesLoadFromParser(const handle: Integer; const
   justkey: String; const excludeprivate, findkey: Boolean) */

void __stdcall
StateMachineGlobalVariablesLoadFromParser(int handle,char *justkey,bool excludeprivate,bool findkey)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  uint uVar4;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(uVar1,handle);
  if (iVar2 != 0) {
    uVar3 = (uint)excludeprivate;
    uVar4 = (uint)findkey;
    uVar1 = GetDMScriptRoot();
    FUN_0070a708(uVar1,iVar2,justkey,uVar4,uVar3);
  }
  return;
}


// ====================================================================== //
// addr:      006c434c
// name:      StateMachineGlobalVariablesLoadFromStack
// signature: DWS-native: procedure StateMachineGlobalVariablesLoadFromStack(const statemachinehandle: Integer; const keyclass, keyvar: String)
// body_size: 48
// callers (0): (none)
// callees (3): FUN_00706000, FUN_0070a7f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure StateMachineGlobalVariablesLoadFromStack(const statemachinehandle: Integer;
   const keyclass, keyvar: String) */

void __stdcall
StateMachineGlobalVariablesLoadFromStack(int statemachinehandle,char *keyclass,char *keyvar)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706000(uVar1,statemachinehandle);
  if (iVar2 != 0) {
    uVar1 = GetDMScriptRoot();
    FUN_0070a7f0(uVar1,*(undefined4 *)(iVar2 + 0x18),keyclass,keyvar);
  }
  return;
}


// ====================================================================== //
// addr:      006c42e0
// name:      StateMachineGlobalVariablesSaveToParser
// signature: DWS-native: procedure StateMachineGlobalVariablesSaveToParser(const handle: Integer; const justkey: String; const excludeprivate, addchild: Boolean)
// body_size: 53
// callers (0): (none)
// callees (3): FUN_0070643c, FUN_0070a50c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure StateMachineGlobalVariablesSaveToParser(const handle: Integer; const
   justkey: String; const excludeprivate, addchild: Boolean) */

void __stdcall
StateMachineGlobalVariablesSaveToParser(int handle,char *justkey,bool excludeprivate,bool addchild)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  uint uVar4;
  undefined4 uVar5;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(uVar1,handle);
  if (iVar2 != 0) {
    uVar5 = 1;
    uVar3 = (uint)excludeprivate;
    uVar4 = (uint)addchild;
    uVar1 = GetDMScriptRoot();
    FUN_0070a50c(uVar1,iVar2,justkey,uVar4,uVar3,uVar5);
  }
  return;
}


// ====================================================================== //
// addr:      006c437c
// name:      StateMachineGlobalVariablesSaveToStack
// signature: DWS-native: procedure StateMachineGlobalVariablesSaveToStack(const statemachinehandle: Integer; const keyclass, keyvar: String)
// body_size: 48
// callers (0): (none)
// callees (3): FUN_00706000, FUN_0070a970, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure StateMachineGlobalVariablesSaveToStack(const statemachinehandle: Integer;
   const keyclass, keyvar: String) */

void __stdcall
StateMachineGlobalVariablesSaveToStack(int statemachinehandle,char *keyclass,char *keyvar)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706000(uVar1,statemachinehandle);
  if (iVar2 != 0) {
    uVar1 = GetDMScriptRoot();
    FUN_0070a970(uVar1,*(undefined4 *)(iVar2 + 0x18),keyclass,keyvar);
  }
  return;
}


// ====================================================================== //
// addr:      006c3ff8
// name:      StateMachineLibraryCodeMD5Checksum
// signature: DWS-native: function StateMachineLibraryCodeMD5Checksum(): string
// body_size: 23
// callers (0): (none)
// callees (2): FUN_00718138, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateMachineLibraryCodeMD5Checksum(): string */

char * __stdcall StateMachineLibraryCodeMD5Checksum(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00718138(*(undefined4 *)(iVar1 + 0x4c),in_stack_00000004);
  return pcVar2;
}


// ====================================================================== //
// addr:      006c4020
// name:      StateMachineLibraryCodeSize
// signature: DWS-native: function StateMachineLibraryCodeSize(): Integer
// body_size: 14
// callers (0): (none)
// callees (2): FUN_00718234, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateMachineLibraryCodeSize(): Integer */

int __stdcall StateMachineLibraryCodeSize(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00718234(*(undefined4 *)(iVar1 + 0x4c));
  return iVar1;
}


// ====================================================================== //
// addr:      006c4050
// name:      StateMachineLibraryCompile
// signature: DWS-native: procedure StateMachineLibraryCompile()
// body_size: 147
// callers (0): (none)
// callees (6): FUN_0056a8a0, FUN_0056a934, FUN_00863a64, FUN_00863aa0, FUN_00863b54, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure StateMachineLibraryCompile() */

void __stdcall StateMachineLibraryCompile(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int *piVar6;
  int iVar7;
  undefined4 local_14;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0056a934(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x4c));
  if (-1 < iVar1 + -1) {
    local_14 = 0;
    do {
      iVar2 = GetDMScriptRoot();
      iVar2 = FUN_0056a8a0(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x4c),local_14);
      iVar3 = GetDMScriptRoot();
      if (iVar2 == *(int *)(iVar3 + 0x50)) {
        iVar3 = FUN_00863b54(iVar2);
        if (-1 < iVar3 + -1) {
          iVar7 = 0;
          do {
            iVar4 = FUN_00863aa0(iVar2,iVar7);
            iVar5 = GetDMScriptRoot();
            if (iVar4 != *(int *)(*(int *)(iVar5 + 0x50) + 8)) {
              piVar6 = (int *)FUN_00863aa0(iVar2,iVar7);
              (**(code **)(*piVar6 + 0x20))();
            }
            iVar7 = iVar7 + 1;
            iVar3 = iVar3 + -1;
          } while (iVar3 != 0);
        }
      }
      else {
        FUN_00863a64(iVar2);
      }
      local_14 = local_14 + 1;
      iVar1 = iVar1 + -1;
    } while (iVar1 != 0);
  }
  return;
}


// ====================================================================== //
// addr:      006c40e4
// name:      StateMachineLibraryFlush
// signature: DWS-native: procedure StateMachineLibraryFlush()
// body_size: 147
// callers (0): (none)
// callees (6): FUN_0056a8a0, FUN_0056a934, FUN_008639fc, FUN_00863aa0, FUN_00863b54, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure StateMachineLibraryFlush() */

void __stdcall StateMachineLibraryFlush(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int *piVar6;
  int iVar7;
  undefined4 local_14;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0056a934(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x4c));
  if (-1 < iVar1 + -1) {
    local_14 = 0;
    do {
      iVar2 = GetDMScriptRoot();
      iVar2 = FUN_0056a8a0(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x4c),local_14);
      iVar3 = GetDMScriptRoot();
      if (iVar2 == *(int *)(iVar3 + 0x50)) {
        iVar3 = FUN_00863b54(iVar2);
        if (-1 < iVar3 + -1) {
          iVar7 = 0;
          do {
            iVar4 = FUN_00863aa0(iVar2,iVar7);
            iVar5 = GetDMScriptRoot();
            if (iVar4 != *(int *)(*(int *)(iVar5 + 0x50) + 8)) {
              piVar6 = (int *)FUN_00863aa0(iVar2,iVar7);
              (**(code **)(*piVar6 + 0x1c))();
            }
            iVar7 = iVar7 + 1;
            iVar3 = iVar3 + -1;
          } while (iVar3 != 0);
        }
      }
      else {
        FUN_008639fc(iVar2);
      }
      local_14 = local_14 + 1;
      iVar1 = iVar1 + -1;
    } while (iVar1 != 0);
  }
  return;
}


// ====================================================================== //
// addr:      006c3b1c
// name:      StateMachineLibraryGet
// signature: DWS-native: function StateMachineLibraryGet(const filename: String): Integer
// body_size: 26
// callers (0): (none)
// callees (2): FUN_0056a880, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateMachineLibraryGet(const filename: String): Integer */

int __stdcall StateMachineLibraryGet(char *filename)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0056a880(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x4c),filename);
  return iVar1;
}


// ====================================================================== //
// addr:      006c3b38
// name:      StateMachineLibraryGetOrAdd
// signature: DWS-native: function StateMachineLibraryGetOrAdd(const filename: String): Integer
// body_size: 26
// callers (0): (none)
// callees (2): FUN_0056a838, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateMachineLibraryGetOrAdd(const filename: String): Integer */

int __stdcall StateMachineLibraryGetOrAdd(char *filename)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0056a838(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x4c),filename);
  return iVar1;
}


// ====================================================================== //
// addr:      006c3b54
// name:      StateMachineLibraryGetOrAddExt
// signature: DWS-native: function StateMachineLibraryGetOrAddExt(const filename: String; const compile: Boolean; const compilestate: String): Integer
// body_size: 82
// callers (0): (none)
// callees (4): FUN_0056a838, FUN_00863a64, FUN_00863d4c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateMachineLibraryGetOrAddExt(const filename: String; const compile:
   Boolean; const compilestate: String): Integer */

int __stdcall StateMachineLibraryGetOrAddExt(char *filename,bool compile,char *compilestate)

{
  int iVar1;
  int *piVar2;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0056a838(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x4c),filename);
  if (iVar1 != 0 && compile) {
    if (compilestate == (char *)0x0) {
      FUN_00863a64(iVar1);
    }
    else {
      piVar2 = (int *)FUN_00863d4c(iVar1,compilestate);
      if ((piVar2 != (int *)0x0) && (*(char *)((int)piVar2 + 0x11) == '\0')) {
        (**(code **)(*piVar2 + 0x20))();
      }
    }
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006c3fe0
// name:      StateMachineLibraryInstrMD5Checksum
// signature: DWS-native: function StateMachineLibraryInstrMD5Checksum(): string
// body_size: 23
// callers (0): (none)
// callees (2): FUN_00718068, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateMachineLibraryInstrMD5Checksum(): string */

char * __stdcall StateMachineLibraryInstrMD5Checksum(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00718068(*(undefined4 *)(iVar1 + 0x4c),in_stack_00000004);
  return pcVar2;
}


// ====================================================================== //
// addr:      006c4010
// name:      StateMachineLibraryInstrSize
// signature: DWS-native: function StateMachineLibraryInstrSize(): Integer
// body_size: 14
// callers (0): (none)
// callees (2): FUN_007181f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateMachineLibraryInstrSize(): Integer */

int __stdcall StateMachineLibraryInstrSize(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007181f0(*(undefined4 *)(iVar1 + 0x4c));
  return iVar1;
}


// ====================================================================== //
// addr:      006c3ad0
// name:      StateMachineLoadFromFile
// signature: DWS-native: procedure StateMachineLoadFromFile(const handle: Integer; const filename: String)
// body_size: 34
// callers (0): (none)
// callees (1): FUN_00862854
// ====================================================================== //


/* DWS-native: procedure StateMachineLoadFromFile(const handle: Integer; const filename: String) */

void __stdcall StateMachineLoadFromFile(int handle,char *filename)

{
  undefined4 uVar1;
  
  if (handle != 0) {
    uVar1 = *(undefined4 *)(handle + 0x10);
    FUN_00862854(handle,filename);
    *(undefined4 *)(handle + 0x10) = uVar1;
  }
  return;
}


// ====================================================================== //
// addr:      006c4178
// name:      StateMachineLoadGlobal
// signature: DWS-native: procedure StateMachineLoadGlobal()
// body_size: 178
// callers (0): (none)
// callees (7): FUN_0056a8a0, FUN_0056a934, FUN_00707ddc, FUN_008639fc, FUN_00863aa0, FUN_00863b54, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure StateMachineLoadGlobal() */

void __stdcall StateMachineLoadGlobal(void)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int *piVar7;
  undefined4 uVar8;
  int iVar9;
  int local_14;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0056a934(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x4c));
  if (-1 < iVar2 + -1) {
    local_14 = 0;
    do {
      iVar3 = GetDMScriptRoot();
      iVar3 = FUN_0056a8a0(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x4c),local_14);
      iVar4 = GetDMScriptRoot();
      if (iVar3 == *(int *)(iVar4 + 0x50)) {
        iVar4 = FUN_00863b54(iVar3);
        if (-1 < iVar4 + -1) {
          iVar9 = 0;
          do {
            iVar5 = FUN_00863aa0(iVar3,iVar9);
            iVar6 = GetDMScriptRoot();
            if (iVar5 != *(int *)(*(int *)(iVar6 + 0x50) + 8)) {
              piVar7 = (int *)FUN_00863aa0(iVar3,iVar9);
              (**(code **)(*piVar7 + 0x1c))();
            }
            iVar9 = iVar9 + 1;
            iVar4 = iVar4 + -1;
          } while (iVar4 != 0);
        }
      }
      else {
        FUN_008639fc(iVar3);
      }
      local_14 = local_14 + 1;
      iVar2 = iVar2 + -1;
    } while (iVar2 != 0);
  }
  iVar2 = GetDMScriptRoot();
  uVar1 = *(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x148);
  uVar8 = GetDMScriptRoot();
  FUN_00707ddc(uVar8,uVar1,1);
  return;
}


// ====================================================================== //
// addr:      006c4660
// name:      StateMachineRegisterUnitsToLog
// signature: DWS-native: procedure StateMachineRegisterUnitsToLog(funcs, consts, vars, types: Boolean)
// body_size: 462
// callers (0): (none)
// callees (16): FUN_00404574, FUN_00405424, FUN_00405780, FUN_00519424, FUN_0051944c, FUN_0051fcfc, FUN_0052008c, FUN_005200b4, ... +8 more
// ====================================================================== //


/* DWS-native: procedure StateMachineRegisterUnitsToLog(funcs, consts, vars, types: Boolean) */

void __stdcall StateMachineRegisterUnitsToLog(bool funcs,bool consts,bool vars,bool types)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  int *piVar5;
  int iVar6;
  undefined4 unaff_ESI;
  int iVar7;
  undefined4 *in_FS_OFFSET;
  undefined4 local_48;
  undefined1 local_44 [4];
  undefined1 local_40 [4];
  undefined4 local_3c;
  undefined4 local_38;
  char *local_34;
  undefined4 local_30;
  char *local_2c;
  undefined4 local_28;
  undefined1 *local_24;
  undefined1 *local_20;
  int local_10;
  int local_8;
  
  local_20 = &stack0xfffffffc;
  iVar6 = 8;
  do {
    iVar6 = iVar6 + -1;
  } while (iVar6 != 0);
  local_24 = &LAB_006c482e;
  local_28 = *in_FS_OFFSET;
  *in_FS_OFFSET = &local_28;
  local_2c = (char *)0x1;
  local_30 = 0x6c4691;
  iVar6 = FUN_0051fcfc(&PTR_FUN_0051eb58,1,0);
  local_2c = (char *)0x6c4699;
  uVar2 = GetDMScriptRoot();
  local_2c = (char *)0x6c46a3;
  FUN_0089dd90(iVar6,uVar2);
  local_10 = *(int *)(iVar6 + 0xc);
  if (-1 < local_10 + -1) {
    local_8 = 0;
    do {
      local_2c = (char *)0x6c46c8;
      iVar3 = FUN_0089df30(iVar6,local_8);
      local_2c = "---- ";
      local_30 = *(undefined4 *)(iVar3 + 4);
      local_34 = " ----";
      local_38 = 0x6c46e4;
      FUN_00405780(&stack0xffffffe8,3);
      local_2c = (char *)0x6c46ef;
      FUN_008ce9bc(unaff_ESI,&stack0xffffffec);
      if (funcs) {
        local_2c = (char *)0x6c4702;
        FUN_008ce9bc("---- Function ----",&stack0xffffffe4);
        local_2c = (char *)0x6c4709;
        iVar4 = FUN_005200b4(iVar3);
        if (-1 < iVar4 + -1) {
          iVar7 = 0;
          do {
            local_2c = (char *)0x6c471c;
            piVar5 = (int *)FUN_0052008c(iVar3,iVar7);
            local_2c = (char *)0x6c4724;
            (**(code **)(*piVar5 + 0x1c))(piVar5,&local_24);
            local_2c = (char *)0x6c472f;
            FUN_008ce9bc(local_24,&local_20);
            iVar7 = iVar7 + 1;
            iVar4 = iVar4 + -1;
          } while (iVar4 != 0);
        }
      }
      if (consts) {
        local_2c = (char *)0x6c4746;
        FUN_008ce9bc("---- Constants ----",&local_28);
        local_2c = (char *)0x6c474d;
        iVar4 = FUN_005200f0(iVar3);
        if (-1 < iVar4 + -1) {
          iVar7 = 0;
          do {
            local_2c = (char *)0x6c4760;
            piVar5 = (int *)FUN_005200c8(iVar3,iVar7);
            local_2c = (char *)0x6c4768;
            (**(code **)(*piVar5 + 0x1c))(piVar5,&local_30);
            local_2c = (char *)0x6c4773;
            FUN_008ce9bc(local_30,&local_2c);
            iVar7 = iVar7 + 1;
            iVar4 = iVar4 + -1;
          } while (iVar4 != 0);
        }
      }
      if (vars) {
        local_2c = (char *)0x6c478a;
        FUN_008ce9bc("---- Variables ----",&local_34);
        local_2c = (char *)0x6c4791;
        iVar4 = FUN_0051944c(iVar3);
        if (-1 < iVar4 + -1) {
          iVar7 = 0;
          do {
            local_2c = (char *)0x6c47a4;
            piVar5 = (int *)FUN_00519424(iVar3,iVar7);
            local_2c = (char *)0x6c47ac;
            (**(code **)(*piVar5 + 0x1c))(piVar5,&local_3c);
            local_2c = (char *)0x6c47b7;
            FUN_008ce9bc(local_3c,&local_38);
            iVar7 = iVar7 + 1;
            iVar4 = iVar4 + -1;
          } while (iVar4 != 0);
        }
      }
      if (types) {
        local_2c = (char *)0x6c47ce;
        FUN_008ce9bc("---- Types ----",local_40);
        local_2c = (char *)0x6c47d5;
        iVar4 = FUN_0052012c(iVar3);
        if (-1 < iVar4 + -1) {
          iVar7 = 0;
          do {
            local_2c = (char *)0x6c47e8;
            piVar5 = (int *)FUN_00520104(iVar3,iVar7);
            local_2c = (char *)0x6c47f0;
            (**(code **)(*piVar5 + 0x1c))(piVar5,&local_48);
            local_2c = (char *)0x6c47fb;
            FUN_008ce9bc(local_48,local_44);
            iVar7 = iVar7 + 1;
            iVar4 = iVar4 + -1;
          } while (iVar4 != 0);
        }
      }
      local_8 = local_8 + 1;
      local_10 = local_10 + -1;
    } while (local_10 != 0);
  }
  local_2c = (char *)0x6c4813;
  FUN_00404574(iVar6);
  puVar1 = local_20;
  *in_FS_OFFSET = local_28;
  local_20 = &LAB_006c4835;
  local_24 = (undefined1 *)0x6c482d;
  FUN_00405424(&local_48,0xe,puVar1);
  return;
}


// ====================================================================== //
// addr:      006c48fc
// name:      StateMachineReloadGUI
// signature: DWS-native: procedure StateMachineReloadGUI
// body_size: 255
// callers (0): (none)
// callees (9): FUN_00404574, FUN_00405424, FUN_00710248, FUN_0076b7cc, FUN_00862740, FUN_00862854, FUN_00863aa0, FUN_00863b54, ... +1 more
// ====================================================================== //


/* DWS-native: procedure StateMachineReloadGUI */

void __stdcall StateMachineReloadGUI(void)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 uVar4;
  int iVar5;
  int iVar6;
  int *piVar7;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_24;
  undefined1 *puStack_20;
  undefined1 *puStack_1c;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_1c = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  puStack_20 = &LAB_006c49fb;
  uStack_24 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_24;
  uVar2 = FUN_00862740(&DAT_008624a8,1);
  iVar3 = GetDMScriptRoot();
  uVar4 = FUN_00710248(*(undefined4 *)(iVar3 + 0x4c));
  FUN_0076b7cc(uVar4,&local_8);
  FUN_00862854(uVar2,local_8);
  iVar3 = FUN_00863b54(uVar2);
  iVar5 = GetDMScriptRoot();
  iVar5 = FUN_00710248(*(undefined4 *)(iVar5 + 0x4c));
  iVar5 = FUN_00863b54(*(undefined4 *)(iVar5 + 0x2c0));
  if (iVar3 == iVar5) {
    iVar3 = FUN_00863b54(uVar2);
    if (-1 < iVar3 + -1) {
      iVar5 = 0;
      do {
        uVar4 = FUN_00863aa0(uVar2,iVar5);
        iVar6 = GetDMScriptRoot();
        iVar6 = FUN_00710248(*(undefined4 *)(iVar6 + 0x4c));
        piVar7 = (int *)FUN_00863aa0(*(undefined4 *)(iVar6 + 0x2c0),iVar5);
        (**(code **)(*piVar7 + 4))(piVar7,uVar4);
        iVar5 = iVar5 + 1;
        iVar3 = iVar3 + -1;
      } while (iVar3 != 0);
    }
  }
  else {
    iVar3 = GetDMScriptRoot();
    uVar4 = FUN_00710248(*(undefined4 *)(iVar3 + 0x4c));
    FUN_0076b7cc(uVar4,&local_c);
    uVar4 = local_c;
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_00710248(*(undefined4 *)(iVar3 + 0x4c));
    FUN_00862854(*(undefined4 *)(iVar3 + 0x2c0),uVar4);
  }
  FUN_00404574(uVar2);
  puVar1 = puStack_1c;
  *in_FS_OFFSET = uStack_24;
  puStack_1c = &LAB_006c4a02;
  puStack_20 = (undefined1 *)0x6c49fa;
  FUN_00405424(&local_c,2,puVar1);
  return;
}


// ====================================================================== //
// addr:      006c422c
// name:      StateMachineReloadGlobal
// signature: DWS-native: procedure StateMachineReloadGlobal()
// body_size: 178
// callers (0): (none)
// callees (7): FUN_0056a8a0, FUN_0056a934, FUN_00707ddc, FUN_008639fc, FUN_00863aa0, FUN_00863b54, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure StateMachineReloadGlobal() */

void __stdcall StateMachineReloadGlobal(void)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int *piVar7;
  undefined4 uVar8;
  int iVar9;
  int local_14;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0056a934(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x4c));
  if (-1 < iVar2 + -1) {
    local_14 = 0;
    do {
      iVar3 = GetDMScriptRoot();
      iVar3 = FUN_0056a8a0(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x4c),local_14);
      iVar4 = GetDMScriptRoot();
      if (iVar3 == *(int *)(iVar4 + 0x50)) {
        iVar4 = FUN_00863b54(iVar3);
        if (-1 < iVar4 + -1) {
          iVar9 = 0;
          do {
            iVar5 = FUN_00863aa0(iVar3,iVar9);
            iVar6 = GetDMScriptRoot();
            if (iVar5 != *(int *)(*(int *)(iVar6 + 0x50) + 8)) {
              piVar7 = (int *)FUN_00863aa0(iVar3,iVar9);
              (**(code **)(*piVar7 + 0x1c))();
            }
            iVar9 = iVar9 + 1;
            iVar4 = iVar4 + -1;
          } while (iVar4 != 0);
        }
      }
      else {
        FUN_008639fc(iVar3);
      }
      local_14 = local_14 + 1;
      iVar2 = iVar2 + -1;
    } while (iVar2 != 0);
  }
  iVar2 = GetDMScriptRoot();
  uVar1 = *(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x148);
  uVar8 = GetDMScriptRoot();
  FUN_00707ddc(uVar8,uVar1,1);
  return;
}


// ====================================================================== //
// addr:      006c48e8
// name:      StateMachineReloadLibrary
// signature: DWS-native: procedure StateMachineReloadLibrary
// body_size: 17
// callers (0): (none)
// callees (2): FUN_0056aa68, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure StateMachineReloadLibrary */

void __stdcall StateMachineReloadLibrary(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_0056aa68(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x4c));
  return;
}


// ====================================================================== //
// addr:      006c48cc
// name:      StateMachineReloadScript
// signature: DWS-native: procedure StateMachineReloadScript(const filescript: String)
// body_size: 26
// callers (0): (none)
// callees (2): FUN_0056aa4c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure StateMachineReloadScript(const filescript: String) */

void __stdcall StateMachineReloadScript(char *filescript)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_0056aa4c(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x4c),filescript);
  return;
}


// ====================================================================== //
// addr:      006c4fbc
// name:      StateMachineSetArgDataByInd
// signature: DWS-native: procedure StateMachineSetArgDataByInd(const smhnd, argind: Integer; data: Pointer)
// body_size: 77
// callers (0): (none)
// callees (5): FUN_00403104, FUN_00706000, FUN_00866bb4, FUN_00866d3c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure StateMachineSetArgDataByInd(const smhnd, argind: Integer; data: Pointer) */

void __stdcall StateMachineSetArgDataByInd(int smhnd,int argind,undefined *data)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706000(uVar1,smhnd);
  if ((iVar2 != 0) && (*(int *)(iVar2 + 0x1c) != 0)) {
    iVar3 = FUN_00866d3c(*(undefined4 *)(iVar2 + 0x1c),argind);
    if (iVar3 != 0) {
      uVar1 = FUN_00866bb4(*(undefined4 *)(iVar2 + 0x1c),argind);
      FUN_00403104(data,uVar1,*(undefined4 *)(iVar3 + 8));
    }
  }
  return;
}


// ====================================================================== //
// addr:      006c3e98
// name:      StateMachineSetBoolValueByIndex
// signature: DWS-native: procedure StateMachineSetBoolValueByIndex(const handle: Integer; const index: Integer; value: Boolean)
// body_size: 35
// callers (0): (none)
// callees (3): FUN_00706000, FUN_0086444c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure StateMachineSetBoolValueByIndex(const handle: Integer; const index:
   Integer; value: Boolean) */

void __stdcall StateMachineSetBoolValueByIndex(int handle,int index,bool value)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706000(uVar1,handle);
  if (iVar2 != 0) {
    FUN_0086444c(iVar2,index,value);
  }
  return;
}


// ====================================================================== //
// addr:      006c3d58
// name:      StateMachineSetBoolValueByName
// signature: DWS-native: procedure StateMachineSetBoolValueByName(const handle: Integer; const name: String; value: Boolean)
// body_size: 35
// callers (0): (none)
// callees (3): FUN_00706000, FUN_008641d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure StateMachineSetBoolValueByName(const handle: Integer; const name: String;
   value: Boolean) */

void __stdcall StateMachineSetBoolValueByName(int handle,char *name,bool value)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706000(uVar1,handle);
  if (iVar2 != 0) {
    FUN_008641d8(iVar2,name,value);
  }
  return;
}


// ====================================================================== //
// addr:      006c3e08
// name:      StateMachineSetFloatValueByIndex
// signature: DWS-native: procedure StateMachineSetFloatValueByIndex(const handle: Integer; const index: Integer; value: Float)
// body_size: 35
// callers (0): (none)
// callees (3): FUN_00706000, FUN_0086429c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure StateMachineSetFloatValueByIndex(const handle: Integer; const index:
   Integer; value: Float) */

void __stdcall StateMachineSetFloatValueByIndex(int handle,int index,float value)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 extraout_ECX;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706000(uVar1,handle);
  if (iVar2 != 0) {
    FUN_0086429c(iVar2,index,extraout_ECX,value);
  }
  return;
}


// ====================================================================== //
// addr:      006c3cc8
// name:      StateMachineSetFloatValueByName
// signature: DWS-native: procedure StateMachineSetFloatValueByName(const handle: Integer; const name: String; value: Float)
// body_size: 35
// callers (0): (none)
// callees (3): FUN_00706000, FUN_00864040, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure StateMachineSetFloatValueByName(const handle: Integer; const name: String;
   value: Float) */

void __stdcall StateMachineSetFloatValueByName(int handle,char *name,float value)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 extraout_ECX;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706000(uVar1,handle);
  if (iVar2 != 0) {
    FUN_00864040(iVar2,name,extraout_ECX,value);
  }
  return;
}


// ====================================================================== //
// addr:      006c3e50
// name:      StateMachineSetIntValueByIndex
// signature: DWS-native: procedure StateMachineSetIntValueByIndex(const handle: Integer; const index: Integer; value: Integer)
// body_size: 35
// callers (0): (none)
// callees (3): FUN_00706000, FUN_00864350, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure StateMachineSetIntValueByIndex(const handle: Integer; const index: Integer;
   value: Integer) */

void __stdcall StateMachineSetIntValueByIndex(int handle,int index,int value)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706000(uVar1,handle);
  if (iVar2 != 0) {
    FUN_00864350(iVar2,index,value);
  }
  return;
}


// ====================================================================== //
// addr:      006c3d10
// name:      StateMachineSetIntValueByName
// signature: DWS-native: procedure StateMachineSetIntValueByName(const handle: Integer; const name: String; value: Integer)
// body_size: 35
// callers (0): (none)
// callees (3): FUN_00706000, FUN_008640f4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure StateMachineSetIntValueByName(const handle: Integer; const name: String;
   value: Integer) */

void __stdcall StateMachineSetIntValueByName(int handle,char *name,int value)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706000(uVar1,handle);
  if (iVar2 != 0) {
    FUN_008640f4(iVar2,name,value);
  }
  return;
}


// ====================================================================== //
// addr:      006c3f38
// name:      StateMachineSetNameByIndex
// signature: DWS-native: procedure StateMachineSetNameByIndex(const handle: Integer; const index: Integer; const name: String)
// body_size: 35
// callers (0): (none)
// callees (3): FUN_00706000, FUN_008644a0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure StateMachineSetNameByIndex(const handle: Integer; const index: Integer;
   const name: String) */

void __stdcall StateMachineSetNameByIndex(int handle,int index,char *name)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706000(uVar1,handle);
  if (iVar2 != 0) {
    FUN_008644a0(iVar2,index,name);
  }
  return;
}


// ====================================================================== //
// addr:      006c3db4
// name:      StateMachineSetValueByIndex
// signature: DWS-native: procedure StateMachineSetValueByIndex(const handle: Integer; const index: Integer; const value: String)
// body_size: 35
// callers (0): (none)
// callees (3): FUN_00706000, FUN_0086422c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure StateMachineSetValueByIndex(const handle: Integer; const index: Integer;
   const value: String) */

void __stdcall StateMachineSetValueByIndex(int handle,int index,char *value)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706000(uVar1,handle);
  if (iVar2 != 0) {
    FUN_0086422c(iVar2,index,value);
  }
  return;
}


// ====================================================================== //
// addr:      006c3c74
// name:      StateMachineSetValueByName
// signature: DWS-native: procedure StateMachineSetValueByName(const handle: Integer; const name: String; const value: String)
// body_size: 35
// callers (0): (none)
// callees (3): FUN_00706000, FUN_00863fd0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure StateMachineSetValueByName(const handle: Integer; const name: String; const
   value: String) */

void __stdcall StateMachineSetValueByName(int handle,char *name,char *value)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706000(uVar1,handle);
  if (iVar2 != 0) {
    FUN_00863fd0(iVar2,name,value);
  }
  return;
}


// ====================================================================== //
// addr:      006c3f5c
// name:      StateMachineSetVarsCount
// signature: DWS-native: procedure StateMachineSetVarsCount(const handle: Integer; const count: Integer)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_00706000, FUN_008644b8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure StateMachineSetVarsCount(const handle: Integer; const count: Integer) */

void __stdcall StateMachineSetVarsCount(int handle,int count)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706000(uVar1,handle);
  if (iVar2 != 0) {
    FUN_008644b8(iVar2,count);
  }
  return;
}


// ====================================================================== //
// addr:      006c3a50
// name:      StateMachineStateAdd
// signature: DWS-native: procedure StateMachineStateAdd(const handle: Integer; const state: String)
// body_size: 48
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00863b5c, FUN_00864914
// ====================================================================== //


/* DWS-native: procedure StateMachineStateAdd(const handle: Integer; const state: String) */

void __stdcall StateMachineStateAdd(int handle,char *state)

{
  int iVar1;
  
  iVar1 = FUN_00864914(&PTR_FUN_00862630,1);
  FUN_00405454(iVar1 + 8,state);
  FUN_00863b5c(handle,iVar1);
  return;
}


// ====================================================================== //
// addr:      006c3a80
// name:      StateMachineStateAddCodeLine
// signature: DWS-native: procedure StateMachineStateAddCodeLine(const handle: Integer; const state, codeline: String)
// body_size: 78
// callers (0): (none)
// callees (4): FUN_00405454, FUN_00863b5c, FUN_00863d4c, FUN_00864914
// ====================================================================== //


/* DWS-native: procedure StateMachineStateAddCodeLine(const handle: Integer; const state, codeline:
   String) */

void __stdcall StateMachineStateAddCodeLine(int handle,char *state,char *codeline)

{
  int iVar1;
  
  iVar1 = FUN_00863d4c(handle,state);
  if (iVar1 == 0) {
    iVar1 = FUN_00864914(&PTR_FUN_00862630,1);
    FUN_00405454(iVar1 + 8,state);
    FUN_00863b5c(handle,iVar1);
  }
  (**(code **)(**(int **)(iVar1 + 0x20) + 0x38))(*(int **)(iVar1 + 0x20),codeline);
  return;
}


// ====================================================================== //
// addr:      006c3be8
// name:      StateMachineSwitchTo
// signature: DWS-native: procedure StateMachineSwitchTo(const handle: Integer; const state: String)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_00706000, FUN_00863a38, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure StateMachineSwitchTo(const handle: Integer; const state: String) */

void __stdcall StateMachineSwitchTo(int handle,char *state)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706000(uVar1,handle);
  if (iVar2 != 0) {
    FUN_00863a38(iVar2,state);
  }
  return;
}


