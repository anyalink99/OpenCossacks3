// =============================================================== //
// Bucket: state/_misc
// Functions: 13
// =============================================================== //
//
// Table of contents:
//   GetStateOwnerStateMachineHandle                              @ 006c52b4  body=39, callers=0
//   SetStateOnCameraDistance                                     @ 0067b768  body=33, callers=0
//   SetStateOnCameraRotate                                       @ 0067b744  body=33, callers=0
//   StateDirectExecuteByHnd                                      @ 006c4dd0  body=54, callers=0
//   StateDirectExecuteTagByHnd                                   @ 006c4e08  body=57, callers=0
//   StateExecuteByHnd                                            @ 006c4d5c  body=54, callers=0
//   StateExecuteTagByHnd                                         @ 006c4d94  body=57, callers=0
//   StateGetArgDataByInd                                         @ 006c51c4  body=106, callers=0
//   StateGetArgIndByKey                                          @ 006c5030  body=39, callers=0
//   StateGetArgInfoByInd                                         @ 006c50e8  body=218, callers=0
//   StateGetArgKeyByInd                                          @ 006c5058  body=141, callers=0
//   StateGetArgsCount                                            @ 006c500c  body=33, callers=0
//   StateSetArgDataByInd                                         @ 006c5230  body=129, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006c52b4
// name:      GetStateOwnerStateMachineHandle
// signature: DWS-native: function GetStateOwnerStateMachineHandle(const statehnd: Integer): Integer
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00706048, FUN_008647a0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetStateOwnerStateMachineHandle(const statehnd: Integer): Integer */

int __stdcall GetStateOwnerStateMachineHandle(int statehnd)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706048(uVar1,statehnd);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_008647a0(iVar2);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      0067b768
// name:      SetStateOnCameraDistance
// signature: DWS-native: procedure SetStateOnCameraDistance(const state: String)
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetStateOnCameraDistance(const state: String) */

void __stdcall SetStateOnCameraDistance(char *state)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00405454(iVar1 + 0x314,state);
  return;
}


// ====================================================================== //
// addr:      0067b744
// name:      SetStateOnCameraRotate
// signature: DWS-native: procedure SetStateOnCameraRotate(const state: String)
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetStateOnCameraRotate(const state: String) */

void __stdcall SetStateOnCameraRotate(char *state)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00405454(iVar1 + 0x310,state);
  return;
}


// ====================================================================== //
// addr:      006c4dd0
// name:      StateDirectExecuteByHnd
// signature: DWS-native: procedure StateDirectExecuteByHnd(const smhnd, statehnd: Integer)
// body_size: 54
// callers (0): (none)
// callees (3): FUN_00706000, FUN_00706048, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure StateDirectExecuteByHnd(const smhnd, statehnd: Integer) */

void __stdcall StateDirectExecuteByHnd(int smhnd,int statehnd)

{
  undefined4 uVar1;
  int *piVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  piVar2 = (int *)FUN_00706048(uVar1,statehnd);
  if (piVar2 != (int *)0x0) {
    uVar1 = GetDMScriptRoot();
    iVar3 = FUN_00706000(uVar1,smhnd);
    if (iVar3 != 0) {
      (**(code **)(*piVar2 + 0x14))(piVar2,iVar3);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006c4e08
// name:      StateDirectExecuteTagByHnd
// signature: DWS-native: procedure StateDirectExecuteTagByHnd(const smhnd, statehnd, taghandle: Integer)
// body_size: 57
// callers (0): (none)
// callees (3): FUN_00706000, FUN_00706048, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure StateDirectExecuteTagByHnd(const smhnd, statehnd, taghandle: Integer) */

void __stdcall StateDirectExecuteTagByHnd(int smhnd,int statehnd,int taghandle)

{
  undefined4 uVar1;
  int *piVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  piVar2 = (int *)FUN_00706048(uVar1,statehnd);
  if (piVar2 != (int *)0x0) {
    uVar1 = GetDMScriptRoot();
    iVar3 = FUN_00706000(uVar1,smhnd);
    if (iVar3 != 0) {
      (**(code **)(*piVar2 + 0x18))(piVar2,iVar3,taghandle);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006c4d5c
// name:      StateExecuteByHnd
// signature: DWS-native: procedure StateExecuteByHnd(const smhnd, statehnd: Integer)
// body_size: 54
// callers (0): (none)
// callees (3): FUN_00706000, FUN_00706048, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure StateExecuteByHnd(const smhnd, statehnd: Integer) */

void __stdcall StateExecuteByHnd(int smhnd,int statehnd)

{
  undefined4 uVar1;
  int *piVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  piVar2 = (int *)FUN_00706048(uVar1,statehnd);
  if (piVar2 != (int *)0x0) {
    uVar1 = GetDMScriptRoot();
    iVar3 = FUN_00706000(uVar1,smhnd);
    if (iVar3 != 0) {
      (**(code **)(*piVar2 + 0xc))(piVar2,iVar3);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006c4d94
// name:      StateExecuteTagByHnd
// signature: DWS-native: procedure StateExecuteTagByHnd(const smhnd, statehnd, taghandle: Integer)
// body_size: 57
// callers (0): (none)
// callees (3): FUN_00706000, FUN_00706048, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure StateExecuteTagByHnd(const smhnd, statehnd, taghandle: Integer) */

void __stdcall StateExecuteTagByHnd(int smhnd,int statehnd,int taghandle)

{
  undefined4 uVar1;
  int *piVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  piVar2 = (int *)FUN_00706048(uVar1,statehnd);
  if (piVar2 != (int *)0x0) {
    uVar1 = GetDMScriptRoot();
    iVar3 = FUN_00706000(uVar1,smhnd);
    if (iVar3 != 0) {
      (**(code **)(*piVar2 + 0x10))(piVar2,iVar3,taghandle);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006c51c4
// name:      StateGetArgDataByInd
// signature: DWS-native: function StateGetArgDataByInd(const smhnd, statehnd, argind: Integer): Pointer
// body_size: 106
// callers (0): (none)
// callees (5): FUN_004aa618, FUN_00706000, FUN_00706048, FUN_00866b98, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateGetArgDataByInd(const smhnd, statehnd, argind: Integer): Pointer */

undefined * __stdcall StateGetArgDataByInd(int smhnd,int statehnd,int argind)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  undefined *puVar4;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706048(uVar1,statehnd);
  if (iVar2 == 0) {
    puVar4 = (undefined *)0x0;
  }
  else {
    uVar1 = GetDMScriptRoot();
    iVar3 = FUN_00706000(uVar1,smhnd);
    if ((((iVar3 == 0) || (*(int *)(iVar3 + 0x1c) == 0)) || (*(int *)(iVar2 + 0x2c) == 0)) ||
       ((argind < 0 || (*(int *)(*(int *)(iVar2 + 0x2c) + 8) <= argind)))) {
      puVar4 = (undefined *)0x0;
    }
    else {
      uVar1 = FUN_004aa618(*(undefined4 *)(iVar2 + 0x2c),argind);
      puVar4 = (undefined *)FUN_00866b98(*(undefined4 *)(iVar3 + 0x1c),uVar1);
    }
  }
  return puVar4;
}


// ====================================================================== //
// addr:      006c5030
// name:      StateGetArgIndByKey
// signature: DWS-native: function StateGetArgIndByKey(const statehnd: Integer; const key: String; const size: Integer): Integer
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00706048, FUN_008651f4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateGetArgIndByKey(const statehnd: Integer; const key: String; const size:
   Integer): Integer */

int __stdcall StateGetArgIndByKey(int statehnd,char *key,int size)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706048(uVar1,statehnd);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_008651f4(iVar2,key,size);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006c50e8
// name:      StateGetArgInfoByInd
// signature: DWS-native: procedure StateGetArgInfoByInd(const statehnd, argind: Integer; var key: String; var size: Integer; var typ: String; var enbl: Boolean)
// body_size: 218
// callers (0): (none)
// callees (7): FUN_00405400, FUN_00405454, FUN_004aa618, FUN_00706048, FUN_008647a0, FUN_00866d3c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure StateGetArgInfoByInd(const statehnd, argind: Integer; var key: String; var
   size: Integer; var typ: String; var enbl: Boolean) */

void __stdcall
StateGetArgInfoByInd(int statehnd,int argind,char **key,int *size,char **typ,bool *enbl)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706048(uVar1,statehnd);
  if ((((iVar2 != 0) && (iVar3 = FUN_008647a0(iVar2), iVar3 != 0)) &&
      (iVar3 = FUN_008647a0(iVar2), *(int *)(iVar3 + 0x1c) != 0)) &&
     (((*(int *)(iVar2 + 0x2c) != 0 && (-1 < argind)) &&
      (argind < *(int *)(*(int *)(iVar2 + 0x2c) + 8))))) {
    uVar1 = FUN_004aa618(*(undefined4 *)(iVar2 + 0x2c),argind);
    iVar2 = FUN_008647a0(iVar2);
    iVar2 = FUN_00866d3c(*(undefined4 *)(iVar2 + 0x1c),uVar1);
    if (iVar2 != 0) {
      FUN_00405454(key,*(undefined4 *)(iVar2 + 4));
      *size = *(int *)(iVar2 + 8);
      FUN_00405454(typ,*(undefined4 *)(iVar2 + 0x10));
      *enbl = *(bool *)(iVar2 + 0xc);
      return;
    }
    FUN_00405400(key);
    *size = 0;
    FUN_00405400(typ);
    *enbl = false;
    return;
  }
  FUN_00405400(key);
  *size = 0;
  FUN_00405400(typ);
  *enbl = false;
  return;
}


// ====================================================================== //
// addr:      006c5058
// name:      StateGetArgKeyByInd
// signature: DWS-native: function StateGetArgKeyByInd(const statehnd, argind: Integer): String
// body_size: 141
// callers (0): (none)
// callees (7): FUN_00405400, FUN_00405454, FUN_004aa618, FUN_00706048, FUN_008647a0, FUN_00866d3c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateGetArgKeyByInd(const statehnd, argind: Integer): String */

char * __stdcall StateGetArgKeyByInd(int statehnd,int argind)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  char *pcVar4;
  int in_stack_0000000c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706048(uVar1,argind);
  if ((((iVar2 != 0) && (iVar3 = FUN_008647a0(iVar2), iVar3 != 0)) &&
      (iVar3 = FUN_008647a0(iVar2), *(int *)(iVar3 + 0x1c) != 0)) &&
     (((*(int *)(iVar2 + 0x2c) != 0 && (-1 < in_stack_0000000c)) &&
      (in_stack_0000000c < *(int *)(*(int *)(iVar2 + 0x2c) + 8))))) {
    uVar1 = FUN_004aa618(*(undefined4 *)(iVar2 + 0x2c),in_stack_0000000c);
    iVar2 = FUN_008647a0(iVar2);
    iVar2 = FUN_00866d3c(*(undefined4 *)(iVar2 + 0x1c),uVar1);
    if (iVar2 != 0) {
      pcVar4 = (char *)FUN_00405454(statehnd,*(undefined4 *)(iVar2 + 4));
      return pcVar4;
    }
    pcVar4 = (char *)FUN_00405400(statehnd);
    return pcVar4;
  }
  pcVar4 = (char *)FUN_00405400(statehnd);
  return pcVar4;
}


// ====================================================================== //
// addr:      006c500c
// name:      StateGetArgsCount
// signature: DWS-native: function StateGetArgsCount(const statehnd: Integer): Integer
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00706048, FUN_008650d0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function StateGetArgsCount(const statehnd: Integer): Integer */

int __stdcall StateGetArgsCount(int statehnd)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706048(uVar1,statehnd);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_008650d0();
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006c5230
// name:      StateSetArgDataByInd
// signature: DWS-native: procedure StateSetArgDataByInd(const smhnd, statehnd, argind: Integer; data: Pointer)
// body_size: 129
// callers (0): (none)
// callees (7): FUN_00403104, FUN_004aa618, FUN_00706000, FUN_00706048, FUN_00866bb4, FUN_00866d3c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure StateSetArgDataByInd(const smhnd, statehnd, argind: Integer; data: Pointer)
    */

void __stdcall StateSetArgDataByInd(int smhnd,int statehnd,int argind,undefined *data)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706048(uVar1,statehnd);
  if (iVar2 != 0) {
    uVar1 = GetDMScriptRoot();
    iVar3 = FUN_00706000(uVar1,smhnd);
    if ((((iVar3 != 0) && (*(int *)(iVar3 + 0x1c) != 0)) && (*(int *)(iVar2 + 0x2c) != 0)) &&
       ((-1 < argind && (argind < *(int *)(*(int *)(iVar2 + 0x2c) + 8))))) {
      uVar1 = FUN_004aa618(*(undefined4 *)(iVar2 + 0x2c),argind);
      iVar2 = FUN_00866d3c(*(undefined4 *)(iVar3 + 0x1c),uVar1);
      if (iVar2 != 0) {
        uVar1 = FUN_00866bb4(*(undefined4 *)(iVar3 + 0x1c),uVar1);
        FUN_00403104(data,uVar1,*(undefined4 *)(iVar2 + 8));
      }
    }
  }
  return;
}


