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
  int in_stack_00000008;
  
  if (in_stack_00000008 == 0) {
    handle = (int)_System_LStrClr((char **)handle);
  }
  else {
    _System_LStrAsg((char **)handle,*(char **)(in_stack_00000008 + 0x20));
  }
  return (char *)handle;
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
  DMScriptRoot *root;
  TStateMachine *pTVar1;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateStateMachineHandle((undefined *)root,in_stack_00000008);
  if ((pTVar1 == (TStateMachine *)0x0) || (pTVar1->current_state == (undefined *)0x0)) {
    handle = (int)_System_LStrClr((char **)handle);
  }
  else {
    _System_LStrAsg((char **)handle,*(char **)(pTVar1->current_state + 8));
  }
  return (char *)handle;
}


// --- StateMachineDeleteVariableByIndex  @006c3ebc  body=35  c=0/3 ---
//   callees: FUN_0086581c, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: procedure StateMachineDeleteVariableByIndex(const handle: Integer; const index:
   Integer) */

void __stdcall StateMachineDeleteVariableByIndex(int handle,int index)

{
  DMScriptRoot *root;
  TStateMachine *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateStateMachineHandle((undefined *)root,handle);
  if (pTVar1 != (TStateMachine *)0x0) {
    FUN_0086581c(pTVar1->variables,index);
  }
  return;
}


// --- StateMachineExecuteByInd  @006c4d3c  body=32  c=0/3 ---
//   callees: FUN_00863934, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: procedure StateMachineExecuteByInd(const smhnd, stateind: Integer) */

void __stdcall StateMachineExecuteByInd(int smhnd,int stateind)

{
  DMScriptRoot *root;
  TStateMachine *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateStateMachineHandle((undefined *)root,smhnd);
  if (pTVar1 != (TStateMachine *)0x0) {
    FUN_00863934(pTVar1,stateind);
  }
  return;
}


// --- StateMachineExecuteState  @006c3c08  body=52  c=0/3 ---
//   callees: FUN_008638e0, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: procedure StateMachineExecuteState(const handle: Integer; const state: String; const
   taghandle: Integer) */

void __stdcall StateMachineExecuteState(int handle,char *state,int taghandle)

{
  int iVar1;
  DMScriptRoot *root;
  TStateMachine *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateStateMachineHandle((undefined *)root,handle);
  if (pTVar2 != (TStateMachine *)0x0) {
    iVar1 = pTVar2->taghandle;
    pTVar2->taghandle = taghandle;
    FUN_008638e0(pTVar2,state);
    pTVar2->taghandle = iVar1;
  }
  return;
}


// --- StateMachineGetArgDataByInd  @006c4f8c  body=45  c=0/3 ---
//   callees: FUN_00866b98, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: function StateMachineGetArgDataByInd(const smhnd, argind: Integer): Pointer */

undefined * __stdcall StateMachineGetArgDataByInd(int smhnd,int argind)

{
  DMScriptRoot *root;
  TStateMachine *pTVar1;
  undefined *puVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateStateMachineHandle((undefined *)root,smhnd);
  if ((pTVar1 == (TStateMachine *)0x0) || (*(int *)&pTVar1->field_0x1c == 0)) {
    puVar2 = (undefined *)0x0;
  }
  else {
    puVar2 = (undefined *)FUN_00866b98(*(undefined4 *)&pTVar1->field_0x1c,argind);
  }
  return puVar2;
}


// --- StateMachineGetArgIndByKey  @006c4e70  body=49  c=0/3 ---
//   callees: FUN_00866d60, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: function StateMachineGetArgIndByKey(const smhnd: Integer; const key: String; const
   size: Integer): Integer */

int __stdcall StateMachineGetArgIndByKey(int smhnd,char *key,int size)

{
  DMScriptRoot *root;
  TStateMachine *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateStateMachineHandle((undefined *)root,smhnd);
  if ((pTVar1 == (TStateMachine *)0x0) || (*(int *)&pTVar1->field_0x1c == 0)) {
    iVar2 = -1;
  }
  else {
    iVar2 = FUN_00866d60(*(undefined4 *)&pTVar1->field_0x1c,key,size);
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
  DMScriptRoot *root;
  TStateMachine *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateStateMachineHandle((undefined *)root,smhnd);
  if ((pTVar1 == (TStateMachine *)0x0) || (*(int *)&pTVar1->field_0x1c == 0)) {
    _System_LStrClr(key);
    *size = 0;
    _System_LStrClr(typ);
    *enbl = false;
  }
  else {
    iVar2 = FUN_00866d3c(*(undefined4 *)&pTVar1->field_0x1c,argind);
    if (iVar2 == 0) {
      _System_LStrClr(key);
      *size = 0;
      _System_LStrClr(typ);
      *enbl = false;
    }
    else {
      _System_LStrAsg(key,*(char **)(iVar2 + 4));
      *size = *(int *)(iVar2 + 8);
      _System_LStrAsg(typ,*(char **)(iVar2 + 0x10));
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
  DMScriptRoot *root;
  TStateMachine *pTVar1;
  int iVar2;
  undefined4 in_stack_0000000c;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateStateMachineHandle((undefined *)root,argind);
  if ((pTVar1 == (TStateMachine *)0x0) || (*(int *)&pTVar1->field_0x1c == 0)) {
    smhnd = (int)_System_LStrClr((char **)smhnd);
  }
  else {
    iVar2 = FUN_00866d3c(*(undefined4 *)&pTVar1->field_0x1c,in_stack_0000000c);
    if (iVar2 == 0) {
      smhnd = (int)_System_LStrClr((char **)smhnd);
    }
    else {
      _System_LStrAsg((char **)smhnd,*(char **)(iVar2 + 4));
    }
  }
  return (char *)smhnd;
}


// --- StateMachineGetArgsCount  @006c4e44  body=42  c=0/3 ---
//   callees: FUN_00866cf0, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: function StateMachineGetArgsCount(const smhnd: Integer): Integer */

int __stdcall StateMachineGetArgsCount(int smhnd)

{
  DMScriptRoot *root;
  TStateMachine *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateStateMachineHandle((undefined *)root,smhnd);
  if ((pTVar1 == (TStateMachine *)0x0) || (*(int *)&pTVar1->field_0x1c == 0)) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_00866cf0(*(undefined4 *)&pTVar1->field_0x1c);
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
  DMScriptRoot *root;
  TStateMachine *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateStateMachineHandle((undefined *)root,handle);
  if (pTVar2 == (TStateMachine *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_008643a8(pTVar2,index);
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
  DMScriptRoot *root;
  TStateMachine *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateStateMachineHandle((undefined *)root,handle);
  if (pTVar2 == (TStateMachine *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_0086414c(pTVar2,name);
  }
  return (bool)uVar1;
}


// --- StateMachineGetFileScript  @006c3fa0  body=52  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateStateMachineHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function StateMachineGetFileScript(const handle: Integer): String */

char * __stdcall StateMachineGetFileScript(int handle)

{
  DMScriptRoot *root;
  TStateMachine *pTVar1;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateStateMachineHandle((undefined *)root,in_stack_00000008);
  if (pTVar1 == (TStateMachine *)0x0) {
    handle = (int)_System_LStrClr((char **)handle);
  }
  else {
    _System_LStrAsg((char **)handle,pTVar1->owner_name);
  }
  return (char *)handle;
}


// --- StateMachineGetFloatValueByIndex  @006c3dd8  body=48  c=0/3 ---
//   callees: FUN_00864238, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: function StateMachineGetFloatValueByIndex(const handle: Integer; const index:
   Integer): Float */

float __stdcall StateMachineGetFloatValueByIndex(int handle,int index)

{
  DMScriptRoot *root;
  TStateMachine *pTVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateStateMachineHandle((undefined *)root,handle);
  if (pTVar1 == (TStateMachine *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = (float)FUN_00864238(pTVar1,index);
  }
  return fVar2;
}


// --- StateMachineGetFloatValueByName  @006c3c98  body=48  c=0/3 ---
//   callees: FUN_00863fdc, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: function StateMachineGetFloatValueByName(const handle: Integer; const name: String):
   Float */

float __stdcall StateMachineGetFloatValueByName(int handle,char *name)

{
  DMScriptRoot *root;
  TStateMachine *pTVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateStateMachineHandle((undefined *)root,handle);
  if (pTVar1 == (TStateMachine *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = (float)FUN_00863fdc(pTVar1,name);
  }
  return fVar2;
}


// --- StateMachineGetGUISMHandle  @006c4b00  body=20  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: function StateMachineGetGUISMHandle: Integer */

int __stdcall StateMachineGetGUISMHandle(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  return *(int *)(puVar2 + 0x2c0);
}


// --- StateMachineGetGrpSMHandle  @006c4b14  body=39  c=0/3 ---
//   callees: FUN_00572df0, FUN_00710068, GetDMScriptRoot


/* DWS-native: function StateMachineGetGrpSMHandle(const racename: String): Integer */

int __stdcall StateMachineGetGrpSMHandle(char *racename)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710068(pDVar1->submanager);
  iVar3 = FUN_00572df0(uVar2,racename);
  if (iVar3 == 0) {
    iVar3 = 0;
  }
  else {
    iVar3 = *(int *)(iVar3 + 0x24);
  }
  return iVar3;
}


// --- StateMachineGetGrpSMHandleByRaceInd  @006c4bb4  body=39  c=0/3 ---
//   callees: FUN_00572ddc, FUN_00710068, GetDMScriptRoot


/* DWS-native: function StateMachineGetGrpSMHandleByRaceInd(const raceind: Integer): Integer */

int __stdcall StateMachineGetGrpSMHandleByRaceInd(int raceind)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710068(pDVar1->submanager);
  iVar3 = FUN_00572ddc(uVar2,raceind);
  if (iVar3 == 0) {
    iVar3 = 0;
  }
  else {
    iVar3 = *(int *)(iVar3 + 0x24);
  }
  return iVar3;
}


// --- StateMachineGetIndexByName  @006c3ee0  body=41  c=0/3 ---
//   callees: FUN_00865338, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: function StateMachineGetIndexByName(const handle: Integer; const name: String):
   Integer */

int __stdcall StateMachineGetIndexByName(int handle,char *name)

{
  DMScriptRoot *root;
  TStateMachine *pTVar1;
  int unaff_EBX;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateStateMachineHandle((undefined *)root,handle);
  if (pTVar1 != (TStateMachine *)0x0) {
    unaff_EBX = FUN_00865338(pTVar1->variables,name);
  }
  return unaff_EBX;
}


// --- StateMachineGetIntValueByIndex  @006c3e2c  body=36  c=0/3 ---
//   callees: FUN_008642f8, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: function StateMachineGetIntValueByIndex(const handle: Integer; const index: Integer):
   Integer */

int __stdcall StateMachineGetIntValueByIndex(int handle,int index)

{
  DMScriptRoot *root;
  TStateMachine *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateStateMachineHandle((undefined *)root,handle);
  if (pTVar1 == (TStateMachine *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_008642f8(pTVar1,index);
  }
  return iVar2;
}


// --- StateMachineGetIntValueByName  @006c3cec  body=36  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateStateMachineHandle, _StateMachine_GetVariableInt


/* DWS-native: function StateMachineGetIntValueByName(const handle: Integer; const name: String):
   Integer */

int __stdcall StateMachineGetIntValueByName(int handle,char *name)

{
  DMScriptRoot *root;
  TStateMachine *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateStateMachineHandle((undefined *)root,handle);
  if (pTVar1 == (TStateMachine *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = _StateMachine_GetVariableInt(pTVar1,name);
  }
  return iVar2;
}


// --- StateMachineGetMapSMHandle  @006c4af0  body=15  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function StateMachineGetMapSMHandle: Integer */

int __stdcall StateMachineGetMapSMHandle(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  return *(int *)(pDVar1->submanager->path_pool_holder + 0x58);
}


// --- StateMachineGetNameByIndex  @006c3f0c  body=41  c=0/3 ---
//   callees: FUN_00864484, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: function StateMachineGetNameByIndex(const handle: Integer; const index: Integer):
   String */

char * __stdcall StateMachineGetNameByIndex(int handle,int index)

{
  DMScriptRoot *root;
  TStateMachine *pTVar1;
  char *pcVar2;
  undefined4 in_stack_0000000c;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateStateMachineHandle((undefined *)root,index);
  pcVar2 = (char *)0x0;
  if (pTVar1 != (TStateMachine *)0x0) {
    pcVar2 = (char *)FUN_00864484(pTVar1,in_stack_0000000c,handle);
  }
  return pcVar2;
}


// --- StateMachineGetObjSMHandle  @006c4b64  body=80  c=0/4 ---
//   callees: FUN_00572e40, FUN_00573ad8, FUN_00710068, GetDMScriptRoot


/* DWS-native: function StateMachineGetObjSMHandle(const racename, basename: String): Integer */

int __stdcall StateMachineGetObjSMHandle(char *racename,char *basename)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  pDVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710068(pDVar1->submanager);
  iVar3 = FUN_00572e40(uVar2,racename,basename);
  if (((iVar3 != 0) && (iVar4 = FUN_00573ad8(iVar3), iVar4 != 0)) &&
     (iVar4 = FUN_00573ad8(iVar3), *(int *)(iVar4 + 0x28) != 0)) {
    iVar3 = FUN_00573ad8(iVar3);
    return *(int *)(*(int *)(iVar3 + 0x28) + 0x10);
  }
  return 0;
}


// --- StateMachineGetObjSMHandleByRaceInd  @006c4c04  body=93  c=0/5 ---
//   callees: FUN_00572b04, FUN_00572ddc, FUN_00573ad8, FUN_00710068, GetDMScriptRoot


/* DWS-native: function StateMachineGetObjSMHandleByRaceInd(const raceind: Integer; const basename:
   String): Integer */

int __stdcall StateMachineGetObjSMHandleByRaceInd(int raceind,char *basename)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  pDVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710068(pDVar1->submanager);
  iVar3 = FUN_00572ddc(uVar2,raceind);
  if ((((iVar3 != 0) && (iVar3 = FUN_00572b04(iVar3,basename), iVar3 != 0)) &&
      (iVar4 = FUN_00573ad8(iVar3), iVar4 != 0)) &&
     (iVar4 = FUN_00573ad8(iVar3), *(int *)(iVar4 + 0x28) != 0)) {
    iVar3 = FUN_00573ad8(iVar3);
    return *(int *)(*(int *)(iVar3 + 0x28) + 0x10);
  }
  return 0;
}


// --- StateMachineGetOwnerHndByHandle  @006c4c64  body=31  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: function StateMachineGetOwnerHndByHandle(const smhnd: Integer): Integer */

int __stdcall StateMachineGetOwnerHndByHandle(int smhnd)

{
  DMScriptRoot *root;
  TStateMachine *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateStateMachineHandle((undefined *)root,smhnd);
  if (pTVar1 == (TStateMachine *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)&pTVar1->field_0x4;
  }
  return iVar2;
}


// --- StateMachineGetPlrSMHandle  @006c4b3c  body=39  c=0/3 ---
//   callees: FUN_00572df0, FUN_00710068, GetDMScriptRoot


/* DWS-native: function StateMachineGetPlrSMHandle(const racename: String): Integer */

int __stdcall StateMachineGetPlrSMHandle(char *racename)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710068(pDVar1->submanager);
  iVar3 = FUN_00572df0(uVar2,racename);
  if (iVar3 == 0) {
    iVar3 = 0;
  }
  else {
    iVar3 = *(int *)(iVar3 + 0x20);
  }
  return iVar3;
}


// --- StateMachineGetPlrSMHandleByRaceInd  @006c4bdc  body=39  c=0/3 ---
//   callees: FUN_00572ddc, FUN_00710068, GetDMScriptRoot


/* DWS-native: function StateMachineGetPlrSMHandleByRaceInd(const raceind: Integer): Integer */

int __stdcall StateMachineGetPlrSMHandleByRaceInd(int raceind)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710068(pDVar1->submanager);
  iVar3 = FUN_00572ddc(uVar2,raceind);
  if (iVar3 == 0) {
    iVar3 = 0;
  }
  else {
    iVar3 = *(int *)(iVar3 + 0x20);
  }
  return iVar3;
}


// --- StateMachineGetStateHndByInd  @006c4ce4  body=42  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateStateMachineHandle, _StateMachine_GetStateByIndex


/* DWS-native: function StateMachineGetStateHndByInd(const smhnd, stateind: Integer): Integer */

int __stdcall StateMachineGetStateHndByInd(int smhnd,int stateind)

{
  DMScriptRoot *root;
  TStateMachine *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateStateMachineHandle((undefined *)root,smhnd);
  if (pTVar1 == (TStateMachine *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = _StateMachine_GetStateByIndex(pTVar1,stateind);
  }
  return iVar2;
}


// --- StateMachineGetStateHndByName  @006c4d10  body=42  c=0/3 ---
//   callees: FUN_00863d4c, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: function StateMachineGetStateHndByName(const smhnd: Integer; const statename:
   String): Integer */

int __stdcall StateMachineGetStateHndByName(int smhnd,char *statename)

{
  DMScriptRoot *root;
  TStateMachine *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateStateMachineHandle((undefined *)root,smhnd);
  if (pTVar1 == (TStateMachine *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_00863d4c(pTVar1,statename);
  }
  return iVar2;
}


// --- StateMachineGetStateIndByName  @006c4cbc  body=37  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateStateMachineHandle, _StateMachine_GetStateByName


/* DWS-native: function StateMachineGetStateIndByName(const smhnd: Integer; const statename:
   String): Integer */

int __stdcall StateMachineGetStateIndByName(int smhnd,char *statename)

{
  DMScriptRoot *root;
  TStateMachine *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateStateMachineHandle((undefined *)root,smhnd);
  if (pTVar1 == (TStateMachine *)0x0) {
    iVar2 = -1;
  }
  else {
    iVar2 = _StateMachine_GetStateByName(pTVar1,statename);
  }
  return iVar2;
}


// --- StateMachineGetStateNameByInd  @006c4c84  body=54  c=0/4 ---
//   callees: FUN_00863e74, GetDMScriptRoot, ValidateStateMachineHandle, _System_LStrClr


/* DWS-native: function StateMachineGetStateNameByInd(const smhnd, stateind: Integer): String */

char * __stdcall StateMachineGetStateNameByInd(int smhnd,int stateind)

{
  DMScriptRoot *root;
  TStateMachine *pTVar1;
  char *pcVar2;
  undefined4 in_stack_0000000c;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateStateMachineHandle((undefined *)root,stateind);
  if (pTVar1 == (TStateMachine *)0x0) {
    pcVar2 = _System_LStrClr((char **)smhnd);
  }
  else {
    pcVar2 = (char *)FUN_00863e74(pTVar1,in_stack_0000000c,smhnd);
  }
  return pcVar2;
}


// --- StateMachineGetValueByIndex  @006c3d7c  body=54  c=0/4 ---
//   callees: FUN_00864210, GetDMScriptRoot, ValidateStateMachineHandle, _System_LStrClr


/* DWS-native: function StateMachineGetValueByIndex(const handle: Integer; const index: Integer):
   String */

char * __stdcall StateMachineGetValueByIndex(int handle,int index)

{
  DMScriptRoot *root;
  TStateMachine *pTVar1;
  char *pcVar2;
  undefined4 in_stack_0000000c;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateStateMachineHandle((undefined *)root,index);
  if (pTVar1 == (TStateMachine *)0x0) {
    pcVar2 = _System_LStrClr((char **)handle);
  }
  else {
    pcVar2 = (char *)FUN_00864210(pTVar1,in_stack_0000000c,handle);
  }
  return pcVar2;
}


// --- StateMachineGetValueByName  @006c3c3c  body=54  c=0/4 ---
//   callees: FUN_00863fb4, GetDMScriptRoot, ValidateStateMachineHandle, _System_LStrClr


/* DWS-native: function StateMachineGetValueByName(const handle: Integer; const name: String):
   String */

char * __stdcall StateMachineGetValueByName(int handle,char *name)

{
  DMScriptRoot *root;
  TStateMachine *pTVar1;
  char *pcVar2;
  undefined4 in_stack_0000000c;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateStateMachineHandle((undefined *)root,(int)name);
  if (pTVar1 == (TStateMachine *)0x0) {
    pcVar2 = _System_LStrClr((char **)handle);
  }
  else {
    pcVar2 = (char *)FUN_00863fb4(pTVar1,in_stack_0000000c,handle);
  }
  return pcVar2;
}


// --- StateMachineGetVarsCount  @006c3f7c  body=33  c=0/3 ---
//   callees: FUN_008644ac, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: function StateMachineGetVarsCount(const handle: Integer): Integer */

int __stdcall StateMachineGetVarsCount(int handle)

{
  DMScriptRoot *root;
  TStateMachine *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateStateMachineHandle((undefined *)root,handle);
  if (pTVar1 == (TStateMachine *)0x0) {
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
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0071828c(pDVar1->submanager);
  return iVar2;
}


// --- StateMachineGlobalInstrSize  @006c4030  body=14  c=0/2 ---
//   callees: FUN_0071827c, GetDMScriptRoot


/* DWS-native: function StateMachineGlobalInstrSize(): Integer */

int __stdcall StateMachineGlobalInstrSize(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0071827c(pDVar1->submanager);
  return iVar2;
}


// --- StateMachineGlobalVariablesLoadFromParser  @006c4318  body=51  c=0/3 ---
//   callees: FUN_0070643c, FUN_0070a708, GetDMScriptRoot


/* DWS-native: procedure StateMachineGlobalVariablesLoadFromParser(const handle: Integer; const
   justkey: String; const excludeprivate, findkey: Boolean) */

void __stdcall
StateMachineGlobalVariablesLoadFromParser(int handle,char *justkey,bool excludeprivate,bool findkey)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  uint uVar3;
  uint uVar4;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(pDVar1,handle);
  if (iVar2 != 0) {
    uVar3 = (uint)excludeprivate;
    uVar4 = (uint)findkey;
    pDVar1 = GetDMScriptRoot();
    FUN_0070a708(pDVar1,iVar2,justkey,uVar4,uVar3);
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
  DMScriptRoot *pDVar1;
  TStateMachine *pTVar2;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateStateMachineHandle((undefined *)pDVar1,statemachinehandle);
  if (pTVar2 != (TStateMachine *)0x0) {
    pDVar1 = GetDMScriptRoot();
    FUN_0070a7f0(pDVar1,pTVar2->variables,keyclass,keyvar);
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
  DMScriptRoot *pDVar1;
  int iVar2;
  uint uVar3;
  uint uVar4;
  undefined4 uVar5;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(pDVar1,handle);
  if (iVar2 != 0) {
    uVar5 = 1;
    uVar3 = (uint)excludeprivate;
    uVar4 = (uint)addchild;
    pDVar1 = GetDMScriptRoot();
    FUN_0070a50c(pDVar1,iVar2,justkey,uVar4,uVar3,uVar5);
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
  DMScriptRoot *pDVar1;
  TStateMachine *pTVar2;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateStateMachineHandle((undefined *)pDVar1,statemachinehandle);
  if (pTVar2 != (TStateMachine *)0x0) {
    pDVar1 = GetDMScriptRoot();
    FUN_0070a970(pDVar1,pTVar2->variables,keyclass,keyvar);
  }
  return;
}


// --- StateMachineLibraryCodeMD5Checksum  @006c3ff8  body=23  c=0/2 ---
//   callees: FUN_00718138, GetDMScriptRoot


/* DWS-native: function StateMachineLibraryCodeMD5Checksum(): string */

char * __stdcall StateMachineLibraryCodeMD5Checksum(void)

{
  DMScriptRoot *pDVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00718138(pDVar1->submanager,in_stack_00000004);
  return pcVar2;
}


// --- StateMachineLibraryCodeSize  @006c4020  body=14  c=0/2 ---
//   callees: FUN_00718234, GetDMScriptRoot


/* DWS-native: function StateMachineLibraryCodeSize(): Integer */

int __stdcall StateMachineLibraryCodeSize(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00718234(pDVar1->submanager);
  return iVar2;
}


// --- StateMachineLibraryCompile  @006c4050  body=147  c=0/6 ---
//   callees: FUN_0056a8a0, FUN_0056a934, FUN_00863a64, GetDMScriptRoot, _StateMachine_GetStateByIndex, _StateMachine_GetStateCount


/* DWS-native: procedure StateMachineLibraryCompile() */

void __stdcall StateMachineLibraryCompile(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined *puVar3;
  int iVar4;
  int iVar5;
  int *piVar6;
  int iVar7;
  int local_14;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0056a934(*(undefined4 *)&pDVar1->submanager->field_0x4c);
  if (-1 < iVar2 + -1) {
    local_14 = 0;
    do {
      pDVar1 = GetDMScriptRoot();
      puVar3 = (undefined *)FUN_0056a8a0(*(undefined4 *)&pDVar1->submanager->field_0x4c,local_14);
      pDVar1 = GetDMScriptRoot();
      if (puVar3 == pDVar1->exec_context) {
        iVar4 = _StateMachine_GetStateCount(puVar3);
        if (-1 < iVar4 + -1) {
          iVar7 = 0;
          do {
            iVar5 = _StateMachine_GetStateByIndex(puVar3,iVar7);
            pDVar1 = GetDMScriptRoot();
            if (iVar5 != *(int *)(pDVar1->exec_context + 8)) {
              piVar6 = (int *)_StateMachine_GetStateByIndex(puVar3,iVar7);
              (**(code **)(*piVar6 + 0x20))();
            }
            iVar7 = iVar7 + 1;
            iVar4 = iVar4 + -1;
          } while (iVar4 != 0);
        }
      }
      else {
        FUN_00863a64(puVar3);
      }
      local_14 = local_14 + 1;
      iVar2 = iVar2 + -1;
    } while (iVar2 != 0);
  }
  return;
}


// --- StateMachineLibraryFlush  @006c40e4  body=147  c=0/6 ---
//   callees: FUN_0056a8a0, FUN_0056a934, FUN_008639fc, GetDMScriptRoot, _StateMachine_GetStateByIndex, _StateMachine_GetStateCount


/* DWS-native: procedure StateMachineLibraryFlush() */

void __stdcall StateMachineLibraryFlush(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined *puVar3;
  int iVar4;
  int iVar5;
  int *piVar6;
  int iVar7;
  int local_14;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0056a934(*(undefined4 *)&pDVar1->submanager->field_0x4c);
  if (-1 < iVar2 + -1) {
    local_14 = 0;
    do {
      pDVar1 = GetDMScriptRoot();
      puVar3 = (undefined *)FUN_0056a8a0(*(undefined4 *)&pDVar1->submanager->field_0x4c,local_14);
      pDVar1 = GetDMScriptRoot();
      if (puVar3 == pDVar1->exec_context) {
        iVar4 = _StateMachine_GetStateCount(puVar3);
        if (-1 < iVar4 + -1) {
          iVar7 = 0;
          do {
            iVar5 = _StateMachine_GetStateByIndex(puVar3,iVar7);
            pDVar1 = GetDMScriptRoot();
            if (iVar5 != *(int *)(pDVar1->exec_context + 8)) {
              piVar6 = (int *)_StateMachine_GetStateByIndex(puVar3,iVar7);
              (**(code **)(*piVar6 + 0x1c))();
            }
            iVar7 = iVar7 + 1;
            iVar4 = iVar4 + -1;
          } while (iVar4 != 0);
        }
      }
      else {
        FUN_008639fc(puVar3);
      }
      local_14 = local_14 + 1;
      iVar2 = iVar2 + -1;
    } while (iVar2 != 0);
  }
  return;
}


// --- StateMachineLibraryGet  @006c3b1c  body=26  c=0/2 ---
//   callees: FUN_0056a880, GetDMScriptRoot


/* DWS-native: function StateMachineLibraryGet(const filename: String): Integer */

int __stdcall StateMachineLibraryGet(char *filename)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0056a880(*(undefined4 *)&pDVar1->submanager->field_0x4c,filename);
  return iVar2;
}


// --- StateMachineLibraryGetOrAdd  @006c3b38  body=26  c=0/2 ---
//   callees: FUN_0056a838, GetDMScriptRoot


/* DWS-native: function StateMachineLibraryGetOrAdd(const filename: String): Integer */

int __stdcall StateMachineLibraryGetOrAdd(char *filename)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0056a838(*(undefined4 *)&pDVar1->submanager->field_0x4c,filename);
  return iVar2;
}


// --- StateMachineLibraryGetOrAddExt  @006c3b54  body=82  c=0/4 ---
//   callees: FUN_0056a838, FUN_00863a64, FUN_00863d4c, GetDMScriptRoot


/* DWS-native: function StateMachineLibraryGetOrAddExt(const filename: String; const compile:
   Boolean; const compilestate: String): Integer */

int __stdcall StateMachineLibraryGetOrAddExt(char *filename,bool compile,char *compilestate)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  int *piVar3;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0056a838(*(undefined4 *)&pDVar1->submanager->field_0x4c,filename);
  if (iVar2 != 0 && compile) {
    if (compilestate == (char *)0x0) {
      FUN_00863a64(iVar2);
    }
    else {
      piVar3 = (int *)FUN_00863d4c(iVar2,compilestate);
      if ((piVar3 != (int *)0x0) && (*(char *)((int)piVar3 + 0x11) == '\0')) {
        (**(code **)(*piVar3 + 0x20))();
      }
    }
  }
  return iVar2;
}


// --- StateMachineLibraryInstrMD5Checksum  @006c3fe0  body=23  c=0/2 ---
//   callees: FUN_00718068, GetDMScriptRoot


/* DWS-native: function StateMachineLibraryInstrMD5Checksum(): string */

char * __stdcall StateMachineLibraryInstrMD5Checksum(void)

{
  DMScriptRoot *pDVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00718068(pDVar1->submanager,in_stack_00000004);
  return pcVar2;
}


// --- StateMachineLibraryInstrSize  @006c4010  body=14  c=0/2 ---
//   callees: FUN_007181f0, GetDMScriptRoot


/* DWS-native: function StateMachineLibraryInstrSize(): Integer */

int __stdcall StateMachineLibraryInstrSize(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_007181f0(pDVar1->submanager);
  return iVar2;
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
//   callees: FUN_0056a8a0, FUN_0056a934, FUN_00707ddc, FUN_008639fc, GetDMScriptRoot, _StateMachine_GetStateByIndex, _StateMachine_GetStateCount


/* DWS-native: procedure StateMachineLoadGlobal() */

void __stdcall StateMachineLoadGlobal(void)

{
  undefined4 uVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  undefined *puVar4;
  int iVar5;
  int iVar6;
  int *piVar7;
  int iVar8;
  int local_14;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0056a934(*(undefined4 *)&pDVar2->submanager->field_0x4c);
  if (-1 < iVar3 + -1) {
    local_14 = 0;
    do {
      pDVar2 = GetDMScriptRoot();
      puVar4 = (undefined *)FUN_0056a8a0(*(undefined4 *)&pDVar2->submanager->field_0x4c,local_14);
      pDVar2 = GetDMScriptRoot();
      if (puVar4 == pDVar2->exec_context) {
        iVar5 = _StateMachine_GetStateCount(puVar4);
        if (-1 < iVar5 + -1) {
          iVar8 = 0;
          do {
            iVar6 = _StateMachine_GetStateByIndex(puVar4,iVar8);
            pDVar2 = GetDMScriptRoot();
            if (iVar6 != *(int *)(pDVar2->exec_context + 8)) {
              piVar7 = (int *)_StateMachine_GetStateByIndex(puVar4,iVar8);
              (**(code **)(*piVar7 + 0x1c))();
            }
            iVar8 = iVar8 + 1;
            iVar5 = iVar5 + -1;
          } while (iVar5 != 0);
        }
      }
      else {
        FUN_008639fc(puVar4);
      }
      local_14 = local_14 + 1;
      iVar3 = iVar3 + -1;
    } while (iVar3 != 0);
  }
  pDVar2 = GetDMScriptRoot();
  uVar1 = *(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x148);
  pDVar2 = GetDMScriptRoot();
  FUN_00707ddc(pDVar2,uVar1,1);
  return;
}


// --- StateMachineRegisterUnitsToLog  @006c4660  body=462  c=0/16 ---
//   callees: FUN_00405780, FUN_00519424, FUN_0051944c, FUN_0051fcfc, FUN_0052008c, FUN_005200b4, FUN_005200c8, FUN_005200f0, ... +8 more


/* DWS-native: procedure StateMachineRegisterUnitsToLog(funcs, consts, vars, types: Boolean) */

void __stdcall StateMachineRegisterUnitsToLog(bool funcs,bool consts,bool vars,bool types)

{
  TCollection_Internal *self;
  DMScriptRoot *value;
  undefined *puVar1;
  int *piVar2;
  int iVar3;
  undefined4 unaff_ESI;
  int iVar4;
  undefined4 *in_FS_OFFSET;
  char *local_48;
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
  iVar3 = 8;
  do {
    iVar3 = iVar3 + -1;
  } while (iVar3 != 0);
  local_24 = &LAB_006c482e;
  local_28 = *in_FS_OFFSET;
  *in_FS_OFFSET = &local_28;
  local_2c = (char *)0x1;
  local_30 = 0x6c4691;
  self = (TCollection_Internal *)FUN_0051fcfc(&PTR_FUN_0051eb58,1,0);
  local_2c = (char *)0x6c4699;
  value = GetDMScriptRoot();
  local_2c = (char *)0x6c46a3;
  _Collection_Add(self,(undefined *)value);
  local_10 = self->count;
  if (-1 < local_10 + -1) {
    local_8 = 0;
    do {
      local_2c = (char *)0x6c46c8;
      puVar1 = _Collection_GetItem(self,local_8);
      local_2c = "---- ";
      local_30 = *(undefined4 *)(puVar1 + 4);
      local_34 = " ----";
      local_38 = 0x6c46e4;
      FUN_00405780(&stack0xffffffe8,3);
      local_2c = (char *)0x6c46ef;
      FUN_008ce9bc(unaff_ESI,&stack0xffffffec);
      if (funcs) {
        local_2c = (char *)0x6c4702;
        FUN_008ce9bc("---- Function ----",&stack0xffffffe4);
        local_2c = (char *)0x6c4709;
        iVar3 = FUN_005200b4(puVar1);
        if (-1 < iVar3 + -1) {
          iVar4 = 0;
          do {
            local_2c = (char *)0x6c471c;
            piVar2 = (int *)FUN_0052008c(puVar1,iVar4);
            local_2c = (char *)0x6c4724;
            (**(code **)(*piVar2 + 0x1c))(piVar2,&local_24);
            local_2c = (char *)0x6c472f;
            FUN_008ce9bc(local_24,&local_20);
            iVar4 = iVar4 + 1;
            iVar3 = iVar3 + -1;
          } while (iVar3 != 0);
        }
      }
      if (consts) {
        local_2c = (char *)0x6c4746;
        FUN_008ce9bc("---- Constants ----",&local_28);
        local_2c = (char *)0x6c474d;
        iVar3 = FUN_005200f0(puVar1);
        if (-1 < iVar3 + -1) {
          iVar4 = 0;
          do {
            local_2c = (char *)0x6c4760;
            piVar2 = (int *)FUN_005200c8(puVar1,iVar4);
            local_2c = (char *)0x6c4768;
            (**(code **)(*piVar2 + 0x1c))(piVar2,&local_30);
            local_2c = (char *)0x6c4773;
            FUN_008ce9bc(local_30,&local_2c);
            iVar4 = iVar4 + 1;
            iVar3 = iVar3 + -1;
          } while (iVar3 != 0);
        }
      }
      if (vars) {
        local_2c = (char *)0x6c478a;
        FUN_008ce9bc("---- Variables ----",&local_34);
        local_2c = (char *)0x6c4791;
        iVar3 = FUN_0051944c(puVar1);
        if (-1 < iVar3 + -1) {
          iVar4 = 0;
          do {
            local_2c = (char *)0x6c47a4;
            piVar2 = (int *)FUN_00519424(puVar1,iVar4);
            local_2c = (char *)0x6c47ac;
            (**(code **)(*piVar2 + 0x1c))(piVar2,&local_3c);
            local_2c = (char *)0x6c47b7;
            FUN_008ce9bc(local_3c,&local_38);
            iVar4 = iVar4 + 1;
            iVar3 = iVar3 + -1;
          } while (iVar3 != 0);
        }
      }
      if (types) {
        local_2c = (char *)0x6c47ce;
        FUN_008ce9bc("---- Types ----",local_40);
        local_2c = (char *)0x6c47d5;
        iVar3 = FUN_0052012c(puVar1);
        if (-1 < iVar3 + -1) {
          iVar4 = 0;
          do {
            local_2c = (char *)0x6c47e8;
            piVar2 = (int *)FUN_00520104(puVar1,iVar4);
            local_2c = (char *)0x6c47f0;
            (**(code **)(*piVar2 + 0x1c))(piVar2,&local_48);
            local_2c = (char *)0x6c47fb;
            FUN_008ce9bc(local_48,local_44);
            iVar4 = iVar4 + 1;
            iVar3 = iVar3 + -1;
          } while (iVar3 != 0);
        }
      }
      local_8 = local_8 + 1;
      local_10 = local_10 + -1;
    } while (local_10 != 0);
  }
  local_2c = (char *)0x6c4813;
  _TObject_Free((undefined *)self);
  *in_FS_OFFSET = local_28;
  local_20 = &LAB_006c4835;
  local_24 = (undefined1 *)0x6c482d;
  _System_LStrArrayClr(&local_48,0xe);
  return;
}


// --- StateMachineReloadGUI  @006c48fc  body=255  c=0/9 ---
//   callees: FUN_0076b7cc, FUN_00862740, FUN_00862854, GetDMScriptRoot, GetGUIRoot, _StateMachine_GetStateByIndex, _StateMachine_GetStateCount, _System_LStrArrayClr, ... +1 more


/* DWS-native: procedure StateMachineReloadGUI */

void __stdcall StateMachineReloadGUI(void)

{
  char *pcVar1;
  undefined *obj;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  int iVar4;
  int iVar5;
  undefined4 uVar6;
  int *piVar7;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_24;
  undefined1 *puStack_20;
  undefined1 *puStack_1c;
  char *local_c;
  undefined4 local_8;
  
  puStack_1c = &stack0xfffffffc;
  local_8 = 0;
  local_c = (char *)0x0;
  puStack_20 = &LAB_006c49fb;
  uStack_24 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_24;
  obj = (undefined *)FUN_00862740(&DAT_008624a8,1);
  pDVar2 = GetDMScriptRoot();
  puVar3 = GetGUIRoot((undefined *)pDVar2->submanager);
  FUN_0076b7cc(puVar3,&local_8);
  FUN_00862854(obj,local_8);
  iVar4 = _StateMachine_GetStateCount(obj);
  pDVar2 = GetDMScriptRoot();
  puVar3 = GetGUIRoot((undefined *)pDVar2->submanager);
  iVar5 = _StateMachine_GetStateCount(*(undefined4 *)(puVar3 + 0x2c0));
  if (iVar4 == iVar5) {
    iVar4 = _StateMachine_GetStateCount(obj);
    if (-1 < iVar4 + -1) {
      iVar5 = 0;
      do {
        uVar6 = _StateMachine_GetStateByIndex(obj,iVar5);
        pDVar2 = GetDMScriptRoot();
        puVar3 = GetGUIRoot((undefined *)pDVar2->submanager);
        piVar7 = (int *)_StateMachine_GetStateByIndex(*(undefined4 *)(puVar3 + 0x2c0),iVar5);
        (**(code **)(*piVar7 + 4))(piVar7,uVar6);
        iVar5 = iVar5 + 1;
        iVar4 = iVar4 + -1;
      } while (iVar4 != 0);
    }
  }
  else {
    pDVar2 = GetDMScriptRoot();
    puVar3 = GetGUIRoot((undefined *)pDVar2->submanager);
    FUN_0076b7cc(puVar3,&local_c);
    pcVar1 = local_c;
    pDVar2 = GetDMScriptRoot();
    puVar3 = GetGUIRoot((undefined *)pDVar2->submanager);
    FUN_00862854(*(undefined4 *)(puVar3 + 0x2c0),pcVar1);
  }
  _TObject_Free(obj);
  *in_FS_OFFSET = uStack_24;
  puStack_1c = &LAB_006c4a02;
  puStack_20 = (undefined1 *)0x6c49fa;
  _System_LStrArrayClr(&local_c,2);
  return;
}


// --- StateMachineReloadGlobal  @006c422c  body=178  c=0/7 ---
//   callees: FUN_0056a8a0, FUN_0056a934, FUN_00707ddc, FUN_008639fc, GetDMScriptRoot, _StateMachine_GetStateByIndex, _StateMachine_GetStateCount


/* DWS-native: procedure StateMachineReloadGlobal() */

void __stdcall StateMachineReloadGlobal(void)

{
  undefined4 uVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  undefined *puVar4;
  int iVar5;
  int iVar6;
  int *piVar7;
  int iVar8;
  int local_14;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0056a934(*(undefined4 *)&pDVar2->submanager->field_0x4c);
  if (-1 < iVar3 + -1) {
    local_14 = 0;
    do {
      pDVar2 = GetDMScriptRoot();
      puVar4 = (undefined *)FUN_0056a8a0(*(undefined4 *)&pDVar2->submanager->field_0x4c,local_14);
      pDVar2 = GetDMScriptRoot();
      if (puVar4 == pDVar2->exec_context) {
        iVar5 = _StateMachine_GetStateCount(puVar4);
        if (-1 < iVar5 + -1) {
          iVar8 = 0;
          do {
            iVar6 = _StateMachine_GetStateByIndex(puVar4,iVar8);
            pDVar2 = GetDMScriptRoot();
            if (iVar6 != *(int *)(pDVar2->exec_context + 8)) {
              piVar7 = (int *)_StateMachine_GetStateByIndex(puVar4,iVar8);
              (**(code **)(*piVar7 + 0x1c))();
            }
            iVar8 = iVar8 + 1;
            iVar5 = iVar5 + -1;
          } while (iVar5 != 0);
        }
      }
      else {
        FUN_008639fc(puVar4);
      }
      local_14 = local_14 + 1;
      iVar3 = iVar3 + -1;
    } while (iVar3 != 0);
  }
  pDVar2 = GetDMScriptRoot();
  uVar1 = *(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x148);
  pDVar2 = GetDMScriptRoot();
  FUN_00707ddc(pDVar2,uVar1,1);
  return;
}


// --- StateMachineReloadLibrary  @006c48e8  body=17  c=0/2 ---
//   callees: FUN_0056aa68, GetDMScriptRoot


/* DWS-native: procedure StateMachineReloadLibrary */

void __stdcall StateMachineReloadLibrary(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_0056aa68(*(undefined4 *)&pDVar1->submanager->field_0x4c);
  return;
}


// --- StateMachineReloadScript  @006c48cc  body=26  c=0/2 ---
//   callees: FUN_0056aa4c, GetDMScriptRoot


/* DWS-native: procedure StateMachineReloadScript(const filescript: String) */

void __stdcall StateMachineReloadScript(char *filescript)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_0056aa4c(*(undefined4 *)&pDVar1->submanager->field_0x4c,filescript);
  return;
}


// --- StateMachineSetArgDataByInd  @006c4fbc  body=77  c=0/5 ---
//   callees: FUN_00866bb4, FUN_00866d3c, GetDMScriptRoot, ValidateStateMachineHandle, _System_MoveMem


/* DWS-native: procedure StateMachineSetArgDataByInd(const smhnd, argind: Integer; data: Pointer) */

void __stdcall StateMachineSetArgDataByInd(int smhnd,int argind,undefined *data)

{
  DMScriptRoot *root;
  TStateMachine *pTVar1;
  int iVar2;
  undefined4 uVar3;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateStateMachineHandle((undefined *)root,smhnd);
  if ((pTVar1 != (TStateMachine *)0x0) && (*(int *)&pTVar1->field_0x1c != 0)) {
    iVar2 = FUN_00866d3c(*(undefined4 *)&pTVar1->field_0x1c,argind);
    if (iVar2 != 0) {
      uVar3 = FUN_00866bb4(*(undefined4 *)&pTVar1->field_0x1c,argind);
      _System_MoveMem(data,uVar3,*(undefined4 *)(iVar2 + 8));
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
  DMScriptRoot *root;
  TStateMachine *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateStateMachineHandle((undefined *)root,handle);
  if (pTVar1 != (TStateMachine *)0x0) {
    FUN_0086444c(pTVar1,index,value);
  }
  return;
}


// --- StateMachineSetBoolValueByName  @006c3d58  body=35  c=0/3 ---
//   callees: FUN_008641d8, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: procedure StateMachineSetBoolValueByName(const handle: Integer; const name: String;
   value: Boolean) */

void __stdcall StateMachineSetBoolValueByName(int handle,char *name,bool value)

{
  DMScriptRoot *root;
  TStateMachine *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateStateMachineHandle((undefined *)root,handle);
  if (pTVar1 != (TStateMachine *)0x0) {
    FUN_008641d8(pTVar1,name,value);
  }
  return;
}


// --- StateMachineSetFloatValueByIndex  @006c3e08  body=35  c=0/3 ---
//   callees: FUN_0086429c, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: procedure StateMachineSetFloatValueByIndex(const handle: Integer; const index:
   Integer; value: Float) */

void __stdcall StateMachineSetFloatValueByIndex(int handle,int index,float value)

{
  DMScriptRoot *root;
  TStateMachine *pTVar1;
  undefined4 extraout_ECX;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateStateMachineHandle((undefined *)root,handle);
  if (pTVar1 != (TStateMachine *)0x0) {
    FUN_0086429c(pTVar1,index,extraout_ECX,value);
  }
  return;
}


// --- StateMachineSetFloatValueByName  @006c3cc8  body=35  c=0/3 ---
//   callees: FUN_00864040, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: procedure StateMachineSetFloatValueByName(const handle: Integer; const name: String;
   value: Float) */

void __stdcall StateMachineSetFloatValueByName(int handle,char *name,float value)

{
  DMScriptRoot *root;
  TStateMachine *pTVar1;
  undefined4 extraout_ECX;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateStateMachineHandle((undefined *)root,handle);
  if (pTVar1 != (TStateMachine *)0x0) {
    FUN_00864040(pTVar1,name,extraout_ECX,value);
  }
  return;
}


// --- StateMachineSetIntValueByIndex  @006c3e50  body=35  c=0/3 ---
//   callees: FUN_00864350, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: procedure StateMachineSetIntValueByIndex(const handle: Integer; const index: Integer;
   value: Integer) */

void __stdcall StateMachineSetIntValueByIndex(int handle,int index,int value)

{
  DMScriptRoot *root;
  TStateMachine *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateStateMachineHandle((undefined *)root,handle);
  if (pTVar1 != (TStateMachine *)0x0) {
    FUN_00864350(pTVar1,index,value);
  }
  return;
}


// --- StateMachineSetIntValueByName  @006c3d10  body=35  c=0/3 ---
//   callees: FUN_008640f4, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: procedure StateMachineSetIntValueByName(const handle: Integer; const name: String;
   value: Integer) */

void __stdcall StateMachineSetIntValueByName(int handle,char *name,int value)

{
  DMScriptRoot *root;
  TStateMachine *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateStateMachineHandle((undefined *)root,handle);
  if (pTVar1 != (TStateMachine *)0x0) {
    FUN_008640f4(pTVar1,name,value);
  }
  return;
}


// --- StateMachineSetNameByIndex  @006c3f38  body=35  c=0/3 ---
//   callees: FUN_008644a0, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: procedure StateMachineSetNameByIndex(const handle: Integer; const index: Integer;
   const name: String) */

void __stdcall StateMachineSetNameByIndex(int handle,int index,char *name)

{
  DMScriptRoot *root;
  TStateMachine *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateStateMachineHandle((undefined *)root,handle);
  if (pTVar1 != (TStateMachine *)0x0) {
    FUN_008644a0(pTVar1,index,name);
  }
  return;
}


// --- StateMachineSetValueByIndex  @006c3db4  body=35  c=0/3 ---
//   callees: FUN_0086422c, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: procedure StateMachineSetValueByIndex(const handle: Integer; const index: Integer;
   const value: String) */

void __stdcall StateMachineSetValueByIndex(int handle,int index,char *value)

{
  DMScriptRoot *root;
  TStateMachine *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateStateMachineHandle((undefined *)root,handle);
  if (pTVar1 != (TStateMachine *)0x0) {
    FUN_0086422c(pTVar1,index,value);
  }
  return;
}


// --- StateMachineSetValueByName  @006c3c74  body=35  c=0/3 ---
//   callees: FUN_00863fd0, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: procedure StateMachineSetValueByName(const handle: Integer; const name: String; const
   value: String) */

void __stdcall StateMachineSetValueByName(int handle,char *name,char *value)

{
  DMScriptRoot *root;
  TStateMachine *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateStateMachineHandle((undefined *)root,handle);
  if (pTVar1 != (TStateMachine *)0x0) {
    FUN_00863fd0(pTVar1,name,value);
  }
  return;
}


// --- StateMachineSetVarsCount  @006c3f5c  body=32  c=0/3 ---
//   callees: FUN_008644b8, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: procedure StateMachineSetVarsCount(const handle: Integer; const count: Integer) */

void __stdcall StateMachineSetVarsCount(int handle,int count)

{
  DMScriptRoot *root;
  TStateMachine *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateStateMachineHandle((undefined *)root,handle);
  if (pTVar1 != (TStateMachine *)0x0) {
    FUN_008644b8(pTVar1,count);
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
  _System_LStrAsg((char **)(iVar1 + 8),state);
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
    _System_LStrAsg((char **)(iVar1 + 8),state);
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
  DMScriptRoot *root;
  TStateMachine *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateStateMachineHandle((undefined *)root,handle);
  if (pTVar1 != (TStateMachine *)0x0) {
    FUN_00863a38(pTVar1,state);
  }
  return;
}


