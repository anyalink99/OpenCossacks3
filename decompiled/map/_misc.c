// =============================================================== //
// Bucket: map/_misc
// Functions: 61
// =============================================================== //
//
// Table of contents:
//   GetMapAverageAngle                                           @ 006b0c6c  body=1085, callers=0
//   GetMapAverageHeight                                          @ 006b0268  body=610, callers=0
//   GetMapAverageHeightInRect                                    @ 006b10ac  body=423, callers=0
//   GetMapBoolValue                                              @ 00689a5c  body=29, callers=0
//   GetMapBoolValueInd                                           @ 00689b64  body=29, callers=0
//   GetMapCollisionTag                                           @ 00689c24  body=306, callers=0
//   GetMapCollisionTagInRadius                                   @ 00689d58  body=426, callers=0
//   GetMapCoreVersion                                            @ 0060eb24  body=15, callers=0
//   GetMapFloatValue                                             @ 00689a34  body=38, callers=0
//   GetMapFloatValueInd                                          @ 00689b1c  body=38, callers=0
//   GetMapGeneratorRandomKey                                     @ 006ac264  body=38, callers=0
//   GetMapHeight                                                 @ 006a9248  body=32, callers=0
//   GetMapInitMachineHandle                                      @ 0068b030  body=15, callers=0
//   GetMapIntValue                                               @ 006899f4  body=29, callers=0
//   GetMapIntValueInd                                            @ 00689adc  body=29, callers=0
//   GetMapMaxHeight                                              @ 006b0738  body=620, callers=0
//   GetMapMaxHeightInRect                                        @ 006b1434  body=467, callers=0
//   GetMapMinHeight                                              @ 006b04cc  body=620, callers=0
//   GetMapMinHeightInRect                                        @ 006b1254  body=467, callers=0
//   GetMapMinMaxHeight                                           @ 006b09a4  body=712, callers=0
//   GetMapMinMaxHeightInRect                                     @ 006b1614  body=623, callers=0
//   GetMapMostFrequentTile                                       @ 006afef4  body=868, callers=0
//   GetMapNeeded                                                 @ 006abdbc  body=498, callers=0
//   GetMapNextUniqId                                             @ 0068b240  body=160, callers=0
//   GetMapUniqueId                                               @ 0068a5a0  body=29, callers=0
//   GetMapUseUniqNullIndex                                       @ 0068b2e0  body=20, callers=0
//   GetMapValue                                                  @ 006899b4  body=32, callers=0
//   GetMapValueInd                                               @ 00689abc  body=32, callers=0
//   GetMapVersion                                                @ 0060eafc  body=29, callers=0
//   GetMapWidth                                                  @ 006a9228  body=32, callers=0
//   LoadMapNeeded                                                @ 006ab810  body=43, callers=0
//   LoadMapSnapShotToMaterial                                    @ 0067b5b8  body=160, callers=0
//   MapClearStateMachine                                         @ 00689bfc  body=20, callers=0
//   MapClearStates                                               @ 00689c10  body=20, callers=0
//   MapDrawCollision                                             @ 00689f04  body=465, callers=0
//   MapDrawCustomMaskCollision                                   @ 0068a0d8  body=106, callers=0
//   MapDrawCustomMaskCollisionInGameObject                       @ 0068a144  body=318, callers=0
//   MapExecuteState                                              @ 00689ba4  body=74, callers=0
//   MapGenerateUniqueId                                          @ 0068a58c  body=17, callers=0
//   MapGeneratorSmoothTerrain                                    @ 006b3010  body=50, callers=0
//   MapGeneratorSmoothTiles                                      @ 006b2844  body=49, callers=0
//   MapInitMachineLoadFromFile                                   @ 0068b040  body=29, callers=0
//   MapReplaceTiles                                              @ 0068b494  body=357, callers=0
//   MapStateAdd                                                  @ 0068a2f8  body=55, callers=0
//   MapStateAddCodeLine                                          @ 0068a330  body=97, callers=0
//   MapUniqIdCounter                                             @ 0068b1b8  body=20, callers=0
//   MapUniqNullIndex                                             @ 0068b1cc  body=20, callers=0
//   MapUniqueGOListByIndex                                       @ 0068b1f8  body=70, callers=0
//   MapUniqueGOListCount                                         @ 0068b1e0  body=23, callers=0
//   MapWorldUpdateTerrainData                                    @ 006aa5cc  body=50, callers=0
//   SetMapBoolValue                                              @ 00689a7c  body=32, callers=0
//   SetMapBoolValueInd                                           @ 00689b84  body=32, callers=0
//   SetMapFloatValue                                             @ 00689a14  body=32, callers=0
//   SetMapFloatValueInd                                          @ 00689b44  body=32, callers=0
//   SetMapGeneratorRandomKey                                     @ 006ac28c  body=40, callers=0
//   SetMapIntValue                                               @ 006899d4  body=32, callers=0
//   SetMapIntValueInd                                            @ 00689afc  body=32, callers=0
//   SetMapNeeded                                                 @ 006abfb0  body=632, callers=0
//   SetMapUseUniqNullIndex                                       @ 0068b2f4  body=28, callers=0
//   SetMapValue                                                  @ 00689994  body=32, callers=0
//   SetMapValueInd                                               @ 00689a9c  body=32, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006b0c6c
// name:      GetMapAverageAngle
// signature: DWS-native: function GetMapAverageAngle(const x, y: Integer; const rad: Float): Float
// body_size: 1085
// callers (0): (none)
// callees (12): FUN_00439fbc, FUN_004a2144, FUN_004a29d0, FUN_004a2a60, FUN_004a328c, FUN_004a6520, FUN_004a67b8, FUN_004a6b30, ... +4 more
// ====================================================================== //


/* DWS-native: function GetMapAverageAngle(const x, y: Integer; const rad: Float): Float */

float __stdcall GetMapAverageAngle(int x,int y,float rad)

{
  longlong lVar1;
  float fVar2;
  float fVar3;
  float fVar4;
  int iVar5;
  uint uVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  float10 in_ST0;
  float10 fVar11;
  float10 fVar12;
  float10 fVar13;
  float10 fVar14;
  float10 fVar15;
  float10 in_ST2;
  float10 in_ST4;
  float10 in_ST5;
  undefined4 local_58;
  float local_54;
  undefined4 local_50;
  int local_4c;
  int local_48;
  float local_44;
  undefined1 local_40 [12];
  undefined4 local_34;
  float local_30;
  undefined4 local_2c;
  int local_28;
  int local_24;
  int local_20;
  int local_1c;
  int local_18;
  float local_14;
  float local_10;
  float local_c;
  float local_8;
  
  local_8 = 0.0;
  fVar4 = (float)GetDMScriptRoot();
  if (*(int *)((int)fVar4 + 0x4c) != 0) {
    local_44 = (float)x;
    iVar5 = GetDMScriptRoot();
    uVar6 = -*(int *)(*(int *)(*(int *)(iVar5 + 0x4c) + 0x5c) + 8);
    local_48 = (int)uVar6 >> 1;
    if (local_48 < 0) {
      local_48 = local_48 + (uint)((uVar6 & 1) != 0);
    }
    iVar5 = GetDMScriptRoot();
    uVar6 = *(uint *)(*(int *)(*(int *)(iVar5 + 0x4c) + 0x5c) + 8);
    local_4c = (int)uVar6 >> 1;
    if (local_4c < 0) {
      local_4c = local_4c + (uint)((uVar6 & 1) != 0);
    }
    fVar4 = (float)FUN_004a6b30();
    if (SUB41(fVar4,0) != '\0') {
      local_44 = (float)y;
      iVar5 = GetDMScriptRoot();
      uVar6 = -*(int *)(*(int *)(*(int *)(iVar5 + 0x4c) + 0x5c) + 0xc);
      local_48 = (int)uVar6 >> 1;
      if (local_48 < 0) {
        local_48 = local_48 + (uint)((uVar6 & 1) != 0);
      }
      iVar5 = GetDMScriptRoot();
      uVar6 = *(uint *)(*(int *)(*(int *)(iVar5 + 0x4c) + 0x5c) + 0xc);
      local_4c = (int)uVar6 >> 1;
      if (local_4c < 0) {
        local_4c = local_4c + (uint)((uVar6 & 1) != 0);
      }
      fVar4 = (float)FUN_004a6b30();
      if (SUB41(fVar4,0) != '\0') {
        iVar5 = GetDMScriptRoot();
        uVar6 = *(uint *)(*(int *)(*(int *)(iVar5 + 0x4c) + 0x5c) + 8);
        local_1c = (int)uVar6 >> 1;
        if (local_1c < 0) {
          local_1c = local_1c + (uint)((uVar6 & 1) != 0);
        }
        local_1c = x + local_1c;
        iVar5 = GetDMScriptRoot();
        uVar6 = *(uint *)(*(int *)(*(int *)(iVar5 + 0x4c) + 0x5c) + 0xc);
        local_20 = (int)uVar6 >> 1;
        if (local_20 < 0) {
          local_20 = local_20 + (uint)((uVar6 & 1) != 0);
        }
        local_20 = local_20 - y;
        local_18 = 0;
        iVar5 = GetDMScriptRoot();
        iVar5 = FUN_00739bf8(*(undefined4 *)(*(int *)(iVar5 + 0x4c) + 0x5c));
        iVar7 = FUN_00439fbc();
        iVar10 = -iVar7;
        iVar8 = FUN_00439fbc();
        fVar4 = (float)(iVar8 + iVar7);
        if (iVar10 <= iVar8) {
          local_24 = (int)fVar4 + 1;
          do {
            iVar7 = FUN_00439fbc();
            iVar9 = -iVar7;
            iVar8 = FUN_00439fbc();
            fVar4 = (float)(iVar8 + iVar7);
            if (iVar9 <= iVar8) {
              local_28 = (int)fVar4 + 1;
              do {
                fVar2 = rad * rad;
                lVar1 = (longlong)iVar9 * (longlong)iVar9;
                local_44 = (float)(iVar10 * iVar10 + (int)lVar1);
                fVar3 = (float)(int)local_44;
                fVar4 = (float)CONCAT22((short)((ulonglong)lVar1 >> 0x10),
                                        (ushort)(fVar3 < fVar2) << 8 |
                                        (ushort)(NAN(fVar3) || NAN(fVar2)) << 10 |
                                        (ushort)(fVar3 == fVar2) << 0xe);
                if (fVar3 < fVar2 || (fVar3 == fVar2) != 0) {
                  local_48 = local_1c + iVar10;
                  local_4c = *(int *)(iVar5 + 0xd4) + -1;
                  fVar11 = in_ST5;
                  fVar4 = (float)FUN_004a6b30(local_4c,(int)((ulonglong)lVar1 >> 0x20),local_44,
                                              (float)local_4c,0x3f800000,SUB42((float)local_48,0));
                  if (SUB41(fVar4,0) != '\0') {
                    local_48 = local_20 + iVar9;
                    local_4c = *(int *)(iVar5 + 0xd8) + -1;
                    fVar12 = fVar11;
                    fVar4 = (float)FUN_004a6b30();
                    if (SUB41(fVar4,0) != '\0') {
                      local_18 = local_18 + 1;
                      FUN_0082edcc(*(undefined4 *)(iVar5 + 200),local_1c + iVar10,local_20 + iVar9,0
                                  );
                      local_44 = (float)in_ST0;
                      fVar13 = fVar12;
                      FUN_0082edcc(*(undefined4 *)(iVar5 + 200),local_1c + iVar10 + 1,
                                   local_20 + iVar9);
                      FUN_004a2144(&local_34);
                      FUN_0082edcc(*(undefined4 *)(iVar5 + 200),local_1c + iVar10 + 1,
                                   local_20 + iVar9 + -1,0);
                      local_44 = (float)in_ST2;
                      fVar14 = fVar13;
                      FUN_0082edcc(*(undefined4 *)(iVar5 + 200),local_1c + iVar10 + 1,
                                   local_20 + iVar9);
                      FUN_004a2144(local_40);
                      FUN_004a2a60(&local_34,local_40,&local_58);
                      local_34 = local_58;
                      local_30 = local_54;
                      local_2c = local_50;
                      FUN_004a328c(&local_34);
                      local_30 = ABS(local_30);
                      FUN_004a29d0(&local_34,PTR_DAT_008fc6bc);
                      local_10 = (float)in_ST4;
                      fVar15 = fVar14;
                      FUN_004a67b8();
                      FUN_004a6520();
                      local_c = (float)fVar11;
                      fVar11 = fVar15;
                      FUN_0082edcc(*(undefined4 *)(iVar5 + 200),local_1c + iVar10,local_20 + iVar9,0
                                  );
                      local_44 = (float)fVar12;
                      in_ST0 = fVar11;
                      FUN_0082edcc(*(undefined4 *)(iVar5 + 200),local_1c + iVar10,
                                   local_20 + iVar9 + -1);
                      in_ST2 = in_ST0;
                      FUN_004a2144(&local_34);
                      FUN_0082edcc(*(undefined4 *)(iVar5 + 200),local_1c + iVar10 + 1,
                                   local_20 + iVar9 + -1,0);
                      local_44 = (float)fVar13;
                      FUN_0082edcc(*(undefined4 *)(iVar5 + 200),local_1c + iVar10,
                                   local_20 + iVar9 + -1);
                      FUN_004a2144(local_40);
                      FUN_004a2a60(&local_34,local_40,&local_58);
                      local_34 = local_58;
                      local_30 = local_54;
                      local_2c = local_50;
                      FUN_004a328c(&local_34);
                      local_30 = ABS(local_30);
                      in_ST4 = in_ST2;
                      FUN_004a29d0(&local_34,PTR_DAT_008fc6bc);
                      local_10 = (float)fVar14;
                      FUN_004a67b8();
                      in_ST5 = in_ST4;
                      FUN_004a6520();
                      local_14 = (float)fVar15;
                      fVar4 = (float)FUN_004a6bec();
                      local_8 = (float)(fVar11 + (float10)local_8);
                    }
                  }
                }
                iVar9 = iVar9 + 1;
                local_28 = local_28 + -1;
              } while (local_28 != 0);
            }
            iVar10 = iVar10 + 1;
            local_24 = local_24 + -1;
          } while (local_24 != 0);
        }
      }
    }
  }
  return fVar4;
}


// ====================================================================== //
// addr:      006b0268
// name:      GetMapAverageHeight
// signature: DWS-native: function GetMapAverageHeight(const x, y: Integer; const rad: Float): Float
// body_size: 610
// callers (0): (none)
// callees (5): FUN_00439fbc, FUN_004a6b30, FUN_00739bf8, FUN_0082edcc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetMapAverageHeight(const x, y: Integer; const rad: Float): Float */

float __stdcall GetMapAverageHeight(int x,int y,float rad)

{
  uint uVar1;
  longlong lVar2;
  float fVar3;
  float fVar4;
  char cVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  float fVar11;
  int iVar12;
  int iVar13;
  int local_20;
  int local_1c;
  
  iVar6 = GetDMScriptRoot();
  if (*(int *)(iVar6 + 0x4c) != 0) {
    GetDMScriptRoot();
    GetDMScriptRoot();
    cVar5 = FUN_004a6b30();
    if (cVar5 != '\0') {
      GetDMScriptRoot();
      GetDMScriptRoot();
      cVar5 = FUN_004a6b30();
      if (cVar5 != '\0') {
        iVar6 = GetDMScriptRoot();
        uVar1 = *(uint *)(*(int *)(*(int *)(iVar6 + 0x4c) + 0x5c) + 8);
        iVar6 = (int)uVar1 >> 1;
        if (iVar6 < 0) {
          iVar6 = iVar6 + (uint)((uVar1 & 1) != 0);
        }
        iVar7 = GetDMScriptRoot();
        uVar1 = *(uint *)(*(int *)(*(int *)(iVar7 + 0x4c) + 0x5c) + 0xc);
        iVar7 = (int)uVar1 >> 1;
        if (iVar7 < 0) {
          iVar7 = iVar7 + (uint)((uVar1 & 1) != 0);
        }
        iVar8 = GetDMScriptRoot();
        iVar8 = FUN_00739bf8(*(undefined4 *)(*(int *)(iVar8 + 0x4c) + 0x5c));
        iVar9 = FUN_00439fbc();
        iVar13 = -iVar9;
        iVar10 = FUN_00439fbc();
        if (iVar13 <= iVar10) {
          local_1c = iVar10 + iVar9 + 1;
          do {
            iVar9 = FUN_00439fbc();
            iVar12 = -iVar9;
            iVar10 = FUN_00439fbc();
            fVar11 = (float)(iVar10 + iVar9);
            if (iVar12 <= iVar10) {
              local_20 = (int)fVar11 + 1;
              do {
                fVar3 = rad * rad;
                lVar2 = (longlong)iVar12 * (longlong)iVar12;
                iVar9 = iVar13 * iVar13 + (int)lVar2;
                fVar4 = (float)iVar9;
                fVar11 = (float)CONCAT22((short)((ulonglong)lVar2 >> 0x10),
                                         (ushort)(fVar4 < fVar3) << 8 |
                                         (ushort)(NAN(fVar4) || NAN(fVar3)) << 10 |
                                         (ushort)(fVar4 == fVar3) << 0xe);
                if (((fVar4 < fVar3 || (fVar4 == fVar3) != 0) &&
                    (iVar10 = *(int *)(iVar8 + 0xd4) + -1,
                    fVar11 = (float)FUN_004a6b30(iVar10,(int)((ulonglong)lVar2 >> 0x20),iVar9,
                                                 (float)iVar10,0,
                                                 SUB42((float)(x + iVar6 + iVar13),0)),
                    SUB41(fVar11,0) != '\0')) &&
                   (fVar11 = (float)FUN_004a6b30(), SUB41(fVar11,0) != '\0')) {
                  fVar11 = (float)FUN_0082edcc(*(undefined4 *)(iVar8 + 200),x + iVar6 + iVar13,
                                               (iVar7 - y) + iVar12);
                }
                iVar12 = iVar12 + 1;
                local_20 = local_20 + -1;
              } while (local_20 != 0);
            }
            iVar13 = iVar13 + 1;
            local_1c = local_1c + -1;
          } while (local_1c != 0);
          return fVar11;
        }
        return (float)(iVar10 + iVar9);
      }
    }
  }
  return 0.0;
}


// ====================================================================== //
// addr:      006b10ac
// name:      GetMapAverageHeightInRect
// signature: DWS-native: function GetMapAverageHeightInRect(const minx, miny, maxx, maxy: Float): Float
// body_size: 423
// callers (0): (none)
// callees (6): FUN_00439fbc, FUN_004a6aa0, FUN_004a6b30, FUN_00739bf8, FUN_0082edcc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetMapAverageHeightInRect(const minx, miny, maxx, maxy: Float): Float */

float __stdcall GetMapAverageHeightInRect(float minx,float miny,float maxx,float maxy)

{
  float fVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  int local_18;
  
  fVar1 = (float)GetDMScriptRoot();
  if (*(int *)((int)fVar1 + 0x4c) != 0) {
    iVar2 = GetDMScriptRoot();
    iVar2 = *(int *)(*(int *)(iVar2 + 0x4c) + 0x5c);
    iVar3 = FUN_004a6aa0();
    iVar4 = FUN_00439fbc();
    fVar1 = (float)(iVar4 - iVar3);
    if (iVar3 <= iVar4) {
      local_18 = (int)fVar1 + 1;
      do {
        iVar4 = FUN_004a6aa0();
        fVar1 = (float)FUN_00439fbc();
        if (iVar4 <= (int)fVar1) {
          iVar8 = ((int)fVar1 - iVar4) + 1;
          do {
            GetDMScriptRoot();
            GetDMScriptRoot();
            fVar1 = (float)FUN_004a6b30();
            if (SUB41(fVar1,0) != '\0') {
              GetDMScriptRoot();
              GetDMScriptRoot();
              fVar1 = (float)FUN_004a6b30();
              if (SUB41(fVar1,0) != '\0') {
                iVar5 = FUN_00739bf8(iVar2);
                iVar6 = (int)*(uint *)(iVar2 + 0xc) >> 1;
                if (iVar6 < 0) {
                  iVar6 = iVar6 + (uint)((*(uint *)(iVar2 + 0xc) & 1) != 0);
                }
                iVar7 = (int)*(uint *)(iVar2 + 8) >> 1;
                if (iVar7 < 0) {
                  iVar7 = iVar7 + (uint)((*(uint *)(iVar2 + 8) & 1) != 0);
                }
                fVar1 = (float)FUN_0082edcc(*(undefined4 *)(iVar5 + 200),iVar7 + iVar3,iVar6 - iVar4
                                           );
              }
            }
            iVar4 = iVar4 + 1;
            iVar8 = iVar8 + -1;
          } while (iVar8 != 0);
        }
        iVar3 = iVar3 + 1;
        local_18 = local_18 + -1;
      } while (local_18 != 0);
    }
  }
  return fVar1;
}


// ====================================================================== //
// addr:      00689a5c
// name:      GetMapBoolValue
// signature: DWS-native: function GetMapBoolValue(const key: String): Boolean
// body_size: 29
// callers (0): (none)
// callees (2): FUN_0086414c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetMapBoolValue(const key: String): Boolean */

bool __stdcall GetMapBoolValue(char *key)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  uVar1 = FUN_0086414c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 0x58),key);
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00689b64
// name:      GetMapBoolValueInd
// signature: DWS-native: function GetMapBoolValueInd(index: Integer): Boolean
// body_size: 29
// callers (0): (none)
// callees (2): FUN_008643a8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetMapBoolValueInd(index: Integer): Boolean */

bool __stdcall GetMapBoolValueInd(int index)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  uVar1 = FUN_008643a8(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 0x58),index);
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00689c24
// name:      GetMapCollisionTag
// signature: DWS-native: function GetMapCollisionTag(x, y : Float; buselayers: Boolean): Integer
// body_size: 306
// callers (0): (none)
// callees (4): FUN_0043a1f4, FUN_007d9374, FUN_0089df30, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetMapCollisionTag(x, y : Float; buselayers: Boolean): Integer */

int __stdcall GetMapCollisionTag(float x,float y,bool buselayers)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  float local_18 [3];
  int local_c;
  int local_8;
  
  local_18[0] = x;
  local_18[1] = 0.0;
  local_18[2] = y;
  iVar1 = GetDMScriptRoot();
  FUN_007d9374(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4),local_18,&local_c);
  iVar3 = local_8;
  iVar1 = 0;
  if (-1 < local_8) {
    iVar2 = GetDMScriptRoot();
    iVar4 = local_c;
    if ((iVar3 < *(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 8)) &&
       (-1 < local_c)) {
      iVar3 = GetDMScriptRoot();
      if (iVar4 < *(int *)(*(int *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x5c) + 4) + 4)) {
        iVar1 = GetDMScriptRoot();
        iVar1 = *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c)
                                                            + 4) + 0xc) + local_8 * 4) + local_c * 4
                                 ) + 0x1c);
        if (buselayers) {
          iVar3 = GetDMScriptRoot();
          iVar3 = *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar3 + 0x4c) +
                                                                       0x5c) + 4) + 0xc) +
                                            local_8 * 4) + local_c * 4) + 0xc);
          if (-1 < iVar3 + -1) {
            iVar4 = 0;
            do {
              iVar2 = GetDMScriptRoot();
              iVar2 = FUN_0089df30(*(undefined4 *)
                                    (*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) +
                                                                        0x5c) + 4) + 0xc) +
                                             local_8 * 4) + local_c * 4),iVar4);
              if (iVar2 != 0) {
                iVar2 = GetDMScriptRoot();
                iVar2 = FUN_0089df30(*(undefined4 *)
                                      (*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) +
                                                                          0x5c) + 4) + 0xc) +
                                               local_8 * 4) + local_c * 4),iVar4);
                iVar1 = FUN_0043a1f4(iVar1,*(undefined4 *)(iVar2 + 0x14));
              }
              iVar4 = iVar4 + 1;
              iVar3 = iVar3 + -1;
            } while (iVar3 != 0);
          }
        }
      }
    }
  }
  return iVar1;
}


// ====================================================================== //
// addr:      00689d58
// name:      GetMapCollisionTagInRadius
// signature: DWS-native: function GetMapCollisionTagInRadius(x, y : Float; rad : Integer; buselayers: Boolean): Integer
// body_size: 426
// callers (0): (none)
// callees (4): FUN_0043a1f4, FUN_007d9374, FUN_0089df30, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetMapCollisionTagInRadius(x, y : Float; rad : Integer; buselayers:
   Boolean): Integer */

int __stdcall GetMapCollisionTagInRadius(float x,float y,int rad,bool buselayers)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  float local_28 [3];
  int local_1c;
  int local_18;
  int local_14;
  int local_10;
  int local_c;
  int local_8;
  
  local_28[0] = x;
  local_28[1] = 0.0;
  local_28[2] = y;
  iVar1 = GetDMScriptRoot();
  FUN_007d9374(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4),local_28,&local_10);
  local_8 = 0;
  iVar1 = -rad;
  if (iVar1 <= rad) {
    local_18 = rad * 2 + 1;
    do {
      iVar3 = -rad;
      if (iVar3 <= rad) {
        iVar4 = rad * 2 + 1;
        do {
          if (-1 < local_c + iVar1) {
            iVar2 = GetDMScriptRoot();
            if ((local_c + iVar1 <
                 *(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 8)) &&
               (-1 < local_10 + iVar3)) {
              iVar2 = GetDMScriptRoot();
              if (local_10 + iVar3 <
                  *(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 4)) {
                iVar2 = GetDMScriptRoot();
                local_8 = FUN_0043a1f4(local_8,*(undefined4 *)
                                                (*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int 
                                                  *)(iVar2 + 0x4c) + 0x5c) + 4) + 0xc) +
                                                  (local_c + iVar1) * 4) + (local_10 + iVar3) * 4) +
                                                0x1c));
                if (buselayers) {
                  iVar2 = GetDMScriptRoot();
                  iVar2 = *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 
                                                  0x4c) + 0x5c) + 4) + 0xc) + (local_c + iVar1) * 4)
                                           + (local_10 + iVar3) * 4) + 0xc);
                  if (-1 < iVar2 + -1) {
                    local_14 = 0;
                    local_1c = iVar2;
                    do {
                      iVar2 = GetDMScriptRoot();
                      iVar2 = FUN_0089df30(*(undefined4 *)
                                            (*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 
                                                  0x4c) + 0x5c) + 4) + 0xc) + (local_c + iVar1) * 4)
                                            + (local_10 + iVar3) * 4),local_14);
                      if (iVar2 != 0) {
                        iVar2 = GetDMScriptRoot();
                        iVar2 = FUN_0089df30(*(undefined4 *)
                                              (*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 
                                                  0x4c) + 0x5c) + 4) + 0xc) + (local_c + iVar1) * 4)
                                              + (local_10 + iVar3) * 4),local_14);
                        local_8 = FUN_0043a1f4(local_8,*(undefined4 *)(iVar2 + 0x14));
                      }
                      local_14 = local_14 + 1;
                      local_1c = local_1c + -1;
                    } while (local_1c != 0);
                  }
                }
              }
            }
          }
          iVar3 = iVar3 + 1;
          iVar4 = iVar4 + -1;
        } while (iVar4 != 0);
      }
      iVar1 = iVar1 + 1;
      local_18 = local_18 + -1;
    } while (local_18 != 0);
  }
  return local_8;
}


// ====================================================================== //
// addr:      0060eb24
// name:      GetMapCoreVersion
// signature: DWS-native: function GetMapCoreVersion: Integer
// body_size: 15
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetMapCoreVersion: Integer */

int __stdcall GetMapCoreVersion(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(iVar1 + 0x4c) + 0x84);
}


// ====================================================================== //
// addr:      00689a34
// name:      GetMapFloatValue
// signature: DWS-native: function GetMapFloatValue(const key: String): Float
// body_size: 38
// callers (0): (none)
// callees (2): FUN_00863fdc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetMapFloatValue(const key: String): Float */

float __stdcall GetMapFloatValue(char *key)

{
  int iVar1;
  float fVar2;
  
  iVar1 = GetDMScriptRoot();
  fVar2 = (float)FUN_00863fdc(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x58),key);
  return fVar2;
}


// ====================================================================== //
// addr:      00689b1c
// name:      GetMapFloatValueInd
// signature: DWS-native: function GetMapFloatValueInd(index: Integer): Float
// body_size: 38
// callers (0): (none)
// callees (2): FUN_00864238, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetMapFloatValueInd(index: Integer): Float */

float __stdcall GetMapFloatValueInd(int index)

{
  int iVar1;
  float fVar2;
  
  iVar1 = GetDMScriptRoot();
  fVar2 = (float)FUN_00864238(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x58),index)
  ;
  return fVar2;
}


// ====================================================================== //
// addr:      006ac264
// name:      GetMapGeneratorRandomKey
// signature: DWS-native: procedure GetMapGeneratorRandomKey(var randkey0: Integer; var randkey1: Integer)
// body_size: 38
// callers (0): (none)
// callees (2): GetDMScriptRoot, _System_UnpackInt64
// ====================================================================== //


/* DWS-native: procedure GetMapGeneratorRandomKey(var randkey0: Integer; var randkey1: Integer) */

void __stdcall GetMapGeneratorRandomKey(int *randkey0,int *randkey1)

{
  int iVar1;
  int _unused_ecx;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = *(int *)(*(int *)(iVar1 + 0x4c) + 0x1a8);
  _System_UnpackInt64(randkey0,randkey1,_unused_ecx,*(int *)(iVar1 + 0x18),*(int *)(iVar1 + 0x1c));
  return;
}


// ====================================================================== //
// addr:      006a9248
// name:      GetMapHeight
// signature: DWS-native: function GetMapHeight(): Integer
// body_size: 32
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetMapHeight(): Integer */

int __stdcall GetMapHeight(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    return *(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0xc);
  }
  return 1;
}


// ====================================================================== //
// addr:      0068b030
// name:      GetMapInitMachineHandle
// signature: DWS-native: function GetMapInitMachineHandle : Integer
// body_size: 15
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetMapInitMachineHandle : Integer */

int __stdcall GetMapInitMachineHandle(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x58);
}


// ====================================================================== //
// addr:      006899f4
// name:      GetMapIntValue
// signature: DWS-native: function GetMapIntValue(const key: String): Integer
// body_size: 29
// callers (0): (none)
// callees (2): FUN_0086409c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetMapIntValue(const key: String): Integer */

int __stdcall GetMapIntValue(char *key)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0086409c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x58),key);
  return iVar1;
}


// ====================================================================== //
// addr:      00689adc
// name:      GetMapIntValueInd
// signature: DWS-native: function GetMapIntValueInd(index: Integer): Integer
// body_size: 29
// callers (0): (none)
// callees (2): FUN_008642f8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetMapIntValueInd(index: Integer): Integer */

int __stdcall GetMapIntValueInd(int index)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_008642f8(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x58),index);
  return iVar1;
}


// ====================================================================== //
// addr:      006b0738
// name:      GetMapMaxHeight
// signature: DWS-native: function GetMapMaxHeight(const x, y: Integer; const rad: Float): Float
// body_size: 620
// callers (0): (none)
// callees (5): FUN_00439fbc, FUN_004a6b30, FUN_00739bf8, FUN_0082edcc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetMapMaxHeight(const x, y: Integer; const rad: Float): Float */

float __stdcall GetMapMaxHeight(int x,int y,float rad)

{
  uint uVar1;
  bool bVar2;
  bool bVar3;
  longlong lVar4;
  float fVar5;
  float fVar6;
  char cVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  int iVar12;
  float fVar13;
  undefined2 extraout_var;
  int iVar14;
  int iVar15;
  float10 in_ST0;
  float10 fVar16;
  float10 in_ST1;
  float10 in_ST2;
  float10 in_ST3;
  float10 in_ST4;
  float10 in_ST5;
  float10 fVar17;
  float10 fVar18;
  int local_18;
  int local_14;
  float local_8;
  
  iVar8 = GetDMScriptRoot();
  if (*(int *)(iVar8 + 0x4c) != 0) {
    GetDMScriptRoot();
    GetDMScriptRoot();
    cVar7 = FUN_004a6b30();
    if (cVar7 != '\0') {
      GetDMScriptRoot();
      GetDMScriptRoot();
      cVar7 = FUN_004a6b30();
      if (cVar7 != '\0') {
        iVar8 = GetDMScriptRoot();
        uVar1 = *(uint *)(*(int *)(*(int *)(iVar8 + 0x4c) + 0x5c) + 8);
        iVar8 = (int)uVar1 >> 1;
        if (iVar8 < 0) {
          iVar8 = iVar8 + (uint)((uVar1 & 1) != 0);
        }
        iVar8 = x + iVar8;
        iVar9 = GetDMScriptRoot();
        uVar1 = *(uint *)(*(int *)(*(int *)(iVar9 + 0x4c) + 0x5c) + 0xc);
        iVar9 = (int)uVar1 >> 1;
        if (iVar9 < 0) {
          iVar9 = iVar9 + (uint)((uVar1 & 1) != 0);
        }
        local_8 = -3.4e+38;
        iVar10 = GetDMScriptRoot();
        iVar10 = FUN_00739bf8(*(undefined4 *)(*(int *)(iVar10 + 0x4c) + 0x5c));
        iVar11 = FUN_00439fbc();
        iVar15 = -iVar11;
        iVar12 = FUN_00439fbc();
        if (iVar15 <= iVar12) {
          local_14 = iVar12 + iVar11 + 1;
          do {
            iVar11 = FUN_00439fbc();
            iVar14 = -iVar11;
            iVar12 = FUN_00439fbc();
            fVar13 = (float)(iVar12 + iVar11);
            if (iVar14 <= iVar12) {
              local_18 = (int)fVar13 + 1;
              fVar16 = in_ST1;
              do {
                fVar5 = rad * rad;
                lVar4 = (longlong)iVar14 * (longlong)iVar14;
                iVar11 = iVar15 * iVar15 + (int)lVar4;
                fVar6 = (float)iVar11;
                fVar13 = (float)CONCAT22((short)((ulonglong)lVar4 >> 0x10),
                                         (ushort)(fVar6 < fVar5) << 8 |
                                         (ushort)(NAN(fVar6) || NAN(fVar5)) << 10 |
                                         (ushort)(fVar6 == fVar5) << 0xe);
                in_ST1 = fVar16;
                if (((fVar6 < fVar5 || (fVar6 == fVar5) != 0) &&
                    (iVar12 = *(int *)(iVar10 + 0xd4) + -1, fVar17 = in_ST5,
                    fVar13 = (float)FUN_004a6b30(iVar12,(int)((ulonglong)lVar4 >> 0x20),iVar11,
                                                 (float)iVar12,0,SUB42((float)(iVar8 + iVar15),0)),
                    in_ST1 = fVar16, SUB41(fVar13,0) != '\0')) &&
                   (fVar18 = fVar17, fVar13 = (float)FUN_004a6b30(), in_ST1 = fVar16,
                   SUB41(fVar13,0) != '\0')) {
                  in_ST1 = in_ST2;
                  in_ST2 = in_ST3;
                  in_ST3 = in_ST4;
                  in_ST4 = in_ST5;
                  in_ST5 = fVar17;
                  FUN_0082edcc(*(undefined4 *)(iVar10 + 200),iVar8 + iVar15,(iVar9 - y) + iVar14);
                  fVar17 = (float10)local_8;
                  bVar2 = in_ST0 < fVar17;
                  bVar3 = in_ST0 == fVar17;
                  fVar13 = (float)CONCAT22(extraout_var,
                                           (ushort)bVar2 << 8 |
                                           (ushort)(NAN(in_ST0) || NAN(fVar17)) << 10 |
                                           (ushort)bVar3 << 0xe);
                  in_ST0 = fVar16;
                  if (!bVar2 && bVar3 == 0) {
                    in_ST0 = in_ST1;
                    in_ST1 = in_ST2;
                    in_ST2 = in_ST3;
                    in_ST3 = in_ST4;
                    in_ST4 = in_ST5;
                    in_ST5 = fVar18;
                    fVar13 = (float)FUN_0082edcc(*(undefined4 *)(iVar10 + 200),iVar8 + iVar15,
                                                 (iVar9 - y) + iVar14);
                    local_8 = (float)fVar16;
                  }
                }
                iVar14 = iVar14 + 1;
                local_18 = local_18 + -1;
                fVar16 = in_ST1;
              } while (local_18 != 0);
            }
            iVar15 = iVar15 + 1;
            local_14 = local_14 + -1;
          } while (local_14 != 0);
          return fVar13;
        }
        return (float)(iVar12 + iVar11);
      }
    }
  }
  return 0.0;
}


// ====================================================================== //
// addr:      006b1434
// name:      GetMapMaxHeightInRect
// signature: DWS-native: function GetMapMaxHeightInRect(const minx, miny, maxx, maxy: Float): Float
// body_size: 467
// callers (0): (none)
// callees (6): FUN_00439fbc, FUN_004a6aa0, FUN_004a6b30, FUN_00739bf8, FUN_0082edcc, GetDMScriptRoot
// ====================================================================== //


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* DWS-native: function GetMapMaxHeightInRect(const minx, miny, maxx, maxy: Float): Float */

float __stdcall GetMapMaxHeightInRect(float minx,float miny,float maxx,float maxy)

{
  bool bVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  ushort extraout_var;
  float fVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  float10 in_ST0;
  float10 fVar9;
  float10 in_ST1;
  float10 in_ST2;
  float10 in_ST3;
  float10 in_ST4;
  float10 in_ST5;
  float10 in_ST6;
  float10 fVar10;
  int local_10;
  int local_c;
  float local_8;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(iVar2 + 0x4c) == 0) {
    fVar5 = 0.0;
  }
  else {
    local_8 = -3.4e+38;
    iVar2 = GetDMScriptRoot();
    iVar2 = *(int *)(*(int *)(iVar2 + 0x4c) + 0x5c);
    local_c = FUN_004a6aa0();
    iVar3 = FUN_00439fbc();
    iVar4 = iVar3 - local_c;
    if (local_c <= iVar3) {
      local_10 = iVar4 + 1;
      do {
        iVar3 = FUN_004a6aa0();
        iVar4 = FUN_00439fbc();
        if (iVar3 <= iVar4) {
          iVar8 = (iVar4 - iVar3) + 1;
          fVar9 = in_ST1;
          do {
            GetDMScriptRoot();
            GetDMScriptRoot();
            iVar4 = FUN_004a6b30();
            in_ST1 = fVar9;
            if ((char)iVar4 != '\0') {
              GetDMScriptRoot();
              GetDMScriptRoot();
              fVar10 = in_ST6;
              iVar4 = FUN_004a6b30();
              in_ST1 = fVar9;
              if ((char)iVar4 != '\0') {
                iVar4 = FUN_00739bf8(iVar2);
                iVar6 = (int)*(uint *)(iVar2 + 0xc) >> 1;
                if (iVar6 < 0) {
                  iVar6 = iVar6 + (uint)((*(uint *)(iVar2 + 0xc) & 1) != 0);
                }
                iVar7 = (int)*(uint *)(iVar2 + 8) >> 1;
                if (iVar7 < 0) {
                  iVar7 = iVar7 + (uint)((*(uint *)(iVar2 + 8) & 1) != 0);
                }
                in_ST1 = in_ST2;
                in_ST2 = in_ST3;
                in_ST3 = in_ST4;
                in_ST4 = in_ST5;
                in_ST5 = in_ST6;
                in_ST6 = fVar10;
                FUN_0082edcc(*(undefined4 *)(iVar4 + 200),iVar7 + local_c,iVar6 - iVar3);
                iVar4 = (uint)extraout_var << 0x10;
                bVar1 = (float10)local_8 < in_ST0;
                in_ST0 = fVar9;
                if (bVar1) {
                  fVar10 = in_ST6;
                  iVar4 = FUN_00739bf8(iVar2);
                  iVar6 = (int)*(uint *)(iVar2 + 0xc) >> 1;
                  if (iVar6 < 0) {
                    iVar6 = iVar6 + (uint)((*(uint *)(iVar2 + 0xc) & 1) != 0);
                  }
                  iVar7 = (int)*(uint *)(iVar2 + 8) >> 1;
                  if (iVar7 < 0) {
                    iVar7 = iVar7 + (uint)((*(uint *)(iVar2 + 8) & 1) != 0);
                  }
                  in_ST0 = in_ST1;
                  in_ST1 = in_ST2;
                  in_ST2 = in_ST3;
                  in_ST3 = in_ST4;
                  in_ST4 = in_ST5;
                  in_ST5 = in_ST6;
                  in_ST6 = fVar10;
                  iVar4 = FUN_0082edcc(*(undefined4 *)(iVar4 + 200),iVar7 + local_c,iVar6 - iVar3);
                  local_8 = (float)fVar9;
                }
              }
            }
            iVar3 = iVar3 + 1;
            iVar8 = iVar8 + -1;
            fVar9 = in_ST1;
          } while (iVar8 != 0);
        }
        local_c = local_c + 1;
        local_10 = local_10 + -1;
      } while (local_10 != 0);
    }
    fVar9 = (float10)local_8;
    fVar5 = (float)CONCAT22((short)((uint)iVar4 >> 0x10),
                            (ushort)(_DAT_006b1608 < fVar9) << 8 |
                            (ushort)(NAN(_DAT_006b1608) || NAN(fVar9)) << 10 |
                            (ushort)(_DAT_006b1608 == fVar9) << 0xe);
    if (_DAT_006b1608 >= fVar9) {
      fVar5 = 0.0;
    }
  }
  return fVar5;
}


// ====================================================================== //
// addr:      006b04cc
// name:      GetMapMinHeight
// signature: DWS-native: function GetMapMinHeight(const x, y: Integer; const rad: Float): Float
// body_size: 620
// callers (0): (none)
// callees (5): FUN_00439fbc, FUN_004a6b30, FUN_00739bf8, FUN_0082edcc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetMapMinHeight(const x, y: Integer; const rad: Float): Float */

float __stdcall GetMapMinHeight(int x,int y,float rad)

{
  uint uVar1;
  bool bVar2;
  longlong lVar3;
  float fVar4;
  float fVar5;
  char cVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  float fVar12;
  undefined2 extraout_var;
  int iVar13;
  int iVar14;
  float10 in_ST0;
  float10 fVar15;
  float10 in_ST1;
  float10 in_ST2;
  float10 in_ST3;
  float10 in_ST4;
  float10 in_ST5;
  float10 fVar16;
  float10 fVar17;
  int local_18;
  int local_14;
  float local_8;
  
  iVar7 = GetDMScriptRoot();
  if (*(int *)(iVar7 + 0x4c) != 0) {
    GetDMScriptRoot();
    GetDMScriptRoot();
    cVar6 = FUN_004a6b30();
    if (cVar6 != '\0') {
      GetDMScriptRoot();
      GetDMScriptRoot();
      cVar6 = FUN_004a6b30();
      if (cVar6 != '\0') {
        iVar7 = GetDMScriptRoot();
        uVar1 = *(uint *)(*(int *)(*(int *)(iVar7 + 0x4c) + 0x5c) + 8);
        iVar7 = (int)uVar1 >> 1;
        if (iVar7 < 0) {
          iVar7 = iVar7 + (uint)((uVar1 & 1) != 0);
        }
        iVar7 = x + iVar7;
        iVar8 = GetDMScriptRoot();
        uVar1 = *(uint *)(*(int *)(*(int *)(iVar8 + 0x4c) + 0x5c) + 0xc);
        iVar8 = (int)uVar1 >> 1;
        if (iVar8 < 0) {
          iVar8 = iVar8 + (uint)((uVar1 & 1) != 0);
        }
        local_8 = 3.4e+38;
        iVar9 = GetDMScriptRoot();
        iVar9 = FUN_00739bf8(*(undefined4 *)(*(int *)(iVar9 + 0x4c) + 0x5c));
        iVar10 = FUN_00439fbc();
        iVar14 = -iVar10;
        iVar11 = FUN_00439fbc();
        if (iVar14 <= iVar11) {
          local_14 = iVar11 + iVar10 + 1;
          do {
            iVar10 = FUN_00439fbc();
            iVar13 = -iVar10;
            iVar11 = FUN_00439fbc();
            fVar12 = (float)(iVar11 + iVar10);
            if (iVar13 <= iVar11) {
              local_18 = (int)fVar12 + 1;
              fVar15 = in_ST1;
              do {
                fVar4 = rad * rad;
                lVar3 = (longlong)iVar13 * (longlong)iVar13;
                iVar10 = iVar14 * iVar14 + (int)lVar3;
                fVar5 = (float)iVar10;
                fVar12 = (float)CONCAT22((short)((ulonglong)lVar3 >> 0x10),
                                         (ushort)(fVar5 < fVar4) << 8 |
                                         (ushort)(NAN(fVar5) || NAN(fVar4)) << 10 |
                                         (ushort)(fVar5 == fVar4) << 0xe);
                in_ST1 = fVar15;
                if (((fVar5 < fVar4 || (fVar5 == fVar4) != 0) &&
                    (iVar11 = *(int *)(iVar9 + 0xd4) + -1, fVar16 = in_ST5,
                    fVar12 = (float)FUN_004a6b30(iVar11,(int)((ulonglong)lVar3 >> 0x20),iVar10,
                                                 (float)iVar11,0,SUB42((float)(iVar7 + iVar14),0)),
                    in_ST1 = fVar15, SUB41(fVar12,0) != '\0')) &&
                   (fVar17 = fVar16, fVar12 = (float)FUN_004a6b30(), in_ST1 = fVar15,
                   SUB41(fVar12,0) != '\0')) {
                  in_ST1 = in_ST2;
                  in_ST2 = in_ST3;
                  in_ST3 = in_ST4;
                  in_ST4 = in_ST5;
                  in_ST5 = fVar16;
                  FUN_0082edcc(*(undefined4 *)(iVar9 + 200),iVar7 + iVar14,(iVar8 - y) + iVar13);
                  fVar16 = (float10)local_8;
                  bVar2 = in_ST0 < fVar16;
                  fVar12 = (float)CONCAT22(extraout_var,
                                           (ushort)bVar2 << 8 |
                                           (ushort)(NAN(in_ST0) || NAN(fVar16)) << 10 |
                                           (ushort)(in_ST0 == fVar16) << 0xe);
                  in_ST0 = fVar15;
                  if (bVar2) {
                    in_ST0 = in_ST1;
                    in_ST1 = in_ST2;
                    in_ST2 = in_ST3;
                    in_ST3 = in_ST4;
                    in_ST4 = in_ST5;
                    in_ST5 = fVar17;
                    fVar12 = (float)FUN_0082edcc(*(undefined4 *)(iVar9 + 200),iVar7 + iVar14,
                                                 (iVar8 - y) + iVar13);
                    local_8 = (float)fVar15;
                  }
                }
                iVar13 = iVar13 + 1;
                local_18 = local_18 + -1;
                fVar15 = in_ST1;
              } while (local_18 != 0);
            }
            iVar14 = iVar14 + 1;
            local_14 = local_14 + -1;
          } while (local_14 != 0);
          return fVar12;
        }
        return (float)(iVar11 + iVar10);
      }
    }
  }
  return 0.0;
}


// ====================================================================== //
// addr:      006b1254
// name:      GetMapMinHeightInRect
// signature: DWS-native: function GetMapMinHeightInRect(const minx, miny, maxx, maxy: Float): Float
// body_size: 467
// callers (0): (none)
// callees (6): FUN_00439fbc, FUN_004a6aa0, FUN_004a6b30, FUN_00739bf8, FUN_0082edcc, GetDMScriptRoot
// ====================================================================== //


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* DWS-native: function GetMapMinHeightInRect(const minx, miny, maxx, maxy: Float): Float */

float __stdcall GetMapMinHeightInRect(float minx,float miny,float maxx,float maxy)

{
  bool bVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  ushort extraout_var;
  float fVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  float10 in_ST0;
  float10 fVar9;
  float10 in_ST1;
  float10 in_ST2;
  float10 in_ST3;
  float10 in_ST4;
  float10 in_ST5;
  float10 in_ST6;
  float10 fVar10;
  int local_10;
  int local_c;
  float local_8;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(iVar2 + 0x4c) == 0) {
    fVar5 = 0.0;
  }
  else {
    local_8 = 3.4e+38;
    iVar2 = GetDMScriptRoot();
    iVar2 = *(int *)(*(int *)(iVar2 + 0x4c) + 0x5c);
    local_c = FUN_004a6aa0();
    iVar3 = FUN_00439fbc();
    iVar4 = iVar3 - local_c;
    if (local_c <= iVar3) {
      local_10 = iVar4 + 1;
      do {
        iVar3 = FUN_004a6aa0();
        iVar4 = FUN_00439fbc();
        if (iVar3 <= iVar4) {
          iVar8 = (iVar4 - iVar3) + 1;
          fVar9 = in_ST1;
          do {
            GetDMScriptRoot();
            GetDMScriptRoot();
            iVar4 = FUN_004a6b30();
            in_ST1 = fVar9;
            if ((char)iVar4 != '\0') {
              GetDMScriptRoot();
              GetDMScriptRoot();
              fVar10 = in_ST6;
              iVar4 = FUN_004a6b30();
              in_ST1 = fVar9;
              if ((char)iVar4 != '\0') {
                iVar4 = FUN_00739bf8(iVar2);
                iVar6 = (int)*(uint *)(iVar2 + 0xc) >> 1;
                if (iVar6 < 0) {
                  iVar6 = iVar6 + (uint)((*(uint *)(iVar2 + 0xc) & 1) != 0);
                }
                iVar7 = (int)*(uint *)(iVar2 + 8) >> 1;
                if (iVar7 < 0) {
                  iVar7 = iVar7 + (uint)((*(uint *)(iVar2 + 8) & 1) != 0);
                }
                in_ST1 = in_ST2;
                in_ST2 = in_ST3;
                in_ST3 = in_ST4;
                in_ST4 = in_ST5;
                in_ST5 = in_ST6;
                in_ST6 = fVar10;
                FUN_0082edcc(*(undefined4 *)(iVar4 + 200),iVar7 + local_c,iVar6 - iVar3);
                bVar1 = in_ST0 < (float10)local_8;
                iVar4 = (uint)extraout_var << 0x10;
                in_ST0 = fVar9;
                if (bVar1) {
                  fVar10 = in_ST6;
                  iVar4 = FUN_00739bf8(iVar2);
                  iVar6 = (int)*(uint *)(iVar2 + 0xc) >> 1;
                  if (iVar6 < 0) {
                    iVar6 = iVar6 + (uint)((*(uint *)(iVar2 + 0xc) & 1) != 0);
                  }
                  iVar7 = (int)*(uint *)(iVar2 + 8) >> 1;
                  if (iVar7 < 0) {
                    iVar7 = iVar7 + (uint)((*(uint *)(iVar2 + 8) & 1) != 0);
                  }
                  in_ST0 = in_ST1;
                  in_ST1 = in_ST2;
                  in_ST2 = in_ST3;
                  in_ST3 = in_ST4;
                  in_ST4 = in_ST5;
                  in_ST5 = in_ST6;
                  in_ST6 = fVar10;
                  iVar4 = FUN_0082edcc(*(undefined4 *)(iVar4 + 200),iVar7 + local_c,iVar6 - iVar3);
                  local_8 = (float)fVar9;
                }
              }
            }
            iVar3 = iVar3 + 1;
            iVar8 = iVar8 + -1;
            fVar9 = in_ST1;
          } while (iVar8 != 0);
        }
        local_c = local_c + 1;
        local_10 = local_10 + -1;
      } while (local_10 != 0);
    }
    fVar9 = (float10)local_8;
    fVar5 = (float)CONCAT22((short)((uint)iVar4 >> 0x10),
                            (ushort)(_DAT_006b1428 < fVar9) << 8 |
                            (ushort)(NAN(_DAT_006b1428) || NAN(fVar9)) << 10 |
                            (ushort)(_DAT_006b1428 == fVar9) << 0xe);
    if (_DAT_006b1428 < fVar9 || (_DAT_006b1428 == fVar9) != 0) {
      fVar5 = 0.0;
    }
  }
  return fVar5;
}


// ====================================================================== //
// addr:      006b09a4
// name:      GetMapMinMaxHeight
// signature: DWS-native: procedure GetMapMinMaxHeight(const x, y: Integer; const rad: Float; var minh, maxh: Float)
// body_size: 712
// callers (0): (none)
// callees (5): FUN_00439fbc, FUN_004a6b30, FUN_00739bf8, FUN_0082edcc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetMapMinMaxHeight(const x, y: Integer; const rad: Float; var minh, maxh:
   Float) */

void __stdcall GetMapMinMaxHeight(int x,int y,float rad,float *minh,float maxh)

{
  uint uVar1;
  float10 fVar2;
  float10 fVar3;
  char cVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  float10 in_ST0;
  float10 fVar12;
  float10 fVar13;
  float10 in_ST1;
  float10 in_ST2;
  float10 in_ST3;
  float10 in_ST4;
  float10 in_ST5;
  float10 fVar14;
  float10 fVar15;
  float10 fVar16;
  int local_14;
  int local_10;
  
  iVar5 = GetDMScriptRoot();
  if (*(int *)(iVar5 + 0x4c) == 0) {
    *minh = 0.0;
    *(undefined4 *)maxh = 0;
  }
  else {
    GetDMScriptRoot();
    GetDMScriptRoot();
    cVar4 = FUN_004a6b30();
    if (cVar4 != '\0') {
      GetDMScriptRoot();
      GetDMScriptRoot();
      cVar4 = FUN_004a6b30();
      if (cVar4 != '\0') {
        iVar5 = GetDMScriptRoot();
        uVar1 = *(uint *)(*(int *)(*(int *)(iVar5 + 0x4c) + 0x5c) + 8);
        iVar5 = (int)uVar1 >> 1;
        if (iVar5 < 0) {
          iVar5 = iVar5 + (uint)((uVar1 & 1) != 0);
        }
        iVar5 = x + iVar5;
        iVar6 = GetDMScriptRoot();
        uVar1 = *(uint *)(*(int *)(*(int *)(iVar6 + 0x4c) + 0x5c) + 0xc);
        iVar6 = (int)uVar1 >> 1;
        if (iVar6 < 0) {
          iVar6 = iVar6 + (uint)((uVar1 & 1) != 0);
        }
        iVar6 = iVar6 - y;
        *(undefined4 *)maxh = 0xff7fc99e;
        *minh = 3.4e+38;
        iVar7 = GetDMScriptRoot();
        iVar7 = FUN_00739bf8(*(undefined4 *)(*(int *)(iVar7 + 0x4c) + 0x5c));
        iVar8 = FUN_00439fbc();
        iVar11 = -iVar8;
        iVar9 = FUN_00439fbc();
        if (iVar9 < iVar11) {
          return;
        }
        local_10 = iVar9 + iVar8 + 1;
        do {
          iVar8 = FUN_00439fbc();
          iVar10 = -iVar8;
          iVar9 = FUN_00439fbc();
          if (iVar10 <= iVar9) {
            local_14 = iVar9 + iVar8 + 1;
            fVar13 = in_ST2;
            do {
              iVar8 = iVar11 * iVar11 + (int)((longlong)iVar10 * (longlong)iVar10);
              in_ST2 = fVar13;
              if ((((float)iVar8 <= rad * rad) &&
                  (iVar9 = *(int *)(iVar7 + 0xd4) + -1, fVar14 = in_ST5,
                  cVar4 = FUN_004a6b30(iVar9,(int)((ulonglong)((longlong)iVar10 * (longlong)iVar10)
                                                  >> 0x20),iVar8,(float)iVar9,0,
                                       SUB42((float)(iVar5 + iVar11),0)), in_ST2 = fVar13,
                  cVar4 != '\0')) &&
                 (fVar15 = fVar14, cVar4 = FUN_004a6b30(), in_ST2 = fVar13, cVar4 != '\0')) {
                FUN_0082edcc(*(undefined4 *)(iVar7 + 200),iVar5 + iVar11,iVar6 + iVar10);
                fVar12 = in_ST1;
                fVar2 = in_ST3;
                in_ST2 = in_ST4;
                fVar3 = in_ST5;
                if ((float10)*(float *)maxh < in_ST0) {
                  fVar12 = fVar13;
                  fVar13 = in_ST3;
                  in_ST2 = in_ST5;
                  fVar16 = fVar15;
                  FUN_0082edcc(*(undefined4 *)(iVar7 + 200),iVar5 + iVar11,iVar6 + iVar10);
                  *(float *)maxh = (float)in_ST1;
                  fVar2 = in_ST4;
                  fVar3 = fVar14;
                  fVar14 = fVar15;
                  fVar15 = fVar16;
                }
                in_ST5 = fVar15;
                in_ST4 = fVar14;
                in_ST3 = fVar3;
                in_ST1 = fVar2;
                fVar14 = in_ST5;
                FUN_0082edcc(*(undefined4 *)(iVar7 + 200),iVar5 + iVar11,iVar6 + iVar10);
                in_ST0 = fVar13;
                if (fVar12 < (float10)*minh) {
                  in_ST0 = in_ST1;
                  in_ST1 = in_ST2;
                  in_ST2 = in_ST3;
                  in_ST3 = in_ST4;
                  in_ST4 = in_ST5;
                  in_ST5 = fVar14;
                  FUN_0082edcc(*(undefined4 *)(iVar7 + 200),iVar5 + iVar11,iVar6 + iVar10);
                  *minh = (float)fVar13;
                }
              }
              iVar10 = iVar10 + 1;
              local_14 = local_14 + -1;
              fVar13 = in_ST2;
            } while (local_14 != 0);
          }
          iVar11 = iVar11 + 1;
          local_10 = local_10 + -1;
        } while (local_10 != 0);
        return;
      }
    }
    *minh = 0.0;
    *(undefined4 *)maxh = 0;
  }
  return;
}


// ====================================================================== //
// addr:      006b1614
// name:      GetMapMinMaxHeightInRect
// signature: DWS-native: procedure GetMapMinMaxHeightInRect(const minx, miny, maxx, maxy: Float; var minh, maxh: Float)
// body_size: 623
// callers (0): (none)
// callees (6): FUN_00439fbc, FUN_004a6aa0, FUN_004a6b30, FUN_00739bf8, FUN_0082edcc, GetDMScriptRoot
// ====================================================================== //


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* DWS-native: procedure GetMapMinMaxHeightInRect(const minx, miny, maxx, maxy: Float; var minh,
   maxh: Float) */

void __stdcall
GetMapMinMaxHeightInRect(float minx,float miny,float maxx,float maxy,float *minh,float maxh)

{
  float10 fVar1;
  float10 fVar2;
  char cVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  float10 in_ST0;
  float10 fVar11;
  float10 fVar12;
  float10 in_ST1;
  float10 in_ST2;
  float10 in_ST3;
  float10 in_ST4;
  float10 in_ST5;
  float10 in_ST6;
  float10 fVar13;
  float10 fVar14;
  int local_18;
  int local_14;
  int local_c;
  int local_8;
  
  iVar4 = GetDMScriptRoot();
  if (*(int *)(iVar4 + 0x4c) == 0) {
    *minh = 0.0;
    *(undefined4 *)maxh = 0;
  }
  else {
    *(undefined4 *)maxh = 0xff7fc99e;
    *minh = 3.4e+38;
    iVar4 = GetDMScriptRoot();
    iVar5 = FUN_00739bf8(*(undefined4 *)(*(int *)(iVar4 + 0x4c) + 0x5c));
    iVar4 = GetDMScriptRoot();
    iVar4 = *(int *)(*(int *)(iVar4 + 0x4c) + 0x5c);
    iVar6 = FUN_004a6aa0();
    iVar7 = FUN_00439fbc();
    if (iVar6 <= iVar7) {
      local_14 = (iVar7 - iVar6) + 1;
      do {
        iVar7 = FUN_004a6aa0();
        iVar8 = FUN_00439fbc();
        if (iVar7 <= iVar8) {
          local_18 = (iVar8 - iVar7) + 1;
          fVar12 = in_ST2;
          do {
            GetDMScriptRoot();
            GetDMScriptRoot();
            cVar3 = FUN_004a6b30();
            in_ST2 = fVar12;
            if (cVar3 != '\0') {
              GetDMScriptRoot();
              GetDMScriptRoot();
              fVar13 = in_ST6;
              cVar3 = FUN_004a6b30();
              in_ST2 = fVar12;
              if (cVar3 != '\0') {
                iVar8 = FUN_00739bf8(iVar4);
                iVar9 = (int)*(uint *)(iVar4 + 0xc) >> 1;
                if (iVar9 < 0) {
                  iVar9 = iVar9 + (uint)((*(uint *)(iVar4 + 0xc) & 1) != 0);
                }
                iVar10 = (int)*(uint *)(iVar4 + 8) >> 1;
                if (iVar10 < 0) {
                  iVar10 = iVar10 + (uint)((*(uint *)(iVar4 + 8) & 1) != 0);
                }
                FUN_0082edcc(*(undefined4 *)(iVar8 + 200),iVar10 + iVar6,iVar9 - iVar7);
                fVar11 = in_ST1;
                fVar1 = in_ST3;
                in_ST2 = in_ST4;
                fVar2 = in_ST5;
                if ((float10)*(float *)maxh < in_ST0) {
                  iVar8 = (int)*(uint *)(iVar4 + 0xc) >> 1;
                  if (iVar8 < 0) {
                    iVar8 = iVar8 + (uint)((*(uint *)(iVar4 + 0xc) & 1) != 0);
                  }
                  iVar9 = (int)*(uint *)(iVar4 + 8) >> 1;
                  if (iVar9 < 0) {
                    iVar9 = iVar9 + (uint)((*(uint *)(iVar4 + 8) & 1) != 0);
                  }
                  fVar11 = fVar12;
                  fVar12 = in_ST3;
                  in_ST2 = in_ST5;
                  fVar14 = fVar13;
                  FUN_0082edcc(*(undefined4 *)(iVar5 + 200),iVar9 + iVar6,iVar8 - iVar7);
                  *(float *)maxh = (float)in_ST1;
                  fVar1 = in_ST4;
                  fVar2 = in_ST6;
                  in_ST6 = fVar13;
                  fVar13 = fVar14;
                }
                in_ST5 = fVar13;
                in_ST4 = in_ST6;
                in_ST3 = fVar2;
                in_ST1 = fVar1;
                in_ST6 = in_ST5;
                iVar8 = FUN_00739bf8(iVar4);
                iVar9 = (int)*(uint *)(iVar4 + 0xc) >> 1;
                if (iVar9 < 0) {
                  iVar9 = iVar9 + (uint)((*(uint *)(iVar4 + 0xc) & 1) != 0);
                }
                iVar10 = (int)*(uint *)(iVar4 + 8) >> 1;
                if (iVar10 < 0) {
                  iVar10 = iVar10 + (uint)((*(uint *)(iVar4 + 8) & 1) != 0);
                }
                FUN_0082edcc(*(undefined4 *)(iVar8 + 200),iVar10 + iVar6,iVar9 - iVar7);
                in_ST0 = fVar12;
                if (fVar11 < (float10)*minh) {
                  fVar13 = in_ST6;
                  iVar8 = FUN_00739bf8(iVar4);
                  in_ST0 = in_ST1;
                  in_ST1 = in_ST2;
                  in_ST2 = in_ST3;
                  in_ST3 = in_ST4;
                  in_ST4 = in_ST5;
                  in_ST5 = in_ST6;
                  in_ST6 = fVar13;
                  FUN_0082edcc(*(undefined4 *)(iVar8 + 200),local_8 + iVar6,local_c + iVar7);
                  *minh = (float)fVar12;
                }
              }
            }
            iVar7 = iVar7 + 1;
            local_18 = local_18 + -1;
            fVar12 = in_ST2;
          } while (local_18 != 0);
        }
        iVar6 = iVar6 + 1;
        local_14 = local_14 + -1;
      } while (local_14 != 0);
    }
    if ((float10)*(float *)maxh <= _DAT_006b1884) {
      *(undefined4 *)maxh = 0;
    }
    if (_DAT_006b1890 <= (float10)*minh) {
      *minh = 0.0;
    }
  }
  return;
}


// ====================================================================== //
// addr:      006afef4
// name:      GetMapMostFrequentTile
// signature: DWS-native: function GetMapMostFrequentTile(const x, y: Integer; const rad: Float): String
// body_size: 868
// callers (0): (none)
// callees (13): FUN_00405400, FUN_00405454, FUN_00406b74, FUN_00406d50, FUN_00406e7c, FUN_00439fbc, FUN_004a6b30, FUN_00576e34, ... +5 more
// ====================================================================== //


/* DWS-native: function GetMapMostFrequentTile(const x, y: Integer; const rad: Float): String */

char * __stdcall GetMapMostFrequentTile(int x,int y,float rad)

{
  int *piVar1;
  undefined1 *puVar2;
  char cVar3;
  undefined2 uVar4;
  int iVar5;
  uint uVar6;
  int iVar7;
  undefined4 uVar8;
  char *pcVar9;
  int iVar10;
  int iVar11;
  int iVar12;
  undefined4 *in_FS_OFFSET;
  float in_stack_00000010;
  undefined4 uStack_58;
  undefined1 *puStack_54;
  undefined1 *puStack_50;
  byte local_40 [24];
  int local_28;
  int local_24;
  float local_20;
  int local_1c;
  int local_18;
  int local_14;
  int local_10;
  int local_c;
  uint local_8;
  
  puStack_50 = &stack0xfffffffc;
  local_14 = 0;
  puStack_54 = &LAB_006b0258;
  uStack_58 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_58;
  iVar5 = GetDMScriptRoot();
  if (*(int *)(iVar5 + 0x4c) == 0) {
    FUN_00405400(x);
  }
  else {
    local_20 = (float)y;
    iVar5 = GetDMScriptRoot();
    uVar6 = -*(int *)(*(int *)(*(int *)(iVar5 + 0x4c) + 0x5c) + 8);
    local_24 = (int)uVar6 >> 1;
    if (local_24 < 0) {
      local_24 = local_24 + (uint)((uVar6 & 1) != 0);
    }
    iVar5 = GetDMScriptRoot();
    uVar6 = *(uint *)(*(int *)(*(int *)(iVar5 + 0x4c) + 0x5c) + 8);
    local_28 = (int)uVar6 >> 1;
    if (local_28 < 0) {
      local_28 = local_28 + (uint)((uVar6 & 1) != 0);
    }
    cVar3 = FUN_004a6b30();
    if (cVar3 != '\0') {
      local_20 = rad;
      iVar5 = GetDMScriptRoot();
      uVar6 = -*(int *)(*(int *)(*(int *)(iVar5 + 0x4c) + 0x5c) + 0xc);
      local_24 = (int)uVar6 >> 1;
      if (local_24 < 0) {
        local_24 = local_24 + (uint)((uVar6 & 1) != 0);
      }
      iVar5 = GetDMScriptRoot();
      uVar6 = *(uint *)(*(int *)(*(int *)(iVar5 + 0x4c) + 0x5c) + 0xc);
      local_28 = (int)uVar6 >> 1;
      if (local_28 < 0) {
        local_28 = local_28 + (uint)((uVar6 & 1) != 0);
      }
      cVar3 = FUN_004a6b30();
      if (cVar3 != '\0') {
        iVar5 = GetDMScriptRoot();
        FUN_00576e34(*(undefined4 *)(*(int *)(*(int *)(iVar5 + 0x4c) + 0x5c) + 0x18));
        uVar4 = FUN_0082e3dc();
        FUN_00406d50(&local_14,&DAT_006afed0,1,uVar4);
        iVar5 = GetDMScriptRoot();
        FUN_00576e34(*(undefined4 *)(*(int *)(*(int *)(iVar5 + 0x4c) + 0x5c) + 0x18));
        iVar5 = FUN_0082e3dc();
        if (-1 < iVar5 + -1) {
          iVar10 = 0;
          local_18 = iVar5;
          do {
            *(undefined4 *)(local_14 + iVar10 * 4) = 0;
            iVar10 = iVar10 + 1;
            local_18 = local_18 + -1;
          } while (local_18 != 0);
        }
        iVar5 = GetDMScriptRoot();
        uVar6 = *(uint *)(*(int *)(*(int *)(iVar5 + 0x4c) + 0x5c) + 8);
        local_c = (int)uVar6 >> 1;
        if (local_c < 0) {
          local_c = local_c + (uint)((uVar6 & 1) != 0);
        }
        local_c = y + local_c;
        iVar5 = GetDMScriptRoot();
        uVar6 = *(uint *)(*(int *)(*(int *)(iVar5 + 0x4c) + 0x5c) + 0xc);
        local_10 = (int)uVar6 >> 1;
        if (local_10 < 0) {
          local_10 = local_10 + (uint)((uVar6 & 1) != 0);
        }
        local_10 = local_10 - (int)rad;
        iVar5 = GetDMScriptRoot();
        iVar5 = FUN_00739bf8(*(undefined4 *)(*(int *)(iVar5 + 0x4c) + 0x5c));
        iVar10 = FUN_00439fbc();
        iVar11 = -iVar10;
        iVar7 = FUN_00439fbc();
        if (iVar11 <= iVar7) {
          local_18 = iVar7 + iVar10 + 1;
          do {
            iVar10 = FUN_00439fbc();
            iVar12 = -iVar10;
            iVar7 = FUN_00439fbc();
            if (iVar12 <= iVar7) {
              local_1c = iVar7 + iVar10 + 1;
              do {
                local_20 = (float)(iVar11 * iVar11 + (int)((longlong)iVar12 * (longlong)iVar12));
                if ((float)(int)local_20 <= in_stack_00000010 * in_stack_00000010) {
                  local_24 = local_c + iVar11;
                  local_28 = *(int *)(iVar5 + 0xd4) + -1;
                  cVar3 = FUN_004a6b30(local_28,(int)((ulonglong)
                                                      ((longlong)iVar12 * (longlong)iVar12) >> 0x20)
                                       ,local_20,(float)local_28,0,SUB42((float)local_24,0));
                  if (cVar3 != '\0') {
                    local_24 = local_10 + iVar12;
                    local_28 = *(int *)(iVar5 + 0xd8) + -1;
                    cVar3 = FUN_004a6b30();
                    if (cVar3 != '\0') {
                      FUN_0082ec5c(*(undefined4 *)(iVar5 + 200),local_c + iVar11,local_10 + iVar12,
                                   (short)local_40);
                      local_8 = (uint)local_40[0];
                      iVar10 = FUN_00406b74(local_14);
                      if ((int)local_8 < iVar10) {
                        piVar1 = (int *)(local_14 + local_8 * 4);
                        *piVar1 = *piVar1 + 1;
                      }
                    }
                  }
                }
                iVar12 = iVar12 + 1;
                local_1c = local_1c + -1;
              } while (local_1c != 0);
            }
            iVar11 = iVar11 + 1;
            local_18 = local_18 + -1;
          } while (local_18 != 0);
        }
        iVar5 = 0;
        local_8 = 0xffffffff;
        iVar10 = GetDMScriptRoot();
        FUN_00576e34(*(undefined4 *)(*(int *)(*(int *)(iVar10 + 0x4c) + 0x5c) + 0x18));
        iVar10 = FUN_0082e3dc();
        if (-1 < iVar10 + -1) {
          uVar6 = 0;
          local_18 = iVar10;
          do {
            iVar10 = *(int *)(local_14 + uVar6 * 4);
            if (iVar5 < iVar10) {
              iVar5 = iVar10;
              local_8 = uVar6;
            }
            uVar6 = uVar6 + 1;
            local_18 = local_18 + -1;
          } while (local_18 != 0);
        }
        iVar5 = GetDMScriptRoot();
        uVar8 = FUN_00576e34(*(undefined4 *)(*(int *)(*(int *)(iVar5 + 0x4c) + 0x5c) + 0x18));
        iVar5 = FUN_0082e2f4(uVar8,local_8);
        FUN_00405454(x,*(undefined4 *)(iVar5 + 0x18));
        FUN_00406e7c(&local_14,&DAT_006afed0);
        goto LAB_006b023c;
      }
    }
    FUN_00405400(x);
  }
LAB_006b023c:
  puVar2 = puStack_50;
  *in_FS_OFFSET = uStack_58;
  puStack_50 = &LAB_006b025f;
  puStack_54 = (undefined1 *)0x6b0257;
  pcVar9 = (char *)FUN_00406e7c(&local_14,&DAT_006afed0,puVar2);
  return pcVar9;
}


// ====================================================================== //
// addr:      006abdbc
// name:      GetMapNeeded
// signature: DWS-native: procedure GetMapNeeded(var filen,zonen,presetn:String;var w,h,c,k0,k1,setind,seasind,watind:Integer;var mapinffile,trigfile,sndvolfile,ambsndfile,inimachfile,inimachstate,guifile,guistate,lightname,casttype,poststate:String;var border,needed:Boolean)
// body_size: 498
// callers (0): (none)
// callees (3): FUN_00405454, GetDMScriptRoot, _System_UnpackInt64
// ====================================================================== //


/* DWS-native: procedure GetMapNeeded(var filen,zonen,presetn:String;var
   w,h,c,k0,k1,setind,seasind,watind:Integer;var
   mapinffile,trigfile,sndvolfile,ambsndfile,inimachfile,inimachstate,guifile,guistate,lightname,casttype,poststate:String;var
   border,needed:Boolean) */

void __stdcall
GetMapNeeded(char **filen,char *zonen,char *presetn,int *w,int h,int c,int k0,int k1,int setind,
            int seasind,int watind,char **mapinffile,char *trigfile,char *sndvolfile,
            char *ambsndfile,char *inimachfile,char *inimachstate,char *guifile,char *guistate,
            char *lightname,char *casttype,char *poststate,bool *border,bool needed)

{
  int iVar1;
  int _unused_ecx;
  undefined3 in_stack_00000061;
  
  iVar1 = GetDMScriptRoot();
  *_needed = *(undefined1 *)(*(int *)(iVar1 + 0x4c) + 0xf1);
  iVar1 = GetDMScriptRoot();
  FUN_00405454(filen,*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0xf4));
  iVar1 = GetDMScriptRoot();
  FUN_00405454(zonen,*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0xf8));
  iVar1 = GetDMScriptRoot();
  FUN_00405454(presetn,*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0xfc));
  iVar1 = GetDMScriptRoot();
  *w = *(int *)(*(int *)(iVar1 + 0x4c) + 0x100);
  iVar1 = GetDMScriptRoot();
  *(undefined4 *)h = *(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x104);
  iVar1 = GetDMScriptRoot();
  *(undefined4 *)c = *(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x108);
  iVar1 = GetDMScriptRoot();
  _System_UnpackInt64((int *)k0,(int *)k1,_unused_ecx,*(int *)(*(int *)(iVar1 + 0x4c) + 0x110),
                      *(int *)(*(int *)(iVar1 + 0x4c) + 0x114));
  iVar1 = GetDMScriptRoot();
  *(undefined4 *)setind = *(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x118);
  iVar1 = GetDMScriptRoot();
  *(undefined4 *)seasind = *(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x11c);
  iVar1 = GetDMScriptRoot();
  *(undefined4 *)watind = *(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x120);
  iVar1 = GetDMScriptRoot();
  FUN_00405454(mapinffile,*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x124));
  iVar1 = GetDMScriptRoot();
  FUN_00405454(trigfile,*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x128));
  iVar1 = GetDMScriptRoot();
  FUN_00405454(sndvolfile,*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 300));
  iVar1 = GetDMScriptRoot();
  FUN_00405454(ambsndfile,*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x130));
  iVar1 = GetDMScriptRoot();
  FUN_00405454(inimachfile,*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x134));
  iVar1 = GetDMScriptRoot();
  FUN_00405454(inimachstate,*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x138));
  iVar1 = GetDMScriptRoot();
  FUN_00405454(guifile,*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x13c));
  iVar1 = GetDMScriptRoot();
  FUN_00405454(guistate,*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x140));
  iVar1 = GetDMScriptRoot();
  FUN_00405454(lightname,*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x144));
  iVar1 = GetDMScriptRoot();
  FUN_00405454(casttype,*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x148));
  iVar1 = GetDMScriptRoot();
  *border = *(bool *)(*(int *)(iVar1 + 0x4c) + 0x14c);
  iVar1 = GetDMScriptRoot();
  FUN_00405454(poststate,*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x150));
  return;
}


// ====================================================================== //
// addr:      0068b240
// name:      GetMapNextUniqId
// signature: DWS-native: function GetMapNextUniqId: Integer
// body_size: 160
// callers (0): (none)
// callees (3): FUN_00710238, FUN_0089df30, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetMapNextUniqId: Integer */

int __stdcall GetMapNextUniqId(void)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_00710238(*(undefined4 *)(iVar2 + 0x4c));
  if (0 < *(int *)(iVar2 + 0x198)) {
    iVar2 = GetDMScriptRoot();
    iVar2 = FUN_00710238(*(undefined4 *)(iVar2 + 0x4c));
    iVar2 = *(int *)(iVar2 + 0x198);
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_00710238(*(undefined4 *)(iVar3 + 0x4c));
    if (iVar2 < *(int *)(*(int *)(iVar3 + 400) + 0xc)) {
      iVar2 = GetDMScriptRoot();
      iVar2 = FUN_00710238(*(undefined4 *)(iVar2 + 0x4c));
      uVar1 = *(undefined4 *)(iVar2 + 0x198);
      iVar2 = GetDMScriptRoot();
      iVar2 = FUN_00710238(*(undefined4 *)(iVar2 + 0x4c));
      iVar2 = FUN_0089df30(*(undefined4 *)(iVar2 + 400),uVar1);
      if (iVar2 == 0) {
        iVar2 = GetDMScriptRoot();
        iVar2 = FUN_00710238(*(undefined4 *)(iVar2 + 0x4c));
        return *(int *)(iVar2 + 0x198);
      }
    }
  }
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_00710238(*(undefined4 *)(iVar2 + 0x4c));
  return *(int *)(*(int *)(iVar2 + 400) + 0xc);
}


// ====================================================================== //
// addr:      0068a5a0
// name:      GetMapUniqueId
// signature: DWS-native: function GetMapUniqueId : String
// body_size: 29
// callers (0): (none)
// callees (2): FUN_00405664, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetMapUniqueId : String */

char * __stdcall GetMapUniqueId(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00405664(in_stack_00000004,*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 100);
  return pcVar2;
}


// ====================================================================== //
// addr:      0068b2e0
// name:      GetMapUseUniqNullIndex
// signature: DWS-native: function GetMapUseUniqNullIndex: Boolean
// body_size: 20
// callers (0): (none)
// callees (2): FUN_00710238, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetMapUseUniqNullIndex: Boolean */

bool __stdcall GetMapUseUniqNullIndex(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710238(*(undefined4 *)(iVar1 + 0x4c));
  return (bool)*(undefined1 *)(iVar1 + 0x19c);
}


// ====================================================================== //
// addr:      006899b4
// name:      GetMapValue
// signature: DWS-native: function GetMapValue(const key: String): String
// body_size: 32
// callers (0): (none)
// callees (2): FUN_00863fb4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetMapValue(const key: String): String */

char * __stdcall GetMapValue(char *key)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000008;
  
  iVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00863fb4(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x58),
                                in_stack_00000008,key);
  return pcVar2;
}


// ====================================================================== //
// addr:      00689abc
// name:      GetMapValueInd
// signature: DWS-native: function GetMapValueInd(index: Integer): String
// body_size: 32
// callers (0): (none)
// callees (2): FUN_00864210, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetMapValueInd(index: Integer): String */

char * __stdcall GetMapValueInd(int index)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000008;
  
  iVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00864210(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x58),
                                in_stack_00000008,index);
  return pcVar2;
}


// ====================================================================== //
// addr:      0060eafc
// name:      GetMapVersion
// signature: DWS-native: function GetMapVersion: String
// body_size: 29
// callers (0): (none)
// callees (2): FUN_00405454, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetMapVersion: String */

char * __stdcall GetMapVersion(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x80));
  return pcVar2;
}


// ====================================================================== //
// addr:      006a9228
// name:      GetMapWidth
// signature: DWS-native: function GetMapWidth(): Integer
// body_size: 32
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetMapWidth(): Integer */

int __stdcall GetMapWidth(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    return *(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 8);
  }
  return 1;
}


// ====================================================================== //
// addr:      006ab810
// name:      LoadMapNeeded
// signature: DWS-native: procedure LoadMapNeeded(const filename: String)
// body_size: 43
// callers (0): (none)
// callees (2): FUN_00405454, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure LoadMapNeeded(const filename: String) */

void __stdcall LoadMapNeeded(char *filename)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar1 + 0x4c) + 0xec,filename);
  iVar1 = GetDMScriptRoot();
  *(undefined1 *)(*(int *)(iVar1 + 0x4c) + 0xea) = 1;
  return;
}


// ====================================================================== //
// addr:      0067b5b8
// name:      LoadMapSnapShotToMaterial
// signature: DWS-native: function LoadMapSnapShotToMaterial(const smapfile: String; const smaterial: String): Boolean
// body_size: 160
// callers (0): (none)
// callees (8): FUN_00404574, FUN_00437030, FUN_004c32fc, FUN_004c3618, FUN_00710248, FUN_007144c0, FUN_00770a50, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function LoadMapSnapShotToMaterial(const smapfile: String; const smaterial: String):
   Boolean */

bool __stdcall LoadMapSnapShotToMaterial(char *smapfile,char *smaterial)

{
  undefined1 *puVar1;
  char cVar2;
  undefined1 uVar3;
  int iVar4;
  undefined4 uVar5;
  undefined2 extraout_var;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  undefined4 local_10;
  undefined4 local_c;
  
  puStack_18 = &stack0xfffffffc;
  local_10 = 0;
  local_c = 0;
  puStack_1c = &LAB_0067b658;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  cVar2 = FUN_004c3618(smapfile);
  if (cVar2 != '\0') {
    local_10 = FUN_004c32fc(smapfile,CONCAT22(extraout_var,0x40),0);
    local_c = FUN_00437030(&PTR_FUN_004308c8,1);
    iVar4 = GetDMScriptRoot();
    cVar2 = FUN_007144c0(*(undefined4 *)(iVar4 + 0x4c),local_10,local_c);
    if (cVar2 != '\0') {
      iVar4 = GetDMScriptRoot();
      uVar5 = FUN_00710248(*(undefined4 *)(iVar4 + 0x4c));
      FUN_00770a50(uVar5,smaterial,local_c);
    }
  }
  puVar1 = puStack_18;
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_0067b65f;
  puStack_1c = (undefined1 *)0x67b64f;
  FUN_00404574(local_10,uStack_20,puVar1);
  puStack_1c = (undefined1 *)0x67b657;
  uVar3 = FUN_00404574(local_c);
  return (bool)uVar3;
}


// ====================================================================== //
// addr:      00689bfc
// name:      MapClearStateMachine
// signature: DWS-native: procedure MapClearStateMachine
// body_size: 20
// callers (0): (none)
// callees (2): FUN_008628bc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MapClearStateMachine */

void __stdcall MapClearStateMachine(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_008628bc(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x58));
  return;
}


// ====================================================================== //
// addr:      00689c10
// name:      MapClearStates
// signature: DWS-native: procedure MapClearStates
// body_size: 20
// callers (0): (none)
// callees (2): FUN_008628f4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MapClearStates */

void __stdcall MapClearStates(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_008628f4(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x58));
  return;
}


// ====================================================================== //
// addr:      00689f04
// name:      MapDrawCollision
// signature: DWS-native: procedure MapDrawCollision(x, y : Float; tag : Integer; radius : Float; round : Boolean)
// body_size: 465
// callers (0): (none)
// callees (5): FUN_00403460, FUN_007d77bc, FUN_007d9374, FUN_007d95b4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MapDrawCollision(x, y : Float; tag : Integer; radius : Float; round :
   Boolean) */

void __stdcall MapDrawCollision(float x,float y,int tag,float radius,bool round)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  float local_20 [3];
  int local_14;
  int local_10;
  int local_c;
  int local_8;
  
  local_20[0] = x;
  local_20[1] = 0.0;
  local_20[2] = y;
  iVar1 = GetDMScriptRoot();
  FUN_007d9374(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4),local_20,&local_c);
  local_10 = FUN_00403460();
  if (round) {
    iVar1 = -local_10;
    if (iVar1 <= local_10) {
      local_14 = local_10 * 2 + 1;
      do {
        iVar5 = -local_10;
        if (iVar5 <= local_10) {
          iVar4 = local_10 * 2 + 1;
          do {
            if (-1 < local_8 + iVar1) {
              iVar2 = GetDMScriptRoot();
              if ((local_8 + iVar1 <
                   *(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 8)) &&
                 (-1 < local_c + iVar5)) {
                iVar2 = GetDMScriptRoot();
                if (local_c + iVar5 <
                    *(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 4)) {
                  if ((float)(iVar1 * iVar1 + iVar5 * iVar5) < radius * radius) {
                    iVar2 = tag;
                    iVar3 = GetDMScriptRoot();
                    FUN_007d77bc(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x5c) + 4),
                                 local_8 + iVar1,local_c + iVar5,iVar2);
                  }
                }
              }
            }
            iVar5 = iVar5 + 1;
            iVar4 = iVar4 + -1;
          } while (iVar4 != 0);
        }
        iVar1 = iVar1 + 1;
        local_14 = local_14 + -1;
      } while (local_14 != 0);
      local_14 = 0;
    }
  }
  else {
    iVar1 = -local_10;
    if (iVar1 <= local_10) {
      local_14 = local_10 * 2 + 1;
      do {
        iVar5 = -local_10;
        if (iVar5 <= local_10) {
          iVar4 = local_10 * 2 + 1;
          do {
            if (-1 < local_8 + iVar1) {
              iVar2 = GetDMScriptRoot();
              if ((local_8 + iVar1 <
                   *(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 8)) &&
                 (-1 < local_c + iVar5)) {
                iVar2 = GetDMScriptRoot();
                if (local_c + iVar5 <
                    *(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 4)) {
                  iVar2 = tag;
                  iVar3 = GetDMScriptRoot();
                  FUN_007d77bc(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x5c) + 4),
                               local_8 + iVar1,local_c + iVar5,iVar2);
                }
              }
            }
            iVar5 = iVar5 + 1;
            iVar4 = iVar4 + -1;
          } while (iVar4 != 0);
        }
        iVar1 = iVar1 + 1;
        local_14 = local_14 + -1;
      } while (local_14 != 0);
    }
  }
  iVar1 = local_8 - local_10;
  iVar4 = local_8 + local_10;
  iVar5 = GetDMScriptRoot();
  FUN_007d95b4(*(undefined4 *)(*(int *)(*(int *)(iVar5 + 0x4c) + 0x5c) + 4),local_c - local_10,
               local_c + local_10,iVar4,iVar1);
  return;
}


// ====================================================================== //
// addr:      0068a0d8
// name:      MapDrawCustomMaskCollision
// signature: DWS-native: procedure MapDrawCustomMaskCollision(x, y, angle : Float; tag : Integer)
// body_size: 106
// callers (0): (none)
// callees (5): FUN_004a2144, FUN_004a64e4, FUN_007d788c, FUN_007d9374, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MapDrawCustomMaskCollision(x, y, angle : Float; tag : Integer) */

void __stdcall MapDrawCustomMaskCollision(float x,float y,float angle,int tag)

{
  int iVar1;
  undefined4 in_ECX;
  undefined4 in_EDX;
  float10 in_ST0;
  float fVar2;
  undefined1 *puVar3;
  undefined1 local_18 [12];
  undefined4 local_c;
  undefined4 local_8;
  
  FUN_004a2144(local_18,in_EDX,in_ECX,y,0,x);
  puVar3 = local_18;
  iVar1 = GetDMScriptRoot();
  FUN_007d9374(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4),puVar3,&local_c);
  FUN_004a64e4();
  fVar2 = (float)in_ST0;
  iVar1 = GetDMScriptRoot();
  FUN_007d788c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4),DAT_00904900,local_c,tag
               ,fVar2,local_8);
  return;
}


// ====================================================================== //
// addr:      0068a144
// name:      MapDrawCustomMaskCollisionInGameObject
// signature: DWS-native: procedure MapDrawCustomMaskCollisionInGameObject(gohandle: Integer; tag : Integer)
// body_size: 318
// callers (0): (none)
// callees (14): FUN_004a2a60, FUN_004a3528, FUN_004a64e4, FUN_004a6520, FUN_004a67b8, FUN_004a6a5c, FUN_004a6d18, FUN_00706090, ... +6 more
// ====================================================================== //


/* DWS-native: procedure MapDrawCustomMaskCollisionInGameObject(gohandle: Integer; tag : Integer) */

void __stdcall MapDrawCustomMaskCollisionInGameObject(int gohandle,int tag)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  uint uVar4;
  float10 in_ST3;
  float fVar5;
  undefined1 *puVar6;
  undefined1 local_24 [12];
  undefined1 local_18 [12];
  int local_c;
  int local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_00890d28(*(undefined4 *)(iVar2 + 0x44),local_24);
    puVar6 = local_24;
    iVar3 = GetDMScriptRoot();
    FUN_007d9374(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x5c) + 4),puVar6,&local_c);
    FUN_007cc45c(iVar2,local_18);
    FUN_004a3528(local_18,PTR_DAT_008fc834);
    FUN_004a67b8();
    FUN_004a6520();
    FUN_004a6a5c();
    FUN_004a2a60(local_18,PTR_DAT_008fc834,local_24);
    iVar2 = local_8;
    FUN_004a64e4();
    fVar5 = (float)in_ST3;
    iVar3 = GetDMScriptRoot();
    FUN_007d788c(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x5c) + 4),DAT_00904900,local_c,
                 tag,fVar5,iVar2);
    uVar4 = FUN_004a6d18(*(undefined4 *)(DAT_00904900 + 8),*(undefined4 *)(DAT_00904900 + 0xc));
    iVar2 = (int)uVar4 >> 1;
    if (iVar2 < 0) {
      iVar2 = iVar2 + (uint)((uVar4 & 1) != 0);
    }
    iVar2 = iVar2 + 1;
    iVar3 = GetDMScriptRoot();
    FUN_0085c838(*(undefined4 *)
                  (*(int *)(*(int *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x5c) + 4) + 0x54) + 0xc),
                 local_8 - iVar2,local_c - iVar2,local_c + iVar2,local_8 + iVar2);
  }
  return;
}


// ====================================================================== //
// addr:      00689ba4
// name:      MapExecuteState
// signature: DWS-native: procedure MapExecuteState(const state: String)
// body_size: 74
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405498, FUN_008638e0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MapExecuteState(const state: String) */

void __stdcall MapExecuteState(char *state)

{
  undefined1 *puVar1;
  int iVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = 0;
  puStack_10 = &LAB_00689bee;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  FUN_00405498(&local_8,state);
  iVar2 = GetDMScriptRoot();
  FUN_008638e0(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 0x58),local_8);
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_00689bf5;
  puStack_10 = (undefined1 *)0x689bed;
  FUN_00405400(&local_8,uStack_14,puVar1);
  return;
}


// ====================================================================== //
// addr:      0068a58c
// name:      MapGenerateUniqueId
// signature: DWS-native: procedure MapGenerateUniqueId
// body_size: 17
// callers (0): (none)
// callees (2): FUN_0073a814, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MapGenerateUniqueId */

void __stdcall MapGenerateUniqueId(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_0073a814(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x5c));
  return;
}


// ====================================================================== //
// addr:      006b3010
// name:      MapGeneratorSmoothTerrain
// signature: DWS-native: procedure MapGeneratorSmoothTerrain(const x, y, passes: Integer; const radius: Float)
// body_size: 50
// callers (0): (none)
// callees (2): FUN_00726ae8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MapGeneratorSmoothTerrain(const x, y, passes: Integer; const radius: Float)
    */

void __stdcall MapGeneratorSmoothTerrain(int x,int y,int passes,float radius)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    FUN_00726ae8(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x1a8),x,y,radius,passes);
  }
  return;
}


// ====================================================================== //
// addr:      006b2844
// name:      MapGeneratorSmoothTiles
// signature: DWS-native: procedure MapGeneratorSmoothTiles()
// body_size: 49
// callers (0): (none)
// callees (4): FUN_0071de84, FUN_0071e06c, FUN_00722610, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MapGeneratorSmoothTiles() */

void __stdcall MapGeneratorSmoothTiles(void)

{
  undefined4 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(iVar2 + 0x4c) != 0) {
    iVar2 = GetDMScriptRoot();
    uVar1 = *(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x1a8);
    FUN_0071de84(uVar1);
    FUN_00722610(uVar1);
    FUN_0071e06c(uVar1);
  }
  return;
}


// ====================================================================== //
// addr:      0068b040
// name:      MapInitMachineLoadFromFile
// signature: DWS-native: procedure MapInitMachineLoadFromFile(const val : String)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_00862854, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MapInitMachineLoadFromFile(const val : String) */

void __stdcall MapInitMachineLoadFromFile(char *val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00862854(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x58),val);
  return;
}


// ====================================================================== //
// addr:      0068b494
// name:      MapReplaceTiles
// signature: DWS-native: function MapReplaceTiles(const oldtileind, newtileind : Integer; const swap : Boolean) : Integer
// body_size: 357
// callers (0): (none)
// callees (6): FUN_00576e34, FUN_00739bf8, FUN_0082e3dc, FUN_0082ec5c, FUN_0082ecac, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function MapReplaceTiles(const oldtileind, newtileind : Integer; const swap :
   Boolean) : Integer */

int __stdcall MapReplaceTiles(int oldtileind,int newtileind,bool swap)

{
  int iVar1;
  byte *pbVar2;
  int iVar3;
  byte local_34 [24];
  byte *local_1c;
  int local_18;
  int local_14;
  int local_10;
  int local_c;
  int local_8;
  
  if (-1 < oldtileind) {
    iVar1 = GetDMScriptRoot();
    FUN_00576e34(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x18));
    iVar1 = FUN_0082e3dc();
    if ((oldtileind < iVar1) && (-1 < newtileind)) {
      iVar1 = GetDMScriptRoot();
      FUN_00576e34(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x18));
      iVar1 = FUN_0082e3dc();
      if (newtileind < iVar1) {
        iVar1 = GetDMScriptRoot();
        iVar1 = FUN_00739bf8(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x5c));
        local_14 = *(int *)(*(int *)(iVar1 + 200) + 4);
        if (-1 < local_14 + -1) {
          local_c = 0;
          do {
            iVar1 = GetDMScriptRoot();
            iVar1 = FUN_00739bf8(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x5c));
            iVar1 = *(int *)(*(int *)(iVar1 + 200) + 8);
            if (-1 < iVar1 + -1) {
              local_10 = 0;
              local_18 = iVar1;
              do {
                pbVar2 = local_34;
                iVar1 = GetDMScriptRoot();
                iVar1 = FUN_00739bf8(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x5c));
                FUN_0082ec5c(*(undefined4 *)(iVar1 + 200),local_c,local_10,pbVar2);
                iVar1 = 2;
                local_1c = local_34;
                do {
                  iVar3 = 2;
                  pbVar2 = local_1c;
                  do {
                    if (oldtileind == (uint)*pbVar2) {
                      *pbVar2 = (byte)newtileind;
                    }
                    else if ((swap) && ((uint)*pbVar2 == newtileind)) {
                      *pbVar2 = (byte)oldtileind;
                    }
                    pbVar2 = pbVar2 + 1;
                    iVar3 = iVar3 + -1;
                  } while (iVar3 != 0);
                  local_1c = local_1c + 2;
                  iVar1 = iVar1 + -1;
                } while (iVar1 != 0);
                pbVar2 = local_34;
                iVar1 = GetDMScriptRoot();
                iVar1 = FUN_00739bf8(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x5c));
                FUN_0082ecac(*(undefined4 *)(iVar1 + 200),local_c,local_10,pbVar2);
                local_10 = local_10 + 1;
                local_18 = local_18 + -1;
              } while (local_18 != 0);
            }
            local_c = local_c + 1;
            local_14 = local_14 + -1;
          } while (local_14 != 0);
        }
      }
    }
  }
  return local_8;
}


// ====================================================================== //
// addr:      0068a2f8
// name:      MapStateAdd
// signature: DWS-native: procedure MapStateAdd(const state: String)
// body_size: 55
// callers (0): (none)
// callees (4): FUN_00405454, FUN_00863b5c, FUN_00864914, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MapStateAdd(const state: String) */

void __stdcall MapStateAdd(char *state)

{
  int iVar1;
  int iVar2;
  
  iVar1 = FUN_00864914(&PTR_FUN_00862630,1);
  FUN_00405454(iVar1 + 8,state);
  iVar2 = GetDMScriptRoot();
  FUN_00863b5c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 0x58),iVar1);
  return;
}


// ====================================================================== //
// addr:      0068a330
// name:      MapStateAddCodeLine
// signature: DWS-native: procedure MapStateAddCodeLine(const state, codeline : String)
// body_size: 97
// callers (0): (none)
// callees (5): FUN_00405454, FUN_00863b5c, FUN_00863d4c, FUN_00864914, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MapStateAddCodeLine(const state, codeline : String) */

void __stdcall MapStateAddCodeLine(char *state,char *codeline)

{
  int iVar1;
  int iVar2;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00863d4c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x58),state);
  if (iVar1 == 0) {
    iVar1 = FUN_00864914(&PTR_FUN_00862630,1);
    FUN_00405454(iVar1 + 8,state);
    iVar2 = GetDMScriptRoot();
    FUN_00863b5c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 0x58),iVar1);
  }
  (**(code **)(**(int **)(iVar1 + 0x20) + 0x38))(*(int **)(iVar1 + 0x20),codeline);
  return;
}


// ====================================================================== //
// addr:      0068b1b8
// name:      MapUniqIdCounter
// signature: DWS-native: function MapUniqIdCounter : Integer
// body_size: 20
// callers (0): (none)
// callees (2): FUN_00710238, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function MapUniqIdCounter : Integer */

int __stdcall MapUniqIdCounter(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710238(*(undefined4 *)(iVar1 + 0x4c));
  return *(int *)(iVar1 + 0x194);
}


// ====================================================================== //
// addr:      0068b1cc
// name:      MapUniqNullIndex
// signature: DWS-native: function MapUniqNullIndex : Integer
// body_size: 20
// callers (0): (none)
// callees (2): FUN_00710238, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function MapUniqNullIndex : Integer */

int __stdcall MapUniqNullIndex(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710238(*(undefined4 *)(iVar1 + 0x4c));
  return *(int *)(iVar1 + 0x198);
}


// ====================================================================== //
// addr:      0068b1f8
// name:      MapUniqueGOListByIndex
// signature: DWS-native: function MapUniqueGOListByIndex(index : Integer) : Integer
// body_size: 70
// callers (0): (none)
// callees (3): FUN_00710238, FUN_0089df30, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function MapUniqueGOListByIndex(index : Integer) : Integer */

int __stdcall MapUniqueGOListByIndex(int index)

{
  int iVar1;
  
  if (0 < index) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_00710238(*(undefined4 *)(iVar1 + 0x4c));
    if (index < *(int *)(*(int *)(iVar1 + 400) + 0xc)) {
      iVar1 = GetDMScriptRoot();
      iVar1 = FUN_00710238(*(undefined4 *)(iVar1 + 0x4c));
      iVar1 = FUN_0089df30(*(undefined4 *)(iVar1 + 400),index);
      return iVar1;
    }
  }
  return 0;
}


// ====================================================================== //
// addr:      0068b1e0
// name:      MapUniqueGOListCount
// signature: DWS-native: function MapUniqueGOListCount : Integer
// body_size: 23
// callers (0): (none)
// callees (2): FUN_00710238, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function MapUniqueGOListCount : Integer */

int __stdcall MapUniqueGOListCount(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710238(*(undefined4 *)(iVar1 + 0x4c));
  return *(int *)(*(int *)(iVar1 + 400) + 0xc);
}


// ====================================================================== //
// addr:      006aa5cc
// name:      MapWorldUpdateTerrainData
// signature: DWS-native: procedure MapWorldUpdateTerrainData(tag: Integer; deltaheight: Float)
// body_size: 50
// callers (0): (none)
// callees (2): FUN_007d8a14, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MapWorldUpdateTerrainData(tag: Integer; deltaheight: Float) */

void __stdcall MapWorldUpdateTerrainData(int tag,float deltaheight)

{
  undefined4 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(iVar2 + 0x4c) != 0) {
    iVar2 = GetDMScriptRoot();
    uVar1 = *(undefined4 *)(*(int *)(iVar2 + 0x4c) + 0x5c);
    iVar2 = GetDMScriptRoot();
    FUN_007d8a14(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4),uVar1);
  }
  return;
}


// ====================================================================== //
// addr:      00689a7c
// name:      SetMapBoolValue
// signature: DWS-native: procedure SetMapBoolValue(const key: String; value: Boolean)
// body_size: 32
// callers (0): (none)
// callees (2): FUN_008641d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetMapBoolValue(const key: String; value: Boolean) */

void __stdcall SetMapBoolValue(char *key,bool value)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_008641d8(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x58),key,value);
  return;
}


// ====================================================================== //
// addr:      00689b84
// name:      SetMapBoolValueInd
// signature: DWS-native: procedure SetMapBoolValueInd(index: Integer; value: Boolean)
// body_size: 32
// callers (0): (none)
// callees (2): FUN_0086444c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetMapBoolValueInd(index: Integer; value: Boolean) */

void __stdcall SetMapBoolValueInd(int index,bool value)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_0086444c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x58),index,value);
  return;
}


// ====================================================================== //
// addr:      00689a14
// name:      SetMapFloatValue
// signature: DWS-native: procedure SetMapFloatValue(const key: String; value: Float)
// body_size: 32
// callers (0): (none)
// callees (2): FUN_00864040, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetMapFloatValue(const key: String; value: Float) */

void __stdcall SetMapFloatValue(char *key,float value)

{
  int iVar1;
  undefined4 extraout_ECX;
  
  iVar1 = GetDMScriptRoot();
  FUN_00864040(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x58),key,extraout_ECX,
               value);
  return;
}


// ====================================================================== //
// addr:      00689b44
// name:      SetMapFloatValueInd
// signature: DWS-native: procedure SetMapFloatValueInd(index: Integer; value: Float)
// body_size: 32
// callers (0): (none)
// callees (2): FUN_0086429c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetMapFloatValueInd(index: Integer; value: Float) */

void __stdcall SetMapFloatValueInd(int index,float value)

{
  int iVar1;
  undefined4 extraout_ECX;
  
  iVar1 = GetDMScriptRoot();
  FUN_0086429c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x58),index,extraout_ECX,
               value);
  return;
}


// ====================================================================== //
// addr:      006ac28c
// name:      SetMapGeneratorRandomKey
// signature: DWS-native: procedure SetMapGeneratorRandomKey(const randkey0, randkey1: Integer)
// body_size: 40
// callers (0): (none)
// callees (2): GetDMScriptRoot, _System_PackInt64
// ====================================================================== //


/* DWS-native: procedure SetMapGeneratorRandomKey(const randkey0, randkey1: Integer) */

void __stdcall SetMapGeneratorRandomKey(int randkey0,int randkey1)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 extraout_EDX;
  
  uVar1 = _System_PackInt64(randkey0,randkey1);
  iVar2 = GetDMScriptRoot();
  iVar2 = *(int *)(*(int *)(iVar2 + 0x4c) + 0x1a8);
  *(undefined4 *)(iVar2 + 0x18) = uVar1;
  *(undefined4 *)(iVar2 + 0x1c) = extraout_EDX;
  return;
}


// ====================================================================== //
// addr:      006899d4
// name:      SetMapIntValue
// signature: DWS-native: procedure SetMapIntValue(const key: String; value: Integer)
// body_size: 32
// callers (0): (none)
// callees (2): FUN_008640f4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetMapIntValue(const key: String; value: Integer) */

void __stdcall SetMapIntValue(char *key,int value)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_008640f4(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x58),key,value);
  return;
}


// ====================================================================== //
// addr:      00689afc
// name:      SetMapIntValueInd
// signature: DWS-native: procedure SetMapIntValueInd(index: Integer; value: Integer)
// body_size: 32
// callers (0): (none)
// callees (2): FUN_00864350, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetMapIntValueInd(index: Integer; value: Integer) */

void __stdcall SetMapIntValueInd(int index,int value)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00864350(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x58),index,value);
  return;
}


// ====================================================================== //
// addr:      006abfb0
// name:      SetMapNeeded
// signature: DWS-native: procedure SetMapNeeded(filen,zonen,presetn:String;w,h,c,k0,k1,setind,seasind,watind:Integer;mapinffile,trigfile,sndvolfile,ambsndfile,inimachfile,inimachstate,guifile,guistate,lightname,casttype,poststate:String;border,needed:Boolean)
// body_size: 632
// callers (0): (none)
// callees (5): FUN_00405424, FUN_00405454, FUN_004058b0, GetDMScriptRoot, _System_PackInt64
// ====================================================================== //


/* DWS-native: procedure
   SetMapNeeded(filen,zonen,presetn:String;w,h,c,k0,k1,setind,seasind,watind:Integer;mapinffile,trigfile,sndvolfile,ambsndfile,inimachfile,inimachstate,guifile,guistate,lightname,casttype,poststate:String;border,needed:Boolean)
    */

void __stdcall
SetMapNeeded(char *filen,char *zonen,char *presetn,int w,int h,int c,int k0,int k1,int setind,
            int seasind,int watind,char *mapinffile,char *trigfile,char *sndvolfile,char *ambsndfile
            ,char *inimachfile,char *inimachstate,char *guifile,char *guistate,char *lightname,
            char *casttype,char *poststate,bool border,bool needed)

{
  undefined1 *puVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 extraout_EDX;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = (undefined1 *)0x6abfbb;
  FUN_004058b0(filen);
  puStack_8 = (undefined1 *)0x6abfc3;
  FUN_004058b0(zonen);
  puStack_8 = (undefined1 *)0x6abfcb;
  FUN_004058b0(presetn);
  puStack_8 = (undefined1 *)0x6abfd3;
  FUN_004058b0(mapinffile);
  puStack_8 = (undefined1 *)0x6abfdb;
  FUN_004058b0(trigfile);
  puStack_8 = (undefined1 *)0x6abfe3;
  FUN_004058b0(sndvolfile);
  puStack_8 = (undefined1 *)0x6abfeb;
  FUN_004058b0(ambsndfile);
  puStack_8 = (undefined1 *)0x6abff3;
  FUN_004058b0(inimachfile);
  puStack_8 = (undefined1 *)0x6abffb;
  FUN_004058b0(inimachstate);
  puStack_8 = (undefined1 *)0x6ac003;
  FUN_004058b0(guifile);
  puStack_8 = (undefined1 *)0x6ac00b;
  FUN_004058b0(guistate);
  puStack_8 = (undefined1 *)0x6ac013;
  FUN_004058b0(lightname);
  puStack_8 = (undefined1 *)0x6ac01b;
  FUN_004058b0(casttype);
  puStack_8 = (undefined1 *)0x6ac023;
  FUN_004058b0(poststate);
  puStack_c = &LAB_006ac228;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  puStack_8 = &stack0xfffffffc;
  iVar2 = GetDMScriptRoot();
  *(bool *)(*(int *)(iVar2 + 0x4c) + 0xf1) = needed;
  iVar2 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar2 + 0x4c) + 0xf4,filen);
  iVar2 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar2 + 0x4c) + 0xf8,zonen);
  iVar2 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar2 + 0x4c) + 0xfc,presetn);
  iVar2 = GetDMScriptRoot();
  *(int *)(*(int *)(iVar2 + 0x4c) + 0x100) = w;
  iVar2 = GetDMScriptRoot();
  *(int *)(*(int *)(iVar2 + 0x4c) + 0x104) = h;
  iVar2 = GetDMScriptRoot();
  *(int *)(*(int *)(iVar2 + 0x4c) + 0x108) = c;
  uVar3 = _System_PackInt64(k0,k1);
  iVar2 = GetDMScriptRoot();
  iVar2 = *(int *)(iVar2 + 0x4c);
  *(undefined4 *)(iVar2 + 0x110) = uVar3;
  *(undefined4 *)(iVar2 + 0x114) = extraout_EDX;
  iVar2 = GetDMScriptRoot();
  *(int *)(*(int *)(iVar2 + 0x4c) + 0x118) = setind;
  iVar2 = GetDMScriptRoot();
  *(int *)(*(int *)(iVar2 + 0x4c) + 0x11c) = seasind;
  iVar2 = GetDMScriptRoot();
  *(int *)(*(int *)(iVar2 + 0x4c) + 0x120) = watind;
  iVar2 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar2 + 0x4c) + 0x124,mapinffile);
  iVar2 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar2 + 0x4c) + 0x128,trigfile);
  iVar2 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar2 + 0x4c) + 300,sndvolfile);
  iVar2 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar2 + 0x4c) + 0x130,ambsndfile);
  iVar2 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar2 + 0x4c) + 0x134,inimachfile);
  iVar2 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar2 + 0x4c) + 0x138,inimachstate);
  iVar2 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar2 + 0x4c) + 0x13c,guifile);
  iVar2 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar2 + 0x4c) + 0x140,guistate);
  iVar2 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar2 + 0x4c) + 0x144,lightname);
  iVar2 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar2 + 0x4c) + 0x148,casttype);
  iVar2 = GetDMScriptRoot();
  *(bool *)(*(int *)(iVar2 + 0x4c) + 0x14c) = border;
  iVar2 = GetDMScriptRoot();
  FUN_00405454(*(int *)(iVar2 + 0x4c) + 0x150,poststate);
  puVar1 = puStack_8;
  *in_FS_OFFSET = uStack_10;
  puStack_8 = &LAB_006ac22f;
  puStack_c = (undefined1 *)0x6ac21a;
  FUN_00405424(&filen,3,puVar1);
  puStack_c = (undefined1 *)0x6ac227;
  FUN_00405424(&mapinffile,0xb);
  return;
}


// ====================================================================== //
// addr:      0068b2f4
// name:      SetMapUseUniqNullIndex
// signature: DWS-native: procedure SetMapUseUniqNullIndex(const val: Boolean)
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00710238, FUN_0082202c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetMapUseUniqNullIndex(const val: Boolean) */

void __stdcall SetMapUseUniqNullIndex(bool val)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710238(*(undefined4 *)(iVar1 + 0x4c));
  FUN_0082202c(uVar2,val);
  return;
}


// ====================================================================== //
// addr:      00689994
// name:      SetMapValue
// signature: DWS-native: procedure SetMapValue(const key: String; const value: String)
// body_size: 32
// callers (0): (none)
// callees (2): FUN_00863fd0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetMapValue(const key: String; const value: String) */

void __stdcall SetMapValue(char *key,char *value)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00863fd0(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x58),key,value);
  return;
}


// ====================================================================== //
// addr:      00689a9c
// name:      SetMapValueInd
// signature: DWS-native: procedure SetMapValueInd(index: Integer; const value: String)
// body_size: 32
// callers (0): (none)
// callees (2): FUN_0086422c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetMapValueInd(index: Integer; const value: String) */

void __stdcall SetMapValueInd(int index,char *value)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_0086422c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x58),index,value);
  return;
}


