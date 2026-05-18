// =============================================================== //
// Bucket: array
// Functions: 24
// =============================================================== //
//
// Table of contents:
//   ArrayAffineVectorClear                                       @ 006c355c  body=14, c=0/2
//   ArrayAffineVectorDeleteByIndex                               @ 006c35b4  body=44, c=0/2
//   ArrayAffineVectorDeleteByRange                               @ 006c356c  body=70, c=0/2
//   ArrayAffineVectorGetCount                                    @ 006c3550  body=12, c=0/1
//   ArrayAffineVectorGetValueByIndex                             @ 006c34a8  body=76, c=0/2
//   ArrayAffineVectorPop                                         @ 006c342c  body=52, c=0/2
//   ArrayAffineVectorPush                                        @ 006c33fc  body=47, c=0/3
//   ArrayAffineVectorSetCount                                    @ 006c3538  body=23, c=0/2
//   ArrayAffineVectorSetValueByIndex                             @ 006c3460  body=71, c=0/3
//   ArrayAffineVectorSwap                                        @ 006c34f4  body=68, c=0/2
//   ArrayClear                                                   @ 006c373c  body=14, c=0/1
//   ArrayDeleteItemByIndex                                       @ 006c3798  body=44, c=0/2
//   ArrayDeleteItemsByRange                                      @ 006c374c  body=74, c=0/2
//   ArrayFlip                                                    @ 006c37c4  body=139, c=0/1
//   ArrayGetCount                                                @ 006c3730  body=12, c=0/1
//   ArrayGetIndexByValue                                         @ 006c3668  body=23, c=0/2
//   ArrayGetValueByIndex                                         @ 006c3638  body=48, c=0/2
//   ArrayPopValue                                                @ 006c35f8  body=14, c=0/2
//   ArrayPushValue                                               @ 006c35e0  body=23, c=0/2
//   ArraySetCount                                                @ 006c36dc  body=83, c=0/3
//   ArraySetDirectCount                                          @ 006c36c4  body=23, c=0/2
//   ArraySetValueByIndex                                         @ 006c3608  body=47, c=0/2
//   ArraySort                                                    @ 006c3850  body=357, c=0/1
//   ArraySwapValues                                              @ 006c3680  body=68, c=0/2
//
// =============================================================== //

// --- ArrayAffineVectorClear  @006c355c  body=14  c=0/2 ---
//   callees: FUN_004a96c4, GetDMScriptRoot


/* DWS-native: procedure ArrayAffineVectorClear() */

void __stdcall ArrayAffineVectorClear(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  FUN_004a96c4(*(undefined4 *)(puVar1 + 0x58));
  return;
}


// --- ArrayAffineVectorDeleteByIndex  @006c35b4  body=44  c=0/2 ---
//   callees: FUN_004a96e8, GetDMScriptRoot


/* DWS-native: procedure ArrayAffineVectorDeleteByIndex(index: Integer) */

void __stdcall ArrayAffineVectorDeleteByIndex(int index)

{
  undefined *puVar1;
  
  if (-1 < index) {
    puVar1 = GetDMScriptRoot();
    if (index < *(int *)(*(int *)(puVar1 + 0x58) + 8)) {
      puVar1 = GetDMScriptRoot();
      FUN_004a96e8(*(undefined4 *)(puVar1 + 0x58),index);
    }
  }
  return;
}


// --- ArrayAffineVectorDeleteByRange  @006c356c  body=70  c=0/2 ---
//   callees: FUN_004a9728, GetDMScriptRoot


/* DWS-native: procedure ArrayAffineVectorDeleteByRange(index0, index1: Integer) */

void __stdcall ArrayAffineVectorDeleteByRange(int index0,int index1)

{
  undefined *puVar1;
  
  if (-1 < index0) {
    puVar1 = GetDMScriptRoot();
    if ((index0 < *(int *)(*(int *)(puVar1 + 0x58) + 8)) && (-1 < index1)) {
      puVar1 = GetDMScriptRoot();
      if (index1 < *(int *)(*(int *)(puVar1 + 0x58) + 8)) {
        puVar1 = GetDMScriptRoot();
        FUN_004a9728(*(undefined4 *)(puVar1 + 0x58),index0,index1 - index0);
      }
    }
  }
  return;
}


// --- ArrayAffineVectorGetCount  @006c3550  body=12  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function ArrayAffineVectorGetCount(): Integer */

int __stdcall ArrayAffineVectorGetCount(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(puVar1 + 0x58) + 8);
}


// --- ArrayAffineVectorGetValueByIndex  @006c34a8  body=76  c=0/2 ---
//   callees: FUN_004a9d98, GetDMScriptRoot


/* DWS-native: procedure ArrayAffineVectorGetValueByIndex(index: Integer; var x: Float; var y:
   Float; var z: Float) */

void __stdcall ArrayAffineVectorGetValueByIndex(int index,float *x,float *y,float *z)

{
  undefined *puVar1;
  float local_10;
  float local_c;
  float local_8;
  
  if (-1 < index) {
    puVar1 = GetDMScriptRoot();
    if (index < *(int *)(*(int *)(puVar1 + 0x58) + 8)) {
      puVar1 = GetDMScriptRoot();
      FUN_004a9d98(*(undefined4 *)(puVar1 + 0x58),index,&local_10);
      *x = local_10;
      *y = local_c;
      *z = local_8;
    }
  }
  return;
}


// --- ArrayAffineVectorPop  @006c342c  body=52  c=0/2 ---
//   callees: FUN_004a9ea0, GetDMScriptRoot


/* DWS-native: procedure ArrayAffineVectorPop(var x: Float; var y: Float; var z: Float) */

void __stdcall ArrayAffineVectorPop(float *x,float *y,float *z)

{
  undefined *puVar1;
  float local_10;
  float local_c;
  float local_8;
  
  puVar1 = GetDMScriptRoot();
  FUN_004a9ea0(*(undefined4 *)(puVar1 + 0x58),&local_10);
  *x = local_10;
  *y = local_c;
  *z = local_8;
  return;
}


// --- ArrayAffineVectorPush  @006c33fc  body=47  c=0/3 ---
//   callees: FUN_004a2144, FUN_004a9e98, GetDMScriptRoot


/* DWS-native: procedure ArrayAffineVectorPush(x, y, z: Float) */

void __stdcall ArrayAffineVectorPush(float x,float y,float z)

{
  undefined *puVar1;
  undefined4 in_ECX;
  undefined4 in_EDX;
  undefined1 *puVar2;
  undefined1 local_10 [12];
  
  FUN_004a2144(local_10,in_EDX,in_ECX,z,y,x);
  puVar2 = local_10;
  puVar1 = GetDMScriptRoot();
  FUN_004a9e98(*(undefined4 *)(puVar1 + 0x58),puVar2);
  return;
}


// --- ArrayAffineVectorSetCount  @006c3538  body=23  c=0/2 ---
//   callees: FUN_004a95b4, GetDMScriptRoot


/* DWS-native: procedure ArrayAffineVectorSetCount(count: Integer) */

void __stdcall ArrayAffineVectorSetCount(int count)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  FUN_004a95b4(*(undefined4 *)(puVar1 + 0x58),count);
  return;
}


// --- ArrayAffineVectorSetValueByIndex  @006c3460  body=71  c=0/3 ---
//   callees: FUN_004a2144, FUN_004a9e64, GetDMScriptRoot


/* DWS-native: procedure ArrayAffineVectorSetValueByIndex(index: Integer; x, y, z: Float) */

void __stdcall ArrayAffineVectorSetValueByIndex(int index,float x,float y,float z)

{
  undefined *puVar1;
  undefined1 local_10 [12];
  
  if (-1 < index) {
    puVar1 = GetDMScriptRoot();
    if (index < *(int *)(*(int *)(puVar1 + 0x58) + 8)) {
      FUN_004a2144(local_10);
      puVar1 = GetDMScriptRoot();
      FUN_004a9e64(*(undefined4 *)(puVar1 + 0x58),index,local_10);
    }
  }
  return;
}


// --- ArrayAffineVectorSwap  @006c34f4  body=68  c=0/2 ---
//   callees: FUN_004a9770, GetDMScriptRoot


/* DWS-native: procedure ArrayAffineVectorSwap(index0, index1: Integer) */

void __stdcall ArrayAffineVectorSwap(int index0,int index1)

{
  undefined *puVar1;
  
  if (-1 < index0) {
    puVar1 = GetDMScriptRoot();
    if ((index0 < *(int *)(*(int *)(puVar1 + 0x58) + 8)) && (-1 < index1)) {
      puVar1 = GetDMScriptRoot();
      if (index1 < *(int *)(*(int *)(puVar1 + 0x58) + 8)) {
        puVar1 = GetDMScriptRoot();
        FUN_004a9770(*(undefined4 *)(puVar1 + 0x58),index0,index1);
      }
    }
  }
  return;
}


// --- ArrayClear  @006c373c  body=14  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure ArrayClear() */

void __stdcall ArrayClear(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  (**(code **)(**(int **)(puVar1 + 0x54) + 0x48))();
  return;
}


// --- ArrayDeleteItemByIndex  @006c3798  body=44  c=0/2 ---
//   callees: FUN_0089de54, GetDMScriptRoot


/* DWS-native: procedure ArrayDeleteItemByIndex(index: Integer) */

void __stdcall ArrayDeleteItemByIndex(int index)

{
  undefined *puVar1;
  
  if (-1 < index) {
    puVar1 = GetDMScriptRoot();
    if (index < *(int *)(*(int *)(puVar1 + 0x54) + 0xc)) {
      puVar1 = GetDMScriptRoot();
      FUN_0089de54(*(undefined4 *)(puVar1 + 0x54),index);
    }
  }
  return;
}


// --- ArrayDeleteItemsByRange  @006c374c  body=74  c=0/2 ---
//   callees: FUN_0089de84, GetDMScriptRoot


/* DWS-native: procedure ArrayDeleteItemsByRange(index1: Integer; index2: Integer) */

void __stdcall ArrayDeleteItemsByRange(int index1,int index2)

{
  undefined *puVar1;
  
  if (-1 < index1) {
    puVar1 = GetDMScriptRoot();
    if ((index1 < *(int *)(*(int *)(puVar1 + 0x54) + 0xc)) && (-1 < index2)) {
      puVar1 = GetDMScriptRoot();
      if ((index2 < *(int *)(*(int *)(puVar1 + 0x54) + 0xc)) && (index1 < index2)) {
        puVar1 = GetDMScriptRoot();
        FUN_0089de84(*(undefined4 *)(puVar1 + 0x54),index1,index2 - index1);
      }
    }
  }
  return;
}


// --- ArrayFlip  @006c37c4  body=139  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure ArrayFlip() */

void __stdcall ArrayFlip(void)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  undefined *puVar4;
  int iVar5;
  
  puVar4 = GetDMScriptRoot();
  if (0 < *(int *)(*(int *)(puVar4 + 0x54) + 0xc)) {
    puVar4 = GetDMScriptRoot();
    iVar5 = (int)*(uint *)(*(int *)(puVar4 + 0x54) + 0xc) >> 1;
    if (iVar5 < 0) {
      iVar5 = iVar5 + (uint)((*(uint *)(*(int *)(puVar4 + 0x54) + 0xc) & 1) != 0);
    }
    iVar5 = iVar5 + -1;
    if (-1 < iVar5) {
      do {
        puVar4 = GetDMScriptRoot();
        iVar1 = *(int *)(*(int *)(puVar4 + 0x54) + 0xc);
        puVar4 = GetDMScriptRoot();
        uVar2 = *(undefined4 *)(*(int *)(*(int *)(puVar4 + 0x54) + 8) + ((iVar1 + -1) - iVar5) * 4);
        puVar4 = GetDMScriptRoot();
        iVar1 = *(int *)(*(int *)(puVar4 + 0x54) + 0xc);
        puVar4 = GetDMScriptRoot();
        iVar3 = *(int *)(*(int *)(puVar4 + 0x54) + 8);
        puVar4 = GetDMScriptRoot();
        *(undefined4 *)(iVar3 + ((iVar1 + -1) - iVar5) * 4) =
             *(undefined4 *)(*(int *)(*(int *)(puVar4 + 0x54) + 8) + iVar5 * 4);
        puVar4 = GetDMScriptRoot();
        *(undefined4 *)(*(int *)(*(int *)(puVar4 + 0x54) + 8) + iVar5 * 4) = uVar2;
        iVar5 = iVar5 + -1;
      } while (iVar5 != -1);
    }
  }
  return;
}


// --- ArrayGetCount  @006c3730  body=12  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function ArrayGetCount(): Integer */

int __stdcall ArrayGetCount(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(puVar1 + 0x54) + 0xc);
}


// --- ArrayGetIndexByValue  @006c3668  body=23  c=0/2 ---
//   callees: FUN_0089df38, GetDMScriptRoot


/* DWS-native: function ArrayGetIndexByValue(value: Integer): Integer */

int __stdcall ArrayGetIndexByValue(int value)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_0089df38(*(undefined4 *)(puVar1 + 0x54),value);
  return iVar2;
}


// --- ArrayGetValueByIndex  @006c3638  body=48  c=0/2 ---
//   callees: FUN_0089df30, GetDMScriptRoot


/* DWS-native: function ArrayGetValueByIndex(index: Integer): Integer */

int __stdcall ArrayGetValueByIndex(int index)

{
  undefined *puVar1;
  int iVar2;
  
  if ((-1 < index) && (puVar1 = GetDMScriptRoot(), index < *(int *)(*(int *)(puVar1 + 0x54) + 0xc)))
  {
    puVar1 = GetDMScriptRoot();
    iVar2 = FUN_0089df30(*(undefined4 *)(puVar1 + 0x54),index);
    return iVar2;
  }
  return 0;
}


// --- ArrayPopValue  @006c35f8  body=14  c=0/2 ---
//   callees: FUN_0089e560, GetDMScriptRoot


/* DWS-native: function ArrayPopValue(): Integer */

int __stdcall ArrayPopValue(void)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_0089e560(*(undefined4 *)(puVar1 + 0x54));
  return iVar2;
}


// --- ArrayPushValue  @006c35e0  body=23  c=0/2 ---
//   callees: FUN_0089e558, GetDMScriptRoot


/* DWS-native: procedure ArrayPushValue(value: Integer) */

void __stdcall ArrayPushValue(int value)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  FUN_0089e558(*(undefined4 *)(puVar1 + 0x54),value);
  return;
}


// --- ArraySetCount  @006c36dc  body=83  c=0/3 ---
//   callees: FUN_0089ddbc, FUN_0089de84, GetDMScriptRoot


/* DWS-native: procedure ArraySetCount(count: Integer) */

void __stdcall ArraySetCount(int count)

{
  int iVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(puVar2 + 0x54) + 0xc) < count) {
    puVar2 = GetDMScriptRoot();
    iVar1 = *(int *)(*(int *)(puVar2 + 0x54) + 0xc);
    puVar2 = GetDMScriptRoot();
    FUN_0089ddbc(*(undefined4 *)(puVar2 + 0x54),count - iVar1);
  }
  else {
    puVar2 = GetDMScriptRoot();
    iVar1 = *(int *)(*(int *)(puVar2 + 0x54) + 0xc);
    puVar2 = GetDMScriptRoot();
    FUN_0089de84(*(undefined4 *)(puVar2 + 0x54),count,iVar1 - count);
  }
  return;
}


// --- ArraySetDirectCount  @006c36c4  body=23  c=0/2 ---
//   callees: FUN_0089e0f0, GetDMScriptRoot


/* DWS-native: procedure ArraySetDirectCount(count: Integer) */

void __stdcall ArraySetDirectCount(int count)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  FUN_0089e0f0(*(undefined4 *)(puVar1 + 0x54),count);
  return;
}


// --- ArraySetValueByIndex  @006c3608  body=47  c=0/2 ---
//   callees: FUN_0089e030, GetDMScriptRoot


/* DWS-native: procedure ArraySetValueByIndex(index: Integer; value: Integer) */

void __stdcall ArraySetValueByIndex(int index,int value)

{
  undefined *puVar1;
  
  if (-1 < index) {
    puVar1 = GetDMScriptRoot();
    if (index < *(int *)(*(int *)(puVar1 + 0x54) + 0xc)) {
      puVar1 = GetDMScriptRoot();
      FUN_0089e030(*(undefined4 *)(puVar1 + 0x54),index,value);
    }
  }
  return;
}


// --- ArraySort  @006c3850  body=357  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure ArraySort(grow: Boolean) */

void __stdcall ArraySort(bool grow)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  undefined *puVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int local_c;
  
  puVar4 = GetDMScriptRoot();
  if (0 < *(int *)(*(int *)(puVar4 + 0x54) + 0xc)) {
    if (grow) {
      puVar4 = GetDMScriptRoot();
      if (-1 < *(int *)(*(int *)(puVar4 + 0x54) + 0xc) + -2) {
        local_c = *(int *)(*(int *)(puVar4 + 0x54) + 0xc) + -1;
        iVar6 = 0;
        do {
          iVar5 = iVar6 + 1;
          puVar4 = GetDMScriptRoot();
          iVar7 = *(int *)(*(int *)(puVar4 + 0x54) + 0xc) + -1;
          if (iVar5 <= iVar7) {
            iVar7 = (iVar7 - iVar5) + 1;
            do {
              puVar4 = GetDMScriptRoot();
              iVar1 = *(int *)(*(int *)(*(int *)(puVar4 + 0x54) + 8) + iVar6 * 4);
              puVar4 = GetDMScriptRoot();
              if (iVar1 < *(int *)(*(int *)(*(int *)(puVar4 + 0x54) + 8) + iVar5 * 4)) {
                puVar4 = GetDMScriptRoot();
                uVar2 = *(undefined4 *)(*(int *)(*(int *)(puVar4 + 0x54) + 8) + iVar6 * 4);
                puVar4 = GetDMScriptRoot();
                uVar3 = *(undefined4 *)(*(int *)(*(int *)(puVar4 + 0x54) + 8) + iVar5 * 4);
                puVar4 = GetDMScriptRoot();
                *(undefined4 *)(*(int *)(*(int *)(puVar4 + 0x54) + 8) + iVar6 * 4) = uVar3;
                puVar4 = GetDMScriptRoot();
                *(undefined4 *)(*(int *)(*(int *)(puVar4 + 0x54) + 8) + iVar5 * 4) = uVar2;
              }
              iVar5 = iVar5 + 1;
              iVar7 = iVar7 + -1;
            } while (iVar7 != 0);
          }
          iVar6 = iVar6 + 1;
          local_c = local_c + -1;
        } while (local_c != 0);
      }
    }
    else {
      puVar4 = GetDMScriptRoot();
      if (-1 < *(int *)(*(int *)(puVar4 + 0x54) + 0xc) + -2) {
        local_c = *(int *)(*(int *)(puVar4 + 0x54) + 0xc) + -1;
        iVar6 = 0;
        do {
          iVar5 = iVar6 + 1;
          puVar4 = GetDMScriptRoot();
          iVar7 = *(int *)(*(int *)(puVar4 + 0x54) + 0xc) + -1;
          if (iVar5 <= iVar7) {
            iVar7 = (iVar7 - iVar5) + 1;
            do {
              puVar4 = GetDMScriptRoot();
              iVar1 = *(int *)(*(int *)(*(int *)(puVar4 + 0x54) + 8) + iVar6 * 4);
              puVar4 = GetDMScriptRoot();
              if (*(int *)(*(int *)(*(int *)(puVar4 + 0x54) + 8) + iVar5 * 4) < iVar1) {
                puVar4 = GetDMScriptRoot();
                uVar2 = *(undefined4 *)(*(int *)(*(int *)(puVar4 + 0x54) + 8) + iVar6 * 4);
                puVar4 = GetDMScriptRoot();
                uVar3 = *(undefined4 *)(*(int *)(*(int *)(puVar4 + 0x54) + 8) + iVar5 * 4);
                puVar4 = GetDMScriptRoot();
                *(undefined4 *)(*(int *)(*(int *)(puVar4 + 0x54) + 8) + iVar6 * 4) = uVar3;
                puVar4 = GetDMScriptRoot();
                *(undefined4 *)(*(int *)(*(int *)(puVar4 + 0x54) + 8) + iVar5 * 4) = uVar2;
              }
              iVar5 = iVar5 + 1;
              iVar7 = iVar7 + -1;
            } while (iVar7 != 0);
          }
          iVar6 = iVar6 + 1;
          local_c = local_c + -1;
        } while (local_c != 0);
      }
    }
  }
  return;
}


// --- ArraySwapValues  @006c3680  body=68  c=0/2 ---
//   callees: FUN_0089dec0, GetDMScriptRoot


/* DWS-native: procedure ArraySwapValues(index1: Integer; index2: Integer) */

void __stdcall ArraySwapValues(int index1,int index2)

{
  undefined *puVar1;
  
  if (-1 < index1) {
    puVar1 = GetDMScriptRoot();
    if ((index1 < *(int *)(*(int *)(puVar1 + 0x54) + 0xc)) && (-1 < index2)) {
      puVar1 = GetDMScriptRoot();
      if (index2 < *(int *)(*(int *)(puVar1 + 0x54) + 0xc)) {
        puVar1 = GetDMScriptRoot();
        FUN_0089dec0(*(undefined4 *)(puVar1 + 0x54),index1,index2);
      }
    }
  }
  return;
}


