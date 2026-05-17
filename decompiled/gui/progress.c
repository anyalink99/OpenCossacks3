// =============================================================== //
// Bucket: gui/progress
// Functions: 8
// =============================================================== //
//
// Table of contents:
//   GUIProgressShortcuts                                         @ 006754cc  body=19, callers=0
//   GetGUIProgressBarElementHandle                               @ 006764d8  body=20, callers=0
//   GetGUIProgressControlPriority                                @ 0067e108  body=22, callers=0
//   GetGUIProgressControlThread                                  @ 0067e0d8  body=19, callers=0
//   GetGUIProgressInterval                                       @ 0067c66c  body=20, callers=0
//   SetGUIProgressControlPriority                                @ 0067e120  body=28, callers=0
//   SetGUIProgressControlThread                                  @ 0067e0ec  body=28, callers=0
//   SetGUIProgressInterval                                       @ 0067c680  body=29, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006754cc
// name:      GUIProgressShortcuts
// signature: DWS-native: procedure GUIProgressShortcuts
// body_size: 19
// callers (0): (none)
// callees (3): FUN_00710248, FUN_007704c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GUIProgressShortcuts */

void __stdcall GUIProgressShortcuts(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_007704c8();
  return;
}


// ====================================================================== //
// addr:      006764d8
// name:      GetGUIProgressBarElementHandle
// signature: DWS-native: function GetGUIProgressBarElementHandle(): Integer
// body_size: 20
// callers (0): (none)
// callees (2): FUN_007101f0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIProgressBarElementHandle(): Integer */

int __stdcall GetGUIProgressBarElementHandle(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  return *(int *)(iVar1 + 0x13c);
}


// ====================================================================== //
// addr:      0067e108
// name:      GetGUIProgressControlPriority
// signature: DWS-native: function GetGUIProgressControlPriority: Integer
// body_size: 22
// callers (0): (none)
// callees (3): FUN_00710248, FUN_0076b8a0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIProgressControlPriority: Integer */

int __stdcall GetGUIProgressControlPriority(void)

{
  int iVar1;
  uint uVar2;
  
  iVar1 = GetDMScriptRoot();
  FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  uVar2 = FUN_0076b8a0();
  return uVar2 & 0x7f;
}


// ====================================================================== //
// addr:      0067e0d8
// name:      GetGUIProgressControlThread
// signature: DWS-native: function GetGUIProgressControlThread: Boolean
// body_size: 19
// callers (0): (none)
// callees (3): FUN_00710248, FUN_0076b894, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIProgressControlThread: Boolean */

bool __stdcall GetGUIProgressControlThread(void)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  FUN_00710248(*(undefined4 *)(iVar2 + 0x4c));
  uVar1 = FUN_0076b894();
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      0067c66c
// name:      GetGUIProgressInterval
// signature: DWS-native: function GetGUIProgressInterval: Integer
// body_size: 20
// callers (0): (none)
// callees (2): FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUIProgressInterval: Integer */

int __stdcall GetGUIProgressInterval(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  return *(int *)(iVar1 + 0x348);
}


// ====================================================================== //
// addr:      0067e120
// name:      SetGUIProgressControlPriority
// signature: DWS-native: procedure SetGUIProgressControlPriority(const v: Integer)
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00710248, FUN_0076b8b8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIProgressControlPriority(const v: Integer) */

void __stdcall SetGUIProgressControlPriority(int v)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_0076b8b8(uVar2,(undefined1)v);
  return;
}


// ====================================================================== //
// addr:      0067e0ec
// name:      SetGUIProgressControlThread
// signature: DWS-native: procedure SetGUIProgressControlThread(const v: Boolean)
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00710248, FUN_0076b884, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIProgressControlThread(const v: Boolean) */

void __stdcall SetGUIProgressControlThread(bool v)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_0076b884(uVar2,v);
  return;
}


// ====================================================================== //
// addr:      0067c680
// name:      SetGUIProgressInterval
// signature: DWS-native: procedure SetGUIProgressInterval(const val: Integer)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUIProgressInterval(const val: Integer) */

void __stdcall SetGUIProgressInterval(int val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  *(int *)(iVar1 + 0x348) = val;
  return;
}


