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
//   callees: FUN_007704c8, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure GUIProgressShortcuts */

void __stdcall GUIProgressShortcuts(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  GetGUIRoot((undefined *)pDVar1->submanager);
  FUN_007704c8();
  return;
}


// --- GetGUIProgressBarElementHandle  @006764d8  body=20  c=0/2 ---
//   callees: GetDMScriptRoot, GetUIRootManager


/* DWS-native: function GetGUIProgressBarElementHandle(): Integer */

int __stdcall GetGUIProgressBarElementHandle(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetUIRootManager((undefined *)pDVar1->submanager);
  return *(int *)(puVar2 + 0x13c);
}


// --- GetGUIProgressControlPriority  @0067e108  body=22  c=0/3 ---
//   callees: FUN_0076b8a0, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIProgressControlPriority: Integer */

int __stdcall GetGUIProgressControlPriority(void)

{
  DMScriptRoot *pDVar1;
  uint uVar2;
  
  pDVar1 = GetDMScriptRoot();
  GetGUIRoot((undefined *)pDVar1->submanager);
  uVar2 = FUN_0076b8a0();
  return uVar2 & 0x7f;
}


// --- GetGUIProgressControlThread  @0067e0d8  body=19  c=0/3 ---
//   callees: FUN_0076b894, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIProgressControlThread: Boolean */

bool __stdcall GetGUIProgressControlThread(void)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  GetGUIRoot((undefined *)pDVar2->submanager);
  uVar1 = FUN_0076b894();
  return (bool)uVar1;
}


// --- GetGUIProgressInterval  @0067c66c  body=20  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUIProgressInterval: Integer */

int __stdcall GetGUIProgressInterval(void)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  return *(int *)(puVar2 + 0x348);
}


// --- SetGUIProgressControlPriority  @0067e120  body=28  c=0/3 ---
//   callees: FUN_0076b8b8, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIProgressControlPriority(const v: Integer) */

void __stdcall SetGUIProgressControlPriority(int v)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  FUN_0076b8b8(puVar2,(undefined1)v);
  return;
}


// --- SetGUIProgressControlThread  @0067e0ec  body=28  c=0/3 ---
//   callees: FUN_0076b884, GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIProgressControlThread(const v: Boolean) */

void __stdcall SetGUIProgressControlThread(bool v)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  FUN_0076b884(puVar2,v);
  return;
}


// --- SetGUIProgressInterval  @0067c680  body=29  c=0/2 ---
//   callees: GetDMScriptRoot, GetGUIRoot


/* DWS-native: procedure SetGUIProgressInterval(const val: Integer) */

void __stdcall SetGUIProgressInterval(int val)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = GetGUIRoot((undefined *)pDVar1->submanager);
  *(int *)(puVar2 + 0x348) = val;
  return;
}


