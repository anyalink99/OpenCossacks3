// =============================================================== //
// Bucket: gui/get
// Functions: 9
// =============================================================== //
//
// Table of contents:
//   GUIGetCursorPos                                              @ 0067de8c  body=36, c=0/1
//   GUIGetDataViewerZoneCount                                    @ 0067bb7c  body=31, c=0/3
//   GUIGetGroupDataViewerCurrentSelectionExist                   @ 0067914c  body=93, c=0/4
//   GUIGetGroupDataViewerExist                                   @ 00678da0  body=69, c=0/4
//   GUIGetGroupDataViewerFixedExist                              @ 00678e8c  body=69, c=0/4
//   GUIGetGroupDataViewerZoneExist                               @ 00678fb0  body=69, c=0/4
//   GUIGetPlayerDataViewerZoneExist                              @ 0067b8b4  body=69, c=0/4
//   GUIGetScreenHeight                                           @ 0067deb8  body=6, c=0/1
//   GUIGetScreenWidth                                            @ 0067deb0  body=6, c=0/1
//
// =============================================================== //

// --- GUIGetCursorPos  @0067de8c  body=36  c=0/1 ---
//   callees: FUN_0057a980


/* DWS-native: procedure GUIGetCursorPos(var screenx: Integer; var screeny: Integer) */

void __stdcall GUIGetCursorPos(int *screenx,int *screeny)

{
  int local_c;
  int local_8;
  
  FUN_0057a980(&local_c);
  *screenx = local_c;
  *screeny = local_8;
  return;
}


// --- GUIGetDataViewerZoneCount  @0067bb7c  body=31  c=0/3 ---
//   callees: GetDMScriptRoot, GetUIRootManager, _Collection_Count


/* DWS-native: function GUIGetDataViewerZoneCount: Integer */

int __stdcall GUIGetDataViewerZoneCount(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  iVar3 = _Collection_Count(*(TCollection_Internal **)(*(int *)(puVar2 + 0xe8) + 0xb8));
  return iVar3;
}


// --- GUIGetGroupDataViewerCurrentSelectionExist  @0067914c  body=93  c=0/4 ---
//   callees: FUN_005d89ac, GetDMScriptRoot, GetUIRootManager, ResolveTaggedHandle


/* DWS-native: function GUIGetGroupDataViewerCurrentSelectionExist(agrhandle:integer):Boolean */

bool __stdcall GUIGetGroupDataViewerCurrentSelectionExist(int agrhandle)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined *puVar3;
  int iVar4;
  undefined1 unaff_BL;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)pDVar1,agrhandle);
  pDVar1 = GetDMScriptRoot();
  puVar3 = GetUIRootManager((undefined *)pDVar1->submanager);
  if (*(int *)(*(int *)(puVar3 + 0xe8) + 0xf8) != 0) {
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetUIRootManager((undefined *)pDVar1->submanager);
    iVar4 = FUN_005d89ac(*(undefined4 *)(*(int *)(puVar3 + 0xe8) + 0xf8),puVar2);
    unaff_BL = -1 < iVar4;
  }
  return (bool)unaff_BL;
}


// --- GUIGetGroupDataViewerExist  @00678da0  body=69  c=0/4 ---
//   callees: FUN_005d715c, GetDMScriptRoot, GetUIRootManager, ResolveTaggedHandle


/* DWS-native: function GUIGetGroupDataViewerExist(agrhandle:integer):Boolean */

bool __stdcall GUIGetGroupDataViewerExist(int agrhandle)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined *puVar3;
  int iVar4;
  bool bVar5;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)pDVar1,agrhandle);
  if (puVar2 == (undefined *)0x0) {
    bVar5 = false;
  }
  else {
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetUIRootManager((undefined *)pDVar1->submanager);
    iVar4 = FUN_005d715c(*(undefined4 *)(*(int *)(puVar3 + 0xe8) + 0xa4),puVar2);
    bVar5 = -1 < iVar4;
  }
  return bVar5;
}


// --- GUIGetGroupDataViewerFixedExist  @00678e8c  body=69  c=0/4 ---
//   callees: FUN_005d715c, GetDMScriptRoot, GetUIRootManager, ResolveTaggedHandle


/* DWS-native: function GUIGetGroupDataViewerFixedExist(agrhandle:integer):Boolean */

bool __stdcall GUIGetGroupDataViewerFixedExist(int agrhandle)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined *puVar3;
  int iVar4;
  bool bVar5;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)pDVar1,agrhandle);
  if (puVar2 == (undefined *)0x0) {
    bVar5 = false;
  }
  else {
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetUIRootManager((undefined *)pDVar1->submanager);
    iVar4 = FUN_005d715c(*(undefined4 *)(*(int *)(puVar3 + 0xe8) + 0xac),puVar2);
    bVar5 = -1 < iVar4;
  }
  return bVar5;
}


// --- GUIGetGroupDataViewerZoneExist  @00678fb0  body=69  c=0/4 ---
//   callees: FUN_005d7808, GetDMScriptRoot, GetUIRootManager, ResolveTaggedHandle


/* DWS-native: function GUIGetGroupDataViewerZoneExist(agrhandle:integer):Boolean */

bool __stdcall GUIGetGroupDataViewerZoneExist(int agrhandle)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined *puVar3;
  int iVar4;
  bool bVar5;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)pDVar1,agrhandle);
  if (puVar2 == (undefined *)0x0) {
    bVar5 = false;
  }
  else {
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetUIRootManager((undefined *)pDVar1->submanager);
    iVar4 = FUN_005d7808(*(undefined4 *)(*(int *)(puVar3 + 0xe8) + 0xb4),puVar2);
    bVar5 = iVar4 != 0;
  }
  return bVar5;
}


// --- GUIGetPlayerDataViewerZoneExist  @0067b8b4  body=69  c=0/4 ---
//   callees: FUN_005d8fd8, GetDMScriptRoot, GetUIRootManager, ValidatePlayerHandle


/* DWS-native: function GUIGetPlayerDataViewerZoneExist(cplhandle: Integer): Boolean */

bool __stdcall GUIGetPlayerDataViewerZoneExist(int cplhandle)

{
  DMScriptRoot *pDVar1;
  TPlayer *pTVar2;
  undefined *puVar3;
  int iVar4;
  bool bVar5;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)pDVar1,cplhandle);
  if (pTVar2 == (TPlayer *)0x0) {
    bVar5 = false;
  }
  else {
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetUIRootManager((undefined *)pDVar1->submanager);
    iVar4 = FUN_005d8fd8(*(undefined4 *)(*(int *)(puVar3 + 0xe8) + 0xb8),pTVar2);
    bVar5 = iVar4 != 0;
  }
  return bVar5;
}


// --- GUIGetScreenHeight  @0067deb8  body=6  c=0/1 ---
//   callees: FUN_0057a998


/* DWS-native: function GUIGetScreenHeight: Integer */

int __stdcall GUIGetScreenHeight(void)

{
  int iVar1;
  
  iVar1 = FUN_0057a998();
  return iVar1;
}


// --- GUIGetScreenWidth  @0067deb0  body=6  c=0/1 ---
//   callees: FUN_0057a988


/* DWS-native: function GUIGetScreenWidth: Integer */

int __stdcall GUIGetScreenWidth(void)

{
  int iVar1;
  
  iVar1 = FUN_0057a988();
  return iVar1;
}


