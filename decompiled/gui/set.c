// =============================================================== //
// Bucket: gui/set
// Functions: 17
// =============================================================== //
//
// Table of contents:
//   GUISetCurrentGroupDataViewerSelectionByPlayerHandle          @ 00679018  body=50, callers=0
//   GUISetCursorPos                                              @ 0067de78  body=18, callers=0
//   GUISetDataViewerZoneColor                                    @ 0067b9d8  body=117, callers=0
//   GUISetDataViewerZoneColorExt                                 @ 0067bacc  body=123, callers=0
//   GUISetGroupDataViewerAutoDestroy                             @ 00678d00  body=35, callers=0
//   GUISetGroupDataViewerBlinked                                 @ 00678b98  body=35, callers=0
//   GUISetGroupDataViewerBlinkingCount                           @ 00678bbc  body=35, callers=0
//   GUISetGroupDataViewerBlinkingFreq                            @ 00678be0  body=35, callers=0
//   GUISetGroupDataViewerCurrentSelectionEnabled                 @ 006791e8  body=66, callers=0
//   GUISetGroupDataViewerFade                                    @ 00678c04  body=35, callers=0
//   GUISetGroupDataViewerFadeCount                               @ 00678c28  body=35, callers=0
//   GUISetGroupDataViewerFadeFreq                                @ 00678c4c  body=35, callers=0
//   GUISetGroupDataViewerMatName                                 @ 00678b50  body=69, callers=0
//   GUISetGroupDataViewerMaxDistance                             @ 00678cdc  body=35, callers=0
//   GUISetGroupDataViewerMidDistance                             @ 00678cb8  body=35, callers=0
//   GUISetGroupDataViewerMinDistance                             @ 00678c94  body=35, callers=0
//   GUISetGroupDataViewerSize                                    @ 00678c70  body=35, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      00679018
// name:      GUISetCurrentGroupDataViewerSelectionByPlayerHandle
// signature: DWS-native: procedure GUISetCurrentGroupDataViewerSelectionByPlayerHandle(aplhandle:integer)
// body_size: 50
// callers (0): (none)
// callees (4): FUN_005d84b4, FUN_00706180, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUISetCurrentGroupDataViewerSelectionByPlayerHandle(aplhandle:integer) */

void __stdcall GUISetCurrentGroupDataViewerSelectionByPlayerHandle(int aplhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  uVar1 = FUN_00706180(uVar1,aplhandle);
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_007101f0(*(undefined4 *)(iVar2 + 0x4c));
  FUN_005d84b4(*(undefined4 *)(iVar2 + 0xe8),uVar1);
  return;
}


// ====================================================================== //
// addr:      0067de78
// name:      GUISetCursorPos
// signature: DWS-native: procedure GUISetCursorPos(screenx, screeny: Integer)
// body_size: 18
// callers (0): (none)
// callees (1): FUN_0057a978
// ====================================================================== //


/* DWS-native: procedure GUISetCursorPos(screenx, screeny: Integer) */

void __stdcall GUISetCursorPos(int screenx,int screeny)

{
  FUN_0057a978(screenx,screeny);
  return;
}


// ====================================================================== //
// addr:      0067b9d8
// name:      GUISetDataViewerZoneColor
// signature: DWS-native: procedure GUISetDataViewerZoneColor(cindex: Integer; cinr, cing, cinb, cina, coutr, coutg, coutb, couta: Float)
// body_size: 117
// callers (0): (none)
// callees (4): FUN_004a21e8, FUN_005d9008, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* WARNING: Type propagation algorithm not settling */
/* DWS-native: procedure GUISetDataViewerZoneColor(cindex: Integer; cinr, cing, cinb, cina, coutr,
   coutg, coutb, couta: Float) */

void __stdcall
GUISetDataViewerZoneColor
          (int cindex,float cinr,float cing,float cinb,float cina,float coutr,float coutg,
          float coutb,float couta)

{
  int iVar1;
  undefined4 *puVar2;
  undefined4 *puVar3;
  byte bVar4;
  undefined4 auStack_17f0 [1524];
  undefined4 local_14;
  
  bVar4 = 0;
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_005d9008(*(undefined4 *)(*(int *)(iVar1 + 0xe8) + 0xb8),cindex);
  if (iVar1 != 0) {
    FUN_004a21e8(&stack0xffffffec);
    puVar2 = (undefined4 *)(iVar1 + 0x14 + (uint)bVar4 * -8);
    *(undefined4 *)(iVar1 + 0x10) = local_14;
    puVar3 = puVar2 + (uint)bVar4 * -2 + 1;
    *puVar2 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar4 * 0xfffffffe * 4);
    *puVar3 = *(undefined4 *)(&stack0xfffffff4 + (uint)bVar4 * -8 + (uint)bVar4 * -8);
    puVar3[(uint)bVar4 * -2 + 1] =
         *(undefined4 *)
          ((int)(&stack0xfffffff4 + (uint)bVar4 * -8 + (uint)bVar4 * -8) +
          ((uint)bVar4 * -2 + 1) * 4);
    FUN_004a21e8(&stack0xffffffec);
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
// addr:      0067bacc
// name:      GUISetDataViewerZoneColorExt
// signature: DWS-native: procedure GUISetDataViewerZoneColorExt(cindex: Integer; csizescale, cinr, cing, cinb, cina, coutr, coutg, coutb, couta: Float)
// body_size: 123
// callers (0): (none)
// callees (4): FUN_004a21e8, FUN_005d9008, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* WARNING: Type propagation algorithm not settling */
/* DWS-native: procedure GUISetDataViewerZoneColorExt(cindex: Integer; csizescale, cinr, cing, cinb,
   cina, coutr, coutg, coutb, couta: Float) */

void __stdcall
GUISetDataViewerZoneColorExt
          (int cindex,float csizescale,float cinr,float cing,float cinb,float cina,float coutr,
          float coutg,float coutb,float couta)

{
  int iVar1;
  undefined4 *puVar2;
  undefined4 *puVar3;
  byte bVar4;
  undefined4 auStack_17f0 [1524];
  undefined4 local_14;
  
  bVar4 = 0;
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_005d9008(*(undefined4 *)(*(int *)(iVar1 + 0xe8) + 0xb8),cindex);
  if (iVar1 != 0) {
    *(float *)(iVar1 + 0x34) = csizescale;
    FUN_004a21e8(&stack0xffffffec);
    puVar2 = (undefined4 *)(iVar1 + 0x14 + (uint)bVar4 * -8);
    *(undefined4 *)(iVar1 + 0x10) = local_14;
    puVar3 = puVar2 + (uint)bVar4 * -2 + 1;
    *puVar2 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar4 * 0xfffffffe * 4);
    *puVar3 = *(undefined4 *)(&stack0xfffffff4 + (uint)bVar4 * -8 + (uint)bVar4 * -8);
    puVar3[(uint)bVar4 * -2 + 1] =
         *(undefined4 *)
          ((int)(&stack0xfffffff4 + (uint)bVar4 * -8 + (uint)bVar4 * -8) +
          ((uint)bVar4 * -2 + 1) * 4);
    FUN_004a21e8(&stack0xffffffec);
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
// addr:      00678d00
// name:      GUISetGroupDataViewerAutoDestroy
// signature: DWS-native: procedure GUISetGroupDataViewerAutoDestroy(avalue:Boolean)
// body_size: 35
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUISetGroupDataViewerAutoDestroy(avalue:Boolean) */

void __stdcall GUISetGroupDataViewerAutoDestroy(bool avalue)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(bool *)(*(int *)(iVar1 + 0xe8) + 0xf4) = avalue;
  return;
}


// ====================================================================== //
// addr:      00678b98
// name:      GUISetGroupDataViewerBlinked
// signature: DWS-native: procedure GUISetGroupDataViewerBlinked(avalue:boolean)
// body_size: 35
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUISetGroupDataViewerBlinked(avalue:boolean) */

void __stdcall GUISetGroupDataViewerBlinked(bool avalue)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(bool *)(*(int *)(iVar1 + 0xe8) + 0xcc) = avalue;
  return;
}


// ====================================================================== //
// addr:      00678bbc
// name:      GUISetGroupDataViewerBlinkingCount
// signature: DWS-native: procedure GUISetGroupDataViewerBlinkingCount(avalue:integer)
// body_size: 35
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUISetGroupDataViewerBlinkingCount(avalue:integer) */

void __stdcall GUISetGroupDataViewerBlinkingCount(int avalue)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(int *)(*(int *)(iVar1 + 0xe8) + 0xd0) = avalue;
  return;
}


// ====================================================================== //
// addr:      00678be0
// name:      GUISetGroupDataViewerBlinkingFreq
// signature: DWS-native: procedure GUISetGroupDataViewerBlinkingFreq(avalue:Float)
// body_size: 35
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUISetGroupDataViewerBlinkingFreq(avalue:Float) */

void __stdcall GUISetGroupDataViewerBlinkingFreq(float avalue)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(float *)(*(int *)(iVar1 + 0xe8) + 0xd4) = avalue;
  return;
}


// ====================================================================== //
// addr:      006791e8
// name:      GUISetGroupDataViewerCurrentSelectionEnabled
// signature: DWS-native: procedure GUISetGroupDataViewerCurrentSelectionEnabled(avalue: Boolean)
// body_size: 66
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUISetGroupDataViewerCurrentSelectionEnabled(avalue: Boolean) */

void __stdcall GUISetGroupDataViewerCurrentSelectionEnabled(bool avalue)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  if (*(int *)(*(int *)(iVar1 + 0xe8) + 0xf8) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
    *(bool *)(*(int *)(*(int *)(iVar1 + 0xe8) + 0xf8) + 0x10) = avalue;
  }
  return;
}


// ====================================================================== //
// addr:      00678c04
// name:      GUISetGroupDataViewerFade
// signature: DWS-native: procedure GUISetGroupDataViewerFade(avalue:boolean)
// body_size: 35
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUISetGroupDataViewerFade(avalue:boolean) */

void __stdcall GUISetGroupDataViewerFade(bool avalue)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(bool *)(*(int *)(iVar1 + 0xe8) + 0xd8) = avalue;
  return;
}


// ====================================================================== //
// addr:      00678c28
// name:      GUISetGroupDataViewerFadeCount
// signature: DWS-native: procedure GUISetGroupDataViewerFadeCount(avalue:integer)
// body_size: 35
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUISetGroupDataViewerFadeCount(avalue:integer) */

void __stdcall GUISetGroupDataViewerFadeCount(int avalue)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(int *)(*(int *)(iVar1 + 0xe8) + 0xdc) = avalue;
  return;
}


// ====================================================================== //
// addr:      00678c4c
// name:      GUISetGroupDataViewerFadeFreq
// signature: DWS-native: procedure GUISetGroupDataViewerFadeFreq(avalue:Float)
// body_size: 35
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUISetGroupDataViewerFadeFreq(avalue:Float) */

void __stdcall GUISetGroupDataViewerFadeFreq(float avalue)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(float *)(*(int *)(iVar1 + 0xe8) + 0xe0) = avalue;
  return;
}


// ====================================================================== //
// addr:      00678b50
// name:      GUISetGroupDataViewerMatName
// signature: DWS-native: procedure GUISetGroupDataViewerMatName(const matname:String)
// body_size: 69
// callers (0): (none)
// callees (3): FUN_007101f0, FUN_00870ae0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUISetGroupDataViewerMatName(const matname:String) */

void __stdcall GUISetGroupDataViewerMatName(char *matname)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  uVar2 = FUN_00870ae0(*(undefined4 *)(*(int *)(iVar1 + 0xe8) + 0xb0),matname);
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(undefined4 *)(*(int *)(iVar1 + 0xe8) + 200) = uVar2;
  return;
}


// ====================================================================== //
// addr:      00678cdc
// name:      GUISetGroupDataViewerMaxDistance
// signature: DWS-native: procedure GUISetGroupDataViewerMaxDistance(avalue:Float)
// body_size: 35
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUISetGroupDataViewerMaxDistance(avalue:Float) */

void __stdcall GUISetGroupDataViewerMaxDistance(float avalue)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(float *)(*(int *)(iVar1 + 0xe8) + 0xf0) = avalue;
  return;
}


// ====================================================================== //
// addr:      00678cb8
// name:      GUISetGroupDataViewerMidDistance
// signature: DWS-native: procedure GUISetGroupDataViewerMidDistance(avalue:Float)
// body_size: 35
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUISetGroupDataViewerMidDistance(avalue:Float) */

void __stdcall GUISetGroupDataViewerMidDistance(float avalue)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(float *)(*(int *)(iVar1 + 0xe8) + 0xec) = avalue;
  return;
}


// ====================================================================== //
// addr:      00678c94
// name:      GUISetGroupDataViewerMinDistance
// signature: DWS-native: procedure GUISetGroupDataViewerMinDistance(avalue:Float)
// body_size: 35
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUISetGroupDataViewerMinDistance(avalue:Float) */

void __stdcall GUISetGroupDataViewerMinDistance(float avalue)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(float *)(*(int *)(iVar1 + 0xe8) + 0xe8) = avalue;
  return;
}


// ====================================================================== //
// addr:      00678c70
// name:      GUISetGroupDataViewerSize
// signature: DWS-native: procedure GUISetGroupDataViewerSize(avalue:Float)
// body_size: 35
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUISetGroupDataViewerSize(avalue:Float) */

void __stdcall GUISetGroupDataViewerSize(float avalue)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  *(float *)(*(int *)(iVar1 + 0xe8) + 0xe4) = avalue;
  return;
}


