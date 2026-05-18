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
//   callees: FUN_0050b6d4, FUN_007c4ea4, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectDoFastFrmAnimProgressChildrenByHandle(gohandle: Integer) */

void __stdcall GameObjectDoFastFrmAnimProgressChildrenByHandle(int gohandle)

{
  undefined *puVar1;
  int iVar2;
  undefined1 local_14 [16];
  
  puVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(puVar1,gohandle);
  if (iVar2 != 0) {
    puVar1 = GetDMScriptRoot();
    FUN_0050b6d4(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x70),local_14);
    FUN_007c4ea4(iVar2,local_14);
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
  char cVar1;
  bool bVar2;
  undefined *puVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  undefined4 uVar7;
  int iVar8;
  uint uVar9;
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
  puVar3 = GetDMScriptRoot();
  iVar4 = ValidateGameObjectHandle(puVar3,gohandle);
  if ((((iVar4 != 0) && (cVar1 = FUN_007c7eac(iVar4), cVar1 != '\0')) &&
      (*(int *)(iVar4 + 0x170) == fcoltag_equal)) &&
     (iVar5 = FUN_007ce3c0(iVar4), fcountcolobjs_greater < iVar5)) {
    iVar5 = *(int *)(iVar4 + 0xac);
    if (iVar5 != 0) {
      iVar6 = FUN_008642f8(*(undefined4 *)(iVar5 + 0x18),fgroupstackindextoincval);
      FUN_00864350(*(undefined4 *)(iVar5 + 0x18),fgroupstackindextoincval,iVar6 + 1);
    }
    *(int *)(iVar4 + 0x170) = fcoltagtoset;
    local_14 = _StateMachine_GetStateByName
                         (*(undefined4 *)(*(int *)(*(int *)(iVar4 + 200) + 0x28) + 0x10),
                          fexecutestate);
    if (local_14 != -1) {
      uVar7 = _TGameObject_GetSyncContext(iVar4);
      FUN_00863934(uVar7,local_14);
    }
    puVar3 = GetDMScriptRoot();
    (**(code **)(**(int **)(puVar3 + 0x54) + 0x48))();
    while (iVar4 != 0) {
      local_c = *(int *)(iVar4 + 0xa8);
      iVar5 = FUN_007ce3c0(iVar4);
      iVar5 = iVar5 + -1;
      if (-1 < iVar5) {
        do {
          iVar6 = FUN_007ce3cc(iVar4,iVar5);
          cVar1 = FUN_007c7eac(iVar6);
          if (((((cVar1 != '\0') && (*(int *)(iVar6 + 0x170) == fcoltag_equal)) &&
               ((iVar8 = FUN_007ce3c0(iVar6), fcountcolobjs_greater < iVar8 &&
                ((local_10 = *(int *)(iVar6 + 0xa8), local_c == local_10 ||
                 (cVar1 = FUN_0078eb78(local_c,local_10), cVar1 != '\0')))))) &&
              (uVar9 = FUN_007cc808(iVar6,iVar4), (uVar9 & 0x7f) == fhisrelquart_equal)) &&
             (uVar9 = FUN_007cc808(iVar4,iVar6), (uVar9 & 0x7f) == fmyrelq_equal)) {
            puVar3 = GetDMScriptRoot();
            FUN_0089e558(*(undefined4 *)(puVar3 + 0x54),iVar6);
            local_8 = *(int *)(iVar6 + 0xac);
            if (local_8 != 0) {
              iVar8 = FUN_008642f8(*(undefined4 *)(local_8 + 0x18),fgroupstackindextoincval);
              FUN_00864350(*(undefined4 *)(local_8 + 0x18),fgroupstackindextoincval,iVar8 + 1);
            }
            *(int *)(iVar6 + 0x170) = fcoltagtoset;
            FUN_00863e74(*(undefined4 *)(*(int *)(*(int *)(iVar6 + 200) + 0x28) + 0x10),local_14,
                         &local_18);
            bVar2 = _System_LStrEqu(local_18,fexecutestate);
            if (bVar2) {
              FUN_007ca4f8(iVar6,local_14);
            }
            else {
              local_14 = _StateMachine_GetStateByName
                                   (*(undefined4 *)(*(int *)(*(int *)(iVar6 + 200) + 0x28) + 0x10),
                                    fexecutestate);
              if (local_14 != -1) {
                FUN_007ca4f8(iVar6,local_14);
              }
            }
          }
          iVar5 = iVar5 + -1;
        } while (iVar5 != -1);
      }
      puVar3 = GetDMScriptRoot();
      iVar4 = FUN_0089e560(*(undefined4 *)(puVar3 + 0x54));
    }
  }
  *in_FS_OFFSET = uStack_30;
  puStack_28 = &LAB_006542c0;
  puStack_2c = (undefined1 *)0x6542b8;
  _System_LStrClr(&local_18);
  return;
}


// --- GameObjectDoProgressByHandle  @00657080  body=62  c=0/3 ---
//   callees: FUN_0050b6d4, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectDoProgressByHandle(const gohnd: Integer) */

void __stdcall GameObjectDoProgressByHandle(int gohnd)

{
  undefined *puVar1;
  int *piVar2;
  undefined1 local_14 [16];
  
  puVar1 = GetDMScriptRoot();
  piVar2 = (int *)ValidateGameObjectHandle(puVar1,gohnd);
  if (piVar2 != (int *)0x0) {
    puVar1 = GetDMScriptRoot();
    FUN_0050b6d4(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x70),local_14);
    (**(code **)(*piVar2 + 0x30))(piVar2,local_14);
  }
  return;
}


// --- GameObjectDoProgressDeltaByHandle  @006570c0  body=82  c=0/3 ---
//   callees: FUN_0050b6d4, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectDoProgressDeltaByHandle(const gohnd: Integer; delta: Float) */

void __stdcall GameObjectDoProgressDeltaByHandle(int gohnd,float delta)

{
  undefined *puVar1;
  int *piVar2;
  double local_14;
  double local_c;
  
  puVar1 = GetDMScriptRoot();
  piVar2 = (int *)ValidateGameObjectHandle(puVar1,gohnd);
  if (piVar2 != (int *)0x0) {
    puVar1 = GetDMScriptRoot();
    FUN_0050b6d4(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x70),&local_14);
    *(double *)(piVar2 + 0x52) = local_c - (double)delta;
    local_14 = (double)delta;
    (**(code **)(*piVar2 + 0x30))(piVar2,&local_14);
  }
  return;
}


// --- GameObjectDoRayCastNormalize  @00650ad8  body=47  c=0/4 ---
//   callees: FUN_007c772c, FUN_007cef80, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectDoRayCastNormalize(gohandle: Integer; const useanimation:
   Boolean) */

void __stdcall GameObjectDoRayCastNormalize(int gohandle,bool useanimation)

{
  undefined *root;
  int iVar1;
  undefined4 uVar2;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,gohandle);
  if (iVar1 != 0) {
    uVar2 = FUN_007c772c(iVar1);
    FUN_007cef80(iVar1,uVar2,useanimation);
  }
  return;
}


// --- GameObjectDoRayCastTerrainByHandle  @006506e0  body=38  c=0/3 ---
//   callees: FUN_007cba68, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectDoRayCastTerrainByHandle(gohandle: Integer) */

void __stdcall GameObjectDoRayCastTerrainByHandle(int gohandle)

{
  undefined *root;
  int iVar1;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,gohandle);
  if (iVar1 != 0) {
    *(undefined1 *)(iVar1 + 0x15c) = 0;
    FUN_007cba68(iVar1,1);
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
  undefined4 uVar1;
  char cVar2;
  undefined *root;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined4 uVar6;
  int iVar7;
  
  root = GetDMScriptRoot();
  iVar3 = ValidateGameObjectHandle(root,gohandle);
  if (iVar3 != 0) {
    uVar1 = *(undefined4 *)(iVar3 + 0xa8);
    iVar4 = FUN_007ce3c0(iVar3);
    iVar4 = iVar4 + -1;
    if (-1 < iVar4) {
      do {
        iVar5 = FUN_007ce3cc(iVar3,iVar4);
        cVar2 = FUN_007c7eac(iVar5);
        if ((cVar2 != '\0') &&
           (cVar2 = FUN_0078ebd8(uVar1,*(undefined4 *)(iVar5 + 0xa8)), cVar2 != '\0')) {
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
  undefined *root;
  int iVar3;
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
  iVar3 = ValidateGameObjectHandle(root,gohandle);
  if ((iVar3 != 0) && (iVar4 = FUN_007ce3c0(iVar3), fmycountcollidedobjects_greater < iVar4)) {
    iVar4 = *(int *)(iVar3 + 0xa8);
    uVar5 = FUN_007d5d0c(*(undefined4 *)(iVar3 + 0xcc));
    iVar6 = FUN_007ce3c0(iVar3);
    iVar6 = iVar6 + -1;
    if (-1 < iVar6) {
      do {
        iVar7 = FUN_007ce3cc(iVar3,iVar6);
        iVar1 = *(int *)(iVar7 + 0xa8);
        cVar2 = FUN_007c7eac(iVar7);
        if ((((cVar2 != '\0') &&
             (((uVar9 = extraout_ECX, iVar1 == iVar4 ||
               (cVar2 = FUN_0078eb78(iVar4,iVar1), uVar9 = extraout_ECX_00, cVar2 != '\0')) &&
              (uVar8 = FUN_007cc808(iVar3,iVar7,uVar9,(float)ffov), (uVar8 & 0x7f) == (uVar5 & 0x7f)
              )))) && (*(int *)(iVar7 + 0x170) != fhiscollidedtag_equal)) &&
           ((fhiscollidedtag_gequal <= *(int *)(iVar7 + 0x170) ||
            ((cVar2 = FUN_007d1824(*(undefined4 *)(iVar7 + 0xcc)),
             (bool)cVar2 == fhisisendpointindex_equal &&
             (uVar8 = FUN_007cc808(iVar7,iVar3,extraout_ECX_01,(float)ffov),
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
  undefined *puVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  uint uVar8;
  int iVar9;
  uint uVar10;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 uVar11;
  undefined4 extraout_ECX_01;
  
  puVar4 = GetDMScriptRoot();
  iVar5 = ValidateGameObjectHandle(puVar4,myhandle);
  puVar4 = GetDMScriptRoot();
  iVar6 = ValidateGameObjectHandle(puVar4,gohandle);
  if ((iVar5 != 0) && (iVar6 != 0)) {
    iVar1 = *(int *)(iVar6 + 0xa8);
    iVar7 = FUN_007ce3c0(iVar6);
    if (fcountcolobjs_greater < iVar7) {
      uVar8 = FUN_007d5d0c(*(undefined4 *)(iVar6 + 0xcc));
      iVar7 = FUN_007ce3c0(iVar6);
      iVar7 = iVar7 + -1;
      if (-1 < iVar7) {
        do {
          iVar9 = FUN_007ce3cc(iVar6,iVar7);
          iVar2 = *(int *)(iVar9 + 0xa8);
          if ((((iVar9 != iVar5) && (cVar3 = FUN_007c7eac(iVar9), cVar3 != '\0')) &&
              (cVar3 = FUN_007d1824(*(undefined4 *)(iVar9 + 0xcc)), (bool)cVar3 == fisendpind_equal)
              ) && (((uVar11 = extraout_ECX, iVar2 == iVar1 ||
                     (cVar3 = FUN_0078eb78(iVar1,iVar2), uVar11 = extraout_ECX_00, cVar3 != '\0'))
                    && ((uVar10 = FUN_007cc808(iVar6,iVar9,uVar11,(float)ffov),
                        (uVar10 & 0x7f) == (uVar8 & 0x7f) &&
                        (uVar10 = FUN_007cc808(iVar9,iVar6,extraout_ECX_01,(float)ffov),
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


