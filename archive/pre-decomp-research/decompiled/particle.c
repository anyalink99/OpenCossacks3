// =============================================================== //
// Bucket: particle
// Functions: 11
// =============================================================== //
//
// Table of contents:
//   GetParticleCubeActiveByIndex                                 @ 006037dc  body=64, c=0/3
//   GetParticleCubeActiveByName                                  @ 00603614  body=66, c=0/3
//   GetParticleCubeIndexByName                                   @ 006036e0  body=59, c=0/3
//   GetParticleCubeNameByIndex                                   @ 0060368c  body=83, c=0/5
//   GetParticleCubeVisbleByIndex                                 @ 0060375c  body=63, c=0/3
//   GetParticleCubeVisbleByName                                  @ 006035cc  body=63, c=0/3
//   GetParticleCubesCount                                        @ 00603658  body=49, c=0/3
//   SetParticleCubeActiveByIndex                                 @ 0060379c  body=63, c=0/3
//   SetParticleCubeActiveByName                                  @ 0060360c  body=7, c=0/0
//   SetParticleCubeVisbleByIndex                                 @ 0060371c  body=62, c=0/3
//   SetParticleCubeVisbleByName                                  @ 0060358c  body=62, c=0/3
//
// =============================================================== //

// --- GetParticleCubeActiveByIndex  @006037dc  body=64  c=0/3 ---
//   callees: FUN_00596db0, GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: function GetParticleCubeActiveByIndex(index: Integer): Boolean */

bool __stdcall GetParticleCubeActiveByIndex(int index)

{
  int iVar1;
  undefined1 unaff_BL;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 200) != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    iVar1 = FUN_00596db0(*(undefined4 *)(iVar1 + 200),index);
    if (iVar1 != 0) {
      unaff_BL = *(undefined1 *)(iVar1 + 0xa4);
    }
  }
  return (bool)unaff_BL;
}


// --- GetParticleCubeActiveByName  @00603614  body=66  c=0/3 ---
//   callees: FUN_00596e48, GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: function GetParticleCubeActiveByName(const name: String): Boolean */

bool __stdcall GetParticleCubeActiveByName(char *name)

{
  int iVar1;
  undefined1 uVar2;
  
  uVar2 = 0;
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 200) != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    iVar1 = FUN_00596e48(*(undefined4 *)(iVar1 + 200),name);
    if (iVar1 != 0) {
      uVar2 = *(undefined1 *)(iVar1 + 0xa4);
    }
  }
  return (bool)uVar2;
}


// --- GetParticleCubeIndexByName  @006036e0  body=59  c=0/3 ---
//   callees: FUN_00596dc4, GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: function GetParticleCubeIndexByName(const name: String): Integer */

int __stdcall GetParticleCubeIndexByName(char *name)

{
  int iVar1;
  int iVar2;
  
  iVar2 = -1;
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 200) != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    iVar2 = FUN_00596dc4(*(undefined4 *)(iVar1 + 200),name);
  }
  return iVar2;
}


// --- GetParticleCubeNameByIndex  @0060368c  body=83  c=0/5 ---
//   callees: FUN_00596db0, GetDMScriptRoot, GetVisualEffectManager, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetParticleCubeNameByIndex(index: Integer): String */

char * __stdcall GetParticleCubeNameByIndex(int index)

{
  char *pcVar1;
  int iVar2;
  undefined4 in_stack_00000008;
  
  _System_LStrClr((char **)index);
  GetDMScriptRoot();
  pcVar1 = (char *)GetVisualEffectManager();
  if (*(int *)(pcVar1 + 200) != 0) {
    GetDMScriptRoot();
    iVar2 = GetVisualEffectManager();
    iVar2 = FUN_00596db0(*(undefined4 *)(iVar2 + 200),in_stack_00000008);
    pcVar1 = (char *)0x0;
    if (iVar2 != 0) {
      _System_LStrAsg((char **)index,*(char **)(iVar2 + 0xa0));
      pcVar1 = (char *)index;
    }
  }
  return pcVar1;
}


// --- GetParticleCubeVisbleByIndex  @0060375c  body=63  c=0/3 ---
//   callees: FUN_00596db0, GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: function GetParticleCubeVisbleByIndex(index: Integer): Boolean */

bool __stdcall GetParticleCubeVisbleByIndex(int index)

{
  int iVar1;
  undefined1 uVar2;
  
  uVar2 = 0;
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 200) != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    iVar1 = FUN_00596db0(*(undefined4 *)(iVar1 + 200),index);
    if (iVar1 != 0) {
      uVar2 = *(undefined1 *)(iVar1 + 100);
    }
  }
  return (bool)uVar2;
}


// --- GetParticleCubeVisbleByName  @006035cc  body=63  c=0/3 ---
//   callees: FUN_00596e48, GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: function GetParticleCubeVisbleByName(const name: String): Boolean */

bool __stdcall GetParticleCubeVisbleByName(char *name)

{
  int iVar1;
  undefined1 uVar2;
  
  uVar2 = 0;
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 200) != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    iVar1 = FUN_00596e48(*(undefined4 *)(iVar1 + 200),name);
    if (iVar1 != 0) {
      uVar2 = *(undefined1 *)(iVar1 + 100);
    }
  }
  return (bool)uVar2;
}


// --- GetParticleCubesCount  @00603658  body=49  c=0/3 ---
//   callees: FUN_00596ed4, GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: function GetParticleCubesCount(): Integer */

int __stdcall GetParticleCubesCount(void)

{
  int iVar1;
  int iVar2;
  
  iVar2 = 0;
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 200) != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    iVar2 = FUN_00596ed4(*(undefined4 *)(iVar1 + 200));
  }
  return iVar2;
}


// --- SetParticleCubeActiveByIndex  @0060379c  body=63  c=0/3 ---
//   callees: FUN_00596db0, GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: procedure SetParticleCubeActiveByIndex(index: Integer; active: boolean) */

void __stdcall SetParticleCubeActiveByIndex(int index,bool active)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 200) != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    iVar1 = FUN_00596db0(*(undefined4 *)(iVar1 + 200),index);
    if (iVar1 != 0) {
      *(bool *)(iVar1 + 0xa4) = active;
    }
  }
  return;
}


// --- SetParticleCubeActiveByName  @0060360c  body=7  c=0/0 ---


/* DWS-native: procedure SetParticleCubeActiveByName(const name: String; active: boolean) */

void __stdcall SetParticleCubeActiveByName(char *name,bool active)

{
  return;
}


// --- SetParticleCubeVisbleByIndex  @0060371c  body=62  c=0/3 ---
//   callees: FUN_00596db0, GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: procedure SetParticleCubeVisbleByIndex(index: Integer; visible: boolean) */

void __stdcall SetParticleCubeVisbleByIndex(int index,bool visible)

{
  int iVar1;
  int *piVar2;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 200) != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    piVar2 = (int *)FUN_00596db0(*(undefined4 *)(iVar1 + 200),index);
    if (piVar2 != (int *)0x0) {
      (**(code **)(*piVar2 + 0x38))(piVar2,visible);
    }
  }
  return;
}


// --- SetParticleCubeVisbleByName  @0060358c  body=62  c=0/3 ---
//   callees: FUN_00596e48, GetDMScriptRoot, GetVisualEffectManager


/* DWS-native: procedure SetParticleCubeVisbleByName(const name: String; visible: boolean) */

void __stdcall SetParticleCubeVisbleByName(char *name,bool visible)

{
  int iVar1;
  int *piVar2;
  
  GetDMScriptRoot();
  iVar1 = GetVisualEffectManager();
  if (*(int *)(iVar1 + 200) != 0) {
    GetDMScriptRoot();
    iVar1 = GetVisualEffectManager();
    piVar2 = (int *)FUN_00596e48(*(undefined4 *)(iVar1 + 200),name);
    if (piVar2 != (int *)0x0) {
      (**(code **)(*piVar2 + 0x38))(piVar2,visible);
    }
  }
  return;
}


