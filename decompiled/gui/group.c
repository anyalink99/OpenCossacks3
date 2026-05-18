// =============================================================== //
// Bucket: gui/group
// Functions: 25
// =============================================================== //
//
// Table of contents:
//   GUIGroupHUDCollectionAddGameObject                           @ 0067add0  body=61, c=0/4
//   GUIGroupHUDCollectionAddGroup                                @ 0067ac90  body=71, c=0/5
//   GUIGroupHUDCollectionClear                                   @ 0067ad60  body=52, c=0/3
//   GUIGroupHUDCollectionDeleteGameObject                        @ 0067ae10  body=55, c=0/4
//   GUIGroupHUDCollectionDeleteGroup                             @ 0067acd8  body=67, c=0/5
//   GUIGroupHUDCollectionDeletePlayer                            @ 0067ad1c  body=67, c=0/5
//   GUIGroupHUDRestrictLinesClear                                @ 0067ae80  body=52, c=0/4
//   GetGUIGroupHUDCollectionItemByGameObject                     @ 0067ad94  body=59, c=0/4
//   GetGUIGroupHUDCollectionItemByGroup                          @ 0067ac48  body=71, c=0/5
//   SetGUIGroupHUDAlwaysShow                                     @ 0067ab98  body=86, c=0/3
//   SetGUIGroupHUDAutoDestroy                                    @ 0067a8d8  body=86, c=0/3
//   SetGUIGroupHUDEnabled                                        @ 0067ae48  body=54, c=0/3
//   SetGUIGroupHUDMaxDistance                                    @ 0067a9e0  body=86, c=0/3
//   SetGUIGroupHUDMaxScale                                       @ 0067ab40  body=86, c=0/3
//   SetGUIGroupHUDMaxScaleDistance                               @ 0067aa38  body=86, c=0/3
//   SetGUIGroupHUDMidDistance                                    @ 0067a988  body=86, c=0/3
//   SetGUIGroupHUDMinDistance                                    @ 0067a930  body=86, c=0/3
//   SetGUIGroupHUDMinScale                                       @ 0067aae8  body=86, c=0/3
//   SetGUIGroupHUDMinScaleDistance                               @ 0067aa90  body=86, c=0/3
//   SetGUIGroupHUDReset                                          @ 0067a884  body=82, c=0/5
//   SetGUIGroupHUDRestrictLinesAddBottom                         @ 0067aeb4  body=62, c=0/4
//   SetGUIGroupHUDRestrictLinesAddLeft                           @ 0067af34  body=62, c=0/4
//   SetGUIGroupHUDRestrictLinesAddRight                          @ 0067af74  body=62, c=0/4
//   SetGUIGroupHUDRestrictLinesAddTop                            @ 0067aef4  body=62, c=0/4
//   SetGUIGroupHUDTerrainOffset                                  @ 0067abf0  body=86, c=0/3
//
// =============================================================== //

// --- GUIGroupHUDCollectionAddGameObject  @0067add0  body=61  c=0/4 ---
//   callees: FUN_005f39d8, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: function GUIGroupHUDCollectionAddGameObject(aindex: Integer; agameobject:
   Integer):Integer */

int __stdcall GUIGroupHUDCollectionAddGameObject(int aindex,int agameobject)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int unaff_ESI;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = GetCollectionItemByIndex(uVar2,aindex);
  if (iVar3 != 0) {
    cVar1 = _System_IsClass(iVar3,&PTR_FUN_005f2fa0);
    if (cVar1 != '\0') {
      unaff_ESI = FUN_005f39d8(iVar3,agameobject);
    }
  }
  return unaff_ESI;
}


// --- GUIGroupHUDCollectionAddGroup  @0067ac90  body=71  c=0/5 ---
//   callees: FUN_005f391c, FUN_007060d8, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: function GUIGroupHUDCollectionAddGroup(aindex: Integer; agroup: Integer):Integer */

int __stdcall GUIGroupHUDCollectionAddGroup(int aindex,int agroup)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = GetCollectionItemByIndex(uVar2,aindex);
  if ((iVar3 != 0) && (cVar1 = _System_IsClass(iVar3,&PTR_FUN_005f2fa0), cVar1 != '\0')) {
    uVar2 = GetDMScriptRoot();
    uVar2 = FUN_007060d8(uVar2,agroup);
    iVar3 = FUN_005f391c(iVar3,uVar2);
    return iVar3;
  }
  return 0;
}


// --- GUIGroupHUDCollectionClear  @0067ad60  body=52  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure GUIGroupHUDCollectionClear(aindex: Integer) */

void __stdcall GUIGroupHUDCollectionClear(int aindex)

{
  char cVar1;
  undefined4 uVar2;
  int *piVar3;
  
  uVar2 = GetDMScriptRoot();
  piVar3 = (int *)GetCollectionItemByIndex(uVar2,aindex);
  if (piVar3 != (int *)0x0) {
    cVar1 = _System_IsClass(piVar3,&PTR_FUN_005f2fa0);
    if (cVar1 != '\0') {
      (**(code **)(*piVar3 + 0x78))();
    }
  }
  return;
}


// --- GUIGroupHUDCollectionDeleteGameObject  @0067ae10  body=55  c=0/4 ---
//   callees: FUN_005f3b40, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure GUIGroupHUDCollectionDeleteGameObject(aindex: Integer; agameobject:
   Integer) */

void __stdcall GUIGroupHUDCollectionDeleteGameObject(int aindex,int agameobject)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = GetCollectionItemByIndex(uVar2,aindex);
  if (iVar3 != 0) {
    cVar1 = _System_IsClass(iVar3,&PTR_FUN_005f2fa0);
    if (cVar1 != '\0') {
      FUN_005f3b40(iVar3,agameobject);
    }
  }
  return;
}


// --- GUIGroupHUDCollectionDeleteGroup  @0067acd8  body=67  c=0/5 ---
//   callees: FUN_005f3a94, FUN_007060d8, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure GUIGroupHUDCollectionDeleteGroup(aindex: Integer; agroup: Integer) */

void __stdcall GUIGroupHUDCollectionDeleteGroup(int aindex,int agroup)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = GetCollectionItemByIndex(uVar2,aindex);
  if (iVar3 != 0) {
    cVar1 = _System_IsClass(iVar3,&PTR_FUN_005f2fa0);
    if (cVar1 != '\0') {
      uVar2 = GetDMScriptRoot();
      uVar2 = FUN_007060d8(uVar2,agroup);
      FUN_005f3a94(iVar3,uVar2);
    }
  }
  return;
}


// --- GUIGroupHUDCollectionDeletePlayer  @0067ad1c  body=67  c=0/5 ---
//   callees: FUN_005f3aac, FUN_00706180, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure GUIGroupHUDCollectionDeletePlayer(aindex: Integer; aplayer: Integer) */

void __stdcall GUIGroupHUDCollectionDeletePlayer(int aindex,int aplayer)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = GetCollectionItemByIndex(uVar2,aindex);
  if (iVar3 != 0) {
    cVar1 = _System_IsClass(iVar3,&PTR_FUN_005f2fa0);
    if (cVar1 != '\0') {
      uVar2 = GetDMScriptRoot();
      uVar2 = FUN_00706180(uVar2,aplayer);
      FUN_005f3aac(iVar3,uVar2);
    }
  }
  return;
}


// --- GUIGroupHUDRestrictLinesClear  @0067ae80  body=52  c=0/4 ---
//   callees: FUN_005f3d64, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure GUIGroupHUDRestrictLinesClear(aindex: Integer) */

void __stdcall GUIGroupHUDRestrictLinesClear(int aindex)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = GetCollectionItemByIndex(uVar2,aindex);
  if (iVar3 != 0) {
    cVar1 = _System_IsClass(iVar3,&PTR_FUN_005f2fa0);
    if (cVar1 != '\0') {
      FUN_005f3d64(iVar3);
    }
  }
  return;
}


// --- GetGUIGroupHUDCollectionItemByGameObject  @0067ad94  body=59  c=0/4 ---
//   callees: FUN_005f3ba8, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: function GetGUIGroupHUDCollectionItemByGameObject(aindex: Integer; agameobject:
   Integer):Integer */

int __stdcall GetGUIGroupHUDCollectionItemByGameObject(int aindex,int agameobject)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = GetCollectionItemByIndex(uVar2,aindex);
  if ((iVar3 != 0) && (cVar1 = _System_IsClass(iVar3,&PTR_FUN_005f2fa0), cVar1 != '\0')) {
    iVar3 = FUN_005f3ba8(iVar3,agameobject);
    return iVar3;
  }
  return 0;
}


// --- GetGUIGroupHUDCollectionItemByGroup  @0067ac48  body=71  c=0/5 ---
//   callees: FUN_005f3b58, FUN_007060d8, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: function GetGUIGroupHUDCollectionItemByGroup(aindex: Integer; agroup:
   Integer):Integer */

int __stdcall GetGUIGroupHUDCollectionItemByGroup(int aindex,int agroup)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = GetCollectionItemByIndex(uVar2,aindex);
  if ((iVar3 != 0) && (cVar1 = _System_IsClass(iVar3,&PTR_FUN_005f2fa0), cVar1 != '\0')) {
    uVar2 = GetDMScriptRoot();
    uVar2 = FUN_007060d8(uVar2,agroup);
    iVar3 = FUN_005f3b58(iVar3,uVar2);
    return iVar3;
  }
  return 0;
}


// --- SetGUIGroupHUDAlwaysShow  @0067ab98  body=86  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIGroupHUDAlwaysShow (aindex: Integer; avalue: Boolean) */

void __stdcall SetGUIGroupHUDAlwaysShow(int aindex,bool avalue)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = GetCollectionItemByIndex(uVar2,aindex);
  if ((iVar3 != 0) && (cVar1 = _System_IsClass(iVar3,&PTR_FUN_005f2fa0), cVar1 != '\0')) {
    *(bool *)(iVar3 + 0x188) = avalue;
    return;
  }
  if ((iVar3 != 0) && (cVar1 = _System_IsClass(iVar3,&PTR_FUN_005f2de0), cVar1 != '\0')) {
    *(bool *)(iVar3 + 0x191) = avalue;
  }
  return;
}


// --- SetGUIGroupHUDAutoDestroy  @0067a8d8  body=86  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIGroupHUDAutoDestroy(aindex: Integer; avalue: Boolean) */

void __stdcall SetGUIGroupHUDAutoDestroy(int aindex,bool avalue)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = GetCollectionItemByIndex(uVar2,aindex);
  if ((iVar3 != 0) && (cVar1 = _System_IsClass(iVar3,&PTR_FUN_005f2fa0), cVar1 != '\0')) {
    *(bool *)(iVar3 + 0x1a4) = avalue;
    return;
  }
  if ((iVar3 != 0) && (cVar1 = _System_IsClass(iVar3,&PTR_FUN_005f2de0), cVar1 != '\0')) {
    *(bool *)(iVar3 + 0x1ac) = avalue;
  }
  return;
}


// --- SetGUIGroupHUDEnabled  @0067ae48  body=54  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIGroupHUDEnabled(aindex: Integer; avalue: Boolean) */

void __stdcall SetGUIGroupHUDEnabled(int aindex,bool avalue)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = GetCollectionItemByIndex(uVar2,aindex);
  if (iVar3 != 0) {
    cVar1 = _System_IsClass(iVar3,&PTR_FUN_005f2de0);
    if (cVar1 != '\0') {
      *(bool *)(iVar3 + 0x1b8) = avalue;
    }
  }
  return;
}


// --- SetGUIGroupHUDMaxDistance  @0067a9e0  body=86  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIGroupHUDMaxDistance(aindex: Integer; avalue: Float) */

void __stdcall SetGUIGroupHUDMaxDistance(int aindex,float avalue)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = GetCollectionItemByIndex(uVar2,aindex);
  if ((iVar3 != 0) && (cVar1 = _System_IsClass(iVar3,&PTR_FUN_005f2fa0), cVar1 != '\0')) {
    *(float *)(iVar3 + 0x198) = avalue;
    return;
  }
  if ((iVar3 != 0) && (cVar1 = _System_IsClass(iVar3,&PTR_FUN_005f2de0), cVar1 != '\0')) {
    *(float *)(iVar3 + 0x1a0) = avalue;
  }
  return;
}


// --- SetGUIGroupHUDMaxScale  @0067ab40  body=86  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIGroupHUDMaxScale(aindex: Integer; avalue: Float) */

void __stdcall SetGUIGroupHUDMaxScale(int aindex,float avalue)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = GetCollectionItemByIndex(uVar2,aindex);
  if ((iVar3 != 0) && (cVar1 = _System_IsClass(iVar3,&PTR_FUN_005f2fa0), cVar1 != '\0')) {
    *(float *)(iVar3 + 0x1a8) = avalue;
    return;
  }
  if ((iVar3 != 0) && (cVar1 = _System_IsClass(iVar3,&PTR_FUN_005f2de0), cVar1 != '\0')) {
    *(float *)(iVar3 + 0x1b0) = avalue;
  }
  return;
}


// --- SetGUIGroupHUDMaxScaleDistance  @0067aa38  body=86  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIGroupHUDMaxScaleDistance(aindex: Integer; avalue: Float) */

void __stdcall SetGUIGroupHUDMaxScaleDistance(int aindex,float avalue)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = GetCollectionItemByIndex(uVar2,aindex);
  if ((iVar3 != 0) && (cVar1 = _System_IsClass(iVar3,&PTR_FUN_005f2fa0), cVar1 != '\0')) {
    *(float *)(iVar3 + 0x1a0) = avalue;
    return;
  }
  if ((iVar3 != 0) && (cVar1 = _System_IsClass(iVar3,&PTR_FUN_005f2de0), cVar1 != '\0')) {
    *(float *)(iVar3 + 0x1a8) = avalue;
  }
  return;
}


// --- SetGUIGroupHUDMidDistance  @0067a988  body=86  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIGroupHUDMidDistance(aindex: Integer; avalue: Float) */

void __stdcall SetGUIGroupHUDMidDistance(int aindex,float avalue)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = GetCollectionItemByIndex(uVar2,aindex);
  if ((iVar3 != 0) && (cVar1 = _System_IsClass(iVar3,&PTR_FUN_005f2fa0), cVar1 != '\0')) {
    *(float *)(iVar3 + 0x18c) = avalue;
    return;
  }
  if ((iVar3 != 0) && (cVar1 = _System_IsClass(iVar3,&PTR_FUN_005f2de0), cVar1 != '\0')) {
    *(float *)(iVar3 + 0x194) = avalue;
  }
  return;
}


// --- SetGUIGroupHUDMinDistance  @0067a930  body=86  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIGroupHUDMinDistance(aindex: Integer; avalue: Float) */

void __stdcall SetGUIGroupHUDMinDistance(int aindex,float avalue)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = GetCollectionItemByIndex(uVar2,aindex);
  if ((iVar3 != 0) && (cVar1 = _System_IsClass(iVar3,&PTR_FUN_005f2fa0), cVar1 != '\0')) {
    *(float *)(iVar3 + 400) = avalue;
    return;
  }
  if ((iVar3 != 0) && (cVar1 = _System_IsClass(iVar3,&PTR_FUN_005f2de0), cVar1 != '\0')) {
    *(float *)(iVar3 + 0x198) = avalue;
  }
  return;
}


// --- SetGUIGroupHUDMinScale  @0067aae8  body=86  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIGroupHUDMinScale(aindex: Integer; avalue: Float) */

void __stdcall SetGUIGroupHUDMinScale(int aindex,float avalue)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = GetCollectionItemByIndex(uVar2,aindex);
  if ((iVar3 != 0) && (cVar1 = _System_IsClass(iVar3,&PTR_FUN_005f2fa0), cVar1 != '\0')) {
    *(float *)(iVar3 + 0x1ac) = avalue;
    return;
  }
  if ((iVar3 != 0) && (cVar1 = _System_IsClass(iVar3,&PTR_FUN_005f2de0), cVar1 != '\0')) {
    *(float *)(iVar3 + 0x1b4) = avalue;
  }
  return;
}


// --- SetGUIGroupHUDMinScaleDistance  @0067aa90  body=86  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIGroupHUDMinScaleDistance(aindex: Integer; avalue: Float) */

void __stdcall SetGUIGroupHUDMinScaleDistance(int aindex,float avalue)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = GetCollectionItemByIndex(uVar2,aindex);
  if ((iVar3 != 0) && (cVar1 = _System_IsClass(iVar3,&PTR_FUN_005f2fa0), cVar1 != '\0')) {
    *(float *)(iVar3 + 0x19c) = avalue;
    return;
  }
  if ((iVar3 != 0) && (cVar1 = _System_IsClass(iVar3,&PTR_FUN_005f2de0), cVar1 != '\0')) {
    *(float *)(iVar3 + 0x1a4) = avalue;
  }
  return;
}


// --- SetGUIGroupHUDReset  @0067a884  body=82  c=0/5 ---
//   callees: FUN_005f3178, FUN_005f3bf8, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIGroupHUDReset(aindex: Integer) */

void __stdcall SetGUIGroupHUDReset(int aindex)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = GetCollectionItemByIndex(uVar2,aindex);
  if ((iVar3 != 0) && (cVar1 = _System_IsClass(iVar3,&PTR_FUN_005f2fa0), cVar1 != '\0')) {
    FUN_005f3bf8(iVar3);
    return;
  }
  if ((iVar3 != 0) && (cVar1 = _System_IsClass(iVar3,&PTR_FUN_005f2de0), cVar1 != '\0')) {
    FUN_005f3178(iVar3);
  }
  return;
}


// --- SetGUIGroupHUDRestrictLinesAddBottom  @0067aeb4  body=62  c=0/4 ---
//   callees: FUN_005f3c54, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIGroupHUDRestrictLinesAddBottom(aindex: Integer; x1, x2, y: Integer)
    */

void __stdcall SetGUIGroupHUDRestrictLinesAddBottom(int aindex,int x1,int x2,int y)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = GetCollectionItemByIndex(uVar2,aindex);
  if (iVar3 != 0) {
    cVar1 = _System_IsClass(iVar3,&PTR_FUN_005f2fa0);
    if (cVar1 != '\0') {
      FUN_005f3c54(iVar3,x1,x2,y);
    }
  }
  return;
}


// --- SetGUIGroupHUDRestrictLinesAddLeft  @0067af34  body=62  c=0/4 ---
//   callees: FUN_005f3c98, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIGroupHUDRestrictLinesAddLeft(aindex: Integer; y1, y2, x: Integer) */

void __stdcall SetGUIGroupHUDRestrictLinesAddLeft(int aindex,int y1,int y2,int x)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = GetCollectionItemByIndex(uVar2,aindex);
  if (iVar3 != 0) {
    cVar1 = _System_IsClass(iVar3,&PTR_FUN_005f2fa0);
    if (cVar1 != '\0') {
      FUN_005f3c98(iVar3,y1,y2,x);
    }
  }
  return;
}


// --- SetGUIGroupHUDRestrictLinesAddRight  @0067af74  body=62  c=0/4 ---
//   callees: FUN_005f3cdc, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIGroupHUDRestrictLinesAddRight(aindex: Integer; y1, y2, x: Integer) */

void __stdcall SetGUIGroupHUDRestrictLinesAddRight(int aindex,int y1,int y2,int x)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = GetCollectionItemByIndex(uVar2,aindex);
  if (iVar3 != 0) {
    cVar1 = _System_IsClass(iVar3,&PTR_FUN_005f2fa0);
    if (cVar1 != '\0') {
      FUN_005f3cdc(iVar3,y1,y2,x);
    }
  }
  return;
}


// --- SetGUIGroupHUDRestrictLinesAddTop  @0067aef4  body=62  c=0/4 ---
//   callees: FUN_005f3d20, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIGroupHUDRestrictLinesAddTop(aindex: Integer; x1, x2, y: Integer) */

void __stdcall SetGUIGroupHUDRestrictLinesAddTop(int aindex,int x1,int x2,int y)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = GetCollectionItemByIndex(uVar2,aindex);
  if (iVar3 != 0) {
    cVar1 = _System_IsClass(iVar3,&PTR_FUN_005f2fa0);
    if (cVar1 != '\0') {
      FUN_005f3d20(iVar3,x1,x2,y);
    }
  }
  return;
}


// --- SetGUIGroupHUDTerrainOffset  @0067abf0  body=86  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIGroupHUDTerrainOffset(aindex: Integer; avalue: Float) */

void __stdcall SetGUIGroupHUDTerrainOffset(int aindex,float avalue)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = GetCollectionItemByIndex(uVar2,aindex);
  if ((iVar3 != 0) && (cVar1 = _System_IsClass(iVar3,&PTR_FUN_005f2fa0), cVar1 != '\0')) {
    *(float *)(iVar3 + 0x194) = avalue;
    return;
  }
  if ((iVar3 != 0) && (cVar1 = _System_IsClass(iVar3,&PTR_FUN_005f2de0), cVar1 != '\0')) {
    *(float *)(iVar3 + 0x19c) = avalue;
  }
  return;
}


