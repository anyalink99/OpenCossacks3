// =============================================================== //
// Bucket: steamwrap/set
// Functions: 9
// =============================================================== //
//
// Table of contents:
//   SteamwrapSetAchievement                                      @ 006f9ae8  body=83, callers=0
//   SteamwrapSetCallbacksAddr                                    @ 006f8d18  body=41, callers=0
//   SteamwrapSetCallbacksFunc                                    @ 006f8d44  body=45, callers=0
//   SteamwrapSetMiniDumpComment                                  @ 006f8c30  body=36, callers=0
//   SteamwrapSetOverlayNotificationPosition                      @ 006f9098  body=31, callers=0
//   SteamwrapSetProgressCallbacks                                @ 006f8e20  body=38, callers=0
//   SteamwrapSetStatFloat                                        @ 006f99a8  body=89, callers=0
//   SteamwrapSetStatInt32                                        @ 006f9940  body=89, callers=0
//   SteamwrapSetWarningMessageHook                               @ 006f9168  body=31, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006f9ae8
// name:      SteamwrapSetAchievement
// signature: DWS-native: function SteamwrapSetAchievement(name: string): boolean
// body_size: 83
// callers (0): (none)
// callees (3): FUN_00405400, FUN_004058b0, thunk_FUN_004058cc
// ====================================================================== //


/* DWS-native: function SteamwrapSetAchievement(name: string): boolean */

bool __stdcall SteamwrapSetAchievement(char *name)

{
  undefined1 *puVar1;
  undefined1 uVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x6f9af4;
  FUN_004058b0(name);
  puStack_10 = &LAB_006f9b3b;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  if (*(int *)PTR_DAT_008fc25c != 0) {
    puStack_c = &stack0xfffffffc;
    thunk_FUN_004058cc(&name);
    (**(code **)PTR_DAT_008fc25c)();
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006f9b42;
  puStack_10 = (undefined1 *)0x6f9b3a;
  uVar2 = FUN_00405400(&name,uStack_14,puVar1);
  return (bool)uVar2;
}


// ====================================================================== //
// addr:      006f8d18
// name:      SteamwrapSetCallbacksAddr
// signature: DWS-native: procedure SteamwrapSetCallbacksAddr(index, addr: integer)
// body_size: 41
// callers (0): (none)
// callees (2): FUN_006f415c, FUN_007046a8
// ====================================================================== //


/* DWS-native: procedure SteamwrapSetCallbacksAddr(index, addr: integer) */

void __stdcall SteamwrapSetCallbacksAddr(int index,int addr)

{
  char cVar1;
  
  cVar1 = FUN_006f415c();
  if ((cVar1 != '\0') && (DAT_0090512c != 0)) {
    FUN_007046a8(DAT_0090512c,index,addr);
  }
  return;
}


// ====================================================================== //
// addr:      006f8d44
// name:      SteamwrapSetCallbacksFunc
// signature: DWS-native: function SteamwrapSetCallbacksFunc(index: integer; const func: string): boolean
// body_size: 45
// callers (0): (none)
// callees (2): FUN_006f415c, FUN_007046b0
// ====================================================================== //


/* DWS-native: function SteamwrapSetCallbacksFunc(index: integer; const func: string): boolean */

bool __stdcall SteamwrapSetCallbacksFunc(int index,char *func)

{
  char cVar1;
  undefined1 uVar2;
  
  cVar1 = FUN_006f415c();
  if ((cVar1 == '\0') || (DAT_0090512c == 0)) {
    uVar2 = 0;
  }
  else {
    uVar2 = FUN_007046b0(DAT_0090512c,index,func);
  }
  return (bool)uVar2;
}


// ====================================================================== //
// addr:      006f8c30
// name:      SteamwrapSetMiniDumpComment
// signature: DWS-native: procedure SteamwrapSetMiniDumpComment(const msg: string)
// body_size: 36
// callers (0): (none)
// callees (1): FUN_004058c0
// ====================================================================== //


/* DWS-native: procedure SteamwrapSetMiniDumpComment(const msg: string) */

void __stdcall SteamwrapSetMiniDumpComment(char *msg)

{
  if (*(int *)PTR_DAT_008fcc80 != 0) {
    FUN_004058c0(msg);
    (**(code **)PTR_DAT_008fcc80)();
  }
  return;
}


// ====================================================================== //
// addr:      006f9098
// name:      SteamwrapSetOverlayNotificationPosition
// signature: DWS-native: procedure SteamwrapSetOverlayNotificationPosition(notificationposition: integer)
// body_size: 31
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure SteamwrapSetOverlayNotificationPosition(notificationposition: integer) */

void __stdcall SteamwrapSetOverlayNotificationPosition(int notificationposition)

{
  if (*(int *)PTR_DAT_008fca30 != 0) {
    (**(code **)PTR_DAT_008fca30)();
  }
  return;
}


// ====================================================================== //
// addr:      006f8e20
// name:      SteamwrapSetProgressCallbacks
// signature: DWS-native: procedure SteamwrapSetProgressCallbacks(const val: string)
// body_size: 38
// callers (0): (none)
// callees (2): FUN_006f415c, FUN_00703cd0
// ====================================================================== //


/* DWS-native: procedure SteamwrapSetProgressCallbacks(const val: string) */

void __stdcall SteamwrapSetProgressCallbacks(char *val)

{
  char cVar1;
  
  cVar1 = FUN_006f415c();
  if ((cVar1 != '\0') && (DAT_0090512c != 0)) {
    FUN_00703cd0(DAT_0090512c,val);
  }
  return;
}


// ====================================================================== //
// addr:      006f99a8
// name:      SteamwrapSetStatFloat
// signature: DWS-native: function SteamwrapSetStatFloat(name: string; data: float): boolean
// body_size: 89
// callers (0): (none)
// callees (3): FUN_00405400, FUN_004058b0, thunk_FUN_004058cc
// ====================================================================== //


/* DWS-native: function SteamwrapSetStatFloat(name: string; data: float): boolean */

bool __stdcall SteamwrapSetStatFloat(char *name,float data)

{
  undefined1 *puVar1;
  undefined1 uVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x6f99b4;
  FUN_004058b0(name);
  puStack_10 = &LAB_006f9a01;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  if (*(int *)PTR_DAT_008fbf70 != 0) {
    puStack_c = &stack0xfffffffc;
    thunk_FUN_004058cc(&name);
    (**(code **)PTR_DAT_008fbf70)();
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006f9a08;
  puStack_10 = (undefined1 *)0x6f9a00;
  uVar2 = FUN_00405400(&name,uStack_14,puVar1);
  return (bool)uVar2;
}


// ====================================================================== //
// addr:      006f9940
// name:      SteamwrapSetStatInt32
// signature: DWS-native: function SteamwrapSetStatInt32(name: string; data: integer): boolean
// body_size: 89
// callers (0): (none)
// callees (3): FUN_00405400, FUN_004058b0, thunk_FUN_004058cc
// ====================================================================== //


/* DWS-native: function SteamwrapSetStatInt32(name: string; data: integer): boolean */

bool __stdcall SteamwrapSetStatInt32(char *name,int data)

{
  undefined1 *puVar1;
  undefined1 uVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x6f994c;
  FUN_004058b0(name);
  puStack_10 = &LAB_006f9999;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  if (*(int *)PTR_DAT_008fcbb0 != 0) {
    puStack_c = &stack0xfffffffc;
    thunk_FUN_004058cc(&name);
    (**(code **)PTR_DAT_008fcbb0)();
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006f99a0;
  puStack_10 = (undefined1 *)0x6f9998;
  uVar2 = FUN_00405400(&name,uStack_14,puVar1);
  return (bool)uVar2;
}


// ====================================================================== //
// addr:      006f9168
// name:      SteamwrapSetWarningMessageHook
// signature: DWS-native: procedure SteamwrapSetWarningMessageHook(fn: pointer)
// body_size: 31
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure SteamwrapSetWarningMessageHook(fn: pointer) */

void __stdcall SteamwrapSetWarningMessageHook(undefined *fn)

{
  if (*(int *)PTR_DAT_008fc858 != 0) {
    (**(code **)PTR_DAT_008fc858)();
  }
  return;
}


