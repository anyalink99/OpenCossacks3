// =============================================================== //
// Bucket: gui/set
// Functions: 17
// =============================================================== //
//
// Table of contents:
//   GUISetCurrentGroupDataViewerSelectionByPlayerHandle          @ 00679018  body=50, c=0/4
//   GUISetCursorPos                                              @ 0067de78  body=18, c=0/1
//   GUISetDataViewerZoneColor                                    @ 0067b9d8  body=117, c=0/4
//   GUISetDataViewerZoneColorExt                                 @ 0067bacc  body=123, c=0/4
//   GUISetGroupDataViewerAutoDestroy                             @ 00678d00  body=35, c=0/2
//   GUISetGroupDataViewerBlinked                                 @ 00678b98  body=35, c=0/2
//   GUISetGroupDataViewerBlinkingCount                           @ 00678bbc  body=35, c=0/2
//   GUISetGroupDataViewerBlinkingFreq                            @ 00678be0  body=35, c=0/2
//   GUISetGroupDataViewerCurrentSelectionEnabled                 @ 006791e8  body=66, c=0/2
//   GUISetGroupDataViewerFade                                    @ 00678c04  body=35, c=0/2
//   GUISetGroupDataViewerFadeCount                               @ 00678c28  body=35, c=0/2
//   GUISetGroupDataViewerFadeFreq                                @ 00678c4c  body=35, c=0/2
//   GUISetGroupDataViewerMatName                                 @ 00678b50  body=69, c=0/3
//   GUISetGroupDataViewerMaxDistance                             @ 00678cdc  body=35, c=0/2
//   GUISetGroupDataViewerMidDistance                             @ 00678cb8  body=35, c=0/2
//   GUISetGroupDataViewerMinDistance                             @ 00678c94  body=35, c=0/2
//   GUISetGroupDataViewerSize                                    @ 00678c70  body=35, c=0/2
//
// =============================================================== //

// --- GUISetCurrentGroupDataViewerSelectionByPlayerHandle  @00679018  body=50  c=0/4 ---
//   callees: FUN_005d84b4, GetDMScriptRoot, GetUIRootManager, ValidatePlayerHandle


/* DWS-native: procedure GUISetCurrentGroupDataViewerSelectionByPlayerHandle(aplhandle:integer) */

void __stdcall GUISetCurrentGroupDataViewerSelectionByPlayerHandle(int aplhandle)

{
  undefined *puVar1;
  TPlayer *pTVar2;
  
  puVar1 = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle(puVar1,aplhandle);
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  FUN_005d84b4(*(undefined4 *)(puVar1 + 0xe8),pTVar2);
  return;
}


// --- GUISetCursorPos  @0067de78  body=18  c=0/1 ---
//   callees: FUN_0057a978


/* DWS-native: procedure GUISetCursorPos(screenx, screeny: Integer) */

void __stdcall GUISetCursorPos(int screenx,int screeny)

{
  FUN_0057a978(screenx,screeny);
  return;
}


// --- GUISetDataViewerZoneColor  @0067b9d8  body=117  c=0/4 ---
//   callees: FUN_004a21e8, FUN_005d9008, GetDMScriptRoot, GetUIRootManager


/* WARNING: Type propagation algorithm not settling */
/* DWS-native: procedure GUISetDataViewerZoneColor(cindex: Integer; cinr, cing, cinb, cina, coutr,
   coutg, coutb, couta: Float) */

void __stdcall
GUISetDataViewerZoneColor
          (int cindex,float cinr,float cing,float cinb,float cina,float coutr,float coutg,
          float coutb,float couta)

{
  undefined *puVar1;
  int iVar2;
  undefined4 *puVar3;
  undefined4 *puVar4;
  byte bVar5;
  undefined4 auStack_17f0 [1524];
  undefined4 local_14;
  
  bVar5 = 0;
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  iVar2 = FUN_005d9008(*(undefined4 *)(*(int *)(puVar1 + 0xe8) + 0xb8),cindex);
  if (iVar2 != 0) {
    FUN_004a21e8(&stack0xffffffec);
    puVar3 = (undefined4 *)(iVar2 + 0x14 + (uint)bVar5 * -8);
    *(undefined4 *)(iVar2 + 0x10) = local_14;
    puVar4 = puVar3 + (uint)bVar5 * -2 + 1;
    *puVar3 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar5 * 0xfffffffe * 4);
    *puVar4 = *(undefined4 *)(&stack0xfffffff4 + (uint)bVar5 * -8 + (uint)bVar5 * -8);
    puVar4[(uint)bVar5 * -2 + 1] =
         *(undefined4 *)
          ((int)(&stack0xfffffff4 + (uint)bVar5 * -8 + (uint)bVar5 * -8) +
          ((uint)bVar5 * -2 + 1) * 4);
    FUN_004a21e8(&stack0xffffffec);
    puVar3 = (undefined4 *)(iVar2 + 0x24 + (uint)bVar5 * -8);
    *(undefined4 *)(iVar2 + 0x20) = local_14;
    puVar4 = puVar3 + (uint)bVar5 * -2 + 1;
    *puVar3 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar5 * 0xfffffffe * 4);
    *puVar4 = *(undefined4 *)(&stack0xfffffff4 + (uint)bVar5 * -8 + (uint)bVar5 * -8);
    puVar4[(uint)bVar5 * -2 + 1] =
         *(undefined4 *)
          ((int)(&stack0xfffffff4 + (uint)bVar5 * -8 + (uint)bVar5 * -8) +
          ((uint)bVar5 * -2 + 1) * 4);
  }
  return;
}


// --- GUISetDataViewerZoneColorExt  @0067bacc  body=123  c=0/4 ---
//   callees: FUN_004a21e8, FUN_005d9008, GetDMScriptRoot, GetUIRootManager


/* WARNING: Type propagation algorithm not settling */
/* DWS-native: procedure GUISetDataViewerZoneColorExt(cindex: Integer; csizescale, cinr, cing, cinb,
   cina, coutr, coutg, coutb, couta: Float) */

void __stdcall
GUISetDataViewerZoneColorExt
          (int cindex,float csizescale,float cinr,float cing,float cinb,float cina,float coutr,
          float coutg,float coutb,float couta)

{
  undefined *puVar1;
  int iVar2;
  undefined4 *puVar3;
  undefined4 *puVar4;
  byte bVar5;
  undefined4 auStack_17f0 [1524];
  undefined4 local_14;
  
  bVar5 = 0;
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  iVar2 = FUN_005d9008(*(undefined4 *)(*(int *)(puVar1 + 0xe8) + 0xb8),cindex);
  if (iVar2 != 0) {
    *(float *)(iVar2 + 0x34) = csizescale;
    FUN_004a21e8(&stack0xffffffec);
    puVar3 = (undefined4 *)(iVar2 + 0x14 + (uint)bVar5 * -8);
    *(undefined4 *)(iVar2 + 0x10) = local_14;
    puVar4 = puVar3 + (uint)bVar5 * -2 + 1;
    *puVar3 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar5 * 0xfffffffe * 4);
    *puVar4 = *(undefined4 *)(&stack0xfffffff4 + (uint)bVar5 * -8 + (uint)bVar5 * -8);
    puVar4[(uint)bVar5 * -2 + 1] =
         *(undefined4 *)
          ((int)(&stack0xfffffff4 + (uint)bVar5 * -8 + (uint)bVar5 * -8) +
          ((uint)bVar5 * -2 + 1) * 4);
    FUN_004a21e8(&stack0xffffffec);
    puVar3 = (undefined4 *)(iVar2 + 0x24 + (uint)bVar5 * -8);
    *(undefined4 *)(iVar2 + 0x20) = local_14;
    puVar4 = puVar3 + (uint)bVar5 * -2 + 1;
    *puVar3 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar5 * 0xfffffffe * 4);
    *puVar4 = *(undefined4 *)(&stack0xfffffff4 + (uint)bVar5 * -8 + (uint)bVar5 * -8);
    puVar4[(uint)bVar5 * -2 + 1] =
         *(undefined4 *)
          ((int)(&stack0xfffffff4 + (uint)bVar5 * -8 + (uint)bVar5 * -8) +
          ((uint)bVar5 * -2 + 1) * 4);
  }
  return;
}


// --- GUISetGroupDataViewerAutoDestroy  @00678d00  body=35  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure GUISetGroupDataViewerAutoDestroy(avalue:Boolean) */

void __stdcall GUISetGroupDataViewerAutoDestroy(bool avalue)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  *(bool *)(*(int *)(puVar1 + 0xe8) + 0xf4) = avalue;
  return;
}


// --- GUISetGroupDataViewerBlinked  @00678b98  body=35  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure GUISetGroupDataViewerBlinked(avalue:boolean) */

void __stdcall GUISetGroupDataViewerBlinked(bool avalue)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  *(bool *)(*(int *)(puVar1 + 0xe8) + 0xcc) = avalue;
  return;
}


// --- GUISetGroupDataViewerBlinkingCount  @00678bbc  body=35  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure GUISetGroupDataViewerBlinkingCount(avalue:integer) */

void __stdcall GUISetGroupDataViewerBlinkingCount(int avalue)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  *(int *)(*(int *)(puVar1 + 0xe8) + 0xd0) = avalue;
  return;
}


// --- GUISetGroupDataViewerBlinkingFreq  @00678be0  body=35  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure GUISetGroupDataViewerBlinkingFreq(avalue:Float) */

void __stdcall GUISetGroupDataViewerBlinkingFreq(float avalue)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  *(float *)(*(int *)(puVar1 + 0xe8) + 0xd4) = avalue;
  return;
}


// --- GUISetGroupDataViewerCurrentSelectionEnabled  @006791e8  body=66  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure GUISetGroupDataViewerCurrentSelectionEnabled(avalue: Boolean) */

void __stdcall GUISetGroupDataViewerCurrentSelectionEnabled(bool avalue)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  if (*(int *)(*(int *)(puVar1 + 0xe8) + 0xf8) != 0) {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
    *(bool *)(*(int *)(*(int *)(puVar1 + 0xe8) + 0xf8) + 0x10) = avalue;
  }
  return;
}


// --- GUISetGroupDataViewerFade  @00678c04  body=35  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure GUISetGroupDataViewerFade(avalue:boolean) */

void __stdcall GUISetGroupDataViewerFade(bool avalue)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  *(bool *)(*(int *)(puVar1 + 0xe8) + 0xd8) = avalue;
  return;
}


// --- GUISetGroupDataViewerFadeCount  @00678c28  body=35  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure GUISetGroupDataViewerFadeCount(avalue:integer) */

void __stdcall GUISetGroupDataViewerFadeCount(int avalue)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  *(int *)(*(int *)(puVar1 + 0xe8) + 0xdc) = avalue;
  return;
}


// --- GUISetGroupDataViewerFadeFreq  @00678c4c  body=35  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure GUISetGroupDataViewerFadeFreq(avalue:Float) */

void __stdcall GUISetGroupDataViewerFadeFreq(float avalue)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  *(float *)(*(int *)(puVar1 + 0xe8) + 0xe0) = avalue;
  return;
}


// --- GUISetGroupDataViewerMatName  @00678b50  body=69  c=0/3 ---
//   callees: FUN_00870ae0, GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure GUISetGroupDataViewerMatName(const matname:String) */

void __stdcall GUISetGroupDataViewerMatName(char *matname)

{
  undefined *puVar1;
  undefined4 uVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  uVar2 = FUN_00870ae0(*(undefined4 *)(*(int *)(puVar1 + 0xe8) + 0xb0),matname);
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  *(undefined4 *)(*(int *)(puVar1 + 0xe8) + 200) = uVar2;
  return;
}


// --- GUISetGroupDataViewerMaxDistance  @00678cdc  body=35  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure GUISetGroupDataViewerMaxDistance(avalue:Float) */

void __stdcall GUISetGroupDataViewerMaxDistance(float avalue)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  *(float *)(*(int *)(puVar1 + 0xe8) + 0xf0) = avalue;
  return;
}


// --- GUISetGroupDataViewerMidDistance  @00678cb8  body=35  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure GUISetGroupDataViewerMidDistance(avalue:Float) */

void __stdcall GUISetGroupDataViewerMidDistance(float avalue)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  *(float *)(*(int *)(puVar1 + 0xe8) + 0xec) = avalue;
  return;
}


// --- GUISetGroupDataViewerMinDistance  @00678c94  body=35  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure GUISetGroupDataViewerMinDistance(avalue:Float) */

void __stdcall GUISetGroupDataViewerMinDistance(float avalue)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  *(float *)(*(int *)(puVar1 + 0xe8) + 0xe8) = avalue;
  return;
}


// --- GUISetGroupDataViewerSize  @00678c70  body=35  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: procedure GUISetGroupDataViewerSize(avalue:Float) */

void __stdcall GUISetGroupDataViewerSize(float avalue)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetUIRootManager(*(undefined **)(puVar1 + 0x4c));
  *(float *)(*(int *)(puVar1 + 0xe8) + 0xe4) = avalue;
  return;
}


