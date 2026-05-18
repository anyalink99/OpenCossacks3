// =============================================================== //
// Bucket: gui/scroll
// Functions: 8
// =============================================================== //
//
// Table of contents:
//   GetGUIScrollBarAutoScrollSpeed                               @ 00678354  body=66, c=0/3
//   GetGUIScrollBarPosition                                      @ 006782d8  body=68, c=0/4
//   GetGUIScrollEnabled                                          @ 00678490  body=55, c=0/3
//   GetGUIScrollWindowScrollerVisible                            @ 006786b0  body=119, c=0/3
//   SetGUIScrollBarAutoScrollSpeed                               @ 0067831c  body=54, c=0/3
//   SetGUIScrollBarPosition                                      @ 006782a0  body=55, c=0/4
//   SetGUIScrollButtonSource                                     @ 00677f98  body=458, c=0/8
//   SetGUIScrollEnabled                                          @ 00678458  body=54, c=0/3
//
// =============================================================== //

// --- GetGUIScrollBarAutoScrollSpeed  @00678354  body=66  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: function GetGUIScrollBarAutoScrollSpeed(index: Integer): Float */

float __stdcall GetGUIScrollBarAutoScrollSpeed(int index)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005a7d0c), bVar1)) {
    return *(float *)(obj + 0x294);
  }
  return 0.0;
}


// --- GetGUIScrollBarPosition  @006782d8  body=68  c=0/4 ---
//   callees: FUN_005a8c14, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: function GetGUIScrollBarPosition(index: Integer): Float */

float __stdcall GetGUIScrollBarPosition(int index)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  float fVar3;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005a7d0c), bVar1)) {
    fVar3 = (float)FUN_005a8c14(obj);
    return fVar3;
  }
  return 0.0;
}


// --- GetGUIScrollEnabled  @00678490  body=55  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: function GetGUIScrollEnabled(index: Integer): Boolean */

bool __stdcall GetGUIScrollEnabled(int index)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005a8e74), bVar1)) {
    return (bool)obj[0x278];
  }
  return false;
}


// --- GetGUIScrollWindowScrollerVisible  @006786b0  body=119  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: function GetGUIScrollWindowScrollerVisible(index: Integer; byhoriz: Boolean): Boolean
    */

bool __stdcall GetGUIScrollWindowScrollerVisible(int index,bool byhoriz)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if ((obj == (undefined *)0x0) ||
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005a8e74), !bVar1)) {
    return false;
  }
  if (byhoriz) {
    if ((obj[0x278] != '\0') && (*(int *)(obj + 0xa8) < *(int *)(obj + 0xa0))) {
      return true;
    }
    return false;
  }
  if ((obj[0x278] != '\0') && (*(int *)(obj + 0xac) < *(int *)(obj + 0xa4))) {
    return true;
  }
  return false;
}


// --- SetGUIScrollBarAutoScrollSpeed  @0067831c  body=54  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIScrollBarAutoScrollSpeed(index: Integer; aspeed: Float) */

void __stdcall SetGUIScrollBarAutoScrollSpeed(int index,float aspeed)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005a7d0c);
    if (bVar1) {
      *(float *)(obj + 0x294) = aspeed;
    }
  }
  return;
}


// --- SetGUIScrollBarPosition  @006782a0  body=55  c=0/4 ---
//   callees: FUN_005a8c70, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIScrollBarPosition(index: Integer; apos: Float) */

void __stdcall SetGUIScrollBarPosition(int index,float apos)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005a7d0c);
    if (bVar1) {
      FUN_005a8c70(obj);
    }
  }
  return;
}


// --- SetGUIScrollButtonSource  @00677f98  body=458  c=0/8 ---
//   callees: FUN_0057e6a0, FUN_005a8a1c, FUN_005a8ac4, FUN_005a8b6c, GetCollectionItemByIndex, GetDMScriptRoot, GetGUIRoot, _System_IsClass


/* DWS-native: procedure SetGUIScrollButtonSource(index: Integer; buttonid: Integer; const source:
   String; autoalign: Boolean) */

void __stdcall SetGUIScrollButtonSource(int index,int buttonid,char *source,bool autoalign)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  undefined4 uVar3;
  undefined *puVar4;
  undefined4 uVar5;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if ((obj != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f469c), bVar1)) {
    obj = *(undefined **)(obj + 0x268);
  }
  if ((obj == (undefined *)0x0) ||
     (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005a8e74), !bVar1)) {
    if ((obj == (undefined *)0x0) ||
       (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005a7d0c), !bVar1)) {
      if ((obj != (undefined *)0x0) &&
         (bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005f44a4), bVar1)) {
        if (buttonid == 0) {
          pDVar2 = GetDMScriptRoot();
          puVar4 = GetGUIRoot((undefined *)pDVar2->submanager);
          uVar5 = FUN_0057e6a0(*(undefined4 *)(puVar4 + 0x268),source);
          FUN_005a8b6c(*(undefined4 *)(obj + 0x2a8),uVar5,autoalign);
        }
        else if (buttonid == 1) {
          pDVar2 = GetDMScriptRoot();
          puVar4 = GetGUIRoot((undefined *)pDVar2->submanager);
          uVar5 = FUN_0057e6a0(*(undefined4 *)(puVar4 + 0x268),source);
          FUN_005a8ac4(*(undefined4 *)(obj + 0x2a8),uVar5,autoalign);
        }
        else if (buttonid == 2) {
          pDVar2 = GetDMScriptRoot();
          puVar4 = GetGUIRoot((undefined *)pDVar2->submanager);
          uVar5 = FUN_0057e6a0(*(undefined4 *)(puVar4 + 0x268),source);
          FUN_005a8a1c(*(undefined4 *)(obj + 0x2a8),uVar5,autoalign);
        }
      }
    }
    else if (buttonid == 0) {
      pDVar2 = GetDMScriptRoot();
      puVar4 = GetGUIRoot((undefined *)pDVar2->submanager);
      uVar5 = FUN_0057e6a0(*(undefined4 *)(puVar4 + 0x268),source);
      FUN_005a8b6c(obj,uVar5,autoalign);
    }
    else if (buttonid == 1) {
      pDVar2 = GetDMScriptRoot();
      puVar4 = GetGUIRoot((undefined *)pDVar2->submanager);
      uVar5 = FUN_0057e6a0(*(undefined4 *)(puVar4 + 0x268),source);
      FUN_005a8ac4(obj,uVar5,autoalign);
    }
    else if (buttonid == 2) {
      pDVar2 = GetDMScriptRoot();
      puVar4 = GetGUIRoot((undefined *)pDVar2->submanager);
      uVar5 = FUN_0057e6a0(*(undefined4 *)(puVar4 + 0x268),source);
      FUN_005a8a1c(obj,uVar5,autoalign);
    }
  }
  else {
    switch(buttonid) {
    case 0:
      pDVar2 = GetDMScriptRoot();
      puVar4 = GetGUIRoot((undefined *)pDVar2->submanager);
      uVar5 = FUN_0057e6a0(*(undefined4 *)(puVar4 + 0x268),source);
      uVar3 = FUN_005a9d1c(obj);
      FUN_005a8b6c(uVar3,uVar5,autoalign);
      break;
    case 1:
      pDVar2 = GetDMScriptRoot();
      puVar4 = GetGUIRoot((undefined *)pDVar2->submanager);
      uVar5 = FUN_0057e6a0(*(undefined4 *)(puVar4 + 0x268),source);
      uVar3 = FUN_005a9d1c(obj);
      FUN_005a8ac4(uVar3,uVar5,autoalign);
      break;
    case 2:
      pDVar2 = GetDMScriptRoot();
      puVar4 = GetGUIRoot((undefined *)pDVar2->submanager);
      uVar5 = FUN_0057e6a0(*(undefined4 *)(puVar4 + 0x268),source);
      uVar3 = FUN_005a9d1c(obj);
      FUN_005a8a1c(uVar3,uVar5,autoalign);
      break;
    case 3:
      pDVar2 = GetDMScriptRoot();
      puVar4 = GetGUIRoot((undefined *)pDVar2->submanager);
      uVar5 = FUN_0057e6a0(*(undefined4 *)(puVar4 + 0x268),source);
      uVar3 = func_0x005a9d8c(obj);
      FUN_005a8b6c(uVar3,uVar5,autoalign);
      break;
    case 4:
      pDVar2 = GetDMScriptRoot();
      puVar4 = GetGUIRoot((undefined *)pDVar2->submanager);
      uVar5 = FUN_0057e6a0(*(undefined4 *)(puVar4 + 0x268),source);
      uVar3 = func_0x005a9d8c(obj);
      FUN_005a8ac4(uVar3,uVar5,autoalign);
      break;
    case 5:
      pDVar2 = GetDMScriptRoot();
      puVar4 = GetGUIRoot((undefined *)pDVar2->submanager);
      uVar5 = FUN_0057e6a0(*(undefined4 *)(puVar4 + 0x268),source);
      uVar3 = func_0x005a9d8c(obj);
      FUN_005a8a1c(uVar3,uVar5,autoalign);
    }
  }
  return;
}


// --- SetGUIScrollEnabled  @00678458  body=54  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIScrollEnabled(index: Integer; enabled: Boolean) */

void __stdcall SetGUIScrollEnabled(int index,bool enabled)

{
  bool bVar1;
  DMScriptRoot *pDVar2;
  undefined *obj;
  
  pDVar2 = GetDMScriptRoot();
  obj = (undefined *)GetCollectionItemByIndex(pDVar2,index);
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_005a8e74);
    if (bVar1) {
      obj[0x278] = enabled;
    }
  }
  return;
}


