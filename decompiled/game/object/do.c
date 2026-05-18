// =============================================================== //
// Bucket: game/object/do
// Functions: 9
// =============================================================== //
//
// Table of contents:
//   GameObjectDoFastFrmAnimProgressChildrenByHandle              @ 0064fff8  body=62, c=0/4
//   GameObjectDoProcessFriendsStateLogic1                        @ 0065405c  body=605, c=0/18
//   GameObjectDoProgressByHandle                                 @ 00657080  body=62, c=0/3
//   GameObjectDoProgressDeltaByHandle                            @ 006570c0  body=82, c=0/3
//   GameObjectDoRayCastNormalize                                 @ 00650ad8  body=47, c=0/4
//   GameObjectDoRayCastTerrainByHandle                           @ 006506e0  body=38, c=0/3
//   GetGameObjectDoFindEnemyStateLogic0                          @ 006547ac  body=165, c=0/8
//   GetGameObjectDoProcessFriendsStateLogic0                     @ 00653f48  body=274, c=0/9
//   GetGameObjectDoProcessFriendsStateLogic3                     @ 00654690  body=284, c=0/9
//
// =============================================================== //

// --- GameObjectDoFastFrmAnimProgressChildrenByHandle  @0064fff8  body=62  c=0/4 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _TCadencer_GetCurrentDelta, _TGameObject_DoFastFrmAnimProgressChildren


/* DWS-native: procedure GameObjectDoFastFrmAnimProgressChildrenByHandle(gohandle: Integer) */

void __stdcall GameObjectDoFastFrmAnimProgressChildrenByHandle(int gohandle)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  undefined1 local_14 [16];
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,gohandle);
  if (pTVar2 != (TGameObject *)0x0) {
    pDVar1 = GetDMScriptRoot();
    _TCadencer_GetCurrentDelta(pDVar1->submanager->cadencer,local_14);
    _TGameObject_DoFastFrmAnimProgressChildren(pTVar2,local_14);
  }
  return;
}


// --- GameObjectDoProcessFriendsStateLogic1  @0065405c  body=605  c=0/18 ---
//   callees: FUN_0078eb78, FUN_007c7eac, FUN_007ca4f8, FUN_007cc808, FUN_007ce3c0, FUN_007ce3cc, FUN_00863934, FUN_00863e74, ... +10 more


/* DWS-native: procedure GameObjectDoProcessFriendsStateLogic1(const gohandle, ffov, fcoltag_equal,
   fcountcolobjs_greater, fgroupstackindextoincval, fcoltagtoset: Integer; const fexecutestate:
   String; fhisrelquart_equal, fmyrelq_equal: Integer) */

void __stdcall
GameObjectDoProcessFriendsStateLogic1
          (int gohandle,int ffov,int fcoltag_equal,int fcountcolobjs_greater,
          int fgroupstackindextoincval,int fcoltagtoset,char *fexecutestate,int fhisrelquart_equal,
          int fmyrelq_equal)

{
  undefined *puVar1;
  char cVar2;
  bool bVar3;
  DMScriptRoot *pDVar4;
  TGameObject *pTVar5;
  int iVar6;
  undefined4 uVar7;
  int iVar8;
  int iVar9;
  uint uVar10;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_30;
  undefined1 *puStack_2c;
  undefined1 *puStack_28;
  char *local_18;
  int local_14;
  int local_10;
  int local_c;
  int local_8;
  
  puStack_28 = &stack0xfffffffc;
  local_18 = (char *)0x0;
  puStack_2c = &LAB_006542b9;
  uStack_30 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_30;
  pDVar4 = GetDMScriptRoot();
  pTVar5 = ValidateGameObjectHandle((undefined *)pDVar4,gohandle);
  if ((((pTVar5 != (TGameObject *)0x0) && (cVar2 = FUN_007c7eac(pTVar5), cVar2 != '\0')) &&
      (*(int *)&pTVar5->field_0x170 == fcoltag_equal)) &&
     (iVar6 = FUN_007ce3c0(pTVar5), fcountcolobjs_greater < iVar6)) {
    puVar1 = pTVar5->group_struct;
    if (puVar1 != (undefined *)0x0) {
      iVar6 = FUN_008642f8(*(undefined4 *)(puVar1 + 0x18),fgroupstackindextoincval);
      FUN_00864350(*(undefined4 *)(puVar1 + 0x18),fgroupstackindextoincval,iVar6 + 1);
    }
    *(int *)&pTVar5->field_0x170 = fcoltagtoset;
    local_14 = _StateMachine_GetStateByName
                         (*(undefined4 *)(*(int *)(pTVar5->sync_wrapper + 0x28) + 0x10),
                          fexecutestate);
    if (local_14 != -1) {
      uVar7 = _TGameObject_GetSyncContext(pTVar5);
      FUN_00863934(uVar7,local_14);
    }
    pDVar4 = GetDMScriptRoot();
    (**(code **)(**(int **)&pDVar4->field_0x54 + 0x48))();
    while (pTVar5 != (TGameObject *)0x0) {
      local_c = pTVar5->player_handle;
      iVar6 = FUN_007ce3c0(pTVar5);
      iVar6 = iVar6 + -1;
      if (-1 < iVar6) {
        do {
          iVar8 = FUN_007ce3cc(pTVar5,iVar6);
          cVar2 = FUN_007c7eac(iVar8);
          if (((((cVar2 != '\0') && (*(int *)(iVar8 + 0x170) == fcoltag_equal)) &&
               ((iVar9 = FUN_007ce3c0(iVar8), fcountcolobjs_greater < iVar9 &&
                ((local_10 = *(int *)(iVar8 + 0xa8), local_c == local_10 ||
                 (cVar2 = FUN_0078eb78(local_c,local_10), cVar2 != '\0')))))) &&
              (uVar10 = FUN_007cc808(iVar8,pTVar5), (uVar10 & 0x7f) == fhisrelquart_equal)) &&
             (uVar10 = FUN_007cc808(pTVar5,iVar8), (uVar10 & 0x7f) == fmyrelq_equal)) {
            pDVar4 = GetDMScriptRoot();
            FUN_0089e558(*(undefined4 *)&pDVar4->field_0x54,iVar8);
            local_8 = *(int *)(iVar8 + 0xac);
            if (local_8 != 0) {
              iVar9 = FUN_008642f8(*(undefined4 *)(local_8 + 0x18),fgroupstackindextoincval);
              FUN_00864350(*(undefined4 *)(local_8 + 0x18),fgroupstackindextoincval,iVar9 + 1);
            }
            *(int *)(iVar8 + 0x170) = fcoltagtoset;
            FUN_00863e74(*(undefined4 *)(*(int *)(*(int *)(iVar8 + 200) + 0x28) + 0x10),local_14,
                         &local_18);
            bVar3 = _System_LStrEqu(local_18,fexecutestate);
            if (bVar3) {
              FUN_007ca4f8(iVar8,local_14);
            }
            else {
              local_14 = _StateMachine_GetStateByName
                                   (*(undefined4 *)(*(int *)(*(int *)(iVar8 + 200) + 0x28) + 0x10),
                                    fexecutestate);
              if (local_14 != -1) {
                FUN_007ca4f8(iVar8,local_14);
              }
            }
          }
          iVar6 = iVar6 + -1;
        } while (iVar6 != -1);
      }
      pDVar4 = GetDMScriptRoot();
      pTVar5 = (TGameObject *)FUN_0089e560(*(undefined4 *)&pDVar4->field_0x54);
    }
  }
  *in_FS_OFFSET = uStack_30;
  puStack_28 = &LAB_006542c0;
  puStack_2c = (undefined1 *)0x6542b8;
  _System_LStrClr(&local_18);
  return;
}


// --- GameObjectDoProgressByHandle  @00657080  body=62  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _TCadencer_GetCurrentDelta


/* DWS-native: procedure GameObjectDoProgressByHandle(const gohnd: Integer) */

void __stdcall GameObjectDoProgressByHandle(int gohnd)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  undefined1 local_14 [16];
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,gohnd);
  if (pTVar2 != (TGameObject *)0x0) {
    pDVar1 = GetDMScriptRoot();
    _TCadencer_GetCurrentDelta(pDVar1->submanager->cadencer,local_14);
    (*(code *)pTVar2->vtable->Progress)(pTVar2,local_14);
  }
  return;
}


// --- GameObjectDoProgressDeltaByHandle  @006570c0  body=82  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _TCadencer_GetCurrentDelta


/* DWS-native: procedure GameObjectDoProgressDeltaByHandle(const gohnd: Integer; delta: Float) */

void __stdcall GameObjectDoProgressDeltaByHandle(int gohnd,float delta)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  double local_14;
  double local_c;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,gohnd);
  if (pTVar2 != (TGameObject *)0x0) {
    pDVar1 = GetDMScriptRoot();
    _TCadencer_GetCurrentDelta(pDVar1->submanager->cadencer,&local_14);
    *(double *)&pTVar2->leftover_delta_lo = local_c - (double)delta;
    local_14 = (double)delta;
    (*(code *)pTVar2->vtable->Progress)(pTVar2,&local_14);
  }
  return;
}


// --- GameObjectDoRayCastNormalize  @00650ad8  body=47  c=0/4 ---
//   callees: FUN_007c772c, FUN_007cef80, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectDoRayCastNormalize(gohandle: Integer; const useanimation:
   Boolean) */

void __stdcall GameObjectDoRayCastNormalize(int gohandle,bool useanimation)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  undefined4 uVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    uVar2 = FUN_007c772c(pTVar1);
    FUN_007cef80(pTVar1,uVar2,useanimation);
  }
  return;
}


// --- GameObjectDoRayCastTerrainByHandle  @006506e0  body=38  c=0/3 ---
//   callees: FUN_007cba68, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectDoRayCastTerrainByHandle(gohandle: Integer) */

void __stdcall GameObjectDoRayCastTerrainByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    pTVar1->field_0x15c = 0;
    FUN_007cba68(pTVar1,1);
  }
  return;
}


// --- GetGameObjectDoFindEnemyStateLogic0  @006547ac  body=165  c=0/8 ---
//   callees: FUN_0078ebd8, FUN_007c7eac, FUN_007ce3c0, FUN_007ce3cc, FUN_008642f8, GetDMScriptRoot, ValidateGameObjectHandle, _TGameObject_GetSyncContext


/* DWS-native: function GetGameObjectDoFindEnemyStateLogic0(const gohandle: Integer;
   fgameobjectstackindex, fgameobjectstackval_notequal, fgameobjectstackval_equal,
   fcstatestagstatemove_and, fcenummovewalk_lequal: Integer): Integer */

int __stdcall
GetGameObjectDoFindEnemyStateLogic0
          (int gohandle,int fgameobjectstackindex,int fgameobjectstackval_notequal,
          int fgameobjectstackval_equal,int fcstatestagstatemove_and,int fcenummovewalk_lequal)

{
  int iVar1;
  char cVar2;
  DMScriptRoot *root;
  TGameObject *pTVar3;
  int iVar4;
  int iVar5;
  undefined4 uVar6;
  int iVar7;
  
  root = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar3 != (TGameObject *)0x0) {
    iVar1 = pTVar3->player_handle;
    iVar4 = FUN_007ce3c0(pTVar3);
    iVar4 = iVar4 + -1;
    if (-1 < iVar4) {
      do {
        iVar5 = FUN_007ce3cc(pTVar3,iVar4);
        cVar2 = FUN_007c7eac(iVar5);
        if ((cVar2 != '\0') &&
           (cVar2 = FUN_0078ebd8(iVar1,*(undefined4 *)(iVar5 + 0xa8)), cVar2 != '\0')) {
          uVar6 = _TGameObject_GetSyncContext(iVar5);
          iVar7 = FUN_008642f8(uVar6,fgameobjectstackindex);
          if (iVar7 != fgameobjectstackval_notequal) {
            return iVar5;
          }
          if ((iVar7 == fgameobjectstackval_equal) &&
             ((int)(*(uint *)(iVar5 + 0x188) & fcstatestagstatemove_and) <= fcenummovewalk_lequal))
          {
            return iVar5;
          }
        }
        iVar4 = iVar4 + -1;
      } while (iVar4 != -1);
    }
  }
  return 0;
}


// --- GetGameObjectDoProcessFriendsStateLogic0  @00653f48  body=274  c=0/9 ---
//   callees: FUN_0078eb78, FUN_007c7eac, FUN_007cc808, FUN_007ce3c0, FUN_007ce3cc, FUN_007d1824, FUN_007d5d0c, GetDMScriptRoot, ... +1 more


/* DWS-native: function GetGameObjectDoProcessFriendsStateLogic0(const gohandle, ffov,
   fmycountcollidedobjects_greater, fhiscollidedtag_equal, fhiscollidedtag_gequal: Integer;
   fhisisendpointindex_equal: Boolean; fhisrelativequarter_notequal: Integer): Boolean */

bool __stdcall
GetGameObjectDoProcessFriendsStateLogic0
          (int gohandle,int ffov,int fmycountcollidedobjects_greater,int fhiscollidedtag_equal,
          int fhiscollidedtag_gequal,bool fhisisendpointindex_equal,int fhisrelativequarter_notequal
          )

{
  int iVar1;
  char cVar2;
  DMScriptRoot *root;
  TGameObject *pTVar3;
  int iVar4;
  uint uVar5;
  int iVar6;
  int iVar7;
  uint uVar8;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 uVar9;
  undefined4 extraout_ECX_01;
  
  root = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if ((pTVar3 != (TGameObject *)0x0) &&
     (iVar4 = FUN_007ce3c0(pTVar3), fmycountcollidedobjects_greater < iVar4)) {
    iVar4 = pTVar3->player_handle;
    uVar5 = FUN_007d5d0c(*(undefined4 *)&pTVar3->field_0xcc);
    iVar6 = FUN_007ce3c0(pTVar3);
    iVar6 = iVar6 + -1;
    if (-1 < iVar6) {
      do {
        iVar7 = FUN_007ce3cc(pTVar3,iVar6);
        iVar1 = *(int *)(iVar7 + 0xa8);
        cVar2 = FUN_007c7eac(iVar7);
        if ((((cVar2 != '\0') &&
             (((uVar9 = extraout_ECX, iVar1 == iVar4 ||
               (cVar2 = FUN_0078eb78(iVar4,iVar1), uVar9 = extraout_ECX_00, cVar2 != '\0')) &&
              (uVar8 = FUN_007cc808(pTVar3,iVar7,uVar9,(float)ffov),
              (uVar8 & 0x7f) == (uVar5 & 0x7f))))) &&
            (*(int *)(iVar7 + 0x170) != fhiscollidedtag_equal)) &&
           ((fhiscollidedtag_gequal <= *(int *)(iVar7 + 0x170) ||
            ((cVar2 = FUN_007d1824(*(undefined4 *)(iVar7 + 0xcc)),
             (bool)cVar2 == fhisisendpointindex_equal &&
             (uVar8 = FUN_007cc808(iVar7,pTVar3,extraout_ECX_01,(float)ffov),
             (uVar8 & 0x7f) != fhisrelativequarter_notequal)))))) {
          return false;
        }
        iVar6 = iVar6 + -1;
      } while (iVar6 != -1);
    }
  }
  return true;
}


// --- GetGameObjectDoProcessFriendsStateLogic3  @00654690  body=284  c=0/9 ---
//   callees: FUN_0078eb78, FUN_007c7eac, FUN_007cc808, FUN_007ce3c0, FUN_007ce3cc, FUN_007d1824, FUN_007d5d0c, GetDMScriptRoot, ... +1 more


/* DWS-native: function GetGameObjectDoProcessFriendsStateLogic3(const myhandle, gohandle: Integer;
   ffov, fcountcolobjs_greater: Integer; fisendpind_equal: Boolean; frelquart_notequal: Integer):
   Integer */

int __stdcall
GetGameObjectDoProcessFriendsStateLogic3
          (int myhandle,int gohandle,int ffov,int fcountcolobjs_greater,bool fisendpind_equal,
          int frelquart_notequal)

{
  int iVar1;
  int iVar2;
  char cVar3;
  DMScriptRoot *pDVar4;
  TGameObject *pTVar5;
  TGameObject *pTVar6;
  int iVar7;
  uint uVar8;
  TGameObject *pTVar9;
  uint uVar10;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 uVar11;
  undefined4 extraout_ECX_01;
  
  pDVar4 = GetDMScriptRoot();
  pTVar5 = ValidateGameObjectHandle((undefined *)pDVar4,myhandle);
  pDVar4 = GetDMScriptRoot();
  pTVar6 = ValidateGameObjectHandle((undefined *)pDVar4,gohandle);
  if ((pTVar5 != (TGameObject *)0x0) && (pTVar6 != (TGameObject *)0x0)) {
    iVar1 = pTVar6->player_handle;
    iVar7 = FUN_007ce3c0(pTVar6);
    if (fcountcolobjs_greater < iVar7) {
      uVar8 = FUN_007d5d0c(*(undefined4 *)&pTVar6->field_0xcc);
      iVar7 = FUN_007ce3c0(pTVar6);
      iVar7 = iVar7 + -1;
      if (-1 < iVar7) {
        do {
          pTVar9 = (TGameObject *)FUN_007ce3cc(pTVar6,iVar7);
          iVar2 = pTVar9->player_handle;
          if ((((pTVar9 != pTVar5) && (cVar3 = FUN_007c7eac(pTVar9), cVar3 != '\0')) &&
              (cVar3 = FUN_007d1824(*(undefined4 *)&pTVar9->field_0xcc),
              (bool)cVar3 == fisendpind_equal)) &&
             (((uVar11 = extraout_ECX, iVar2 == iVar1 ||
               (cVar3 = FUN_0078eb78(iVar1,iVar2), uVar11 = extraout_ECX_00, cVar3 != '\0')) &&
              ((uVar10 = FUN_007cc808(pTVar6,pTVar9,uVar11,(float)ffov),
               (uVar10 & 0x7f) == (uVar8 & 0x7f) &&
               (uVar10 = FUN_007cc808(pTVar9,pTVar6,extraout_ECX_01,(float)ffov),
               (uVar10 & 0x7f) != frelquart_notequal)))))) {
            return 0;
          }
          iVar7 = iVar7 + -1;
        } while (iVar7 != -1);
      }
    }
  }
  return 1;
}


