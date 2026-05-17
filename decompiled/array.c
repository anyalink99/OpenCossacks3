// =============================================================== //
// Bucket: array
// Functions: 24
// =============================================================== //
//
// Table of contents:
//   ArrayAffineVectorClear                                       @ 006c355c  body=14, callers=0
//   ArrayAffineVectorDeleteByIndex                               @ 006c35b4  body=44, callers=0
//   ArrayAffineVectorDeleteByRange                               @ 006c356c  body=70, callers=0
//   ArrayAffineVectorGetCount                                    @ 006c3550  body=12, callers=0
//   ArrayAffineVectorGetValueByIndex                             @ 006c34a8  body=76, callers=0
//   ArrayAffineVectorPop                                         @ 006c342c  body=52, callers=0
//   ArrayAffineVectorPush                                        @ 006c33fc  body=47, callers=0
//   ArrayAffineVectorSetCount                                    @ 006c3538  body=23, callers=0
//   ArrayAffineVectorSetValueByIndex                             @ 006c3460  body=71, callers=0
//   ArrayAffineVectorSwap                                        @ 006c34f4  body=68, callers=0
//   ArrayClear                                                   @ 006c373c  body=14, callers=0
//   ArrayDeleteItemByIndex                                       @ 006c3798  body=44, callers=0
//   ArrayDeleteItemsByRange                                      @ 006c374c  body=74, callers=0
//   ArrayFlip                                                    @ 006c37c4  body=139, callers=0
//   ArrayGetCount                                                @ 006c3730  body=12, callers=0
//   ArrayGetIndexByValue                                         @ 006c3668  body=23, callers=0
//   ArrayGetValueByIndex                                         @ 006c3638  body=48, callers=0
//   ArrayPopValue                                                @ 006c35f8  body=14, callers=0
//   ArrayPushValue                                               @ 006c35e0  body=23, callers=0
//   ArraySetCount                                                @ 006c36dc  body=83, callers=0
//   ArraySetDirectCount                                          @ 006c36c4  body=23, callers=0
//   ArraySetValueByIndex                                         @ 006c3608  body=47, callers=0
//   ArraySort                                                    @ 006c3850  body=357, callers=0
//   ArraySwapValues                                              @ 006c3680  body=68, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006c355c
// name:      ArrayAffineVectorClear
// signature: DWS-native: procedure ArrayAffineVectorClear()
// body_size: 14
// callers (0): (none)
// callees (2): FUN_004a96c4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ArrayAffineVectorClear() */

void __stdcall ArrayAffineVectorClear(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_004a96c4(*(undefined4 *)(iVar1 + 0x58));
  return;
}


// ====================================================================== //
// addr:      006c35b4
// name:      ArrayAffineVectorDeleteByIndex
// signature: DWS-native: procedure ArrayAffineVectorDeleteByIndex(index: Integer)
// body_size: 44
// callers (0): (none)
// callees (2): FUN_004a96e8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ArrayAffineVectorDeleteByIndex(index: Integer) */

void __stdcall ArrayAffineVectorDeleteByIndex(int index)

{
  int iVar1;
  
  if (-1 < index) {
    iVar1 = GetDMScriptRoot();
    if (index < *(int *)(*(int *)(iVar1 + 0x58) + 8)) {
      iVar1 = GetDMScriptRoot();
      FUN_004a96e8(*(undefined4 *)(iVar1 + 0x58),index);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006c356c
// name:      ArrayAffineVectorDeleteByRange
// signature: DWS-native: procedure ArrayAffineVectorDeleteByRange(index0, index1: Integer)
// body_size: 70
// callers (0): (none)
// callees (2): FUN_004a9728, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ArrayAffineVectorDeleteByRange(index0, index1: Integer) */

void __stdcall ArrayAffineVectorDeleteByRange(int index0,int index1)

{
  int iVar1;
  
  if (-1 < index0) {
    iVar1 = GetDMScriptRoot();
    if ((index0 < *(int *)(*(int *)(iVar1 + 0x58) + 8)) && (-1 < index1)) {
      iVar1 = GetDMScriptRoot();
      if (index1 < *(int *)(*(int *)(iVar1 + 0x58) + 8)) {
        iVar1 = GetDMScriptRoot();
        FUN_004a9728(*(undefined4 *)(iVar1 + 0x58),index0,index1 - index0);
      }
    }
  }
  return;
}


// ====================================================================== //
// addr:      006c3550
// name:      ArrayAffineVectorGetCount
// signature: DWS-native: function ArrayAffineVectorGetCount(): Integer
// body_size: 12
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ArrayAffineVectorGetCount(): Integer */

int __stdcall ArrayAffineVectorGetCount(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(iVar1 + 0x58) + 8);
}


// ====================================================================== //
// addr:      006c34a8
// name:      ArrayAffineVectorGetValueByIndex
// signature: DWS-native: procedure ArrayAffineVectorGetValueByIndex(index: Integer; var x: Float; var y: Float; var z: Float)
// body_size: 76
// callers (0): (none)
// callees (2): FUN_004a9d98, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ArrayAffineVectorGetValueByIndex(index: Integer; var x: Float; var y:
   Float; var z: Float) */

void __stdcall ArrayAffineVectorGetValueByIndex(int index,float *x,float *y,float *z)

{
  int iVar1;
  float local_10;
  float local_c;
  float local_8;
  
  if (-1 < index) {
    iVar1 = GetDMScriptRoot();
    if (index < *(int *)(*(int *)(iVar1 + 0x58) + 8)) {
      iVar1 = GetDMScriptRoot();
      FUN_004a9d98(*(undefined4 *)(iVar1 + 0x58),index,&local_10);
      *x = local_10;
      *y = local_c;
      *z = local_8;
    }
  }
  return;
}


// ====================================================================== //
// addr:      006c342c
// name:      ArrayAffineVectorPop
// signature: DWS-native: procedure ArrayAffineVectorPop(var x: Float; var y: Float; var z: Float)
// body_size: 52
// callers (0): (none)
// callees (2): FUN_004a9ea0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ArrayAffineVectorPop(var x: Float; var y: Float; var z: Float) */

void __stdcall ArrayAffineVectorPop(float *x,float *y,float *z)

{
  int iVar1;
  float local_10;
  float local_c;
  float local_8;
  
  iVar1 = GetDMScriptRoot();
  FUN_004a9ea0(*(undefined4 *)(iVar1 + 0x58),&local_10);
  *x = local_10;
  *y = local_c;
  *z = local_8;
  return;
}


// ====================================================================== //
// addr:      006c33fc
// name:      ArrayAffineVectorPush
// signature: DWS-native: procedure ArrayAffineVectorPush(x, y, z: Float)
// body_size: 47
// callers (0): (none)
// callees (3): FUN_004a2144, FUN_004a9e98, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ArrayAffineVectorPush(x, y, z: Float) */

void __stdcall ArrayAffineVectorPush(float x,float y,float z)

{
  int iVar1;
  undefined4 in_ECX;
  undefined4 in_EDX;
  undefined1 *puVar2;
  undefined1 local_10 [12];
  
  FUN_004a2144(local_10,in_EDX,in_ECX,z,y,x);
  puVar2 = local_10;
  iVar1 = GetDMScriptRoot();
  FUN_004a9e98(*(undefined4 *)(iVar1 + 0x58),puVar2);
  return;
}


// ====================================================================== //
// addr:      006c3538
// name:      ArrayAffineVectorSetCount
// signature: DWS-native: procedure ArrayAffineVectorSetCount(count: Integer)
// body_size: 23
// callers (0): (none)
// callees (2): FUN_004a95b4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ArrayAffineVectorSetCount(count: Integer) */

void __stdcall ArrayAffineVectorSetCount(int count)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_004a95b4(*(undefined4 *)(iVar1 + 0x58),count);
  return;
}


// ====================================================================== //
// addr:      006c3460
// name:      ArrayAffineVectorSetValueByIndex
// signature: DWS-native: procedure ArrayAffineVectorSetValueByIndex(index: Integer; x, y, z: Float)
// body_size: 71
// callers (0): (none)
// callees (3): FUN_004a2144, FUN_004a9e64, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ArrayAffineVectorSetValueByIndex(index: Integer; x, y, z: Float) */

void __stdcall ArrayAffineVectorSetValueByIndex(int index,float x,float y,float z)

{
  int iVar1;
  undefined1 local_10 [12];
  
  if (-1 < index) {
    iVar1 = GetDMScriptRoot();
    if (index < *(int *)(*(int *)(iVar1 + 0x58) + 8)) {
      FUN_004a2144(local_10);
      iVar1 = GetDMScriptRoot();
      FUN_004a9e64(*(undefined4 *)(iVar1 + 0x58),index,local_10);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006c34f4
// name:      ArrayAffineVectorSwap
// signature: DWS-native: procedure ArrayAffineVectorSwap(index0, index1: Integer)
// body_size: 68
// callers (0): (none)
// callees (2): FUN_004a9770, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ArrayAffineVectorSwap(index0, index1: Integer) */

void __stdcall ArrayAffineVectorSwap(int index0,int index1)

{
  int iVar1;
  
  if (-1 < index0) {
    iVar1 = GetDMScriptRoot();
    if ((index0 < *(int *)(*(int *)(iVar1 + 0x58) + 8)) && (-1 < index1)) {
      iVar1 = GetDMScriptRoot();
      if (index1 < *(int *)(*(int *)(iVar1 + 0x58) + 8)) {
        iVar1 = GetDMScriptRoot();
        FUN_004a9770(*(undefined4 *)(iVar1 + 0x58),index0,index1);
      }
    }
  }
  return;
}


// ====================================================================== //
// addr:      006c373c
// name:      ArrayClear
// signature: DWS-native: procedure ArrayClear()
// body_size: 14
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ArrayClear() */

void __stdcall ArrayClear(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  (**(code **)(**(int **)(iVar1 + 0x54) + 0x48))();
  return;
}


// ====================================================================== //
// addr:      006c3798
// name:      ArrayDeleteItemByIndex
// signature: DWS-native: procedure ArrayDeleteItemByIndex(index: Integer)
// body_size: 44
// callers (0): (none)
// callees (2): FUN_0089de54, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ArrayDeleteItemByIndex(index: Integer) */

void __stdcall ArrayDeleteItemByIndex(int index)

{
  int iVar1;
  
  if (-1 < index) {
    iVar1 = GetDMScriptRoot();
    if (index < *(int *)(*(int *)(iVar1 + 0x54) + 0xc)) {
      iVar1 = GetDMScriptRoot();
      FUN_0089de54(*(undefined4 *)(iVar1 + 0x54),index);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006c374c
// name:      ArrayDeleteItemsByRange
// signature: DWS-native: procedure ArrayDeleteItemsByRange(index1: Integer; index2: Integer)
// body_size: 74
// callers (0): (none)
// callees (2): FUN_0089de84, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ArrayDeleteItemsByRange(index1: Integer; index2: Integer) */

void __stdcall ArrayDeleteItemsByRange(int index1,int index2)

{
  int iVar1;
  
  if (-1 < index1) {
    iVar1 = GetDMScriptRoot();
    if ((index1 < *(int *)(*(int *)(iVar1 + 0x54) + 0xc)) && (-1 < index2)) {
      iVar1 = GetDMScriptRoot();
      if ((index2 < *(int *)(*(int *)(iVar1 + 0x54) + 0xc)) && (index1 < index2)) {
        iVar1 = GetDMScriptRoot();
        FUN_0089de84(*(undefined4 *)(iVar1 + 0x54),index1,index2 - index1);
      }
    }
  }
  return;
}


// ====================================================================== //
// addr:      006c37c4
// name:      ArrayFlip
// signature: DWS-native: procedure ArrayFlip()
// body_size: 139
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ArrayFlip() */

void __stdcall ArrayFlip(void)

{
  uint uVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  
  iVar3 = GetDMScriptRoot();
  if (0 < *(int *)(*(int *)(iVar3 + 0x54) + 0xc)) {
    iVar3 = GetDMScriptRoot();
    uVar1 = *(uint *)(*(int *)(iVar3 + 0x54) + 0xc);
    iVar3 = (int)uVar1 >> 1;
    if (iVar3 < 0) {
      iVar3 = iVar3 + (uint)((uVar1 & 1) != 0);
    }
    iVar3 = iVar3 + -1;
    if (-1 < iVar3) {
      do {
        iVar4 = GetDMScriptRoot();
        iVar4 = *(int *)(*(int *)(iVar4 + 0x54) + 0xc);
        iVar5 = GetDMScriptRoot();
        uVar2 = *(undefined4 *)(*(int *)(*(int *)(iVar5 + 0x54) + 8) + ((iVar4 + -1) - iVar3) * 4);
        iVar4 = GetDMScriptRoot();
        iVar4 = *(int *)(*(int *)(iVar4 + 0x54) + 0xc);
        iVar5 = GetDMScriptRoot();
        iVar5 = *(int *)(*(int *)(iVar5 + 0x54) + 8);
        iVar6 = GetDMScriptRoot();
        *(undefined4 *)(iVar5 + ((iVar4 + -1) - iVar3) * 4) =
             *(undefined4 *)(*(int *)(*(int *)(iVar6 + 0x54) + 8) + iVar3 * 4);
        iVar4 = GetDMScriptRoot();
        *(undefined4 *)(*(int *)(*(int *)(iVar4 + 0x54) + 8) + iVar3 * 4) = uVar2;
        iVar3 = iVar3 + -1;
      } while (iVar3 != -1);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006c3730
// name:      ArrayGetCount
// signature: DWS-native: function ArrayGetCount(): Integer
// body_size: 12
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ArrayGetCount(): Integer */

int __stdcall ArrayGetCount(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(iVar1 + 0x54) + 0xc);
}


// ====================================================================== //
// addr:      006c3668
// name:      ArrayGetIndexByValue
// signature: DWS-native: function ArrayGetIndexByValue(value: Integer): Integer
// body_size: 23
// callers (0): (none)
// callees (2): FUN_0089df38, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ArrayGetIndexByValue(value: Integer): Integer */

int __stdcall ArrayGetIndexByValue(int value)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0089df38(*(undefined4 *)(iVar1 + 0x54),value);
  return iVar1;
}


// ====================================================================== //
// addr:      006c3638
// name:      ArrayGetValueByIndex
// signature: DWS-native: function ArrayGetValueByIndex(index: Integer): Integer
// body_size: 48
// callers (0): (none)
// callees (2): FUN_0089df30, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ArrayGetValueByIndex(index: Integer): Integer */

int __stdcall ArrayGetValueByIndex(int index)

{
  int iVar1;
  
  if ((-1 < index) && (iVar1 = GetDMScriptRoot(), index < *(int *)(*(int *)(iVar1 + 0x54) + 0xc))) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_0089df30(*(undefined4 *)(iVar1 + 0x54),index);
    return iVar1;
  }
  return 0;
}


// ====================================================================== //
// addr:      006c35f8
// name:      ArrayPopValue
// signature: DWS-native: function ArrayPopValue(): Integer
// body_size: 14
// callers (0): (none)
// callees (2): FUN_0089e560, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ArrayPopValue(): Integer */

int __stdcall ArrayPopValue(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0089e560(*(undefined4 *)(iVar1 + 0x54));
  return iVar1;
}


// ====================================================================== //
// addr:      006c35e0
// name:      ArrayPushValue
// signature: DWS-native: procedure ArrayPushValue(value: Integer)
// body_size: 23
// callers (0): (none)
// callees (2): FUN_0089e558, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ArrayPushValue(value: Integer) */

void __stdcall ArrayPushValue(int value)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_0089e558(*(undefined4 *)(iVar1 + 0x54),value);
  return;
}


// ====================================================================== //
// addr:      006c36dc
// name:      ArraySetCount
// signature: DWS-native: procedure ArraySetCount(count: Integer)
// body_size: 83
// callers (0): (none)
// callees (3): FUN_0089ddbc, FUN_0089de84, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ArraySetCount(count: Integer) */

void __stdcall ArraySetCount(int count)

{
  int iVar1;
  int iVar2;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(iVar1 + 0x54) + 0xc) < count) {
    iVar1 = GetDMScriptRoot();
    iVar1 = *(int *)(*(int *)(iVar1 + 0x54) + 0xc);
    iVar2 = GetDMScriptRoot();
    FUN_0089ddbc(*(undefined4 *)(iVar2 + 0x54),count - iVar1);
  }
  else {
    iVar1 = GetDMScriptRoot();
    iVar1 = *(int *)(*(int *)(iVar1 + 0x54) + 0xc);
    iVar2 = GetDMScriptRoot();
    FUN_0089de84(*(undefined4 *)(iVar2 + 0x54),count,iVar1 - count);
  }
  return;
}


// ====================================================================== //
// addr:      006c36c4
// name:      ArraySetDirectCount
// signature: DWS-native: procedure ArraySetDirectCount(count: Integer)
// body_size: 23
// callers (0): (none)
// callees (2): FUN_0089e0f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ArraySetDirectCount(count: Integer) */

void __stdcall ArraySetDirectCount(int count)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_0089e0f0(*(undefined4 *)(iVar1 + 0x54),count);
  return;
}


// ====================================================================== //
// addr:      006c3608
// name:      ArraySetValueByIndex
// signature: DWS-native: procedure ArraySetValueByIndex(index: Integer; value: Integer)
// body_size: 47
// callers (0): (none)
// callees (2): FUN_0089e030, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ArraySetValueByIndex(index: Integer; value: Integer) */

void __stdcall ArraySetValueByIndex(int index,int value)

{
  int iVar1;
  
  if (-1 < index) {
    iVar1 = GetDMScriptRoot();
    if (index < *(int *)(*(int *)(iVar1 + 0x54) + 0xc)) {
      iVar1 = GetDMScriptRoot();
      FUN_0089e030(*(undefined4 *)(iVar1 + 0x54),index,value);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006c3850
// name:      ArraySort
// signature: DWS-native: procedure ArraySort(grow: Boolean)
// body_size: 357
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ArraySort(grow: Boolean) */

void __stdcall ArraySort(bool grow)

{
  undefined4 uVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  undefined4 local_c;
  
  iVar3 = GetDMScriptRoot();
  if (0 < *(int *)(*(int *)(iVar3 + 0x54) + 0xc)) {
    if (grow) {
      iVar3 = GetDMScriptRoot();
      local_c = *(int *)(*(int *)(iVar3 + 0x54) + 0xc);
      if (-1 < local_c + -2) {
        local_c = local_c + -1;
        iVar3 = 0;
        do {
          iVar7 = iVar3 + 1;
          iVar4 = GetDMScriptRoot();
          iVar4 = *(int *)(*(int *)(iVar4 + 0x54) + 0xc) + -1;
          if (iVar7 <= iVar4) {
            iVar4 = (iVar4 - iVar7) + 1;
            do {
              iVar5 = GetDMScriptRoot();
              iVar5 = *(int *)(*(int *)(*(int *)(iVar5 + 0x54) + 8) + iVar3 * 4);
              iVar6 = GetDMScriptRoot();
              if (iVar5 < *(int *)(*(int *)(*(int *)(iVar6 + 0x54) + 8) + iVar7 * 4)) {
                iVar5 = GetDMScriptRoot();
                uVar1 = *(undefined4 *)(*(int *)(*(int *)(iVar5 + 0x54) + 8) + iVar3 * 4);
                iVar5 = GetDMScriptRoot();
                uVar2 = *(undefined4 *)(*(int *)(*(int *)(iVar5 + 0x54) + 8) + iVar7 * 4);
                iVar5 = GetDMScriptRoot();
                *(undefined4 *)(*(int *)(*(int *)(iVar5 + 0x54) + 8) + iVar3 * 4) = uVar2;
                iVar5 = GetDMScriptRoot();
                *(undefined4 *)(*(int *)(*(int *)(iVar5 + 0x54) + 8) + iVar7 * 4) = uVar1;
              }
              iVar7 = iVar7 + 1;
              iVar4 = iVar4 + -1;
            } while (iVar4 != 0);
          }
          iVar3 = iVar3 + 1;
          local_c = local_c + -1;
        } while (local_c != 0);
      }
    }
    else {
      iVar3 = GetDMScriptRoot();
      local_c = *(int *)(*(int *)(iVar3 + 0x54) + 0xc);
      if (-1 < local_c + -2) {
        local_c = local_c + -1;
        iVar3 = 0;
        do {
          iVar7 = iVar3 + 1;
          iVar4 = GetDMScriptRoot();
          iVar4 = *(int *)(*(int *)(iVar4 + 0x54) + 0xc) + -1;
          if (iVar7 <= iVar4) {
            iVar4 = (iVar4 - iVar7) + 1;
            do {
              iVar5 = GetDMScriptRoot();
              iVar5 = *(int *)(*(int *)(*(int *)(iVar5 + 0x54) + 8) + iVar3 * 4);
              iVar6 = GetDMScriptRoot();
              if (*(int *)(*(int *)(*(int *)(iVar6 + 0x54) + 8) + iVar7 * 4) < iVar5) {
                iVar5 = GetDMScriptRoot();
                uVar1 = *(undefined4 *)(*(int *)(*(int *)(iVar5 + 0x54) + 8) + iVar3 * 4);
                iVar5 = GetDMScriptRoot();
                uVar2 = *(undefined4 *)(*(int *)(*(int *)(iVar5 + 0x54) + 8) + iVar7 * 4);
                iVar5 = GetDMScriptRoot();
                *(undefined4 *)(*(int *)(*(int *)(iVar5 + 0x54) + 8) + iVar3 * 4) = uVar2;
                iVar5 = GetDMScriptRoot();
                *(undefined4 *)(*(int *)(*(int *)(iVar5 + 0x54) + 8) + iVar7 * 4) = uVar1;
              }
              iVar7 = iVar7 + 1;
              iVar4 = iVar4 + -1;
            } while (iVar4 != 0);
          }
          iVar3 = iVar3 + 1;
          local_c = local_c + -1;
        } while (local_c != 0);
      }
    }
  }
  return;
}


// ====================================================================== //
// addr:      006c3680
// name:      ArraySwapValues
// signature: DWS-native: procedure ArraySwapValues(index1: Integer; index2: Integer)
// body_size: 68
// callers (0): (none)
// callees (2): FUN_0089dec0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ArraySwapValues(index1: Integer; index2: Integer) */

void __stdcall ArraySwapValues(int index1,int index2)

{
  int iVar1;
  
  if (-1 < index1) {
    iVar1 = GetDMScriptRoot();
    if ((index1 < *(int *)(*(int *)(iVar1 + 0x54) + 0xc)) && (-1 < index2)) {
      iVar1 = GetDMScriptRoot();
      if (index2 < *(int *)(*(int *)(iVar1 + 0x54) + 0xc)) {
        iVar1 = GetDMScriptRoot();
        FUN_0089dec0(*(undefined4 *)(iVar1 + 0x54),index1,index2);
      }
    }
  }
  return;
}


