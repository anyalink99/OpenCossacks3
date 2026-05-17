// =============================================================== //
// Bucket: fow
// Functions: 25
// =============================================================== //
//
// Table of contents:
//   AddFOWObjects                                                @ 006b82e8  body=89, callers=0
//   AddFOWPlayers                                                @ 006b8268  body=89, callers=0
//   ClearFOWObjects                                              @ 006b8370  body=34, callers=0
//   ClearFOWPlayers                                              @ 006b82c4  body=34, callers=0
//   FOWBuildFull                                                 @ 006b85e4  body=25, callers=0
//   GetFOWColor                                                  @ 006b8460  body=127, callers=0
//   GetFOWDateTime                                               @ 006b85a4  body=26, callers=0
//   GetFOWDefDov                                                 @ 006b8418  body=29, callers=0
//   GetFOWDovFunc                                                @ 006b8394  body=40, callers=0
//   GetFOWElevation                                              @ 006b8198  body=34, callers=0
//   GetFOWEnable                                                 @ 006b8168  body=19, callers=0
//   GetFOWFillMaxNum                                             @ 006b8584  body=29, callers=0
//   GetFOWLerpFactor                                             @ 006b81e0  body=34, callers=0
//   GetFOWSmooth                                                 @ 006b8600  body=127, callers=0
//   GetFOWTextured                                               @ 006b8228  body=26, callers=0
//   SetFOWColor                                                  @ 006b84e0  body=68, callers=0
//   SetFOWDateTime                                               @ 006b85c0  body=35, callers=0
//   SetFOWDefDov                                                 @ 006b8438  body=38, callers=0
//   SetFOWDovFunc                                                @ 006b83bc  body=80, callers=0
//   SetFOWElevation                                              @ 006b81bc  body=35, callers=0
//   SetFOWEnable                                                 @ 006b817c  body=28, callers=0
//   SetFOWFillMaxNum                                             @ 006b855c  body=38, callers=0
//   SetFOWLerpFactor                                             @ 006b8204  body=35, callers=0
//   SetFOWSmooth                                                 @ 006b8680  body=119, callers=0
//   SetFOWTextured                                               @ 006b8244  body=35, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006b82e8
// name:      AddFOWObjects
// signature: DWS-native: procedure AddFOWObjects(hnd: Integer)
// body_size: 89
// callers (0): (none)
// callees (4): FUN_007101f0, FUN_0089dd90, FUN_0089df38, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure AddFOWObjects(hnd: Integer) */

void __stdcall AddFOWObjects(int hnd)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_0089df38(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x118) + 200) + 0x44),hnd);
  if (iVar1 == -1) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
    FUN_0089dd90(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x118) + 200) + 0x44),hnd);
  }
  return;
}


// ====================================================================== //
// addr:      006b8268
// name:      AddFOWPlayers
// signature: DWS-native: procedure AddFOWPlayers(hnd: Integer)
// body_size: 89
// callers (0): (none)
// callees (4): FUN_007101f0, FUN_0089dd90, FUN_0089df38, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure AddFOWPlayers(hnd: Integer) */

void __stdcall AddFOWPlayers(int hnd)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_0089df38(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x118) + 200) + 0x40),hnd);
  if (iVar1 == -1) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
    FUN_0089dd90(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x118) + 200) + 0x40),hnd);
  }
  return;
}


// ====================================================================== //
// addr:      006b8370
// name:      ClearFOWObjects
// signature: DWS-native: procedure ClearFOWObjects
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ClearFOWObjects */

void __stdcall ClearFOWObjects(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  (**(code **)(**(int **)(*(int *)(*(int *)(iVar1 + 0x118) + 200) + 0x44) + 0x48))();
  return;
}


// ====================================================================== //
// addr:      006b82c4
// name:      ClearFOWPlayers
// signature: DWS-native: procedure ClearFOWPlayers
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ClearFOWPlayers */

void __stdcall ClearFOWPlayers(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  (**(code **)(**(int **)(*(int *)(*(int *)(iVar1 + 0x118) + 200) + 0x40) + 0x48))();
  return;
}


// ====================================================================== //
// addr:      006b85e4
// name:      FOWBuildFull
// signature: DWS-native: procedure FOWBuildFull
// body_size: 25
// callers (0): (none)
// callees (3): FUN_007101f0, FUN_00763070, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure FOWBuildFull */

void __stdcall FOWBuildFull(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00763070(*(undefined4 *)(iVar1 + 0x118));
  return;
}


// ====================================================================== //
// addr:      006b8460
// name:      GetFOWColor
// signature: DWS-native: procedure GetFOWColor(var r, g, b, a: Float)
// body_size: 127
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetFOWColor(var r, g, b, a: Float) */

void __stdcall GetFOWColor(float *r,float g,float b,float a)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *r = *(float *)(*(int *)(iVar1 + 0x118) + 0xb4);
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(undefined4 *)g = *(undefined4 *)(*(int *)(iVar1 + 0x118) + 0xb8);
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(undefined4 *)b = *(undefined4 *)(*(int *)(iVar1 + 0x118) + 0xbc);
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(undefined4 *)a = *(undefined4 *)(*(int *)(iVar1 + 0x118) + 0xc0);
  return;
}


// ====================================================================== //
// addr:      006b85a4
// name:      GetFOWDateTime
// signature: DWS-native: function GetFOWDateTime: Boolean
// body_size: 26
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetFOWDateTime: Boolean */

bool __stdcall GetFOWDateTime(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  return (bool)*(undefined1 *)(*(int *)(iVar1 + 0x118) + 0x110);
}


// ====================================================================== //
// addr:      006b8418
// name:      GetFOWDefDov
// signature: DWS-native: function GetFOWDefDov: Integer
// body_size: 29
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetFOWDefDov: Integer */

int __stdcall GetFOWDefDov(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  return *(int *)(*(int *)(*(int *)(iVar1 + 0x118) + 200) + 0x4c);
}


// ====================================================================== //
// addr:      006b8394
// name:      GetFOWDovFunc
// signature: DWS-native: function GetFOWDovFunc: String
// body_size: 40
// callers (0): (none)
// callees (3): FUN_007101f0, FUN_007620c4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetFOWDovFunc: String */

char * __stdcall GetFOWDovFunc(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  pcVar2 = (char *)FUN_007620c4(*(undefined4 *)(*(int *)(iVar1 + 0x118) + 200),in_stack_00000004);
  return pcVar2;
}


// ====================================================================== //
// addr:      006b8198
// name:      GetFOWElevation
// signature: DWS-native: function GetFOWElevation: Float
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetFOWElevation: Float */

float __stdcall GetFOWElevation(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  return *(float *)(*(int *)(iVar1 + 0x118) + 0xac);
}


// ====================================================================== //
// addr:      006b8168
// name:      GetFOWEnable
// signature: DWS-native: function GetFOWEnable: Boolean
// body_size: 19
// callers (0): (none)
// callees (3): FUN_005db29c, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetFOWEnable: Boolean */

bool __stdcall GetFOWEnable(void)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  FUN_007101f0(*(undefined4 *)(iVar2 + 0x4c));
  uVar1 = FUN_005db29c();
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006b8584
// name:      GetFOWFillMaxNum
// signature: DWS-native: function GetFOWFillMaxNum: Integer
// body_size: 29
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetFOWFillMaxNum: Integer */

int __stdcall GetFOWFillMaxNum(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  return *(int *)(*(int *)(*(int *)(iVar1 + 0x118) + 200) + 0x60);
}


// ====================================================================== //
// addr:      006b81e0
// name:      GetFOWLerpFactor
// signature: DWS-native: function GetFOWLerpFactor: Float
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetFOWLerpFactor: Float */

float __stdcall GetFOWLerpFactor(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  return *(float *)(*(int *)(iVar1 + 0x118) + 0xa8);
}


// ====================================================================== //
// addr:      006b8600
// name:      GetFOWSmooth
// signature: DWS-native: procedure GetFOWSmooth(var pcfsmooth: boolean; var pcffactor: float; var aasmooth: boolean; var aafactor: float)
// body_size: 127
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetFOWSmooth(var pcfsmooth: boolean; var pcffactor: float; var aasmooth:
   boolean; var aafactor: float) */

void __stdcall GetFOWSmooth(bool *pcfsmooth,float *pcffactor,bool *aasmooth,float *aafactor)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *pcfsmooth = *(bool *)(*(int *)(iVar1 + 0x118) + 0x111);
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *pcffactor = *(float *)(*(int *)(iVar1 + 0x118) + 0x114);
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *aasmooth = *(bool *)(*(int *)(iVar1 + 0x118) + 0x118);
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *aafactor = *(float *)(*(int *)(iVar1 + 0x118) + 0x11c);
  return;
}


// ====================================================================== //
// addr:      006b8228
// name:      GetFOWTextured
// signature: DWS-native: function GetFOWTextured: Boolean
// body_size: 26
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetFOWTextured: Boolean */

bool __stdcall GetFOWTextured(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  return (bool)*(undefined1 *)(*(int *)(iVar1 + 0x118) + 0xb0);
}


// ====================================================================== //
// addr:      006b84e0
// name:      SetFOWColor
// signature: DWS-native: procedure SetFOWColor(r, g, b, a: Float)
// body_size: 68
// callers (0): (none)
// callees (3): FUN_004a21e8, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* WARNING: Type propagation algorithm not settling */
/* DWS-native: procedure SetFOWColor(r, g, b, a: Float) */

void __stdcall SetFOWColor(float r,float g,float b,float a)

{
  int iVar1;
  undefined4 in_ECX;
  undefined4 in_EDX;
  undefined4 *puVar2;
  undefined4 *puVar3;
  byte bVar4;
  undefined4 auStackY_17f0 [1521];
  undefined4 local_14;
  
  bVar4 = 0;
  FUN_004a21e8(&stack0xffffffec,in_EDX,in_ECX,a,b,g,r);
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  puVar2 = (undefined4 *)(*(int *)(iVar1 + 0x118) + 0xb8 + (uint)bVar4 * -8);
  *(undefined4 *)(*(int *)(iVar1 + 0x118) + 0xb4) = local_14;
  puVar3 = puVar2 + (uint)bVar4 * -2 + 1;
  *puVar2 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar4 * 0xfffffffe * 4);
  *puVar3 = *(undefined4 *)(&stack0xfffffff4 + (uint)bVar4 * -8 + (uint)bVar4 * -8);
  puVar3[(uint)bVar4 * -2 + 1] =
       *(undefined4 *)
        ((int)(&stack0xfffffff4 + (uint)bVar4 * -8 + (uint)bVar4 * -8) + ((uint)bVar4 * -2 + 1) * 4)
  ;
  return;
}


// ====================================================================== //
// addr:      006b85c0
// name:      SetFOWDateTime
// signature: DWS-native: procedure SetFOWDateTime(val: Boolean)
// body_size: 35
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetFOWDateTime(val: Boolean) */

void __stdcall SetFOWDateTime(bool val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(bool *)(*(int *)(iVar1 + 0x118) + 0x110) = val;
  return;
}


// ====================================================================== //
// addr:      006b8438
// name:      SetFOWDefDov
// signature: DWS-native: procedure SetFOWDefDov(val: Integer)
// body_size: 38
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetFOWDefDov(val: Integer) */

void __stdcall SetFOWDefDov(int val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(int *)(*(int *)(*(int *)(iVar1 + 0x118) + 200) + 0x4c) = val;
  return;
}


// ====================================================================== //
// addr:      006b83bc
// name:      SetFOWDovFunc
// signature: DWS-native: procedure SetFOWDovFunc(val: String)
// body_size: 80
// callers (0): (none)
// callees (5): FUN_00405400, FUN_004058b0, FUN_007101f0, FUN_007620ec, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetFOWDovFunc(val: String) */

void __stdcall SetFOWDovFunc(char *val)

{
  undefined1 *puVar1;
  int iVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = (undefined1 *)0x6b83c7;
  FUN_004058b0(val);
  puStack_c = &LAB_006b840c;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  puStack_8 = &stack0xfffffffc;
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_007101f0(*(undefined4 *)(iVar2 + 0x4c));
  FUN_007620ec(*(undefined4 *)(*(int *)(iVar2 + 0x118) + 200),val);
  puVar1 = puStack_8;
  *in_FS_OFFSET = uStack_10;
  puStack_8 = &LAB_006b8413;
  puStack_c = (undefined1 *)0x6b840b;
  FUN_00405400(&val,uStack_10,puVar1);
  return;
}


// ====================================================================== //
// addr:      006b81bc
// name:      SetFOWElevation
// signature: DWS-native: procedure SetFOWElevation(val: Float)
// body_size: 35
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetFOWElevation(val: Float) */

void __stdcall SetFOWElevation(float val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(float *)(*(int *)(iVar1 + 0x118) + 0xac) = val;
  return;
}


// ====================================================================== //
// addr:      006b817c
// name:      SetFOWEnable
// signature: DWS-native: procedure SetFOWEnable(val: Boolean)
// body_size: 28
// callers (0): (none)
// callees (3): FUN_005db2a8, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetFOWEnable(val: Boolean) */

void __stdcall SetFOWEnable(bool val)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  FUN_005db2a8(uVar2,val);
  return;
}


// ====================================================================== //
// addr:      006b855c
// name:      SetFOWFillMaxNum
// signature: DWS-native: procedure SetFOWFillMaxNum(val: Integer)
// body_size: 38
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetFOWFillMaxNum(val: Integer) */

void __stdcall SetFOWFillMaxNum(int val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(int *)(*(int *)(*(int *)(iVar1 + 0x118) + 200) + 0x60) = val;
  return;
}


// ====================================================================== //
// addr:      006b8204
// name:      SetFOWLerpFactor
// signature: DWS-native: procedure SetFOWLerpFactor(val: Float)
// body_size: 35
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetFOWLerpFactor(val: Float) */

void __stdcall SetFOWLerpFactor(float val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(float *)(*(int *)(iVar1 + 0x118) + 0xa8) = val;
  return;
}


// ====================================================================== //
// addr:      006b8680
// name:      SetFOWSmooth
// signature: DWS-native: procedure SetFOWSmooth(pcfsmooth: boolean; pcffactor: float; aasmooth: boolean; aafactor: float)
// body_size: 119
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetFOWSmooth(pcfsmooth: boolean; pcffactor: float; aasmooth: boolean;
   aafactor: float) */

void __stdcall SetFOWSmooth(bool pcfsmooth,float pcffactor,bool aasmooth,float aafactor)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(bool *)(*(int *)(iVar1 + 0x118) + 0x111) = pcfsmooth;
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(float *)(*(int *)(iVar1 + 0x118) + 0x114) = pcffactor;
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(bool *)(*(int *)(iVar1 + 0x118) + 0x118) = aasmooth;
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(float *)(*(int *)(iVar1 + 0x118) + 0x11c) = aafactor;
  return;
}


// ====================================================================== //
// addr:      006b8244
// name:      SetFOWTextured
// signature: DWS-native: procedure SetFOWTextured(val: Boolean)
// body_size: 35
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetFOWTextured(val: Boolean) */

void __stdcall SetFOWTextured(bool val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(bool *)(*(int *)(iVar1 + 0x118) + 0xb0) = val;
  return;
}


