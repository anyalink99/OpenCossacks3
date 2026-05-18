// =============================================================== //
// Bucket: log
// Functions: 16
// =============================================================== //
//
// Table of contents:
//   GetLogFileEnabled                                            @ 0060fd74  body=8, c=0/0
//   IsLogDisabled                                                @ 0060dd94  body=6, c=0/1
//   IsLogGlobalDisabled                                          @ 0060ddac  body=6, c=0/1
//   IsLogVisible                                                 @ 0060dde0  body=9, c=0/1
//   IsLogWndCreated                                              @ 0060dd78  body=11, c=0/1
//   Log                                                          @ 0060dbd8  body=52, c=0/2
//   LogClear                                                     @ 0060dd60  body=6, c=0/1
//   LogClose                                                     @ 0060dd50  body=6, c=0/1
//   LogCreateWnd                                                 @ 0060dd68  body=8, c=0/1
//   LogDisabled                                                  @ 0060dd84  body=15, c=0/1
//   LogEx                                                        @ 0060dc18  body=52, c=0/2
//   LogGlobalDisabled                                            @ 0060dd9c  body=15, c=0/1
//   LogOpen                                                      @ 0060dcd8  body=75, c=0/3
//   LogReleaseWnd                                                @ 0060dd70  body=6, c=0/1
//   LogVisible                                                   @ 0060ddb4  body=44, c=0/3
//   SetLogFileEnabled                                            @ 0060fd60  body=17, c=0/0
//
// =============================================================== //

// --- GetLogFileEnabled  @0060fd74  body=8  c=0/0 ---


/* DWS-native: function GetLogFileEnabled: Boolean */

bool __stdcall GetLogFileEnabled(void)

{
  return (bool)*PTR_DAT_008fca6c;
}


// --- IsLogDisabled  @0060dd94  body=6  c=0/1 ---
//   callees: FUN_008ce438


/* DWS-native: function IsLogDisabled: Boolean */

bool __stdcall IsLogDisabled(void)

{
  bool bVar1;
  
  bVar1 = (bool)FUN_008ce438();
  return bVar1;
}


// --- IsLogGlobalDisabled  @0060ddac  body=6  c=0/1 ---
//   callees: FUN_008ce440


/* DWS-native: function IsLogGlobalDisabled: Boolean */

bool __stdcall IsLogGlobalDisabled(void)

{
  bool bVar1;
  
  bVar1 = (bool)FUN_008ce440();
  return bVar1;
}


// --- IsLogVisible  @0060dde0  body=9  c=0/1 ---
//   callees: FUN_008ce248


/* DWS-native: function IsLogVisible: Boolean */

bool __stdcall IsLogVisible(void)

{
  int iVar1;
  
  iVar1 = FUN_008ce248();
  return (bool)*(undefined1 *)(iVar1 + 0x57);
}


// --- IsLogWndCreated  @0060dd78  body=11  c=0/1 ---
//   callees: FUN_008ce248


/* DWS-native: function IsLogWndCreated: Boolean */

bool __stdcall IsLogWndCreated(void)

{
  int iVar1;
  
  iVar1 = FUN_008ce248();
  return iVar1 != 0;
}


// --- Log  @0060dbd8  body=52  c=0/2 ---
//   callees: FUN_008ce9bc, _System_LStrClr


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
  _System_LStrClr(&local_8,uStack_14,puVar1);
  return;
}


// --- LogClear  @0060dd60  body=6  c=0/1 ---
//   callees: FUN_008ce470


/* DWS-native: procedure LogClear() */

void __stdcall LogClear(void)

{
  FUN_008ce470();
  return;
}


// --- LogClose  @0060dd50  body=6  c=0/1 ---
//   callees: FUN_008ce6cc


/* DWS-native: procedure LogClose() */

void __stdcall LogClose(void)

{
  FUN_008ce6cc();
  return;
}


// --- LogCreateWnd  @0060dd68  body=8  c=0/1 ---
//   callees: FUN_008ce738


/* DWS-native: procedure LogCreateWnd() */

void __stdcall LogCreateWnd(void)

{
  FUN_008ce738(0);
  return;
}


// --- LogDisabled  @0060dd84  body=15  c=0/1 ---
//   callees: FUN_008ce3f8


/* DWS-native: procedure LogDisabled(dis: Boolean) */

void __stdcall LogDisabled(bool dis)

{
  FUN_008ce3f8(dis);
  return;
}


// --- LogEx  @0060dc18  body=52  c=0/2 ---
//   callees: FUN_008ce9a4, _System_LStrClr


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
  _System_LStrClr(&local_8,uStack_14,puVar1);
  return;
}


// --- LogGlobalDisabled  @0060dd9c  body=15  c=0/1 ---
//   callees: FUN_008ce400


/* DWS-native: procedure LogGlobalDisabled(dis: Boolean) */

void __stdcall LogGlobalDisabled(bool dis)

{
  FUN_008ce400(dis);
  return;
}


// --- LogOpen  @0060dcd8  body=75  c=0/3 ---
//   callees: FUN_00405780, FUN_008ce5ec, _System_LStrClr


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
  _System_LStrClr(&local_8,pcVar1,pcVar2,&LAB_0060dd2a);
  return;
}


// --- LogReleaseWnd  @0060dd70  body=6  c=0/1 ---
//   callees: FUN_008ce778


/* DWS-native: procedure LogReleaseWnd() */

void __stdcall LogReleaseWnd(void)

{
  FUN_008ce778();
  return;
}


// --- LogVisible  @0060ddb4  body=44  c=0/3 ---
//   callees: FUN_0047916c, FUN_00479174, FUN_008ce248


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


// --- SetLogFileEnabled  @0060fd60  body=17  c=0/0 ---


/* DWS-native: procedure SetLogFileEnabled(val: Boolean) */

void __stdcall SetLogFileEnabled(bool val)

{
  *PTR_DAT_008fca6c = val;
  return;
}


