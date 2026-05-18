// =============================================================== //
// Bucket: state/_misc
// Functions: 13
// =============================================================== //
//
// Table of contents:
//   GetStateOwnerStateMachineHandle                              @ 006c52b4  body=39, c=0/3
//   SetStateOnCameraDistance                                     @ 0067b768  body=33, c=0/3
//   SetStateOnCameraRotate                                       @ 0067b744  body=33, c=0/3
//   StateDirectExecuteByHnd                                      @ 006c4dd0  body=54, c=0/3
//   StateDirectExecuteTagByHnd                                   @ 006c4e08  body=57, c=0/3
//   StateExecuteByHnd                                            @ 006c4d5c  body=54, c=0/3
//   StateExecuteTagByHnd                                         @ 006c4d94  body=57, c=0/3
//   StateGetArgDataByInd                                         @ 006c51c4  body=106, c=0/5
//   StateGetArgIndByKey                                          @ 006c5030  body=39, c=0/3
//   StateGetArgInfoByInd                                         @ 006c50e8  body=218, c=0/7
//   StateGetArgKeyByInd                                          @ 006c5058  body=141, c=0/7
//   StateGetArgsCount                                            @ 006c500c  body=33, c=0/3
//   StateSetArgDataByInd                                         @ 006c5230  body=129, c=0/7
//
// =============================================================== //

// --- GetStateOwnerStateMachineHandle  @006c52b4  body=39  c=0/3 ---
//   callees: FUN_00706048, FUN_008647a0, GetDMScriptRoot


/* DWS-native: function GetStateOwnerStateMachineHandle(const statehnd: Integer): Integer */

int __stdcall GetStateOwnerStateMachineHandle(int statehnd)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706048(pDVar1,statehnd);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_008647a0(iVar2);
  }
  return iVar2;
}


// --- SetStateOnCameraDistance  @0067b768  body=33  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: procedure SetStateOnCameraDistance(const state: String) */

void __stdcall SetStateOnCameraDistance(char *state)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg((char **)(puVar2 + 0x314),state);
  return;
}


// --- SetStateOnCameraRotate  @0067b744  body=33  c=0/3 ---
//   callees: GetDMScriptRoot, GetGUIRoot, _System_LStrAsg


/* DWS-native: procedure SetStateOnCameraRotate(const state: String) */

void __stdcall SetStateOnCameraRotate(char *state)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  _System_LStrAsg((char **)(puVar2 + 0x310),state);
  return;
}


// --- StateDirectExecuteByHnd  @006c4dd0  body=54  c=0/3 ---
//   callees: FUN_00706048, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: procedure StateDirectExecuteByHnd(const smhnd, statehnd: Integer) */

void __stdcall StateDirectExecuteByHnd(int smhnd,int statehnd)

{
  DMScriptRoot *pDVar1;
  int *piVar2;
  TStateMachine *pTVar3;
  
  pDVar1 = GetDMScriptRoot();
  piVar2 = (int *)FUN_00706048(pDVar1,statehnd);
  if (piVar2 != (int *)0x0) {
    pDVar1 = GetDMScriptRoot();
    pTVar3 = ValidateStateMachineHandle((undefined *)pDVar1,smhnd);
    if (pTVar3 != (TStateMachine *)0x0) {
      (**(code **)(*piVar2 + 0x14))(piVar2,pTVar3);
    }
  }
  return;
}


// --- StateDirectExecuteTagByHnd  @006c4e08  body=57  c=0/3 ---
//   callees: FUN_00706048, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: procedure StateDirectExecuteTagByHnd(const smhnd, statehnd, taghandle: Integer) */

void __stdcall StateDirectExecuteTagByHnd(int smhnd,int statehnd,int taghandle)

{
  DMScriptRoot *pDVar1;
  int *piVar2;
  TStateMachine *pTVar3;
  
  pDVar1 = GetDMScriptRoot();
  piVar2 = (int *)FUN_00706048(pDVar1,statehnd);
  if (piVar2 != (int *)0x0) {
    pDVar1 = GetDMScriptRoot();
    pTVar3 = ValidateStateMachineHandle((undefined *)pDVar1,smhnd);
    if (pTVar3 != (TStateMachine *)0x0) {
      (**(code **)(*piVar2 + 0x18))(piVar2,pTVar3,taghandle);
    }
  }
  return;
}


// --- StateExecuteByHnd  @006c4d5c  body=54  c=0/3 ---
//   callees: FUN_00706048, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: procedure StateExecuteByHnd(const smhnd, statehnd: Integer) */

void __stdcall StateExecuteByHnd(int smhnd,int statehnd)

{
  DMScriptRoot *pDVar1;
  int *piVar2;
  TStateMachine *pTVar3;
  
  pDVar1 = GetDMScriptRoot();
  piVar2 = (int *)FUN_00706048(pDVar1,statehnd);
  if (piVar2 != (int *)0x0) {
    pDVar1 = GetDMScriptRoot();
    pTVar3 = ValidateStateMachineHandle((undefined *)pDVar1,smhnd);
    if (pTVar3 != (TStateMachine *)0x0) {
      (**(code **)(*piVar2 + 0xc))(piVar2,pTVar3);
    }
  }
  return;
}


// --- StateExecuteTagByHnd  @006c4d94  body=57  c=0/3 ---
//   callees: FUN_00706048, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: procedure StateExecuteTagByHnd(const smhnd, statehnd, taghandle: Integer) */

void __stdcall StateExecuteTagByHnd(int smhnd,int statehnd,int taghandle)

{
  DMScriptRoot *pDVar1;
  int *piVar2;
  TStateMachine *pTVar3;
  
  pDVar1 = GetDMScriptRoot();
  piVar2 = (int *)FUN_00706048(pDVar1,statehnd);
  if (piVar2 != (int *)0x0) {
    pDVar1 = GetDMScriptRoot();
    pTVar3 = ValidateStateMachineHandle((undefined *)pDVar1,smhnd);
    if (pTVar3 != (TStateMachine *)0x0) {
      (**(code **)(*piVar2 + 0x10))(piVar2,pTVar3,taghandle);
    }
  }
  return;
}


// --- StateGetArgDataByInd  @006c51c4  body=106  c=0/5 ---
//   callees: FUN_004aa618, FUN_00706048, FUN_00866b98, GetDMScriptRoot, ValidateStateMachineHandle


/* DWS-native: function StateGetArgDataByInd(const smhnd, statehnd, argind: Integer): Pointer */

undefined * __stdcall StateGetArgDataByInd(int smhnd,int statehnd,int argind)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  TStateMachine *pTVar3;
  undefined4 uVar4;
  undefined *puVar5;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706048(pDVar1,statehnd);
  if (iVar2 == 0) {
    puVar5 = (undefined *)0x0;
  }
  else {
    pDVar1 = GetDMScriptRoot();
    pTVar3 = ValidateStateMachineHandle((undefined *)pDVar1,smhnd);
    if ((((pTVar3 == (TStateMachine *)0x0) || (*(int *)&pTVar3->field_0x1c == 0)) ||
        (*(int *)(iVar2 + 0x2c) == 0)) ||
       ((argind < 0 || (*(int *)(*(int *)(iVar2 + 0x2c) + 8) <= argind)))) {
      puVar5 = (undefined *)0x0;
    }
    else {
      uVar4 = FUN_004aa618(*(undefined4 *)(iVar2 + 0x2c),argind);
      puVar5 = (undefined *)FUN_00866b98(*(undefined4 *)&pTVar3->field_0x1c,uVar4);
    }
  }
  return puVar5;
}


// --- StateGetArgIndByKey  @006c5030  body=39  c=0/3 ---
//   callees: FUN_00706048, FUN_008651f4, GetDMScriptRoot


/* DWS-native: function StateGetArgIndByKey(const statehnd: Integer; const key: String; const size:
   Integer): Integer */

int __stdcall StateGetArgIndByKey(int statehnd,char *key,int size)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706048(pDVar1,statehnd);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_008651f4(iVar2,key,size);
  }
  return iVar2;
}


// --- StateGetArgInfoByInd  @006c50e8  body=218  c=0/7 ---
//   callees: FUN_004aa618, FUN_00706048, FUN_008647a0, FUN_00866d3c, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: procedure StateGetArgInfoByInd(const statehnd, argind: Integer; var key: String; var
   size: Integer; var typ: String; var enbl: Boolean) */

void __stdcall
StateGetArgInfoByInd(int statehnd,int argind,char **key,int *size,char **typ,bool *enbl)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706048(pDVar1,statehnd);
  if ((((iVar2 != 0) && (iVar3 = FUN_008647a0(iVar2), iVar3 != 0)) &&
      (iVar3 = FUN_008647a0(iVar2), *(int *)(iVar3 + 0x1c) != 0)) &&
     (((*(int *)(iVar2 + 0x2c) != 0 && (-1 < argind)) &&
      (argind < *(int *)(*(int *)(iVar2 + 0x2c) + 8))))) {
    uVar4 = FUN_004aa618(*(undefined4 *)(iVar2 + 0x2c),argind);
    iVar2 = FUN_008647a0(iVar2);
    iVar2 = FUN_00866d3c(*(undefined4 *)(iVar2 + 0x1c),uVar4);
    if (iVar2 != 0) {
      _System_LStrAsg(key,*(char **)(iVar2 + 4));
      *size = *(int *)(iVar2 + 8);
      _System_LStrAsg(typ,*(char **)(iVar2 + 0x10));
      *enbl = *(bool *)(iVar2 + 0xc);
      return;
    }
    _System_LStrClr(key);
    *size = 0;
    _System_LStrClr(typ);
    *enbl = false;
    return;
  }
  _System_LStrClr(key);
  *size = 0;
  _System_LStrClr(typ);
  *enbl = false;
  return;
}


// --- StateGetArgKeyByInd  @006c5058  body=141  c=0/7 ---
//   callees: FUN_004aa618, FUN_00706048, FUN_008647a0, FUN_00866d3c, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function StateGetArgKeyByInd(const statehnd, argind: Integer): String */

char * __stdcall StateGetArgKeyByInd(int statehnd,int argind)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  char *pcVar5;
  int in_stack_0000000c;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706048(pDVar1,argind);
  if ((((iVar2 != 0) && (iVar3 = FUN_008647a0(iVar2), iVar3 != 0)) &&
      (iVar3 = FUN_008647a0(iVar2), *(int *)(iVar3 + 0x1c) != 0)) &&
     (((*(int *)(iVar2 + 0x2c) != 0 && (-1 < in_stack_0000000c)) &&
      (in_stack_0000000c < *(int *)(*(int *)(iVar2 + 0x2c) + 8))))) {
    uVar4 = FUN_004aa618(*(undefined4 *)(iVar2 + 0x2c),in_stack_0000000c);
    iVar2 = FUN_008647a0(iVar2);
    iVar2 = FUN_00866d3c(*(undefined4 *)(iVar2 + 0x1c),uVar4);
    if (iVar2 != 0) {
      _System_LStrAsg((char **)statehnd,*(char **)(iVar2 + 4));
      return (char *)statehnd;
    }
    pcVar5 = _System_LStrClr((char **)statehnd);
    return pcVar5;
  }
  pcVar5 = _System_LStrClr((char **)statehnd);
  return pcVar5;
}


// --- StateGetArgsCount  @006c500c  body=33  c=0/3 ---
//   callees: FUN_00706048, FUN_008650d0, GetDMScriptRoot


/* DWS-native: function StateGetArgsCount(const statehnd: Integer): Integer */

int __stdcall StateGetArgsCount(int statehnd)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706048(pDVar1,statehnd);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_008650d0();
  }
  return iVar2;
}


// --- StateSetArgDataByInd  @006c5230  body=129  c=0/7 ---
//   callees: FUN_004aa618, FUN_00706048, FUN_00866bb4, FUN_00866d3c, GetDMScriptRoot, ValidateStateMachineHandle, _System_MoveMem


/* DWS-native: procedure StateSetArgDataByInd(const smhnd, statehnd, argind: Integer; data: Pointer)
    */

void __stdcall StateSetArgDataByInd(int smhnd,int statehnd,int argind,undefined *data)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  TStateMachine *pTVar3;
  undefined4 uVar4;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706048(pDVar1,statehnd);
  if (iVar2 != 0) {
    pDVar1 = GetDMScriptRoot();
    pTVar3 = ValidateStateMachineHandle((undefined *)pDVar1,smhnd);
    if ((((pTVar3 != (TStateMachine *)0x0) && (*(int *)&pTVar3->field_0x1c != 0)) &&
        (*(int *)(iVar2 + 0x2c) != 0)) &&
       ((-1 < argind && (argind < *(int *)(*(int *)(iVar2 + 0x2c) + 8))))) {
      uVar4 = FUN_004aa618(*(undefined4 *)(iVar2 + 0x2c),argind);
      iVar2 = FUN_00866d3c(*(undefined4 *)&pTVar3->field_0x1c,uVar4);
      if (iVar2 != 0) {
        uVar4 = FUN_00866bb4(*(undefined4 *)&pTVar3->field_0x1c,uVar4);
        _System_MoveMem(data,uVar4,*(undefined4 *)(iVar2 + 8));
      }
    }
  }
  return;
}


