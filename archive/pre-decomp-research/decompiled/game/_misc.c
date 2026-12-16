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
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  GetSoundManager((undefined *)pDVar1->submanager);
  FUN_00828630();
  return;
}


// --- GetGameObjectsBetweenGroupHandle  @00653ca0  body=119  c=0/5 ---
//   callees: FUN_007b372c, GetDMScriptRoot, ValidateGameObjectHandle, _GroupStruct_GetHandle, _TTransform_CopyPositionTo


/* DWS-native: function GetGameObjectsBetweenGroupHandle(const gohandle, targetgohandle: Integer):
   Integer */

int __stdcall GetGameObjectsBetweenGroupHandle(int gohandle,int targetgohandle)

{
  undefined *puVar1;
  DMScriptRoot *pDVar2;
  TGameObject *pTVar3;
  TGameObject *pTVar4;
  undefined1 local_20 [12];
  undefined1 local_14 [12];
  int local_8;
  
  local_8 = 0;
  pDVar2 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar2,gohandle);
  pDVar2 = GetDMScriptRoot();
  pTVar4 = ValidateGameObjectHandle((undefined *)pDVar2,targetgohandle);
  if (((pTVar3 != (TGameObject *)0x0) && (pTVar4 != (TGameObject *)0x0)) &&
     (puVar1 = pTVar3->group_struct, puVar1 != (undefined *)0x0)) {
    _TTransform_CopyPositionTo(pTVar4->transform,local_14);
    _TTransform_CopyPositionTo(pTVar3->transform,local_20);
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
  DMScriptRoot *pDVar1;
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
  pDVar1 = GetDMScriptRoot();
  (**(code **)(**(int **)&pDVar1->field_0x54 + 0x48))();
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    uVar2 = _PlayersCollection_FindByName(pDVar1->submanager->players_collection,playername);
    fVar6 = (float)x + 0.5;
    fVar5 = (float)y + 0.5;
    uVar4 = 1;
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetSoundManager((undefined *)pDVar1->submanager);
    pDVar1 = GetDMScriptRoot();
    FUN_00823a60(puVar3,*(undefined4 *)&pDVar1->field_0x54,0,uVar2,uVar4,rad,fVar5,fVar6);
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
  DMScriptRoot *pDVar1;
  TPlayer *pTVar2;
  undefined *puVar3;
  undefined4 uVar4;
  
  pDVar1 = GetDMScriptRoot();
  (**(code **)(**(int **)&pDVar1->field_0x54 + 0x48))();
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)pDVar1,plhnd);
  if (pTVar2 != (TPlayer *)0x0) {
    uVar4 = 1;
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetSoundManager((undefined *)pDVar1->submanager);
    pDVar1 = GetDMScriptRoot();
    FUN_00823a60(puVar3,*(undefined4 *)&pDVar1->field_0x54,0,pTVar2,uVar4,rad,y,x);
  }
  return;
}


// --- GetGameObjectsInAreaFloat  @006b1980  body=128  c=0/6 ---
//   callees: FUN_00823a60, GetDMScriptRoot, GetSoundManager, _PlayersCollection_FindByName, _System_LStrAddRef, _System_LStrClr


/* DWS-native: procedure GetGameObjectsInAreaFloat(const x, y: Float; const rad: Float; playername:
   String) */

void __stdcall GetGameObjectsInAreaFloat(float x,float y,float rad,char *playername)

{
  DMScriptRoot *pDVar1;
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
  pDVar1 = GetDMScriptRoot();
  (**(code **)(**(int **)&pDVar1->field_0x54 + 0x48))();
  pDVar1 = GetDMScriptRoot();
  iVar2 = _PlayersCollection_FindByName(pDVar1->submanager->players_collection,playername);
  if (iVar2 != 0) {
    uVar4 = 1;
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetSoundManager((undefined *)pDVar1->submanager);
    pDVar1 = GetDMScriptRoot();
    FUN_00823a60(puVar3,*(undefined4 *)&pDVar1->field_0x54,0,iVar2,uVar4,rad,y,x);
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
  DMScriptRoot *pDVar1;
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
  
  pDVar1 = GetDMScriptRoot();
  (**(code **)(**(int **)&pDVar1->field_0x64 + 0x48))();
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)pDVar1,justplayerhnd);
  pDVar1 = GetDMScriptRoot();
  pTVar3 = ValidatePlayerHandle((undefined *)pDVar1,justsrcplayerhnd);
  uVar4 = (uint)justvisible;
  uVar5 = (uint)justenemy;
  uVar6 = (uint)justfriend;
  uVar7 = (uint)justneutral;
  uVar8 = (uint)justnotenemy;
  uVar9 = (uint)justnotfriend;
  uVar10 = (uint)justnotneutral;
  pDVar1 = GetDMScriptRoot();
  puVar11 = GetSoundManager((undefined *)pDVar1->submanager);
  pDVar1 = GetDMScriptRoot();
  FUN_00823584(puVar11,*(undefined4 *)&pDVar1->field_0x64,justcollision,uVar10,uVar9,uVar8,uVar7,
               uVar6,uVar5,pTVar3,justracetag,pTVar2,uVar4,r,y,x);
  return;
}


// --- GetGameTime  @006ac7f4  body=60  c=0/3 ---
//   callees: FUN_00872ce4, FUN_00872e1c, GetDMScriptRoot


/* DWS-native: function GetGameTime(): Float */

float __stdcall GetGameTime(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    FUN_00872ce4();
    FUN_00872e1c();
    pDVar1 = GetDMScriptRoot();
    pDVar1 = (DMScriptRoot *)pDVar1->submanager->record_manager;
  }
  return (float)pDVar1;
}


// --- SetGameTime  @006ac830  body=52  c=0/3 ---
//   callees: FUN_00872ce4, FUN_00872e1c, GetDMScriptRoot


/* DWS-native: procedure SetGameTime(val: Float) */

void __stdcall SetGameTime(float val)

{
  TRecordManager *pTVar1;
  DMScriptRoot *pDVar2;
  float10 in_ST0;
  
  pDVar2 = GetDMScriptRoot();
  if (pDVar2->submanager != (TGameSubManager *)0x0) {
    pDVar2 = GetDMScriptRoot();
    pTVar1 = pDVar2->submanager->record_manager;
    FUN_00872ce4();
    FUN_00872e1c();
    *(double *)&pTVar1->field_0x108 = (double)(in_ST0 * (float10)val);
  }
  return;
}


