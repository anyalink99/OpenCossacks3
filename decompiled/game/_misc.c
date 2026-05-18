// =============================================================== //
// Bucket: game/_misc
// Functions: 8
// =============================================================== //
//
// Table of contents:
//   ClearGameObjectsUniqId                                       @ 0064ef10  body=19, c=0/3
//   GetGameObjectsBetweenGroupHandle                             @ 00653ca0  body=119, c=0/5
//   GetGameObjectsInArea                                         @ 006b18cc  body=161, c=0/6
//   GetGameObjectsInAreaByHandle                                 @ 006b1a0c  body=83, c=0/4
//   GetGameObjectsInAreaFloat                                    @ 006b1980  body=128, c=0/6
//   GetGameObjectsInRadius                                       @ 006b1a60  body=128, c=0/4
//   GetGameTime                                                  @ 006ac7f4  body=60, c=0/3
//   SetGameTime                                                  @ 006ac830  body=52, c=0/3
//
// =============================================================== //

// --- ClearGameObjectsUniqId  @0064ef10  body=19  c=0/3 ---
//   callees: FUN_00828630, GetDMScriptRoot, GetSoundManager


/* DWS-native: procedure ClearGameObjectsUniqId */

void __stdcall ClearGameObjectsUniqId(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  GetSoundManager(*(undefined **)(puVar1 + 0x4c));
  FUN_00828630();
  return;
}


// --- GetGameObjectsBetweenGroupHandle  @00653ca0  body=119  c=0/5 ---
//   callees: FUN_007b372c, FUN_00890d28, GetDMScriptRoot, ValidateGameObjectHandle, _GroupStruct_GetHandle


/* DWS-native: function GetGameObjectsBetweenGroupHandle(const gohandle, targetgohandle: Integer):
   Integer */

int __stdcall GetGameObjectsBetweenGroupHandle(int gohandle,int targetgohandle)

{
  undefined *puVar1;
  TGameObject *pTVar2;
  TGameObject *pTVar3;
  undefined1 local_20 [12];
  undefined1 local_14 [12];
  int local_8;
  
  local_8 = 0;
  puVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle(puVar1,gohandle);
  puVar1 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle(puVar1,targetgohandle);
  if (((pTVar2 != (TGameObject *)0x0) && (pTVar3 != (TGameObject *)0x0)) &&
     (puVar1 = pTVar2->group_struct, puVar1 != (undefined *)0x0)) {
    FUN_00890d28(pTVar3->transform,local_14);
    FUN_00890d28(pTVar2->transform,local_20);
    FUN_007b372c(puVar1,local_20,local_14);
    local_8 = _GroupStruct_GetHandle();
  }
  return local_8;
}


// --- GetGameObjectsInArea  @006b18cc  body=161  c=0/6 ---
//   callees: FUN_00823a60, GetDMScriptRoot, GetSoundManager, _PlayersCollection_FindByName, _System_LStrAddRef, _System_LStrClr


/* DWS-native: procedure GetGameObjectsInArea(const x, y: Integer; const rad: Float; playername:
   String) */

void __stdcall GetGameObjectsInArea(int x,int y,float rad,char *playername)

{
  undefined *puVar1;
  undefined4 uVar2;
  undefined *puVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uVar4;
  float fVar5;
  float fVar6;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x6b18d8;
  _System_LStrAddRef(playername);
  puStack_10 = &LAB_006b196d;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  puVar1 = GetDMScriptRoot();
  (**(code **)(**(int **)(puVar1 + 0x54) + 0x48))();
  puVar1 = GetDMScriptRoot();
  if (*(int *)(puVar1 + 0x4c) != 0) {
    puVar1 = GetDMScriptRoot();
    uVar2 = _PlayersCollection_FindByName
                      (*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60),playername);
    fVar6 = (float)x + 0.5;
    fVar5 = (float)y + 0.5;
    uVar4 = 1;
    puVar1 = GetDMScriptRoot();
    puVar1 = GetSoundManager(*(undefined **)(puVar1 + 0x4c));
    puVar3 = GetDMScriptRoot();
    FUN_00823a60(puVar1,*(undefined4 *)(puVar3 + 0x54),0,uVar2,uVar4,rad,fVar5,fVar6);
  }
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006b1974;
  puStack_10 = (undefined1 *)0x6b196c;
  _System_LStrClr(&playername);
  return;
}


// --- GetGameObjectsInAreaByHandle  @006b1a0c  body=83  c=0/4 ---
//   callees: FUN_00823a60, GetDMScriptRoot, GetSoundManager, ValidatePlayerHandle


/* DWS-native: procedure GetGameObjectsInAreaByHandle(const x, y, rad: Float; plhnd: Integer) */

void __stdcall GetGameObjectsInAreaByHandle(float x,float y,float rad,int plhnd)

{
  undefined *puVar1;
  TPlayer *pTVar2;
  undefined *puVar3;
  undefined4 uVar4;
  
  puVar1 = GetDMScriptRoot();
  (**(code **)(**(int **)(puVar1 + 0x54) + 0x48))();
  puVar1 = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle(puVar1,plhnd);
  if (pTVar2 != (TPlayer *)0x0) {
    uVar4 = 1;
    puVar1 = GetDMScriptRoot();
    puVar1 = GetSoundManager(*(undefined **)(puVar1 + 0x4c));
    puVar3 = GetDMScriptRoot();
    FUN_00823a60(puVar1,*(undefined4 *)(puVar3 + 0x54),0,pTVar2,uVar4,rad,y,x);
  }
  return;
}


// --- GetGameObjectsInAreaFloat  @006b1980  body=128  c=0/6 ---
//   callees: FUN_00823a60, GetDMScriptRoot, GetSoundManager, _PlayersCollection_FindByName, _System_LStrAddRef, _System_LStrClr


/* DWS-native: procedure GetGameObjectsInAreaFloat(const x, y: Float; const rad: Float; playername:
   String) */

void __stdcall GetGameObjectsInAreaFloat(float x,float y,float rad,char *playername)

{
  undefined *puVar1;
  int iVar2;
  undefined *puVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uVar4;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x6b198c;
  _System_LStrAddRef(playername);
  puStack_10 = &LAB_006b1a00;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  puVar1 = GetDMScriptRoot();
  (**(code **)(**(int **)(puVar1 + 0x54) + 0x48))();
  puVar1 = GetDMScriptRoot();
  iVar2 = _PlayersCollection_FindByName(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x60),playername);
  if (iVar2 != 0) {
    uVar4 = 1;
    puVar1 = GetDMScriptRoot();
    puVar1 = GetSoundManager(*(undefined **)(puVar1 + 0x4c));
    puVar3 = GetDMScriptRoot();
    FUN_00823a60(puVar1,*(undefined4 *)(puVar3 + 0x54),0,iVar2,uVar4,rad,y,x);
  }
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006b1a07;
  puStack_10 = (undefined1 *)0x6b19ff;
  _System_LStrClr(&playername);
  return;
}


// --- GetGameObjectsInRadius  @006b1a60  body=128  c=0/4 ---
//   callees: FUN_00823584, GetDMScriptRoot, GetSoundManager, ValidatePlayerHandle


/* DWS-native: procedure GetGameObjectsInRadius(x, y, r: Float; justcollision, justvisible: Boolean;
   justplayerhnd, justracetag, justsrcplayerhnd: Integer; justenemy, justfriend, justneutral,
   justnotenemy, justnotfriend, justnotneutral: Boolean) */

void __stdcall
GetGameObjectsInRadius
          (float x,float y,float r,bool justcollision,bool justvisible,int justplayerhnd,
          int justracetag,int justsrcplayerhnd,bool justenemy,bool justfriend,bool justneutral,
          bool justnotenemy,bool justnotfriend,bool justnotneutral)

{
  undefined *puVar1;
  TPlayer *pTVar2;
  TPlayer *pTVar3;
  uint uVar4;
  uint uVar5;
  uint uVar6;
  uint uVar7;
  uint uVar8;
  uint uVar9;
  uint uVar10;
  undefined *puVar11;
  
  puVar1 = GetDMScriptRoot();
  (**(code **)(**(int **)(puVar1 + 100) + 0x48))();
  puVar1 = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle(puVar1,justplayerhnd);
  puVar1 = GetDMScriptRoot();
  pTVar3 = ValidatePlayerHandle(puVar1,justsrcplayerhnd);
  uVar4 = (uint)justvisible;
  uVar5 = (uint)justenemy;
  uVar6 = (uint)justfriend;
  uVar7 = (uint)justneutral;
  uVar8 = (uint)justnotenemy;
  uVar9 = (uint)justnotfriend;
  uVar10 = (uint)justnotneutral;
  puVar1 = GetDMScriptRoot();
  puVar1 = GetSoundManager(*(undefined **)(puVar1 + 0x4c));
  puVar11 = GetDMScriptRoot();
  FUN_00823584(puVar1,*(undefined4 *)(puVar11 + 100),justcollision,uVar10,uVar9,uVar8,uVar7,uVar6,
               uVar5,pTVar3,justracetag,pTVar2,uVar4,r,y,x);
  return;
}


// --- GetGameTime  @006ac7f4  body=60  c=0/3 ---
//   callees: FUN_00872ce4, FUN_00872e1c, GetDMScriptRoot


/* DWS-native: function GetGameTime(): Float */

float __stdcall GetGameTime(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  if (*(int *)(puVar1 + 0x4c) != 0) {
    FUN_00872ce4();
    FUN_00872e1c();
    puVar1 = GetDMScriptRoot();
    puVar1 = *(undefined **)(*(int *)(puVar1 + 0x4c) + 0x6c);
  }
  return (float)puVar1;
}


// --- SetGameTime  @006ac830  body=52  c=0/3 ---
//   callees: FUN_00872ce4, FUN_00872e1c, GetDMScriptRoot


/* DWS-native: procedure SetGameTime(val: Float) */

void __stdcall SetGameTime(float val)

{
  int iVar1;
  undefined *puVar2;
  float10 in_ST0;
  
  puVar2 = GetDMScriptRoot();
  if (*(int *)(puVar2 + 0x4c) != 0) {
    puVar2 = GetDMScriptRoot();
    iVar1 = *(int *)(*(int *)(puVar2 + 0x4c) + 0x6c);
    FUN_00872ce4();
    FUN_00872e1c();
    *(double *)(iVar1 + 0x108) = (double)(in_ST0 * (float10)val);
  }
  return;
}


