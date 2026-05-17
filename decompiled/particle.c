// =============================================================== //
// Bucket: particle
// Functions: 11
// =============================================================== //
//
// Table of contents:
//   GetParticleCubeActiveByIndex                                 @ 006037dc  body=64, callers=0
//   GetParticleCubeActiveByName                                  @ 00603614  body=66, callers=0
//   GetParticleCubeIndexByName                                   @ 006036e0  body=59, callers=0
//   GetParticleCubeNameByIndex                                   @ 0060368c  body=83, callers=0
//   GetParticleCubeVisbleByIndex                                 @ 0060375c  body=63, callers=0
//   GetParticleCubeVisbleByName                                  @ 006035cc  body=63, callers=0
//   GetParticleCubesCount                                        @ 00603658  body=49, callers=0
//   SetParticleCubeActiveByIndex                                 @ 0060379c  body=63, callers=0
//   SetParticleCubeActiveByName                                  @ 0060360c  body=7, callers=0
//   SetParticleCubeVisbleByIndex                                 @ 0060371c  body=62, callers=0
//   SetParticleCubeVisbleByName                                  @ 0060358c  body=62, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006037dc
// name:      GetParticleCubeActiveByIndex
// signature: DWS-native: function GetParticleCubeActiveByIndex(index: Integer): Boolean
// body_size: 64
// callers (0): (none)
// callees (3): FUN_00596db0, FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetParticleCubeActiveByIndex(index: Integer): Boolean */

bool __stdcall GetParticleCubeActiveByIndex(int index)

{
  int iVar1;
  undefined1 unaff_BL;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 200) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    iVar1 = FUN_00596db0(*(undefined4 *)(iVar1 + 200),index);
    if (iVar1 != 0) {
      unaff_BL = *(undefined1 *)(iVar1 + 0xa4);
    }
  }
  return (bool)unaff_BL;
}


// ====================================================================== //
// addr:      00603614
// name:      GetParticleCubeActiveByName
// signature: DWS-native: function GetParticleCubeActiveByName(const name: String): Boolean
// body_size: 66
// callers (0): (none)
// callees (3): FUN_00596e48, FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetParticleCubeActiveByName(const name: String): Boolean */

bool __stdcall GetParticleCubeActiveByName(char *name)

{
  int iVar1;
  undefined1 uVar2;
  
  uVar2 = 0;
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 200) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    iVar1 = FUN_00596e48(*(undefined4 *)(iVar1 + 200),name);
    if (iVar1 != 0) {
      uVar2 = *(undefined1 *)(iVar1 + 0xa4);
    }
  }
  return (bool)uVar2;
}


// ====================================================================== //
// addr:      006036e0
// name:      GetParticleCubeIndexByName
// signature: DWS-native: function GetParticleCubeIndexByName(const name: String): Integer
// body_size: 59
// callers (0): (none)
// callees (3): FUN_00596dc4, FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetParticleCubeIndexByName(const name: String): Integer */

int __stdcall GetParticleCubeIndexByName(char *name)

{
  int iVar1;
  int iVar2;
  
  iVar2 = -1;
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 200) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    iVar2 = FUN_00596dc4(*(undefined4 *)(iVar1 + 200),name);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      0060368c
// name:      GetParticleCubeNameByIndex
// signature: DWS-native: function GetParticleCubeNameByIndex(index: Integer): String
// body_size: 83
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_00596db0, FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetParticleCubeNameByIndex(index: Integer): String */

char * __stdcall GetParticleCubeNameByIndex(int index)

{
  char *pcVar1;
  int iVar2;
  undefined4 in_stack_00000008;
  
  FUN_00405400(index);
  GetDMScriptRoot();
  pcVar1 = (char *)FUN_00705e08();
  if (*(int *)(pcVar1 + 200) != 0) {
    GetDMScriptRoot();
    iVar2 = FUN_00705e08();
    iVar2 = FUN_00596db0(*(undefined4 *)(iVar2 + 200),in_stack_00000008);
    pcVar1 = (char *)0x0;
    if (iVar2 != 0) {
      pcVar1 = (char *)FUN_00405454(index,*(undefined4 *)(iVar2 + 0xa0));
    }
  }
  return pcVar1;
}


// ====================================================================== //
// addr:      0060375c
// name:      GetParticleCubeVisbleByIndex
// signature: DWS-native: function GetParticleCubeVisbleByIndex(index: Integer): Boolean
// body_size: 63
// callers (0): (none)
// callees (3): FUN_00596db0, FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetParticleCubeVisbleByIndex(index: Integer): Boolean */

bool __stdcall GetParticleCubeVisbleByIndex(int index)

{
  int iVar1;
  undefined1 uVar2;
  
  uVar2 = 0;
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 200) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    iVar1 = FUN_00596db0(*(undefined4 *)(iVar1 + 200),index);
    if (iVar1 != 0) {
      uVar2 = *(undefined1 *)(iVar1 + 100);
    }
  }
  return (bool)uVar2;
}


// ====================================================================== //
// addr:      006035cc
// name:      GetParticleCubeVisbleByName
// signature: DWS-native: function GetParticleCubeVisbleByName(const name: String): Boolean
// body_size: 63
// callers (0): (none)
// callees (3): FUN_00596e48, FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetParticleCubeVisbleByName(const name: String): Boolean */

bool __stdcall GetParticleCubeVisbleByName(char *name)

{
  int iVar1;
  undefined1 uVar2;
  
  uVar2 = 0;
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 200) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    iVar1 = FUN_00596e48(*(undefined4 *)(iVar1 + 200),name);
    if (iVar1 != 0) {
      uVar2 = *(undefined1 *)(iVar1 + 100);
    }
  }
  return (bool)uVar2;
}


// ====================================================================== //
// addr:      00603658
// name:      GetParticleCubesCount
// signature: DWS-native: function GetParticleCubesCount(): Integer
// body_size: 49
// callers (0): (none)
// callees (3): FUN_00596ed4, FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetParticleCubesCount(): Integer */

int __stdcall GetParticleCubesCount(void)

{
  int iVar1;
  int iVar2;
  
  iVar2 = 0;
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 200) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    iVar2 = FUN_00596ed4(*(undefined4 *)(iVar1 + 200));
  }
  return iVar2;
}


// ====================================================================== //
// addr:      0060379c
// name:      SetParticleCubeActiveByIndex
// signature: DWS-native: procedure SetParticleCubeActiveByIndex(index: Integer; active: boolean)
// body_size: 63
// callers (0): (none)
// callees (3): FUN_00596db0, FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetParticleCubeActiveByIndex(index: Integer; active: boolean) */

void __stdcall SetParticleCubeActiveByIndex(int index,bool active)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 200) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    iVar1 = FUN_00596db0(*(undefined4 *)(iVar1 + 200),index);
    if (iVar1 != 0) {
      *(bool *)(iVar1 + 0xa4) = active;
    }
  }
  return;
}


// ====================================================================== //
// addr:      0060360c
// name:      SetParticleCubeActiveByName
// signature: DWS-native: procedure SetParticleCubeActiveByName(const name: String; active: boolean)
// body_size: 7
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure SetParticleCubeActiveByName(const name: String; active: boolean) */

void __stdcall SetParticleCubeActiveByName(char *name,bool active)

{
  return;
}


// ====================================================================== //
// addr:      0060371c
// name:      SetParticleCubeVisbleByIndex
// signature: DWS-native: procedure SetParticleCubeVisbleByIndex(index: Integer; visible: boolean)
// body_size: 62
// callers (0): (none)
// callees (3): FUN_00596db0, FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetParticleCubeVisbleByIndex(index: Integer; visible: boolean) */

void __stdcall SetParticleCubeVisbleByIndex(int index,bool visible)

{
  int iVar1;
  int *piVar2;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 200) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    piVar2 = (int *)FUN_00596db0(*(undefined4 *)(iVar1 + 200),index);
    if (piVar2 != (int *)0x0) {
      (**(code **)(*piVar2 + 0x38))(piVar2,visible);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0060358c
// name:      SetParticleCubeVisbleByName
// signature: DWS-native: procedure SetParticleCubeVisbleByName(const name: String; visible: boolean)
// body_size: 62
// callers (0): (none)
// callees (3): FUN_00596e48, FUN_00705e08, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetParticleCubeVisbleByName(const name: String; visible: boolean) */

void __stdcall SetParticleCubeVisbleByName(char *name,bool visible)

{
  int iVar1;
  int *piVar2;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e08();
  if (*(int *)(iVar1 + 200) != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705e08();
    piVar2 = (int *)FUN_00596e48(*(undefined4 *)(iVar1 + 200),name);
    if (piVar2 != (int *)0x0) {
      (**(code **)(*piVar2 + 0x38))(piVar2,visible);
    }
  }
  return;
}


