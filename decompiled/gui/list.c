// =============================================================== //
// Bucket: gui/list
// Functions: 42
// =============================================================== //
//
// Table of contents:
//   AddGUIListBoxTabProperty                                     @ 0067a65c  body=135, callers=0
//   DeleteGUIListBoxTab                                          @ 0067a6e4  body=82, callers=0
//   GUIListBoxAddItem                                            @ 00679828  body=85, callers=0
//   GUIListBoxAddWideItem                                        @ 00679880  body=111, callers=0
//   GUIListBoxClear                                              @ 0067974c  body=79, callers=0
//   GUIListBoxClearSilent                                        @ 0067979c  body=138, callers=0
//   GUIListBoxDeleteItem                                         @ 006799c0  body=82, callers=0
//   GUIListBoxDeleteItemSilent                                   @ 00679a14  body=141, callers=0
//   GUIListBoxInsertItem                                         @ 006798f0  body=89, callers=0
//   GUIListBoxInsertWideItem                                     @ 0067994c  body=115, callers=0
//   GetGUIListBoxComboBoxHandle                                  @ 0067a28c  body=78, callers=0
//   GetGUIListBoxItemIndex                                       @ 00679ef0  body=83, callers=0
//   GetGUIListBoxItemIndexOfTag                                  @ 0067a010  body=87, callers=0
//   GetGUIListBoxItemIndexOfValue                                @ 00679f44  body=87, callers=0
//   GetGUIListBoxItemIndexOfWideValue                            @ 00679f9c  body=113, callers=0
//   GetGUIListBoxItemTag                                         @ 00679cf0  body=86, callers=0
//   GetGUIListBoxItemValue                                       @ 00679b6c  body=106, callers=0
//   GetGUIListBoxItemWideValue                                   @ 00679bd8  body=177, callers=0
//   GetGUIListBoxItemsCount                                      @ 006796f8  body=83, callers=0
//   GetGUIListBoxItemsToActiveParser                             @ 0067a448  body=231, callers=0
//   GetGUIListBoxRowHeight                                       @ 0067a138  body=85, callers=0
//   GetGUIListBoxScrollerHandle                                  @ 0067a2dc  body=82, callers=0
//   GetGUIListBoxTabProperty                                     @ 0067a5ac  body=173, callers=0
//   GetGUIListBoxTabsCount                                       @ 0067a558  body=83, callers=0
//   GetGUIListBoxTopIndex                                        @ 00679d9c  body=82, callers=0
//   GetGUIListBoxVisibleRows                                     @ 0067a1e4  body=85, callers=0
//   GetGUIListBoxWideMode                                        @ 00679524  body=82, callers=0
//   SetGUIListBoxItemIndex                                       @ 00679df0  body=110, callers=0
//   SetGUIListBoxItemIndexSilent                                 @ 00679e60  body=141, callers=0
//   SetGUIListBoxItemTag                                         @ 00679c98  body=85, callers=0
//   SetGUIListBoxItemValue                                       @ 00679aa4  body=85, callers=0
//   SetGUIListBoxItemWideValue                                   @ 00679afc  body=111, callers=0
//   SetGUIListBoxItemsFromActiveParser                           @ 0067a38c  body=174, callers=0
//   SetGUIListBoxMouseTrack                                      @ 0067a330  body=81, callers=0
//   SetGUIListBoxMouseTrackFontColor                             @ 00679684  body=114, callers=0
//   SetGUIListBoxMouseTrackMaterialName                          @ 0067962c  body=86, callers=0
//   SetGUIListBoxRowHeight                                       @ 0067a0e4  body=82, callers=0
//   SetGUIListBoxScrollerMaterialName                            @ 006795d0  body=89, callers=0
//   SetGUIListBoxSelectedMaterialName                            @ 00679578  body=86, callers=0
//   SetGUIListBoxTopIndex                                        @ 00679d48  body=82, callers=0
//   SetGUIListBoxVisibleRows                                     @ 0067a190  body=82, callers=0
//   SetGUIListBoxWideMode                                        @ 006794d0  body=82, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      0067a65c
// name:      AddGUIListBoxTabProperty
// signature: DWS-native: procedure AddGUIListBoxTabProperty(index: Integer; cr, cb, cg, ca: Float; width: Integer; const atabstyle: String)
// body_size: 135
// callers (0): (none)
// callees (6): FUN_0040470c, FUN_004a21e8, FUN_005f606c, FUN_007061c8, FUN_00895358, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure AddGUIListBoxTabProperty(index: Integer; cr, cb, cg, ca: Float; width:
   Integer; const atabstyle: String) */

void __stdcall
AddGUIListBoxTabProperty(int index,float cr,float cb,float cg,float ca,int width,char *atabstyle)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  undefined1 local_14 [16];
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f469c);
    if (cVar1 != '\0') {
      iVar3 = *(int *)(iVar3 + 0x268);
    }
  }
  uVar2 = FUN_00895358(PTR_PTR_008fca1c,1,atabstyle,0);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f44a4);
    if (cVar1 != '\0') {
      FUN_004a21e8(local_14);
      FUN_005f606c(iVar3,local_14,width,uVar2);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0067a6e4
// name:      DeleteGUIListBoxTab
// signature: DWS-native: procedure DeleteGUIListBoxTab(index: Integer; atabindex: Integer)
// body_size: 82
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_005f6134, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure DeleteGUIListBoxTab(index: Integer; atabindex: Integer) */

void __stdcall DeleteGUIListBoxTab(int index,int atabindex)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f469c);
    if (cVar1 != '\0') {
      iVar3 = *(int *)(iVar3 + 0x268);
    }
  }
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f44a4);
    if (cVar1 != '\0') {
      FUN_005f6134(iVar3,atabindex);
    }
  }
  return;
}


// ====================================================================== //
// addr:      00679828
// name:      GUIListBoxAddItem
// signature: DWS-native: procedure GUIListBoxAddItem(index: Integer; const avalue: String; atag: Integer)
// body_size: 85
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_005f5728, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIListBoxAddItem(index: Integer; const avalue: String; atag: Integer) */

void __stdcall GUIListBoxAddItem(int index,char *avalue,int atag)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f469c);
    if (cVar1 != '\0') {
      iVar3 = *(int *)(iVar3 + 0x268);
    }
  }
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f44a4);
    if (cVar1 != '\0') {
      FUN_005f5728(iVar3,avalue,atag);
    }
  }
  return;
}


// ====================================================================== //
// addr:      00679880
// name:      GUIListBoxAddWideItem
// signature: DWS-native: procedure GUIListBoxAddWideItem(index: Integer; arg: Integer; atag: Integer)
// body_size: 111
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_004a6e54, FUN_005f57b8, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIListBoxAddWideItem(index: Integer; arg: Integer; atag: Integer) */

void __stdcall GUIListBoxAddWideItem(int index,int arg,int atag)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f469c);
    if (cVar1 != '\0') {
      iVar3 = *(int *)(iVar3 + 0x268);
    }
  }
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f44a4);
    if (cVar1 != '\0') {
      iVar4 = FUN_004a6e54(arg,0,0xff);
      FUN_005f57b8(iVar3,*(undefined4 *)(PTR_DAT_008fc6d8 + iVar4 * 4),atag);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0067974c
// name:      GUIListBoxClear
// signature: DWS-native: procedure GUIListBoxClear(index: Integer)
// body_size: 79
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_005f5848, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIListBoxClear(index: Integer) */

void __stdcall GUIListBoxClear(int index)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f469c);
    if (cVar1 != '\0') {
      iVar3 = *(int *)(iVar3 + 0x268);
    }
  }
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f44a4);
    if (cVar1 != '\0') {
      FUN_005f5848(iVar3);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0067979c
// name:      GUIListBoxClearSilent
// signature: DWS-native: procedure GUIListBoxClearSilent(index: Integer)
// body_size: 138
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_005f5848, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIListBoxClearSilent(index: Integer) */

void __stdcall GUIListBoxClearSilent(int index)

{
  undefined4 uVar1;
  char cVar2;
  undefined4 uVar3;
  int iVar4;
  
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_007061c8(uVar3,index);
  if (iVar4 != 0) {
    cVar2 = FUN_0040470c(iVar4,&PTR_FUN_005f469c);
    if (cVar2 != '\0') {
      iVar4 = *(int *)(iVar4 + 0x268);
    }
  }
  if (iVar4 != 0) {
    cVar2 = FUN_0040470c(iVar4,&PTR_FUN_005f44a4);
    if (cVar2 != '\0') {
      uVar3 = *(undefined4 *)(iVar4 + 0x288);
      uVar1 = *(undefined4 *)(iVar4 + 0x28c);
      *(undefined4 *)(iVar4 + 0x288) = 0;
      *(undefined4 *)(iVar4 + 0x28c) = 0;
      FUN_005f5848(iVar4);
      *(undefined4 *)(iVar4 + 0x288) = uVar3;
      *(undefined4 *)(iVar4 + 0x28c) = uVar1;
    }
  }
  return;
}


// ====================================================================== //
// addr:      006799c0
// name:      GUIListBoxDeleteItem
// signature: DWS-native: procedure GUIListBoxDeleteItem(index: Integer; aitemindex: Integer)
// body_size: 82
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_005f5898, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIListBoxDeleteItem(index: Integer; aitemindex: Integer) */

void __stdcall GUIListBoxDeleteItem(int index,int aitemindex)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f469c);
    if (cVar1 != '\0') {
      iVar3 = *(int *)(iVar3 + 0x268);
    }
  }
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f44a4);
    if (cVar1 != '\0') {
      FUN_005f5898(iVar3,aitemindex);
    }
  }
  return;
}


// ====================================================================== //
// addr:      00679a14
// name:      GUIListBoxDeleteItemSilent
// signature: DWS-native: procedure GUIListBoxDeleteItemSilent(index: Integer; aitemindex: Integer)
// body_size: 141
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_005f5898, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIListBoxDeleteItemSilent(index: Integer; aitemindex: Integer) */

void __stdcall GUIListBoxDeleteItemSilent(int index,int aitemindex)

{
  undefined4 uVar1;
  char cVar2;
  undefined4 uVar3;
  int iVar4;
  
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_007061c8(uVar3,index);
  if (iVar4 != 0) {
    cVar2 = FUN_0040470c(iVar4,&PTR_FUN_005f469c);
    if (cVar2 != '\0') {
      iVar4 = *(int *)(iVar4 + 0x268);
    }
  }
  if (iVar4 != 0) {
    cVar2 = FUN_0040470c(iVar4,&PTR_FUN_005f44a4);
    if (cVar2 != '\0') {
      uVar3 = *(undefined4 *)(iVar4 + 0x288);
      uVar1 = *(undefined4 *)(iVar4 + 0x28c);
      *(undefined4 *)(iVar4 + 0x288) = 0;
      *(undefined4 *)(iVar4 + 0x28c) = 0;
      FUN_005f5898(iVar4,aitemindex);
      *(undefined4 *)(iVar4 + 0x288) = uVar3;
      *(undefined4 *)(iVar4 + 0x28c) = uVar1;
    }
  }
  return;
}


// ====================================================================== //
// addr:      006798f0
// name:      GUIListBoxInsertItem
// signature: DWS-native: procedure GUIListBoxInsertItem(index: Integer; aitemindex: Integer; const avalue: String; atag: Integer)
// body_size: 89
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_005f5b08, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIListBoxInsertItem(index: Integer; aitemindex: Integer; const avalue:
   String; atag: Integer) */

void __stdcall GUIListBoxInsertItem(int index,int aitemindex,char *avalue,int atag)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f469c);
    if (cVar1 != '\0') {
      iVar3 = *(int *)(iVar3 + 0x268);
    }
  }
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f44a4);
    if (cVar1 != '\0') {
      FUN_005f5b08(iVar3,avalue,atag,aitemindex);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0067994c
// name:      GUIListBoxInsertWideItem
// signature: DWS-native: procedure GUIListBoxInsertWideItem(index: Integer; aitemindex: Integer; arg: Integer; atag: Integer)
// body_size: 115
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_004a6e54, FUN_005f5bd8, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIListBoxInsertWideItem(index: Integer; aitemindex: Integer; arg: Integer;
   atag: Integer) */

void __stdcall GUIListBoxInsertWideItem(int index,int aitemindex,int arg,int atag)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f469c);
    if (cVar1 != '\0') {
      iVar3 = *(int *)(iVar3 + 0x268);
    }
  }
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f44a4);
    if (cVar1 != '\0') {
      iVar4 = FUN_004a6e54(arg,0,0xff);
      FUN_005f5bd8(iVar3,*(undefined4 *)(PTR_DAT_008fc6d8 + iVar4 * 4),atag,aitemindex);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0067a28c
// name:      GetGUIListBoxComboBoxHandle
// signature: DWS-native: function GetGUIListBoxComboBoxHandle(index: Integer): Integer
// body_size: 78
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIListBoxComboBoxHandle(index: Integer): Integer */

int __stdcall GetGUIListBoxComboBoxHandle(int index)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f44a4), cVar1 != '\0')) {
    iVar3 = *(int *)(iVar3 + 0x2ac);
  }
  if ((iVar3 == 0) || (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f469c), cVar1 == '\0')) {
    iVar3 = 0;
  }
  return iVar3;
}


// ====================================================================== //
// addr:      00679ef0
// name:      GetGUIListBoxItemIndex
// signature: DWS-native: function GetGUIListBoxItemIndex(index: Integer): Integer
// body_size: 83
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIListBoxItemIndex(index: Integer): Integer */

int __stdcall GetGUIListBoxItemIndex(int index)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f469c), cVar1 != '\0')) {
    iVar3 = *(int *)(iVar3 + 0x268);
  }
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f44a4), cVar1 != '\0')) {
    return *(int *)(iVar3 + 0x280);
  }
  return -1;
}


// ====================================================================== //
// addr:      0067a010
// name:      GetGUIListBoxItemIndexOfTag
// signature: DWS-native: function GetGUIListBoxItemIndexOfTag(index: Integer; atag: Integer): Integer
// body_size: 87
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_005f5d90, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIListBoxItemIndexOfTag(index: Integer; atag: Integer): Integer */

int __stdcall GetGUIListBoxItemIndexOfTag(int index,int atag)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f469c), cVar1 != '\0')) {
    iVar3 = *(int *)(iVar3 + 0x268);
  }
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f44a4), cVar1 != '\0')) {
    iVar3 = FUN_005f5d90(iVar3,atag);
    return iVar3;
  }
  return -1;
}


// ====================================================================== //
// addr:      00679f44
// name:      GetGUIListBoxItemIndexOfValue
// signature: DWS-native: function GetGUIListBoxItemIndexOfValue(index: Integer; const avalue: String): Integer
// body_size: 87
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_005f5ca8, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIListBoxItemIndexOfValue(index: Integer; const avalue: String): Integer
    */

int __stdcall GetGUIListBoxItemIndexOfValue(int index,char *avalue)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f469c), cVar1 != '\0')) {
    iVar3 = *(int *)(iVar3 + 0x268);
  }
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f44a4), cVar1 != '\0')) {
    iVar3 = FUN_005f5ca8(iVar3,avalue);
    return iVar3;
  }
  return -1;
}


// ====================================================================== //
// addr:      00679f9c
// name:      GetGUIListBoxItemIndexOfWideValue
// signature: DWS-native: function GetGUIListBoxItemIndexOfWideValue(index: Integer; arg: Integer): Integer
// body_size: 113
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_004a6e54, FUN_005f5d1c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIListBoxItemIndexOfWideValue(index: Integer; arg: Integer): Integer */

int __stdcall GetGUIListBoxItemIndexOfWideValue(int index,int arg)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f469c), cVar1 != '\0')) {
    iVar3 = *(int *)(iVar3 + 0x268);
  }
  iVar4 = FUN_004a6e54(arg,0,0xff);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f44a4), cVar1 != '\0')) {
    iVar3 = FUN_005f5d1c(iVar3,*(undefined4 *)(PTR_DAT_008fc6d8 + iVar4 * 4));
    return iVar3;
  }
  return -1;
}


// ====================================================================== //
// addr:      00679cf0
// name:      GetGUIListBoxItemTag
// signature: DWS-native: function GetGUIListBoxItemTag(index: Integer; aitemindex: Integer): Integer
// body_size: 86
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_005f5aa0, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIListBoxItemTag(index: Integer; aitemindex: Integer): Integer */

int __stdcall GetGUIListBoxItemTag(int index,int aitemindex)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f469c), cVar1 != '\0')) {
    iVar3 = *(int *)(iVar3 + 0x268);
  }
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f44a4), cVar1 != '\0')) {
    iVar3 = FUN_005f5aa0(iVar3,aitemindex);
    return iVar3;
  }
  return 0;
}


// ====================================================================== //
// addr:      00679b6c
// name:      GetGUIListBoxItemValue
// signature: DWS-native: function GetGUIListBoxItemValue(index: Integer; aitemindex: Integer): String
// body_size: 106
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_00405454, FUN_005f5968, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIListBoxItemValue(index: Integer; aitemindex: Integer): String */

char * __stdcall GetGUIListBoxItemValue(int index,int aitemindex)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  char *pcVar4;
  undefined4 in_stack_0000000c;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,aitemindex);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f469c), cVar1 != '\0')) {
    iVar3 = *(int *)(iVar3 + 0x268);
  }
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f44a4), cVar1 != '\0')) {
    pcVar4 = (char *)FUN_005f5968(iVar3,in_stack_0000000c,index);
    return pcVar4;
  }
  pcVar4 = (char *)FUN_00405454(index,*(undefined4 *)PTR_DAT_008fc930);
  return pcVar4;
}


// ====================================================================== //
// addr:      00679bd8
// name:      GetGUIListBoxItemWideValue
// signature: DWS-native: procedure GetGUIListBoxItemWideValue(index: Integer; aitemindex: Integer; arg: Integer)
// body_size: 177
// callers (0): (none)
// callees (7): FUN_0040470c, FUN_00405b48, FUN_00405b84, FUN_004a6e54, FUN_005f5a04, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGUIListBoxItemWideValue(index: Integer; aitemindex: Integer; arg:
   Integer) */

void __stdcall GetGUIListBoxItemWideValue(int index,int aitemindex,int arg)

{
  undefined1 *puVar1;
  char cVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  puStack_18 = &LAB_00679c89;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_007061c8(uVar3,index);
  if (iVar4 != 0) {
    cVar2 = FUN_0040470c(iVar4,&PTR_FUN_005f469c);
    if (cVar2 != '\0') {
      iVar4 = *(int *)(iVar4 + 0x268);
    }
  }
  iVar5 = FUN_004a6e54(arg,0,0xff);
  if (iVar4 != 0) {
    cVar2 = FUN_0040470c(iVar4,&PTR_FUN_005f44a4);
    if (cVar2 != '\0') {
      FUN_005f5a04(iVar4,aitemindex,&local_8);
      FUN_00405b84(PTR_DAT_008fc6d8 + iVar5 * 4,local_8);
      goto LAB_00679c73;
    }
  }
  FUN_00405b84(PTR_DAT_008fc6d8 + iVar5 * 4,*(undefined4 *)PTR_DAT_008fbee4);
LAB_00679c73:
  puVar1 = puStack_14;
  *in_FS_OFFSET = uStack_1c;
  puStack_14 = &LAB_00679c90;
  puStack_18 = (undefined1 *)0x679c88;
  FUN_00405b48(&local_8,uStack_1c,puVar1);
  return;
}


// ====================================================================== //
// addr:      006796f8
// name:      GetGUIListBoxItemsCount
// signature: DWS-native: function GetGUIListBoxItemsCount(index: Integer): Integer
// body_size: 83
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_005f5ae4, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIListBoxItemsCount(index: Integer): Integer */

int __stdcall GetGUIListBoxItemsCount(int index)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f469c), cVar1 != '\0')) {
    iVar3 = *(int *)(iVar3 + 0x268);
  }
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f44a4), cVar1 != '\0')) {
    iVar3 = FUN_005f5ae4(iVar3);
    return iVar3;
  }
  return 0;
}


// ====================================================================== //
// addr:      0067a448
// name:      GetGUIListBoxItemsToActiveParser
// signature: DWS-native: procedure GetGUIListBoxItemsToActiveParser(index: Integer)
// body_size: 231
// callers (0): (none)
// callees (11): FUN_0040470c, FUN_00405400, FUN_00405454, FUN_005f5968, FUN_005f5aa0, FUN_005f5ae4, FUN_007061c8, FUN_00895430, ... +3 more
// ====================================================================== //


/* DWS-native: procedure GetGUIListBoxItemsToActiveParser(index: Integer) */

void __stdcall GetGUIListBoxItemsToActiveParser(int index)

{
  undefined1 *puVar1;
  char cVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_24;
  undefined1 *puStack_20;
  undefined1 *puStack_1c;
  undefined4 local_c;
  int local_8;
  
  puStack_1c = &stack0xfffffffc;
  local_c = 0;
  puStack_20 = &LAB_0067a52f;
  uStack_24 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_24;
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_007061c8(uVar3,index);
  if (iVar4 != 0) {
    cVar2 = FUN_0040470c(iVar4,&PTR_FUN_005f469c);
    if (cVar2 != '\0') {
      iVar4 = *(int *)(iVar4 + 0x268);
    }
  }
  if (iVar4 != 0) {
    cVar2 = FUN_0040470c(iVar4,&PTR_FUN_005f44a4);
    if (cVar2 != '\0') {
      iVar5 = GetDMScriptRoot();
      if (*(int *)(iVar5 + 0x74) != 0) {
        iVar5 = GetDMScriptRoot();
        FUN_00895878(*(undefined4 *)(iVar5 + 0x74));
        iVar5 = FUN_005f5ae4(iVar4);
        if (-1 < iVar5 + -1) {
          iVar6 = 0;
          local_8 = iVar5;
          do {
            iVar5 = GetDMScriptRoot();
            iVar5 = FUN_00895430(*(undefined4 *)(iVar5 + 0x74),&DAT_0067a548);
            FUN_005f5968(iVar4,iVar6,&local_c);
            FUN_00405454(iVar5 + 0x10,local_c);
            uVar3 = FUN_005f5aa0(iVar4,iVar6);
            FUN_008970b0(iVar5,&DAT_0067a554,uVar3);
            iVar6 = iVar6 + 1;
            local_8 = local_8 + -1;
          } while (local_8 != 0);
        }
      }
    }
  }
  puVar1 = puStack_1c;
  *in_FS_OFFSET = uStack_24;
  puStack_1c = &LAB_0067a536;
  puStack_20 = (undefined1 *)0x67a52e;
  FUN_00405400(&local_c,uStack_24,puVar1);
  return;
}


// ====================================================================== //
// addr:      0067a138
// name:      GetGUIListBoxRowHeight
// signature: DWS-native: function GetGUIListBoxRowHeight(index: Integer): Integer
// body_size: 85
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIListBoxRowHeight(index: Integer): Integer */

int __stdcall GetGUIListBoxRowHeight(int index)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f469c), cVar1 != '\0')) {
    iVar3 = *(int *)(iVar3 + 0x268);
  }
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f44a4), cVar1 != '\0')) {
    return *(int *)(iVar3 + 0x27c);
  }
  return 1;
}


// ====================================================================== //
// addr:      0067a2dc
// name:      GetGUIListBoxScrollerHandle
// signature: DWS-native: function GetGUIListBoxScrollerHandle(index: Integer): Integer
// body_size: 82
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIListBoxScrollerHandle(index: Integer): Integer */

int __stdcall GetGUIListBoxScrollerHandle(int index)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f469c), cVar1 != '\0')) {
    iVar3 = *(int *)(iVar3 + 0x268);
  }
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f44a4), cVar1 != '\0')) {
    return *(int *)(iVar3 + 0x2a8);
  }
  return 0;
}


// ====================================================================== //
// addr:      0067a5ac
// name:      GetGUIListBoxTabProperty
// signature: DWS-native: procedure GetGUIListBoxTabProperty(index: Integer; atabindex: Integer; var cr, cb, cg, ca: Float; var width: Integer)
// body_size: 173
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_005f6178, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetGUIListBoxTabProperty(index: Integer; atabindex: Integer; var cr, cb,
   cg, ca: Float; var width: Integer) */

void __stdcall
GetGUIListBoxTabProperty(int index,int atabindex,float *cr,float cb,float cg,float ca,int *width)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f469c);
    if (cVar1 != '\0') {
      iVar3 = *(int *)(iVar3 + 0x268);
    }
  }
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f44a4);
    if (cVar1 != '\0') {
      iVar3 = FUN_005f6178(iVar3,atabindex);
      goto LAB_0067a605;
    }
  }
  iVar3 = 0;
LAB_0067a605:
  if (iVar3 == 0) {
    *cr = 1.0;
    *(undefined4 *)cb = 0x3f800000;
    *(undefined4 *)cg = 0x3f800000;
    *(undefined4 *)ca = 0x3f800000;
    *width = 0;
  }
  else {
    *cr = *(float *)(iVar3 + 4);
    *(undefined4 *)cg = *(undefined4 *)(iVar3 + 8);
    *(undefined4 *)cb = *(undefined4 *)(iVar3 + 0xc);
    *(undefined4 *)ca = *(undefined4 *)(iVar3 + 0x10);
    *width = *(int *)(iVar3 + 0x14);
  }
  return;
}


// ====================================================================== //
// addr:      0067a558
// name:      GetGUIListBoxTabsCount
// signature: DWS-native: function GetGUIListBoxTabsCount(index: Integer): Integer
// body_size: 83
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_005f616c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIListBoxTabsCount(index: Integer): Integer */

int __stdcall GetGUIListBoxTabsCount(int index)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f469c), cVar1 != '\0')) {
    iVar3 = *(int *)(iVar3 + 0x268);
  }
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f44a4), cVar1 != '\0')) {
    iVar3 = FUN_005f616c(iVar3);
    return iVar3;
  }
  return 0;
}


// ====================================================================== //
// addr:      00679d9c
// name:      GetGUIListBoxTopIndex
// signature: DWS-native: function GetGUIListBoxTopIndex(index: Integer): Integer
// body_size: 82
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIListBoxTopIndex(index: Integer): Integer */

int __stdcall GetGUIListBoxTopIndex(int index)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f469c), cVar1 != '\0')) {
    iVar3 = *(int *)(iVar3 + 0x268);
  }
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f44a4), cVar1 != '\0')) {
    return *(int *)(iVar3 + 0x278);
  }
  return 0;
}


// ====================================================================== //
// addr:      0067a1e4
// name:      GetGUIListBoxVisibleRows
// signature: DWS-native: function GetGUIListBoxVisibleRows(index: Integer): Integer
// body_size: 85
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIListBoxVisibleRows(index: Integer): Integer */

int __stdcall GetGUIListBoxVisibleRows(int index)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f469c), cVar1 != '\0')) {
    iVar3 = *(int *)(iVar3 + 0x268);
  }
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f44a4), cVar1 != '\0')) {
    return *(int *)(iVar3 + 0x274);
  }
  return 1;
}


// ====================================================================== //
// addr:      00679524
// name:      GetGUIListBoxWideMode
// signature: DWS-native: function GetGUIListBoxWideMode(index: Integer): Boolean
// body_size: 82
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIListBoxWideMode(index: Integer): Boolean */

bool __stdcall GetGUIListBoxWideMode(int index)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f469c), cVar1 != '\0')) {
    iVar3 = *(int *)(iVar3 + 0x268);
  }
  if ((iVar3 != 0) && (cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f44a4), cVar1 != '\0')) {
    return (bool)*(undefined1 *)(iVar3 + 0x2b4);
  }
  return false;
}


// ====================================================================== //
// addr:      00679df0
// name:      SetGUIListBoxItemIndex
// signature: DWS-native: procedure SetGUIListBoxItemIndex(index: Integer; aitemindex: Integer)
// body_size: 110
// callers (0): (none)
// callees (6): FUN_0040470c, FUN_005f56b8, FUN_005f629c, FUN_007061c8, FUN_00867da4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIListBoxItemIndex(index: Integer; aitemindex: Integer) */

void __stdcall SetGUIListBoxItemIndex(int index,int aitemindex)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f469c);
    if (cVar1 != '\0') {
      iVar3 = *(int *)(iVar3 + 0x268);
    }
  }
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f44a4);
    if (cVar1 != '\0') {
      FUN_005f56b8(iVar3,aitemindex);
      if (*(int *)(iVar3 + 0x2ac) != 0) {
        FUN_005f629c();
      }
      FUN_00867da4(iVar3,10);
    }
  }
  return;
}


// ====================================================================== //
// addr:      00679e60
// name:      SetGUIListBoxItemIndexSilent
// signature: DWS-native: procedure SetGUIListBoxItemIndexSilent(index: Integer; aitemindex: Integer)
// body_size: 141
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_005f56b8, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIListBoxItemIndexSilent(index: Integer; aitemindex: Integer) */

void __stdcall SetGUIListBoxItemIndexSilent(int index,int aitemindex)

{
  undefined4 uVar1;
  char cVar2;
  undefined4 uVar3;
  int iVar4;
  
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_007061c8(uVar3,index);
  if (iVar4 != 0) {
    cVar2 = FUN_0040470c(iVar4,&PTR_FUN_005f469c);
    if (cVar2 != '\0') {
      iVar4 = *(int *)(iVar4 + 0x268);
    }
  }
  if (iVar4 != 0) {
    cVar2 = FUN_0040470c(iVar4,&PTR_FUN_005f44a4);
    if (cVar2 != '\0') {
      uVar3 = *(undefined4 *)(iVar4 + 0x288);
      uVar1 = *(undefined4 *)(iVar4 + 0x28c);
      *(undefined4 *)(iVar4 + 0x288) = 0;
      *(undefined4 *)(iVar4 + 0x28c) = 0;
      FUN_005f56b8(iVar4,aitemindex);
      *(undefined4 *)(iVar4 + 0x288) = uVar3;
      *(undefined4 *)(iVar4 + 0x28c) = uVar1;
    }
  }
  return;
}


// ====================================================================== //
// addr:      00679c98
// name:      SetGUIListBoxItemTag
// signature: DWS-native: procedure SetGUIListBoxItemTag(index: Integer; aitemindex: Integer; aitemtag: Integer)
// body_size: 85
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_005f5ebc, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIListBoxItemTag(index: Integer; aitemindex: Integer; aitemtag:
   Integer) */

void __stdcall SetGUIListBoxItemTag(int index,int aitemindex,int aitemtag)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f469c);
    if (cVar1 != '\0') {
      iVar3 = *(int *)(iVar3 + 0x268);
    }
  }
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f44a4);
    if (cVar1 != '\0') {
      FUN_005f5ebc(iVar3,aitemindex,aitemtag);
    }
  }
  return;
}


// ====================================================================== //
// addr:      00679aa4
// name:      SetGUIListBoxItemValue
// signature: DWS-native: procedure SetGUIListBoxItemValue(index: Integer; aitemindex: Integer; const aitemvalue: String)
// body_size: 85
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_005f5db4, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIListBoxItemValue(index: Integer; aitemindex: Integer; const
   aitemvalue: String) */

void __stdcall SetGUIListBoxItemValue(int index,int aitemindex,char *aitemvalue)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f469c);
    if (cVar1 != '\0') {
      iVar3 = *(int *)(iVar3 + 0x268);
    }
  }
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f44a4);
    if (cVar1 != '\0') {
      FUN_005f5db4(iVar3,aitemindex,aitemvalue);
    }
  }
  return;
}


// ====================================================================== //
// addr:      00679afc
// name:      SetGUIListBoxItemWideValue
// signature: DWS-native: procedure SetGUIListBoxItemWideValue(index: Integer; aitemindex: Integer; arg: Integer)
// body_size: 111
// callers (0): (none)
// callees (5): FUN_0040470c, FUN_004a6e54, FUN_005f5e38, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIListBoxItemWideValue(index: Integer; aitemindex: Integer; arg:
   Integer) */

void __stdcall SetGUIListBoxItemWideValue(int index,int aitemindex,int arg)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f469c);
    if (cVar1 != '\0') {
      iVar3 = *(int *)(iVar3 + 0x268);
    }
  }
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f44a4);
    if (cVar1 != '\0') {
      iVar4 = FUN_004a6e54(arg,0,0xff);
      FUN_005f5e38(iVar3,aitemindex,*(undefined4 *)(PTR_DAT_008fc6d8 + iVar4 * 4));
    }
  }
  return;
}


// ====================================================================== //
// addr:      0067a38c
// name:      SetGUIListBoxItemsFromActiveParser
// signature: DWS-native: procedure SetGUIListBoxItemsFromActiveParser(index: Integer)
// body_size: 174
// callers (0): (none)
// callees (8): FUN_0040470c, FUN_005f5728, FUN_005f5848, FUN_007061c8, FUN_008959b0, FUN_00895d5c, FUN_00896a8c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIListBoxItemsFromActiveParser(index: Integer) */

void __stdcall SetGUIListBoxItemsFromActiveParser(int index)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int local_8;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f469c);
    if (cVar1 != '\0') {
      iVar3 = *(int *)(iVar3 + 0x268);
    }
  }
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f44a4);
    if (cVar1 != '\0') {
      FUN_005f5848(iVar3);
      iVar4 = GetDMScriptRoot();
      if (*(int *)(iVar4 + 0x74) != 0) {
        iVar4 = GetDMScriptRoot();
        iVar4 = FUN_008959b0(*(undefined4 *)(iVar4 + 0x74));
        if (-1 < iVar4 + -1) {
          local_8 = 0;
          do {
            iVar5 = GetDMScriptRoot();
            iVar5 = FUN_00895d5c(*(undefined4 *)(iVar5 + 0x74),local_8);
            uVar2 = FUN_00896a8c(iVar5,&DAT_0067a444,0);
            FUN_005f5728(iVar3,*(undefined4 *)(iVar5 + 0x10),uVar2);
            local_8 = local_8 + 1;
            iVar4 = iVar4 + -1;
          } while (iVar4 != 0);
        }
      }
    }
  }
  return;
}


// ====================================================================== //
// addr:      0067a330
// name:      SetGUIListBoxMouseTrack
// signature: DWS-native: procedure SetGUIListBoxMouseTrack(index: Integer; atrack: Integer)
// body_size: 81
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIListBoxMouseTrack(index: Integer; atrack: Integer) */

void __stdcall SetGUIListBoxMouseTrack(int index,int atrack)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f469c);
    if (cVar1 != '\0') {
      iVar3 = *(int *)(iVar3 + 0x268);
    }
  }
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f44a4);
    if (cVar1 != '\0') {
      *(undefined1 *)(iVar3 + 0x290) = (undefined1)atrack;
    }
  }
  return;
}


// ====================================================================== //
// addr:      00679684
// name:      SetGUIListBoxMouseTrackFontColor
// signature: DWS-native: procedure SetGUIListBoxMouseTrackFontColor(index: Integer; r: Float; g: Float; b: Float; a: Float)
// body_size: 114
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_004a21e8, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* WARNING: Type propagation algorithm not settling */
/* DWS-native: procedure SetGUIListBoxMouseTrackFontColor(index: Integer; r: Float; g: Float; b:
   Float; a: Float) */

void __stdcall SetGUIListBoxMouseTrackFontColor(int index,float r,float g,float b,float a)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *puVar4;
  undefined4 *puVar5;
  byte bVar6;
  undefined4 auStack_17f0 [1524];
  undefined4 local_14;
  
  bVar6 = 0;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f469c);
    if (cVar1 != '\0') {
      iVar3 = *(int *)(iVar3 + 0x268);
    }
  }
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f44a4);
    if (cVar1 != '\0') {
      FUN_004a21e8(&stack0xffffffec);
      puVar4 = (undefined4 *)(iVar3 + 0x29c + (uint)bVar6 * -8);
      *(undefined4 *)(iVar3 + 0x298) = local_14;
      puVar5 = puVar4 + (uint)bVar6 * -2 + 1;
      *puVar4 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar6 * 0xfffffffe * 4);
      *puVar5 = *(undefined4 *)(&stack0xfffffff4 + (uint)bVar6 * -8 + (uint)bVar6 * -8);
      puVar5[(uint)bVar6 * -2 + 1] =
           *(undefined4 *)
            ((int)(&stack0xfffffff4 + (uint)bVar6 * -8 + (uint)bVar6 * -8) +
            ((uint)bVar6 * -2 + 1) * 4);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0067962c
// name:      SetGUIListBoxMouseTrackMaterialName
// signature: DWS-native: procedure SetGUIListBoxMouseTrackMaterialName(index: Integer; const amaterial: String)
// body_size: 86
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_004ef2c0, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIListBoxMouseTrackMaterialName(index: Integer; const amaterial:
   String) */

void __stdcall SetGUIListBoxMouseTrackMaterialName(int index,char *amaterial)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f469c);
    if (cVar1 != '\0') {
      iVar3 = *(int *)(iVar3 + 0x268);
    }
  }
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f44a4);
    if (cVar1 != '\0') {
      FUN_004ef2c0(*(undefined4 *)(iVar3 + 0x26c),amaterial);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0067a0e4
// name:      SetGUIListBoxRowHeight
// signature: DWS-native: procedure SetGUIListBoxRowHeight(index: Integer; arowheight: Integer)
// body_size: 82
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_005f565c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIListBoxRowHeight(index: Integer; arowheight: Integer) */

void __stdcall SetGUIListBoxRowHeight(int index,int arowheight)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f469c);
    if (cVar1 != '\0') {
      iVar3 = *(int *)(iVar3 + 0x268);
    }
  }
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f44a4);
    if (cVar1 != '\0') {
      FUN_005f565c(iVar3,arowheight);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006795d0
// name:      SetGUIListBoxScrollerMaterialName
// signature: DWS-native: procedure SetGUIListBoxScrollerMaterialName(index: Integer; const amaterial: String)
// body_size: 89
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIListBoxScrollerMaterialName(index: Integer; const amaterial: String)
    */

void __stdcall SetGUIListBoxScrollerMaterialName(int index,char *amaterial)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f469c);
    if (cVar1 != '\0') {
      iVar3 = *(int *)(iVar3 + 0x268);
    }
  }
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f44a4);
    if (cVar1 != '\0') {
      (**(code **)(**(int **)(iVar3 + 0x2a8) + 0x158))(*(int **)(iVar3 + 0x2a8),amaterial);
    }
  }
  return;
}


// ====================================================================== //
// addr:      00679578
// name:      SetGUIListBoxSelectedMaterialName
// signature: DWS-native: procedure SetGUIListBoxSelectedMaterialName(index: Integer; const amaterial: String)
// body_size: 86
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_004ef2c0, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIListBoxSelectedMaterialName(index: Integer; const amaterial: String)
    */

void __stdcall SetGUIListBoxSelectedMaterialName(int index,char *amaterial)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f469c);
    if (cVar1 != '\0') {
      iVar3 = *(int *)(iVar3 + 0x268);
    }
  }
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f44a4);
    if (cVar1 != '\0') {
      FUN_004ef2c0(*(undefined4 *)(iVar3 + 0x268),amaterial);
    }
  }
  return;
}


// ====================================================================== //
// addr:      00679d48
// name:      SetGUIListBoxTopIndex
// signature: DWS-native: procedure SetGUIListBoxTopIndex(index: Integer; aitemindex: Integer)
// body_size: 82
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_005f5674, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIListBoxTopIndex(index: Integer; aitemindex: Integer) */

void __stdcall SetGUIListBoxTopIndex(int index,int aitemindex)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f469c);
    if (cVar1 != '\0') {
      iVar3 = *(int *)(iVar3 + 0x268);
    }
  }
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f44a4);
    if (cVar1 != '\0') {
      FUN_005f5674(iVar3,aitemindex);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0067a190
// name:      SetGUIListBoxVisibleRows
// signature: DWS-native: procedure SetGUIListBoxVisibleRows(index: Integer; avisiblerows: Integer)
// body_size: 82
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_005f5608, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIListBoxVisibleRows(index: Integer; avisiblerows: Integer) */

void __stdcall SetGUIListBoxVisibleRows(int index,int avisiblerows)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f469c);
    if (cVar1 != '\0') {
      iVar3 = *(int *)(iVar3 + 0x268);
    }
  }
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f44a4);
    if (cVar1 != '\0') {
      FUN_005f5608(iVar3,avisiblerows);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006794d0
// name:      SetGUIListBoxWideMode
// signature: DWS-native: procedure SetGUIListBoxWideMode(index: Integer; amode: Boolean)
// body_size: 82
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_005f5f04, FUN_007061c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIListBoxWideMode(index: Integer; amode: Boolean) */

void __stdcall SetGUIListBoxWideMode(int index,bool amode)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_007061c8(uVar2,index);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f469c);
    if (cVar1 != '\0') {
      iVar3 = *(int *)(iVar3 + 0x268);
    }
  }
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(iVar3,&PTR_FUN_005f44a4);
    if (cVar1 != '\0') {
      FUN_005f5f04(iVar3,amode);
    }
  }
  return;
}


