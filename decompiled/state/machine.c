// =============================================================== //
// Bucket: state/machine
// Functions: 74
// =============================================================== //
//
// Table of contents:
//   GetStateMachineFileName                                      @ 006c3af4  body=40, c=0/2
//   StateMachineClear                                            @ 006c3a18  body=27, c=0/1
//   StateMachineClearStates                                      @ 006c3a34  body=27, c=0/1
//   StateMachineClearVariables                                   @ 006c39fc  body=28, c=0/1
//   StateMachineCurrentState                                     @ 006c3ba8  body=61, c=0/4
//   StateMachineDeleteVariableByIndex                            @ 006c3ebc  body=35, c=0/3
//   StateMachineExecuteByInd                                     @ 006c4d3c  body=32, c=0/3
//   StateMachineExecuteState                                     @ 006c3c08  body=52, c=0/3
//   StateMachineGetArgDataByInd                                  @ 006c4f8c  body=45, c=0/3
//   StateMachineGetArgIndByKey                                   @ 006c4e70  body=49, c=0/3
//   StateMachineGetArgInfoByInd                                  @ 006c4ef8  body=147, c=0/5
//   StateMachineGetArgKeyByInd                                   @ 006c4ea4  body=82, c=0/5
//   StateMachineGetArgsCount                                     @ 006c4e44  body=42, c=0/3
//   StateMachineGetBoolValueByIndex                              @ 006c3e74  body=36, c=0/3
//   StateMachineGetBoolValueByName                               @ 006c3d34  body=36, c=0/3
//   StateMachineGetFileScript                                    @ 006c3fa0  body=52, c=0/4
//   StateMachineGetFloatValueByIndex                             @ 006c3dd8  body=48, c=0/3
//   StateMachineGetFloatValueByName                              @ 006c3c98  body=48, c=0/3
//   StateMachineGetGUISMHandle                                   @ 006c4b00  body=20, c=0/2
//   StateMachineGetGrpSMHandle                                   @ 006c4b14  body=39, c=0/3
//   StateMachineGetGrpSMHandleByRaceInd                          @ 006c4bb4  body=39, c=0/3
//   StateMachineGetIndexByName                                   @ 006c3ee0  body=41, c=0/3
//   StateMachineGetIntValueByIndex                               @ 006c3e2c  body=36, c=0/3
//   StateMachineGetIntValueByName                                @ 006c3cec  body=36, c=0/3
//   StateMachineGetMapSMHandle                                   @ 006c4af0  body=15, c=0/1
//   StateMachineGetNameByIndex                                   @ 006c3f0c  body=41, c=0/3
//   StateMachineGetObjSMHandle                                   @ 006c4b64  body=80, c=0/4
//   StateMachineGetObjSMHandleByRaceInd                          @ 006c4c04  body=93, c=0/5
//   StateMachineGetOwnerHndByHandle                              @ 006c4c64  body=31, c=0/2
//   StateMachineGetPlrSMHandle                                   @ 006c4b3c  body=39, c=0/3
//   StateMachineGetPlrSMHandleByRaceInd                          @ 006c4bdc  body=39, c=0/3
//   StateMachineGetStateHndByInd                                 @ 006c4ce4  body=42, c=0/3
//   StateMachineGetStateHndByName                                @ 006c4d10  body=42, c=0/3
//   StateMachineGetStateIndByName                                @ 006c4cbc  body=37, c=0/3
//   StateMachineGetStateNameByInd                                @ 006c4c84  body=54, c=0/4
//   StateMachineGetValueByIndex                                  @ 006c3d7c  body=54, c=0/4
//   StateMachineGetValueByName                                   @ 006c3c3c  body=54, c=0/4
//   StateMachineGetVarsCount                                     @ 006c3f7c  body=33, c=0/3
//   StateMachineGlobalCodeSize                                   @ 006c4040  body=14, c=0/2
//   StateMachineGlobalInstrSize                                  @ 006c4030  body=14, c=0/2
//   StateMachineGlobalVariablesLoadFromParser                    @ 006c4318  body=51, c=0/3
//   StateMachineGlobalVariablesLoadFromStack                     @ 006c434c  body=48, c=0/3
//   StateMachineGlobalVariablesSaveToParser                      @ 006c42e0  body=53, c=0/3
//   StateMachineGlobalVariablesSaveToStack                       @ 006c437c  body=48, c=0/3
//   StateMachineLibraryCodeMD5Checksum                           @ 006c3ff8  body=23, c=0/2
//   StateMachineLibraryCodeSize                                  @ 006c4020  body=14, c=0/2
//   StateMachineLibraryCompile                                   @ 006c4050  body=147, c=0/6
//   StateMachineLibraryFlush                                     @ 006c40e4  body=147, c=0/6
//   StateMachineLibraryGet                                       @ 006c3b1c  body=26, c=0/2
//   StateMachineLibraryGetOrAdd                                  @ 006c3b38  body=26, c=0/2
//   StateMachineLibraryGetOrAddExt                               @ 006c3b54  body=82, c=0/4
//   StateMachineLibraryInstrMD5Checksum                          @ 006c3fe0  body=23, c=0/2
//   StateMachineLibraryInstrSize                                 @ 006c4010  body=14, c=0/2
//   StateMachineLoadFromFile                                     @ 006c3ad0  body=34, c=0/1
//   StateMachineLoadGlobal                                       @ 006c4178  body=178, c=0/7
//   StateMachineRegisterUnitsToLog                               @ 006c4660  body=462, c=0/16
//   StateMachineReloadGUI                                        @ 006c48fc  body=255, c=0/9
//   StateMachineReloadGlobal                                     @ 006c422c  body=178, c=0/7
//   StateMachineReloadLibrary                                    @ 006c48e8  body=17, c=0/2
//   StateMachineReloadScript                                     @ 006c48cc  body=26, c=0/2
//   StateMachineSetArgDataByInd                                  @ 006c4fbc  body=77, c=0/5
//   StateMachineSetBoolValueByIndex                              @ 006c3e98  body=35, c=0/3
//   StateMachineSetBoolValueByName                               @ 006c3d58  body=35, c=0/3
//   StateMachineSetFloatValueByIndex                             @ 006c3e08  body=35, c=0/3
//   StateMachineSetFloatValueByName                              @ 006c3cc8  body=35, c=0/3
//   StateMachineSetIntValueByIndex                               @ 006c3e50  body=35, c=0/3
//   StateMachineSetIntValueByName                                @ 006c3d10  body=35, c=0/3
//   StateMachineSetNameByIndex                                   @ 006c3f38  body=35, c=0/3
//   StateMachineSetValueByIndex                                  @ 006c3db4  body=35, c=0/3
//   StateMachineSetValueByName                                   @ 006c3c74  body=35, c=0/3
//   StateMachineSetVarsCount                                     @ 006c3f5c  body=32, c=0/3
//   StateMachineStateAdd                                         @ 006c3a50  body=48, c=0/3
//   StateMachineStateAddCodeLine                                 @ 006c3a80  body=78, c=0/4
//   StateMachineSwitchTo                                         @ 006c3be8  body=32, c=0/3
//
// =============================================================== //

// --- GetStateMachineFileName  @006c3af4  body=40  c=0/2 ---
//   callees: _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetStateMachineFileName(const handle: Integer): String */

char * __stdcall GetStateMachineFileName(int handle)

{
  char *pcVar1;
  int in_stack_00000008;
  
  if (in_stack_00000008 == 0) {
    pcVar1 = (char *)_System_LStrClr(handle);
  }
  else {
    pcVar1 = (char *)_System_LStrAsg(handle,*(undefined4 *)(in_stack_00000008 + 0x20));
  }
  return pcVar1;
}


// --- StateMachineClear  @006c3a18  body=27  c=0/1 ---
//   callees: FUN_008628bc


/* DWS-native: procedure StateMachineClear(const handle: Integer) */

void __stdcall StateMachineClear(int handle)

{
  undefined4 uVar1;
  
  uVar1 = *(undefined4 *)(handle + 0x10);
  FUN_008628bc(handle);
  *(undefined4 *)(handle + 0x10) = uVar1;
  return;
}


// --- StateMachineClearStates  @006c3a34  body=27  c=0/1 ---
//   callees: FUN_008628f4


/* DWS-native: procedure StateMachineClearStates(const handle: Integer) */

void __stdcall StateMachineClearStates(int handle)

{
  undefined4 uVar1;
  
  uVar1 = *(undefined4 *)(handle + 0x10);
  FUN_008628f4(handle);
  *(undefined4 *)(handle + 0x10) = uVar1;
  return;
}


// --- StateMachineClearVariables  @006c39fc  body=28  c=0/1 ---
//   callees: FUN_00865314


/* DWS-native: procedure StateMachineClearVariables(const handle: Integer) */

void __stdcall StateMachineClearVariables(int handle)

{
  undefined4 uVar1;
  
  uVar1 = *(undefined4 *)(handle + 0x10);
  FUN_00865314(*(undefined4 *)(handle + 0x18));
  *(undefined4 *)(handle + 0x10) = uVar1;
  return;
}


// --- StateMachineCurrentState  @006c3ba8  body=61  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateStateMachineHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function StateMachineCurrentState(const handle: Integer): String */

char * __stdcall StateMachineCurrentState(int handle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateStateMachineHandle(uVar1,in_stack_00000008);
  if ((iVar2 == 0) || (*(int *)(iVar2 + 8) == 0)) {
    pcVar3 = (char *)_System_LStrClr(handle);
  }
  else {
    pcVar3 = (char *)_System_LStrAsg(handle,*(undefined4 *)(*(int *)(iVar2 + 8) + 8));
  }
  return pcVar3;
}


// --- StateMachineDeleteVariableByIndex  @006c3ebc  body=35  c=0/3 ---
//   callees: FUN_0086581c, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: procedure StateMachineDeleteVariableByIndex(const handle: Integer; const index:
   Integer) */

void __stdcall StateMachineDeleteVariableByIndex(int handle,int index)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateStateMachineHandle(uVar1,handle);
  if (iVar2 != 0) {
    FUN_0086581c(*(undefined4 *)(iVar2 + 0x18),index);
  }
  return;
}


// --- StateMachineExecuteByInd  @006c4d3c  body=32  c=0/3 ---
//   callees: FUN_00863934, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: procedure StateMachineExecuteByInd(const smhnd, stateind: Integer) */

void __stdcall StateMachineExecuteByInd(int smhnd,int stateind)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateStateMachineHandle(uVar1,smhnd);
  if (iVar2 != 0) {
    FUN_00863934(iVar2,stateind);
  }
  return;
}


// --- StateMachineExecuteState  @006c3c08  body=52  c=0/3 ---
//   callees: FUN_008638e0, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: procedure StateMachineExecuteState(const handle: Integer; const state: String; const
   taghandle: Integer) */

void __stdcall StateMachineExecuteState(int handle,char *state,int taghandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateStateMachineHandle(uVar1,handle);
  if (iVar2 != 0) {
    uVar1 = *(undefined4 *)(iVar2 + 0x10);
    *(int *)(iVar2 + 0x10) = taghandle;
    FUN_008638e0(iVar2,state);
    *(undefined4 *)(iVar2 + 0x10) = uVar1;
  }
  return;
}


// --- StateMachineGetArgDataByInd  @006c4f8c  body=45  c=0/3 ---
//   callees: FUN_00866b98, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: function StateMachineGetArgDataByInd(const smhnd, argind: Integer): Pointer */

undefined * __stdcall StateMachineGetArgDataByInd(int smhnd,int argind)

{
  undefined4 uVar1;
  int iVar2;
  undefined *puVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateStateMachineHandle(uVar1,smhnd);
  if ((iVar2 == 0) || (*(int *)(iVar2 + 0x1c) == 0)) {
    puVar3 = (undefined *)0x0;
  }
  else {
    puVar3 = (undefined *)FUN_00866b98(*(undefined4 *)(iVar2 + 0x1c),argind);
  }
  return puVar3;
}


// --- StateMachineGetArgIndByKey  @006c4e70  body=49  c=0/3 ---
//   callees: FUN_00866d60, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: function StateMachineGetArgIndByKey(const smhnd: Integer; const key: String; const
   size: Integer): Integer */

int __stdcall StateMachineGetArgIndByKey(int smhnd,char *key,int size)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateStateMachineHandle(uVar1,smhnd);
  if ((iVar2 == 0) || (*(int *)(iVar2 + 0x1c) == 0)) {
    iVar2 = -1;
  }
  else {
    iVar2 = FUN_00866d60(*(undefined4 *)(iVar2 + 0x1c),key,size);
  }
  return iVar2;
}


// --- StateMachineGetArgInfoByInd  @006c4ef8  body=147  c=0/5 ---
//   callees: FUN_00866d3c, GetDMScriptRoot, ValidateStateMachineHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: procedure StateMachineGetArgInfoByInd(const smhnd, argind: Integer; var key: String;
   var size: Integer; var typ: String; var enbl: Boolean) */

void __stdcall
StateMachineGetArgInfoByInd(int smhnd,int argind,char **key,int *size,char **typ,bool *enbl)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateStateMachineHandle(uVar1,smhnd);
  if ((iVar2 == 0) || (*(int *)(iVar2 + 0x1c) == 0)) {
    _System_LStrClr(key);
    *size = 0;
    _System_LStrClr(typ);
    *enbl = false;
  }
  else {
    iVar2 = FUN_00866d3c(*(undefined4 *)(iVar2 + 0x1c),argind);
    if (iVar2 == 0) {
      _System_LStrClr(key);
      *size = 0;
      _System_LStrClr(typ);
      *enbl = false;
    }
    else {
      _System_LStrAsg(key,*(undefined4 *)(iVar2 + 4));
      *size = *(int *)(iVar2 + 8);
      _System_LStrAsg(typ,*(undefined4 *)(iVar2 + 0x10));
      *enbl = *(bool *)(iVar2 + 0xc);
    }
  }
  return;
}


// --- StateMachineGetArgKeyByInd  @006c4ea4  body=82  c=0/5 ---
//   callees: FUN_00866d3c, GetDMScriptRoot, ValidateStateMachineHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function StateMachineGetArgKeyByInd(const smhnd, argind: Integer): String */

char * __stdcall StateMachineGetArgKeyByInd(int smhnd,int argind)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_0000000c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateStateMachineHandle(uVar1,argind);
  if ((iVar2 == 0) || (*(int *)(iVar2 + 0x1c) == 0)) {
    pcVar3 = (char *)_System_LStrClr(smhnd);
  }
  else {
    iVar2 = FUN_00866d3c(*(undefined4 *)(iVar2 + 0x1c),in_stack_0000000c);
    if (iVar2 == 0) {
      pcVar3 = (char *)_System_LStrClr(smhnd);
    }
    else {
      pcVar3 = (char *)_System_LStrAsg(smhnd,*(undefined4 *)(iVar2 + 4));
    }
  }
  return pcVar3;
}


// --- StateMachineGetArgsCount  @006c4e44  body=42  c=0/3 ---
//   callees: FUN_00866cf0, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: function StateMachineGetArgsCount(const smhnd: Integer): Integer */

int __stdcall StateMachineGetArgsCount(int smhnd)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateStateMachineHandle(uVar1,smhnd);
  if ((iVar2 == 0) || (*(int *)(iVar2 + 0x1c) == 0)) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_00866cf0(*(undefined4 *)(iVar2 + 0x1c));
  }
  return iVar2;
}


// --- StateMachineGetBoolValueByIndex  @006c3e74  body=36  c=0/3 ---
//   callees: FUN_008643a8, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: function StateMachineGetBoolValueByIndex(const handle: Integer; const index:
   Integer): Boolean */

bool __stdcall StateMachineGetBoolValueByIndex(int handle,int index)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateStateMachineHandle(uVar2,handle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_008643a8(iVar3,index);
  }
  return (bool)uVar1;
}


// --- StateMachineGetBoolValueByName  @006c3d34  body=36  c=0/3 ---
//   callees: FUN_0086414c, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: function StateMachineGetBoolValueByName(const handle: Integer; const name: String):
   Boolean */

bool __stdcall StateMachineGetBoolValueByName(int handle,char *name)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateStateMachineHandle(uVar2,handle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_0086414c(iVar3,name);
  }
  return (bool)uVar1;
}


// --- StateMachineGetFileScript  @006c3fa0  body=52  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateStateMachineHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function StateMachineGetFileScript(const handle: Integer): String */

char * __stdcall StateMachineGetFileScript(int handle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateStateMachineHandle(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)_System_LStrClr(handle);
  }
  else {
    pcVar3 = (char *)_System_LStrAsg(handle,*(undefined4 *)(iVar2 + 0x20));
  }
  return pcVar3;
}


// --- StateMachineGetFloatValueByIndex  @006c3dd8  body=48  c=0/3 ---
//   callees: FUN_00864238, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: function StateMachineGetFloatValueByIndex(const handle: Integer; const index:
   Integer): Float */

float __stdcall StateMachineGetFloatValueByIndex(int handle,int index)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateStateMachineHandle(uVar1,handle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = (float)FUN_00864238(iVar2,index);
  }
  return fVar3;
}


// --- StateMachineGetFloatValueByName  @006c3c98  body=48  c=0/3 ---
//   callees: FUN_00863fdc, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: function StateMachineGetFloatValueByName(const handle: Integer; const name: String):
   Float */

float __stdcall StateMachineGetFloatValueByName(int handle,char *name)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateStateMachineHandle(uVar1,handle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = (float)FUN_00863fdc(iVar2,name);
  }
  return fVar3;
}


// --- StateMachineGetGUISMHandle  @006c4b00  body=20  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: function StateMachineGetGUISMHandle: Integer */

int __stdcall StateMachineGetGUISMHandle(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = GetGUIRoot(*(undefined4 *)(iVar1 + 0x4c));
  return *(int *)(iVar1 + 0x2c0);
}


// --- StateMachineGetGrpSMHandle  @006c4b14  body=39  c=0/3 ---
//   callees: FUN_00572df0, FUN_00710068, GetDMScriptRoot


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


// --- StateMachineGetGrpSMHandleByRaceInd  @006c4bb4  body=39  c=0/3 ---
//   callees: FUN_00572ddc, FUN_00710068, GetDMScriptRoot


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


// --- StateMachineGetIndexByName  @006c3ee0  body=41  c=0/3 ---
//   callees: FUN_00865338, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: function StateMachineGetIndexByName(const handle: Integer; const name: String):
   Integer */

int __stdcall StateMachineGetIndexByName(int handle,char *name)

{
  undefined4 uVar1;
  int iVar2;
  int unaff_EBX;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateStateMachineHandle(uVar1,handle);
  if (iVar2 != 0) {
    unaff_EBX = FUN_00865338(*(undefined4 *)(iVar2 + 0x18),name);
  }
  return unaff_EBX;
}


// --- StateMachineGetIntValueByIndex  @006c3e2c  body=36  c=0/3 ---
//   callees: FUN_008642f8, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: function StateMachineGetIntValueByIndex(const handle: Integer; const index: Integer):
   Integer */

int __stdcall StateMachineGetIntValueByIndex(int handle,int index)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateStateMachineHandle(uVar1,handle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_008642f8(iVar2,index);
  }
  return iVar2;
}


// --- StateMachineGetIntValueByName  @006c3cec  body=36  c=0/3 ---
//   callees: FUN_0086409c, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: function StateMachineGetIntValueByName(const handle: Integer; const name: String):
   Integer */

int __stdcall StateMachineGetIntValueByName(int handle,char *name)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateStateMachineHandle(uVar1,handle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_0086409c(iVar2,name);
  }
  return iVar2;
}


// --- StateMachineGetMapSMHandle  @006c4af0  body=15  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function StateMachineGetMapSMHandle: Integer */

int __stdcall StateMachineGetMapSMHandle(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x58);
}


// --- StateMachineGetNameByIndex  @006c3f0c  body=41  c=0/3 ---
//   callees: FUN_00864484, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: function StateMachineGetNameByIndex(const handle: Integer; const index: Integer):
   String */

char * __stdcall StateMachineGetNameByIndex(int handle,int index)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_0000000c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateStateMachineHandle(uVar1,index);
  pcVar3 = (char *)0x0;
  if (iVar2 != 0) {
    pcVar3 = (char *)FUN_00864484(iVar2,in_stack_0000000c,handle);
  }
  return pcVar3;
}


// --- StateMachineGetObjSMHandle  @006c4b64  body=80  c=0/4 ---
//   callees: FUN_00572e40, FUN_00573ad8, FUN_00710068, GetDMScriptRoot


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


// --- StateMachineGetObjSMHandleByRaceInd  @006c4c04  body=93  c=0/5 ---
//   callees: FUN_00572b04, FUN_00572ddc, FUN_00573ad8, FUN_00710068, GetDMScriptRoot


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


// --- StateMachineGetOwnerHndByHandle  @006c4c64  body=31  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: function StateMachineGetOwnerHndByHandle(const smhnd: Integer): Integer */

int __stdcall StateMachineGetOwnerHndByHandle(int smhnd)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateStateMachineHandle(uVar1,smhnd);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 4);
  }
  return iVar2;
}


// --- StateMachineGetPlrSMHandle  @006c4b3c  body=39  c=0/3 ---
//   callees: FUN_00572df0, FUN_00710068, GetDMScriptRoot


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


// --- StateMachineGetPlrSMHandleByRaceInd  @006c4bdc  body=39  c=0/3 ---
//   callees: FUN_00572ddc, FUN_00710068, GetDMScriptRoot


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


// --- StateMachineGetStateHndByInd  @006c4ce4  body=42  c=0/3 ---
//   callees: FUN_00863aa0, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: function StateMachineGetStateHndByInd(const smhnd, stateind: Integer): Integer */

int __stdcall StateMachineGetStateHndByInd(int smhnd,int stateind)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateStateMachineHandle(uVar1,smhnd);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_00863aa0(iVar2,stateind);
  }
  return iVar2;
}


// --- StateMachineGetStateHndByName  @006c4d10  body=42  c=0/3 ---
//   callees: FUN_00863d4c, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: function StateMachineGetStateHndByName(const smhnd: Integer; const statename:
   String): Integer */

int __stdcall StateMachineGetStateHndByName(int smhnd,char *statename)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateStateMachineHandle(uVar1,smhnd);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_00863d4c(iVar2,statename);
  }
  return iVar2;
}


// --- StateMachineGetStateIndByName  @006c4cbc  body=37  c=0/3 ---
//   callees: FUN_00863c3c, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: function StateMachineGetStateIndByName(const smhnd: Integer; const statename:
   String): Integer */

int __stdcall StateMachineGetStateIndByName(int smhnd,char *statename)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateStateMachineHandle(uVar1,smhnd);
  if (iVar2 == 0) {
    iVar2 = -1;
  }
  else {
    iVar2 = FUN_00863c3c(iVar2,statename);
  }
  return iVar2;
}


// --- StateMachineGetStateNameByInd  @006c4c84  body=54  c=0/4 ---
//   callees: FUN_00863e74, GetDMScriptRoot, ValidateStateMachineHandle, _System_LStrClr


/* DWS-native: function StateMachineGetStateNameByInd(const smhnd, stateind: Integer): String */

char * __stdcall StateMachineGetStateNameByInd(int smhnd,int stateind)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_0000000c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateStateMachineHandle(uVar1,stateind);
  if (iVar2 == 0) {
    pcVar3 = (char *)_System_LStrClr(smhnd);
  }
  else {
    pcVar3 = (char *)FUN_00863e74(iVar2,in_stack_0000000c,smhnd);
  }
  return pcVar3;
}


// --- StateMachineGetValueByIndex  @006c3d7c  body=54  c=0/4 ---
//   callees: FUN_00864210, GetDMScriptRoot, ValidateStateMachineHandle, _System_LStrClr


/* DWS-native: function StateMachineGetValueByIndex(const handle: Integer; const index: Integer):
   String */

char * __stdcall StateMachineGetValueByIndex(int handle,int index)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_0000000c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateStateMachineHandle(uVar1,index);
  if (iVar2 == 0) {
    pcVar3 = (char *)_System_LStrClr(handle);
  }
  else {
    pcVar3 = (char *)FUN_00864210(iVar2,in_stack_0000000c,handle);
  }
  return pcVar3;
}


// --- StateMachineGetValueByName  @006c3c3c  body=54  c=0/4 ---
//   callees: FUN_00863fb4, GetDMScriptRoot, ValidateStateMachineHandle, _System_LStrClr


/* DWS-native: function StateMachineGetValueByName(const handle: Integer; const name: String):
   String */

char * __stdcall StateMachineGetValueByName(int handle,char *name)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_0000000c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateStateMachineHandle(uVar1,name);
  if (iVar2 == 0) {
    pcVar3 = (char *)_System_LStrClr(handle);
  }
  else {
    pcVar3 = (char *)FUN_00863fb4(iVar2,in_stack_0000000c,handle);
  }
  return pcVar3;
}


// --- StateMachineGetVarsCount  @006c3f7c  body=33  c=0/3 ---
//   callees: FUN_008644ac, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: function StateMachineGetVarsCount(const handle: Integer): Integer */

int __stdcall StateMachineGetVarsCount(int handle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateStateMachineHandle(uVar1,handle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_008644ac();
  }
  return iVar2;
}


// --- StateMachineGlobalCodeSize  @006c4040  body=14  c=0/2 ---
//   callees: FUN_0071828c, GetDMScriptRoot


/* DWS-native: function StateMachineGlobalCodeSize(): Integer */

int __stdcall StateMachineGlobalCodeSize(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0071828c(*(undefined4 *)(iVar1 + 0x4c));
  return iVar1;
}


// --- StateMachineGlobalInstrSize  @006c4030  body=14  c=0/2 ---
//   callees: FUN_0071827c, GetDMScriptRoot


/* DWS-native: function StateMachineGlobalInstrSize(): Integer */

int __stdcall StateMachineGlobalInstrSize(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0071827c(*(undefined4 *)(iVar1 + 0x4c));
  return iVar1;
}


// --- StateMachineGlobalVariablesLoadFromParser  @006c4318  body=51  c=0/3 ---
//   callees: FUN_0070643c, FUN_0070a708, GetDMScriptRoot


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


// --- StateMachineGlobalVariablesLoadFromStack  @006c434c  body=48  c=0/3 ---
//   callees: FUN_0070a7f0, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: procedure StateMachineGlobalVariablesLoadFromStack(const statemachinehandle: Integer;
   const keyclass, keyvar: String) */

void __stdcall
StateMachineGlobalVariablesLoadFromStack(int statemachinehandle,char *keyclass,char *keyvar)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateStateMachineHandle(uVar1,statemachinehandle);
  if (iVar2 != 0) {
    uVar1 = GetDMScriptRoot();
    FUN_0070a7f0(uVar1,*(undefined4 *)(iVar2 + 0x18),keyclass,keyvar);
  }
  return;
}


// --- StateMachineGlobalVariablesSaveToParser  @006c42e0  body=53  c=0/3 ---
//   callees: FUN_0070643c, FUN_0070a50c, GetDMScriptRoot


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


// --- StateMachineGlobalVariablesSaveToStack  @006c437c  body=48  c=0/3 ---
//   callees: FUN_0070a970, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: procedure StateMachineGlobalVariablesSaveToStack(const statemachinehandle: Integer;
   const keyclass, keyvar: String) */

void __stdcall
StateMachineGlobalVariablesSaveToStack(int statemachinehandle,char *keyclass,char *keyvar)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateStateMachineHandle(uVar1,statemachinehandle);
  if (iVar2 != 0) {
    uVar1 = GetDMScriptRoot();
    FUN_0070a970(uVar1,*(undefined4 *)(iVar2 + 0x18),keyclass,keyvar);
  }
  return;
}


// --- StateMachineLibraryCodeMD5Checksum  @006c3ff8  body=23  c=0/2 ---
//   callees: FUN_00718138, GetDMScriptRoot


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


// --- StateMachineLibraryCodeSize  @006c4020  body=14  c=0/2 ---
//   callees: FUN_00718234, GetDMScriptRoot


/* DWS-native: function StateMachineLibraryCodeSize(): Integer */

int __stdcall StateMachineLibraryCodeSize(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00718234(*(undefined4 *)(iVar1 + 0x4c));
  return iVar1;
}


// --- StateMachineLibraryCompile  @006c4050  body=147  c=0/6 ---
//   callees: FUN_0056a8a0, FUN_0056a934, FUN_00863a64, FUN_00863aa0, FUN_00863b54, GetDMScriptRoot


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


// --- StateMachineLibraryFlush  @006c40e4  body=147  c=0/6 ---
//   callees: FUN_0056a8a0, FUN_0056a934, FUN_008639fc, FUN_00863aa0, FUN_00863b54, GetDMScriptRoot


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


// --- StateMachineLibraryGet  @006c3b1c  body=26  c=0/2 ---
//   callees: FUN_0056a880, GetDMScriptRoot


/* DWS-native: function StateMachineLibraryGet(const filename: String): Integer */

int __stdcall StateMachineLibraryGet(char *filename)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0056a880(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x4c),filename);
  return iVar1;
}


// --- StateMachineLibraryGetOrAdd  @006c3b38  body=26  c=0/2 ---
//   callees: FUN_0056a838, GetDMScriptRoot


/* DWS-native: function StateMachineLibraryGetOrAdd(const filename: String): Integer */

int __stdcall StateMachineLibraryGetOrAdd(char *filename)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0056a838(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x4c),filename);
  return iVar1;
}


// --- StateMachineLibraryGetOrAddExt  @006c3b54  body=82  c=0/4 ---
//   callees: FUN_0056a838, FUN_00863a64, FUN_00863d4c, GetDMScriptRoot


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


// --- StateMachineLibraryInstrMD5Checksum  @006c3fe0  body=23  c=0/2 ---
//   callees: FUN_00718068, GetDMScriptRoot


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


// --- StateMachineLibraryInstrSize  @006c4010  body=14  c=0/2 ---
//   callees: FUN_007181f0, GetDMScriptRoot


/* DWS-native: function StateMachineLibraryInstrSize(): Integer */

int __stdcall StateMachineLibraryInstrSize(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007181f0(*(undefined4 *)(iVar1 + 0x4c));
  return iVar1;
}


// --- StateMachineLoadFromFile  @006c3ad0  body=34  c=0/1 ---
//   callees: FUN_00862854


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


// --- StateMachineLoadGlobal  @006c4178  body=178  c=0/7 ---
//   callees: FUN_0056a8a0, FUN_0056a934, FUN_00707ddc, FUN_008639fc, FUN_00863aa0, FUN_00863b54, GetDMScriptRoot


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


// --- StateMachineRegisterUnitsToLog  @006c4660  body=462  c=0/16 ---
//   callees: FUN_00404574, FUN_00405424, FUN_00405780, FUN_00519424, FUN_0051944c, FUN_0051fcfc, FUN_0052008c, FUN_005200b4, ... +8 more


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


// --- StateMachineReloadGUI  @006c48fc  body=255  c=0/9 ---
//   callees: FUN_00404574, FUN_00405424, FUN_0076b7cc, FUN_00862740, FUN_00862854, FUN_00863aa0, FUN_00863b54, GetDMScriptRoot, ... +1 more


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
  uVar4 = GetGUIRoot(*(undefined4 *)(iVar3 + 0x4c));
  FUN_0076b7cc(uVar4,&local_8);
  FUN_00862854(uVar2,local_8);
  iVar3 = FUN_00863b54(uVar2);
  iVar5 = GetDMScriptRoot();
  iVar5 = GetGUIRoot(*(undefined4 *)(iVar5 + 0x4c));
  iVar5 = FUN_00863b54(*(undefined4 *)(iVar5 + 0x2c0));
  if (iVar3 == iVar5) {
    iVar3 = FUN_00863b54(uVar2);
    if (-1 < iVar3 + -1) {
      iVar5 = 0;
      do {
        uVar4 = FUN_00863aa0(uVar2,iVar5);
        iVar6 = GetDMScriptRoot();
        iVar6 = GetGUIRoot(*(undefined4 *)(iVar6 + 0x4c));
        piVar7 = (int *)FUN_00863aa0(*(undefined4 *)(iVar6 + 0x2c0),iVar5);
        (**(code **)(*piVar7 + 4))(piVar7,uVar4);
        iVar5 = iVar5 + 1;
        iVar3 = iVar3 + -1;
      } while (iVar3 != 0);
    }
  }
  else {
    iVar3 = GetDMScriptRoot();
    uVar4 = GetGUIRoot(*(undefined4 *)(iVar3 + 0x4c));
    FUN_0076b7cc(uVar4,&local_c);
    uVar4 = local_c;
    iVar3 = GetDMScriptRoot();
    iVar3 = GetGUIRoot(*(undefined4 *)(iVar3 + 0x4c));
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


// --- StateMachineReloadGlobal  @006c422c  body=178  c=0/7 ---
//   callees: FUN_0056a8a0, FUN_0056a934, FUN_00707ddc, FUN_008639fc, FUN_00863aa0, FUN_00863b54, GetDMScriptRoot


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


// --- StateMachineReloadLibrary  @006c48e8  body=17  c=0/2 ---
//   callees: FUN_0056aa68, GetDMScriptRoot


/* DWS-native: procedure StateMachineReloadLibrary */

void __stdcall StateMachineReloadLibrary(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_0056aa68(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x4c));
  return;
}


// --- StateMachineReloadScript  @006c48cc  body=26  c=0/2 ---
//   callees: FUN_0056aa4c, GetDMScriptRoot


/* DWS-native: procedure StateMachineReloadScript(const filescript: String) */

void __stdcall StateMachineReloadScript(char *filescript)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_0056aa4c(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x4c),filescript);
  return;
}


// --- StateMachineSetArgDataByInd  @006c4fbc  body=77  c=0/5 ---
//   callees: FUN_00403104, FUN_00866bb4, FUN_00866d3c, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: procedure StateMachineSetArgDataByInd(const smhnd, argind: Integer; data: Pointer) */

void __stdcall StateMachineSetArgDataByInd(int smhnd,int argind,undefined *data)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateStateMachineHandle(uVar1,smhnd);
  if ((iVar2 != 0) && (*(int *)(iVar2 + 0x1c) != 0)) {
    iVar3 = FUN_00866d3c(*(undefined4 *)(iVar2 + 0x1c),argind);
    if (iVar3 != 0) {
      uVar1 = FUN_00866bb4(*(undefined4 *)(iVar2 + 0x1c),argind);
      FUN_00403104(data,uVar1,*(undefined4 *)(iVar3 + 8));
    }
  }
  return;
}


// --- StateMachineSetBoolValueByIndex  @006c3e98  body=35  c=0/3 ---
//   callees: FUN_0086444c, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: procedure StateMachineSetBoolValueByIndex(const handle: Integer; const index:
   Integer; value: Boolean) */

void __stdcall StateMachineSetBoolValueByIndex(int handle,int index,bool value)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateStateMachineHandle(uVar1,handle);
  if (iVar2 != 0) {
    FUN_0086444c(iVar2,index,value);
  }
  return;
}


// --- StateMachineSetBoolValueByName  @006c3d58  body=35  c=0/3 ---
//   callees: FUN_008641d8, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: procedure StateMachineSetBoolValueByName(const handle: Integer; const name: String;
   value: Boolean) */

void __stdcall StateMachineSetBoolValueByName(int handle,char *name,bool value)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateStateMachineHandle(uVar1,handle);
  if (iVar2 != 0) {
    FUN_008641d8(iVar2,name,value);
  }
  return;
}


// --- StateMachineSetFloatValueByIndex  @006c3e08  body=35  c=0/3 ---
//   callees: FUN_0086429c, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: procedure StateMachineSetFloatValueByIndex(const handle: Integer; const index:
   Integer; value: Float) */

void __stdcall StateMachineSetFloatValueByIndex(int handle,int index,float value)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 extraout_ECX;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateStateMachineHandle(uVar1,handle);
  if (iVar2 != 0) {
    FUN_0086429c(iVar2,index,extraout_ECX,value);
  }
  return;
}


// --- StateMachineSetFloatValueByName  @006c3cc8  body=35  c=0/3 ---
//   callees: FUN_00864040, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: procedure StateMachineSetFloatValueByName(const handle: Integer; const name: String;
   value: Float) */

void __stdcall StateMachineSetFloatValueByName(int handle,char *name,float value)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 extraout_ECX;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateStateMachineHandle(uVar1,handle);
  if (iVar2 != 0) {
    FUN_00864040(iVar2,name,extraout_ECX,value);
  }
  return;
}


// --- StateMachineSetIntValueByIndex  @006c3e50  body=35  c=0/3 ---
//   callees: FUN_00864350, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: procedure StateMachineSetIntValueByIndex(const handle: Integer; const index: Integer;
   value: Integer) */

void __stdcall StateMachineSetIntValueByIndex(int handle,int index,int value)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateStateMachineHandle(uVar1,handle);
  if (iVar2 != 0) {
    FUN_00864350(iVar2,index,value);
  }
  return;
}


// --- StateMachineSetIntValueByName  @006c3d10  body=35  c=0/3 ---
//   callees: FUN_008640f4, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: procedure StateMachineSetIntValueByName(const handle: Integer; const name: String;
   value: Integer) */

void __stdcall StateMachineSetIntValueByName(int handle,char *name,int value)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateStateMachineHandle(uVar1,handle);
  if (iVar2 != 0) {
    FUN_008640f4(iVar2,name,value);
  }
  return;
}


// --- StateMachineSetNameByIndex  @006c3f38  body=35  c=0/3 ---
//   callees: FUN_008644a0, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: procedure StateMachineSetNameByIndex(const handle: Integer; const index: Integer;
   const name: String) */

void __stdcall StateMachineSetNameByIndex(int handle,int index,char *name)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateStateMachineHandle(uVar1,handle);
  if (iVar2 != 0) {
    FUN_008644a0(iVar2,index,name);
  }
  return;
}


// --- StateMachineSetValueByIndex  @006c3db4  body=35  c=0/3 ---
//   callees: FUN_0086422c, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: procedure StateMachineSetValueByIndex(const handle: Integer; const index: Integer;
   const value: String) */

void __stdcall StateMachineSetValueByIndex(int handle,int index,char *value)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateStateMachineHandle(uVar1,handle);
  if (iVar2 != 0) {
    FUN_0086422c(iVar2,index,value);
  }
  return;
}


// --- StateMachineSetValueByName  @006c3c74  body=35  c=0/3 ---
//   callees: FUN_00863fd0, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: procedure StateMachineSetValueByName(const handle: Integer; const name: String; const
   value: String) */

void __stdcall StateMachineSetValueByName(int handle,char *name,char *value)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateStateMachineHandle(uVar1,handle);
  if (iVar2 != 0) {
    FUN_00863fd0(iVar2,name,value);
  }
  return;
}


// --- StateMachineSetVarsCount  @006c3f5c  body=32  c=0/3 ---
//   callees: FUN_008644b8, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: procedure StateMachineSetVarsCount(const handle: Integer; const count: Integer) */

void __stdcall StateMachineSetVarsCount(int handle,int count)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateStateMachineHandle(uVar1,handle);
  if (iVar2 != 0) {
    FUN_008644b8(iVar2,count);
  }
  return;
}


// --- StateMachineStateAdd  @006c3a50  body=48  c=0/3 ---
//   callees: FUN_00863b5c, FUN_00864914, _System_LStrAsg


/* DWS-native: procedure StateMachineStateAdd(const handle: Integer; const state: String) */

void __stdcall StateMachineStateAdd(int handle,char *state)

{
  int iVar1;
  
  iVar1 = FUN_00864914(&PTR_FUN_00862630,1);
  _System_LStrAsg(iVar1 + 8,state);
  FUN_00863b5c(handle,iVar1);
  return;
}


// --- StateMachineStateAddCodeLine  @006c3a80  body=78  c=0/4 ---
//   callees: FUN_00863b5c, FUN_00863d4c, FUN_00864914, _System_LStrAsg


/* DWS-native: procedure StateMachineStateAddCodeLine(const handle: Integer; const state, codeline:
   String) */

void __stdcall StateMachineStateAddCodeLine(int handle,char *state,char *codeline)

{
  int iVar1;
  
  iVar1 = FUN_00863d4c(handle,state);
  if (iVar1 == 0) {
    iVar1 = FUN_00864914(&PTR_FUN_00862630,1);
    _System_LStrAsg(iVar1 + 8,state);
    FUN_00863b5c(handle,iVar1);
  }
  (**(code **)(**(int **)(iVar1 + 0x20) + 0x38))(*(int **)(iVar1 + 0x20),codeline);
  return;
}


// --- StateMachineSwitchTo  @006c3be8  body=32  c=0/3 ---
//   callees: FUN_00863a38, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: procedure StateMachineSwitchTo(const handle: Integer; const state: String) */

void __stdcall StateMachineSwitchTo(int handle,char *state)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateStateMachineHandle(uVar1,handle);
  if (iVar2 != 0) {
    FUN_00863a38(iVar2,state);
  }
  return;
}


