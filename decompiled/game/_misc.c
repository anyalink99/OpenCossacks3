// =============================================================== //
// Bucket: game/_misc
// Functions: 8
// =============================================================== //
//
// Table of contents:
//   ClearGameObjectsUniqId                                       @ 0064ef10  body=19, callers=0
//   GetGameObjectsBetweenGroupHandle                             @ 00653ca0  body=119, callers=0
//   GetGameObjectsInArea                                         @ 006b18cc  body=161, callers=0
//   GetGameObjectsInAreaByHandle                                 @ 006b1a0c  body=83, callers=0
//   GetGameObjectsInAreaFloat                                    @ 006b1980  body=128, callers=0
//   GetGameObjectsInRadius                                       @ 006b1a60  body=128, callers=0
//   GetGameTime                                                  @ 006ac7f4  body=60, callers=0
//   SetGameTime                                                  @ 006ac830  body=52, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      0064ef10
// name:      ClearGameObjectsUniqId
// signature: DWS-native: procedure ClearGameObjectsUniqId
// body_size: 19
// callers (0): (none)
// callees (3): FUN_00710238, FUN_00828630, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ClearGameObjectsUniqId */

void __stdcall ClearGameObjectsUniqId(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00710238(*(undefined4 *)(iVar1 + 0x4c));
  FUN_00828630();
  return;
}


// ====================================================================== //
// addr:      00653ca0
// name:      GetGameObjectsBetweenGroupHandle
// signature: DWS-native: function GetGameObjectsBetweenGroupHandle(const gohandle, targetgohandle: Integer): Integer
// body_size: 119
// callers (0): (none)
// callees (5): FUN_00706090, FUN_007b03c0, FUN_007b372c, FUN_00890d28, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectsBetweenGroupHandle(const gohandle, targetgohandle: Integer):
   Integer */

int __stdcall GetGameObjectsBetweenGroupHandle(int gohandle,int targetgohandle)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  undefined1 local_20 [12];
  undefined1 local_14 [12];
  int local_8;
  
  local_8 = 0;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  uVar2 = GetDMScriptRoot();
  iVar4 = FUN_00706090(uVar2,targetgohandle);
  if (((iVar3 != 0) && (iVar4 != 0)) && (iVar1 = *(int *)(iVar3 + 0xac), iVar1 != 0)) {
    FUN_00890d28(*(undefined4 *)(iVar4 + 0x44),local_14);
    FUN_00890d28(*(undefined4 *)(iVar3 + 0x44),local_20);
    FUN_007b372c(iVar1,local_20,local_14);
    local_8 = FUN_007b03c0();
  }
  return local_8;
}


// ====================================================================== //
// addr:      006b18cc
// name:      GetGameObjectsInArea
// signature: DWS-native: procedure GetGameObjectsInArea(const x, y: Integer; const rad: Float; playername: String)
// body_size: 161
// callers (0): (none)
// callees (6): FUN_00405400, FUN_004058b0, FUN_00710238, FUN_0078f90c, FUN_00823a60, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGameObjectsInArea(const x, y: Integer; const rad: Float; playername:
   String) */

void __stdcall GetGameObjectsInArea(int x,int y,float rad,char *playername)

{
  undefined1 *puVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uVar5;
  float fVar6;
  float fVar7;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x6b18d8;
  FUN_004058b0(playername);
  puStack_10 = &LAB_006b196d;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  iVar2 = GetDMScriptRoot();
  (**(code **)(**(int **)(iVar2 + 0x54) + 0x48))();
  iVar2 = GetDMScriptRoot();
  if (*(int *)(iVar2 + 0x4c) != 0) {
    iVar2 = GetDMScriptRoot();
    uVar3 = FUN_0078f90c(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x60),playername);
    fVar7 = (float)x + 0.5;
    fVar6 = (float)y + 0.5;
    uVar5 = 1;
    iVar2 = GetDMScriptRoot();
    uVar4 = FUN_00710238(*(undefined4 *)(iVar2 + 0x4c));
    iVar2 = GetDMScriptRoot();
    FUN_00823a60(uVar4,*(undefined4 *)(iVar2 + 0x54),0,uVar3,uVar5,rad,fVar6,fVar7);
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006b1974;
  puStack_10 = (undefined1 *)0x6b196c;
  FUN_00405400(&playername,uStack_14,puVar1);
  return;
}


// ====================================================================== //
// addr:      006b1a0c
// name:      GetGameObjectsInAreaByHandle
// signature: DWS-native: procedure GetGameObjectsInAreaByHandle(const x, y, rad: Float; plhnd: Integer)
// body_size: 83
// callers (0): (none)
// callees (4): FUN_00706180, FUN_00710238, FUN_00823a60, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGameObjectsInAreaByHandle(const x, y, rad: Float; plhnd: Integer) */

void __stdcall GetGameObjectsInAreaByHandle(float x,float y,float rad,int plhnd)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 uVar4;
  
  iVar1 = GetDMScriptRoot();
  (**(code **)(**(int **)(iVar1 + 0x54) + 0x48))();
  uVar2 = GetDMScriptRoot();
  iVar1 = FUN_00706180(uVar2,plhnd);
  if (iVar1 != 0) {
    uVar4 = 1;
    iVar3 = GetDMScriptRoot();
    uVar2 = FUN_00710238(*(undefined4 *)(iVar3 + 0x4c));
    iVar3 = GetDMScriptRoot();
    FUN_00823a60(uVar2,*(undefined4 *)(iVar3 + 0x54),0,iVar1,uVar4,rad,y,x);
  }
  return;
}


// ====================================================================== //
// addr:      006b1980
// name:      GetGameObjectsInAreaFloat
// signature: DWS-native: procedure GetGameObjectsInAreaFloat(const x, y: Float; const rad: Float; playername: String)
// body_size: 128
// callers (0): (none)
// callees (6): FUN_00405400, FUN_004058b0, FUN_00710238, FUN_0078f90c, FUN_00823a60, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGameObjectsInAreaFloat(const x, y: Float; const rad: Float; playername:
   String) */

void __stdcall GetGameObjectsInAreaFloat(float x,float y,float rad,char *playername)

{
  undefined1 *puVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uVar5;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x6b198c;
  FUN_004058b0(playername);
  puStack_10 = &LAB_006b1a00;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  iVar2 = GetDMScriptRoot();
  (**(code **)(**(int **)(iVar2 + 0x54) + 0x48))();
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_0078f90c(*(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x60),playername);
  if (iVar2 != 0) {
    uVar5 = 1;
    iVar3 = GetDMScriptRoot();
    uVar4 = FUN_00710238(*(undefined4 *)(iVar3 + 0x4c));
    iVar3 = GetDMScriptRoot();
    FUN_00823a60(uVar4,*(undefined4 *)(iVar3 + 0x54),0,iVar2,uVar5,rad,y,x);
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006b1a07;
  puStack_10 = (undefined1 *)0x6b19ff;
  FUN_00405400(&playername,uStack_14,puVar1);
  return;
}


// ====================================================================== //
// addr:      006b1a60
// name:      GetGameObjectsInRadius
// signature: DWS-native: procedure GetGameObjectsInRadius(x, y, r: Float; justcollision, justvisible: Boolean; justplayerhnd, justracetag, justsrcplayerhnd: Integer; justenemy, justfriend, justneutral, justnotenemy, justnotfriend, justnotneutral: Boolean)
// body_size: 128
// callers (0): (none)
// callees (4): FUN_00706180, FUN_00710238, FUN_00823584, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGameObjectsInRadius(x, y, r: Float; justcollision, justvisible: Boolean;
   justplayerhnd, justracetag, justsrcplayerhnd: Integer; justenemy, justfriend, justneutral,
   justnotenemy, justnotfriend, justnotneutral: Boolean) */

void __stdcall
GetGameObjectsInRadius
          (float x,float y,float r,bool justcollision,bool justvisible,int justplayerhnd,
          int justracetag,int justsrcplayerhnd,bool justenemy,bool justfriend,bool justneutral,
          bool justnotenemy,bool justnotfriend,bool justnotneutral)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  uint uVar4;
  uint uVar5;
  uint uVar6;
  uint uVar7;
  uint uVar8;
  uint uVar9;
  uint uVar10;
  undefined4 uVar11;
  
  iVar1 = GetDMScriptRoot();
  (**(code **)(**(int **)(iVar1 + 100) + 0x48))();
  uVar2 = GetDMScriptRoot();
  uVar2 = FUN_00706180(uVar2,justplayerhnd);
  uVar3 = GetDMScriptRoot();
  uVar3 = FUN_00706180(uVar3,justsrcplayerhnd);
  uVar4 = (uint)justvisible;
  uVar5 = (uint)justenemy;
  uVar6 = (uint)justfriend;
  uVar7 = (uint)justneutral;
  uVar8 = (uint)justnotenemy;
  uVar9 = (uint)justnotfriend;
  uVar10 = (uint)justnotneutral;
  iVar1 = GetDMScriptRoot();
  uVar11 = FUN_00710238(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = GetDMScriptRoot();
  FUN_00823584(uVar11,*(undefined4 *)(iVar1 + 100),justcollision,uVar10,uVar9,uVar8,uVar7,uVar6,
               uVar5,uVar3,justracetag,uVar2,uVar4,r,y,x);
  return;
}


// ====================================================================== //
// addr:      006ac7f4
// name:      GetGameTime
// signature: DWS-native: function GetGameTime(): Float
// body_size: 60
// callers (0): (none)
// callees (3): FUN_00872ce4, FUN_00872e1c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameTime(): Float */

float __stdcall GetGameTime(void)

{
  float fVar1;
  int iVar2;
  
  fVar1 = (float)GetDMScriptRoot();
  if (*(int *)((int)fVar1 + 0x4c) != 0) {
    FUN_00872ce4();
    FUN_00872e1c();
    iVar2 = GetDMScriptRoot();
    fVar1 = *(float *)(*(int *)(iVar2 + 0x4c) + 0x6c);
  }
  return fVar1;
}


// ====================================================================== //
// addr:      006ac830
// name:      SetGameTime
// signature: DWS-native: procedure SetGameTime(val: Float)
// body_size: 52
// callers (0): (none)
// callees (3): FUN_00872ce4, FUN_00872e1c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameTime(val: Float) */

void __stdcall SetGameTime(float val)

{
  int iVar1;
  float10 in_ST0;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = *(int *)(*(int *)(iVar1 + 0x4c) + 0x6c);
    FUN_00872ce4();
    FUN_00872e1c();
    *(double *)(iVar1 + 0x108) = (double)(in_ST0 * (float10)val);
  }
  return;
}


