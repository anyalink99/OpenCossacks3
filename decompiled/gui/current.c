// =============================================================== //
// Bucket: gui/current
// Functions: 11
// =============================================================== //
//
// Table of contents:
//   GUICurrentGroupDataViewerSelectionApplyProperties            @ 006791ac  body=59, c=0/3
//   GUICurrentGroupDataViewerSelectionBorderAngleStep            @ 006793c0  body=66, c=0/2
//   GUICurrentGroupDataViewerSelectionBorderColorInside          @ 00679270  body=99, c=0/3
//   GUICurrentGroupDataViewerSelectionBorderColorOutside         @ 006792d4  body=99, c=0/3
//   GUICurrentGroupDataViewerSelectionBorderOffset               @ 0067937c  body=66, c=0/2
//   GUICurrentGroupDataViewerSelectionBorderRayCastEnabled       @ 0067922c  body=66, c=0/2
//   GUICurrentGroupDataViewerSelectionBorderSize                 @ 00679338  body=66, c=0/2
//   GUICurrentGroupDataViewerSelectionBorderTouchEmptyLength     @ 00679448  body=66, c=0/2
//   GUICurrentGroupDataViewerSelectionBorderTouchEnabled         @ 0067948c  body=66, c=0/2
//   GUICurrentGroupDataViewerSelectionBorderTouchLength          @ 00679404  body=66, c=0/2
//   GetGUICurrentMouseCoord                                      @ 006787b8  body=42, c=0/2
//
// =============================================================== //

// --- GUICurrentGroupDataViewerSelectionApplyProperties  @006791ac  body=59  c=0/3 ---
//   callees: FUN_005d89c4, GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure GUICurrentGroupDataViewerSelectionApplyProperties */

void __stdcall GUICurrentGroupDataViewerSelectionApplyProperties(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  if (*(int *)(*(int *)(puVar1 + 0xe8) + 0xf8) != 0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
    FUN_005d89c4(*(undefined4 *)(*(int *)(puVar1 + 0xe8) + 0xf8));
  }
  return;
}


// --- GUICurrentGroupDataViewerSelectionBorderAngleStep  @006793c0  body=66  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure GUICurrentGroupDataViewerSelectionBorderAngleStep(aanglestep: Float) */

void __stdcall GUICurrentGroupDataViewerSelectionBorderAngleStep(float aanglestep)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  if (*(int *)(*(int *)(puVar1 + 0xe8) + 0xa4) != 0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
    *(float *)(*(int *)(*(int *)(puVar1 + 0xe8) + 0xb4) + 0x54) = aanglestep;
  }
  return;
}


// --- GUICurrentGroupDataViewerSelectionBorderColorInside  @00679270  body=99  c=0/3 ---
//   callees: FUN_004a21e8, GetDMScriptRoot, GetUIRootManager


/* WARNING: Type propagation algorithm not settling */
/* DWS-native: procedure GUICurrentGroupDataViewerSelectionBorderColorInside(r: Float; g: Float; b:
   Float; a: Float) */

void __stdcall GUICurrentGroupDataViewerSelectionBorderColorInside(float r,float g,float b,float a)

{
  undefined *puVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  undefined4 *puVar2;
  undefined4 *puVar3;
  byte bVar4;
  undefined4 auStackY_17f0 [1521];
  undefined4 local_14;
  
  bVar4 = 0;
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  if (*(int *)(*(int *)(puVar1 + 0xe8) + 0xa4) != 0) {
    FUN_004a21e8(&stack0xffffffec,extraout_EDX,extraout_ECX,a,b,g,r);
    puVar1 = GetDMScriptRoot();
    puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
    puVar2 = (undefined4 *)(*(int *)(*(int *)(puVar1 + 0xe8) + 0xb4) + 0x24 + (uint)bVar4 * -8);
    *(undefined4 *)(*(int *)(*(int *)(puVar1 + 0xe8) + 0xb4) + 0x20) = local_14;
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


// --- GUICurrentGroupDataViewerSelectionBorderColorOutside  @006792d4  body=99  c=0/3 ---
//   callees: FUN_004a21e8, GetDMScriptRoot, GetUIRootManager


/* WARNING: Type propagation algorithm not settling */
/* DWS-native: procedure GUICurrentGroupDataViewerSelectionBorderColorOutside(r: Float; g: Float; b:
   Float; a: Float) */

void __stdcall GUICurrentGroupDataViewerSelectionBorderColorOutside(float r,float g,float b,float a)

{
  undefined *puVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  undefined4 *puVar2;
  undefined4 *puVar3;
  byte bVar4;
  undefined4 auStackY_17f0 [1521];
  undefined4 local_14;
  
  bVar4 = 0;
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  if (*(int *)(*(int *)(puVar1 + 0xe8) + 0xa4) != 0) {
    FUN_004a21e8(&stack0xffffffec,extraout_EDX,extraout_ECX,a,b,g,r);
    puVar1 = GetDMScriptRoot();
    puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
    puVar2 = (undefined4 *)(*(int *)(*(int *)(puVar1 + 0xe8) + 0xb4) + 0x34 + (uint)bVar4 * -8);
    *(undefined4 *)(*(int *)(*(int *)(puVar1 + 0xe8) + 0xb4) + 0x30) = local_14;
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


// --- GUICurrentGroupDataViewerSelectionBorderOffset  @0067937c  body=66  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure GUICurrentGroupDataViewerSelectionBorderOffset(aoffset: Float) */

void __stdcall GUICurrentGroupDataViewerSelectionBorderOffset(float aoffset)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  if (*(int *)(*(int *)(puVar1 + 0xe8) + 0xa4) != 0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
    *(float *)(*(int *)(*(int *)(puVar1 + 0xe8) + 0xb4) + 0x44) = aoffset;
  }
  return;
}


// --- GUICurrentGroupDataViewerSelectionBorderRayCastEnabled  @0067922c  body=66  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure GUICurrentGroupDataViewerSelectionBorderRayCastEnabled(araycastenabled:
   boolean) */

void __stdcall GUICurrentGroupDataViewerSelectionBorderRayCastEnabled(bool araycastenabled)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  if (*(int *)(*(int *)(puVar1 + 0xe8) + 0xa4) != 0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
    *(bool *)(*(int *)(*(int *)(puVar1 + 0xe8) + 0xb4) + 0x1c) = araycastenabled;
  }
  return;
}


// --- GUICurrentGroupDataViewerSelectionBorderSize  @00679338  body=66  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure GUICurrentGroupDataViewerSelectionBorderSize(asize: Float) */

void __stdcall GUICurrentGroupDataViewerSelectionBorderSize(float asize)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  if (*(int *)(*(int *)(puVar1 + 0xe8) + 0xa4) != 0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
    *(float *)(*(int *)(*(int *)(puVar1 + 0xe8) + 0xb4) + 0x40) = asize;
  }
  return;
}


// --- GUICurrentGroupDataViewerSelectionBorderTouchEmptyLength  @00679448  body=66  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure GUICurrentGroupDataViewerSelectionBorderTouchEmptyLength(atouchemptylength:
   Float) */

void __stdcall GUICurrentGroupDataViewerSelectionBorderTouchEmptyLength(float atouchemptylength)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  if (*(int *)(*(int *)(puVar1 + 0xe8) + 0xa4) != 0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
    *(float *)(*(int *)(*(int *)(puVar1 + 0xe8) + 0xb4) + 0x4c) = atouchemptylength;
  }
  return;
}


// --- GUICurrentGroupDataViewerSelectionBorderTouchEnabled  @0067948c  body=66  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure GUICurrentGroupDataViewerSelectionBorderTouchEnabled(atouchenabled:
   boolean) */

void __stdcall GUICurrentGroupDataViewerSelectionBorderTouchEnabled(bool atouchenabled)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  if (*(int *)(*(int *)(puVar1 + 0xe8) + 0xa4) != 0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
    *(bool *)(*(int *)(*(int *)(puVar1 + 0xe8) + 0xb4) + 0x50) = atouchenabled;
  }
  return;
}


// --- GUICurrentGroupDataViewerSelectionBorderTouchLength  @00679404  body=66  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure GUICurrentGroupDataViewerSelectionBorderTouchLength(atouchlength: Float) */

void __stdcall GUICurrentGroupDataViewerSelectionBorderTouchLength(float atouchlength)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  if (*(int *)(*(int *)(puVar1 + 0xe8) + 0xa4) != 0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
    *(float *)(*(int *)(*(int *)(puVar1 + 0xe8) + 0xb4) + 0x48) = atouchlength;
  }
  return;
}


// --- GetGUICurrentMouseCoord  @006787b8  body=42  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GetGUICurrentMouseCoord(var ax, ay: Integer) */

void __stdcall GetGUICurrentMouseCoord(int *ax,int ay)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
  *ax = *(int *)(puVar1 + 0x368);
  *(undefined4 *)ay = *(undefined4 *)(puVar1 + 0x36c);
  return;
}


