// =============================================================== //
// Bucket: gui/current
// Functions: 11
// =============================================================== //
//
// Table of contents:
//   GUICurrentGroupDataViewerSelectionApplyProperties            @ 006791ac  body=59, callers=0
//   GUICurrentGroupDataViewerSelectionBorderAngleStep            @ 006793c0  body=66, callers=0
//   GUICurrentGroupDataViewerSelectionBorderColorInside          @ 00679270  body=99, callers=0
//   GUICurrentGroupDataViewerSelectionBorderColorOutside         @ 006792d4  body=99, callers=0
//   GUICurrentGroupDataViewerSelectionBorderOffset               @ 0067937c  body=66, callers=0
//   GUICurrentGroupDataViewerSelectionBorderRayCastEnabled       @ 0067922c  body=66, callers=0
//   GUICurrentGroupDataViewerSelectionBorderSize                 @ 00679338  body=66, callers=0
//   GUICurrentGroupDataViewerSelectionBorderTouchEmptyLength     @ 00679448  body=66, callers=0
//   GUICurrentGroupDataViewerSelectionBorderTouchEnabled         @ 0067948c  body=66, callers=0
//   GUICurrentGroupDataViewerSelectionBorderTouchLength          @ 00679404  body=66, callers=0
//   GetGUICurrentMouseCoord                                      @ 006787b8  body=42, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006791ac
// name:      GUICurrentGroupDataViewerSelectionApplyProperties
// signature: DWS-native: procedure GUICurrentGroupDataViewerSelectionApplyProperties
// body_size: 59
// callers (0): (none)
// callees (3): FUN_005d89c4, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUICurrentGroupDataViewerSelectionApplyProperties */

void __stdcall GUICurrentGroupDataViewerSelectionApplyProperties(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  if (*(int *)(*(int *)(iVar1 + 0xe8) + 0xf8) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
    FUN_005d89c4(*(undefined4 *)(*(int *)(iVar1 + 0xe8) + 0xf8));
  }
  return;
}


// ====================================================================== //
// addr:      006793c0
// name:      GUICurrentGroupDataViewerSelectionBorderAngleStep
// signature: DWS-native: procedure GUICurrentGroupDataViewerSelectionBorderAngleStep(aanglestep: Float)
// body_size: 66
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUICurrentGroupDataViewerSelectionBorderAngleStep(aanglestep: Float) */

void __stdcall GUICurrentGroupDataViewerSelectionBorderAngleStep(float aanglestep)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  if (*(int *)(*(int *)(iVar1 + 0xe8) + 0xa4) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
    *(float *)(*(int *)(*(int *)(iVar1 + 0xe8) + 0xb4) + 0x54) = aanglestep;
  }
  return;
}


// ====================================================================== //
// addr:      00679270
// name:      GUICurrentGroupDataViewerSelectionBorderColorInside
// signature: DWS-native: procedure GUICurrentGroupDataViewerSelectionBorderColorInside(r: Float; g: Float; b: Float; a: Float)
// body_size: 99
// callers (0): (none)
// callees (3): FUN_004a21e8, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* WARNING: Type propagation algorithm not settling */
/* DWS-native: procedure GUICurrentGroupDataViewerSelectionBorderColorInside(r: Float; g: Float; b:
   Float; a: Float) */

void __stdcall GUICurrentGroupDataViewerSelectionBorderColorInside(float r,float g,float b,float a)

{
  int iVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  undefined4 *puVar2;
  undefined4 *puVar3;
  byte bVar4;
  undefined4 auStackY_17f0 [1521];
  undefined4 local_14;
  
  bVar4 = 0;
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  if (*(int *)(*(int *)(iVar1 + 0xe8) + 0xa4) != 0) {
    FUN_004a21e8(&stack0xffffffec,extraout_EDX,extraout_ECX,a,b,g,r);
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
    iVar1 = *(int *)(*(int *)(iVar1 + 0xe8) + 0xb4);
    puVar2 = (undefined4 *)(iVar1 + 0x24 + (uint)bVar4 * -8);
    *(undefined4 *)(iVar1 + 0x20) = local_14;
    puVar3 = puVar2 + (uint)bVar4 * -2 + 1;
    *puVar2 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar4 * 0xfffffffe * 4);
    *puVar3 = *(undefined4 *)(&stack0xfffffff4 + (uint)bVar4 * -8 + (uint)bVar4 * -8);
    puVar3[(uint)bVar4 * -2 + 1] =
         *(undefined4 *)
          ((int)(&stack0xfffffff4 + (uint)bVar4 * -8 + (uint)bVar4 * -8) +
          ((uint)bVar4 * -2 + 1) * 4);
  }
  return;
}


// ====================================================================== //
// addr:      006792d4
// name:      GUICurrentGroupDataViewerSelectionBorderColorOutside
// signature: DWS-native: procedure GUICurrentGroupDataViewerSelectionBorderColorOutside(r: Float; g: Float; b: Float; a: Float)
// body_size: 99
// callers (0): (none)
// callees (3): FUN_004a21e8, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* WARNING: Type propagation algorithm not settling */
/* DWS-native: procedure GUICurrentGroupDataViewerSelectionBorderColorOutside(r: Float; g: Float; b:
   Float; a: Float) */

void __stdcall GUICurrentGroupDataViewerSelectionBorderColorOutside(float r,float g,float b,float a)

{
  int iVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  undefined4 *puVar2;
  undefined4 *puVar3;
  byte bVar4;
  undefined4 auStackY_17f0 [1521];
  undefined4 local_14;
  
  bVar4 = 0;
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  if (*(int *)(*(int *)(iVar1 + 0xe8) + 0xa4) != 0) {
    FUN_004a21e8(&stack0xffffffec,extraout_EDX,extraout_ECX,a,b,g,r);
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
    iVar1 = *(int *)(*(int *)(iVar1 + 0xe8) + 0xb4);
    puVar2 = (undefined4 *)(iVar1 + 0x34 + (uint)bVar4 * -8);
    *(undefined4 *)(iVar1 + 0x30) = local_14;
    puVar3 = puVar2 + (uint)bVar4 * -2 + 1;
    *puVar2 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar4 * 0xfffffffe * 4);
    *puVar3 = *(undefined4 *)(&stack0xfffffff4 + (uint)bVar4 * -8 + (uint)bVar4 * -8);
    puVar3[(uint)bVar4 * -2 + 1] =
         *(undefined4 *)
          ((int)(&stack0xfffffff4 + (uint)bVar4 * -8 + (uint)bVar4 * -8) +
          ((uint)bVar4 * -2 + 1) * 4);
  }
  return;
}


// ====================================================================== //
// addr:      0067937c
// name:      GUICurrentGroupDataViewerSelectionBorderOffset
// signature: DWS-native: procedure GUICurrentGroupDataViewerSelectionBorderOffset(aoffset: Float)
// body_size: 66
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUICurrentGroupDataViewerSelectionBorderOffset(aoffset: Float) */

void __stdcall GUICurrentGroupDataViewerSelectionBorderOffset(float aoffset)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  if (*(int *)(*(int *)(iVar1 + 0xe8) + 0xa4) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
    *(float *)(*(int *)(*(int *)(iVar1 + 0xe8) + 0xb4) + 0x44) = aoffset;
  }
  return;
}


// ====================================================================== //
// addr:      0067922c
// name:      GUICurrentGroupDataViewerSelectionBorderRayCastEnabled
// signature: DWS-native: procedure GUICurrentGroupDataViewerSelectionBorderRayCastEnabled(araycastenabled: boolean)
// body_size: 66
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUICurrentGroupDataViewerSelectionBorderRayCastEnabled(araycastenabled:
   boolean) */

void __stdcall GUICurrentGroupDataViewerSelectionBorderRayCastEnabled(bool araycastenabled)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  if (*(int *)(*(int *)(iVar1 + 0xe8) + 0xa4) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
    *(bool *)(*(int *)(*(int *)(iVar1 + 0xe8) + 0xb4) + 0x1c) = araycastenabled;
  }
  return;
}


// ====================================================================== //
// addr:      00679338
// name:      GUICurrentGroupDataViewerSelectionBorderSize
// signature: DWS-native: procedure GUICurrentGroupDataViewerSelectionBorderSize(asize: Float)
// body_size: 66
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUICurrentGroupDataViewerSelectionBorderSize(asize: Float) */

void __stdcall GUICurrentGroupDataViewerSelectionBorderSize(float asize)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  if (*(int *)(*(int *)(iVar1 + 0xe8) + 0xa4) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
    *(float *)(*(int *)(*(int *)(iVar1 + 0xe8) + 0xb4) + 0x40) = asize;
  }
  return;
}


// ====================================================================== //
// addr:      00679448
// name:      GUICurrentGroupDataViewerSelectionBorderTouchEmptyLength
// signature: DWS-native: procedure GUICurrentGroupDataViewerSelectionBorderTouchEmptyLength(atouchemptylength: Float)
// body_size: 66
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUICurrentGroupDataViewerSelectionBorderTouchEmptyLength(atouchemptylength:
   Float) */

void __stdcall GUICurrentGroupDataViewerSelectionBorderTouchEmptyLength(float atouchemptylength)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  if (*(int *)(*(int *)(iVar1 + 0xe8) + 0xa4) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
    *(float *)(*(int *)(*(int *)(iVar1 + 0xe8) + 0xb4) + 0x4c) = atouchemptylength;
  }
  return;
}


// ====================================================================== //
// addr:      0067948c
// name:      GUICurrentGroupDataViewerSelectionBorderTouchEnabled
// signature: DWS-native: procedure GUICurrentGroupDataViewerSelectionBorderTouchEnabled(atouchenabled: boolean)
// body_size: 66
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUICurrentGroupDataViewerSelectionBorderTouchEnabled(atouchenabled:
   boolean) */

void __stdcall GUICurrentGroupDataViewerSelectionBorderTouchEnabled(bool atouchenabled)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  if (*(int *)(*(int *)(iVar1 + 0xe8) + 0xa4) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
    *(bool *)(*(int *)(*(int *)(iVar1 + 0xe8) + 0xb4) + 0x50) = atouchenabled;
  }
  return;
}


// ====================================================================== //
// addr:      00679404
// name:      GUICurrentGroupDataViewerSelectionBorderTouchLength
// signature: DWS-native: procedure GUICurrentGroupDataViewerSelectionBorderTouchLength(atouchlength: Float)
// body_size: 66
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUICurrentGroupDataViewerSelectionBorderTouchLength(atouchlength: Float) */

void __stdcall GUICurrentGroupDataViewerSelectionBorderTouchLength(float atouchlength)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  if (*(int *)(*(int *)(iVar1 + 0xe8) + 0xa4) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
    *(float *)(*(int *)(*(int *)(iVar1 + 0xe8) + 0xb4) + 0x48) = atouchlength;
  }
  return;
}


// ====================================================================== //
// addr:      006787b8
// name:      GetGUICurrentMouseCoord
// signature: DWS-native: procedure GetGUICurrentMouseCoord(var ax, ay: Integer)
// body_size: 42
// callers (0): (none)
// callees (2): FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGUICurrentMouseCoord(var ax, ay: Integer) */

void __stdcall GetGUICurrentMouseCoord(int *ax,int ay)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  *ax = *(int *)(iVar1 + 0x368);
  *(undefined4 *)ay = *(undefined4 *)(iVar1 + 0x36c);
  return;
}


