// =============================================================== //
// Bucket: gui/progress
// Functions: 8
// =============================================================== //
//
// Table of contents:
//   GUIProgressShortcuts                                         @ 006754cc  body=19, c=0/3
//   GetGUIProgressBarElementHandle                               @ 006764d8  body=20, c=0/2
//   GetGUIProgressControlPriority                                @ 0067e108  body=22, c=0/3
//   GetGUIProgressControlThread                                  @ 0067e0d8  body=19, c=0/3
//   GetGUIProgressInterval                                       @ 0067c66c  body=20, c=0/2
//   SetGUIProgressControlPriority                                @ 0067e120  body=28, c=0/3
//   SetGUIProgressControlThread                                  @ 0067e0ec  body=28, c=0/3
//   SetGUIProgressInterval                                       @ 0067c680  body=29, c=0/2
//
// =============================================================== //

// --- GUIProgressShortcuts  @006754cc  body=19  c=0/3 ---
//   callees: FUN_00710248, FUN_007704c8, GetDMScriptRoot


/* DWS-native: procedure GUIProgressShortcuts */

void __stdcall GUIProgressShortcuts(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  FUN_007704c8();
  return;
}


// --- GetGUIProgressBarElementHandle  @006764d8  body=20  c=0/2 ---
//   callees: FUN_007101f0, GetDMScriptRoot


/* DWS-native: function GetGUIProgressBarElementHandle(): Integer */

int __stdcall GetGUIProgressBarElementHandle(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
  return *(int *)(iVar1 + 0x13c);
}


// --- GetGUIProgressControlPriority  @0067e108  body=22  c=0/3 ---
//   callees: FUN_00710248, FUN_0076b8a0, GetDMScriptRoot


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


// --- GetGUIProgressControlThread  @0067e0d8  body=19  c=0/3 ---
//   callees: FUN_00710248, FUN_0076b894, GetDMScriptRoot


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


// --- GetGUIProgressInterval  @0067c66c  body=20  c=0/2 ---
//   callees: FUN_00710248, GetDMScriptRoot


/* DWS-native: function GetGUIProgressInterval: Integer */

int __stdcall GetGUIProgressInterval(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  return *(int *)(iVar1 + 0x348);
}


// --- SetGUIProgressControlPriority  @0067e120  body=28  c=0/3 ---
//   callees: FUN_00710248, FUN_0076b8b8, GetDMScriptRoot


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


// --- SetGUIProgressControlThread  @0067e0ec  body=28  c=0/3 ---
//   callees: FUN_00710248, FUN_0076b884, GetDMScriptRoot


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


// --- SetGUIProgressInterval  @0067c680  body=29  c=0/2 ---
//   callees: FUN_00710248, GetDMScriptRoot


/* DWS-native: procedure SetGUIProgressInterval(const val: Integer) */

void __stdcall SetGUIProgressInterval(int val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  *(int *)(iVar1 + 0x348) = val;
  return;
}


