// =============================================================== //
// Bucket: log
// Functions: 16
// =============================================================== //
//
// Table of contents:
//   GetLogFileEnabled                                            @ 0060fd74  body=8, callers=0
//   IsLogDisabled                                                @ 0060dd94  body=6, callers=0
//   IsLogGlobalDisabled                                          @ 0060ddac  body=6, callers=0
//   IsLogVisible                                                 @ 0060dde0  body=9, callers=0
//   IsLogWndCreated                                              @ 0060dd78  body=11, callers=0
//   Log                                                          @ 0060dbd8  body=52, callers=0
//   LogClear                                                     @ 0060dd60  body=6, callers=0
//   LogClose                                                     @ 0060dd50  body=6, callers=0
//   LogCreateWnd                                                 @ 0060dd68  body=8, callers=0
//   LogDisabled                                                  @ 0060dd84  body=15, callers=0
//   LogEx                                                        @ 0060dc18  body=52, callers=0
//   LogGlobalDisabled                                            @ 0060dd9c  body=15, callers=0
//   LogOpen                                                      @ 0060dcd8  body=75, callers=0
//   LogReleaseWnd                                                @ 0060dd70  body=6, callers=0
//   LogVisible                                                   @ 0060ddb4  body=44, callers=0
//   SetLogFileEnabled                                            @ 0060fd60  body=17, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      0060fd74
// name:      GetLogFileEnabled
// signature: DWS-native: function GetLogFileEnabled: Boolean
// body_size: 8
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetLogFileEnabled: Boolean */

bool __stdcall GetLogFileEnabled(void)

{
  return (bool)*PTR_DAT_008fca6c;
}


// ====================================================================== //
// addr:      0060dd94
// name:      IsLogDisabled
// signature: DWS-native: function IsLogDisabled: Boolean
// body_size: 6
// callers (0): (none)
// callees (1): FUN_008ce438
// ====================================================================== //


/* DWS-native: function IsLogDisabled: Boolean */

bool __stdcall IsLogDisabled(void)

{
  bool bVar1;
  
  bVar1 = (bool)FUN_008ce438();
  return bVar1;
}


// ====================================================================== //
// addr:      0060ddac
// name:      IsLogGlobalDisabled
// signature: DWS-native: function IsLogGlobalDisabled: Boolean
// body_size: 6
// callers (0): (none)
// callees (1): FUN_008ce440
// ====================================================================== //


/* DWS-native: function IsLogGlobalDisabled: Boolean */

bool __stdcall IsLogGlobalDisabled(void)

{
  bool bVar1;
  
  bVar1 = (bool)FUN_008ce440();
  return bVar1;
}


// ====================================================================== //
// addr:      0060dde0
// name:      IsLogVisible
// signature: DWS-native: function IsLogVisible: Boolean
// body_size: 9
// callers (0): (none)
// callees (1): FUN_008ce248
// ====================================================================== //


/* DWS-native: function IsLogVisible: Boolean */

bool __stdcall IsLogVisible(void)

{
  int iVar1;
  
  iVar1 = FUN_008ce248();
  return (bool)*(undefined1 *)(iVar1 + 0x57);
}


// ====================================================================== //
// addr:      0060dd78
// name:      IsLogWndCreated
// signature: DWS-native: function IsLogWndCreated: Boolean
// body_size: 11
// callers (0): (none)
// callees (1): FUN_008ce248
// ====================================================================== //


/* DWS-native: function IsLogWndCreated: Boolean */

bool __stdcall IsLogWndCreated(void)

{
  int iVar1;
  
  iVar1 = FUN_008ce248();
  return iVar1 != 0;
}


// ====================================================================== //
// addr:      0060dbd8
// name:      Log
// signature: DWS-native: procedure Log(const msg: String)
// body_size: 52
// callers (0): (none)
// callees (2): FUN_00405400, FUN_008ce9bc
// ====================================================================== //


/* DWS-native: procedure Log(const msg: String) */

void __stdcall Log(char *msg)

{
  undefined1 *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = 0;
  puStack_10 = &LAB_0060dc0c;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  FUN_008ce9bc(msg,&local_8);
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_0060dc13;
  puStack_10 = (undefined1 *)0x60dc0b;
  FUN_00405400(&local_8,uStack_14,puVar1);
  return;
}


// ====================================================================== //
// addr:      0060dd60
// name:      LogClear
// signature: DWS-native: procedure LogClear()
// body_size: 6
// callers (0): (none)
// callees (1): FUN_008ce470
// ====================================================================== //


/* DWS-native: procedure LogClear() */

void __stdcall LogClear(void)

{
  FUN_008ce470();
  return;
}


// ====================================================================== //
// addr:      0060dd50
// name:      LogClose
// signature: DWS-native: procedure LogClose()
// body_size: 6
// callers (0): (none)
// callees (1): FUN_008ce6cc
// ====================================================================== //


/* DWS-native: procedure LogClose() */

void __stdcall LogClose(void)

{
  FUN_008ce6cc();
  return;
}


// ====================================================================== //
// addr:      0060dd68
// name:      LogCreateWnd
// signature: DWS-native: procedure LogCreateWnd()
// body_size: 8
// callers (0): (none)
// callees (1): FUN_008ce738
// ====================================================================== //


/* DWS-native: procedure LogCreateWnd() */

void __stdcall LogCreateWnd(void)

{
  FUN_008ce738(0);
  return;
}


// ====================================================================== //
// addr:      0060dd84
// name:      LogDisabled
// signature: DWS-native: procedure LogDisabled(dis: Boolean)
// body_size: 15
// callers (0): (none)
// callees (1): FUN_008ce3f8
// ====================================================================== //


/* DWS-native: procedure LogDisabled(dis: Boolean) */

void __stdcall LogDisabled(bool dis)

{
  FUN_008ce3f8(dis);
  return;
}


// ====================================================================== //
// addr:      0060dc18
// name:      LogEx
// signature: DWS-native: procedure LogEx(const msg: String)
// body_size: 52
// callers (0): (none)
// callees (2): FUN_00405400, FUN_008ce9a4
// ====================================================================== //


/* DWS-native: procedure LogEx(const msg: String) */

void __stdcall LogEx(char *msg)

{
  undefined1 *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = 0;
  puStack_10 = &LAB_0060dc4c;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  FUN_008ce9a4(msg,&local_8);
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_0060dc53;
  puStack_10 = (undefined1 *)0x60dc4b;
  FUN_00405400(&local_8,uStack_14,puVar1);
  return;
}


// ====================================================================== //
// addr:      0060dd9c
// name:      LogGlobalDisabled
// signature: DWS-native: procedure LogGlobalDisabled(dis: Boolean)
// body_size: 15
// callers (0): (none)
// callees (1): FUN_008ce400
// ====================================================================== //


/* DWS-native: procedure LogGlobalDisabled(dis: Boolean) */

void __stdcall LogGlobalDisabled(bool dis)

{
  FUN_008ce400(dis);
  return;
}


// ====================================================================== //
// addr:      0060dcd8
// name:      LogOpen
// signature: DWS-native: procedure LogOpen(const msg: String)
// body_size: 75
// callers (0): (none)
// callees (3): FUN_00405400, FUN_00405780, FUN_008ce5ec
// ====================================================================== //


/* DWS-native: procedure LogOpen(const msg: String) */

void __stdcall LogOpen(char *msg)

{
  undefined4 in_ECX;
  undefined4 *in_FS_OFFSET;
  char *pcVar1;
  char *pcVar2;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = 0;
  puStack_10 = &LAB_0060dd23;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  pcVar2 = "----- ";
  pcVar1 = " -----";
  FUN_00405780(&local_8,3,in_ECX," -----",msg);
  FUN_008ce5ec(local_8);
  *in_FS_OFFSET = pcVar1;
  FUN_00405400(&local_8,pcVar1,pcVar2,&LAB_0060dd2a);
  return;
}


// ====================================================================== //
// addr:      0060dd70
// name:      LogReleaseWnd
// signature: DWS-native: procedure LogReleaseWnd()
// body_size: 6
// callers (0): (none)
// callees (1): FUN_008ce778
// ====================================================================== //


/* DWS-native: procedure LogReleaseWnd() */

void __stdcall LogReleaseWnd(void)

{
  FUN_008ce778();
  return;
}


// ====================================================================== //
// addr:      0060ddb4
// name:      LogVisible
// signature: DWS-native: procedure LogVisible(vis: Boolean)
// body_size: 44
// callers (0): (none)
// callees (3): FUN_0047916c, FUN_00479174, FUN_008ce248
// ====================================================================== //


/* DWS-native: procedure LogVisible(vis: Boolean) */

void __stdcall LogVisible(bool vis)

{
  int iVar1;
  
  iVar1 = FUN_008ce248();
  if (iVar1 != 0) {
    if (vis) {
      FUN_008ce248();
      FUN_00479174();
    }
    else {
      FUN_008ce248();
      FUN_0047916c();
    }
  }
  return;
}


// ====================================================================== //
// addr:      0060fd60
// name:      SetLogFileEnabled
// signature: DWS-native: procedure SetLogFileEnabled(val: Boolean)
// body_size: 17
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure SetLogFileEnabled(val: Boolean) */

void __stdcall SetLogFileEnabled(bool val)

{
  *PTR_DAT_008fca6c = val;
  return;
}


