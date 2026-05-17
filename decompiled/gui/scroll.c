// =============================================================== //
// Bucket: gui/scroll
// Functions: 8
// =============================================================== //
//
// Table of contents:
//   GetGUIScrollBarAutoScrollSpeed                               @ 00678354  body=66, callers=0
//   GetGUIScrollBarPosition                                      @ 006782d8  body=68, callers=0
//   GetGUIScrollEnabled                                          @ 00678490  body=55, callers=0
//   GetGUIScrollWindowScrollerVisible                            @ 006786b0  body=119, callers=0
//   SetGUIScrollBarAutoScrollSpeed                               @ 0067831c  body=54, callers=0
//   SetGUIScrollBarPosition                                      @ 006782a0  body=55, callers=0
//   SetGUIScrollButtonSource                                     @ 00677f98  body=458, callers=0
//   SetGUIScrollEnabled                                          @ 00678458  body=54, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      00678354
// name:      GetGUIScrollBarAutoScrollSpeed
// signature: DWS-native: function GetGUIScrollBarAutoScrollSpeed(index: Integer): Float
// body_size: 66
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIScrollBarAutoScrollSpeed(index: Integer): Float */

float __stdcall GetGUIScrollBarAutoScrollSpeed(int index)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005a7d0c), cVar1 != '\0')) {
    return *(float *)(iVar3 + 0x294);
  }
  return 0.0;
}


// ====================================================================== //
// addr:      006782d8
// name:      GetGUIScrollBarPosition
// signature: DWS-native: function GetGUIScrollBarPosition(index: Integer): Float
// body_size: 68
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_005a8c14, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIScrollBarPosition(index: Integer): Float */

float __stdcall GetGUIScrollBarPosition(int index)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  float fVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005a7d0c), cVar1 != '\0')) {
    fVar4 = (float)FUN_005a8c14(iVar3);
    return fVar4;
  }
  return 0.0;
}


// ====================================================================== //
// addr:      00678490
// name:      GetGUIScrollEnabled
// signature: DWS-native: function GetGUIScrollEnabled(index: Integer): Boolean
// body_size: 55
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIScrollEnabled(index: Integer): Boolean */

bool __stdcall GetGUIScrollEnabled(int index)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005a8e74), cVar1 != '\0')) {
    return (bool)*(undefined1 *)(iVar3 + 0x278);
  }
  return false;
}


// ====================================================================== //
// addr:      006786b0
// name:      GetGUIScrollWindowScrollerVisible
// signature: DWS-native: function GetGUIScrollWindowScrollerVisible(index: Integer; byhoriz: Boolean): Boolean
// body_size: 119
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIScrollWindowScrollerVisible(index: Integer; byhoriz: Boolean): Boolean
    */

bool __stdcall GetGUIScrollWindowScrollerVisible(int index,bool byhoriz)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if ((iVar3 == 0) || (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005a8e74), cVar1 == '\0')) {
    return false;
  }
  if (byhoriz) {
    if ((*(char *)(iVar3 + 0x278) != '\0') && (*(int *)(iVar3 + 0xa8) < *(int *)(iVar3 + 0xa0))) {
      return true;
    }
    return false;
  }
  if ((*(char *)(iVar3 + 0x278) != '\0') && (*(int *)(iVar3 + 0xac) < *(int *)(iVar3 + 0xa4))) {
    return true;
  }
  return false;
}


// ====================================================================== //
// addr:      0067831c
// name:      SetGUIScrollBarAutoScrollSpeed
// signature: DWS-native: procedure SetGUIScrollBarAutoScrollSpeed(index: Integer; aspeed: Float)
// body_size: 54
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIScrollBarAutoScrollSpeed(index: Integer; aspeed: Float) */

void __stdcall SetGUIScrollBarAutoScrollSpeed(int index,float aspeed)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005a7d0c);
    if (cVar1 != '\0') {
      *(float *)(iVar3 + 0x294) = aspeed;
    }
  }
  return;
}


// ====================================================================== //
// addr:      006782a0
// name:      SetGUIScrollBarPosition
// signature: DWS-native: procedure SetGUIScrollBarPosition(index: Integer; apos: Float)
// body_size: 55
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_005a8c70, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIScrollBarPosition(index: Integer; apos: Float) */

void __stdcall SetGUIScrollBarPosition(int index,float apos)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005a7d0c);
    if (cVar1 != '\0') {
      FUN_005a8c70(iVar3);
    }
  }
  return;
}


// ====================================================================== //
// addr:      00677f98
// name:      SetGUIScrollButtonSource
// signature: DWS-native: procedure SetGUIScrollButtonSource(index: Integer; buttonid: Integer; const source: String; autoalign: Boolean)
// body_size: 458
// callers (0): (none)
// callees (8): FUN_0040470c, FUN_0057e6a0, FUN_005a8a1c, FUN_005a8ac4, FUN_005a8b6c, FUN_007061c8, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIScrollButtonSource(index: Integer; buttonid: Integer; const source:
   String; autoalign: Boolean) */

void __stdcall SetGUIScrollButtonSource(int index,int buttonid,char *source,bool autoalign)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 uVar4;
  int iVar5;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f469c), cVar1 != '\0')) {
    iVar3 = *(int *)(iVar3 + 0x268);
  }
  if ((iVar3 == 0) || (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005a8e74), cVar1 == '\0')) {
    if ((iVar3 == 0) || (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005a7d0c), cVar1 == '\0')) {
      if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f44a4), cVar1 != '\0')) {
        if (buttonid == 0) {
          iVar5 = GetDMScriptRoot();
          iVar5 = FUN_00710248(*(undefined4 *)(iVar5 + 0x4c));
          uVar2 = FUN_0057e6a0(*(undefined4 *)(iVar5 + 0x268),source);
          FUN_005a8b6c(*(undefined4 *)(iVar3 + 0x2a8),uVar2,autoalign);
        }
        else if (buttonid == 1) {
          iVar5 = GetDMScriptRoot();
          iVar5 = FUN_00710248(*(undefined4 *)(iVar5 + 0x4c));
          uVar2 = FUN_0057e6a0(*(undefined4 *)(iVar5 + 0x268),source);
          FUN_005a8ac4(*(undefined4 *)(iVar3 + 0x2a8),uVar2,autoalign);
        }
        else if (buttonid == 2) {
          iVar5 = GetDMScriptRoot();
          iVar5 = FUN_00710248(*(undefined4 *)(iVar5 + 0x4c));
          uVar2 = FUN_0057e6a0(*(undefined4 *)(iVar5 + 0x268),source);
          FUN_005a8a1c(*(undefined4 *)(iVar3 + 0x2a8),uVar2,autoalign);
        }
      }
    }
    else if (buttonid == 0) {
      iVar5 = GetDMScriptRoot();
      iVar5 = FUN_00710248(*(undefined4 *)(iVar5 + 0x4c));
      uVar2 = FUN_0057e6a0(*(undefined4 *)(iVar5 + 0x268),source);
      FUN_005a8b6c(iVar3,uVar2,autoalign);
    }
    else if (buttonid == 1) {
      iVar5 = GetDMScriptRoot();
      iVar5 = FUN_00710248(*(undefined4 *)(iVar5 + 0x4c));
      uVar2 = FUN_0057e6a0(*(undefined4 *)(iVar5 + 0x268),source);
      FUN_005a8ac4(iVar3,uVar2,autoalign);
    }
    else if (buttonid == 2) {
      iVar5 = GetDMScriptRoot();
      iVar5 = FUN_00710248(*(undefined4 *)(iVar5 + 0x4c));
      uVar2 = FUN_0057e6a0(*(undefined4 *)(iVar5 + 0x268),source);
      FUN_005a8a1c(iVar3,uVar2,autoalign);
    }
  }
  else {
    switch(buttonid) {
    case 0:
      iVar5 = GetDMScriptRoot();
      iVar5 = FUN_00710248(*(undefined4 *)(iVar5 + 0x4c));
      uVar2 = FUN_0057e6a0(*(undefined4 *)(iVar5 + 0x268),source);
      uVar4 = FUN_005a9d1c(iVar3);
      FUN_005a8b6c(uVar4,uVar2,autoalign);
      break;
    case 1:
      iVar5 = GetDMScriptRoot();
      iVar5 = FUN_00710248(*(undefined4 *)(iVar5 + 0x4c));
      uVar2 = FUN_0057e6a0(*(undefined4 *)(iVar5 + 0x268),source);
      uVar4 = FUN_005a9d1c(iVar3);
      FUN_005a8ac4(uVar4,uVar2,autoalign);
      break;
    case 2:
      iVar5 = GetDMScriptRoot();
      iVar5 = FUN_00710248(*(undefined4 *)(iVar5 + 0x4c));
      uVar2 = FUN_0057e6a0(*(undefined4 *)(iVar5 + 0x268),source);
      uVar4 = FUN_005a9d1c(iVar3);
      FUN_005a8a1c(uVar4,uVar2,autoalign);
      break;
    case 3:
      iVar5 = GetDMScriptRoot();
      iVar5 = FUN_00710248(*(undefined4 *)(iVar5 + 0x4c));
      uVar2 = FUN_0057e6a0(*(undefined4 *)(iVar5 + 0x268),source);
      uVar4 = func_0x005a9d8c(iVar3);
      FUN_005a8b6c(uVar4,uVar2,autoalign);
      break;
    case 4:
      iVar5 = GetDMScriptRoot();
      iVar5 = FUN_00710248(*(undefined4 *)(iVar5 + 0x4c));
      uVar2 = FUN_0057e6a0(*(undefined4 *)(iVar5 + 0x268),source);
      uVar4 = func_0x005a9d8c(iVar3);
      FUN_005a8ac4(uVar4,uVar2,autoalign);
      break;
    case 5:
      iVar5 = GetDMScriptRoot();
      iVar5 = FUN_00710248(*(undefined4 *)(iVar5 + 0x4c));
      uVar2 = FUN_0057e6a0(*(undefined4 *)(iVar5 + 0x268),source);
      uVar4 = func_0x005a9d8c(iVar3);
      FUN_005a8a1c(uVar4,uVar2,autoalign);
    }
  }
  return;
}


// ====================================================================== //
// addr:      00678458
// name:      SetGUIScrollEnabled
// signature: DWS-native: procedure SetGUIScrollEnabled(index: Integer; enabled: Boolean)
// body_size: 54
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIScrollEnabled(index: Integer; enabled: Boolean) */

void __stdcall SetGUIScrollEnabled(int index,bool enabled)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005a8e74);
    if (cVar1 != '\0') {
      *(bool *)(iVar3 + 0x278) = enabled;
    }
  }
  return;
}


