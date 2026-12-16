// =============================================================== //
// Bucket: game/object/uniform
// Functions: 8
// =============================================================== //
//
// Table of contents:
//   GetGameObjectUniform1fByHandle                               @ 00651948  body=95, c=0/5
//   GetGameObjectUniform3fByHandle                               @ 00651a8c  body=135, c=0/5
//   GetGameObjectUniform4fByHandle                               @ 00651bfc  body=137, c=0/5
//   SetGameObjectUniform1f                                       @ 00651554  body=187, c=0/7
//   SetGameObjectUniform1fByHandle                               @ 0065188c  body=187, c=0/7
//   SetGameObjectUniform3fByHandle                               @ 006519a8  body=225, c=0/8
//   SetGameObjectUniform4f                                       @ 006516dc  body=207, c=0/8
//   SetGameObjectUniform4fByHandle                               @ 00651b14  body=231, c=0/8
//
// =============================================================== //

// --- GetGameObjectUniform1fByHandle  @00651948  body=95  c=0/5 ---
//   callees: FUN_00858de4, FUN_008590e0, FUN_00859110, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectUniform1fByHandle(hnd, ind: Integer): Float */

float __stdcall GetGameObjectUniform1fByHandle(int hnd,int ind)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  float fVar3;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,hnd);
  if ((((pTVar1 != (TGameObject *)0x0) && (*(int *)&pTVar1->field_0x194 != 0)) && (-1 < ind)) &&
     (iVar2 = FUN_00859110(*(undefined4 *)&pTVar1->field_0x194), ind < iVar2)) {
    FUN_008590e0(*(undefined4 *)&pTVar1->field_0x194,ind);
    fVar3 = (float)FUN_00858de4();
    return fVar3;
  }
  return 0.0;
}


// --- GetGameObjectUniform3fByHandle  @00651a8c  body=135  c=0/5 ---
//   callees: FUN_00858df0, FUN_008590e0, FUN_00859110, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure GetGameObjectUniform3fByHandle(hnd, ind: Integer; var x, y, z: Float) */

void __stdcall GetGameObjectUniform3fByHandle(int hnd,int ind,float *x,float y,float z)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  undefined4 uVar3;
  float local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,hnd);
  if (((pTVar1 != (TGameObject *)0x0) && (*(int *)&pTVar1->field_0x194 != 0)) && (-1 < ind)) {
    iVar2 = FUN_00859110(*(undefined4 *)&pTVar1->field_0x194);
    if (ind < iVar2) {
      uVar3 = FUN_008590e0(*(undefined4 *)&pTVar1->field_0x194,ind);
      FUN_00858df0(uVar3,&local_10);
      goto LAB_00651af3;
    }
  }
  local_10 = *(float *)PTR_DAT_008fc308;
  local_c = *(undefined4 *)(PTR_DAT_008fc308 + 4);
  local_8 = *(undefined4 *)(PTR_DAT_008fc308 + 8);
LAB_00651af3:
  *x = local_10;
  *(undefined4 *)y = local_c;
  *(undefined4 *)z = local_8;
  return;
}


// --- GetGameObjectUniform4fByHandle  @00651bfc  body=137  c=0/5 ---
//   callees: FUN_00858e04, FUN_008590e0, FUN_00859110, GetDMScriptRoot, ValidateGameObjectHandle


/* WARNING: Type propagation algorithm not settling */
/* DWS-native: procedure GetGameObjectUniform4fByHandle(hnd, ind: Integer; var x, y, z, w: Float) */

void __stdcall GetGameObjectUniform4fByHandle(int hnd,int ind,float *x,float y,float z,float w)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 *puVar4;
  byte bVar5;
  float afStack_17f0 [1524];
  float local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  bVar5 = 0;
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,hnd);
  if (((pTVar1 != (TGameObject *)0x0) && (*(int *)&pTVar1->field_0x194 != 0)) && (-1 < ind)) {
    iVar2 = FUN_00859110(*(undefined4 *)&pTVar1->field_0x194);
    if (ind < iVar2) {
      uVar3 = FUN_008590e0(*(undefined4 *)&pTVar1->field_0x194,ind);
      FUN_00858e04(uVar3,&stack0xffffffec);
      goto LAB_00651c5c;
    }
  }
  puVar4 = (undefined4 *)(PTR_DAT_008fbd00 + (uint)bVar5 * -8 + 4);
  local_14 = *(float *)PTR_DAT_008fbd00;
  (&stack0xfffffff0)[(uint)bVar5 * 0xfffffffe] = *puVar4;
  *(undefined4 *)((int)&stack0xfffffff4 + (uint)bVar5 * -8 + (uint)bVar5 * -8) =
       puVar4[(uint)bVar5 * -2 + 1];
  ((undefined4 *)((int)&stack0xfffffff4 + (uint)bVar5 * -8 + (uint)bVar5 * -8))
  [(uint)bVar5 * -2 + 1] = (puVar4 + (uint)bVar5 * -2 + 1)[(uint)bVar5 * -2 + 1];
LAB_00651c5c:
  *x = local_14;
  *(undefined4 *)y = local_10;
  *(undefined4 *)z = local_c;
  *(undefined4 *)w = local_8;
  return;
}


// --- SetGameObjectUniform1f  @00651554  body=187  c=0/7 ---
//   callees: FUN_00858db0, FUN_008590e0, FUN_00859110, GetDMScriptRoot, ValidateGameObjectHandle, _TGameObject_GetChildByIndex, _TGameObject_GetChildCount


/* DWS-native: procedure SetGameObjectUniform1f(const gohandle, i: Integer; f: Float; children:
   Boolean) */

void __stdcall SetGameObjectUniform1f(int gohandle,int i,float f,bool children)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  int iVar3;
  int local_c;
  int local_8;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    if ((*(int *)&pTVar1->field_0x194 != 0) && (-1 < i)) {
      iVar2 = FUN_00859110(*(int *)&pTVar1->field_0x194);
      if (i < iVar2) {
        FUN_008590e0(*(undefined4 *)&pTVar1->field_0x194,i);
        FUN_00858db0();
      }
    }
    if (children) {
      local_c = _TGameObject_GetChildCount(pTVar1);
      local_c = local_c + -1;
      if (0 < local_c) {
        local_8 = 1;
        do {
          iVar2 = _TGameObject_GetChildByIndex(pTVar1,local_8);
          if ((*(int *)(iVar2 + 0x194) != 0) && (-1 < i)) {
            iVar3 = FUN_00859110(*(undefined4 *)(iVar2 + 0x194));
            if (i < iVar3) {
              FUN_008590e0(*(undefined4 *)(iVar2 + 0x194),i);
              FUN_00858db0();
            }
          }
          local_8 = local_8 + 1;
          local_c = local_c + -1;
        } while (local_c != 0);
      }
    }
  }
  return;
}


// --- SetGameObjectUniform1fByHandle  @0065188c  body=187  c=0/7 ---
//   callees: FUN_00858db0, FUN_008590e0, FUN_00859110, GetDMScriptRoot, ValidateGameObjectHandle, _TGameObject_GetChildByIndex, _TGameObject_GetChildCount


/* DWS-native: procedure SetGameObjectUniform1fByHandle(hnd, ind: Integer; f: Float; children:
   Boolean) */

void __stdcall SetGameObjectUniform1fByHandle(int hnd,int ind,float f,bool children)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  int iVar3;
  int local_c;
  int local_8;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,hnd);
  if (pTVar1 != (TGameObject *)0x0) {
    if ((*(int *)&pTVar1->field_0x194 != 0) && (-1 < ind)) {
      iVar2 = FUN_00859110(*(int *)&pTVar1->field_0x194);
      if (ind < iVar2) {
        FUN_008590e0(*(undefined4 *)&pTVar1->field_0x194,ind);
        FUN_00858db0();
      }
    }
    if (children) {
      local_c = _TGameObject_GetChildCount(pTVar1);
      local_c = local_c + -1;
      if (0 < local_c) {
        local_8 = 1;
        do {
          iVar2 = _TGameObject_GetChildByIndex(pTVar1,local_8);
          if ((*(int *)(iVar2 + 0x194) != 0) && (-1 < ind)) {
            iVar3 = FUN_00859110(*(undefined4 *)(iVar2 + 0x194));
            if (ind < iVar3) {
              FUN_008590e0(*(undefined4 *)(iVar2 + 0x194),ind);
              FUN_00858db0();
            }
          }
          local_8 = local_8 + 1;
          local_c = local_c + -1;
        } while (local_c != 0);
      }
    }
  }
  return;
}


// --- SetGameObjectUniform3fByHandle  @006519a8  body=225  c=0/8 ---
//   callees: FUN_00858dc0, FUN_008590e0, FUN_00859110, GetDMScriptRoot, ValidateGameObjectHandle, _TGameObject_GetChildByIndex, _TGameObject_GetChildCount, _Vector_Init3Reversed


/* DWS-native: procedure SetGameObjectUniform3fByHandle(hnd, ind: Integer; x, y, z: Float; children:
   Boolean) */

void __stdcall SetGameObjectUniform3fByHandle(int hnd,int ind,float x,float y,float z,bool children)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  undefined4 uVar3;
  int iVar4;
  undefined1 local_18 [12];
  int local_c;
  int local_8;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,hnd);
  if (pTVar1 != (TGameObject *)0x0) {
    if ((*(int *)&pTVar1->field_0x194 != 0) && (-1 < ind)) {
      iVar2 = FUN_00859110(*(int *)&pTVar1->field_0x194);
      if (ind < iVar2) {
        _Vector_Init3Reversed(local_18);
        uVar3 = FUN_008590e0(*(undefined4 *)&pTVar1->field_0x194,ind);
        FUN_00858dc0(uVar3,local_18);
      }
    }
    if (children) {
      local_c = _TGameObject_GetChildCount(pTVar1);
      local_c = local_c + -1;
      if (0 < local_c) {
        local_8 = 1;
        do {
          iVar2 = _TGameObject_GetChildByIndex(pTVar1,local_8);
          if ((*(int *)(iVar2 + 0x194) != 0) && (-1 < ind)) {
            iVar4 = FUN_00859110(*(undefined4 *)(iVar2 + 0x194));
            if (ind < iVar4) {
              _Vector_Init3Reversed(local_18);
              uVar3 = FUN_008590e0(*(undefined4 *)(iVar2 + 0x194),ind);
              FUN_00858dc0(uVar3,local_18);
            }
          }
          local_8 = local_8 + 1;
          local_c = local_c + -1;
        } while (local_c != 0);
      }
    }
  }
  return;
}


// --- SetGameObjectUniform4f  @006516dc  body=207  c=0/8 ---
//   callees: FUN_00858dd4, FUN_008590e0, FUN_00859110, GetDMScriptRoot, ValidateGameObjectHandle, _TGameObject_GetChildByIndex, _TGameObject_GetChildCount, _Vector_Init4Reversed


/* DWS-native: procedure SetGameObjectUniform4f(const gohandle, i: Integer; x, y, z, w: Float;
   children: Boolean) */

void __stdcall
SetGameObjectUniform4f(int gohandle,int i,float x,float y,float z,float w,bool children)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  undefined4 uVar3;
  int iVar4;
  undefined1 local_1c [16];
  int local_c;
  int local_8;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    _Vector_Init4Reversed(local_1c);
    if ((*(int *)&pTVar1->field_0x194 != 0) && (-1 < i)) {
      iVar2 = FUN_00859110(*(int *)&pTVar1->field_0x194);
      if (i < iVar2) {
        uVar3 = FUN_008590e0(*(undefined4 *)&pTVar1->field_0x194,i);
        FUN_00858dd4(uVar3,local_1c);
      }
    }
    if (children) {
      local_c = _TGameObject_GetChildCount(pTVar1);
      local_c = local_c + -1;
      if (0 < local_c) {
        local_8 = 1;
        do {
          iVar2 = _TGameObject_GetChildByIndex(pTVar1,local_8);
          if ((*(int *)(iVar2 + 0x194) != 0) && (-1 < i)) {
            iVar4 = FUN_00859110(*(undefined4 *)(iVar2 + 0x194));
            if (i < iVar4) {
              uVar3 = FUN_008590e0(*(undefined4 *)(iVar2 + 0x194),i);
              FUN_00858dd4(uVar3,local_1c);
            }
          }
          local_8 = local_8 + 1;
          local_c = local_c + -1;
        } while (local_c != 0);
      }
    }
  }
  return;
}


// --- SetGameObjectUniform4fByHandle  @00651b14  body=231  c=0/8 ---
//   callees: FUN_00858dd4, FUN_008590e0, FUN_00859110, GetDMScriptRoot, ValidateGameObjectHandle, _TGameObject_GetChildByIndex, _TGameObject_GetChildCount, _Vector_Init4Reversed


/* DWS-native: procedure SetGameObjectUniform4fByHandle(hnd, ind: Integer; x, y, z, w: Float;
   children: Boolean) */

void __stdcall
SetGameObjectUniform4fByHandle(int hnd,int ind,float x,float y,float z,float w,bool children)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  int iVar2;
  undefined4 uVar3;
  int iVar4;
  undefined1 local_1c [16];
  int local_c;
  int local_8;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,hnd);
  if (pTVar1 != (TGameObject *)0x0) {
    if ((*(int *)&pTVar1->field_0x194 != 0) && (-1 < ind)) {
      iVar2 = FUN_00859110(*(int *)&pTVar1->field_0x194);
      if (ind < iVar2) {
        _Vector_Init4Reversed(local_1c);
        uVar3 = FUN_008590e0(*(undefined4 *)&pTVar1->field_0x194,ind);
        FUN_00858dd4(uVar3,local_1c);
      }
    }
    if (children) {
      local_c = _TGameObject_GetChildCount(pTVar1);
      local_c = local_c + -1;
      if (0 < local_c) {
        local_8 = 1;
        do {
          iVar2 = _TGameObject_GetChildByIndex(pTVar1,local_8);
          if ((*(int *)(iVar2 + 0x194) != 0) && (-1 < ind)) {
            iVar4 = FUN_00859110(*(undefined4 *)(iVar2 + 0x194));
            if (ind < iVar4) {
              _Vector_Init4Reversed(local_1c);
              uVar3 = FUN_008590e0(*(undefined4 *)(iVar2 + 0x194),ind);
              FUN_00858dd4(uVar3,local_1c);
            }
          }
          local_8 = local_8 + 1;
          local_c = local_c + -1;
        } while (local_c != 0);
      }
    }
  }
  return;
}


