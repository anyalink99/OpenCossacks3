// =============================================================== //
// Bucket: gui/get
// Functions: 9
// =============================================================== //
//
// Table of contents:
//   GUIGetCursorPos                                              @ 0067de8c  body=36, callers=0
//   GUIGetDataViewerZoneCount                                    @ 0067bb7c  body=31, callers=0
//   GUIGetGroupDataViewerCurrentSelectionExist                   @ 0067914c  body=93, callers=0
//   GUIGetGroupDataViewerExist                                   @ 00678da0  body=69, callers=0
//   GUIGetGroupDataViewerFixedExist                              @ 00678e8c  body=69, callers=0
//   GUIGetGroupDataViewerZoneExist                               @ 00678fb0  body=69, callers=0
//   GUIGetPlayerDataViewerZoneExist                              @ 0067b8b4  body=69, callers=0
//   GUIGetScreenHeight                                           @ 0067deb8  body=6, callers=0
//   GUIGetScreenWidth                                            @ 0067deb0  body=6, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      0067de8c
// name:      GUIGetCursorPos
// signature: DWS-native: procedure GUIGetCursorPos(var screenx: Integer; var screeny: Integer)
// body_size: 36
// callers (0): (none)
// callees (1): FUN_0057a980
// ====================================================================== //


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


// ====================================================================== //
// addr:      0067bb7c
// name:      GUIGetDataViewerZoneCount
// signature: DWS-native: function GUIGetDataViewerZoneCount: Integer
// body_size: 31
// callers (0): (none)
// callees (3): FUN_00425ddc, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GUIGetDataViewerZoneCount: Integer */

int __stdcall GUIGetDataViewerZoneCount(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_00425ddc(*(undefined4 *)(*(int *)(iVar1 + 0xe8) + 0xb8));
  return iVar1;
}


// ====================================================================== //
// addr:      0067914c
// name:      GUIGetGroupDataViewerCurrentSelectionExist
// signature: DWS-native: function GUIGetGroupDataViewerCurrentSelectionExist(agrhandle:integer):Boolean
// body_size: 93
// callers (0): (none)
// callees (4): FUN_005d89ac, FUN_007060d8, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GUIGetGroupDataViewerCurrentSelectionExist(agrhandle:integer):Boolean */

bool __stdcall GUIGetGroupDataViewerCurrentSelectionExist(int agrhandle)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 unaff_BL;
  
  uVar1 = GetDMScriptRoot();
  uVar1 = FUN_007060d8(uVar1,agrhandle);
  iVar2 = GetDMScriptRoot();
  iVar2 = FUN_007101f0(*(undefined4 *)(iVar2 + 0x4c));
  if (*(int *)(*(int *)(iVar2 + 0xe8) + 0xf8) != 0) {
    iVar2 = GetDMScriptRoot();
    iVar2 = FUN_007101f0(*(undefined4 *)(iVar2 + 0x4c));
    iVar2 = FUN_005d89ac(*(undefined4 *)(*(int *)(iVar2 + 0xe8) + 0xf8),uVar1);
    unaff_BL = -1 < iVar2;
  }
  return (bool)unaff_BL;
}


// ====================================================================== //
// addr:      00678da0
// name:      GUIGetGroupDataViewerExist
// signature: DWS-native: function GUIGetGroupDataViewerExist(agrhandle:integer):Boolean
// body_size: 69
// callers (0): (none)
// callees (4): FUN_005d715c, FUN_007060d8, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GUIGetGroupDataViewerExist(agrhandle:integer):Boolean */

bool __stdcall GUIGetGroupDataViewerExist(int agrhandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  bool bVar4;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,agrhandle);
  if (iVar2 == 0) {
    bVar4 = false;
  }
  else {
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_007101f0(*(undefined4 *)(iVar3 + 0x4c));
    iVar2 = FUN_005d715c(*(undefined4 *)(*(int *)(iVar3 + 0xe8) + 0xa4),iVar2);
    bVar4 = -1 < iVar2;
  }
  return bVar4;
}


// ====================================================================== //
// addr:      00678e8c
// name:      GUIGetGroupDataViewerFixedExist
// signature: DWS-native: function GUIGetGroupDataViewerFixedExist(agrhandle:integer):Boolean
// body_size: 69
// callers (0): (none)
// callees (4): FUN_005d715c, FUN_007060d8, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GUIGetGroupDataViewerFixedExist(agrhandle:integer):Boolean */

bool __stdcall GUIGetGroupDataViewerFixedExist(int agrhandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  bool bVar4;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,agrhandle);
  if (iVar2 == 0) {
    bVar4 = false;
  }
  else {
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_007101f0(*(undefined4 *)(iVar3 + 0x4c));
    iVar2 = FUN_005d715c(*(undefined4 *)(*(int *)(iVar3 + 0xe8) + 0xac),iVar2);
    bVar4 = -1 < iVar2;
  }
  return bVar4;
}


// ====================================================================== //
// addr:      00678fb0
// name:      GUIGetGroupDataViewerZoneExist
// signature: DWS-native: function GUIGetGroupDataViewerZoneExist(agrhandle:integer):Boolean
// body_size: 69
// callers (0): (none)
// callees (4): FUN_005d7808, FUN_007060d8, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GUIGetGroupDataViewerZoneExist(agrhandle:integer):Boolean */

bool __stdcall GUIGetGroupDataViewerZoneExist(int agrhandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  bool bVar4;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,agrhandle);
  if (iVar2 == 0) {
    bVar4 = false;
  }
  else {
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_007101f0(*(undefined4 *)(iVar3 + 0x4c));
    iVar2 = FUN_005d7808(*(undefined4 *)(*(int *)(iVar3 + 0xe8) + 0xb4),iVar2);
    bVar4 = iVar2 != 0;
  }
  return bVar4;
}


// ====================================================================== //
// addr:      0067b8b4
// name:      GUIGetPlayerDataViewerZoneExist
// signature: DWS-native: function GUIGetPlayerDataViewerZoneExist(cplhandle: Integer): Boolean
// body_size: 69
// callers (0): (none)
// callees (4): FUN_005d8fd8, FUN_00706180, FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GUIGetPlayerDataViewerZoneExist(cplhandle: Integer): Boolean */

bool __stdcall GUIGetPlayerDataViewerZoneExist(int cplhandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  bool bVar4;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,cplhandle);
  if (iVar2 == 0) {
    bVar4 = false;
  }
  else {
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_007101f0(*(undefined4 *)(iVar3 + 0x4c));
    iVar2 = FUN_005d8fd8(*(undefined4 *)(*(int *)(iVar3 + 0xe8) + 0xb8),iVar2);
    bVar4 = iVar2 != 0;
  }
  return bVar4;
}


// ====================================================================== //
// addr:      0067deb8
// name:      GUIGetScreenHeight
// signature: DWS-native: function GUIGetScreenHeight: Integer
// body_size: 6
// callers (0): (none)
// callees (1): FUN_0057a998
// ====================================================================== //


/* DWS-native: function GUIGetScreenHeight: Integer */

int __stdcall GUIGetScreenHeight(void)

{
  int iVar1;
  
  iVar1 = FUN_0057a998();
  return iVar1;
}


// ====================================================================== //
// addr:      0067deb0
// name:      GUIGetScreenWidth
// signature: DWS-native: function GUIGetScreenWidth: Integer
// body_size: 6
// callers (0): (none)
// callees (1): FUN_0057a988
// ====================================================================== //


/* DWS-native: function GUIGetScreenWidth: Integer */

int __stdcall GUIGetScreenWidth(void)

{
  int iVar1;
  
  iVar1 = FUN_0057a988();
  return iVar1;
}


