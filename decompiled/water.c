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
  int iVar5;
  int iVar6;
  float10 in_ST0;
  float10 in_ST1;
  int local_8;
  
  iVar5 = GetDMScriptRoot();
  if ((((*(int *)(iVar5 + 0x4c) != 0) && (-1 < i)) &&
      (iVar5 = GetDMScriptRoot(), i < *(int *)(*(int *)(*(int *)(iVar5 + 0x4c) + 0x5c) + 8))) &&
     ((-1 < j &&
      (iVar5 = GetDMScriptRoot(), j < *(int *)(*(int *)(*(int *)(iVar5 + 0x4c) + 0x5c) + 0xc))))) {
    iVar5 = GetDMScriptRoot();
    uVar3 = *(undefined4 *)(*(int *)(*(int *)(iVar5 + 0x4c) + 0x5c) + 0x24);
    local_8 = FUN_0073b8dc(uVar3);
    if (-1 < local_8 + -1) {
      iVar5 = 0;
      do {
        iVar6 = FUN_0073b9f8(uVar3,iVar5);
        fVar1 = *(float *)(iVar6 + 0xa8);
        iVar6 = FUN_0073b9f8(uVar3,iVar5);
        fVar2 = *(float *)(*(int *)(iVar6 + 0x44) + 0x1c);
        iVar6 = GetDMScriptRoot();
        uVar4 = *(uint *)(*(int *)(*(int *)(iVar6 + 0x4c) + 0x5c) + 8);
        iVar6 = (int)uVar4 >> 1;
        if (iVar6 < 0) {
          iVar6 = iVar6 + (uint)((uVar4 & 1) != 0);
        }
        if (fVar2 - fVar1 / 2.0 <= (float)(i - iVar6)) {
          iVar6 = FUN_0073b9f8(uVar3,iVar5);
          fVar1 = *(float *)(iVar6 + 0xa8);
          iVar6 = FUN_0073b9f8(uVar3,iVar5);
          fVar2 = *(float *)(*(int *)(iVar6 + 0x44) + 0x1c);
          iVar6 = GetDMScriptRoot();
          uVar4 = *(uint *)(*(int *)(*(int *)(iVar6 + 0x4c) + 0x5c) + 8);
          iVar6 = (int)uVar4 >> 1;
          if (iVar6 < 0) {
            iVar6 = iVar6 + (uint)((uVar4 & 1) != 0);
          }
          if ((float)(i - iVar6) <= fVar1 / 2.0 + fVar2) {
            iVar6 = FUN_0073b9f8(uVar3,iVar5);
            fVar1 = *(float *)(iVar6 + 0xa4);
            iVar6 = FUN_0073b9f8(uVar3,iVar5);
            fVar2 = *(float *)(*(int *)(iVar6 + 0x44) + 0x24);
            iVar6 = GetDMScriptRoot();
            uVar4 = *(uint *)(*(int *)(*(int *)(iVar6 + 0x4c) + 0x5c) + 0xc);
            iVar6 = (int)uVar4 >> 1;
            if (iVar6 < 0) {
              iVar6 = iVar6 + (uint)((uVar4 & 1) != 0);
            }
            if (fVar2 - fVar1 / 2.0 <= (float)(iVar6 - j)) {
              iVar6 = FUN_0073b9f8(uVar3,iVar5);
              fVar1 = *(float *)(iVar6 + 0xa4);
              iVar6 = FUN_0073b9f8(uVar3,iVar5);
              fVar2 = *(float *)(*(int *)(iVar6 + 0x44) + 0x24);
              iVar6 = GetDMScriptRoot();
              uVar4 = *(uint *)(*(int *)(*(int *)(iVar6 + 0x4c) + 0x5c) + 0xc);
              iVar6 = (int)uVar4 >> 1;
              if (iVar6 < 0) {
                iVar6 = iVar6 + (uint)((uVar4 & 1) != 0);
              }
              if ((float)(iVar6 - j) <= fVar1 / 2.0 + fVar2) {
                iVar6 = GetDMScriptRoot();
                iVar6 = FUN_007101f8(*(undefined4 *)(iVar6 + 0x4c));
                FUN_0082edcc(*(undefined4 *)(iVar6 + 200),i,j);
                FUN_0073b9f8(uVar3,iVar5);
                FUN_0073b660();
                if ((float10)(float)in_ST0 < in_ST1) {
                  return true;
                }
                return false;
              }
            }
          }
        }
        iVar5 = iVar5 + 1;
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
  int iVar3;
  uint uVar4;
  int iVar5;
  int iVar6;
  float10 in_ST0;
  float10 in_ST1;
  float10 in_ST2;
  
  *woffset = 0.0;
  iVar3 = GetDMScriptRoot();
  if (*(int *)(iVar3 + 0x4c) != 0) {
    iVar3 = GetDMScriptRoot();
    uVar4 = -*(int *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x5c) + 8);
    iVar3 = (int)uVar4 >> 1;
    if (iVar3 < 0) {
      iVar3 = iVar3 + (uint)((uVar4 & 1) != 0);
    }
    if ((float)iVar3 < x) {
      iVar3 = GetDMScriptRoot();
      uVar4 = *(uint *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x5c) + 8);
      iVar3 = (int)uVar4 >> 1;
      if (iVar3 < 0) {
        iVar3 = iVar3 + (uint)((uVar4 & 1) != 0);
      }
      if (x < (float)iVar3) {
        iVar3 = GetDMScriptRoot();
        uVar4 = -*(int *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x5c) + 0xc);
        iVar3 = (int)uVar4 >> 1;
        if (iVar3 < 0) {
          iVar3 = iVar3 + (uint)((uVar4 & 1) != 0);
        }
        if ((float)iVar3 < y) {
          iVar3 = GetDMScriptRoot();
          uVar4 = *(uint *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x5c) + 0xc);
          iVar3 = (int)uVar4 >> 1;
          if (iVar3 < 0) {
            iVar3 = iVar3 + (uint)((uVar4 & 1) != 0);
          }
          if (y < (float)iVar3) {
            iVar3 = GetDMScriptRoot();
            uVar2 = *(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x5c) + 0x24);
            iVar3 = FUN_0073b8dc(uVar2);
            if (-1 < iVar3 + -1) {
              iVar6 = 0;
              do {
                iVar5 = FUN_0073b9f8(uVar2,iVar6);
                fVar1 = *(float *)(iVar5 + 0xa8);
                iVar5 = FUN_0073b9f8(uVar2,iVar6);
                if (*(float *)(*(int *)(iVar5 + 0x44) + 0x1c) - fVar1 / 2.0 <= x) {
                  iVar5 = FUN_0073b9f8(uVar2,iVar6);
                  fVar1 = *(float *)(iVar5 + 0xa8);
                  iVar5 = FUN_0073b9f8(uVar2,iVar6);
                  if (x <= fVar1 / 2.0 + *(float *)(*(int *)(iVar5 + 0x44) + 0x1c)) {
                    iVar5 = FUN_0073b9f8(uVar2,iVar6);
                    fVar1 = *(float *)(iVar5 + 0xa4);
                    iVar5 = FUN_0073b9f8(uVar2,iVar6);
                    if (*(float *)(*(int *)(iVar5 + 0x44) + 0x24) - fVar1 / 2.0 <= y) {
                      iVar5 = FUN_0073b9f8(uVar2,iVar6);
                      fVar1 = *(float *)(iVar5 + 0xa4);
                      iVar5 = FUN_0073b9f8(uVar2,iVar6);
                      if (y <= fVar1 / 2.0 + *(float *)(*(int *)(iVar5 + 0x44) + 0x24)) {
                        iVar3 = GetDMScriptRoot();
                        FUN_007101f8(*(undefined4 *)(iVar3 + 0x4c));
                        FUN_0080ffe0();
                        FUN_0073b9f8(uVar2,iVar6);
                        FUN_0073b660();
                        if ((float10)(float)in_ST0 < in_ST1) {
                          FUN_0073b9f8(uVar2,iVar6);
                          FUN_0073b660();
                          *woffset = (float)in_ST2;
                          return true;
                        }
                        return false;
                      }
                    }
                  }
                }
                iVar6 = iVar6 + 1;
                iVar3 = iVar3 + -1;
              } while (iVar3 != 0);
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
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) == 0) {
    iVar1 = -1;
  }
  else {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_0073b8e4(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x24));
    _System_LStrAsg(iVar1 + 0xa0,name);
    FUN_0073b57c(iVar1);
    FUN_0073ab50(iVar1);
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_0073b8dc(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x24));
    iVar1 = iVar1 + -1;
  }
  return iVar1;
}


// --- WaterFieldDelete  @00603da0  body=40  c=0/2 ---
//   callees: FUN_0073b970, GetDMScriptRoot


/* DWS-native: procedure WaterFieldDelete(const index : Integer) */

void __stdcall WaterFieldDelete(int index)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    FUN_0073b970(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x24),index);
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
  int iVar1;
  int iVar2;
  float10 in_ST0;
  
  iVar1 = GetDMScriptRoot();
  if ((*(int *)(iVar1 + 0x4c) != 0) && (-1 < index)) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_0073b8dc(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x24));
    if (index < iVar1) {
      iVar1 = GetDMScriptRoot();
      iVar2 = FUN_0073b9f8(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x24),index);
      iVar1 = *(int *)(iVar2 + 0x44);
      *minx = *(float *)(iVar1 + 0x1c) - *(float *)(iVar2 + 0xa8) * 0.5;
      *minz = *(float *)(iVar1 + 0x24) - *(float *)(iVar2 + 0xa4) * 0.5;
      *maxx = *minx + *(float *)(iVar2 + 0xa8);
      *maxz = *minz + *(float *)(iVar2 + 0xa4);
      FUN_0073ab78(iVar2);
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
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_0073b8dc(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x24));
    return iVar1;
  }
  return 0;
}


// --- WaterFieldGetIndexByName  @00603c9c  body=45  c=0/2 ---
//   callees: FUN_0073b9a8, GetDMScriptRoot


/* DWS-native: function WaterFieldGetIndexByName(const name : String) : Integer */

int __stdcall WaterFieldGetIndexByName(char *name)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) == 0) {
    iVar1 = -1;
  }
  else {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_0073b9a8(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x24),name);
  }
  return iVar1;
}


// --- WaterFieldGetNameByIndex  @00603ccc  body=98  c=0/5 ---
//   callees: FUN_0073b8dc, FUN_0073b9f8, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function WaterFieldGetNameByIndex(const index : Integer) : String */

char * __stdcall WaterFieldGetNameByIndex(int index)

{
  int iVar1;
  char *pcVar2;
  int in_stack_00000008;
  
  iVar1 = GetDMScriptRoot();
  if ((*(int *)(iVar1 + 0x4c) != 0) && (-1 < in_stack_00000008)) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_0073b8dc(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x24));
    if (in_stack_00000008 < iVar1) {
      iVar1 = GetDMScriptRoot();
      iVar1 = FUN_0073b9f8(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x24),
                           in_stack_00000008);
      pcVar2 = (char *)_System_LStrAsg(index,*(undefined4 *)(iVar1 + 0xa0));
      return pcVar2;
    }
  }
  pcVar2 = (char *)_System_LStrClr(index);
  return pcVar2;
}


// --- WaterFieldGetOffsetY  @0060405c  body=82  c=0/4 ---
//   callees: FUN_0073ab78, FUN_0073b8dc, FUN_0073b9f8, GetDMScriptRoot


/* DWS-native: procedure WaterFieldGetOffsetY(const index : Integer; var offsety : Float) */

void __stdcall WaterFieldGetOffsetY(int index,float *offsety)

{
  int iVar1;
  float10 in_ST0;
  
  iVar1 = GetDMScriptRoot();
  if ((*(int *)(iVar1 + 0x4c) != 0) && (-1 < index)) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_0073b8dc(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x24));
    if (index < iVar1) {
      iVar1 = GetDMScriptRoot();
      FUN_0073b9f8(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x24),index);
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
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if ((*(int *)(iVar1 + 0x4c) != 0) && (-1 < index)) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_0073b8dc(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x24));
    if (index < iVar1) {
      iVar1 = GetDMScriptRoot();
      iVar1 = FUN_0073b9f8(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x24),index);
      iVar1 = *(int *)(iVar1 + 0x44);
      *x = *(float *)(iVar1 + 0x1c);
      *y = *(float *)(iVar1 + 0x20);
      *z = *(float *)(iVar1 + 0x24);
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
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  if ((*(int *)(iVar1 + 0x4c) != 0) && (-1 < index)) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_0073b8dc(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x24));
    if (index < iVar1) {
      iVar1 = GetDMScriptRoot();
      uVar2 = FUN_0073b9f8(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x24),index);
      FUN_0073b57c(uVar2);
      FUN_0073ab50(uVar2);
    }
  }
  return;
}


// --- WaterFieldSetName  @00603edc  body=84  c=0/4 ---
//   callees: FUN_0073b8dc, FUN_0073b9f8, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure WaterFieldSetName(const index : Integer; const name : String) */

void __stdcall WaterFieldSetName(int index,char *name)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if ((*(int *)(iVar1 + 0x4c) != 0) && (-1 < index)) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_0073b8dc(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x24));
    if (index < iVar1) {
      iVar1 = GetDMScriptRoot();
      iVar1 = FUN_0073b9f8(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x24),index);
      _System_LStrAsg(iVar1 + 0xa0,name);
    }
  }
  return;
}


// --- WaterFieldSetOffsetY  @0060400c  body=79  c=0/4 ---
//   callees: FUN_0073ab50, FUN_0073b8dc, FUN_0073b9f8, GetDMScriptRoot


/* DWS-native: procedure WaterFieldSetOffsetY(const index : Integer; const offsety : Float) */

void __stdcall WaterFieldSetOffsetY(int index,float offsety)

{
  int iVar1;
  undefined4 extraout_ECX;
  
  iVar1 = GetDMScriptRoot();
  if ((*(int *)(iVar1 + 0x4c) != 0) && (-1 < index)) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_0073b8dc(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x24));
    if (index < iVar1) {
      iVar1 = GetDMScriptRoot();
      FUN_0073b9f8(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x24),index,
                   extraout_ECX,offsety);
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
  int iVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 extraout_ECX_01;
  
  iVar1 = GetDMScriptRoot();
  if ((*(int *)(iVar1 + 0x4c) != 0) && (-1 < index)) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_0073b8dc(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x24));
    if (index < iVar1) {
      iVar1 = GetDMScriptRoot();
      iVar1 = FUN_0073b9f8(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x24),index);
      FUN_00890d34(*(undefined4 *)(iVar1 + 0x44),0,extraout_ECX,x);
      FUN_00890d34(*(undefined4 *)(iVar1 + 0x44),1,extraout_ECX_00,y);
      FUN_00890d34(*(undefined4 *)(iVar1 + 0x44),2,extraout_ECX_01,z);
    }
  }
  return;
}


// --- WaterFieldsClear  @00603c58  body=31  c=0/2 ---
//   callees: FUN_0073b8ac, GetDMScriptRoot


/* DWS-native: procedure WaterFieldsClear() */

void __stdcall WaterFieldsClear(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    FUN_0073b8ac(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x24));
  }
  return;
}


