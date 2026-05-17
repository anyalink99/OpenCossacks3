// =============================================================== //
// Bucket: gui/group
// Functions: 25
// =============================================================== //
//
// Table of contents:
//   GUIGroupHUDCollectionAddGameObject                           @ 0067add0  body=61, callers=0
//   GUIGroupHUDCollectionAddGroup                                @ 0067ac90  body=71, callers=0
//   GUIGroupHUDCollectionClear                                   @ 0067ad60  body=52, callers=0
//   GUIGroupHUDCollectionDeleteGameObject                        @ 0067ae10  body=55, callers=0
//   GUIGroupHUDCollectionDeleteGroup                             @ 0067acd8  body=67, callers=0
//   GUIGroupHUDCollectionDeletePlayer                            @ 0067ad1c  body=67, callers=0
//   GUIGroupHUDRestrictLinesClear                                @ 0067ae80  body=52, callers=0
//   GetGUIGroupHUDCollectionItemByGameObject                     @ 0067ad94  body=59, callers=0
//   GetGUIGroupHUDCollectionItemByGroup                          @ 0067ac48  body=71, callers=0
//   SetGUIGroupHUDAlwaysShow                                     @ 0067ab98  body=86, callers=0
//   SetGUIGroupHUDAutoDestroy                                    @ 0067a8d8  body=86, callers=0
//   SetGUIGroupHUDEnabled                                        @ 0067ae48  body=54, callers=0
//   SetGUIGroupHUDMaxDistance                                    @ 0067a9e0  body=86, callers=0
//   SetGUIGroupHUDMaxScale                                       @ 0067ab40  body=86, callers=0
//   SetGUIGroupHUDMaxScaleDistance                               @ 0067aa38  body=86, callers=0
//   SetGUIGroupHUDMidDistance                                    @ 0067a988  body=86, callers=0
//   SetGUIGroupHUDMinDistance                                    @ 0067a930  body=86, callers=0
//   SetGUIGroupHUDMinScale                                       @ 0067aae8  body=86, callers=0
//   SetGUIGroupHUDMinScaleDistance                               @ 0067aa90  body=86, callers=0
//   SetGUIGroupHUDReset                                          @ 0067a884  body=82, callers=0
//   SetGUIGroupHUDRestrictLinesAddBottom                         @ 0067aeb4  body=62, callers=0
//   SetGUIGroupHUDRestrictLinesAddLeft                           @ 0067af34  body=62, callers=0
//   SetGUIGroupHUDRestrictLinesAddRight                          @ 0067af74  body=62, callers=0
//   SetGUIGroupHUDRestrictLinesAddTop                            @ 0067aef4  body=62, callers=0
//   SetGUIGroupHUDTerrainOffset                                  @ 0067abf0  body=86, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      0067add0
// name:      GUIGroupHUDCollectionAddGameObject
// signature: DWS-native: function GUIGroupHUDCollectionAddGameObject(aindex: Integer; agameobject: Integer):Integer
// body_size: 61
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_005f39d8, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GUIGroupHUDCollectionAddGameObject(aindex: Integer; agameobject:
   Integer):Integer */

int __stdcall GUIGroupHUDCollectionAddGameObject(int aindex,int agameobject)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int unaff_ESI;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,aindex);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f2fa0);
    if (cVar1 != '\0') {
      unaff_ESI = FUN_005f39d8(iVar3,agameobject);
    }
  }
  return unaff_ESI;
}


// ====================================================================== //
// addr:      0067ac90
// name:      GUIGroupHUDCollectionAddGroup
// signature: DWS-native: function GUIGroupHUDCollectionAddGroup(aindex: Integer; agroup: Integer):Integer
// body_size: 71
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_005f391c, FUN_007060d8, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GUIGroupHUDCollectionAddGroup(aindex: Integer; agroup: Integer):Integer */

int __stdcall GUIGroupHUDCollectionAddGroup(int aindex,int agroup)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,aindex);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f2fa0), cVar1 != '\0')) {
    uVar2 = GetDMScriptRoot();
    uVar2 = FUN_007060d8(uVar2,agroup);
    iVar3 = FUN_005f391c(iVar3,uVar2);
    return iVar3;
  }
  return 0;
}


// ====================================================================== //
// addr:      0067ad60
// name:      GUIGroupHUDCollectionClear
// signature: DWS-native: procedure GUIGroupHUDCollectionClear(aindex: Integer)
// body_size: 52
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIGroupHUDCollectionClear(aindex: Integer) */

void __stdcall GUIGroupHUDCollectionClear(int aindex)

{
  char cVar1;
  undefined4 uVar2;
  int *piVar3;
  
  uVar2 = GetDMScriptRoot();
  piVar3 = (int *)FUN_007061c8(uVar2,aindex);
  if (piVar3 != (int *)0x0) {
    cVar1 = FUN_0040470c(piVar3,&PTR_FUN_005f2fa0);
    if (cVar1 != '\0') {
      (**(code **)(*piVar3 + 0x78))();
    }
  }
  return;
}


// ====================================================================== //
// addr:      0067ae10
// name:      GUIGroupHUDCollectionDeleteGameObject
// signature: DWS-native: procedure GUIGroupHUDCollectionDeleteGameObject(aindex: Integer; agameobject: Integer)
// body_size: 55
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_005f3b40, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIGroupHUDCollectionDeleteGameObject(aindex: Integer; agameobject:
   Integer) */

void __stdcall GUIGroupHUDCollectionDeleteGameObject(int aindex,int agameobject)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,aindex);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f2fa0);
    if (cVar1 != '\0') {
      FUN_005f3b40(iVar3,agameobject);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0067acd8
// name:      GUIGroupHUDCollectionDeleteGroup
// signature: DWS-native: procedure GUIGroupHUDCollectionDeleteGroup(aindex: Integer; agroup: Integer)
// body_size: 67
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_005f3a94, FUN_007060d8, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIGroupHUDCollectionDeleteGroup(aindex: Integer; agroup: Integer) */

void __stdcall GUIGroupHUDCollectionDeleteGroup(int aindex,int agroup)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,aindex);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f2fa0);
    if (cVar1 != '\0') {
      uVar2 = GetDMScriptRoot();
      uVar2 = FUN_007060d8(uVar2,agroup);
      FUN_005f3a94(iVar3,uVar2);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0067ad1c
// name:      GUIGroupHUDCollectionDeletePlayer
// signature: DWS-native: procedure GUIGroupHUDCollectionDeletePlayer(aindex: Integer; aplayer: Integer)
// body_size: 67
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_005f3aac, FUN_00706180, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIGroupHUDCollectionDeletePlayer(aindex: Integer; aplayer: Integer) */

void __stdcall GUIGroupHUDCollectionDeletePlayer(int aindex,int aplayer)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,aindex);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f2fa0);
    if (cVar1 != '\0') {
      uVar2 = GetDMScriptRoot();
      uVar2 = FUN_00706180(uVar2,aplayer);
      FUN_005f3aac(iVar3,uVar2);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0067ae80
// name:      GUIGroupHUDRestrictLinesClear
// signature: DWS-native: procedure GUIGroupHUDRestrictLinesClear(aindex: Integer)
// body_size: 52
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_005f3d64, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIGroupHUDRestrictLinesClear(aindex: Integer) */

void __stdcall GUIGroupHUDRestrictLinesClear(int aindex)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,aindex);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f2fa0);
    if (cVar1 != '\0') {
      FUN_005f3d64(iVar3);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0067ad94
// name:      GetGUIGroupHUDCollectionItemByGameObject
// signature: DWS-native: function GetGUIGroupHUDCollectionItemByGameObject(aindex: Integer; agameobject: Integer):Integer
// body_size: 59
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_005f3ba8, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIGroupHUDCollectionItemByGameObject(aindex: Integer; agameobject:
   Integer):Integer */

int __stdcall GetGUIGroupHUDCollectionItemByGameObject(int aindex,int agameobject)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,aindex);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f2fa0), cVar1 != '\0')) {
    iVar3 = FUN_005f3ba8(iVar3,agameobject);
    return iVar3;
  }
  return 0;
}


// ====================================================================== //
// addr:      0067ac48
// name:      GetGUIGroupHUDCollectionItemByGroup
// signature: DWS-native: function GetGUIGroupHUDCollectionItemByGroup(aindex: Integer; agroup: Integer):Integer
// body_size: 71
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_005f3b58, FUN_007060d8, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIGroupHUDCollectionItemByGroup(aindex: Integer; agroup:
   Integer):Integer */

int __stdcall GetGUIGroupHUDCollectionItemByGroup(int aindex,int agroup)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,aindex);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f2fa0), cVar1 != '\0')) {
    uVar2 = GetDMScriptRoot();
    uVar2 = FUN_007060d8(uVar2,agroup);
    iVar3 = FUN_005f3b58(iVar3,uVar2);
    return iVar3;
  }
  return 0;
}


// ====================================================================== //
// addr:      0067ab98
// name:      SetGUIGroupHUDAlwaysShow
// signature: DWS-native: procedure SetGUIGroupHUDAlwaysShow (aindex: Integer; avalue: Boolean)
// body_size: 86
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIGroupHUDAlwaysShow (aindex: Integer; avalue: Boolean) */

void __stdcall SetGUIGroupHUDAlwaysShow(int aindex,bool avalue)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,aindex);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f2fa0), cVar1 != '\0')) {
    *(bool *)(iVar3 + 0x188) = avalue;
    return;
  }
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f2de0), cVar1 != '\0')) {
    *(bool *)(iVar3 + 0x191) = avalue;
  }
  return;
}


// ====================================================================== //
// addr:      0067a8d8
// name:      SetGUIGroupHUDAutoDestroy
// signature: DWS-native: procedure SetGUIGroupHUDAutoDestroy(aindex: Integer; avalue: Boolean)
// body_size: 86
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIGroupHUDAutoDestroy(aindex: Integer; avalue: Boolean) */

void __stdcall SetGUIGroupHUDAutoDestroy(int aindex,bool avalue)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,aindex);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f2fa0), cVar1 != '\0')) {
    *(bool *)(iVar3 + 0x1a4) = avalue;
    return;
  }
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f2de0), cVar1 != '\0')) {
    *(bool *)(iVar3 + 0x1ac) = avalue;
  }
  return;
}


// ====================================================================== //
// addr:      0067ae48
// name:      SetGUIGroupHUDEnabled
// signature: DWS-native: procedure SetGUIGroupHUDEnabled(aindex: Integer; avalue: Boolean)
// body_size: 54
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIGroupHUDEnabled(aindex: Integer; avalue: Boolean) */

void __stdcall SetGUIGroupHUDEnabled(int aindex,bool avalue)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,aindex);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f2de0);
    if (cVar1 != '\0') {
      *(bool *)(iVar3 + 0x1b8) = avalue;
    }
  }
  return;
}


// ====================================================================== //
// addr:      0067a9e0
// name:      SetGUIGroupHUDMaxDistance
// signature: DWS-native: procedure SetGUIGroupHUDMaxDistance(aindex: Integer; avalue: Float)
// body_size: 86
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIGroupHUDMaxDistance(aindex: Integer; avalue: Float) */

void __stdcall SetGUIGroupHUDMaxDistance(int aindex,float avalue)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,aindex);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f2fa0), cVar1 != '\0')) {
    *(float *)(iVar3 + 0x198) = avalue;
    return;
  }
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f2de0), cVar1 != '\0')) {
    *(float *)(iVar3 + 0x1a0) = avalue;
  }
  return;
}


// ====================================================================== //
// addr:      0067ab40
// name:      SetGUIGroupHUDMaxScale
// signature: DWS-native: procedure SetGUIGroupHUDMaxScale(aindex: Integer; avalue: Float)
// body_size: 86
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIGroupHUDMaxScale(aindex: Integer; avalue: Float) */

void __stdcall SetGUIGroupHUDMaxScale(int aindex,float avalue)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,aindex);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f2fa0), cVar1 != '\0')) {
    *(float *)(iVar3 + 0x1a8) = avalue;
    return;
  }
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f2de0), cVar1 != '\0')) {
    *(float *)(iVar3 + 0x1b0) = avalue;
  }
  return;
}


// ====================================================================== //
// addr:      0067aa38
// name:      SetGUIGroupHUDMaxScaleDistance
// signature: DWS-native: procedure SetGUIGroupHUDMaxScaleDistance(aindex: Integer; avalue: Float)
// body_size: 86
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIGroupHUDMaxScaleDistance(aindex: Integer; avalue: Float) */

void __stdcall SetGUIGroupHUDMaxScaleDistance(int aindex,float avalue)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,aindex);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f2fa0), cVar1 != '\0')) {
    *(float *)(iVar3 + 0x1a0) = avalue;
    return;
  }
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f2de0), cVar1 != '\0')) {
    *(float *)(iVar3 + 0x1a8) = avalue;
  }
  return;
}


// ====================================================================== //
// addr:      0067a988
// name:      SetGUIGroupHUDMidDistance
// signature: DWS-native: procedure SetGUIGroupHUDMidDistance(aindex: Integer; avalue: Float)
// body_size: 86
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIGroupHUDMidDistance(aindex: Integer; avalue: Float) */

void __stdcall SetGUIGroupHUDMidDistance(int aindex,float avalue)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,aindex);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f2fa0), cVar1 != '\0')) {
    *(float *)(iVar3 + 0x18c) = avalue;
    return;
  }
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f2de0), cVar1 != '\0')) {
    *(float *)(iVar3 + 0x194) = avalue;
  }
  return;
}


// ====================================================================== //
// addr:      0067a930
// name:      SetGUIGroupHUDMinDistance
// signature: DWS-native: procedure SetGUIGroupHUDMinDistance(aindex: Integer; avalue: Float)
// body_size: 86
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIGroupHUDMinDistance(aindex: Integer; avalue: Float) */

void __stdcall SetGUIGroupHUDMinDistance(int aindex,float avalue)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,aindex);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f2fa0), cVar1 != '\0')) {
    *(float *)(iVar3 + 400) = avalue;
    return;
  }
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f2de0), cVar1 != '\0')) {
    *(float *)(iVar3 + 0x198) = avalue;
  }
  return;
}


// ====================================================================== //
// addr:      0067aae8
// name:      SetGUIGroupHUDMinScale
// signature: DWS-native: procedure SetGUIGroupHUDMinScale(aindex: Integer; avalue: Float)
// body_size: 86
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIGroupHUDMinScale(aindex: Integer; avalue: Float) */

void __stdcall SetGUIGroupHUDMinScale(int aindex,float avalue)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,aindex);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f2fa0), cVar1 != '\0')) {
    *(float *)(iVar3 + 0x1ac) = avalue;
    return;
  }
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f2de0), cVar1 != '\0')) {
    *(float *)(iVar3 + 0x1b4) = avalue;
  }
  return;
}


// ====================================================================== //
// addr:      0067aa90
// name:      SetGUIGroupHUDMinScaleDistance
// signature: DWS-native: procedure SetGUIGroupHUDMinScaleDistance(aindex: Integer; avalue: Float)
// body_size: 86
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIGroupHUDMinScaleDistance(aindex: Integer; avalue: Float) */

void __stdcall SetGUIGroupHUDMinScaleDistance(int aindex,float avalue)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,aindex);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f2fa0), cVar1 != '\0')) {
    *(float *)(iVar3 + 0x19c) = avalue;
    return;
  }
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f2de0), cVar1 != '\0')) {
    *(float *)(iVar3 + 0x1a4) = avalue;
  }
  return;
}


// ====================================================================== //
// addr:      0067a884
// name:      SetGUIGroupHUDReset
// signature: DWS-native: procedure SetGUIGroupHUDReset(aindex: Integer)
// body_size: 82
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_005f3178, FUN_005f3bf8, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIGroupHUDReset(aindex: Integer) */

void __stdcall SetGUIGroupHUDReset(int aindex)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,aindex);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f2fa0), cVar1 != '\0')) {
    FUN_005f3bf8(iVar3);
    return;
  }
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f2de0), cVar1 != '\0')) {
    FUN_005f3178(iVar3);
  }
  return;
}


// ====================================================================== //
// addr:      0067aeb4
// name:      SetGUIGroupHUDRestrictLinesAddBottom
// signature: DWS-native: procedure SetGUIGroupHUDRestrictLinesAddBottom(aindex: Integer; x1, x2, y: Integer)
// body_size: 62
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_005f3c54, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIGroupHUDRestrictLinesAddBottom(aindex: Integer; x1, x2, y: Integer)
    */

void __stdcall SetGUIGroupHUDRestrictLinesAddBottom(int aindex,int x1,int x2,int y)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,aindex);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f2fa0);
    if (cVar1 != '\0') {
      FUN_005f3c54(iVar3,x1,x2,y);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0067af34
// name:      SetGUIGroupHUDRestrictLinesAddLeft
// signature: DWS-native: procedure SetGUIGroupHUDRestrictLinesAddLeft(aindex: Integer; y1, y2, x: Integer)
// body_size: 62
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_005f3c98, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIGroupHUDRestrictLinesAddLeft(aindex: Integer; y1, y2, x: Integer) */

void __stdcall SetGUIGroupHUDRestrictLinesAddLeft(int aindex,int y1,int y2,int x)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,aindex);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f2fa0);
    if (cVar1 != '\0') {
      FUN_005f3c98(iVar3,y1,y2,x);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0067af74
// name:      SetGUIGroupHUDRestrictLinesAddRight
// signature: DWS-native: procedure SetGUIGroupHUDRestrictLinesAddRight(aindex: Integer; y1, y2, x: Integer)
// body_size: 62
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_005f3cdc, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIGroupHUDRestrictLinesAddRight(aindex: Integer; y1, y2, x: Integer) */

void __stdcall SetGUIGroupHUDRestrictLinesAddRight(int aindex,int y1,int y2,int x)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,aindex);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f2fa0);
    if (cVar1 != '\0') {
      FUN_005f3cdc(iVar3,y1,y2,x);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0067aef4
// name:      SetGUIGroupHUDRestrictLinesAddTop
// signature: DWS-native: procedure SetGUIGroupHUDRestrictLinesAddTop(aindex: Integer; x1, x2, y: Integer)
// body_size: 62
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_005f3d20, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIGroupHUDRestrictLinesAddTop(aindex: Integer; x1, x2, y: Integer) */

void __stdcall SetGUIGroupHUDRestrictLinesAddTop(int aindex,int x1,int x2,int y)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,aindex);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f2fa0);
    if (cVar1 != '\0') {
      FUN_005f3d20(iVar3,x1,x2,y);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0067abf0
// name:      SetGUIGroupHUDTerrainOffset
// signature: DWS-native: procedure SetGUIGroupHUDTerrainOffset(aindex: Integer; avalue: Float)
// body_size: 86
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIGroupHUDTerrainOffset(aindex: Integer; avalue: Float) */

void __stdcall SetGUIGroupHUDTerrainOffset(int aindex,float avalue)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,aindex);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f2fa0), cVar1 != '\0')) {
    *(float *)(iVar3 + 0x194) = avalue;
    return;
  }
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f2de0), cVar1 != '\0')) {
    *(float *)(iVar3 + 0x19c) = avalue;
  }
  return;
}


