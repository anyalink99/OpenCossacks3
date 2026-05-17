// =============================================================== //
// Bucket: game/object/uniform
// Functions: 8
// =============================================================== //
//
// Table of contents:
//   GetGameObjectUniform1fByHandle                               @ 00651948  body=95, callers=0
//   GetGameObjectUniform3fByHandle                               @ 00651a8c  body=135, callers=0
//   GetGameObjectUniform4fByHandle                               @ 00651bfc  body=137, callers=0
//   SetGameObjectUniform1f                                       @ 00651554  body=187, callers=0
//   SetGameObjectUniform1fByHandle                               @ 0065188c  body=187, callers=0
//   SetGameObjectUniform3fByHandle                               @ 006519a8  body=225, callers=0
//   SetGameObjectUniform4f                                       @ 006516dc  body=207, callers=0
//   SetGameObjectUniform4fByHandle                               @ 00651b14  body=231, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      00651948
// name:      GetGameObjectUniform1fByHandle
// signature: DWS-native: function GetGameObjectUniform1fByHandle(hnd, ind: Integer): Float
// body_size: 95
// callers (0): (none)
// callees (5): FUN_00706090, FUN_00858de4, FUN_008590e0, FUN_00859110, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectUniform1fByHandle(hnd, ind: Integer): Float */

float __stdcall GetGameObjectUniform1fByHandle(int hnd,int ind)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  float fVar4;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,hnd);
  if ((((iVar2 != 0) && (*(int *)(iVar2 + 0x194) != 0)) && (-1 < ind)) &&
     (iVar3 = FUN_00859110(*(undefined4 *)(iVar2 + 0x194)), ind < iVar3)) {
    FUN_008590e0(*(undefined4 *)(iVar2 + 0x194),ind);
    fVar4 = (float)FUN_00858de4();
    return fVar4;
  }
  return 0.0;
}


// ====================================================================== //
// addr:      00651a8c
// name:      GetGameObjectUniform3fByHandle
// signature: DWS-native: procedure GetGameObjectUniform3fByHandle(hnd, ind: Integer; var x, y, z: Float)
// body_size: 135
// callers (0): (none)
// callees (5): FUN_00706090, FUN_00858df0, FUN_008590e0, FUN_00859110, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGameObjectUniform3fByHandle(hnd, ind: Integer; var x, y, z: Float) */

void __stdcall GetGameObjectUniform3fByHandle(int hnd,int ind,float *x,float y,float z)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  float local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,hnd);
  if (((iVar2 != 0) && (*(int *)(iVar2 + 0x194) != 0)) && (-1 < ind)) {
    iVar3 = FUN_00859110(*(undefined4 *)(iVar2 + 0x194));
    if (ind < iVar3) {
      uVar1 = FUN_008590e0(*(undefined4 *)(iVar2 + 0x194),ind);
      FUN_00858df0(uVar1,&local_10);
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


// ====================================================================== //
// addr:      00651bfc
// name:      GetGameObjectUniform4fByHandle
// signature: DWS-native: procedure GetGameObjectUniform4fByHandle(hnd, ind: Integer; var x, y, z, w: Float)
// body_size: 137
// callers (0): (none)
// callees (5): FUN_00706090, FUN_00858e04, FUN_008590e0, FUN_00859110, GetDMScriptRoot
// ====================================================================== //


/* WARNING: Type propagation algorithm not settling */
/* DWS-native: procedure GetGameObjectUniform4fByHandle(hnd, ind: Integer; var x, y, z, w: Float) */

void __stdcall GetGameObjectUniform4fByHandle(int hnd,int ind,float *x,float y,float z,float w)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  undefined4 *puVar4;
  byte bVar5;
  float afStack_17f0 [1524];
  float local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  bVar5 = 0;
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,hnd);
  if (((iVar2 != 0) && (*(int *)(iVar2 + 0x194) != 0)) && (-1 < ind)) {
    iVar3 = FUN_00859110(*(undefined4 *)(iVar2 + 0x194));
    if (ind < iVar3) {
      uVar1 = FUN_008590e0(*(undefined4 *)(iVar2 + 0x194),ind);
      FUN_00858e04(uVar1,&stack0xffffffec);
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


// ====================================================================== //
// addr:      00651554
// name:      SetGameObjectUniform1f
// signature: DWS-native: procedure SetGameObjectUniform1f(const gohandle, i: Integer; f: Float; children: Boolean)
// body_size: 187
// callers (0): (none)
// callees (7): FUN_004c9d70, FUN_004c9d90, FUN_00706090, FUN_00858db0, FUN_008590e0, FUN_00859110, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectUniform1f(const gohandle, i: Integer; f: Float; children:
   Boolean) */

void __stdcall SetGameObjectUniform1f(int gohandle,int i,float f,bool children)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined4 local_c;
  undefined4 local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    if ((*(int *)(iVar2 + 0x194) != 0) && (-1 < i)) {
      iVar3 = FUN_00859110(*(int *)(iVar2 + 0x194));
      if (i < iVar3) {
        FUN_008590e0(*(undefined4 *)(iVar2 + 0x194),i);
        FUN_00858db0();
      }
    }
    if (children) {
      local_c = FUN_004c9d90(iVar2);
      local_c = local_c + -1;
      if (0 < local_c) {
        local_8 = 1;
        do {
          iVar3 = FUN_004c9d70(iVar2,local_8);
          if ((*(int *)(iVar3 + 0x194) != 0) && (-1 < i)) {
            iVar4 = FUN_00859110(*(undefined4 *)(iVar3 + 0x194));
            if (i < iVar4) {
              FUN_008590e0(*(undefined4 *)(iVar3 + 0x194),i);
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


// ====================================================================== //
// addr:      0065188c
// name:      SetGameObjectUniform1fByHandle
// signature: DWS-native: procedure SetGameObjectUniform1fByHandle(hnd, ind: Integer; f: Float; children: Boolean)
// body_size: 187
// callers (0): (none)
// callees (7): FUN_004c9d70, FUN_004c9d90, FUN_00706090, FUN_00858db0, FUN_008590e0, FUN_00859110, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectUniform1fByHandle(hnd, ind: Integer; f: Float; children:
   Boolean) */

void __stdcall SetGameObjectUniform1fByHandle(int hnd,int ind,float f,bool children)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined4 local_c;
  undefined4 local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,hnd);
  if (iVar2 != 0) {
    if ((*(int *)(iVar2 + 0x194) != 0) && (-1 < ind)) {
      iVar3 = FUN_00859110(*(int *)(iVar2 + 0x194));
      if (ind < iVar3) {
        FUN_008590e0(*(undefined4 *)(iVar2 + 0x194),ind);
        FUN_00858db0();
      }
    }
    if (children) {
      local_c = FUN_004c9d90(iVar2);
      local_c = local_c + -1;
      if (0 < local_c) {
        local_8 = 1;
        do {
          iVar3 = FUN_004c9d70(iVar2,local_8);
          if ((*(int *)(iVar3 + 0x194) != 0) && (-1 < ind)) {
            iVar4 = FUN_00859110(*(undefined4 *)(iVar3 + 0x194));
            if (ind < iVar4) {
              FUN_008590e0(*(undefined4 *)(iVar3 + 0x194),ind);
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


// ====================================================================== //
// addr:      006519a8
// name:      SetGameObjectUniform3fByHandle
// signature: DWS-native: procedure SetGameObjectUniform3fByHandle(hnd, ind: Integer; x, y, z: Float; children: Boolean)
// body_size: 225
// callers (0): (none)
// callees (8): FUN_004a2144, FUN_004c9d70, FUN_004c9d90, FUN_00706090, FUN_00858dc0, FUN_008590e0, FUN_00859110, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectUniform3fByHandle(hnd, ind: Integer; x, y, z: Float; children:
   Boolean) */

void __stdcall SetGameObjectUniform3fByHandle(int hnd,int ind,float x,float y,float z,bool children)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined1 local_18 [12];
  int local_c;
  int local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,hnd);
  if (iVar2 != 0) {
    if ((*(int *)(iVar2 + 0x194) != 0) && (-1 < ind)) {
      iVar3 = FUN_00859110(*(int *)(iVar2 + 0x194));
      if (ind < iVar3) {
        FUN_004a2144(local_18);
        uVar1 = FUN_008590e0(*(undefined4 *)(iVar2 + 0x194),ind);
        FUN_00858dc0(uVar1,local_18);
      }
    }
    if (children) {
      local_c = FUN_004c9d90(iVar2);
      local_c = local_c + -1;
      if (0 < local_c) {
        local_8 = 1;
        do {
          iVar3 = FUN_004c9d70(iVar2,local_8);
          if ((*(int *)(iVar3 + 0x194) != 0) && (-1 < ind)) {
            iVar4 = FUN_00859110(*(undefined4 *)(iVar3 + 0x194));
            if (ind < iVar4) {
              FUN_004a2144(local_18);
              uVar1 = FUN_008590e0(*(undefined4 *)(iVar3 + 0x194),ind);
              FUN_00858dc0(uVar1,local_18);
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


// ====================================================================== //
// addr:      006516dc
// name:      SetGameObjectUniform4f
// signature: DWS-native: procedure SetGameObjectUniform4f(const gohandle, i: Integer; x, y, z, w: Float; children: Boolean)
// body_size: 207
// callers (0): (none)
// callees (8): FUN_004a21e8, FUN_004c9d70, FUN_004c9d90, FUN_00706090, FUN_00858dd4, FUN_008590e0, FUN_00859110, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectUniform4f(const gohandle, i: Integer; x, y, z, w: Float;
   children: Boolean) */

void __stdcall
SetGameObjectUniform4f(int gohandle,int i,float x,float y,float z,float w,bool children)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined1 local_1c [16];
  int local_c;
  int local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_004a21e8(local_1c);
    if ((*(int *)(iVar2 + 0x194) != 0) && (-1 < i)) {
      iVar3 = FUN_00859110(*(int *)(iVar2 + 0x194));
      if (i < iVar3) {
        uVar1 = FUN_008590e0(*(undefined4 *)(iVar2 + 0x194),i);
        FUN_00858dd4(uVar1,local_1c);
      }
    }
    if (children) {
      local_c = FUN_004c9d90(iVar2);
      local_c = local_c + -1;
      if (0 < local_c) {
        local_8 = 1;
        do {
          iVar3 = FUN_004c9d70(iVar2,local_8);
          if ((*(int *)(iVar3 + 0x194) != 0) && (-1 < i)) {
            iVar4 = FUN_00859110(*(undefined4 *)(iVar3 + 0x194));
            if (i < iVar4) {
              uVar1 = FUN_008590e0(*(undefined4 *)(iVar3 + 0x194),i);
              FUN_00858dd4(uVar1,local_1c);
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


// ====================================================================== //
// addr:      00651b14
// name:      SetGameObjectUniform4fByHandle
// signature: DWS-native: procedure SetGameObjectUniform4fByHandle(hnd, ind: Integer; x, y, z, w: Float; children: Boolean)
// body_size: 231
// callers (0): (none)
// callees (8): FUN_004a21e8, FUN_004c9d70, FUN_004c9d90, FUN_00706090, FUN_00858dd4, FUN_008590e0, FUN_00859110, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectUniform4fByHandle(hnd, ind: Integer; x, y, z, w: Float;
   children: Boolean) */

void __stdcall
SetGameObjectUniform4fByHandle(int hnd,int ind,float x,float y,float z,float w,bool children)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined1 local_1c [16];
  int local_c;
  int local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,hnd);
  if (iVar2 != 0) {
    if ((*(int *)(iVar2 + 0x194) != 0) && (-1 < ind)) {
      iVar3 = FUN_00859110(*(int *)(iVar2 + 0x194));
      if (ind < iVar3) {
        FUN_004a21e8(local_1c);
        uVar1 = FUN_008590e0(*(undefined4 *)(iVar2 + 0x194),ind);
        FUN_00858dd4(uVar1,local_1c);
      }
    }
    if (children) {
      local_c = FUN_004c9d90(iVar2);
      local_c = local_c + -1;
      if (0 < local_c) {
        local_8 = 1;
        do {
          iVar3 = FUN_004c9d70(iVar2,local_8);
          if ((*(int *)(iVar3 + 0x194) != 0) && (-1 < ind)) {
            iVar4 = FUN_00859110(*(undefined4 *)(iVar3 + 0x194));
            if (ind < iVar4) {
              FUN_004a21e8(local_1c);
              uVar1 = FUN_008590e0(*(undefined4 *)(iVar3 + 0x194),ind);
              FUN_00858dd4(uVar1,local_1c);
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


