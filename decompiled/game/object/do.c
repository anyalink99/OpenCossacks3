// =============================================================== //
// Bucket: game/object/do
// Functions: 9
// =============================================================== //
//
// Table of contents:
//   GameObjectDoFastFrmAnimProgressChildrenByHandle              @ 0064fff8  body=62, callers=0
//   GameObjectDoProcessFriendsStateLogic1                        @ 0065405c  body=605, callers=0
//   GameObjectDoProgressByHandle                                 @ 00657080  body=62, callers=0
//   GameObjectDoProgressDeltaByHandle                            @ 006570c0  body=82, callers=0
//   GameObjectDoRayCastNormalize                                 @ 00650ad8  body=47, callers=0
//   GameObjectDoRayCastTerrainByHandle                           @ 006506e0  body=38, callers=0
//   GetGameObjectDoFindEnemyStateLogic0                          @ 006547ac  body=165, callers=0
//   GetGameObjectDoProcessFriendsStateLogic0                     @ 00653f48  body=274, callers=0
//   GetGameObjectDoProcessFriendsStateLogic3                     @ 00654690  body=284, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      0064fff8
// name:      GameObjectDoFastFrmAnimProgressChildrenByHandle
// signature: DWS-native: procedure GameObjectDoFastFrmAnimProgressChildrenByHandle(gohandle: Integer)
// body_size: 62
// callers (0): (none)
// callees (4): FUN_0050b6d4, FUN_00706090, FUN_007c4ea4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectDoFastFrmAnimProgressChildrenByHandle(gohandle: Integer) */

void __stdcall GameObjectDoFastFrmAnimProgressChildrenByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  undefined1 local_14 [16];
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    iVar3 = GetDMScriptRoot();
    FUN_0050b6d4(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x70),local_14);
    FUN_007c4ea4(iVar2,local_14);
  }
  return;
}


// ====================================================================== //
// addr:      0065405c
// name:      GameObjectDoProcessFriendsStateLogic1
// signature: DWS-native: procedure GameObjectDoProcessFriendsStateLogic1(const gohandle, ffov, fcoltag_equal, fcountcolobjs_greater, fgroupstackindextoincval, fcoltagtoset: Integer; const fexecutestate: String; fhisrelquart_equal, fmyrelq_equal: Integer)
// body_size: 605
// callers (0): (none)
// callees (18): FUN_00405400, FUN_0040be30, FUN_00706090, FUN_0078eb78, FUN_007c32ec, FUN_007c7eac, FUN_007ca4f8, FUN_007cc808, ... +10 more
// ====================================================================== //


/* DWS-native: procedure GameObjectDoProcessFriendsStateLogic1(const gohandle, ffov, fcoltag_equal,
   fcountcolobjs_greater, fgroupstackindextoincval, fcoltagtoset: Integer; const fexecutestate:
   String; fhisrelquart_equal, fmyrelq_equal: Integer) */

void __stdcall
GameObjectDoProcessFriendsStateLogic1
          (int gohandle,int ffov,int fcoltag_equal,int fcountcolobjs_greater,
          int fgroupstackindextoincval,int fcoltagtoset,char *fexecutestate,int fhisrelquart_equal,
          int fmyrelq_equal)

{
  undefined1 *puVar1;
  char cVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  uint uVar8;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_30;
  undefined1 *puStack_2c;
  undefined1 *puStack_28;
  undefined4 local_18;
  int local_14;
  int local_10;
  int local_c;
  int local_8;
  
  puStack_28 = &stack0xfffffffc;
  local_18 = 0;
  puStack_2c = &LAB_006542b9;
  uStack_30 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_30;
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_00706090(uVar3,gohandle);
  if ((((iVar4 != 0) && (cVar2 = FUN_007c7eac(iVar4), cVar2 != '\0')) &&
      (*(int *)(iVar4 + 0x170) == fcoltag_equal)) &&
     (iVar5 = FUN_007ce3c0(iVar4), fcountcolobjs_greater < iVar5)) {
    iVar5 = *(int *)(iVar4 + 0xac);
    if (iVar5 != 0) {
      iVar6 = FUN_008642f8(*(undefined4 *)(iVar5 + 0x18),fgroupstackindextoincval);
      FUN_00864350(*(undefined4 *)(iVar5 + 0x18),fgroupstackindextoincval,iVar6 + 1);
    }
    *(int *)(iVar4 + 0x170) = fcoltagtoset;
    local_14 = FUN_00863c3c(*(undefined4 *)(*(int *)(*(int *)(iVar4 + 200) + 0x28) + 0x10),
                            fexecutestate);
    if (local_14 != -1) {
      uVar3 = FUN_007c32ec(iVar4);
      FUN_00863934(uVar3,local_14);
    }
    iVar5 = GetDMScriptRoot();
    (**(code **)(**(int **)(iVar5 + 0x54) + 0x48))();
    for (; iVar4 != 0; iVar4 = FUN_0089e560(*(undefined4 *)(iVar4 + 0x54))) {
      local_c = *(int *)(iVar4 + 0xa8);
      iVar5 = FUN_007ce3c0(iVar4);
      iVar5 = iVar5 + -1;
      if (-1 < iVar5) {
        do {
          iVar6 = FUN_007ce3cc(iVar4,iVar5);
          cVar2 = FUN_007c7eac(iVar6);
          if (((((cVar2 != '\0') && (*(int *)(iVar6 + 0x170) == fcoltag_equal)) &&
               ((iVar7 = FUN_007ce3c0(iVar6), fcountcolobjs_greater < iVar7 &&
                ((local_10 = *(int *)(iVar6 + 0xa8), local_c == local_10 ||
                 (cVar2 = FUN_0078eb78(local_c,local_10), cVar2 != '\0')))))) &&
              (uVar8 = FUN_007cc808(iVar6,iVar4), (uVar8 & 0x7f) == fhisrelquart_equal)) &&
             (uVar8 = FUN_007cc808(iVar4,iVar6), (uVar8 & 0x7f) == fmyrelq_equal)) {
            iVar7 = GetDMScriptRoot();
            FUN_0089e558(*(undefined4 *)(iVar7 + 0x54),iVar6);
            local_8 = *(int *)(iVar6 + 0xac);
            if (local_8 != 0) {
              iVar7 = FUN_008642f8(*(undefined4 *)(local_8 + 0x18),fgroupstackindextoincval);
              FUN_00864350(*(undefined4 *)(local_8 + 0x18),fgroupstackindextoincval,iVar7 + 1);
            }
            *(int *)(iVar6 + 0x170) = fcoltagtoset;
            FUN_00863e74(*(undefined4 *)(*(int *)(*(int *)(iVar6 + 200) + 0x28) + 0x10),local_14,
                         &local_18);
            cVar2 = FUN_0040be30(local_18,fexecutestate);
            if (cVar2 == '\0') {
              local_14 = FUN_00863c3c(*(undefined4 *)(*(int *)(*(int *)(iVar6 + 200) + 0x28) + 0x10)
                                      ,fexecutestate);
              if (local_14 != -1) {
                FUN_007ca4f8(iVar6,local_14);
              }
            }
            else {
              FUN_007ca4f8(iVar6,local_14);
            }
          }
          iVar5 = iVar5 + -1;
        } while (iVar5 != -1);
      }
      iVar4 = GetDMScriptRoot();
    }
  }
  puVar1 = puStack_28;
  *in_FS_OFFSET = uStack_30;
  puStack_28 = &LAB_006542c0;
  puStack_2c = (undefined1 *)0x6542b8;
  FUN_00405400(&local_18,uStack_30,puVar1);
  return;
}


// ====================================================================== //
// addr:      00657080
// name:      GameObjectDoProgressByHandle
// signature: DWS-native: procedure GameObjectDoProgressByHandle(const gohnd: Integer)
// body_size: 62
// callers (0): (none)
// callees (3): FUN_0050b6d4, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectDoProgressByHandle(const gohnd: Integer) */

void __stdcall GameObjectDoProgressByHandle(int gohnd)

{
  undefined4 uVar1;
  int *piVar2;
  int iVar3;
  undefined1 local_14 [16];
  
  uVar1 = GetDMScriptRoot();
  piVar2 = (int *)FUN_00706090(uVar1,gohnd);
  if (piVar2 != (int *)0x0) {
    iVar3 = GetDMScriptRoot();
    FUN_0050b6d4(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x70),local_14);
    (**(code **)(*piVar2 + 0x30))(piVar2,local_14);
  }
  return;
}


// ====================================================================== //
// addr:      006570c0
// name:      GameObjectDoProgressDeltaByHandle
// signature: DWS-native: procedure GameObjectDoProgressDeltaByHandle(const gohnd: Integer; delta: Float)
// body_size: 82
// callers (0): (none)
// callees (3): FUN_0050b6d4, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectDoProgressDeltaByHandle(const gohnd: Integer; delta: Float) */

void __stdcall GameObjectDoProgressDeltaByHandle(int gohnd,float delta)

{
  undefined4 uVar1;
  int *piVar2;
  int iVar3;
  double local_14;
  double local_c;
  
  uVar1 = GetDMScriptRoot();
  piVar2 = (int *)FUN_00706090(uVar1,gohnd);
  if (piVar2 != (int *)0x0) {
    iVar3 = GetDMScriptRoot();
    FUN_0050b6d4(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x70),&local_14);
    *(double *)(piVar2 + 0x52) = local_c - (double)delta;
    local_14 = (double)delta;
    (**(code **)(*piVar2 + 0x30))(piVar2,&local_14);
  }
  return;
}


// ====================================================================== //
// addr:      00650ad8
// name:      GameObjectDoRayCastNormalize
// signature: DWS-native: procedure GameObjectDoRayCastNormalize(gohandle: Integer; const useanimation: Boolean)
// body_size: 47
// callers (0): (none)
// callees (4): FUN_00706090, FUN_007c772c, FUN_007cef80, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectDoRayCastNormalize(gohandle: Integer; const useanimation:
   Boolean) */

void __stdcall GameObjectDoRayCastNormalize(int gohandle,bool useanimation)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    uVar1 = FUN_007c772c(iVar2);
    FUN_007cef80(iVar2,uVar1,useanimation);
  }
  return;
}


// ====================================================================== //
// addr:      006506e0
// name:      GameObjectDoRayCastTerrainByHandle
// signature: DWS-native: procedure GameObjectDoRayCastTerrainByHandle(gohandle: Integer)
// body_size: 38
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007cba68, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectDoRayCastTerrainByHandle(gohandle: Integer) */

void __stdcall GameObjectDoRayCastTerrainByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    *(undefined1 *)(iVar2 + 0x15c) = 0;
    FUN_007cba68(iVar2,1);
  }
  return;
}


// ====================================================================== //
// addr:      006547ac
// name:      GetGameObjectDoFindEnemyStateLogic0
// signature: DWS-native: function GetGameObjectDoFindEnemyStateLogic0(const gohandle: Integer; fgameobjectstackindex, fgameobjectstackval_notequal, fgameobjectstackval_equal, fcstatestagstatemove_and, fcenummovewalk_lequal: Integer): Integer
// body_size: 165
// callers (0): (none)
// callees (8): FUN_00706090, FUN_0078ebd8, FUN_007c32ec, FUN_007c7eac, FUN_007ce3c0, FUN_007ce3cc, FUN_008642f8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectDoFindEnemyStateLogic0(const gohandle: Integer;
   fgameobjectstackindex, fgameobjectstackval_notequal, fgameobjectstackval_equal,
   fcstatestagstatemove_and, fcenummovewalk_lequal: Integer): Integer */

int __stdcall
GetGameObjectDoFindEnemyStateLogic0
          (int gohandle,int fgameobjectstackindex,int fgameobjectstackval_notequal,
          int fgameobjectstackval_equal,int fcstatestagstatemove_and,int fcenummovewalk_lequal)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined4 uVar6;
  int iVar7;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 != 0) {
    uVar2 = *(undefined4 *)(iVar3 + 0xa8);
    iVar4 = FUN_007ce3c0(iVar3);
    iVar4 = iVar4 + -1;
    if (-1 < iVar4) {
      do {
        iVar5 = FUN_007ce3cc(iVar3,iVar4);
        cVar1 = FUN_007c7eac(iVar5);
        if ((cVar1 != '\0') &&
           (cVar1 = FUN_0078ebd8(uVar2,*(undefined4 *)(iVar5 + 0xa8)), cVar1 != '\0')) {
          uVar6 = FUN_007c32ec(iVar5);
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


// ====================================================================== //
// addr:      00653f48
// name:      GetGameObjectDoProcessFriendsStateLogic0
// signature: DWS-native: function GetGameObjectDoProcessFriendsStateLogic0(const gohandle, ffov, fmycountcollidedobjects_greater, fhiscollidedtag_equal, fhiscollidedtag_gequal: Integer; fhisisendpointindex_equal: Boolean; fhisrelativequarter_notequal: Integer): Boolean
// body_size: 274
// callers (0): (none)
// callees (9): FUN_00706090, FUN_0078eb78, FUN_007c7eac, FUN_007cc808, FUN_007ce3c0, FUN_007ce3cc, FUN_007d1824, FUN_007d5d0c, ... +1 more
// ====================================================================== //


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
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  uint uVar6;
  int iVar7;
  int iVar8;
  uint uVar9;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 extraout_ECX_01;
  
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_00706090(uVar3,gohandle);
  if ((iVar4 != 0) && (iVar5 = FUN_007ce3c0(iVar4), fmycountcollidedobjects_greater < iVar5)) {
    iVar5 = *(int *)(iVar4 + 0xa8);
    uVar6 = FUN_007d5d0c(*(undefined4 *)(iVar4 + 0xcc));
    iVar7 = FUN_007ce3c0(iVar4);
    iVar7 = iVar7 + -1;
    if (-1 < iVar7) {
      do {
        iVar8 = FUN_007ce3cc(iVar4,iVar7);
        iVar1 = *(int *)(iVar8 + 0xa8);
        cVar2 = FUN_007c7eac(iVar8);
        if ((((cVar2 != '\0') &&
             (((uVar3 = extraout_ECX, iVar1 == iVar5 ||
               (cVar2 = FUN_0078eb78(iVar5,iVar1), uVar3 = extraout_ECX_00, cVar2 != '\0')) &&
              (uVar9 = FUN_007cc808(iVar4,iVar8,uVar3,(float)ffov), (uVar9 & 0x7f) == (uVar6 & 0x7f)
              )))) && (*(int *)(iVar8 + 0x170) != fhiscollidedtag_equal)) &&
           ((fhiscollidedtag_gequal <= *(int *)(iVar8 + 0x170) ||
            ((cVar2 = FUN_007d1824(*(undefined4 *)(iVar8 + 0xcc)),
             (bool)cVar2 == fhisisendpointindex_equal &&
             (uVar9 = FUN_007cc808(iVar8,iVar4,extraout_ECX_01,(float)ffov),
             (uVar9 & 0x7f) != fhisrelativequarter_notequal)))))) {
          return false;
        }
        iVar7 = iVar7 + -1;
      } while (iVar7 != -1);
    }
  }
  return true;
}


// ====================================================================== //
// addr:      00654690
// name:      GetGameObjectDoProcessFriendsStateLogic3
// signature: DWS-native: function GetGameObjectDoProcessFriendsStateLogic3(const myhandle, gohandle: Integer; ffov, fcountcolobjs_greater: Integer; fisendpind_equal: Boolean; frelquart_notequal: Integer): Integer
// body_size: 284
// callers (0): (none)
// callees (9): FUN_00706090, FUN_0078eb78, FUN_007c7eac, FUN_007cc808, FUN_007ce3c0, FUN_007ce3cc, FUN_007d1824, FUN_007d5d0c, ... +1 more
// ====================================================================== //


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
  undefined4 uVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  uint uVar8;
  int iVar9;
  uint uVar10;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 extraout_ECX_01;
  
  uVar4 = GetDMScriptRoot();
  iVar5 = FUN_00706090(uVar4,myhandle);
  uVar4 = GetDMScriptRoot();
  iVar6 = FUN_00706090(uVar4,gohandle);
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
              ) && (((uVar4 = extraout_ECX, iVar2 == iVar1 ||
                     (cVar3 = FUN_0078eb78(iVar1,iVar2), uVar4 = extraout_ECX_00, cVar3 != '\0')) &&
                    ((uVar10 = FUN_007cc808(iVar6,iVar9,uVar4,(float)ffov),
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


