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
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  int unaff_ESI;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,aindex);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f2fa0);
    if (bVar1) {
      unaff_ESI = FUN_005f39d8(obj,agameobject);
    }
  }
  return unaff_ESI;
}


// --- GUIGroupHUDCollectionAddGroup  @0067ac90  body=71  c=0/5 ---
//   callees: FUN_005f391c, GetCollectionItemByIndex, GetDMScriptRoot, ResolveTaggedHandle, _System_IsClass


/* DWS-native: function GUIGroupHUDCollectionAddGroup(aindex: Integer; agroup: Integer):Integer */

int __stdcall GUIGroupHUDCollectionAddGroup(int aindex,int agroup)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  undefined *puVar3;
  int iVar4;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,aindex);
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f2fa0), bVar1)) {
    pDVar2 = GetDMScriptRoot();
    puVar3 = ResolveTaggedHandle((undefined *)pDVar2,agroup);
    iVar4 = FUN_005f391c(obj,puVar3);
    return iVar4;
  }
  return 0;
}


// --- GUIGroupHUDCollectionClear  @0067ad60  body=52  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure GUIGroupHUDCollectionClear(aindex: Integer) */

void __stdcall GUIGroupHUDCollectionClear(int aindex)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  int *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (int *)GetCollectionItemByIndex(pDVar2,aindex);
  if (obj != (int *)0x0) {
    bVar1 = _System_IsClass((undefined *)obj,(undefined *)&PTR_FUN_005f2fa0);
    if (bVar1) {
      (**(code **)(*obj + 0x78))();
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
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,aindex);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f2fa0);
    if (bVar1) {
      FUN_005f3b40(obj,agameobject);
    }
  }
  return;
}


// --- GUIGroupHUDCollectionDeleteGroup  @0067acd8  body=67  c=0/5 ---
//   callees: FUN_005f3a94, GetCollectionItemByIndex, GetDMScriptRoot, ResolveTaggedHandle, _System_IsClass


/* DWS-native: procedure GUIGroupHUDCollectionDeleteGroup(aindex: Integer; agroup: Integer) */

void __stdcall GUIGroupHUDCollectionDeleteGroup(int aindex,int agroup)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  undefined *puVar3;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,aindex);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f2fa0);
    if (bVar1) {
      pDVar2 = GetDMScriptRoot();
      puVar3 = ResolveTaggedHandle((undefined *)pDVar2,agroup);
      FUN_005f3a94(obj,puVar3);
    }
  }
  return;
}


// --- GUIGroupHUDCollectionDeletePlayer  @0067ad1c  body=67  c=0/5 ---
//   callees: FUN_005f3aac, GetCollectionItemByIndex, GetDMScriptRoot, ValidatePlayerHandle, _System_IsClass


/* DWS-native: procedure GUIGroupHUDCollectionDeletePlayer(aindex: Integer; aplayer: Integer) */

void __stdcall GUIGroupHUDCollectionDeletePlayer(int aindex,int aplayer)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  TPlayer *pTVar3;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,aindex);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f2fa0);
    if (bVar1) {
      pDVar2 = GetDMScriptRoot();
      pTVar3 = ValidatePlayerHandle((undefined *)pDVar2,aplayer);
      FUN_005f3aac(obj,pTVar3);
    }
  }
  return;
}


// --- GUIGroupHUDRestrictLinesClear  @0067ae80  body=52  c=0/4 ---
//   callees: FUN_005f3d64, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure GUIGroupHUDRestrictLinesClear(aindex: Integer) */

void __stdcall GUIGroupHUDRestrictLinesClear(int aindex)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,aindex);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f2fa0);
    if (bVar1) {
      FUN_005f3d64(obj);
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
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,aindex);
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f2fa0), bVar1)) {
    iVar3 = FUN_005f3ba8(obj,agameobject);
    return iVar3;
  }
  return 0;
}


// --- GetGUIGroupHUDCollectionItemByGroup  @0067ac48  body=71  c=0/5 ---
//   callees: FUN_005f3b58, GetCollectionItemByIndex, GetDMScriptRoot, ResolveTaggedHandle, _System_IsClass


/* DWS-native: function GetGUIGroupHUDCollectionItemByGroup(aindex: Integer; agroup:
   Integer):Integer */

int __stdcall GetGUIGroupHUDCollectionItemByGroup(int aindex,int agroup)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  undefined *puVar3;
  int iVar4;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,aindex);
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f2fa0), bVar1)) {
    pDVar2 = GetDMScriptRoot();
    puVar3 = ResolveTaggedHandle((undefined *)pDVar2,agroup);
    iVar4 = FUN_005f3b58(obj,puVar3);
    return iVar4;
  }
  return 0;
}


// --- SetGUIGroupHUDAlwaysShow  @0067ab98  body=86  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIGroupHUDAlwaysShow (aindex: Integer; avalue: Boolean) */

void __stdcall SetGUIGroupHUDAlwaysShow(int aindex,bool avalue)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,aindex);
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f2fa0), bVar1)) {
    obj[0x188] = avalue;
    return;
  }
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f2de0), bVar1)) {
    obj[0x191] = avalue;
  }
  return;
}


// --- SetGUIGroupHUDAutoDestroy  @0067a8d8  body=86  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIGroupHUDAutoDestroy(aindex: Integer; avalue: Boolean) */

void __stdcall SetGUIGroupHUDAutoDestroy(int aindex,bool avalue)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,aindex);
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f2fa0), bVar1)) {
    obj[0x1a4] = avalue;
    return;
  }
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f2de0), bVar1)) {
    obj[0x1ac] = avalue;
  }
  return;
}


// --- SetGUIGroupHUDEnabled  @0067ae48  body=54  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIGroupHUDEnabled(aindex: Integer; avalue: Boolean) */

void __stdcall SetGUIGroupHUDEnabled(int aindex,bool avalue)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,aindex);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f2de0);
    if (bVar1) {
      obj[0x1b8] = avalue;
    }
  }
  return;
}


// --- SetGUIGroupHUDMaxDistance  @0067a9e0  body=86  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIGroupHUDMaxDistance(aindex: Integer; avalue: Float) */

void __stdcall SetGUIGroupHUDMaxDistance(int aindex,float avalue)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,aindex);
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f2fa0), bVar1)) {
    *(float *)(obj + 0x198) = avalue;
    return;
  }
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f2de0), bVar1)) {
    *(float *)(obj + 0x1a0) = avalue;
  }
  return;
}


// --- SetGUIGroupHUDMaxScale  @0067ab40  body=86  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIGroupHUDMaxScale(aindex: Integer; avalue: Float) */

void __stdcall SetGUIGroupHUDMaxScale(int aindex,float avalue)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,aindex);
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f2fa0), bVar1)) {
    *(float *)(obj + 0x1a8) = avalue;
    return;
  }
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f2de0), bVar1)) {
    *(float *)(obj + 0x1b0) = avalue;
  }
  return;
}


// --- SetGUIGroupHUDMaxScaleDistance  @0067aa38  body=86  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIGroupHUDMaxScaleDistance(aindex: Integer; avalue: Float) */

void __stdcall SetGUIGroupHUDMaxScaleDistance(int aindex,float avalue)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,aindex);
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f2fa0), bVar1)) {
    *(float *)(obj + 0x1a0) = avalue;
    return;
  }
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f2de0), bVar1)) {
    *(float *)(obj + 0x1a8) = avalue;
  }
  return;
}


// --- SetGUIGroupHUDMidDistance  @0067a988  body=86  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIGroupHUDMidDistance(aindex: Integer; avalue: Float) */

void __stdcall SetGUIGroupHUDMidDistance(int aindex,float avalue)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,aindex);
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f2fa0), bVar1)) {
    *(float *)(obj + 0x18c) = avalue;
    return;
  }
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f2de0), bVar1)) {
    *(float *)(obj + 0x194) = avalue;
  }
  return;
}


// --- SetGUIGroupHUDMinDistance  @0067a930  body=86  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIGroupHUDMinDistance(aindex: Integer; avalue: Float) */

void __stdcall SetGUIGroupHUDMinDistance(int aindex,float avalue)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,aindex);
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f2fa0), bVar1)) {
    *(float *)(obj + 400) = avalue;
    return;
  }
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f2de0), bVar1)) {
    *(float *)(obj + 0x198) = avalue;
  }
  return;
}


// --- SetGUIGroupHUDMinScale  @0067aae8  body=86  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIGroupHUDMinScale(aindex: Integer; avalue: Float) */

void __stdcall SetGUIGroupHUDMinScale(int aindex,float avalue)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,aindex);
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f2fa0), bVar1)) {
    *(float *)(obj + 0x1ac) = avalue;
    return;
  }
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f2de0), bVar1)) {
    *(float *)(obj + 0x1b4) = avalue;
  }
  return;
}


// --- SetGUIGroupHUDMinScaleDistance  @0067aa90  body=86  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIGroupHUDMinScaleDistance(aindex: Integer; avalue: Float) */

void __stdcall SetGUIGroupHUDMinScaleDistance(int aindex,float avalue)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,aindex);
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f2fa0), bVar1)) {
    *(float *)(obj + 0x19c) = avalue;
    return;
  }
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f2de0), bVar1)) {
    *(float *)(obj + 0x1a4) = avalue;
  }
  return;
}


// --- SetGUIGroupHUDReset  @0067a884  body=82  c=0/5 ---
//   callees: FUN_005f3178, FUN_005f3bf8, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIGroupHUDReset(aindex: Integer) */

void __stdcall SetGUIGroupHUDReset(int aindex)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,aindex);
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f2fa0), bVar1)) {
    FUN_005f3bf8(obj);
    return;
  }
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f2de0), bVar1)) {
    FUN_005f3178(obj);
  }
  return;
}


// --- SetGUIGroupHUDRestrictLinesAddBottom  @0067aeb4  body=62  c=0/4 ---
//   callees: FUN_005f3c54, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIGroupHUDRestrictLinesAddBottom(aindex: Integer; x1, x2, y: Integer)
    */

void __stdcall SetGUIGroupHUDRestrictLinesAddBottom(int aindex,int x1,int x2,int y)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,aindex);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f2fa0);
    if (bVar1) {
      FUN_005f3c54(obj,x1,x2,y);
    }
  }
  return;
}


// --- SetGUIGroupHUDRestrictLinesAddLeft  @0067af34  body=62  c=0/4 ---
//   callees: FUN_005f3c98, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIGroupHUDRestrictLinesAddLeft(aindex: Integer; y1, y2, x: Integer) */

void __stdcall SetGUIGroupHUDRestrictLinesAddLeft(int aindex,int y1,int y2,int x)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,aindex);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f2fa0);
    if (bVar1) {
      FUN_005f3c98(obj,y1,y2,x);
    }
  }
  return;
}


// --- SetGUIGroupHUDRestrictLinesAddRight  @0067af74  body=62  c=0/4 ---
//   callees: FUN_005f3cdc, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIGroupHUDRestrictLinesAddRight(aindex: Integer; y1, y2, x: Integer) */

void __stdcall SetGUIGroupHUDRestrictLinesAddRight(int aindex,int y1,int y2,int x)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,aindex);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f2fa0);
    if (bVar1) {
      FUN_005f3cdc(obj,y1,y2,x);
    }
  }
  return;
}


// --- SetGUIGroupHUDRestrictLinesAddTop  @0067aef4  body=62  c=0/4 ---
//   callees: FUN_005f3d20, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIGroupHUDRestrictLinesAddTop(aindex: Integer; x1, x2, y: Integer) */

void __stdcall SetGUIGroupHUDRestrictLinesAddTop(int aindex,int x1,int x2,int y)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,aindex);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f2fa0);
    if (bVar1) {
      FUN_005f3d20(obj,x1,x2,y);
    }
  }
  return;
}


// --- SetGUIGroupHUDTerrainOffset  @0067abf0  body=86  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIGroupHUDTerrainOffset(aindex: Integer; avalue: Float) */

void __stdcall SetGUIGroupHUDTerrainOffset(int aindex,float avalue)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,aindex);
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f2fa0), bVar1)) {
    *(float *)(obj + 0x194) = avalue;
    return;
  }
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f2de0), bVar1)) {
    *(float *)(obj + 0x19c) = avalue;
  }
  return;
}


