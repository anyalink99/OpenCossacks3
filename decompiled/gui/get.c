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
//   callees: FUN_00425ddc, FUN_007101f0, GetDMScriptRoot


/* DWS-native: function GUIGetDataViewerZoneCount: Integer */

int __stdcall GUIGetDataViewerZoneCount(void)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007101f0(*(undefined4 *)(puVar1 + 0x4c));
  iVar2 = FUN_00425ddc(*(undefined4 *)(*(int *)(iVar2 + 0xe8) + 0xb8));
  return iVar2;
}


// --- GUIGetGroupDataViewerCurrentSelectionExist  @0067914c  body=93  c=0/4 ---
//   callees: FUN_005d89ac, FUN_007060d8, FUN_007101f0, GetDMScriptRoot


/* DWS-native: function GUIGetGroupDataViewerCurrentSelectionExist(agrhandle:integer):Boolean */

bool __stdcall GUIGetGroupDataViewerCurrentSelectionExist(int agrhandle)

{
  undefined *puVar1;
  undefined4 uVar2;
  int iVar3;
  undefined1 unaff_BL;
  
  puVar1 = GetDMScriptRoot();
  uVar2 = FUN_007060d8(puVar1,agrhandle);
  puVar1 = GetDMScriptRoot();
  iVar3 = FUN_007101f0(*(undefined4 *)(puVar1 + 0x4c));
  if (*(int *)(*(int *)(iVar3 + 0xe8) + 0xf8) != 0) {
    puVar1 = GetDMScriptRoot();
    iVar3 = FUN_007101f0(*(undefined4 *)(puVar1 + 0x4c));
    iVar3 = FUN_005d89ac(*(undefined4 *)(*(int *)(iVar3 + 0xe8) + 0xf8),uVar2);
    unaff_BL = -1 < iVar3;
  }
  return (bool)unaff_BL;
}


// --- GUIGetGroupDataViewerExist  @00678da0  body=69  c=0/4 ---
//   callees: FUN_005d715c, FUN_007060d8, FUN_007101f0, GetDMScriptRoot


/* DWS-native: function GUIGetGroupDataViewerExist(agrhandle:integer):Boolean */

bool __stdcall GUIGetGroupDataViewerExist(int agrhandle)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
  bool bVar4;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(puVar1,agrhandle);
  if (iVar2 == 0) {
    bVar4 = false;
  }
  else {
    puVar1 = GetDMScriptRoot();
    iVar3 = FUN_007101f0(*(undefined4 *)(puVar1 + 0x4c));
    iVar2 = FUN_005d715c(*(undefined4 *)(*(int *)(iVar3 + 0xe8) + 0xa4),iVar2);
    bVar4 = -1 < iVar2;
  }
  return bVar4;
}


// --- GUIGetGroupDataViewerFixedExist  @00678e8c  body=69  c=0/4 ---
//   callees: FUN_005d715c, FUN_007060d8, FUN_007101f0, GetDMScriptRoot


/* DWS-native: function GUIGetGroupDataViewerFixedExist(agrhandle:integer):Boolean */

bool __stdcall GUIGetGroupDataViewerFixedExist(int agrhandle)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
  bool bVar4;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(puVar1,agrhandle);
  if (iVar2 == 0) {
    bVar4 = false;
  }
  else {
    puVar1 = GetDMScriptRoot();
    iVar3 = FUN_007101f0(*(undefined4 *)(puVar1 + 0x4c));
    iVar2 = FUN_005d715c(*(undefined4 *)(*(int *)(iVar3 + 0xe8) + 0xac),iVar2);
    bVar4 = -1 < iVar2;
  }
  return bVar4;
}


// --- GUIGetGroupDataViewerZoneExist  @00678fb0  body=69  c=0/4 ---
//   callees: FUN_005d7808, FUN_007060d8, FUN_007101f0, GetDMScriptRoot


/* DWS-native: function GUIGetGroupDataViewerZoneExist(agrhandle:integer):Boolean */

bool __stdcall GUIGetGroupDataViewerZoneExist(int agrhandle)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
  bool bVar4;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(puVar1,agrhandle);
  if (iVar2 == 0) {
    bVar4 = false;
  }
  else {
    puVar1 = GetDMScriptRoot();
    iVar3 = FUN_007101f0(*(undefined4 *)(puVar1 + 0x4c));
    iVar2 = FUN_005d7808(*(undefined4 *)(*(int *)(iVar3 + 0xe8) + 0xb4),iVar2);
    bVar4 = iVar2 != 0;
  }
  return bVar4;
}


// --- GUIGetPlayerDataViewerZoneExist  @0067b8b4  body=69  c=0/4 ---
//   callees: FUN_005d8fd8, FUN_00706180, FUN_007101f0, GetDMScriptRoot


/* DWS-native: function GUIGetPlayerDataViewerZoneExist(cplhandle: Integer): Boolean */

bool __stdcall GUIGetPlayerDataViewerZoneExist(int cplhandle)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
  bool bVar4;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(puVar1,cplhandle);
  if (iVar2 == 0) {
    bVar4 = false;
  }
  else {
    puVar1 = GetDMScriptRoot();
    iVar3 = FUN_007101f0(*(undefined4 *)(puVar1 + 0x4c));
    iVar2 = FUN_005d8fd8(*(undefined4 *)(*(int *)(iVar3 + 0xe8) + 0xb8),iVar2);
    bVar4 = iVar2 != 0;
  }
  return bVar4;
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


