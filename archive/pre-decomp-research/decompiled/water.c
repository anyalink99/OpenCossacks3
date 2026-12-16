// =============================================================== //
// Bucket: water
// Functions: 15
// =============================================================== //
//
// Table of contents:
//   GetWater                                                     @ 006b1df8  body=587, c=0/6
//   GetWaterExt                                                  @ 006b2048  body=565, c=0/6
//   WaterFieldAdd                                                @ 00603d30  body=109, c=0/6
//   WaterFieldDelete                                             @ 00603da0  body=40, c=0/2
//   WaterFieldGetCoord                                           @ 00603e30  body=167, c=0/4
//   WaterFieldGetCount                                           @ 00603c78  body=34, c=0/2
//   WaterFieldGetIndexByName                                     @ 00603c9c  body=45, c=0/2
//   WaterFieldGetNameByIndex                                     @ 00603ccc  body=98, c=0/5
//   WaterFieldGetOffsetY                                         @ 0060405c  body=82, c=0/4
//   WaterFieldGetPosition                                        @ 00603fa8  body=98, c=0/3
//   WaterFieldSetCoord                                           @ 00603dc8  body=102, c=0/5
//   WaterFieldSetName                                            @ 00603edc  body=84, c=0/4
//   WaterFieldSetOffsetY                                         @ 0060400c  body=79, c=0/4
//   WaterFieldSetPosition                                        @ 00603f30  body=118, c=0/4
//   WaterFieldsClear                                             @ 00603c58  body=31, c=0/2
//
// =============================================================== //

// --- GetWater  @006b1df8  body=587  c=0/6 ---
//   callees: FUN_007101f8, FUN_0073b660, FUN_0073b8dc, FUN_0073b9f8, FUN_0082edcc, GetDMScriptRoot


/* DWS-native: function GetWater(const i, j: Integer): Boolean */

bool __stdcall GetWater(int i,int j)

{
  float fVar1;
  float fVar2;
  undefined4 uVar3;
  uint uVar4;
  DMScriptRoot *pDVar5;
  int iVar6;
  int iVar7;
  float10 in_ST0;
  float10 in_ST1;
  int local_8;
  
  pDVar5 = GetDMScriptRoot();
  if ((((pDVar5->submanager != (TGameSubManager *)0x0) && (-1 < i)) &&
      (pDVar5 = GetDMScriptRoot(), i < *(int *)(pDVar5->submanager->path_pool_holder + 8))) &&
     ((-1 < j &&
      (pDVar5 = GetDMScriptRoot(), j < *(int *)(pDVar5->submanager->path_pool_holder + 0xc))))) {
    pDVar5 = GetDMScriptRoot();
    uVar3 = *(undefined4 *)(pDVar5->submanager->path_pool_holder + 0x24);
    local_8 = FUN_0073b8dc(uVar3);
    if (-1 < local_8 + -1) {
      iVar7 = 0;
      do {
        iVar6 = FUN_0073b9f8(uVar3,iVar7);
        fVar1 = *(float *)(iVar6 + 0xa8);
        iVar6 = FUN_0073b9f8(uVar3,iVar7);
        fVar2 = *(float *)(*(int *)(iVar6 + 0x44) + 0x1c);
        pDVar5 = GetDMScriptRoot();
        uVar4 = *(uint *)(pDVar5->submanager->path_pool_holder + 8);
        iVar6 = (int)uVar4 >> 1;
        if (iVar6 < 0) {
          iVar6 = iVar6 + (uint)((uVar4 & 1) != 0);
        }
        if (fVar2 - fVar1 / 2.0 <= (float)(i - iVar6)) {
          iVar6 = FUN_0073b9f8(uVar3,iVar7);
          fVar1 = *(float *)(iVar6 + 0xa8);
          iVar6 = FUN_0073b9f8(uVar3,iVar7);
          fVar2 = *(float *)(*(int *)(iVar6 + 0x44) + 0x1c);
          pDVar5 = GetDMScriptRoot();
          uVar4 = *(uint *)(pDVar5->submanager->path_pool_holder + 8);
          iVar6 = (int)uVar4 >> 1;
          if (iVar6 < 0) {
            iVar6 = iVar6 + (uint)((uVar4 & 1) != 0);
          }
          if ((float)(i - iVar6) <= fVar1 / 2.0 + fVar2) {
            iVar6 = FUN_0073b9f8(uVar3,iVar7);
            fVar1 = *(float *)(iVar6 + 0xa4);
            iVar6 = FUN_0073b9f8(uVar3,iVar7);
            fVar2 = *(float *)(*(int *)(iVar6 + 0x44) + 0x24);
            pDVar5 = GetDMScriptRoot();
            uVar4 = *(uint *)(pDVar5->submanager->path_pool_holder + 0xc);
            iVar6 = (int)uVar4 >> 1;
            if (iVar6 < 0) {
              iVar6 = iVar6 + (uint)((uVar4 & 1) != 0);
            }
            if (fVar2 - fVar1 / 2.0 <= (float)(iVar6 - j)) {
              iVar6 = FUN_0073b9f8(uVar3,iVar7);
              fVar1 = *(float *)(iVar6 + 0xa4);
              iVar6 = FUN_0073b9f8(uVar3,iVar7);
              fVar2 = *(float *)(*(int *)(iVar6 + 0x44) + 0x24);
              pDVar5 = GetDMScriptRoot();
              uVar4 = *(uint *)(pDVar5->submanager->path_pool_holder + 0xc);
              iVar6 = (int)uVar4 >> 1;
              if (iVar6 < 0) {
                iVar6 = iVar6 + (uint)((uVar4 & 1) != 0);
              }
              if ((float)(iVar6 - j) <= fVar1 / 2.0 + fVar2) {
                pDVar5 = GetDMScriptRoot();
                iVar6 = FUN_007101f8(pDVar5->submanager);
                FUN_0082edcc(*(undefined4 *)(iVar6 + 200),i,j);
                FUN_0073b9f8(uVar3,iVar7);
                FUN_0073b660();
                if ((float10)(float)in_ST0 < in_ST1) {
                  return true;
                }
                return false;
              }
            }
          }
        }
        iVar7 = iVar7 + 1;
        local_8 = local_8 + -1;
      } while (local_8 != 0);
    }
  }
  return false;
}


// --- GetWaterExt  @006b2048  body=565  c=0/6 ---
//   callees: FUN_007101f8, FUN_0073b660, FUN_0073b8dc, FUN_0073b9f8, FUN_0080ffe0, GetDMScriptRoot


/* DWS-native: function GetWaterExt(const x, y: Float; var woffset: Float): Boolean */

bool __stdcall GetWaterExt(float x,float y,float *woffset)

{
  float fVar1;
  undefined4 uVar2;
  DMScriptRoot *pDVar3;
  uint uVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  float10 in_ST0;
  float10 in_ST1;
  float10 in_ST2;
  
  *woffset = 0.0;
  pDVar3 = GetDMScriptRoot();
  if (pDVar3->submanager != (TGameSubManager *)0x0) {
    pDVar3 = GetDMScriptRoot();
    uVar4 = -*(int *)(pDVar3->submanager->path_pool_holder + 8);
    iVar5 = (int)uVar4 >> 1;
    if (iVar5 < 0) {
      iVar5 = iVar5 + (uint)((uVar4 & 1) != 0);
    }
    if ((float)iVar5 < x) {
      pDVar3 = GetDMScriptRoot();
      uVar4 = *(uint *)(pDVar3->submanager->path_pool_holder + 8);
      iVar5 = (int)uVar4 >> 1;
      if (iVar5 < 0) {
        iVar5 = iVar5 + (uint)((uVar4 & 1) != 0);
      }
      if (x < (float)iVar5) {
        pDVar3 = GetDMScriptRoot();
        uVar4 = -*(int *)(pDVar3->submanager->path_pool_holder + 0xc);
        iVar5 = (int)uVar4 >> 1;
        if (iVar5 < 0) {
          iVar5 = iVar5 + (uint)((uVar4 & 1) != 0);
        }
        if ((float)iVar5 < y) {
          pDVar3 = GetDMScriptRoot();
          uVar4 = *(uint *)(pDVar3->submanager->path_pool_holder + 0xc);
          iVar5 = (int)uVar4 >> 1;
          if (iVar5 < 0) {
            iVar5 = iVar5 + (uint)((uVar4 & 1) != 0);
          }
          if (y < (float)iVar5) {
            pDVar3 = GetDMScriptRoot();
            uVar2 = *(undefined4 *)(pDVar3->submanager->path_pool_holder + 0x24);
            iVar5 = FUN_0073b8dc(uVar2);
            if (-1 < iVar5 + -1) {
              iVar7 = 0;
              do {
                iVar6 = FUN_0073b9f8(uVar2,iVar7);
                fVar1 = *(float *)(iVar6 + 0xa8);
                iVar6 = FUN_0073b9f8(uVar2,iVar7);
                if (*(float *)(*(int *)(iVar6 + 0x44) + 0x1c) - fVar1 / 2.0 <= x) {
                  iVar6 = FUN_0073b9f8(uVar2,iVar7);
                  fVar1 = *(float *)(iVar6 + 0xa8);
                  iVar6 = FUN_0073b9f8(uVar2,iVar7);
                  if (x <= fVar1 / 2.0 + *(float *)(*(int *)(iVar6 + 0x44) + 0x1c)) {
                    iVar6 = FUN_0073b9f8(uVar2,iVar7);
                    fVar1 = *(float *)(iVar6 + 0xa4);
                    iVar6 = FUN_0073b9f8(uVar2,iVar7);
                    if (*(float *)(*(int *)(iVar6 + 0x44) + 0x24) - fVar1 / 2.0 <= y) {
                      iVar6 = FUN_0073b9f8(uVar2,iVar7);
                      fVar1 = *(float *)(iVar6 + 0xa4);
                      iVar6 = FUN_0073b9f8(uVar2,iVar7);
                      if (y <= fVar1 / 2.0 + *(float *)(*(int *)(iVar6 + 0x44) + 0x24)) {
                        pDVar3 = GetDMScriptRoot();
                        FUN_007101f8(pDVar3->submanager);
                        FUN_0080ffe0();
                        FUN_0073b9f8(uVar2,iVar7);
                        FUN_0073b660();
                        if ((float10)(float)in_ST0 < in_ST1) {
                          FUN_0073b9f8(uVar2,iVar7);
                          FUN_0073b660();
                          *woffset = (float)in_ST2;
                          return true;
                        }
                        return false;
                      }
                    }
                  }
                }
                iVar7 = iVar7 + 1;
                iVar5 = iVar5 + -1;
              } while (iVar5 != 0);
            }
          }
        }
      }
    }
  }
  return false;
}


// --- WaterFieldAdd  @00603d30  body=109  c=0/6 ---
//   callees: FUN_0073ab50, FUN_0073b57c, FUN_0073b8dc, FUN_0073b8e4, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function WaterFieldAdd(const name : String; const tx, tz, bx, bz, offsety : Float) :
   Integer */

int __stdcall WaterFieldAdd(char *name,float tx,float tz,float bx,float bz,float offsety)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager == (TGameSubManager *)0x0) {
    iVar2 = -1;
  }
  else {
    pDVar1 = GetDMScriptRoot();
    iVar2 = FUN_0073b8e4(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x24));
    _System_LStrAsg((char **)(iVar2 + 0xa0),name);
    FUN_0073b57c(iVar2);
    FUN_0073ab50(iVar2);
    pDVar1 = GetDMScriptRoot();
    iVar2 = FUN_0073b8dc(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x24));
    iVar2 = iVar2 + -1;
  }
  return iVar2;
}


// --- WaterFieldDelete  @00603da0  body=40  c=0/2 ---
//   callees: FUN_0073b970, GetDMScriptRoot


/* DWS-native: procedure WaterFieldDelete(const index : Integer) */

void __stdcall WaterFieldDelete(int index)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    FUN_0073b970(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x24),index);
  }
  return;
}


// --- WaterFieldGetCoord  @00603e30  body=167  c=0/4 ---
//   callees: FUN_0073ab78, FUN_0073b8dc, FUN_0073b9f8, GetDMScriptRoot


/* DWS-native: procedure WaterFieldGetCoord(const index : Integer; var minx : Float; var minz :
   Float; var maxx : Float; var maxz : Float; var offsety : Float) */

void __stdcall
WaterFieldGetCoord(int index,float *minx,float *minz,float *maxx,float *maxz,float *offsety)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  int iVar3;
  float10 in_ST0;
  
  pDVar1 = GetDMScriptRoot();
  if ((pDVar1->submanager != (TGameSubManager *)0x0) && (-1 < index)) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = FUN_0073b8dc(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x24));
    if (index < iVar2) {
      pDVar1 = GetDMScriptRoot();
      iVar3 = FUN_0073b9f8(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x24),index);
      iVar2 = *(int *)(iVar3 + 0x44);
      *minx = *(float *)(iVar2 + 0x1c) - *(float *)(iVar3 + 0xa8) * 0.5;
      *minz = *(float *)(iVar2 + 0x24) - *(float *)(iVar3 + 0xa4) * 0.5;
      *maxx = *minx + *(float *)(iVar3 + 0xa8);
      *maxz = *minz + *(float *)(iVar3 + 0xa4);
      FUN_0073ab78(iVar3);
      *offsety = (float)in_ST0;
    }
  }
  return;
}


// --- WaterFieldGetCount  @00603c78  body=34  c=0/2 ---
//   callees: FUN_0073b8dc, GetDMScriptRoot


/* DWS-native: function WaterFieldGetCount : Integer */

int __stdcall WaterFieldGetCount(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = FUN_0073b8dc(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x24));
    return iVar2;
  }
  return 0;
}


// --- WaterFieldGetIndexByName  @00603c9c  body=45  c=0/2 ---
//   callees: FUN_0073b9a8, GetDMScriptRoot


/* DWS-native: function WaterFieldGetIndexByName(const name : String) : Integer */

int __stdcall WaterFieldGetIndexByName(char *name)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager == (TGameSubManager *)0x0) {
    iVar2 = -1;
  }
  else {
    pDVar1 = GetDMScriptRoot();
    iVar2 = FUN_0073b9a8(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x24),name);
  }
  return iVar2;
}


// --- WaterFieldGetNameByIndex  @00603ccc  body=98  c=0/5 ---
//   callees: FUN_0073b8dc, FUN_0073b9f8, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function WaterFieldGetNameByIndex(const index : Integer) : String */

char * __stdcall WaterFieldGetNameByIndex(int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  char *pcVar3;
  int in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  if ((pDVar1->submanager != (TGameSubManager *)0x0) && (-1 < in_stack_00000008)) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = FUN_0073b8dc(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x24));
    if (in_stack_00000008 < iVar2) {
      pDVar1 = GetDMScriptRoot();
      iVar2 = FUN_0073b9f8(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x24),
                           in_stack_00000008);
      _System_LStrAsg((char **)index,*(char **)(iVar2 + 0xa0));
      return (char *)index;
    }
  }
  pcVar3 = _System_LStrClr((char **)index);
  return pcVar3;
}


// --- WaterFieldGetOffsetY  @0060405c  body=82  c=0/4 ---
//   callees: FUN_0073ab78, FUN_0073b8dc, FUN_0073b9f8, GetDMScriptRoot


/* DWS-native: procedure WaterFieldGetOffsetY(const index : Integer; var offsety : Float) */

void __stdcall WaterFieldGetOffsetY(int index,float *offsety)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  float10 in_ST0;
  
  pDVar1 = GetDMScriptRoot();
  if ((pDVar1->submanager != (TGameSubManager *)0x0) && (-1 < index)) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = FUN_0073b8dc(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x24));
    if (index < iVar2) {
      pDVar1 = GetDMScriptRoot();
      FUN_0073b9f8(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x24),index);
      FUN_0073ab78();
      *offsety = (float)in_ST0;
    }
  }
  return;
}


// --- WaterFieldGetPosition  @00603fa8  body=98  c=0/3 ---
//   callees: FUN_0073b8dc, FUN_0073b9f8, GetDMScriptRoot


/* DWS-native: procedure WaterFieldGetPosition(const index : Integer; var x : Float; var y : Float;
   var z : Float) */

void __stdcall WaterFieldGetPosition(int index,float *x,float *y,float *z)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  if ((pDVar1->submanager != (TGameSubManager *)0x0) && (-1 < index)) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = FUN_0073b8dc(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x24));
    if (index < iVar2) {
      pDVar1 = GetDMScriptRoot();
      iVar2 = FUN_0073b9f8(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x24),index);
      iVar2 = *(int *)(iVar2 + 0x44);
      *x = *(float *)(iVar2 + 0x1c);
      *y = *(float *)(iVar2 + 0x20);
      *z = *(float *)(iVar2 + 0x24);
    }
  }
  return;
}


// --- WaterFieldSetCoord  @00603dc8  body=102  c=0/5 ---
//   callees: FUN_0073ab50, FUN_0073b57c, FUN_0073b8dc, FUN_0073b9f8, GetDMScriptRoot


/* DWS-native: procedure WaterFieldSetCoord(const index : Integer; const tx, tz, bx, bz, offsety :
   Float) */

void __stdcall WaterFieldSetCoord(int index,float tx,float tz,float bx,float bz,float offsety)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 uVar3;
  
  pDVar1 = GetDMScriptRoot();
  if ((pDVar1->submanager != (TGameSubManager *)0x0) && (-1 < index)) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = FUN_0073b8dc(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x24));
    if (index < iVar2) {
      pDVar1 = GetDMScriptRoot();
      uVar3 = FUN_0073b9f8(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x24),index);
      FUN_0073b57c(uVar3);
      FUN_0073ab50(uVar3);
    }
  }
  return;
}


// --- WaterFieldSetName  @00603edc  body=84  c=0/4 ---
//   callees: FUN_0073b8dc, FUN_0073b9f8, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure WaterFieldSetName(const index : Integer; const name : String) */

void __stdcall WaterFieldSetName(int index,char *name)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  if ((pDVar1->submanager != (TGameSubManager *)0x0) && (-1 < index)) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = FUN_0073b8dc(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x24));
    if (index < iVar2) {
      pDVar1 = GetDMScriptRoot();
      iVar2 = FUN_0073b9f8(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x24),index);
      _System_LStrAsg((char **)(iVar2 + 0xa0),name);
    }
  }
  return;
}


// --- WaterFieldSetOffsetY  @0060400c  body=79  c=0/4 ---
//   callees: FUN_0073ab50, FUN_0073b8dc, FUN_0073b9f8, GetDMScriptRoot


/* DWS-native: procedure WaterFieldSetOffsetY(const index : Integer; const offsety : Float) */

void __stdcall WaterFieldSetOffsetY(int index,float offsety)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 extraout_ECX;
  
  pDVar1 = GetDMScriptRoot();
  if ((pDVar1->submanager != (TGameSubManager *)0x0) && (-1 < index)) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = FUN_0073b8dc(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x24));
    if (index < iVar2) {
      pDVar1 = GetDMScriptRoot();
      FUN_0073b9f8(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x24),index,extraout_ECX,
                   offsety);
      FUN_0073ab50();
    }
  }
  return;
}


// --- WaterFieldSetPosition  @00603f30  body=118  c=0/4 ---
//   callees: FUN_0073b8dc, FUN_0073b9f8, FUN_00890d34, GetDMScriptRoot


/* DWS-native: procedure WaterFieldSetPosition(const index : Integer; const x, y, z : Float) */

void __stdcall WaterFieldSetPosition(int index,float x,float y,float z)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 extraout_ECX_01;
  
  pDVar1 = GetDMScriptRoot();
  if ((pDVar1->submanager != (TGameSubManager *)0x0) && (-1 < index)) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = FUN_0073b8dc(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x24));
    if (index < iVar2) {
      pDVar1 = GetDMScriptRoot();
      iVar2 = FUN_0073b9f8(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x24),index);
      FUN_00890d34(*(undefined4 *)(iVar2 + 0x44),0,extraout_ECX,x);
      FUN_00890d34(*(undefined4 *)(iVar2 + 0x44),1,extraout_ECX_00,y);
      FUN_00890d34(*(undefined4 *)(iVar2 + 0x44),2,extraout_ECX_01,z);
    }
  }
  return;
}


// --- WaterFieldsClear  @00603c58  body=31  c=0/2 ---
//   callees: FUN_0073b8ac, GetDMScriptRoot


/* DWS-native: procedure WaterFieldsClear() */

void __stdcall WaterFieldsClear(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    FUN_0073b8ac(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 0x24));
  }
  return;
}


