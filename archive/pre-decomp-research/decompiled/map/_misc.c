// =============================================================== //
// Bucket: map/_misc
// Functions: 61
// =============================================================== //
//
// Table of contents:
//   GetMapAverageAngle                                           @ 006b0c6c  body=1085, c=0/12
//   GetMapAverageHeight                                          @ 006b0268  body=610, c=0/5
//   GetMapAverageHeightInRect                                    @ 006b10ac  body=423, c=0/6
//   GetMapBoolValue                                              @ 00689a5c  body=29, c=0/2
//   GetMapBoolValueInd                                           @ 00689b64  body=29, c=0/2
//   GetMapCollisionTag                                           @ 00689c24  body=306, c=0/4
//   GetMapCollisionTagInRadius                                   @ 00689d58  body=426, c=0/4
//   GetMapCoreVersion                                            @ 0060eb24  body=15, c=0/1
//   GetMapFloatValue                                             @ 00689a34  body=38, c=0/2
//   GetMapFloatValueInd                                          @ 00689b1c  body=38, c=0/2
//   GetMapGeneratorRandomKey                                     @ 006ac264  body=38, c=0/2
//   GetMapHeight                                                 @ 006a9248  body=32, c=0/1
//   GetMapInitMachineHandle                                      @ 0068b030  body=15, c=0/1
//   GetMapIntValue                                               @ 006899f4  body=29, c=0/2
//   GetMapIntValueInd                                            @ 00689adc  body=29, c=0/2
//   GetMapMaxHeight                                              @ 006b0738  body=620, c=0/5
//   GetMapMaxHeightInRect                                        @ 006b1434  body=467, c=0/6
//   GetMapMinHeight                                              @ 006b04cc  body=620, c=0/5
//   GetMapMinHeightInRect                                        @ 006b1254  body=467, c=0/6
//   GetMapMinMaxHeight                                           @ 006b09a4  body=712, c=0/5
//   GetMapMinMaxHeightInRect                                     @ 006b1614  body=623, c=0/6
//   GetMapMostFrequentTile                                       @ 006afef4  body=868, c=0/13
//   GetMapNeeded                                                 @ 006abdbc  body=498, c=0/3
//   GetMapNextUniqId                                             @ 0068b240  body=160, c=0/3
//   GetMapUniqueId                                               @ 0068a5a0  body=29, c=0/2
//   GetMapUseUniqNullIndex                                       @ 0068b2e0  body=20, c=0/2
//   GetMapValue                                                  @ 006899b4  body=32, c=0/2
//   GetMapValueInd                                               @ 00689abc  body=32, c=0/2
//   GetMapVersion                                                @ 0060eafc  body=29, c=0/2
//   GetMapWidth                                                  @ 006a9228  body=32, c=0/1
//   LoadMapNeeded                                                @ 006ab810  body=43, c=0/2
//   LoadMapSnapShotToMaterial                                    @ 0067b5b8  body=160, c=0/8
//   MapClearStateMachine                                         @ 00689bfc  body=20, c=0/2
//   MapClearStates                                               @ 00689c10  body=20, c=0/2
//   MapDrawCollision                                             @ 00689f04  body=465, c=0/5
//   MapDrawCustomMaskCollision                                   @ 0068a0d8  body=106, c=0/5
//   MapDrawCustomMaskCollisionInGameObject                       @ 0068a144  body=318, c=0/14
//   MapExecuteState                                              @ 00689ba4  body=74, c=0/4
//   MapGenerateUniqueId                                          @ 0068a58c  body=17, c=0/2
//   MapGeneratorSmoothTerrain                                    @ 006b3010  body=50, c=0/2
//   MapGeneratorSmoothTiles                                      @ 006b2844  body=49, c=0/4
//   MapInitMachineLoadFromFile                                   @ 0068b040  body=29, c=0/2
//   MapReplaceTiles                                              @ 0068b494  body=357, c=0/6
//   MapStateAdd                                                  @ 0068a2f8  body=55, c=0/4
//   MapStateAddCodeLine                                          @ 0068a330  body=97, c=0/5
//   MapUniqIdCounter                                             @ 0068b1b8  body=20, c=0/2
//   MapUniqNullIndex                                             @ 0068b1cc  body=20, c=0/2
//   MapUniqueGOListByIndex                                       @ 0068b1f8  body=70, c=0/3
//   MapUniqueGOListCount                                         @ 0068b1e0  body=23, c=0/2
//   MapWorldUpdateTerrainData                                    @ 006aa5cc  body=50, c=0/2
//   SetMapBoolValue                                              @ 00689a7c  body=32, c=0/2
//   SetMapBoolValueInd                                           @ 00689b84  body=32, c=0/2
//   SetMapFloatValue                                             @ 00689a14  body=32, c=0/2
//   SetMapFloatValueInd                                          @ 00689b44  body=32, c=0/2
//   SetMapGeneratorRandomKey                                     @ 006ac28c  body=40, c=0/2
//   SetMapIntValue                                               @ 006899d4  body=32, c=0/2
//   SetMapIntValueInd                                            @ 00689afc  body=32, c=0/2
//   SetMapNeeded                                                 @ 006abfb0  body=632, c=0/5
//   SetMapUseUniqNullIndex                                       @ 0068b2f4  body=28, c=0/3
//   SetMapValue                                                  @ 00689994  body=32, c=0/2
//   SetMapValueInd                                               @ 00689a9c  body=32, c=0/2
//
// =============================================================== //

// --- GetMapAverageAngle  @006b0c6c  body=1085  c=0/12 ---
//   callees: FUN_00439fbc, FUN_004a29d0, FUN_004a2a60, FUN_004a328c, FUN_004a6520, FUN_004a67b8, FUN_004a6b30, FUN_004a6bec, ... +4 more


/* WARNING: Type propagation algorithm not settling */
/* DWS-native: function GetMapAverageAngle(const x, y: Integer; const rad: Float): Float */

float __stdcall GetMapAverageAngle(int x,int y,float rad)

{
  longlong lVar1;
  float fVar2;
  float fVar3;
  DMScriptRoot *pDVar4;
  uint uVar5;
  int iVar6;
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
  DMScriptRoot *local_28;
  DMScriptRoot *local_24;
  int local_20;
  int local_1c;
  int local_18;
  float local_14;
  float local_10;
  float local_c;
  float local_8;
  
  local_8 = 0.0;
  pDVar4 = GetDMScriptRoot();
  if (pDVar4->submanager != (TGameSubManager *)0x0) {
    local_44 = (float)x;
    pDVar4 = GetDMScriptRoot();
    uVar5 = -*(int *)(pDVar4->submanager->path_pool_holder + 8);
    local_48 = (int)uVar5 >> 1;
    if (local_48 < 0) {
      local_48 = local_48 + (uint)((uVar5 & 1) != 0);
    }
    pDVar4 = GetDMScriptRoot();
    uVar5 = *(uint *)(pDVar4->submanager->path_pool_holder + 8);
    local_4c = (int)uVar5 >> 1;
    if (local_4c < 0) {
      local_4c = local_4c + (uint)((uVar5 & 1) != 0);
    }
    pDVar4 = (DMScriptRoot *)FUN_004a6b30();
    if ((char)pDVar4 != '\0') {
      local_44 = (float)y;
      pDVar4 = GetDMScriptRoot();
      uVar5 = -*(int *)(pDVar4->submanager->path_pool_holder + 0xc);
      local_48 = (int)uVar5 >> 1;
      if (local_48 < 0) {
        local_48 = local_48 + (uint)((uVar5 & 1) != 0);
      }
      pDVar4 = GetDMScriptRoot();
      uVar5 = *(uint *)(pDVar4->submanager->path_pool_holder + 0xc);
      local_4c = (int)uVar5 >> 1;
      if (local_4c < 0) {
        local_4c = local_4c + (uint)((uVar5 & 1) != 0);
      }
      pDVar4 = (DMScriptRoot *)FUN_004a6b30();
      if ((char)pDVar4 != '\0') {
        pDVar4 = GetDMScriptRoot();
        uVar5 = *(uint *)(pDVar4->submanager->path_pool_holder + 8);
        local_1c = (int)uVar5 >> 1;
        if (local_1c < 0) {
          local_1c = local_1c + (uint)((uVar5 & 1) != 0);
        }
        local_1c = x + local_1c;
        pDVar4 = GetDMScriptRoot();
        uVar5 = *(uint *)(pDVar4->submanager->path_pool_holder + 0xc);
        local_20 = (int)uVar5 >> 1;
        if (local_20 < 0) {
          local_20 = local_20 + (uint)((uVar5 & 1) != 0);
        }
        local_20 = local_20 - y;
        local_18 = 0;
        pDVar4 = GetDMScriptRoot();
        iVar6 = FUN_00739bf8(pDVar4->submanager->path_pool_holder);
        iVar7 = FUN_00439fbc();
        iVar10 = -iVar7;
        iVar8 = FUN_00439fbc();
        pDVar4 = (DMScriptRoot *)(iVar8 + iVar7);
        if (iVar10 <= iVar8) {
          local_24 = (DMScriptRoot *)&pDVar4->field_0x1;
          do {
            iVar7 = FUN_00439fbc();
            iVar9 = -iVar7;
            iVar8 = FUN_00439fbc();
            pDVar4 = (DMScriptRoot *)(iVar8 + iVar7);
            if (iVar9 <= iVar8) {
              local_28 = (DMScriptRoot *)&pDVar4->field_0x1;
              do {
                fVar2 = rad * rad;
                lVar1 = (longlong)iVar9 * (longlong)iVar9;
                local_44 = (float)(iVar10 * iVar10 + (int)lVar1);
                fVar3 = (float)(int)local_44;
                pDVar4 = (DMScriptRoot *)
                         CONCAT22((short)((ulonglong)lVar1 >> 0x10),
                                  (ushort)(fVar3 < fVar2) << 8 |
                                  (ushort)(NAN(fVar3) || NAN(fVar2)) << 10 |
                                  (ushort)(fVar3 == fVar2) << 0xe);
                if (fVar3 < fVar2 || (fVar3 == fVar2) != 0) {
                  local_48 = local_1c + iVar10;
                  local_4c = *(int *)(iVar6 + 0xd4) + -1;
                  fVar11 = in_ST5;
                  pDVar4 = (DMScriptRoot *)
                           FUN_004a6b30(local_4c,(int)((ulonglong)lVar1 >> 0x20),local_44,
                                        (float)local_4c,0x3f800000,SUB42((float)local_48,0));
                  if ((char)pDVar4 != '\0') {
                    local_48 = local_20 + iVar9;
                    local_4c = *(int *)(iVar6 + 0xd8) + -1;
                    fVar12 = fVar11;
                    pDVar4 = (DMScriptRoot *)FUN_004a6b30();
                    if ((char)pDVar4 != '\0') {
                      local_18 = local_18 + 1;
                      FUN_0082edcc(*(undefined4 *)(iVar6 + 200),local_1c + iVar10,local_20 + iVar9,0
                                  );
                      local_44 = (float)in_ST0;
                      fVar13 = fVar12;
                      FUN_0082edcc(*(undefined4 *)(iVar6 + 200),local_1c + iVar10 + 1,
                                   local_20 + iVar9);
                      _Vector_Init3Reversed(&local_34);
                      FUN_0082edcc(*(undefined4 *)(iVar6 + 200),local_1c + iVar10 + 1,
                                   local_20 + iVar9 + -1,0);
                      local_44 = (float)in_ST2;
                      fVar14 = fVar13;
                      FUN_0082edcc(*(undefined4 *)(iVar6 + 200),local_1c + iVar10 + 1,
                                   local_20 + iVar9);
                      _Vector_Init3Reversed(local_40);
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
                      FUN_0082edcc(*(undefined4 *)(iVar6 + 200),local_1c + iVar10,local_20 + iVar9,0
                                  );
                      local_44 = (float)fVar12;
                      in_ST0 = fVar11;
                      FUN_0082edcc(*(undefined4 *)(iVar6 + 200),local_1c + iVar10,
                                   local_20 + iVar9 + -1);
                      in_ST2 = in_ST0;
                      _Vector_Init3Reversed(&local_34);
                      FUN_0082edcc(*(undefined4 *)(iVar6 + 200),local_1c + iVar10 + 1,
                                   local_20 + iVar9 + -1,0);
                      local_44 = (float)fVar13;
                      FUN_0082edcc(*(undefined4 *)(iVar6 + 200),local_1c + iVar10,
                                   local_20 + iVar9 + -1);
                      _Vector_Init3Reversed(local_40);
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
                      pDVar4 = (DMScriptRoot *)FUN_004a6bec();
                      local_8 = (float)(fVar11 + (float10)local_8);
                    }
                  }
                }
                iVar9 = iVar9 + 1;
                local_28 = (DMScriptRoot *)((int)(local_28 + 0xffffffff) + 0x1ff);
              } while (local_28 != (DMScriptRoot *)0x0);
            }
            iVar10 = iVar10 + 1;
            local_24 = (DMScriptRoot *)((int)(local_24 + 0xffffffff) + 0x1ff);
          } while (local_24 != (DMScriptRoot *)0x0);
        }
      }
    }
  }
  return (float)pDVar4;
}


// --- GetMapAverageHeight  @006b0268  body=610  c=0/5 ---
//   callees: FUN_00439fbc, FUN_004a6b30, FUN_00739bf8, FUN_0082edcc, GetDMScriptRoot


/* DWS-native: function GetMapAverageHeight(const x, y: Integer; const rad: Float): Float */

float __stdcall GetMapAverageHeight(int x,int y,float rad)

{
  uint uVar1;
  longlong lVar2;
  float fVar3;
  float fVar4;
  char cVar5;
  DMScriptRoot *pDVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  float fVar12;
  int iVar13;
  int iVar14;
  int local_20;
  int local_1c;
  
  pDVar6 = GetDMScriptRoot();
  if (pDVar6->submanager != (TGameSubManager *)0x0) {
    GetDMScriptRoot();
    GetDMScriptRoot();
    cVar5 = FUN_004a6b30();
    if (cVar5 != '\0') {
      GetDMScriptRoot();
      GetDMScriptRoot();
      cVar5 = FUN_004a6b30();
      if (cVar5 != '\0') {
        pDVar6 = GetDMScriptRoot();
        uVar1 = *(uint *)(pDVar6->submanager->path_pool_holder + 8);
        iVar7 = (int)uVar1 >> 1;
        if (iVar7 < 0) {
          iVar7 = iVar7 + (uint)((uVar1 & 1) != 0);
        }
        pDVar6 = GetDMScriptRoot();
        uVar1 = *(uint *)(pDVar6->submanager->path_pool_holder + 0xc);
        iVar8 = (int)uVar1 >> 1;
        if (iVar8 < 0) {
          iVar8 = iVar8 + (uint)((uVar1 & 1) != 0);
        }
        pDVar6 = GetDMScriptRoot();
        iVar9 = FUN_00739bf8(pDVar6->submanager->path_pool_holder);
        iVar10 = FUN_00439fbc();
        iVar14 = -iVar10;
        iVar11 = FUN_00439fbc();
        if (iVar14 <= iVar11) {
          local_1c = iVar11 + iVar10 + 1;
          do {
            iVar10 = FUN_00439fbc();
            iVar13 = -iVar10;
            iVar11 = FUN_00439fbc();
            fVar12 = (float)(iVar11 + iVar10);
            if (iVar13 <= iVar11) {
              local_20 = (int)fVar12 + 1;
              do {
                fVar3 = rad * rad;
                lVar2 = (longlong)iVar13 * (longlong)iVar13;
                iVar10 = iVar14 * iVar14 + (int)lVar2;
                fVar4 = (float)iVar10;
                fVar12 = (float)CONCAT22((short)((ulonglong)lVar2 >> 0x10),
                                         (ushort)(fVar4 < fVar3) << 8 |
                                         (ushort)(NAN(fVar4) || NAN(fVar3)) << 10 |
                                         (ushort)(fVar4 == fVar3) << 0xe);
                if (((fVar4 < fVar3 || (fVar4 == fVar3) != 0) &&
                    (iVar11 = *(int *)(iVar9 + 0xd4) + -1,
                    fVar12 = (float)FUN_004a6b30(iVar11,(int)((ulonglong)lVar2 >> 0x20),iVar10,
                                                 (float)iVar11,0,
                                                 SUB42((float)(x + iVar7 + iVar14),0)),
                    SUB41(fVar12,0) != '\0')) &&
                   (fVar12 = (float)FUN_004a6b30(), SUB41(fVar12,0) != '\0')) {
                  fVar12 = (float)FUN_0082edcc(*(undefined4 *)(iVar9 + 200),x + iVar7 + iVar14,
                                               (iVar8 - y) + iVar13);
                }
                iVar13 = iVar13 + 1;
                local_20 = local_20 + -1;
              } while (local_20 != 0);
            }
            iVar14 = iVar14 + 1;
            local_1c = local_1c + -1;
          } while (local_1c != 0);
          return fVar12;
        }
        return (float)(iVar11 + iVar10);
      }
    }
  }
  return 0.0;
}


// --- GetMapAverageHeightInRect  @006b10ac  body=423  c=0/6 ---
//   callees: FUN_00439fbc, FUN_004a6aa0, FUN_004a6b30, FUN_00739bf8, FUN_0082edcc, GetDMScriptRoot


/* WARNING: Type propagation algorithm not settling */
/* DWS-native: function GetMapAverageHeightInRect(const minx, miny, maxx, maxy: Float): Float */

float __stdcall GetMapAverageHeightInRect(float minx,float miny,float maxx,float maxy)

{
  undefined *puVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  DMScriptRoot *local_18;
  
  pDVar2 = GetDMScriptRoot();
  if (pDVar2->submanager != (TGameSubManager *)0x0) {
    pDVar2 = GetDMScriptRoot();
    puVar1 = pDVar2->submanager->path_pool_holder;
    iVar3 = FUN_004a6aa0();
    iVar4 = FUN_00439fbc();
    pDVar2 = (DMScriptRoot *)(iVar4 - iVar3);
    if (iVar3 <= iVar4) {
      local_18 = (DMScriptRoot *)&pDVar2->field_0x1;
      do {
        iVar4 = FUN_004a6aa0();
        pDVar2 = (DMScriptRoot *)FUN_00439fbc();
        if (iVar4 <= (int)pDVar2) {
          iVar8 = (int)pDVar2 + (1 - iVar4);
          do {
            GetDMScriptRoot();
            GetDMScriptRoot();
            pDVar2 = (DMScriptRoot *)FUN_004a6b30();
            if ((char)pDVar2 != '\0') {
              GetDMScriptRoot();
              GetDMScriptRoot();
              pDVar2 = (DMScriptRoot *)FUN_004a6b30();
              if ((char)pDVar2 != '\0') {
                iVar5 = FUN_00739bf8(puVar1);
                iVar6 = (int)*(uint *)(puVar1 + 0xc) >> 1;
                if (iVar6 < 0) {
                  iVar6 = iVar6 + (uint)((*(uint *)(puVar1 + 0xc) & 1) != 0);
                }
                iVar7 = (int)*(uint *)(puVar1 + 8) >> 1;
                if (iVar7 < 0) {
                  iVar7 = iVar7 + (uint)((*(uint *)(puVar1 + 8) & 1) != 0);
                }
                pDVar2 = (DMScriptRoot *)
                         FUN_0082edcc(*(undefined4 *)(iVar5 + 200),iVar7 + iVar3,iVar6 - iVar4);
              }
            }
            iVar4 = iVar4 + 1;
            iVar8 = iVar8 + -1;
          } while (iVar8 != 0);
        }
        iVar3 = iVar3 + 1;
        local_18 = (DMScriptRoot *)((int)(local_18 + 0xffffffff) + 0x1ff);
      } while (local_18 != (DMScriptRoot *)0x0);
    }
  }
  return (float)pDVar2;
}


// --- GetMapBoolValue  @00689a5c  body=29  c=0/2 ---
//   callees: FUN_0086414c, GetDMScriptRoot


/* DWS-native: function GetMapBoolValue(const key: String): Boolean */

bool __stdcall GetMapBoolValue(char *key)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  uVar1 = FUN_0086414c(*(undefined4 *)(pDVar2->submanager->path_pool_holder + 0x58),key);
  return (bool)uVar1;
}


// --- GetMapBoolValueInd  @00689b64  body=29  c=0/2 ---
//   callees: FUN_008643a8, GetDMScriptRoot


/* DWS-native: function GetMapBoolValueInd(index: Integer): Boolean */

bool __stdcall GetMapBoolValueInd(int index)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  uVar1 = FUN_008643a8(*(undefined4 *)(pDVar2->submanager->path_pool_holder + 0x58),index);
  return (bool)uVar1;
}


// --- GetMapCollisionTag  @00689c24  body=306  c=0/4 ---
//   callees: FUN_0043a1f4, FUN_007d9374, GetDMScriptRoot, _Collection_GetItem


/* DWS-native: function GetMapCollisionTag(x, y : Float; buselayers: Boolean): Integer */

int __stdcall GetMapCollisionTag(float x,float y,bool buselayers)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  float local_18 [3];
  int local_c;
  int local_8;
  
  local_18[0] = x;
  local_18[1] = 0.0;
  local_18[2] = y;
  pDVar1 = GetDMScriptRoot();
  FUN_007d9374(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 4),local_18,&local_c);
  iVar5 = local_8;
  iVar4 = 0;
  if (-1 < local_8) {
    pDVar1 = GetDMScriptRoot();
    iVar3 = local_c;
    if ((iVar5 < *(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 8)) && (-1 < local_c)
       ) {
      pDVar1 = GetDMScriptRoot();
      if (iVar3 < *(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 4)) {
        pDVar1 = GetDMScriptRoot();
        iVar4 = *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(pDVar1->submanager->path_pool_holder +
                                                            4) + 0xc) + local_8 * 4) + local_c * 4)
                        + 0x1c);
        if (buselayers) {
          pDVar1 = GetDMScriptRoot();
          iVar5 = *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(pDVar1->submanager->path_pool_holder
                                                              + 4) + 0xc) + local_8 * 4) +
                                   local_c * 4) + 0xc);
          if (-1 < iVar5 + -1) {
            iVar3 = 0;
            do {
              pDVar1 = GetDMScriptRoot();
              puVar2 = _Collection_GetItem(*(TCollection_Internal **)
                                            (*(int *)(*(int *)(*(int *)(pDVar1->submanager->
                                                                        path_pool_holder + 4) + 0xc)
                                                     + local_8 * 4) + local_c * 4),iVar3);
              if (puVar2 != (undefined *)0x0) {
                pDVar1 = GetDMScriptRoot();
                puVar2 = _Collection_GetItem(*(TCollection_Internal **)
                                              (*(int *)(*(int *)(*(int *)(pDVar1->submanager->
                                                                          path_pool_holder + 4) +
                                                                0xc) + local_8 * 4) + local_c * 4),
                                             iVar3);
                iVar4 = FUN_0043a1f4(iVar4,*(undefined4 *)(puVar2 + 0x14));
              }
              iVar3 = iVar3 + 1;
              iVar5 = iVar5 + -1;
            } while (iVar5 != 0);
          }
        }
      }
    }
  }
  return iVar4;
}


// --- GetMapCollisionTagInRadius  @00689d58  body=426  c=0/4 ---
//   callees: FUN_0043a1f4, FUN_007d9374, GetDMScriptRoot, _Collection_GetItem


/* DWS-native: function GetMapCollisionTagInRadius(x, y : Float; rad : Integer; buselayers:
   Boolean): Integer */

int __stdcall GetMapCollisionTagInRadius(float x,float y,int rad,bool buselayers)

{
  int iVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  int iVar4;
  int iVar5;
  int iVar6;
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
  pDVar2 = GetDMScriptRoot();
  FUN_007d9374(*(undefined4 *)(pDVar2->submanager->path_pool_holder + 4),local_28,&local_10);
  local_8 = 0;
  iVar4 = -rad;
  if (iVar4 <= rad) {
    local_18 = rad * 2 + 1;
    do {
      iVar5 = -rad;
      if (iVar5 <= rad) {
        iVar6 = rad * 2 + 1;
        do {
          if (-1 < local_c + iVar4) {
            pDVar2 = GetDMScriptRoot();
            if ((local_c + iVar4 < *(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 8))
               && (-1 < local_10 + iVar5)) {
              pDVar2 = GetDMScriptRoot();
              if (local_10 + iVar5 <
                  *(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 4)) {
                pDVar2 = GetDMScriptRoot();
                local_8 = FUN_0043a1f4(local_8,*(undefined4 *)
                                                (*(int *)(*(int *)(*(int *)(*(int *)(pDVar2->
                                                  submanager->path_pool_holder + 4) + 0xc) +
                                                  (local_c + iVar4) * 4) + (local_10 + iVar5) * 4) +
                                                0x1c));
                if (buselayers) {
                  pDVar2 = GetDMScriptRoot();
                  iVar1 = *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(pDVar2->submanager->
                                                                       path_pool_holder + 4) + 0xc)
                                                    + (local_c + iVar4) * 4) +
                                           (local_10 + iVar5) * 4) + 0xc);
                  if (-1 < iVar1 + -1) {
                    local_14 = 0;
                    local_1c = iVar1;
                    do {
                      pDVar2 = GetDMScriptRoot();
                      puVar3 = _Collection_GetItem(*(TCollection_Internal **)
                                                    (*(int *)(*(int *)(*(int *)(pDVar2->submanager->
                                                                                path_pool_holder + 4
                                                                               ) + 0xc) +
                                                             (local_c + iVar4) * 4) +
                                                    (local_10 + iVar5) * 4),local_14);
                      if (puVar3 != (undefined *)0x0) {
                        pDVar2 = GetDMScriptRoot();
                        puVar3 = _Collection_GetItem(*(TCollection_Internal **)
                                                      (*(int *)(*(int *)(*(int *)(pDVar2->submanager
                                                                                  ->path_pool_holder
                                                                                 + 4) + 0xc) +
                                                               (local_c + iVar4) * 4) +
                                                      (local_10 + iVar5) * 4),local_14);
                        local_8 = FUN_0043a1f4(local_8,*(undefined4 *)(puVar3 + 0x14));
                      }
                      local_14 = local_14 + 1;
                      local_1c = local_1c + -1;
                    } while (local_1c != 0);
                  }
                }
              }
            }
          }
          iVar5 = iVar5 + 1;
          iVar6 = iVar6 + -1;
        } while (iVar6 != 0);
      }
      iVar4 = iVar4 + 1;
      local_18 = local_18 + -1;
    } while (local_18 != 0);
  }
  return local_8;
}


// --- GetMapCoreVersion  @0060eb24  body=15  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetMapCoreVersion: Integer */

int __stdcall GetMapCoreVersion(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  return *(int *)&pDVar1->submanager->field_0x84;
}


// --- GetMapFloatValue  @00689a34  body=38  c=0/2 ---
//   callees: FUN_00863fdc, GetDMScriptRoot


/* DWS-native: function GetMapFloatValue(const key: String): Float */

float __stdcall GetMapFloatValue(char *key)

{
  DMScriptRoot *pDVar1;
  float fVar2;
  
  pDVar1 = GetDMScriptRoot();
  fVar2 = (float)FUN_00863fdc(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x58),key);
  return fVar2;
}


// --- GetMapFloatValueInd  @00689b1c  body=38  c=0/2 ---
//   callees: FUN_00864238, GetDMScriptRoot


/* DWS-native: function GetMapFloatValueInd(index: Integer): Float */

float __stdcall GetMapFloatValueInd(int index)

{
  DMScriptRoot *pDVar1;
  float fVar2;
  
  pDVar1 = GetDMScriptRoot();
  fVar2 = (float)FUN_00864238(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x58),index);
  return fVar2;
}


// --- GetMapGeneratorRandomKey  @006ac264  body=38  c=0/2 ---
//   callees: GetDMScriptRoot, _System_UnpackInt64


/* DWS-native: procedure GetMapGeneratorRandomKey(var randkey0: Integer; var randkey1: Integer) */

void __stdcall GetMapGeneratorRandomKey(int *randkey0,int *randkey1)

{
  MapGenState *pMVar1;
  DMScriptRoot *pDVar2;
  int _unused_ecx;
  
  pDVar2 = GetDMScriptRoot();
  pMVar1 = pDVar2->submanager->mapgen_state;
  _System_UnpackInt64(randkey0,randkey1,_unused_ecx,pMVar1->seed_lo,pMVar1->seed_hi);
  return;
}


// --- GetMapHeight  @006a9248  body=32  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetMapHeight(): Integer */

int __stdcall GetMapHeight(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    return *(int *)(pDVar1->submanager->path_pool_holder + 0xc);
  }
  return 1;
}


// --- GetMapInitMachineHandle  @0068b030  body=15  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetMapInitMachineHandle : Integer */

int __stdcall GetMapInitMachineHandle(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  return *(int *)(pDVar1->submanager->path_pool_holder + 0x58);
}


// --- GetMapIntValue  @006899f4  body=29  c=0/2 ---
//   callees: GetDMScriptRoot, _StateMachine_GetVariableInt


/* DWS-native: function GetMapIntValue(const key: String): Integer */

int __stdcall GetMapIntValue(char *key)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = _StateMachine_GetVariableInt
                    (*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x58),key);
  return iVar2;
}


// --- GetMapIntValueInd  @00689adc  body=29  c=0/2 ---
//   callees: FUN_008642f8, GetDMScriptRoot


/* DWS-native: function GetMapIntValueInd(index: Integer): Integer */

int __stdcall GetMapIntValueInd(int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_008642f8(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x58),index);
  return iVar2;
}


// --- GetMapMaxHeight  @006b0738  body=620  c=0/5 ---
//   callees: FUN_00439fbc, FUN_004a6b30, FUN_00739bf8, FUN_0082edcc, GetDMScriptRoot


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
  DMScriptRoot *pDVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  int iVar12;
  int iVar13;
  float fVar14;
  undefined2 extraout_var;
  int iVar15;
  int iVar16;
  float10 in_ST0;
  float10 fVar17;
  float10 in_ST1;
  float10 in_ST2;
  float10 in_ST3;
  float10 in_ST4;
  float10 in_ST5;
  float10 fVar18;
  float10 fVar19;
  int local_18;
  int local_14;
  float local_8;
  
  pDVar8 = GetDMScriptRoot();
  if (pDVar8->submanager != (TGameSubManager *)0x0) {
    GetDMScriptRoot();
    GetDMScriptRoot();
    cVar7 = FUN_004a6b30();
    if (cVar7 != '\0') {
      GetDMScriptRoot();
      GetDMScriptRoot();
      cVar7 = FUN_004a6b30();
      if (cVar7 != '\0') {
        pDVar8 = GetDMScriptRoot();
        uVar1 = *(uint *)(pDVar8->submanager->path_pool_holder + 8);
        iVar9 = (int)uVar1 >> 1;
        if (iVar9 < 0) {
          iVar9 = iVar9 + (uint)((uVar1 & 1) != 0);
        }
        iVar9 = x + iVar9;
        pDVar8 = GetDMScriptRoot();
        uVar1 = *(uint *)(pDVar8->submanager->path_pool_holder + 0xc);
        iVar10 = (int)uVar1 >> 1;
        if (iVar10 < 0) {
          iVar10 = iVar10 + (uint)((uVar1 & 1) != 0);
        }
        local_8 = -3.4e+38;
        pDVar8 = GetDMScriptRoot();
        iVar11 = FUN_00739bf8(pDVar8->submanager->path_pool_holder);
        iVar12 = FUN_00439fbc();
        iVar16 = -iVar12;
        iVar13 = FUN_00439fbc();
        if (iVar16 <= iVar13) {
          local_14 = iVar13 + iVar12 + 1;
          do {
            iVar12 = FUN_00439fbc();
            iVar15 = -iVar12;
            iVar13 = FUN_00439fbc();
            fVar14 = (float)(iVar13 + iVar12);
            if (iVar15 <= iVar13) {
              local_18 = (int)fVar14 + 1;
              fVar17 = in_ST1;
              do {
                fVar5 = rad * rad;
                lVar4 = (longlong)iVar15 * (longlong)iVar15;
                iVar12 = iVar16 * iVar16 + (int)lVar4;
                fVar6 = (float)iVar12;
                fVar14 = (float)CONCAT22((short)((ulonglong)lVar4 >> 0x10),
                                         (ushort)(fVar6 < fVar5) << 8 |
                                         (ushort)(NAN(fVar6) || NAN(fVar5)) << 10 |
                                         (ushort)(fVar6 == fVar5) << 0xe);
                in_ST1 = fVar17;
                if (((fVar6 < fVar5 || (fVar6 == fVar5) != 0) &&
                    (iVar13 = *(int *)(iVar11 + 0xd4) + -1, fVar18 = in_ST5,
                    fVar14 = (float)FUN_004a6b30(iVar13,(int)((ulonglong)lVar4 >> 0x20),iVar12,
                                                 (float)iVar13,0,SUB42((float)(iVar9 + iVar16),0)),
                    in_ST1 = fVar17, SUB41(fVar14,0) != '\0')) &&
                   (fVar19 = fVar18, fVar14 = (float)FUN_004a6b30(), in_ST1 = fVar17,
                   SUB41(fVar14,0) != '\0')) {
                  in_ST1 = in_ST2;
                  in_ST2 = in_ST3;
                  in_ST3 = in_ST4;
                  in_ST4 = in_ST5;
                  in_ST5 = fVar18;
                  FUN_0082edcc(*(undefined4 *)(iVar11 + 200),iVar9 + iVar16,(iVar10 - y) + iVar15);
                  fVar18 = (float10)local_8;
                  bVar2 = in_ST0 < fVar18;
                  bVar3 = in_ST0 == fVar18;
                  fVar14 = (float)CONCAT22(extraout_var,
                                           (ushort)bVar2 << 8 |
                                           (ushort)(NAN(in_ST0) || NAN(fVar18)) << 10 |
                                           (ushort)bVar3 << 0xe);
                  in_ST0 = fVar17;
                  if (!bVar2 && bVar3 == 0) {
                    in_ST0 = in_ST1;
                    in_ST1 = in_ST2;
                    in_ST2 = in_ST3;
                    in_ST3 = in_ST4;
                    in_ST4 = in_ST5;
                    in_ST5 = fVar19;
                    fVar14 = (float)FUN_0082edcc(*(undefined4 *)(iVar11 + 200),iVar9 + iVar16,
                                                 (iVar10 - y) + iVar15);
                    local_8 = (float)fVar17;
                  }
                }
                iVar15 = iVar15 + 1;
                local_18 = local_18 + -1;
                fVar17 = in_ST1;
              } while (local_18 != 0);
            }
            iVar16 = iVar16 + 1;
            local_14 = local_14 + -1;
          } while (local_14 != 0);
          return fVar14;
        }
        return (float)(iVar13 + iVar12);
      }
    }
  }
  return 0.0;
}


// --- GetMapMaxHeightInRect  @006b1434  body=467  c=0/6 ---
//   callees: FUN_00439fbc, FUN_004a6aa0, FUN_004a6b30, FUN_00739bf8, FUN_0082edcc, GetDMScriptRoot


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* DWS-native: function GetMapMaxHeightInRect(const minx, miny, maxx, maxy: Float): Float */

float __stdcall GetMapMaxHeightInRect(float minx,float miny,float maxx,float maxy)

{
  undefined *puVar1;
  bool bVar2;
  DMScriptRoot *pDVar3;
  int iVar4;
  int iVar5;
  ushort extraout_var;
  float fVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  float10 in_ST0;
  float10 fVar10;
  float10 in_ST1;
  float10 in_ST2;
  float10 in_ST3;
  float10 in_ST4;
  float10 in_ST5;
  float10 in_ST6;
  float10 fVar11;
  int local_10;
  int local_c;
  float local_8;
  
  pDVar3 = GetDMScriptRoot();
  if (pDVar3->submanager == (TGameSubManager *)0x0) {
    fVar6 = 0.0;
  }
  else {
    local_8 = -3.4e+38;
    pDVar3 = GetDMScriptRoot();
    puVar1 = pDVar3->submanager->path_pool_holder;
    local_c = FUN_004a6aa0();
    iVar4 = FUN_00439fbc();
    iVar5 = iVar4 - local_c;
    if (local_c <= iVar4) {
      local_10 = iVar5 + 1;
      do {
        iVar4 = FUN_004a6aa0();
        iVar5 = FUN_00439fbc();
        if (iVar4 <= iVar5) {
          iVar9 = (iVar5 - iVar4) + 1;
          fVar10 = in_ST1;
          do {
            GetDMScriptRoot();
            GetDMScriptRoot();
            iVar5 = FUN_004a6b30();
            in_ST1 = fVar10;
            if ((char)iVar5 != '\0') {
              GetDMScriptRoot();
              GetDMScriptRoot();
              fVar11 = in_ST6;
              iVar5 = FUN_004a6b30();
              in_ST1 = fVar10;
              if ((char)iVar5 != '\0') {
                iVar5 = FUN_00739bf8(puVar1);
                iVar7 = (int)*(uint *)(puVar1 + 0xc) >> 1;
                if (iVar7 < 0) {
                  iVar7 = iVar7 + (uint)((*(uint *)(puVar1 + 0xc) & 1) != 0);
                }
                iVar8 = (int)*(uint *)(puVar1 + 8) >> 1;
                if (iVar8 < 0) {
                  iVar8 = iVar8 + (uint)((*(uint *)(puVar1 + 8) & 1) != 0);
                }
                in_ST1 = in_ST2;
                in_ST2 = in_ST3;
                in_ST3 = in_ST4;
                in_ST4 = in_ST5;
                in_ST5 = in_ST6;
                in_ST6 = fVar11;
                FUN_0082edcc(*(undefined4 *)(iVar5 + 200),iVar8 + local_c,iVar7 - iVar4);
                iVar5 = (uint)extraout_var << 0x10;
                bVar2 = (float10)local_8 < in_ST0;
                in_ST0 = fVar10;
                if (bVar2) {
                  fVar11 = in_ST6;
                  iVar5 = FUN_00739bf8(puVar1);
                  iVar7 = (int)*(uint *)(puVar1 + 0xc) >> 1;
                  if (iVar7 < 0) {
                    iVar7 = iVar7 + (uint)((*(uint *)(puVar1 + 0xc) & 1) != 0);
                  }
                  iVar8 = (int)*(uint *)(puVar1 + 8) >> 1;
                  if (iVar8 < 0) {
                    iVar8 = iVar8 + (uint)((*(uint *)(puVar1 + 8) & 1) != 0);
                  }
                  in_ST0 = in_ST1;
                  in_ST1 = in_ST2;
                  in_ST2 = in_ST3;
                  in_ST3 = in_ST4;
                  in_ST4 = in_ST5;
                  in_ST5 = in_ST6;
                  in_ST6 = fVar11;
                  iVar5 = FUN_0082edcc(*(undefined4 *)(iVar5 + 200),iVar8 + local_c,iVar7 - iVar4);
                  local_8 = (float)fVar10;
                }
              }
            }
            iVar4 = iVar4 + 1;
            iVar9 = iVar9 + -1;
            fVar10 = in_ST1;
          } while (iVar9 != 0);
        }
        local_c = local_c + 1;
        local_10 = local_10 + -1;
      } while (local_10 != 0);
    }
    fVar10 = (float10)local_8;
    fVar6 = (float)CONCAT22((short)((uint)iVar5 >> 0x10),
                            (ushort)(_DAT_006b1608 < fVar10) << 8 |
                            (ushort)(NAN(_DAT_006b1608) || NAN(fVar10)) << 10 |
                            (ushort)(_DAT_006b1608 == fVar10) << 0xe);
    if (_DAT_006b1608 >= fVar10) {
      fVar6 = 0.0;
    }
  }
  return fVar6;
}


// --- GetMapMinHeight  @006b04cc  body=620  c=0/5 ---
//   callees: FUN_00439fbc, FUN_004a6b30, FUN_00739bf8, FUN_0082edcc, GetDMScriptRoot


/* DWS-native: function GetMapMinHeight(const x, y: Integer; const rad: Float): Float */

float __stdcall GetMapMinHeight(int x,int y,float rad)

{
  uint uVar1;
  bool bVar2;
  longlong lVar3;
  float fVar4;
  float fVar5;
  char cVar6;
  DMScriptRoot *pDVar7;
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
  
  pDVar7 = GetDMScriptRoot();
  if (pDVar7->submanager != (TGameSubManager *)0x0) {
    GetDMScriptRoot();
    GetDMScriptRoot();
    cVar6 = FUN_004a6b30();
    if (cVar6 != '\0') {
      GetDMScriptRoot();
      GetDMScriptRoot();
      cVar6 = FUN_004a6b30();
      if (cVar6 != '\0') {
        pDVar7 = GetDMScriptRoot();
        uVar1 = *(uint *)(pDVar7->submanager->path_pool_holder + 8);
        iVar8 = (int)uVar1 >> 1;
        if (iVar8 < 0) {
          iVar8 = iVar8 + (uint)((uVar1 & 1) != 0);
        }
        iVar8 = x + iVar8;
        pDVar7 = GetDMScriptRoot();
        uVar1 = *(uint *)(pDVar7->submanager->path_pool_holder + 0xc);
        iVar9 = (int)uVar1 >> 1;
        if (iVar9 < 0) {
          iVar9 = iVar9 + (uint)((uVar1 & 1) != 0);
        }
        local_8 = 3.4e+38;
        pDVar7 = GetDMScriptRoot();
        iVar10 = FUN_00739bf8(pDVar7->submanager->path_pool_holder);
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
                fVar4 = rad * rad;
                lVar3 = (longlong)iVar14 * (longlong)iVar14;
                iVar11 = iVar15 * iVar15 + (int)lVar3;
                fVar5 = (float)iVar11;
                fVar13 = (float)CONCAT22((short)((ulonglong)lVar3 >> 0x10),
                                         (ushort)(fVar5 < fVar4) << 8 |
                                         (ushort)(NAN(fVar5) || NAN(fVar4)) << 10 |
                                         (ushort)(fVar5 == fVar4) << 0xe);
                in_ST1 = fVar16;
                if (((fVar5 < fVar4 || (fVar5 == fVar4) != 0) &&
                    (iVar12 = *(int *)(iVar10 + 0xd4) + -1, fVar17 = in_ST5,
                    fVar13 = (float)FUN_004a6b30(iVar12,(int)((ulonglong)lVar3 >> 0x20),iVar11,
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
                  fVar13 = (float)CONCAT22(extraout_var,
                                           (ushort)bVar2 << 8 |
                                           (ushort)(NAN(in_ST0) || NAN(fVar17)) << 10 |
                                           (ushort)(in_ST0 == fVar17) << 0xe);
                  in_ST0 = fVar16;
                  if (bVar2) {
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


// --- GetMapMinHeightInRect  @006b1254  body=467  c=0/6 ---
//   callees: FUN_00439fbc, FUN_004a6aa0, FUN_004a6b30, FUN_00739bf8, FUN_0082edcc, GetDMScriptRoot


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* DWS-native: function GetMapMinHeightInRect(const minx, miny, maxx, maxy: Float): Float */

float __stdcall GetMapMinHeightInRect(float minx,float miny,float maxx,float maxy)

{
  undefined *puVar1;
  bool bVar2;
  DMScriptRoot *pDVar3;
  int iVar4;
  int iVar5;
  ushort extraout_var;
  float fVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  float10 in_ST0;
  float10 fVar10;
  float10 in_ST1;
  float10 in_ST2;
  float10 in_ST3;
  float10 in_ST4;
  float10 in_ST5;
  float10 in_ST6;
  float10 fVar11;
  int local_10;
  int local_c;
  float local_8;
  
  pDVar3 = GetDMScriptRoot();
  if (pDVar3->submanager == (TGameSubManager *)0x0) {
    fVar6 = 0.0;
  }
  else {
    local_8 = 3.4e+38;
    pDVar3 = GetDMScriptRoot();
    puVar1 = pDVar3->submanager->path_pool_holder;
    local_c = FUN_004a6aa0();
    iVar4 = FUN_00439fbc();
    iVar5 = iVar4 - local_c;
    if (local_c <= iVar4) {
      local_10 = iVar5 + 1;
      do {
        iVar4 = FUN_004a6aa0();
        iVar5 = FUN_00439fbc();
        if (iVar4 <= iVar5) {
          iVar9 = (iVar5 - iVar4) + 1;
          fVar10 = in_ST1;
          do {
            GetDMScriptRoot();
            GetDMScriptRoot();
            iVar5 = FUN_004a6b30();
            in_ST1 = fVar10;
            if ((char)iVar5 != '\0') {
              GetDMScriptRoot();
              GetDMScriptRoot();
              fVar11 = in_ST6;
              iVar5 = FUN_004a6b30();
              in_ST1 = fVar10;
              if ((char)iVar5 != '\0') {
                iVar5 = FUN_00739bf8(puVar1);
                iVar7 = (int)*(uint *)(puVar1 + 0xc) >> 1;
                if (iVar7 < 0) {
                  iVar7 = iVar7 + (uint)((*(uint *)(puVar1 + 0xc) & 1) != 0);
                }
                iVar8 = (int)*(uint *)(puVar1 + 8) >> 1;
                if (iVar8 < 0) {
                  iVar8 = iVar8 + (uint)((*(uint *)(puVar1 + 8) & 1) != 0);
                }
                in_ST1 = in_ST2;
                in_ST2 = in_ST3;
                in_ST3 = in_ST4;
                in_ST4 = in_ST5;
                in_ST5 = in_ST6;
                in_ST6 = fVar11;
                FUN_0082edcc(*(undefined4 *)(iVar5 + 200),iVar8 + local_c,iVar7 - iVar4);
                bVar2 = in_ST0 < (float10)local_8;
                iVar5 = (uint)extraout_var << 0x10;
                in_ST0 = fVar10;
                if (bVar2) {
                  fVar11 = in_ST6;
                  iVar5 = FUN_00739bf8(puVar1);
                  iVar7 = (int)*(uint *)(puVar1 + 0xc) >> 1;
                  if (iVar7 < 0) {
                    iVar7 = iVar7 + (uint)((*(uint *)(puVar1 + 0xc) & 1) != 0);
                  }
                  iVar8 = (int)*(uint *)(puVar1 + 8) >> 1;
                  if (iVar8 < 0) {
                    iVar8 = iVar8 + (uint)((*(uint *)(puVar1 + 8) & 1) != 0);
                  }
                  in_ST0 = in_ST1;
                  in_ST1 = in_ST2;
                  in_ST2 = in_ST3;
                  in_ST3 = in_ST4;
                  in_ST4 = in_ST5;
                  in_ST5 = in_ST6;
                  in_ST6 = fVar11;
                  iVar5 = FUN_0082edcc(*(undefined4 *)(iVar5 + 200),iVar8 + local_c,iVar7 - iVar4);
                  local_8 = (float)fVar10;
                }
              }
            }
            iVar4 = iVar4 + 1;
            iVar9 = iVar9 + -1;
            fVar10 = in_ST1;
          } while (iVar9 != 0);
        }
        local_c = local_c + 1;
        local_10 = local_10 + -1;
      } while (local_10 != 0);
    }
    fVar10 = (float10)local_8;
    fVar6 = (float)CONCAT22((short)((uint)iVar5 >> 0x10),
                            (ushort)(_DAT_006b1428 < fVar10) << 8 |
                            (ushort)(NAN(_DAT_006b1428) || NAN(fVar10)) << 10 |
                            (ushort)(_DAT_006b1428 == fVar10) << 0xe);
    if (_DAT_006b1428 < fVar10 || (_DAT_006b1428 == fVar10) != 0) {
      fVar6 = 0.0;
    }
  }
  return fVar6;
}


// --- GetMapMinMaxHeight  @006b09a4  body=712  c=0/5 ---
//   callees: FUN_00439fbc, FUN_004a6b30, FUN_00739bf8, FUN_0082edcc, GetDMScriptRoot


/* DWS-native: procedure GetMapMinMaxHeight(const x, y: Integer; const rad: Float; var minh, maxh:
   Float) */

void __stdcall GetMapMinMaxHeight(int x,int y,float rad,float *minh,float maxh)

{
  uint uVar1;
  float10 fVar2;
  float10 fVar3;
  char cVar4;
  DMScriptRoot *pDVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  int iVar12;
  float10 in_ST0;
  float10 fVar13;
  float10 fVar14;
  float10 in_ST1;
  float10 in_ST2;
  float10 in_ST3;
  float10 in_ST4;
  float10 in_ST5;
  float10 fVar15;
  float10 fVar16;
  float10 fVar17;
  int local_14;
  int local_10;
  
  pDVar5 = GetDMScriptRoot();
  if (pDVar5->submanager == (TGameSubManager *)0x0) {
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
        pDVar5 = GetDMScriptRoot();
        uVar1 = *(uint *)(pDVar5->submanager->path_pool_holder + 8);
        iVar6 = (int)uVar1 >> 1;
        if (iVar6 < 0) {
          iVar6 = iVar6 + (uint)((uVar1 & 1) != 0);
        }
        iVar6 = x + iVar6;
        pDVar5 = GetDMScriptRoot();
        uVar1 = *(uint *)(pDVar5->submanager->path_pool_holder + 0xc);
        iVar7 = (int)uVar1 >> 1;
        if (iVar7 < 0) {
          iVar7 = iVar7 + (uint)((uVar1 & 1) != 0);
        }
        iVar7 = iVar7 - y;
        *(undefined4 *)maxh = 0xff7fc99e;
        *minh = 3.4e+38;
        pDVar5 = GetDMScriptRoot();
        iVar8 = FUN_00739bf8(pDVar5->submanager->path_pool_holder);
        iVar9 = FUN_00439fbc();
        iVar12 = -iVar9;
        iVar10 = FUN_00439fbc();
        if (iVar10 < iVar12) {
          return;
        }
        local_10 = iVar10 + iVar9 + 1;
        do {
          iVar9 = FUN_00439fbc();
          iVar11 = -iVar9;
          iVar10 = FUN_00439fbc();
          if (iVar11 <= iVar10) {
            local_14 = iVar10 + iVar9 + 1;
            fVar14 = in_ST2;
            do {
              iVar9 = iVar12 * iVar12 + (int)((longlong)iVar11 * (longlong)iVar11);
              in_ST2 = fVar14;
              if ((((float)iVar9 <= rad * rad) &&
                  (iVar10 = *(int *)(iVar8 + 0xd4) + -1, fVar15 = in_ST5,
                  cVar4 = FUN_004a6b30(iVar10,(int)((ulonglong)((longlong)iVar11 * (longlong)iVar11)
                                                   >> 0x20),iVar9,(float)iVar10,0,
                                       SUB42((float)(iVar6 + iVar12),0)), in_ST2 = fVar14,
                  cVar4 != '\0')) &&
                 (fVar16 = fVar15, cVar4 = FUN_004a6b30(), in_ST2 = fVar14, cVar4 != '\0')) {
                FUN_0082edcc(*(undefined4 *)(iVar8 + 200),iVar6 + iVar12,iVar7 + iVar11);
                fVar13 = in_ST1;
                fVar2 = in_ST3;
                in_ST2 = in_ST4;
                fVar3 = in_ST5;
                if ((float10)*(float *)maxh < in_ST0) {
                  fVar13 = fVar14;
                  fVar14 = in_ST3;
                  in_ST2 = in_ST5;
                  fVar17 = fVar16;
                  FUN_0082edcc(*(undefined4 *)(iVar8 + 200),iVar6 + iVar12,iVar7 + iVar11);
                  *(float *)maxh = (float)in_ST1;
                  fVar2 = in_ST4;
                  fVar3 = fVar15;
                  fVar15 = fVar16;
                  fVar16 = fVar17;
                }
                in_ST5 = fVar16;
                in_ST4 = fVar15;
                in_ST3 = fVar3;
                in_ST1 = fVar2;
                fVar15 = in_ST5;
                FUN_0082edcc(*(undefined4 *)(iVar8 + 200),iVar6 + iVar12,iVar7 + iVar11);
                in_ST0 = fVar14;
                if (fVar13 < (float10)*minh) {
                  in_ST0 = in_ST1;
                  in_ST1 = in_ST2;
                  in_ST2 = in_ST3;
                  in_ST3 = in_ST4;
                  in_ST4 = in_ST5;
                  in_ST5 = fVar15;
                  FUN_0082edcc(*(undefined4 *)(iVar8 + 200),iVar6 + iVar12,iVar7 + iVar11);
                  *minh = (float)fVar14;
                }
              }
              iVar11 = iVar11 + 1;
              local_14 = local_14 + -1;
              fVar14 = in_ST2;
            } while (local_14 != 0);
          }
          iVar12 = iVar12 + 1;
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


// --- GetMapMinMaxHeightInRect  @006b1614  body=623  c=0/6 ---
//   callees: FUN_00439fbc, FUN_004a6aa0, FUN_004a6b30, FUN_00739bf8, FUN_0082edcc, GetDMScriptRoot


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* DWS-native: procedure GetMapMinMaxHeightInRect(const minx, miny, maxx, maxy: Float; var minh,
   maxh: Float) */

void __stdcall
GetMapMinMaxHeightInRect(float minx,float miny,float maxx,float maxy,float *minh,float maxh)

{
  undefined *puVar1;
  float10 fVar2;
  float10 fVar3;
  char cVar4;
  DMScriptRoot *pDVar5;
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
  float10 in_ST6;
  float10 fVar14;
  float10 fVar15;
  int local_18;
  int local_14;
  int local_c;
  int local_8;
  
  pDVar5 = GetDMScriptRoot();
  if (pDVar5->submanager == (TGameSubManager *)0x0) {
    *minh = 0.0;
    *(undefined4 *)maxh = 0;
  }
  else {
    *(undefined4 *)maxh = 0xff7fc99e;
    *minh = 3.4e+38;
    pDVar5 = GetDMScriptRoot();
    iVar6 = FUN_00739bf8(pDVar5->submanager->path_pool_holder);
    pDVar5 = GetDMScriptRoot();
    puVar1 = pDVar5->submanager->path_pool_holder;
    iVar7 = FUN_004a6aa0();
    iVar8 = FUN_00439fbc();
    if (iVar7 <= iVar8) {
      local_14 = (iVar8 - iVar7) + 1;
      do {
        iVar8 = FUN_004a6aa0();
        iVar9 = FUN_00439fbc();
        if (iVar8 <= iVar9) {
          local_18 = (iVar9 - iVar8) + 1;
          fVar13 = in_ST2;
          do {
            GetDMScriptRoot();
            GetDMScriptRoot();
            cVar4 = FUN_004a6b30();
            in_ST2 = fVar13;
            if (cVar4 != '\0') {
              GetDMScriptRoot();
              GetDMScriptRoot();
              fVar14 = in_ST6;
              cVar4 = FUN_004a6b30();
              in_ST2 = fVar13;
              if (cVar4 != '\0') {
                iVar9 = FUN_00739bf8(puVar1);
                iVar10 = (int)*(uint *)(puVar1 + 0xc) >> 1;
                if (iVar10 < 0) {
                  iVar10 = iVar10 + (uint)((*(uint *)(puVar1 + 0xc) & 1) != 0);
                }
                iVar11 = (int)*(uint *)(puVar1 + 8) >> 1;
                if (iVar11 < 0) {
                  iVar11 = iVar11 + (uint)((*(uint *)(puVar1 + 8) & 1) != 0);
                }
                FUN_0082edcc(*(undefined4 *)(iVar9 + 200),iVar11 + iVar7,iVar10 - iVar8);
                fVar12 = in_ST1;
                fVar2 = in_ST3;
                in_ST2 = in_ST4;
                fVar3 = in_ST5;
                if ((float10)*(float *)maxh < in_ST0) {
                  iVar9 = (int)*(uint *)(puVar1 + 0xc) >> 1;
                  if (iVar9 < 0) {
                    iVar9 = iVar9 + (uint)((*(uint *)(puVar1 + 0xc) & 1) != 0);
                  }
                  iVar10 = (int)*(uint *)(puVar1 + 8) >> 1;
                  if (iVar10 < 0) {
                    iVar10 = iVar10 + (uint)((*(uint *)(puVar1 + 8) & 1) != 0);
                  }
                  fVar12 = fVar13;
                  fVar13 = in_ST3;
                  in_ST2 = in_ST5;
                  fVar15 = fVar14;
                  FUN_0082edcc(*(undefined4 *)(iVar6 + 200),iVar10 + iVar7,iVar9 - iVar8);
                  *(float *)maxh = (float)in_ST1;
                  fVar2 = in_ST4;
                  fVar3 = in_ST6;
                  in_ST6 = fVar14;
                  fVar14 = fVar15;
                }
                in_ST5 = fVar14;
                in_ST4 = in_ST6;
                in_ST3 = fVar3;
                in_ST1 = fVar2;
                in_ST6 = in_ST5;
                iVar9 = FUN_00739bf8(puVar1);
                iVar10 = (int)*(uint *)(puVar1 + 0xc) >> 1;
                if (iVar10 < 0) {
                  iVar10 = iVar10 + (uint)((*(uint *)(puVar1 + 0xc) & 1) != 0);
                }
                iVar11 = (int)*(uint *)(puVar1 + 8) >> 1;
                if (iVar11 < 0) {
                  iVar11 = iVar11 + (uint)((*(uint *)(puVar1 + 8) & 1) != 0);
                }
                FUN_0082edcc(*(undefined4 *)(iVar9 + 200),iVar11 + iVar7,iVar10 - iVar8);
                in_ST0 = fVar13;
                if (fVar12 < (float10)*minh) {
                  fVar14 = in_ST6;
                  iVar9 = FUN_00739bf8(puVar1);
                  in_ST0 = in_ST1;
                  in_ST1 = in_ST2;
                  in_ST2 = in_ST3;
                  in_ST3 = in_ST4;
                  in_ST4 = in_ST5;
                  in_ST5 = in_ST6;
                  in_ST6 = fVar14;
                  FUN_0082edcc(*(undefined4 *)(iVar9 + 200),local_8 + iVar7,local_c + iVar8);
                  *minh = (float)fVar13;
                }
              }
            }
            iVar8 = iVar8 + 1;
            local_18 = local_18 + -1;
            fVar13 = in_ST2;
          } while (local_18 != 0);
        }
        iVar7 = iVar7 + 1;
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


// --- GetMapMostFrequentTile  @006afef4  body=868  c=0/13 ---
//   callees: FUN_00406b74, FUN_00406d50, FUN_00406e7c, FUN_00439fbc, FUN_004a6b30, FUN_00576e34, FUN_00739bf8, FUN_0082e2f4, ... +5 more


/* DWS-native: function GetMapMostFrequentTile(const x, y: Integer; const rad: Float): String */

char * __stdcall GetMapMostFrequentTile(int x,int y,float rad)

{
  int *piVar1;
  undefined1 *puVar2;
  char cVar3;
  undefined2 uVar4;
  DMScriptRoot *pDVar5;
  uint uVar6;
  int iVar7;
  int iVar8;
  undefined4 uVar9;
  char *pcVar10;
  int iVar11;
  int iVar12;
  int iVar13;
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
  pDVar5 = GetDMScriptRoot();
  if (pDVar5->submanager == (TGameSubManager *)0x0) {
    _System_LStrClr((char **)x);
  }
  else {
    local_20 = (float)y;
    pDVar5 = GetDMScriptRoot();
    uVar6 = -*(int *)(pDVar5->submanager->path_pool_holder + 8);
    local_24 = (int)uVar6 >> 1;
    if (local_24 < 0) {
      local_24 = local_24 + (uint)((uVar6 & 1) != 0);
    }
    pDVar5 = GetDMScriptRoot();
    uVar6 = *(uint *)(pDVar5->submanager->path_pool_holder + 8);
    local_28 = (int)uVar6 >> 1;
    if (local_28 < 0) {
      local_28 = local_28 + (uint)((uVar6 & 1) != 0);
    }
    cVar3 = FUN_004a6b30();
    if (cVar3 != '\0') {
      local_20 = rad;
      pDVar5 = GetDMScriptRoot();
      uVar6 = -*(int *)(pDVar5->submanager->path_pool_holder + 0xc);
      local_24 = (int)uVar6 >> 1;
      if (local_24 < 0) {
        local_24 = local_24 + (uint)((uVar6 & 1) != 0);
      }
      pDVar5 = GetDMScriptRoot();
      uVar6 = *(uint *)(pDVar5->submanager->path_pool_holder + 0xc);
      local_28 = (int)uVar6 >> 1;
      if (local_28 < 0) {
        local_28 = local_28 + (uint)((uVar6 & 1) != 0);
      }
      cVar3 = FUN_004a6b30();
      if (cVar3 != '\0') {
        pDVar5 = GetDMScriptRoot();
        FUN_00576e34(*(undefined4 *)(pDVar5->submanager->path_pool_holder + 0x18));
        uVar4 = FUN_0082e3dc();
        FUN_00406d50(&local_14,&DAT_006afed0,1,uVar4);
        pDVar5 = GetDMScriptRoot();
        FUN_00576e34(*(undefined4 *)(pDVar5->submanager->path_pool_holder + 0x18));
        iVar7 = FUN_0082e3dc();
        if (-1 < iVar7 + -1) {
          iVar11 = 0;
          local_18 = iVar7;
          do {
            *(undefined4 *)(local_14 + iVar11 * 4) = 0;
            iVar11 = iVar11 + 1;
            local_18 = local_18 + -1;
          } while (local_18 != 0);
        }
        pDVar5 = GetDMScriptRoot();
        uVar6 = *(uint *)(pDVar5->submanager->path_pool_holder + 8);
        local_c = (int)uVar6 >> 1;
        if (local_c < 0) {
          local_c = local_c + (uint)((uVar6 & 1) != 0);
        }
        local_c = y + local_c;
        pDVar5 = GetDMScriptRoot();
        uVar6 = *(uint *)(pDVar5->submanager->path_pool_holder + 0xc);
        local_10 = (int)uVar6 >> 1;
        if (local_10 < 0) {
          local_10 = local_10 + (uint)((uVar6 & 1) != 0);
        }
        local_10 = local_10 - (int)rad;
        pDVar5 = GetDMScriptRoot();
        iVar7 = FUN_00739bf8(pDVar5->submanager->path_pool_holder);
        iVar11 = FUN_00439fbc();
        iVar12 = -iVar11;
        iVar8 = FUN_00439fbc();
        if (iVar12 <= iVar8) {
          local_18 = iVar8 + iVar11 + 1;
          do {
            iVar11 = FUN_00439fbc();
            iVar13 = -iVar11;
            iVar8 = FUN_00439fbc();
            if (iVar13 <= iVar8) {
              local_1c = iVar8 + iVar11 + 1;
              do {
                local_20 = (float)(iVar12 * iVar12 + (int)((longlong)iVar13 * (longlong)iVar13));
                if ((float)(int)local_20 <= in_stack_00000010 * in_stack_00000010) {
                  local_24 = local_c + iVar12;
                  local_28 = *(int *)(iVar7 + 0xd4) + -1;
                  cVar3 = FUN_004a6b30(local_28,(int)((ulonglong)
                                                      ((longlong)iVar13 * (longlong)iVar13) >> 0x20)
                                       ,local_20,(float)local_28,0,SUB42((float)local_24,0));
                  if (cVar3 != '\0') {
                    local_24 = local_10 + iVar13;
                    local_28 = *(int *)(iVar7 + 0xd8) + -1;
                    cVar3 = FUN_004a6b30();
                    if (cVar3 != '\0') {
                      FUN_0082ec5c(*(undefined4 *)(iVar7 + 200),local_c + iVar12,local_10 + iVar13,
                                   (short)local_40);
                      local_8 = (uint)local_40[0];
                      iVar11 = FUN_00406b74(local_14);
                      if ((int)local_8 < iVar11) {
                        piVar1 = (int *)(local_14 + local_8 * 4);
                        *piVar1 = *piVar1 + 1;
                      }
                    }
                  }
                }
                iVar13 = iVar13 + 1;
                local_1c = local_1c + -1;
              } while (local_1c != 0);
            }
            iVar12 = iVar12 + 1;
            local_18 = local_18 + -1;
          } while (local_18 != 0);
        }
        iVar7 = 0;
        local_8 = 0xffffffff;
        pDVar5 = GetDMScriptRoot();
        FUN_00576e34(*(undefined4 *)(pDVar5->submanager->path_pool_holder + 0x18));
        iVar11 = FUN_0082e3dc();
        if (-1 < iVar11 + -1) {
          uVar6 = 0;
          local_18 = iVar11;
          do {
            iVar11 = *(int *)(local_14 + uVar6 * 4);
            if (iVar7 < iVar11) {
              iVar7 = iVar11;
              local_8 = uVar6;
            }
            uVar6 = uVar6 + 1;
            local_18 = local_18 + -1;
          } while (local_18 != 0);
        }
        pDVar5 = GetDMScriptRoot();
        uVar9 = FUN_00576e34(*(undefined4 *)(pDVar5->submanager->path_pool_holder + 0x18));
        iVar7 = FUN_0082e2f4(uVar9,local_8);
        _System_LStrAsg((char **)x,*(char **)(iVar7 + 0x18));
        FUN_00406e7c(&local_14,&DAT_006afed0);
        goto LAB_006b023c;
      }
    }
    _System_LStrClr((char **)x);
  }
LAB_006b023c:
  puVar2 = puStack_50;
  *in_FS_OFFSET = uStack_58;
  puStack_50 = &LAB_006b025f;
  puStack_54 = (undefined1 *)0x6b0257;
  pcVar10 = (char *)FUN_00406e7c(&local_14,&DAT_006afed0,puVar2);
  return pcVar10;
}


// --- GetMapNeeded  @006abdbc  body=498  c=0/3 ---
//   callees: GetDMScriptRoot, _System_LStrAsg, _System_UnpackInt64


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
  DMScriptRoot *pDVar1;
  int _unused_ecx;
  undefined3 in_stack_00000061;
  
  pDVar1 = GetDMScriptRoot();
  *_needed = pDVar1->submanager->generate_needed_flag;
  pDVar1 = GetDMScriptRoot();
  _System_LStrAsg(filen,*(char **)&pDVar1->submanager->field_0xf4);
  pDVar1 = GetDMScriptRoot();
  _System_LStrAsg((char **)zonen,*(char **)&pDVar1->submanager->field_0xf8);
  pDVar1 = GetDMScriptRoot();
  _System_LStrAsg((char **)presetn,*(char **)&pDVar1->submanager->field_0xfc);
  pDVar1 = GetDMScriptRoot();
  *w = pDVar1->submanager->maprequest_width;
  pDVar1 = GetDMScriptRoot();
  *(int *)h = pDVar1->submanager->maprequest_height;
  pDVar1 = GetDMScriptRoot();
  *(undefined4 *)c = *(undefined4 *)&pDVar1->submanager->field_0x108;
  pDVar1 = GetDMScriptRoot();
  _System_UnpackInt64((int *)k0,(int *)k1,_unused_ecx,pDVar1->submanager->maprequest_seed_lo,
                      pDVar1->submanager->maprequest_seed_hi);
  pDVar1 = GetDMScriptRoot();
  *(undefined4 *)setind = *(undefined4 *)&pDVar1->submanager->field_0x118;
  pDVar1 = GetDMScriptRoot();
  *(undefined4 *)seasind = *(undefined4 *)&pDVar1->submanager->field_0x11c;
  pDVar1 = GetDMScriptRoot();
  *(undefined4 *)watind = *(undefined4 *)&pDVar1->submanager->field_0x120;
  pDVar1 = GetDMScriptRoot();
  _System_LStrAsg(mapinffile,*(char **)&pDVar1->submanager->field_0x124);
  pDVar1 = GetDMScriptRoot();
  _System_LStrAsg((char **)trigfile,*(char **)&pDVar1->submanager->field_0x128);
  pDVar1 = GetDMScriptRoot();
  _System_LStrAsg((char **)sndvolfile,*(char **)&pDVar1->submanager->field_0x12c);
  pDVar1 = GetDMScriptRoot();
  _System_LStrAsg((char **)ambsndfile,*(char **)&pDVar1->submanager->field_0x130);
  pDVar1 = GetDMScriptRoot();
  _System_LStrAsg((char **)inimachfile,*(char **)&pDVar1->submanager->field_0x134);
  pDVar1 = GetDMScriptRoot();
  _System_LStrAsg((char **)inimachstate,*(char **)&pDVar1->submanager->field_0x138);
  pDVar1 = GetDMScriptRoot();
  _System_LStrAsg((char **)guifile,*(char **)&pDVar1->submanager->field_0x13c);
  pDVar1 = GetDMScriptRoot();
  _System_LStrAsg((char **)guistate,*(char **)&pDVar1->submanager->field_0x140);
  pDVar1 = GetDMScriptRoot();
  _System_LStrAsg((char **)lightname,*(char **)&pDVar1->submanager->field_0x144);
  pDVar1 = GetDMScriptRoot();
  _System_LStrAsg((char **)casttype,*(char **)&pDVar1->submanager->field_0x148);
  pDVar1 = GetDMScriptRoot();
  *border = (bool)pDVar1->submanager->field_0x14c;
  pDVar1 = GetDMScriptRoot();
  _System_LStrAsg((char **)poststate,*(char **)&pDVar1->submanager->field_0x150);
  return;
}


// --- GetMapNextUniqId  @0068b240  body=160  c=0/3 ---
//   callees: GetDMScriptRoot, GetSoundManager, _Collection_GetItem


/* DWS-native: function GetMapNextUniqId: Integer */

int __stdcall GetMapNextUniqId(void)

{
  int iVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  
  pDVar2 = GetDMScriptRoot();
  puVar3 = GetSoundManager((undefined *)pDVar2->submanager);
  if (0 < *(int *)(puVar3 + 0x198)) {
    pDVar2 = GetDMScriptRoot();
    puVar3 = GetSoundManager((undefined *)pDVar2->submanager);
    iVar1 = *(int *)(puVar3 + 0x198);
    pDVar2 = GetDMScriptRoot();
    puVar3 = GetSoundManager((undefined *)pDVar2->submanager);
    if (iVar1 < *(int *)(*(int *)(puVar3 + 400) + 0xc)) {
      pDVar2 = GetDMScriptRoot();
      puVar3 = GetSoundManager((undefined *)pDVar2->submanager);
      iVar1 = *(int *)(puVar3 + 0x198);
      pDVar2 = GetDMScriptRoot();
      puVar3 = GetSoundManager((undefined *)pDVar2->submanager);
      puVar3 = _Collection_GetItem(*(TCollection_Internal **)(puVar3 + 400),iVar1);
      if (puVar3 == (undefined *)0x0) {
        pDVar2 = GetDMScriptRoot();
        puVar3 = GetSoundManager((undefined *)pDVar2->submanager);
        return *(int *)(puVar3 + 0x198);
      }
    }
  }
  pDVar2 = GetDMScriptRoot();
  puVar3 = GetSoundManager((undefined *)pDVar2->submanager);
  return *(int *)(*(int *)(puVar3 + 400) + 0xc);
}


// --- GetMapUniqueId  @0068a5a0  body=29  c=0/2 ---
//   callees: FUN_00405664, GetDMScriptRoot


/* DWS-native: function GetMapUniqueId : String */

char * __stdcall GetMapUniqueId(void)

{
  DMScriptRoot *pDVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00405664(in_stack_00000004,pDVar1->submanager->path_pool_holder + 100);
  return pcVar2;
}


// --- GetMapUseUniqNullIndex  @0068b2e0  body=20  c=0/2 ---
//   callees: GetDMScriptRoot, GetSoundManager


/* DWS-native: function GetMapUseUniqNullIndex: Boolean */

bool __stdcall GetMapUseUniqNullIndex(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetSoundManager((undefined *)pDVar1->submanager);
  return (bool)puVar2[0x19c];
}


// --- GetMapValue  @006899b4  body=32  c=0/2 ---
//   callees: FUN_00863fb4, GetDMScriptRoot


/* DWS-native: function GetMapValue(const key: String): String */

char * __stdcall GetMapValue(char *key)

{
  DMScriptRoot *pDVar1;
  char *pcVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00863fb4(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x58),
                                in_stack_00000008,key);
  return pcVar2;
}


// --- GetMapValueInd  @00689abc  body=32  c=0/2 ---
//   callees: FUN_00864210, GetDMScriptRoot


/* DWS-native: function GetMapValueInd(index: Integer): String */

char * __stdcall GetMapValueInd(int index)

{
  DMScriptRoot *pDVar1;
  char *pcVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00864210(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x58),
                                in_stack_00000008,index);
  return pcVar2;
}


// --- GetMapVersion  @0060eafc  body=29  c=0/2 ---
//   callees: GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function GetMapVersion: String */

char * __stdcall GetMapVersion(void)

{
  DMScriptRoot *pDVar1;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  _System_LStrAsg(in_stack_00000004,*(char **)&pDVar1->submanager->field_0x80);
  return (char *)in_stack_00000004;
}


// --- GetMapWidth  @006a9228  body=32  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetMapWidth(): Integer */

int __stdcall GetMapWidth(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    return *(int *)(pDVar1->submanager->path_pool_holder + 8);
  }
  return 1;
}


// --- LoadMapNeeded  @006ab810  body=43  c=0/2 ---
//   callees: GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure LoadMapNeeded(const filename: String) */

void __stdcall LoadMapNeeded(char *filename)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  _System_LStrAsg(&pDVar1->submanager->load_filename,filename);
  pDVar1 = GetDMScriptRoot();
  pDVar1->submanager->load_needed_flag = 1;
  return;
}


// --- LoadMapSnapShotToMaterial  @0067b5b8  body=160  c=0/8 ---
//   callees: FUN_00437030, FUN_004c32fc, FUN_004c3618, FUN_007144c0, FUN_00770a50, GetDMScriptRoot, GetGUIRoot, _TObject_Free


/* DWS-native: function LoadMapSnapShotToMaterial(const smapfile: String; const smaterial: String):
   Boolean */

bool __stdcall LoadMapSnapShotToMaterial(char *smapfile,char *smaterial)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  undefined *puVar3;
  undefined2 extraout_var;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  undefined *local_10;
  undefined *local_c;
  
  puStack_18 = &stack0xfffffffc;
  local_10 = (undefined *)0x0;
  local_c = (undefined *)0x0;
  puStack_1c = &LAB_0067b658;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  cVar1 = FUN_004c3618(smapfile);
  if (cVar1 != '\0') {
    local_10 = (undefined *)FUN_004c32fc(smapfile,CONCAT22(extraout_var,0x40),0);
    local_c = (undefined *)FUN_00437030(&PTR_FUN_004308c8,1);
    pDVar2 = GetDMScriptRoot();
    cVar1 = FUN_007144c0(pDVar2->submanager,local_10,local_c);
    if (cVar1 != '\0') {
      pDVar2 = GetDMScriptRoot();
      puVar3 = GetGUIRoot((undefined *)pDVar2->submanager);
      FUN_00770a50(puVar3,smaterial,local_c);
    }
  }
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_0067b65f;
  puStack_1c = (undefined1 *)0x67b64f;
  _TObject_Free(local_10);
  puStack_1c = (undefined1 *)0x67b657;
  _TObject_Free(local_c);
  return SUB41(local_c,0);
}


// --- MapClearStateMachine  @00689bfc  body=20  c=0/2 ---
//   callees: FUN_008628bc, GetDMScriptRoot


/* DWS-native: procedure MapClearStateMachine */

void __stdcall MapClearStateMachine(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_008628bc(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x58));
  return;
}


// --- MapClearStates  @00689c10  body=20  c=0/2 ---
//   callees: FUN_008628f4, GetDMScriptRoot


/* DWS-native: procedure MapClearStates */

void __stdcall MapClearStates(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_008628f4(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x58));
  return;
}


// --- MapDrawCollision  @00689f04  body=465  c=0/5 ---
//   callees: FUN_00403460, FUN_007d77bc, FUN_007d9374, FUN_007d95b4, GetDMScriptRoot


/* DWS-native: procedure MapDrawCollision(x, y : Float; tag : Integer; radius : Float; round :
   Boolean) */

void __stdcall MapDrawCollision(float x,float y,int tag,float radius,bool round)

{
  DMScriptRoot *pDVar1;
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
  pDVar1 = GetDMScriptRoot();
  FUN_007d9374(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 4),local_20,&local_c);
  local_10 = FUN_00403460();
  if (round) {
    iVar2 = -local_10;
    if (iVar2 <= local_10) {
      local_14 = local_10 * 2 + 1;
      do {
        iVar4 = -local_10;
        if (iVar4 <= local_10) {
          iVar3 = local_10 * 2 + 1;
          do {
            if (-1 < local_8 + iVar2) {
              pDVar1 = GetDMScriptRoot();
              if ((local_8 + iVar2 <
                   *(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 8)) &&
                 (-1 < local_c + iVar4)) {
                pDVar1 = GetDMScriptRoot();
                if ((local_c + iVar4 <
                     *(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 4)) &&
                   ((float)(iVar2 * iVar2 + iVar4 * iVar4) < radius * radius)) {
                  iVar5 = tag;
                  pDVar1 = GetDMScriptRoot();
                  FUN_007d77bc(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 4),
                               local_8 + iVar2,local_c + iVar4,iVar5);
                }
              }
            }
            iVar4 = iVar4 + 1;
            iVar3 = iVar3 + -1;
          } while (iVar3 != 0);
        }
        iVar2 = iVar2 + 1;
        local_14 = local_14 + -1;
      } while (local_14 != 0);
      local_14 = 0;
    }
  }
  else {
    iVar2 = -local_10;
    if (iVar2 <= local_10) {
      local_14 = local_10 * 2 + 1;
      do {
        iVar4 = -local_10;
        if (iVar4 <= local_10) {
          iVar3 = local_10 * 2 + 1;
          do {
            if (-1 < local_8 + iVar2) {
              pDVar1 = GetDMScriptRoot();
              if ((local_8 + iVar2 <
                   *(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 8)) &&
                 (-1 < local_c + iVar4)) {
                pDVar1 = GetDMScriptRoot();
                if (local_c + iVar4 <
                    *(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 4)) {
                  iVar5 = tag;
                  pDVar1 = GetDMScriptRoot();
                  FUN_007d77bc(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 4),
                               local_8 + iVar2,local_c + iVar4,iVar5);
                }
              }
            }
            iVar4 = iVar4 + 1;
            iVar3 = iVar3 + -1;
          } while (iVar3 != 0);
        }
        iVar2 = iVar2 + 1;
        local_14 = local_14 + -1;
      } while (local_14 != 0);
    }
  }
  iVar2 = local_8 - local_10;
  iVar4 = local_8 + local_10;
  pDVar1 = GetDMScriptRoot();
  FUN_007d95b4(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 4),local_c - local_10,
               local_c + local_10,iVar4,iVar2);
  return;
}


// --- MapDrawCustomMaskCollision  @0068a0d8  body=106  c=0/5 ---
//   callees: FUN_004a64e4, FUN_007d788c, FUN_007d9374, GetDMScriptRoot, _Vector_Init3Reversed


/* DWS-native: procedure MapDrawCustomMaskCollision(x, y, angle : Float; tag : Integer) */

void __stdcall MapDrawCustomMaskCollision(float x,float y,float angle,int tag)

{
  DMScriptRoot *pDVar1;
  undefined4 in_ECX;
  undefined4 in_EDX;
  float10 in_ST0;
  float fVar2;
  undefined1 *puVar3;
  undefined1 local_18 [12];
  undefined4 local_c;
  undefined4 local_8;
  
  _Vector_Init3Reversed(local_18,in_EDX,in_ECX,y,0,x);
  puVar3 = local_18;
  pDVar1 = GetDMScriptRoot();
  FUN_007d9374(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 4),puVar3,&local_c);
  FUN_004a64e4();
  fVar2 = (float)in_ST0;
  pDVar1 = GetDMScriptRoot();
  FUN_007d788c(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 4),DAT_00904900,local_c,tag,
               fVar2,local_8);
  return;
}


// --- MapDrawCustomMaskCollisionInGameObject  @0068a144  body=318  c=0/14 ---
//   callees: FUN_004a2a60, FUN_004a3528, FUN_004a64e4, FUN_004a6520, FUN_004a67b8, FUN_004a6d18, FUN_007cc45c, FUN_007d788c, ... +6 more


/* DWS-native: procedure MapDrawCustomMaskCollisionInGameObject(gohandle: Integer; tag : Integer) */

void __stdcall MapDrawCustomMaskCollisionInGameObject(int gohandle,int tag)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  uint uVar3;
  int iVar4;
  float10 in_ST3;
  float fVar5;
  undefined1 *puVar6;
  undefined1 local_24 [12];
  undefined1 local_18 [12];
  int local_c;
  int local_8;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,gohandle);
  if (pTVar2 != (TGameObject *)0x0) {
    _TTransform_CopyPositionTo(pTVar2->transform,local_24);
    puVar6 = local_24;
    pDVar1 = GetDMScriptRoot();
    FUN_007d9374(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 4),puVar6,&local_c);
    FUN_007cc45c(pTVar2,local_18);
    FUN_004a3528(local_18,PTR_DAT_008fc834);
    FUN_004a67b8();
    FUN_004a6520();
    _System_RoundFloatToInt();
    FUN_004a2a60(local_18,PTR_DAT_008fc834,local_24);
    iVar4 = local_8;
    FUN_004a64e4();
    fVar5 = (float)in_ST3;
    pDVar1 = GetDMScriptRoot();
    FUN_007d788c(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 4),DAT_00904900,local_c,tag,
                 fVar5,iVar4);
    uVar3 = FUN_004a6d18(*(undefined4 *)(DAT_00904900 + 8),*(undefined4 *)(DAT_00904900 + 0xc));
    iVar4 = (int)uVar3 >> 1;
    if (iVar4 < 0) {
      iVar4 = iVar4 + (uint)((uVar3 & 1) != 0);
    }
    iVar4 = iVar4 + 1;
    pDVar1 = GetDMScriptRoot();
    FUN_0085c838(*(undefined4 *)
                  (*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x54) + 0xc),
                 local_8 - iVar4,local_c - iVar4,local_c + iVar4,local_8 + iVar4);
  }
  return;
}


// --- MapExecuteState  @00689ba4  body=74  c=0/4 ---
//   callees: FUN_008638e0, GetDMScriptRoot, _System_IntfCopy, _System_LStrClr


/* DWS-native: procedure MapExecuteState(const state: String) */

void __stdcall MapExecuteState(char *state)

{
  DMScriptRoot *pDVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  char *local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_10 = &LAB_00689bee;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  _System_IntfCopy(&local_8,state);
  pDVar1 = GetDMScriptRoot();
  FUN_008638e0(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x58),local_8);
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_00689bf5;
  puStack_10 = (undefined1 *)0x689bed;
  _System_LStrClr(&local_8);
  return;
}


// --- MapGenerateUniqueId  @0068a58c  body=17  c=0/2 ---
//   callees: FUN_0073a814, GetDMScriptRoot


/* DWS-native: procedure MapGenerateUniqueId */

void __stdcall MapGenerateUniqueId(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_0073a814(pDVar1->submanager->path_pool_holder);
  return;
}


// --- MapGeneratorSmoothTerrain  @006b3010  body=50  c=0/2 ---
//   callees: FUN_00726ae8, GetDMScriptRoot


/* DWS-native: procedure MapGeneratorSmoothTerrain(const x, y, passes: Integer; const radius: Float)
    */

void __stdcall MapGeneratorSmoothTerrain(int x,int y,int passes,float radius)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    FUN_00726ae8(pDVar1->submanager->mapgen_state,x,y,radius,passes);
  }
  return;
}


// --- MapGeneratorSmoothTiles  @006b2844  body=49  c=0/4 ---
//   callees: FUN_0071de84, FUN_0071e06c, FUN_00722610, GetDMScriptRoot


/* DWS-native: procedure MapGeneratorSmoothTiles() */

void __stdcall MapGeneratorSmoothTiles(void)

{
  MapGenState *pMVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  if (pDVar2->submanager != (TGameSubManager *)0x0) {
    pDVar2 = GetDMScriptRoot();
    pMVar1 = pDVar2->submanager->mapgen_state;
    FUN_0071de84(pMVar1);
    FUN_00722610(pMVar1);
    FUN_0071e06c(pMVar1);
  }
  return;
}


// --- MapInitMachineLoadFromFile  @0068b040  body=29  c=0/2 ---
//   callees: FUN_00862854, GetDMScriptRoot


/* DWS-native: procedure MapInitMachineLoadFromFile(const val : String) */

void __stdcall MapInitMachineLoadFromFile(char *val)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_00862854(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x58),val);
  return;
}


// --- MapReplaceTiles  @0068b494  body=357  c=0/6 ---
//   callees: FUN_00576e34, FUN_00739bf8, FUN_0082e3dc, FUN_0082ec5c, FUN_0082ecac, GetDMScriptRoot


/* DWS-native: function MapReplaceTiles(const oldtileind, newtileind : Integer; const swap :
   Boolean) : Integer */

int __stdcall MapReplaceTiles(int oldtileind,int newtileind,bool swap)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  byte *pbVar3;
  int iVar4;
  byte local_34 [24];
  byte *local_1c;
  int local_18;
  int local_14;
  int local_10;
  int local_c;
  int local_8;
  
  if (-1 < oldtileind) {
    pDVar1 = GetDMScriptRoot();
    FUN_00576e34(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x18));
    iVar2 = FUN_0082e3dc();
    if ((oldtileind < iVar2) && (-1 < newtileind)) {
      pDVar1 = GetDMScriptRoot();
      FUN_00576e34(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x18));
      iVar2 = FUN_0082e3dc();
      if (newtileind < iVar2) {
        pDVar1 = GetDMScriptRoot();
        iVar2 = FUN_00739bf8(pDVar1->submanager->path_pool_holder);
        local_14 = *(int *)(*(int *)(iVar2 + 200) + 4);
        if (-1 < local_14 + -1) {
          local_c = 0;
          do {
            pDVar1 = GetDMScriptRoot();
            iVar2 = FUN_00739bf8(pDVar1->submanager->path_pool_holder);
            iVar2 = *(int *)(*(int *)(iVar2 + 200) + 8);
            if (-1 < iVar2 + -1) {
              local_10 = 0;
              local_18 = iVar2;
              do {
                pbVar3 = local_34;
                pDVar1 = GetDMScriptRoot();
                iVar2 = FUN_00739bf8(pDVar1->submanager->path_pool_holder);
                FUN_0082ec5c(*(undefined4 *)(iVar2 + 200),local_c,local_10,pbVar3);
                iVar2 = 2;
                local_1c = local_34;
                do {
                  iVar4 = 2;
                  pbVar3 = local_1c;
                  do {
                    if (oldtileind == (uint)*pbVar3) {
                      *pbVar3 = (byte)newtileind;
                    }
                    else if ((swap) && ((uint)*pbVar3 == newtileind)) {
                      *pbVar3 = (byte)oldtileind;
                    }
                    pbVar3 = pbVar3 + 1;
                    iVar4 = iVar4 + -1;
                  } while (iVar4 != 0);
                  local_1c = local_1c + 2;
                  iVar2 = iVar2 + -1;
                } while (iVar2 != 0);
                pbVar3 = local_34;
                pDVar1 = GetDMScriptRoot();
                iVar2 = FUN_00739bf8(pDVar1->submanager->path_pool_holder);
                FUN_0082ecac(*(undefined4 *)(iVar2 + 200),local_c,local_10,pbVar3);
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


// --- MapStateAdd  @0068a2f8  body=55  c=0/4 ---
//   callees: FUN_00863b5c, FUN_00864914, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure MapStateAdd(const state: String) */

void __stdcall MapStateAdd(char *state)

{
  int iVar1;
  DMScriptRoot *pDVar2;
  
  iVar1 = FUN_00864914(&PTR_FUN_00862630,1);
  _System_LStrAsg((char **)(iVar1 + 8),state);
  pDVar2 = GetDMScriptRoot();
  FUN_00863b5c(*(undefined4 *)(pDVar2->submanager->path_pool_holder + 0x58),iVar1);
  return;
}


// --- MapStateAddCodeLine  @0068a330  body=97  c=0/5 ---
//   callees: FUN_00863b5c, FUN_00863d4c, FUN_00864914, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure MapStateAddCodeLine(const state, codeline : String) */

void __stdcall MapStateAddCodeLine(char *state,char *codeline)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00863d4c(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x58),state);
  if (iVar2 == 0) {
    iVar2 = FUN_00864914(&PTR_FUN_00862630,1);
    _System_LStrAsg((char **)(iVar2 + 8),state);
    pDVar1 = GetDMScriptRoot();
    FUN_00863b5c(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x58),iVar2);
  }
  (**(code **)(**(int **)(iVar2 + 0x20) + 0x38))(*(int **)(iVar2 + 0x20),codeline);
  return;
}


// --- MapUniqIdCounter  @0068b1b8  body=20  c=0/2 ---
//   callees: GetDMScriptRoot, GetSoundManager


/* DWS-native: function MapUniqIdCounter : Integer */

int __stdcall MapUniqIdCounter(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetSoundManager((undefined *)pDVar1->submanager);
  return *(int *)(puVar2 + 0x194);
}


// --- MapUniqNullIndex  @0068b1cc  body=20  c=0/2 ---
//   callees: GetDMScriptRoot, GetSoundManager


/* DWS-native: function MapUniqNullIndex : Integer */

int __stdcall MapUniqNullIndex(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetSoundManager((undefined *)pDVar1->submanager);
  return *(int *)(puVar2 + 0x198);
}


// --- MapUniqueGOListByIndex  @0068b1f8  body=70  c=0/3 ---
//   callees: GetDMScriptRoot, GetSoundManager, _Collection_GetItem


/* DWS-native: function MapUniqueGOListByIndex(index : Integer) : Integer */

int __stdcall MapUniqueGOListByIndex(int index)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  if (0 < index) {
    pDVar1 = GetDMScriptRoot();
    puVar2 = GetSoundManager((undefined *)pDVar1->submanager);
    if (index < *(int *)(*(int *)(puVar2 + 400) + 0xc)) {
      pDVar1 = GetDMScriptRoot();
      puVar2 = GetSoundManager((undefined *)pDVar1->submanager);
      puVar2 = _Collection_GetItem(*(TCollection_Internal **)(puVar2 + 400),index);
      return (int)puVar2;
    }
  }
  return 0;
}


// --- MapUniqueGOListCount  @0068b1e0  body=23  c=0/2 ---
//   callees: GetDMScriptRoot, GetSoundManager


/* DWS-native: function MapUniqueGOListCount : Integer */

int __stdcall MapUniqueGOListCount(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetSoundManager((undefined *)pDVar1->submanager);
  return *(int *)(*(int *)(puVar2 + 400) + 0xc);
}


// --- MapWorldUpdateTerrainData  @006aa5cc  body=50  c=0/2 ---
//   callees: FUN_007d8a14, GetDMScriptRoot


/* DWS-native: procedure MapWorldUpdateTerrainData(tag: Integer; deltaheight: Float) */

void __stdcall MapWorldUpdateTerrainData(int tag,float deltaheight)

{
  undefined *puVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  if (pDVar2->submanager != (TGameSubManager *)0x0) {
    pDVar2 = GetDMScriptRoot();
    puVar1 = pDVar2->submanager->path_pool_holder;
    pDVar2 = GetDMScriptRoot();
    FUN_007d8a14(*(undefined4 *)(pDVar2->submanager->path_pool_holder + 4),puVar1);
  }
  return;
}


// --- SetMapBoolValue  @00689a7c  body=32  c=0/2 ---
//   callees: FUN_008641d8, GetDMScriptRoot


/* DWS-native: procedure SetMapBoolValue(const key: String; value: Boolean) */

void __stdcall SetMapBoolValue(char *key,bool value)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_008641d8(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x58),key,value);
  return;
}


// --- SetMapBoolValueInd  @00689b84  body=32  c=0/2 ---
//   callees: FUN_0086444c, GetDMScriptRoot


/* DWS-native: procedure SetMapBoolValueInd(index: Integer; value: Boolean) */

void __stdcall SetMapBoolValueInd(int index,bool value)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_0086444c(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x58),index,value);
  return;
}


// --- SetMapFloatValue  @00689a14  body=32  c=0/2 ---
//   callees: FUN_00864040, GetDMScriptRoot


/* DWS-native: procedure SetMapFloatValue(const key: String; value: Float) */

void __stdcall SetMapFloatValue(char *key,float value)

{
  DMScriptRoot *pDVar1;
  undefined4 extraout_ECX;
  
  pDVar1 = GetDMScriptRoot();
  FUN_00864040(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x58),key,extraout_ECX,value);
  return;
}


// --- SetMapFloatValueInd  @00689b44  body=32  c=0/2 ---
//   callees: FUN_0086429c, GetDMScriptRoot


/* DWS-native: procedure SetMapFloatValueInd(index: Integer; value: Float) */

void __stdcall SetMapFloatValueInd(int index,float value)

{
  DMScriptRoot *pDVar1;
  undefined4 extraout_ECX;
  
  pDVar1 = GetDMScriptRoot();
  FUN_0086429c(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x58),index,extraout_ECX,value
              );
  return;
}


// --- SetMapGeneratorRandomKey  @006ac28c  body=40  c=0/2 ---
//   callees: GetDMScriptRoot, _System_PackInt64


/* DWS-native: procedure SetMapGeneratorRandomKey(const randkey0, randkey1: Integer) */

void __stdcall SetMapGeneratorRandomKey(int randkey0,int randkey1)

{
  MapGenState *pMVar1;
  int iVar2;
  DMScriptRoot *pDVar3;
  int extraout_EDX;
  
  iVar2 = _System_PackInt64(randkey0,randkey1);
  pDVar3 = GetDMScriptRoot();
  pMVar1 = pDVar3->submanager->mapgen_state;
  pMVar1->seed_lo = iVar2;
  pMVar1->seed_hi = extraout_EDX;
  return;
}


// --- SetMapIntValue  @006899d4  body=32  c=0/2 ---
//   callees: FUN_008640f4, GetDMScriptRoot


/* DWS-native: procedure SetMapIntValue(const key: String; value: Integer) */

void __stdcall SetMapIntValue(char *key,int value)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_008640f4(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x58),key,value);
  return;
}


// --- SetMapIntValueInd  @00689afc  body=32  c=0/2 ---
//   callees: FUN_00864350, GetDMScriptRoot


/* DWS-native: procedure SetMapIntValueInd(index: Integer; value: Integer) */

void __stdcall SetMapIntValueInd(int index,int value)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_00864350(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x58),index,value);
  return;
}


// --- SetMapNeeded  @006abfb0  body=632  c=0/5 ---
//   callees: GetDMScriptRoot, _System_LStrAddRef, _System_LStrArrayClr, _System_LStrAsg, _System_PackInt64


/* DWS-native: procedure
   SetMapNeeded(filen,zonen,presetn:String;w,h,c,k0,k1,setind,seasind,watind:Integer;mapinffile,trigfile,sndvolfile,ambsndfile,inimachfile,inimachstate,guifile,guistate,lightname,casttype,poststate:String;border,needed:Boolean)
    */

void __stdcall
SetMapNeeded(char *filen,char *zonen,char *presetn,int w,int h,int c,int k0,int k1,int setind,
            int seasind,int watind,char *mapinffile,char *trigfile,char *sndvolfile,char *ambsndfile
            ,char *inimachfile,char *inimachstate,char *guifile,char *guistate,char *lightname,
            char *casttype,char *poststate,bool border,bool needed)

{
  TGameSubManager *pTVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  int extraout_EDX;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = (undefined1 *)0x6abfbb;
  _System_LStrAddRef(filen);
  puStack_8 = (undefined1 *)0x6abfc3;
  _System_LStrAddRef(zonen);
  puStack_8 = (undefined1 *)0x6abfcb;
  _System_LStrAddRef(presetn);
  puStack_8 = (undefined1 *)0x6abfd3;
  _System_LStrAddRef(mapinffile);
  puStack_8 = (undefined1 *)0x6abfdb;
  _System_LStrAddRef(trigfile);
  puStack_8 = (undefined1 *)0x6abfe3;
  _System_LStrAddRef(sndvolfile);
  puStack_8 = (undefined1 *)0x6abfeb;
  _System_LStrAddRef(ambsndfile);
  puStack_8 = (undefined1 *)0x6abff3;
  _System_LStrAddRef(inimachfile);
  puStack_8 = (undefined1 *)0x6abffb;
  _System_LStrAddRef(inimachstate);
  puStack_8 = (undefined1 *)0x6ac003;
  _System_LStrAddRef(guifile);
  puStack_8 = (undefined1 *)0x6ac00b;
  _System_LStrAddRef(guistate);
  puStack_8 = (undefined1 *)0x6ac013;
  _System_LStrAddRef(lightname);
  puStack_8 = (undefined1 *)0x6ac01b;
  _System_LStrAddRef(casttype);
  puStack_8 = (undefined1 *)0x6ac023;
  _System_LStrAddRef(poststate);
  puStack_c = &LAB_006ac228;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  puStack_8 = &stack0xfffffffc;
  pDVar2 = GetDMScriptRoot();
  pDVar2->submanager->generate_needed_flag = needed;
  pDVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar2->submanager->field_0xf4,filen);
  pDVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar2->submanager->field_0xf8,zonen);
  pDVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar2->submanager->field_0xfc,presetn);
  pDVar2 = GetDMScriptRoot();
  pDVar2->submanager->maprequest_width = w;
  pDVar2 = GetDMScriptRoot();
  pDVar2->submanager->maprequest_height = h;
  pDVar2 = GetDMScriptRoot();
  *(int *)&pDVar2->submanager->field_0x108 = c;
  iVar3 = _System_PackInt64(k0,k1);
  pDVar2 = GetDMScriptRoot();
  pTVar1 = pDVar2->submanager;
  pTVar1->maprequest_seed_lo = iVar3;
  pTVar1->maprequest_seed_hi = extraout_EDX;
  pDVar2 = GetDMScriptRoot();
  *(int *)&pDVar2->submanager->field_0x118 = setind;
  pDVar2 = GetDMScriptRoot();
  *(int *)&pDVar2->submanager->field_0x11c = seasind;
  pDVar2 = GetDMScriptRoot();
  *(int *)&pDVar2->submanager->field_0x120 = watind;
  pDVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar2->submanager->field_0x124,mapinffile);
  pDVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar2->submanager->field_0x128,trigfile);
  pDVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar2->submanager->field_0x12c,sndvolfile);
  pDVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar2->submanager->field_0x130,ambsndfile);
  pDVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar2->submanager->field_0x134,inimachfile);
  pDVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar2->submanager->field_0x138,inimachstate);
  pDVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar2->submanager->field_0x13c,guifile);
  pDVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar2->submanager->field_0x140,guistate);
  pDVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar2->submanager->field_0x144,lightname);
  pDVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar2->submanager->field_0x148,casttype);
  pDVar2 = GetDMScriptRoot();
  pDVar2->submanager->field_0x14c = border;
  pDVar2 = GetDMScriptRoot();
  _System_LStrAsg((char **)&pDVar2->submanager->field_0x150,poststate);
  *in_FS_OFFSET = uStack_10;
  puStack_8 = &LAB_006ac22f;
  puStack_c = (undefined1 *)0x6ac21a;
  _System_LStrArrayClr(&filen,3);
  puStack_c = (undefined1 *)0x6ac227;
  _System_LStrArrayClr(&mapinffile,0xb);
  return;
}


// --- SetMapUseUniqNullIndex  @0068b2f4  body=28  c=0/3 ---
//   callees: FUN_0082202c, GetDMScriptRoot, GetSoundManager


/* DWS-native: procedure SetMapUseUniqNullIndex(const val: Boolean) */

void __stdcall SetMapUseUniqNullIndex(bool val)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetSoundManager((undefined *)pDVar1->submanager);
  FUN_0082202c(puVar2,val);
  return;
}


// --- SetMapValue  @00689994  body=32  c=0/2 ---
//   callees: FUN_00863fd0, GetDMScriptRoot


/* DWS-native: procedure SetMapValue(const key: String; const value: String) */

void __stdcall SetMapValue(char *key,char *value)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_00863fd0(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x58),key,value);
  return;
}


// --- SetMapValueInd  @00689a9c  body=32  c=0/2 ---
//   callees: FUN_0086422c, GetDMScriptRoot


/* DWS-native: procedure SetMapValueInd(index: Integer; const value: String) */

void __stdcall SetMapValueInd(int index,char *value)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  FUN_0086422c(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x58),index,value);
  return;
}


