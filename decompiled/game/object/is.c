// =============================================================== //
// Bucket: game/object/is
// Functions: 8
// =============================================================== //
//
// Table of contents:
//   GameObjectIsSeasonMaterialCompatible                         @ 00653990  body=280, c=0/8
//   GameObjectIsSeasonMaterialSame                               @ 00653abc  body=397, c=0/9
//   GetGameObjectIsEndPointIndexByHandle                         @ 0064d96c  body=39, c=0/3
//   GetGameObjectIsGreenPointIndexByHandle                       @ 0064dc68  body=39, c=0/3
//   GetGameObjectIsObservationRotatingEndByHandle                @ 0064d91c  body=39, c=0/3
//   GetGameObjectIsParent                                        @ 00653058  body=34, c=0/2
//   GetGameObjectIsStartPointIndexByHandle                       @ 0064dcb8  body=39, c=0/3
//   GetGameObjectIsVolumeClippedByHandle                         @ 00652d30  body=85, c=0/3
//
// =============================================================== //

// --- GameObjectIsSeasonMaterialCompatible  @00653990  body=280  c=0/8 ---
//   callees: FUN_007c749c, FUN_007c7ca4, FUN_007c7cd4, FUN_0083f060, FUN_00846754, GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrArrayClr


/* DWS-native: function GameObjectIsSeasonMaterialCompatible(const gohandle, season: Integer):
   Boolean */

bool __stdcall GameObjectIsSeasonMaterialCompatible(int gohandle,int season)

{
  char cVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  int iVar3;
  undefined4 uVar4;
  char **array_ptr;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_2c;
  undefined1 *puStack_28;
  undefined1 *puStack_24;
  char *local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_24 = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  local_10 = 0;
  local_14 = (char *)0x0;
  puStack_28 = &LAB_00653aa8;
  uStack_2c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_2c;
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (((pTVar2 != (TGameObject *)0x0) &&
      (cVar1 = FUN_00846754(pTVar2->sync_wrapper,*(undefined4 *)(pTVar2->sync_wrapper + 0x24)),
      cVar1 != '\0')) && (iVar3 = FUN_007c7cd4(pTVar2), -1 < iVar3)) {
    uVar4 = FUN_007c749c(pTVar2);
    iVar3 = FUN_0083f060(*(undefined4 *)(pTVar2->sync_wrapper + 0x24),uVar4);
    if ((iVar3 != 0) && (*(char *)(iVar3 + 0x18) != '\0')) {
      if (season == 0) {
        FUN_007c7ca4(pTVar2,&local_8);
        (**(code **)(**(int **)(iVar3 + 0x1c) + 0x54))(*(int **)(iVar3 + 0x1c),local_8);
      }
      else if (season == 1) {
        FUN_007c7ca4(pTVar2,&local_c);
        (**(code **)(**(int **)(iVar3 + 0x20) + 0x54))(*(int **)(iVar3 + 0x20),local_c);
      }
      else if (season == 2) {
        FUN_007c7ca4(pTVar2,&local_10);
        (**(code **)(**(int **)(iVar3 + 0x24) + 0x54))(*(int **)(iVar3 + 0x24),local_10);
      }
      else if (season == 3) {
        FUN_007c7ca4(pTVar2,&local_14);
        (**(code **)(**(int **)(iVar3 + 0x28) + 0x54))(*(int **)(iVar3 + 0x28),local_14);
      }
    }
  }
  *in_FS_OFFSET = uStack_2c;
  puStack_24 = &LAB_00653aaf;
  array_ptr = &local_14;
  puStack_28 = (undefined1 *)0x653aa7;
  _System_LStrArrayClr(array_ptr,4);
  return SUB41(array_ptr,0);
}


// --- GameObjectIsSeasonMaterialSame  @00653abc  body=397  c=0/9 ---
//   callees: FUN_007c749c, FUN_007c7ca4, FUN_007c7cd4, FUN_0083f060, FUN_00846754, GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrArrayClr, ... +1 more


/* DWS-native: function GameObjectIsSeasonMaterialSame(const gohandle: Integer): Boolean */

bool __stdcall GameObjectIsSeasonMaterialSame(int gohandle)

{
  char *a;
  char cVar1;
  bool bVar2;
  DMScriptRoot *root;
  TGameObject *pTVar3;
  int iVar4;
  undefined4 uVar5;
  int iVar6;
  char **array_ptr;
  char *unaff_EBX;
  char *unaff_ESI;
  char *unaff_EDI;
  undefined4 *in_FS_OFFSET;
  char *local_28;
  char *local_24;
  char *local_20;
  char *local_10;
  char *local_c;
  undefined4 uStack_8;
  
  local_20 = &stack0xfffffffc;
  local_10 = &DAT_00000004;
  do {
    local_10 = local_10 + -1;
  } while (local_10 != (char *)0x0);
  local_24 = &LAB_00653c49;
  local_28 = (char *)*in_FS_OFFSET;
  *in_FS_OFFSET = &local_28;
  uStack_8 = 0;
  root = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar3 != (TGameObject *)0x0) {
    cVar1 = FUN_00846754(pTVar3->sync_wrapper,*(undefined4 *)(pTVar3->sync_wrapper + 0x24));
    if (cVar1 != '\0') {
      iVar4 = FUN_007c7cd4(pTVar3);
      if (-1 < iVar4) {
        uVar5 = FUN_007c749c(pTVar3);
        iVar4 = FUN_0083f060(*(undefined4 *)(pTVar3->sync_wrapper + 0x24),uVar5);
        if ((iVar4 != 0) && (*(char *)(iVar4 + 0x18) != '\0')) {
          iVar6 = (**(code **)(**(int **)(iVar4 + 0x1c) + 0x14))();
          if (0 < iVar6) {
            iVar6 = (**(code **)(**(int **)(iVar4 + 0x20) + 0x14))();
            if (0 < iVar6) {
              iVar6 = (**(code **)(**(int **)(iVar4 + 0x24) + 0x14))();
              if (0 < iVar6) {
                iVar6 = (**(code **)(**(int **)(iVar4 + 0x28) + 0x14))();
                if (0 < iVar6) {
                  (**(code **)(**(int **)(iVar4 + 0x1c) + 0xc))(*(int **)(iVar4 + 0x1c),0,&local_c);
                  FUN_007c7ca4(pTVar3,&local_10);
                  bVar2 = _System_LStrEqu(local_c,local_10);
                  if (bVar2) {
                    (**(code **)(**(int **)(iVar4 + 0x20) + 0xc))
                              (*(int **)(iVar4 + 0x20),0,&stack0xffffffec);
                    FUN_007c7ca4(pTVar3,&stack0xffffffe8);
                    bVar2 = _System_LStrEqu(unaff_EBX,unaff_ESI);
                    if (bVar2) {
                      (**(code **)(**(int **)(iVar4 + 0x24) + 0xc))
                                (*(int **)(iVar4 + 0x24),0,&stack0xffffffe4);
                      FUN_007c7ca4(pTVar3,&local_20);
                      bVar2 = _System_LStrEqu(unaff_EDI,local_20);
                      if (bVar2) {
                        (**(code **)(**(int **)(iVar4 + 0x28) + 0xc))
                                  (*(int **)(iVar4 + 0x28),0,&local_24);
                        a = local_24;
                        FUN_007c7ca4(pTVar3,&local_28);
                        bVar2 = _System_LStrEqu(a,local_28);
                        if (bVar2) {
                          uStack_8 = CONCAT13(1,(undefined3)uStack_8);
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
  }
  *in_FS_OFFSET = local_28;
  local_20 = &LAB_00653c50;
  array_ptr = &local_28;
  local_24 = (char *)0x653c48;
  _System_LStrArrayClr(array_ptr,8);
  return SUB41(array_ptr,0);
}


// --- GetGameObjectIsEndPointIndexByHandle  @0064d96c  body=39  c=0/3 ---
//   callees: FUN_007d1824, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectIsEndPointIndexByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectIsEndPointIndexByHandle(int gohandle)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 == (TGameObject *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007d1824(*(undefined4 *)&pTVar2->field_0xcc);
  }
  return (bool)uVar1;
}


// --- GetGameObjectIsGreenPointIndexByHandle  @0064dc68  body=39  c=0/3 ---
//   callees: FUN_007d1968, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectIsGreenPointIndexByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectIsGreenPointIndexByHandle(int gohandle)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 == (TGameObject *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007d1968(*(undefined4 *)&pTVar2->field_0xcc);
  }
  return (bool)uVar1;
}


// --- GetGameObjectIsObservationRotatingEndByHandle  @0064d91c  body=39  c=0/3 ---
//   callees: FUN_007d2458, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectIsObservationRotatingEndByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectIsObservationRotatingEndByHandle(int gohandle)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 == (TGameObject *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007d2458(*(undefined4 *)&pTVar2->field_0xcc);
  }
  return (bool)uVar1;
}


// --- GetGameObjectIsParent  @00653058  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectIsParent(const gohandle: Integer): Boolean */

bool __stdcall GetGameObjectIsParent(int gohandle)

{
  byte bVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 == (TGameObject *)0x0) {
    bVar1 = 0;
  }
  else {
    bVar1 = pTVar2->collision_radius_uses_vector;
  }
  return (bool)bVar1;
}


// --- GetGameObjectIsStartPointIndexByHandle  @0064dcb8  body=39  c=0/3 ---
//   callees: FUN_007d1a24, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectIsStartPointIndexByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectIsStartPointIndexByHandle(int gohandle)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 == (TGameObject *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007d1a24(*(undefined4 *)&pTVar2->field_0xcc);
  }
  return (bool)uVar1;
}


// --- GetGameObjectIsVolumeClippedByHandle  @00652d30  body=85  c=0/3 ---
//   callees: FUN_007101ec, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectIsVolumeClippedByHandle(const gohandle: Integer): Boolean */

bool __stdcall GetGameObjectIsVolumeClippedByHandle(int gohandle)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  TGameObject *pTVar3;
  int iVar4;
  
  pDVar2 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar2,gohandle);
  if (pTVar3 == (TGameObject *)0x0) {
    bVar1 = false;
  }
  else if (pTVar3->collision_radius_uses_vector == 0) {
    bVar1 = false;
  }
  else {
    pDVar2 = GetDMScriptRoot();
    iVar4 = FUN_007101ec(pDVar2->submanager);
    bVar1 = *(int *)(*(int *)(*(int *)(iVar4 + 0x34) + 0xb0) + 0x150) <=
            *(int *)(pTVar3->collision_data + 0x10);
  }
  return bVar1;
}


