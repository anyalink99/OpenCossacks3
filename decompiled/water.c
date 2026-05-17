// =============================================================== //
// Bucket: water
// Functions: 15
// =============================================================== //
//
// Table of contents:
//   GetWater                                                     @ 006b1df8  body=587, callers=0
//   GetWaterExt                                                  @ 006b2048  body=565, callers=0
//   WaterFieldAdd                                                @ 00603d30  body=109, callers=0
//   WaterFieldDelete                                             @ 00603da0  body=40, callers=0
//   WaterFieldGetCoord                                           @ 00603e30  body=167, callers=0
//   WaterFieldGetCount                                           @ 00603c78  body=34, callers=0
//   WaterFieldGetIndexByName                                     @ 00603c9c  body=45, callers=0
//   WaterFieldGetNameByIndex                                     @ 00603ccc  body=98, callers=0
//   WaterFieldGetOffsetY                                         @ 0060405c  body=82, callers=0
//   WaterFieldGetPosition                                        @ 00603fa8  body=98, callers=0
//   WaterFieldSetCoord                                           @ 00603dc8  body=102, callers=0
//   WaterFieldSetName                                            @ 00603edc  body=84, callers=0
//   WaterFieldSetOffsetY                                         @ 0060400c  body=79, callers=0
//   WaterFieldSetPosition                                        @ 00603f30  body=118, callers=0
//   WaterFieldsClear                                             @ 00603c58  body=31, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006b1df8
// name:      GetWater
// signature: DWS-native: function GetWater(const i, j: Integer): Boolean
// body_size: 587
// callers (0): (none)
// callees (6): FUN_007101f8, FUN_0073b660, FUN_0073b8dc, FUN_0073b9f8, FUN_0082edcc, GetDMScriptRoot
// ====================================================================== //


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


// ====================================================================== //
// addr:      006b2048
// name:      GetWaterExt
// signature: DWS-native: function GetWaterExt(const x, y: Float; var woffset: Float): Boolean
// body_size: 565
// callers (0): (none)
// callees (6): FUN_007101f8, FUN_0073b660, FUN_0073b8dc, FUN_0073b9f8, FUN_0080ffe0, GetDMScriptRoot
// ====================================================================== //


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


// ====================================================================== //
// addr:      00603d30
// name:      WaterFieldAdd
// signature: DWS-native: function WaterFieldAdd(const name : String; const tx, tz, bx, bz, offsety : Float) : Integer
// body_size: 109
// callers (0): (none)
// callees (6): FUN_00405454, FUN_0073ab50, FUN_0073b57c, FUN_0073b8dc, FUN_0073b8e4, GetDMScriptRoot
// ====================================================================== //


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
    FUN_00405454(iVar1 + 0xa0,name);
    FUN_0073b57c(iVar1);
    FUN_0073ab50(iVar1);
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_0073b8dc(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x24));
    iVar1 = iVar1 + -1;
  }
  return iVar1;
}


// ====================================================================== //
// addr:      00603da0
// name:      WaterFieldDelete
// signature: DWS-native: procedure WaterFieldDelete(const index : Integer)
// body_size: 40
// callers (0): (none)
// callees (2): FUN_0073b970, GetDMScriptRoot
// ====================================================================== //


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


// ====================================================================== //
// addr:      00603e30
// name:      WaterFieldGetCoord
// signature: DWS-native: procedure WaterFieldGetCoord(const index : Integer; var minx : Float; var minz : Float; var maxx : Float; var maxz : Float; var offsety : Float)
// body_size: 167
// callers (0): (none)
// callees (4): FUN_0073ab78, FUN_0073b8dc, FUN_0073b9f8, GetDMScriptRoot
// ====================================================================== //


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


// ====================================================================== //
// addr:      00603c78
// name:      WaterFieldGetCount
// signature: DWS-native: function WaterFieldGetCount : Integer
// body_size: 34
// callers (0): (none)
// callees (2): FUN_0073b8dc, GetDMScriptRoot
// ====================================================================== //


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


// ====================================================================== //
// addr:      00603c9c
// name:      WaterFieldGetIndexByName
// signature: DWS-native: function WaterFieldGetIndexByName(const name : String) : Integer
// body_size: 45
// callers (0): (none)
// callees (2): FUN_0073b9a8, GetDMScriptRoot
// ====================================================================== //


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


// ====================================================================== //
// addr:      00603ccc
// name:      WaterFieldGetNameByIndex
// signature: DWS-native: function WaterFieldGetNameByIndex(const index : Integer) : String
// body_size: 98
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_0073b8dc, FUN_0073b9f8, GetDMScriptRoot
// ====================================================================== //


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
      pcVar2 = (char *)FUN_00405454(index,*(undefined4 *)(iVar1 + 0xa0));
      return pcVar2;
    }
  }
  pcVar2 = (char *)FUN_00405400(index);
  return pcVar2;
}


// ====================================================================== //
// addr:      0060405c
// name:      WaterFieldGetOffsetY
// signature: DWS-native: procedure WaterFieldGetOffsetY(const index : Integer; var offsety : Float)
// body_size: 82
// callers (0): (none)
// callees (4): FUN_0073ab78, FUN_0073b8dc, FUN_0073b9f8, GetDMScriptRoot
// ====================================================================== //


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


// ====================================================================== //
// addr:      00603fa8
// name:      WaterFieldGetPosition
// signature: DWS-native: procedure WaterFieldGetPosition(const index : Integer; var x : Float; var y : Float; var z : Float)
// body_size: 98
// callers (0): (none)
// callees (3): FUN_0073b8dc, FUN_0073b9f8, GetDMScriptRoot
// ====================================================================== //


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


// ====================================================================== //
// addr:      00603dc8
// name:      WaterFieldSetCoord
// signature: DWS-native: procedure WaterFieldSetCoord(const index : Integer; const tx, tz, bx, bz, offsety : Float)
// body_size: 102
// callers (0): (none)
// callees (5): FUN_0073ab50, FUN_0073b57c, FUN_0073b8dc, FUN_0073b9f8, GetDMScriptRoot
// ====================================================================== //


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


// ====================================================================== //
// addr:      00603edc
// name:      WaterFieldSetName
// signature: DWS-native: procedure WaterFieldSetName(const index : Integer; const name : String)
// body_size: 84
// callers (0): (none)
// callees (4): FUN_00405454, FUN_0073b8dc, FUN_0073b9f8, GetDMScriptRoot
// ====================================================================== //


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
      FUN_00405454(iVar1 + 0xa0,name);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0060400c
// name:      WaterFieldSetOffsetY
// signature: DWS-native: procedure WaterFieldSetOffsetY(const index : Integer; const offsety : Float)
// body_size: 79
// callers (0): (none)
// callees (4): FUN_0073ab50, FUN_0073b8dc, FUN_0073b9f8, GetDMScriptRoot
// ====================================================================== //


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


// ====================================================================== //
// addr:      00603f30
// name:      WaterFieldSetPosition
// signature: DWS-native: procedure WaterFieldSetPosition(const index : Integer; const x, y, z : Float)
// body_size: 118
// callers (0): (none)
// callees (4): FUN_0073b8dc, FUN_0073b9f8, FUN_00890d34, GetDMScriptRoot
// ====================================================================== //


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


// ====================================================================== //
// addr:      00603c58
// name:      WaterFieldsClear
// signature: DWS-native: procedure WaterFieldsClear()
// body_size: 31
// callers (0): (none)
// callees (2): FUN_0073b8ac, GetDMScriptRoot
// ====================================================================== //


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


