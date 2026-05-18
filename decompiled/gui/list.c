// =============================================================== //
// Bucket: gui/list
// Functions: 42
// =============================================================== //
//
// Table of contents:
//   AddGUIListBoxTabProperty                                     @ 0067a65c  body=135, c=0/6
//   DeleteGUIListBoxTab                                          @ 0067a6e4  body=82, c=0/4
//   GUIListBoxAddItem                                            @ 00679828  body=85, c=0/4
//   GUIListBoxAddWideItem                                        @ 00679880  body=111, c=0/5
//   GUIListBoxClear                                              @ 0067974c  body=79, c=0/4
//   GUIListBoxClearSilent                                        @ 0067979c  body=138, c=0/4
//   GUIListBoxDeleteItem                                         @ 006799c0  body=82, c=0/4
//   GUIListBoxDeleteItemSilent                                   @ 00679a14  body=141, c=0/4
//   GUIListBoxInsertItem                                         @ 006798f0  body=89, c=0/4
//   GUIListBoxInsertWideItem                                     @ 0067994c  body=115, c=0/5
//   GetGUIListBoxComboBoxHandle                                  @ 0067a28c  body=78, c=0/3
//   GetGUIListBoxItemIndex                                       @ 00679ef0  body=83, c=0/3
//   GetGUIListBoxItemIndexOfTag                                  @ 0067a010  body=87, c=0/4
//   GetGUIListBoxItemIndexOfValue                                @ 00679f44  body=87, c=0/4
//   GetGUIListBoxItemIndexOfWideValue                            @ 00679f9c  body=113, c=0/5
//   GetGUIListBoxItemTag                                         @ 00679cf0  body=86, c=0/4
//   GetGUIListBoxItemValue                                       @ 00679b6c  body=106, c=0/5
//   GetGUIListBoxItemWideValue                                   @ 00679bd8  body=177, c=0/7
//   GetGUIListBoxItemsCount                                      @ 006796f8  body=83, c=0/4
//   GetGUIListBoxItemsToActiveParser                             @ 0067a448  body=231, c=0/11
//   GetGUIListBoxRowHeight                                       @ 0067a138  body=85, c=0/3
//   GetGUIListBoxScrollerHandle                                  @ 0067a2dc  body=82, c=0/3
//   GetGUIListBoxTabProperty                                     @ 0067a5ac  body=173, c=0/4
//   GetGUIListBoxTabsCount                                       @ 0067a558  body=83, c=0/4
//   GetGUIListBoxTopIndex                                        @ 00679d9c  body=82, c=0/3
//   GetGUIListBoxVisibleRows                                     @ 0067a1e4  body=85, c=0/3
//   GetGUIListBoxWideMode                                        @ 00679524  body=82, c=0/3
//   SetGUIListBoxItemIndex                                       @ 00679df0  body=110, c=0/6
//   SetGUIListBoxItemIndexSilent                                 @ 00679e60  body=141, c=0/4
//   SetGUIListBoxItemTag                                         @ 00679c98  body=85, c=0/4
//   SetGUIListBoxItemValue                                       @ 00679aa4  body=85, c=0/4
//   SetGUIListBoxItemWideValue                                   @ 00679afc  body=111, c=0/5
//   SetGUIListBoxItemsFromActiveParser                           @ 0067a38c  body=174, c=0/8
//   SetGUIListBoxMouseTrack                                      @ 0067a330  body=81, c=0/3
//   SetGUIListBoxMouseTrackFontColor                             @ 00679684  body=114, c=0/4
//   SetGUIListBoxMouseTrackMaterialName                          @ 0067962c  body=86, c=0/4
//   SetGUIListBoxRowHeight                                       @ 0067a0e4  body=82, c=0/4
//   SetGUIListBoxScrollerMaterialName                            @ 006795d0  body=89, c=0/3
//   SetGUIListBoxSelectedMaterialName                            @ 00679578  body=86, c=0/4
//   SetGUIListBoxTopIndex                                        @ 00679d48  body=82, c=0/4
//   SetGUIListBoxVisibleRows                                     @ 0067a190  body=82, c=0/4
//   SetGUIListBoxWideMode                                        @ 006794d0  body=82, c=0/4
//
// =============================================================== //

// --- AddGUIListBoxTabProperty  @0067a65c  body=135  c=0/6 ---
//   callees: FUN_004a21e8, FUN_005f606c, FUN_00895358, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure AddGUIListBoxTabProperty(index: Integer; cr, cb, cg, ca: Float; width:
   Integer; const atabstyle: String) */

void __stdcall
AddGUIListBoxTabProperty(int index,float cr,float cb,float cg,float ca,int width,char *atabstyle)

{
  bool bVar1;
  undefined *puVar2;
  undefined4 uVar3;
  undefined1 local_14 [16];
  
  puVar2 = GetDMScriptRoot();
  puVar2 = (undefined *)GetCollectionItemByIndex(puVar2,index);
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f469c);
    if (bVar1) {
      puVar2 = *(undefined **)(puVar2 + 0x268);
    }
  }
  uVar3 = FUN_00895358(PTR_PTR_008fca1c,1,atabstyle,0);
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f44a4);
    if (bVar1) {
      FUN_004a21e8(local_14);
      FUN_005f606c(puVar2,local_14,width,uVar3);
    }
  }
  return;
}


// --- DeleteGUIListBoxTab  @0067a6e4  body=82  c=0/4 ---
//   callees: FUN_005f6134, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure DeleteGUIListBoxTab(index: Integer; atabindex: Integer) */

void __stdcall DeleteGUIListBoxTab(int index,int atabindex)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  puVar2 = (undefined *)GetCollectionItemByIndex(puVar2,index);
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f469c);
    if (bVar1) {
      puVar2 = *(undefined **)(puVar2 + 0x268);
    }
  }
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f44a4);
    if (bVar1) {
      FUN_005f6134(puVar2,atabindex);
    }
  }
  return;
}


// --- GUIListBoxAddItem  @00679828  body=85  c=0/4 ---
//   callees: FUN_005f5728, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure GUIListBoxAddItem(index: Integer; const avalue: String; atag: Integer) */

void __stdcall GUIListBoxAddItem(int index,char *avalue,int atag)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  puVar2 = (undefined *)GetCollectionItemByIndex(puVar2,index);
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f469c);
    if (bVar1) {
      puVar2 = *(undefined **)(puVar2 + 0x268);
    }
  }
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f44a4);
    if (bVar1) {
      FUN_005f5728(puVar2,avalue,atag);
    }
  }
  return;
}


// --- GUIListBoxAddWideItem  @00679880  body=111  c=0/5 ---
//   callees: FUN_004a6e54, FUN_005f57b8, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure GUIListBoxAddWideItem(index: Integer; arg: Integer; atag: Integer) */

void __stdcall GUIListBoxAddWideItem(int index,int arg,int atag)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  puVar2 = (undefined *)GetCollectionItemByIndex(puVar2,index);
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f469c);
    if (bVar1) {
      puVar2 = *(undefined **)(puVar2 + 0x268);
    }
  }
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f44a4);
    if (bVar1) {
      iVar3 = FUN_004a6e54(arg,0,0xff);
      FUN_005f57b8(puVar2,*(undefined4 *)(PTR_DAT_008fc6d8 + iVar3 * 4),atag);
    }
  }
  return;
}


// --- GUIListBoxClear  @0067974c  body=79  c=0/4 ---
//   callees: FUN_005f5848, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure GUIListBoxClear(index: Integer) */

void __stdcall GUIListBoxClear(int index)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  puVar2 = (undefined *)GetCollectionItemByIndex(puVar2,index);
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f469c);
    if (bVar1) {
      puVar2 = *(undefined **)(puVar2 + 0x268);
    }
  }
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f44a4);
    if (bVar1) {
      FUN_005f5848(puVar2);
    }
  }
  return;
}


// --- GUIListBoxClearSilent  @0067979c  body=138  c=0/4 ---
//   callees: FUN_005f5848, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure GUIListBoxClearSilent(index: Integer) */

void __stdcall GUIListBoxClearSilent(int index)

{
  undefined4 uVar1;
  undefined4 uVar2;
  bool bVar3;
  undefined *puVar4;
  
  puVar4 = GetDMScriptRoot();
  puVar4 = (undefined *)GetCollectionItemByIndex(puVar4,index);
  if (puVar4 != (undefined *)0x0) {
    bVar3 = _System_IsClass(puVar4,(undefined *)&PTR_FUN_005f469c);
    if (bVar3) {
      puVar4 = *(undefined **)(puVar4 + 0x268);
    }
  }
  if (puVar4 != (undefined *)0x0) {
    bVar3 = _System_IsClass(puVar4,(undefined *)&PTR_FUN_005f44a4);
    if (bVar3) {
      uVar1 = *(undefined4 *)(puVar4 + 0x288);
      uVar2 = *(undefined4 *)(puVar4 + 0x28c);
      *(undefined4 *)(puVar4 + 0x288) = 0;
      *(undefined4 *)(puVar4 + 0x28c) = 0;
      FUN_005f5848(puVar4);
      *(undefined4 *)(puVar4 + 0x288) = uVar1;
      *(undefined4 *)(puVar4 + 0x28c) = uVar2;
    }
  }
  return;
}


// --- GUIListBoxDeleteItem  @006799c0  body=82  c=0/4 ---
//   callees: FUN_005f5898, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure GUIListBoxDeleteItem(index: Integer; aitemindex: Integer) */

void __stdcall GUIListBoxDeleteItem(int index,int aitemindex)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  puVar2 = (undefined *)GetCollectionItemByIndex(puVar2,index);
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f469c);
    if (bVar1) {
      puVar2 = *(undefined **)(puVar2 + 0x268);
    }
  }
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f44a4);
    if (bVar1) {
      FUN_005f5898(puVar2,aitemindex);
    }
  }
  return;
}


// --- GUIListBoxDeleteItemSilent  @00679a14  body=141  c=0/4 ---
//   callees: FUN_005f5898, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure GUIListBoxDeleteItemSilent(index: Integer; aitemindex: Integer) */

void __stdcall GUIListBoxDeleteItemSilent(int index,int aitemindex)

{
  undefined4 uVar1;
  undefined4 uVar2;
  bool bVar3;
  undefined *puVar4;
  
  puVar4 = GetDMScriptRoot();
  puVar4 = (undefined *)GetCollectionItemByIndex(puVar4,index);
  if (puVar4 != (undefined *)0x0) {
    bVar3 = _System_IsClass(puVar4,(undefined *)&PTR_FUN_005f469c);
    if (bVar3) {
      puVar4 = *(undefined **)(puVar4 + 0x268);
    }
  }
  if (puVar4 != (undefined *)0x0) {
    bVar3 = _System_IsClass(puVar4,(undefined *)&PTR_FUN_005f44a4);
    if (bVar3) {
      uVar1 = *(undefined4 *)(puVar4 + 0x288);
      uVar2 = *(undefined4 *)(puVar4 + 0x28c);
      *(undefined4 *)(puVar4 + 0x288) = 0;
      *(undefined4 *)(puVar4 + 0x28c) = 0;
      FUN_005f5898(puVar4,aitemindex);
      *(undefined4 *)(puVar4 + 0x288) = uVar1;
      *(undefined4 *)(puVar4 + 0x28c) = uVar2;
    }
  }
  return;
}


// --- GUIListBoxInsertItem  @006798f0  body=89  c=0/4 ---
//   callees: FUN_005f5b08, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure GUIListBoxInsertItem(index: Integer; aitemindex: Integer; const avalue:
   String; atag: Integer) */

void __stdcall GUIListBoxInsertItem(int index,int aitemindex,char *avalue,int atag)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  puVar2 = (undefined *)GetCollectionItemByIndex(puVar2,index);
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f469c);
    if (bVar1) {
      puVar2 = *(undefined **)(puVar2 + 0x268);
    }
  }
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f44a4);
    if (bVar1) {
      FUN_005f5b08(puVar2,avalue,atag,aitemindex);
    }
  }
  return;
}


// --- GUIListBoxInsertWideItem  @0067994c  body=115  c=0/5 ---
//   callees: FUN_004a6e54, FUN_005f5bd8, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure GUIListBoxInsertWideItem(index: Integer; aitemindex: Integer; arg: Integer;
   atag: Integer) */

void __stdcall GUIListBoxInsertWideItem(int index,int aitemindex,int arg,int atag)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  puVar2 = (undefined *)GetCollectionItemByIndex(puVar2,index);
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f469c);
    if (bVar1) {
      puVar2 = *(undefined **)(puVar2 + 0x268);
    }
  }
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f44a4);
    if (bVar1) {
      iVar3 = FUN_004a6e54(arg,0,0xff);
      FUN_005f5bd8(puVar2,*(undefined4 *)(PTR_DAT_008fc6d8 + iVar3 * 4),atag,aitemindex);
    }
  }
  return;
}


// --- GetGUIListBoxComboBoxHandle  @0067a28c  body=78  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: function GetGUIListBoxComboBoxHandle(index: Integer): Integer */

int __stdcall GetGUIListBoxComboBoxHandle(int index)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  puVar2 = (undefined *)GetCollectionItemByIndex(puVar2,index);
  if ((puVar2 != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f44a4), bVar1)) {
    puVar2 = *(undefined **)(puVar2 + 0x2ac);
  }
  if ((puVar2 == (undefined *)0x0) ||
     (bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f469c), !bVar1)) {
    puVar2 = (undefined *)0x0;
  }
  return (int)puVar2;
}


// --- GetGUIListBoxItemIndex  @00679ef0  body=83  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: function GetGUIListBoxItemIndex(index: Integer): Integer */

int __stdcall GetGUIListBoxItemIndex(int index)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  puVar2 = (undefined *)GetCollectionItemByIndex(puVar2,index);
  if ((puVar2 != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f469c), bVar1)) {
    puVar2 = *(undefined **)(puVar2 + 0x268);
  }
  if ((puVar2 != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f44a4), bVar1)) {
    return *(int *)(puVar2 + 0x280);
  }
  return -1;
}


// --- GetGUIListBoxItemIndexOfTag  @0067a010  body=87  c=0/4 ---
//   callees: FUN_005f5d90, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: function GetGUIListBoxItemIndexOfTag(index: Integer; atag: Integer): Integer */

int __stdcall GetGUIListBoxItemIndexOfTag(int index,int atag)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  puVar2 = (undefined *)GetCollectionItemByIndex(puVar2,index);
  if ((puVar2 != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f469c), bVar1)) {
    puVar2 = *(undefined **)(puVar2 + 0x268);
  }
  if ((puVar2 != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f44a4), bVar1)) {
    iVar3 = FUN_005f5d90(puVar2,atag);
    return iVar3;
  }
  return -1;
}


// --- GetGUIListBoxItemIndexOfValue  @00679f44  body=87  c=0/4 ---
//   callees: FUN_005f5ca8, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: function GetGUIListBoxItemIndexOfValue(index: Integer; const avalue: String): Integer
    */

int __stdcall GetGUIListBoxItemIndexOfValue(int index,char *avalue)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  puVar2 = (undefined *)GetCollectionItemByIndex(puVar2,index);
  if ((puVar2 != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f469c), bVar1)) {
    puVar2 = *(undefined **)(puVar2 + 0x268);
  }
  if ((puVar2 != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f44a4), bVar1)) {
    iVar3 = FUN_005f5ca8(puVar2,avalue);
    return iVar3;
  }
  return -1;
}


// --- GetGUIListBoxItemIndexOfWideValue  @00679f9c  body=113  c=0/5 ---
//   callees: FUN_004a6e54, FUN_005f5d1c, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: function GetGUIListBoxItemIndexOfWideValue(index: Integer; arg: Integer): Integer */

int __stdcall GetGUIListBoxItemIndexOfWideValue(int index,int arg)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  puVar2 = (undefined *)GetCollectionItemByIndex(puVar2,index);
  if ((puVar2 != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f469c), bVar1)) {
    puVar2 = *(undefined **)(puVar2 + 0x268);
  }
  iVar3 = FUN_004a6e54(arg,0,0xff);
  if ((puVar2 != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f44a4), bVar1)) {
    iVar3 = FUN_005f5d1c(puVar2,*(undefined4 *)(PTR_DAT_008fc6d8 + iVar3 * 4));
    return iVar3;
  }
  return -1;
}


// --- GetGUIListBoxItemTag  @00679cf0  body=86  c=0/4 ---
//   callees: FUN_005f5aa0, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: function GetGUIListBoxItemTag(index: Integer; aitemindex: Integer): Integer */

int __stdcall GetGUIListBoxItemTag(int index,int aitemindex)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  puVar2 = (undefined *)GetCollectionItemByIndex(puVar2,index);
  if ((puVar2 != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f469c), bVar1)) {
    puVar2 = *(undefined **)(puVar2 + 0x268);
  }
  if ((puVar2 != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f44a4), bVar1)) {
    iVar3 = FUN_005f5aa0(puVar2,aitemindex);
    return iVar3;
  }
  return 0;
}


// --- GetGUIListBoxItemValue  @00679b6c  body=106  c=0/5 ---
//   callees: FUN_005f5968, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass, _System_LStrAsg


/* DWS-native: function GetGUIListBoxItemValue(index: Integer; aitemindex: Integer): String */

char * __stdcall GetGUIListBoxItemValue(int index,int aitemindex)

{
  bool bVar1;
  undefined *puVar2;
  char *pcVar3;
  undefined4 in_stack_0000000c;
  
  puVar2 = GetDMScriptRoot();
  puVar2 = (undefined *)GetCollectionItemByIndex(puVar2,aitemindex);
  if ((puVar2 != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f469c), bVar1)) {
    puVar2 = *(undefined **)(puVar2 + 0x268);
  }
  if ((puVar2 != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f44a4), bVar1)) {
    pcVar3 = (char *)FUN_005f5968(puVar2,in_stack_0000000c,index);
    return pcVar3;
  }
  _System_LStrAsg((char **)index,*(char **)PTR_DAT_008fc930);
  return (char *)index;
}


// --- GetGUIListBoxItemWideValue  @00679bd8  body=177  c=0/7 ---
//   callees: FUN_00405b48, FUN_00405b84, FUN_004a6e54, FUN_005f5a04, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure GetGUIListBoxItemWideValue(index: Integer; aitemindex: Integer; arg:
   Integer) */

void __stdcall GetGUIListBoxItemWideValue(int index,int aitemindex,int arg)

{
  undefined1 *puVar1;
  bool bVar2;
  undefined *puVar3;
  int iVar4;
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
  puVar3 = GetDMScriptRoot();
  puVar3 = (undefined *)GetCollectionItemByIndex(puVar3,index);
  if (puVar3 != (undefined *)0x0) {
    bVar2 = _System_IsClass(puVar3,(undefined *)&PTR_FUN_005f469c);
    if (bVar2) {
      puVar3 = *(undefined **)(puVar3 + 0x268);
    }
  }
  iVar4 = FUN_004a6e54(arg,0,0xff);
  if (puVar3 != (undefined *)0x0) {
    bVar2 = _System_IsClass(puVar3,(undefined *)&PTR_FUN_005f44a4);
    if (bVar2) {
      FUN_005f5a04(puVar3,aitemindex,&local_8);
      FUN_00405b84(PTR_DAT_008fc6d8 + iVar4 * 4,local_8);
      goto LAB_00679c73;
    }
  }
  FUN_00405b84(PTR_DAT_008fc6d8 + iVar4 * 4,*(undefined4 *)PTR_DAT_008fbee4);
LAB_00679c73:
  puVar1 = puStack_14;
  *in_FS_OFFSET = uStack_1c;
  puStack_14 = &LAB_00679c90;
  puStack_18 = (undefined1 *)0x679c88;
  FUN_00405b48(&local_8,uStack_1c,puVar1);
  return;
}


// --- GetGUIListBoxItemsCount  @006796f8  body=83  c=0/4 ---
//   callees: FUN_005f5ae4, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: function GetGUIListBoxItemsCount(index: Integer): Integer */

int __stdcall GetGUIListBoxItemsCount(int index)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  puVar2 = (undefined *)GetCollectionItemByIndex(puVar2,index);
  if ((puVar2 != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f469c), bVar1)) {
    puVar2 = *(undefined **)(puVar2 + 0x268);
  }
  if ((puVar2 != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f44a4), bVar1)) {
    iVar3 = FUN_005f5ae4(puVar2);
    return iVar3;
  }
  return 0;
}


// --- GetGUIListBoxItemsToActiveParser  @0067a448  body=231  c=0/11 ---
//   callees: FUN_005f5968, FUN_005f5aa0, FUN_005f5ae4, FUN_00895430, FUN_00895878, FUN_008970b0, GetCollectionItemByIndex, GetDMScriptRoot, ... +3 more


/* DWS-native: procedure GetGUIListBoxItemsToActiveParser(index: Integer) */

void __stdcall GetGUIListBoxItemsToActiveParser(int index)

{
  bool bVar1;
  undefined *puVar2;
  undefined *puVar3;
  int iVar4;
  undefined4 uVar5;
  int iVar6;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_24;
  undefined1 *puStack_20;
  undefined1 *puStack_1c;
  char *local_c;
  int local_8;
  
  puStack_1c = &stack0xfffffffc;
  local_c = (char *)0x0;
  puStack_20 = &LAB_0067a52f;
  uStack_24 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_24;
  puVar2 = GetDMScriptRoot();
  puVar2 = (undefined *)GetCollectionItemByIndex(puVar2,index);
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f469c);
    if (bVar1) {
      puVar2 = *(undefined **)(puVar2 + 0x268);
    }
  }
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f44a4);
    if (bVar1) {
      puVar3 = GetDMScriptRoot();
      if (*(int *)(puVar3 + 0x74) != 0) {
        puVar3 = GetDMScriptRoot();
        FUN_00895878(*(undefined4 *)(puVar3 + 0x74));
        iVar4 = FUN_005f5ae4(puVar2);
        if (-1 < iVar4 + -1) {
          iVar6 = 0;
          local_8 = iVar4;
          do {
            puVar3 = GetDMScriptRoot();
            iVar4 = FUN_00895430(*(undefined4 *)(puVar3 + 0x74),&DAT_0067a548);
            FUN_005f5968(puVar2,iVar6,&local_c);
            _System_LStrAsg((char **)(iVar4 + 0x10),local_c);
            uVar5 = FUN_005f5aa0(puVar2,iVar6);
            FUN_008970b0(iVar4,&DAT_0067a554,uVar5);
            iVar6 = iVar6 + 1;
            local_8 = local_8 + -1;
          } while (local_8 != 0);
        }
      }
    }
  }
  *in_FS_OFFSET = uStack_24;
  puStack_1c = &LAB_0067a536;
  puStack_20 = (undefined1 *)0x67a52e;
  _System_LStrClr(&local_c);
  return;
}


// --- GetGUIListBoxRowHeight  @0067a138  body=85  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: function GetGUIListBoxRowHeight(index: Integer): Integer */

int __stdcall GetGUIListBoxRowHeight(int index)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  puVar2 = (undefined *)GetCollectionItemByIndex(puVar2,index);
  if ((puVar2 != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f469c), bVar1)) {
    puVar2 = *(undefined **)(puVar2 + 0x268);
  }
  if ((puVar2 != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f44a4), bVar1)) {
    return *(int *)(puVar2 + 0x27c);
  }
  return 1;
}


// --- GetGUIListBoxScrollerHandle  @0067a2dc  body=82  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: function GetGUIListBoxScrollerHandle(index: Integer): Integer */

int __stdcall GetGUIListBoxScrollerHandle(int index)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  puVar2 = (undefined *)GetCollectionItemByIndex(puVar2,index);
  if ((puVar2 != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f469c), bVar1)) {
    puVar2 = *(undefined **)(puVar2 + 0x268);
  }
  if ((puVar2 != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f44a4), bVar1)) {
    return *(int *)(puVar2 + 0x2a8);
  }
  return 0;
}


// --- GetGUIListBoxTabProperty  @0067a5ac  body=173  c=0/4 ---
//   callees: FUN_005f6178, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure GetGUIListBoxTabProperty(index: Integer; atabindex: Integer; var cr, cb,
   cg, ca: Float; var width: Integer) */

void __stdcall
GetGUIListBoxTabProperty(int index,int atabindex,float *cr,float cb,float cg,float ca,int *width)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  puVar2 = (undefined *)GetCollectionItemByIndex(puVar2,index);
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f469c);
    if (bVar1) {
      puVar2 = *(undefined **)(puVar2 + 0x268);
    }
  }
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f44a4);
    if (bVar1) {
      iVar3 = FUN_005f6178(puVar2,atabindex);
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


// --- GetGUIListBoxTabsCount  @0067a558  body=83  c=0/4 ---
//   callees: FUN_005f616c, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: function GetGUIListBoxTabsCount(index: Integer): Integer */

int __stdcall GetGUIListBoxTabsCount(int index)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  puVar2 = (undefined *)GetCollectionItemByIndex(puVar2,index);
  if ((puVar2 != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f469c), bVar1)) {
    puVar2 = *(undefined **)(puVar2 + 0x268);
  }
  if ((puVar2 != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f44a4), bVar1)) {
    iVar3 = FUN_005f616c(puVar2);
    return iVar3;
  }
  return 0;
}


// --- GetGUIListBoxTopIndex  @00679d9c  body=82  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: function GetGUIListBoxTopIndex(index: Integer): Integer */

int __stdcall GetGUIListBoxTopIndex(int index)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  puVar2 = (undefined *)GetCollectionItemByIndex(puVar2,index);
  if ((puVar2 != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f469c), bVar1)) {
    puVar2 = *(undefined **)(puVar2 + 0x268);
  }
  if ((puVar2 != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f44a4), bVar1)) {
    return *(int *)(puVar2 + 0x278);
  }
  return 0;
}


// --- GetGUIListBoxVisibleRows  @0067a1e4  body=85  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: function GetGUIListBoxVisibleRows(index: Integer): Integer */

int __stdcall GetGUIListBoxVisibleRows(int index)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  puVar2 = (undefined *)GetCollectionItemByIndex(puVar2,index);
  if ((puVar2 != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f469c), bVar1)) {
    puVar2 = *(undefined **)(puVar2 + 0x268);
  }
  if ((puVar2 != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f44a4), bVar1)) {
    return *(int *)(puVar2 + 0x274);
  }
  return 1;
}


// --- GetGUIListBoxWideMode  @00679524  body=82  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: function GetGUIListBoxWideMode(index: Integer): Boolean */

bool __stdcall GetGUIListBoxWideMode(int index)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  puVar2 = (undefined *)GetCollectionItemByIndex(puVar2,index);
  if ((puVar2 != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f469c), bVar1)) {
    puVar2 = *(undefined **)(puVar2 + 0x268);
  }
  if ((puVar2 != (undefined *)0x0) &&
     (bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f44a4), bVar1)) {
    return (bool)puVar2[0x2b4];
  }
  return false;
}


// --- SetGUIListBoxItemIndex  @00679df0  body=110  c=0/6 ---
//   callees: FUN_005f56b8, FUN_005f629c, FUN_00867da4, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIListBoxItemIndex(index: Integer; aitemindex: Integer) */

void __stdcall SetGUIListBoxItemIndex(int index,int aitemindex)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  puVar2 = (undefined *)GetCollectionItemByIndex(puVar2,index);
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f469c);
    if (bVar1) {
      puVar2 = *(undefined **)(puVar2 + 0x268);
    }
  }
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f44a4);
    if (bVar1) {
      FUN_005f56b8(puVar2,aitemindex);
      if (*(int *)(puVar2 + 0x2ac) != 0) {
        FUN_005f629c();
      }
      FUN_00867da4(puVar2,10);
    }
  }
  return;
}


// --- SetGUIListBoxItemIndexSilent  @00679e60  body=141  c=0/4 ---
//   callees: FUN_005f56b8, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIListBoxItemIndexSilent(index: Integer; aitemindex: Integer) */

void __stdcall SetGUIListBoxItemIndexSilent(int index,int aitemindex)

{
  undefined4 uVar1;
  undefined4 uVar2;
  bool bVar3;
  undefined *puVar4;
  
  puVar4 = GetDMScriptRoot();
  puVar4 = (undefined *)GetCollectionItemByIndex(puVar4,index);
  if (puVar4 != (undefined *)0x0) {
    bVar3 = _System_IsClass(puVar4,(undefined *)&PTR_FUN_005f469c);
    if (bVar3) {
      puVar4 = *(undefined **)(puVar4 + 0x268);
    }
  }
  if (puVar4 != (undefined *)0x0) {
    bVar3 = _System_IsClass(puVar4,(undefined *)&PTR_FUN_005f44a4);
    if (bVar3) {
      uVar1 = *(undefined4 *)(puVar4 + 0x288);
      uVar2 = *(undefined4 *)(puVar4 + 0x28c);
      *(undefined4 *)(puVar4 + 0x288) = 0;
      *(undefined4 *)(puVar4 + 0x28c) = 0;
      FUN_005f56b8(puVar4,aitemindex);
      *(undefined4 *)(puVar4 + 0x288) = uVar1;
      *(undefined4 *)(puVar4 + 0x28c) = uVar2;
    }
  }
  return;
}


// --- SetGUIListBoxItemTag  @00679c98  body=85  c=0/4 ---
//   callees: FUN_005f5ebc, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIListBoxItemTag(index: Integer; aitemindex: Integer; aitemtag:
   Integer) */

void __stdcall SetGUIListBoxItemTag(int index,int aitemindex,int aitemtag)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  puVar2 = (undefined *)GetCollectionItemByIndex(puVar2,index);
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f469c);
    if (bVar1) {
      puVar2 = *(undefined **)(puVar2 + 0x268);
    }
  }
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f44a4);
    if (bVar1) {
      FUN_005f5ebc(puVar2,aitemindex,aitemtag);
    }
  }
  return;
}


// --- SetGUIListBoxItemValue  @00679aa4  body=85  c=0/4 ---
//   callees: FUN_005f5db4, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIListBoxItemValue(index: Integer; aitemindex: Integer; const
   aitemvalue: String) */

void __stdcall SetGUIListBoxItemValue(int index,int aitemindex,char *aitemvalue)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  puVar2 = (undefined *)GetCollectionItemByIndex(puVar2,index);
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f469c);
    if (bVar1) {
      puVar2 = *(undefined **)(puVar2 + 0x268);
    }
  }
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f44a4);
    if (bVar1) {
      FUN_005f5db4(puVar2,aitemindex,aitemvalue);
    }
  }
  return;
}


// --- SetGUIListBoxItemWideValue  @00679afc  body=111  c=0/5 ---
//   callees: FUN_004a6e54, FUN_005f5e38, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIListBoxItemWideValue(index: Integer; aitemindex: Integer; arg:
   Integer) */

void __stdcall SetGUIListBoxItemWideValue(int index,int aitemindex,int arg)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  puVar2 = (undefined *)GetCollectionItemByIndex(puVar2,index);
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f469c);
    if (bVar1) {
      puVar2 = *(undefined **)(puVar2 + 0x268);
    }
  }
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f44a4);
    if (bVar1) {
      iVar3 = FUN_004a6e54(arg,0,0xff);
      FUN_005f5e38(puVar2,aitemindex,*(undefined4 *)(PTR_DAT_008fc6d8 + iVar3 * 4));
    }
  }
  return;
}


// --- SetGUIListBoxItemsFromActiveParser  @0067a38c  body=174  c=0/8 ---
//   callees: FUN_005f5728, FUN_005f5848, FUN_008959b0, FUN_00895d5c, FUN_00896a8c, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIListBoxItemsFromActiveParser(index: Integer) */

void __stdcall SetGUIListBoxItemsFromActiveParser(int index)

{
  bool bVar1;
  undefined *puVar2;
  undefined *puVar3;
  int iVar4;
  int iVar5;
  undefined4 uVar6;
  int local_8;
  
  puVar2 = GetDMScriptRoot();
  puVar2 = (undefined *)GetCollectionItemByIndex(puVar2,index);
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f469c);
    if (bVar1) {
      puVar2 = *(undefined **)(puVar2 + 0x268);
    }
  }
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f44a4);
    if (bVar1) {
      FUN_005f5848(puVar2);
      puVar3 = GetDMScriptRoot();
      if (*(int *)(puVar3 + 0x74) != 0) {
        puVar3 = GetDMScriptRoot();
        iVar4 = FUN_008959b0(*(undefined4 *)(puVar3 + 0x74));
        if (-1 < iVar4 + -1) {
          local_8 = 0;
          do {
            puVar3 = GetDMScriptRoot();
            iVar5 = FUN_00895d5c(*(undefined4 *)(puVar3 + 0x74),local_8);
            uVar6 = FUN_00896a8c(iVar5,&DAT_0067a444,0);
            FUN_005f5728(puVar2,*(undefined4 *)(iVar5 + 0x10),uVar6);
            local_8 = local_8 + 1;
            iVar4 = iVar4 + -1;
          } while (iVar4 != 0);
        }
      }
    }
  }
  return;
}


// --- SetGUIListBoxMouseTrack  @0067a330  body=81  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIListBoxMouseTrack(index: Integer; atrack: Integer) */

void __stdcall SetGUIListBoxMouseTrack(int index,int atrack)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  puVar2 = (undefined *)GetCollectionItemByIndex(puVar2,index);
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f469c);
    if (bVar1) {
      puVar2 = *(undefined **)(puVar2 + 0x268);
    }
  }
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f44a4);
    if (bVar1) {
      puVar2[0x290] = (undefined1)atrack;
    }
  }
  return;
}


// --- SetGUIListBoxMouseTrackFontColor  @00679684  body=114  c=0/4 ---
//   callees: FUN_004a21e8, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* WARNING: Type propagation algorithm not settling */
/* DWS-native: procedure SetGUIListBoxMouseTrackFontColor(index: Integer; r: Float; g: Float; b:
   Float; a: Float) */

void __stdcall SetGUIListBoxMouseTrackFontColor(int index,float r,float g,float b,float a)

{
  bool bVar1;
  undefined *puVar2;
  undefined4 *puVar3;
  byte bVar4;
  undefined4 auStack_17f0 [1524];
  undefined4 local_14;
  
  bVar4 = 0;
  puVar2 = GetDMScriptRoot();
  puVar2 = (undefined *)GetCollectionItemByIndex(puVar2,index);
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f469c);
    if (bVar1) {
      puVar2 = *(undefined **)(puVar2 + 0x268);
    }
  }
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f44a4);
    if (bVar1) {
      FUN_004a21e8(&stack0xffffffec);
      puVar3 = (undefined4 *)(puVar2 + (uint)bVar4 * -8 + 0x29c);
      *(undefined4 *)(puVar2 + 0x298) = local_14;
      *puVar3 = *(undefined4 *)((int)&stack0xfffffff0 + (uint)bVar4 * 0xfffffffe * 4);
      puVar3[(uint)bVar4 * -2 + 1] =
           *(undefined4 *)(&stack0xfffffff4 + (uint)bVar4 * -8 + (uint)bVar4 * -8);
      (puVar3 + (uint)bVar4 * -2 + 1)[(uint)bVar4 * -2 + 1] =
           *(undefined4 *)
            ((int)(&stack0xfffffff4 + (uint)bVar4 * -8 + (uint)bVar4 * -8) +
            ((uint)bVar4 * -2 + 1) * 4);
    }
  }
  return;
}


// --- SetGUIListBoxMouseTrackMaterialName  @0067962c  body=86  c=0/4 ---
//   callees: FUN_004ef2c0, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIListBoxMouseTrackMaterialName(index: Integer; const amaterial:
   String) */

void __stdcall SetGUIListBoxMouseTrackMaterialName(int index,char *amaterial)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  puVar2 = (undefined *)GetCollectionItemByIndex(puVar2,index);
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f469c);
    if (bVar1) {
      puVar2 = *(undefined **)(puVar2 + 0x268);
    }
  }
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f44a4);
    if (bVar1) {
      FUN_004ef2c0(*(undefined4 *)(puVar2 + 0x26c),amaterial);
    }
  }
  return;
}


// --- SetGUIListBoxRowHeight  @0067a0e4  body=82  c=0/4 ---
//   callees: FUN_005f565c, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIListBoxRowHeight(index: Integer; arowheight: Integer) */

void __stdcall SetGUIListBoxRowHeight(int index,int arowheight)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  puVar2 = (undefined *)GetCollectionItemByIndex(puVar2,index);
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f469c);
    if (bVar1) {
      puVar2 = *(undefined **)(puVar2 + 0x268);
    }
  }
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f44a4);
    if (bVar1) {
      FUN_005f565c(puVar2,arowheight);
    }
  }
  return;
}


// --- SetGUIListBoxScrollerMaterialName  @006795d0  body=89  c=0/3 ---
//   callees: GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIListBoxScrollerMaterialName(index: Integer; const amaterial: String)
    */

void __stdcall SetGUIListBoxScrollerMaterialName(int index,char *amaterial)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  puVar2 = (undefined *)GetCollectionItemByIndex(puVar2,index);
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f469c);
    if (bVar1) {
      puVar2 = *(undefined **)(puVar2 + 0x268);
    }
  }
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f44a4);
    if (bVar1) {
      (**(code **)(**(int **)(puVar2 + 0x2a8) + 0x158))(*(int **)(puVar2 + 0x2a8),amaterial);
    }
  }
  return;
}


// --- SetGUIListBoxSelectedMaterialName  @00679578  body=86  c=0/4 ---
//   callees: FUN_004ef2c0, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIListBoxSelectedMaterialName(index: Integer; const amaterial: String)
    */

void __stdcall SetGUIListBoxSelectedMaterialName(int index,char *amaterial)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  puVar2 = (undefined *)GetCollectionItemByIndex(puVar2,index);
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f469c);
    if (bVar1) {
      puVar2 = *(undefined **)(puVar2 + 0x268);
    }
  }
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f44a4);
    if (bVar1) {
      FUN_004ef2c0(*(undefined4 *)(puVar2 + 0x268),amaterial);
    }
  }
  return;
}


// --- SetGUIListBoxTopIndex  @00679d48  body=82  c=0/4 ---
//   callees: FUN_005f5674, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIListBoxTopIndex(index: Integer; aitemindex: Integer) */

void __stdcall SetGUIListBoxTopIndex(int index,int aitemindex)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  puVar2 = (undefined *)GetCollectionItemByIndex(puVar2,index);
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f469c);
    if (bVar1) {
      puVar2 = *(undefined **)(puVar2 + 0x268);
    }
  }
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f44a4);
    if (bVar1) {
      FUN_005f5674(puVar2,aitemindex);
    }
  }
  return;
}


// --- SetGUIListBoxVisibleRows  @0067a190  body=82  c=0/4 ---
//   callees: FUN_005f5608, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIListBoxVisibleRows(index: Integer; avisiblerows: Integer) */

void __stdcall SetGUIListBoxVisibleRows(int index,int avisiblerows)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  puVar2 = (undefined *)GetCollectionItemByIndex(puVar2,index);
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f469c);
    if (bVar1) {
      puVar2 = *(undefined **)(puVar2 + 0x268);
    }
  }
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f44a4);
    if (bVar1) {
      FUN_005f5608(puVar2,avisiblerows);
    }
  }
  return;
}


// --- SetGUIListBoxWideMode  @006794d0  body=82  c=0/4 ---
//   callees: FUN_005f5f04, GetCollectionItemByIndex, GetDMScriptRoot, _System_IsClass


/* DWS-native: procedure SetGUIListBoxWideMode(index: Integer; amode: Boolean) */

void __stdcall SetGUIListBoxWideMode(int index,bool amode)

{
  bool bVar1;
  undefined *puVar2;
  
  puVar2 = GetDMScriptRoot();
  puVar2 = (undefined *)GetCollectionItemByIndex(puVar2,index);
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f469c);
    if (bVar1) {
      puVar2 = *(undefined **)(puVar2 + 0x268);
    }
  }
  if (puVar2 != (undefined *)0x0) {
    bVar1 = _System_IsClass(puVar2,(undefined *)&PTR_FUN_005f44a4);
    if (bVar1) {
      FUN_005f5f04(puVar2,amode);
    }
  }
  return;
}


