// =============================================================== //
// Bucket: fow
// Functions: 25
// =============================================================== //
//
// Table of contents:
//   AddFOWObjects                                                @ 006b82e8  body=89, c=0/4
//   AddFOWPlayers                                                @ 006b8268  body=89, c=0/4
//   ClearFOWObjects                                              @ 006b8370  body=34, c=0/2
//   ClearFOWPlayers                                              @ 006b82c4  body=34, c=0/2
//   FOWBuildFull                                                 @ 006b85e4  body=25, c=0/3
//   GetFOWColor                                                  @ 006b8460  body=127, c=0/2
//   GetFOWDateTime                                               @ 006b85a4  body=26, c=0/2
//   GetFOWDefDov                                                 @ 006b8418  body=29, c=0/2
//   GetFOWDovFunc                                                @ 006b8394  body=40, c=0/3
//   GetFOWElevation                                              @ 006b8198  body=34, c=0/2
//   GetFOWEnable                                                 @ 006b8168  body=19, c=0/3
//   GetFOWFillMaxNum                                             @ 006b8584  body=29, c=0/2
//   GetFOWLerpFactor                                             @ 006b81e0  body=34, c=0/2
//   GetFOWSmooth                                                 @ 006b8600  body=127, c=0/2
//   GetFOWTextured                                               @ 006b8228  body=26, c=0/2
//   SetFOWColor                                                  @ 006b84e0  body=68, c=0/3
//   SetFOWDateTime                                               @ 006b85c0  body=35, c=0/2
//   SetFOWDefDov                                                 @ 006b8438  body=38, c=0/2
//   SetFOWDovFunc                                                @ 006b83bc  body=80, c=0/5
//   SetFOWElevation                                              @ 006b81bc  body=35, c=0/2
//   SetFOWEnable                                                 @ 006b817c  body=28, c=0/3
//   SetFOWFillMaxNum                                             @ 006b855c  body=38, c=0/2
//   SetFOWLerpFactor                                             @ 006b8204  body=35, c=0/2
//   SetFOWSmooth                                                 @ 006b8680  body=119, c=0/2
//   SetFOWTextured                                               @ 006b8244  body=35, c=0/2
//
// =============================================================== //

// --- AddFOWObjects  @006b82e8  body=89  c=0/4 ---
//   callees: FUN_0089dd90, FUN_0089df38, GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure AddFOWObjects(hnd: Integer) */

void __stdcall AddFOWObjects(int hnd)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  iVar2 = FUN_0089df38(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x118) + 200) + 0x44),hnd);
  if (iVar2 == -1) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
    FUN_0089dd90(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x118) + 200) + 0x44),hnd);
  }
  return;
}


// --- AddFOWPlayers  @006b8268  body=89  c=0/4 ---
//   callees: FUN_0089dd90, FUN_0089df38, GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure AddFOWPlayers(hnd: Integer) */

void __stdcall AddFOWPlayers(int hnd)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  iVar2 = FUN_0089df38(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x118) + 200) + 0x40),hnd);
  if (iVar2 == -1) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
    FUN_0089dd90(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x118) + 200) + 0x40),hnd);
  }
  return;
}


// --- ClearFOWObjects  @006b8370  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure ClearFOWObjects */

void __stdcall ClearFOWObjects(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  (**(code **)(**(int **)(*(int *)(*(int *)(puVar1 + 0x118) + 200) + 0x44) + 0x48))();
  return;
}


// --- ClearFOWPlayers  @006b82c4  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure ClearFOWPlayers */

void __stdcall ClearFOWPlayers(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  (**(code **)(**(int **)(*(int *)(*(int *)(puVar1 + 0x118) + 200) + 0x40) + 0x48))();
  return;
}


// --- FOWBuildFull  @006b85e4  body=25  c=0/3 ---
//   callees: FUN_00763070, GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure FOWBuildFull */

void __stdcall FOWBuildFull(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  FUN_00763070(*(undefined4 *)(puVar1 + 0x118));
  return;
}


// --- GetFOWColor  @006b8460  body=127  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure GetFOWColor(var r, g, b, a: Float) */

void __stdcall GetFOWColor(float *r,float g,float b,float a)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  *r = *(float *)(*(int *)(puVar1 + 0x118) + 0xb4);
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  *(undefined4 *)g = *(undefined4 *)(*(int *)(puVar1 + 0x118) + 0xb8);
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  *(undefined4 *)b = *(undefined4 *)(*(int *)(puVar1 + 0x118) + 0xbc);
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  *(undefined4 *)a = *(undefined4 *)(*(int *)(puVar1 + 0x118) + 0xc0);
  return;
}


// --- GetFOWDateTime  @006b85a4  body=26  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: function GetFOWDateTime: Boolean */

bool __stdcall GetFOWDateTime(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  return (bool)*(undefined1 *)(*(int *)(puVar1 + 0x118) + 0x110);
}


// --- GetFOWDefDov  @006b8418  body=29  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: function GetFOWDefDov: Integer */

int __stdcall GetFOWDefDov(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  return *(int *)(*(int *)(*(int *)(puVar1 + 0x118) + 200) + 0x4c);
}


// --- GetFOWDovFunc  @006b8394  body=40  c=0/3 ---
//   callees: FUN_007620c4, GetDMScriptRoot, GetUIRootManager


/* DWS-native: function GetFOWDovFunc: String */

char * __stdcall GetFOWDovFunc(void)

{
  undefined *puVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  pcVar2 = (char *)FUN_007620c4(*(undefined4 *)(*(int *)(puVar1 + 0x118) + 200),in_stack_00000004);
  return pcVar2;
}


// --- GetFOWElevation  @006b8198  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: function GetFOWElevation: Float */

float __stdcall GetFOWElevation(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  return *(float *)(*(int *)(puVar1 + 0x118) + 0xac);
}


// --- GetFOWEnable  @006b8168  body=19  c=0/3 ---
//   callees: FUN_005db29c, GetDMScriptRoot, GetUIRootManager


/* DWS-native: function GetFOWEnable: Boolean */

bool __stdcall GetFOWEnable(void)

{
  undefined1 uVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  GetUIRootManager(*(undefined **)(puVar2 + 0x4c));
  uVar1 = FUN_005db29c();
  return (bool)uVar1;
}


// --- GetFOWFillMaxNum  @006b8584  body=29  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: function GetFOWFillMaxNum: Integer */

int __stdcall GetFOWFillMaxNum(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  return *(int *)(*(int *)(*(int *)(puVar1 + 0x118) + 200) + 0x60);
}


// --- GetFOWLerpFactor  @006b81e0  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: function GetFOWLerpFactor: Float */

float __stdcall GetFOWLerpFactor(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  return *(float *)(*(int *)(puVar1 + 0x118) + 0xa8);
}


// --- GetFOWSmooth  @006b8600  body=127  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure GetFOWSmooth(var pcfsmooth: boolean; var pcffactor: float; var aasmooth:
   boolean; var aafactor: float) */

void __stdcall GetFOWSmooth(bool *pcfsmooth,float *pcffactor,bool *aasmooth,float *aafactor)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  *pcfsmooth = *(bool *)(*(int *)(puVar1 + 0x118) + 0x111);
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  *pcffactor = *(float *)(*(int *)(puVar1 + 0x118) + 0x114);
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  *aasmooth = *(bool *)(*(int *)(puVar1 + 0x118) + 0x118);
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  *aafactor = *(float *)(*(int *)(puVar1 + 0x118) + 0x11c);
  return;
}


// --- GetFOWTextured  @006b8228  body=26  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: function GetFOWTextured: Boolean */

bool __stdcall GetFOWTextured(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  return (bool)*(undefined1 *)(*(int *)(puVar1 + 0x118) + 0xb0);
}


// --- SetFOWColor  @006b84e0  body=68  c=0/3 ---
//   callees: FUN_004a21e8, GetDMScriptRoot, GetUIRootManager


/* WARNING: Type propagation algorithm not settling */
/* DWS-native: procedure SetFOWColor(r, g, b, a: Float) */

void __stdcall SetFOWColor(float r,float g,float b,float a)

{
  undefined *puVar1;
  undefined4 in_ECX;
  undefined4 in_EDX;
  undefined4 *puVar2;
  undefined4 *puVar3;
  byte bVar4;
  undefined4 auStackY_17f0 [1521];
  undefined4 local_14;
  
  bVar4 = 0;
  FUN_004a21e8(&stack0xffffffec,in_EDX,in_ECX,a,b,g,r);
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  puVar2 = (undefined4 *)(*(int *)(puVar1 + 0x118) + 0xb8 + (uint)bVar4 * -8);
  *(undefined4 *)(*(int *)(puVar1 + 0x118) + 0xb4) = local_14;
  puVar3 = puVar2 + (uint)bVar4 * -2 + 1;
  *puVar2 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar4 * 0xfffffffe * 4);
  *puVar3 = *(undefined4 *)(&stack0xfffffff4 + (uint)bVar4 * -8 + (uint)bVar4 * -8);
  puVar3[(uint)bVar4 * -2 + 1] =
       *(undefined4 *)
        ((int)(&stack0xfffffff4 + (uint)bVar4 * -8 + (uint)bVar4 * -8) + ((uint)bVar4 * -2 + 1) * 4)
  ;
  return;
}


// --- SetFOWDateTime  @006b85c0  body=35  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure SetFOWDateTime(val: Boolean) */

void __stdcall SetFOWDateTime(bool val)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  *(bool *)(*(int *)(puVar1 + 0x118) + 0x110) = val;
  return;
}


// --- SetFOWDefDov  @006b8438  body=38  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure SetFOWDefDov(val: Integer) */

void __stdcall SetFOWDefDov(int val)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  *(int *)(*(int *)(*(int *)(puVar1 + 0x118) + 200) + 0x4c) = val;
  return;
}


// --- SetFOWDovFunc  @006b83bc  body=80  c=0/5 ---
//   callees: FUN_007620ec, GetDMScriptRoot, GetUIRootManager, _System_LStrAddRef, _System_LStrClr


/* DWS-native: procedure SetFOWDovFunc(val: String) */

void __stdcall SetFOWDovFunc(char *val)

{
  undefined *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = (undefined1 *)0x6b83c7;
  _System_LStrAddRef(val);
  puStack_c = &LAB_006b840c;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  puStack_8 = &stack0xfffffffc;
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  FUN_007620ec(*(undefined4 *)(*(int *)(puVar1 + 0x118) + 200),val);
  *in_FS_OFFSET = uStack_10;
  puStack_8 = &LAB_006b8413;
  puStack_c = (undefined1 *)0x6b840b;
  _System_LStrClr(&val);
  return;
}


// --- SetFOWElevation  @006b81bc  body=35  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure SetFOWElevation(val: Float) */

void __stdcall SetFOWElevation(float val)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  *(float *)(*(int *)(puVar1 + 0x118) + 0xac) = val;
  return;
}


// --- SetFOWEnable  @006b817c  body=28  c=0/3 ---
//   callees: FUN_005db2a8, GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure SetFOWEnable(val: Boolean) */

void __stdcall SetFOWEnable(bool val)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  FUN_005db2a8(puVar1,val);
  return;
}


// --- SetFOWFillMaxNum  @006b855c  body=38  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure SetFOWFillMaxNum(val: Integer) */

void __stdcall SetFOWFillMaxNum(int val)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  *(int *)(*(int *)(*(int *)(puVar1 + 0x118) + 200) + 0x60) = val;
  return;
}


// --- SetFOWLerpFactor  @006b8204  body=35  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure SetFOWLerpFactor(val: Float) */

void __stdcall SetFOWLerpFactor(float val)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  *(float *)(*(int *)(puVar1 + 0x118) + 0xa8) = val;
  return;
}


// --- SetFOWSmooth  @006b8680  body=119  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure SetFOWSmooth(pcfsmooth: boolean; pcffactor: float; aasmooth: boolean;
   aafactor: float) */

void __stdcall SetFOWSmooth(bool pcfsmooth,float pcffactor,bool aasmooth,float aafactor)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  *(bool *)(*(int *)(puVar1 + 0x118) + 0x111) = pcfsmooth;
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  *(float *)(*(int *)(puVar1 + 0x118) + 0x114) = pcffactor;
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  *(bool *)(*(int *)(puVar1 + 0x118) + 0x118) = aasmooth;
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  *(float *)(*(int *)(puVar1 + 0x118) + 0x11c) = aafactor;
  return;
}


// --- SetFOWTextured  @006b8244  body=35  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure SetFOWTextured(val: Boolean) */

void __stdcall SetFOWTextured(bool val)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  *(bool *)(*(int *)(puVar1 + 0x118) + 0xb0) = val;
  return;
}


