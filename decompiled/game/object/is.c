// =============================================================== //
// Bucket: game/object/is
// Functions: 8
// =============================================================== //
//
// Table of contents:
//   GameObjectIsSeasonMaterialCompatible                         @ 00653990  body=280, callers=0
//   GameObjectIsSeasonMaterialSame                               @ 00653abc  body=397, callers=0
//   GetGameObjectIsEndPointIndexByHandle                         @ 0064d96c  body=39, callers=0
//   GetGameObjectIsGreenPointIndexByHandle                       @ 0064dc68  body=39, callers=0
//   GetGameObjectIsObservationRotatingEndByHandle                @ 0064d91c  body=39, callers=0
//   GetGameObjectIsParent                                        @ 00653058  body=34, callers=0
//   GetGameObjectIsStartPointIndexByHandle                       @ 0064dcb8  body=39, callers=0
//   GetGameObjectIsVolumeClippedByHandle                         @ 00652d30  body=85, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      00653990
// name:      GameObjectIsSeasonMaterialCompatible
// signature: DWS-native: function GameObjectIsSeasonMaterialCompatible(const gohandle, season: Integer): Boolean
// body_size: 280
// callers (0): (none)
// callees (8): FUN_00405424, FUN_00706090, FUN_007c749c, FUN_007c7ca4, FUN_007c7cd4, FUN_0083f060, FUN_00846754, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GameObjectIsSeasonMaterialCompatible(const gohandle, season: Integer):
   Boolean */

bool __stdcall GameObjectIsSeasonMaterialCompatible(int gohandle,int season)

{
  undefined1 *puVar1;
  char cVar2;
  undefined1 uVar3;
  undefined4 uVar4;
  int iVar5;
  int iVar6;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_2c;
  undefined1 *puStack_28;
  undefined1 *puStack_24;
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_24 = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  local_10 = 0;
  local_14 = 0;
  puStack_28 = &LAB_00653aa8;
  uStack_2c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_2c;
  uVar4 = GetDMScriptRoot();
  iVar5 = FUN_00706090(uVar4,gohandle);
  if (((iVar5 != 0) &&
      (cVar2 = FUN_00846754(*(int *)(iVar5 + 200),*(undefined4 *)(*(int *)(iVar5 + 200) + 0x24)),
      cVar2 != '\0')) && (iVar6 = FUN_007c7cd4(iVar5), -1 < iVar6)) {
    uVar4 = FUN_007c749c(iVar5);
    iVar6 = FUN_0083f060(*(undefined4 *)(*(int *)(iVar5 + 200) + 0x24),uVar4);
    if ((iVar6 != 0) && (*(char *)(iVar6 + 0x18) != '\0')) {
      if (season == 0) {
        FUN_007c7ca4(iVar5,&local_8);
        (**(code **)(**(int **)(iVar6 + 0x1c) + 0x54))(*(int **)(iVar6 + 0x1c),local_8);
      }
      else if (season == 1) {
        FUN_007c7ca4(iVar5,&local_c);
        (**(code **)(**(int **)(iVar6 + 0x20) + 0x54))(*(int **)(iVar6 + 0x20),local_c);
      }
      else if (season == 2) {
        FUN_007c7ca4(iVar5,&local_10);
        (**(code **)(**(int **)(iVar6 + 0x24) + 0x54))(*(int **)(iVar6 + 0x24),local_10);
      }
      else if (season == 3) {
        FUN_007c7ca4(iVar5,&local_14);
        (**(code **)(**(int **)(iVar6 + 0x28) + 0x54))(*(int **)(iVar6 + 0x28),local_14);
      }
    }
  }
  puVar1 = puStack_24;
  *in_FS_OFFSET = uStack_2c;
  puStack_24 = &LAB_00653aaf;
  puStack_28 = (undefined1 *)0x653aa7;
  uVar3 = FUN_00405424(&local_14,4,puVar1);
  return (bool)uVar3;
}


// ====================================================================== //
// addr:      00653abc
// name:      GameObjectIsSeasonMaterialSame
// signature: DWS-native: function GameObjectIsSeasonMaterialSame(const gohandle: Integer): Boolean
// body_size: 397
// callers (0): (none)
// callees (9): FUN_00405424, FUN_0040be30, FUN_00706090, FUN_007c749c, FUN_007c7ca4, FUN_007c7cd4, FUN_0083f060, FUN_00846754, ... +1 more
// ====================================================================== //


/* DWS-native: function GameObjectIsSeasonMaterialSame(const gohandle: Integer): Boolean */

bool __stdcall GameObjectIsSeasonMaterialSame(int gohandle)

{
  undefined1 *puVar1;
  char cVar2;
  undefined1 uVar3;
  undefined4 uVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  undefined4 unaff_EBX;
  undefined4 unaff_ESI;
  undefined4 unaff_EDI;
  undefined4 *in_FS_OFFSET;
  undefined4 local_28;
  undefined1 *local_24;
  undefined1 *local_20;
  int local_10;
  undefined4 local_c;
  undefined4 uStack_8;
  
  local_20 = &stack0xfffffffc;
  local_10 = 4;
  do {
    local_10 = local_10 + -1;
  } while (local_10 != 0);
  local_24 = &LAB_00653c49;
  local_28 = *in_FS_OFFSET;
  *in_FS_OFFSET = &local_28;
  uStack_8 = 0;
  uVar4 = GetDMScriptRoot();
  iVar5 = FUN_00706090(uVar4,gohandle);
  if (iVar5 != 0) {
    cVar2 = FUN_00846754(*(int *)(iVar5 + 200),*(undefined4 *)(*(int *)(iVar5 + 200) + 0x24));
    if (cVar2 != '\0') {
      iVar6 = FUN_007c7cd4(iVar5);
      if (-1 < iVar6) {
        uVar4 = FUN_007c749c(iVar5);
        iVar6 = FUN_0083f060(*(undefined4 *)(*(int *)(iVar5 + 200) + 0x24),uVar4);
        if ((iVar6 != 0) && (*(char *)(iVar6 + 0x18) != '\0')) {
          iVar7 = (**(code **)(**(int **)(iVar6 + 0x1c) + 0x14))();
          if (0 < iVar7) {
            iVar7 = (**(code **)(**(int **)(iVar6 + 0x20) + 0x14))();
            if (0 < iVar7) {
              iVar7 = (**(code **)(**(int **)(iVar6 + 0x24) + 0x14))();
              if (0 < iVar7) {
                iVar7 = (**(code **)(**(int **)(iVar6 + 0x28) + 0x14))();
                if (0 < iVar7) {
                  (**(code **)(**(int **)(iVar6 + 0x1c) + 0xc))(*(int **)(iVar6 + 0x1c),0,&local_c);
                  FUN_007c7ca4(iVar5,&local_10);
                  cVar2 = FUN_0040be30(local_c,local_10);
                  if (cVar2 != '\0') {
                    (**(code **)(**(int **)(iVar6 + 0x20) + 0xc))
                              (*(int **)(iVar6 + 0x20),0,&stack0xffffffec);
                    FUN_007c7ca4(iVar5,&stack0xffffffe8);
                    cVar2 = FUN_0040be30(unaff_EBX,unaff_ESI);
                    if (cVar2 != '\0') {
                      (**(code **)(**(int **)(iVar6 + 0x24) + 0xc))
                                (*(int **)(iVar6 + 0x24),0,&stack0xffffffe4);
                      FUN_007c7ca4(iVar5,&local_20);
                      cVar2 = FUN_0040be30(unaff_EDI,local_20);
                      if (cVar2 != '\0') {
                        (**(code **)(**(int **)(iVar6 + 0x28) + 0xc))
                                  (*(int **)(iVar6 + 0x28),0,&local_24);
                        puVar1 = local_24;
                        FUN_007c7ca4(iVar5,&local_28);
                        cVar2 = FUN_0040be30(puVar1,local_28);
                        if (cVar2 != '\0') {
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
  puVar1 = local_20;
  *in_FS_OFFSET = local_28;
  local_20 = &LAB_00653c50;
  local_24 = (undefined1 *)0x653c48;
  uVar3 = FUN_00405424(&local_28,8,puVar1);
  return (bool)uVar3;
}


// ====================================================================== //
// addr:      0064d96c
// name:      GetGameObjectIsEndPointIndexByHandle
// signature: DWS-native: function GetGameObjectIsEndPointIndexByHandle(gohandle: Integer): Boolean
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007d1824, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectIsEndPointIndexByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectIsEndPointIndexByHandle(int gohandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007d1824(*(undefined4 *)(iVar3 + 0xcc));
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      0064dc68
// name:      GetGameObjectIsGreenPointIndexByHandle
// signature: DWS-native: function GetGameObjectIsGreenPointIndexByHandle(gohandle: Integer): Boolean
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007d1968, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectIsGreenPointIndexByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectIsGreenPointIndexByHandle(int gohandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007d1968(*(undefined4 *)(iVar3 + 0xcc));
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      0064d91c
// name:      GetGameObjectIsObservationRotatingEndByHandle
// signature: DWS-native: function GetGameObjectIsObservationRotatingEndByHandle(gohandle: Integer): Boolean
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007d2458, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectIsObservationRotatingEndByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectIsObservationRotatingEndByHandle(int gohandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007d2458(*(undefined4 *)(iVar3 + 0xcc));
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00653058
// name:      GetGameObjectIsParent
// signature: DWS-native: function GetGameObjectIsParent(const gohandle: Integer): Boolean
// body_size: 34
// callers (0): (none)
// callees (2): FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectIsParent(const gohandle: Integer): Boolean */

bool __stdcall GetGameObjectIsParent(int gohandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0xa0);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      0064dcb8
// name:      GetGameObjectIsStartPointIndexByHandle
// signature: DWS-native: function GetGameObjectIsStartPointIndexByHandle(gohandle: Integer): Boolean
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007d1a24, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectIsStartPointIndexByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectIsStartPointIndexByHandle(int gohandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007d1a24(*(undefined4 *)(iVar3 + 0xcc));
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00652d30
// name:      GetGameObjectIsVolumeClippedByHandle
// signature: DWS-native: function GetGameObjectIsVolumeClippedByHandle(const gohandle: Integer): Boolean
// body_size: 85
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007101ec, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectIsVolumeClippedByHandle(const gohandle: Integer): Boolean */

bool __stdcall GetGameObjectIsVolumeClippedByHandle(int gohandle)

{
  bool bVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  if (iVar3 == 0) {
    bVar1 = false;
  }
  else if (*(char *)(iVar3 + 0xa0) == '\0') {
    bVar1 = false;
  }
  else {
    iVar4 = GetDMScriptRoot();
    iVar4 = FUN_007101ec(*(undefined4 *)(iVar4 + 0x4c));
    bVar1 = *(int *)(*(int *)(*(int *)(iVar4 + 0x34) + 0xb0) + 0x150) <=
            *(int *)(*(int *)(iVar3 + 0x98) + 0x10);
  }
  return bVar1;
}


