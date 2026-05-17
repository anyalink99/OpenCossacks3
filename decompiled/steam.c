// =============================================================== //
// Bucket: steam
// Functions: 23
// =============================================================== //
//
// Table of contents:
//   IsSteamAPPLoaded                                             @ 006f89c4  body=6, callers=0
//   SteamAPPClearAchievements                                    @ 006f89ec  body=21, callers=0
//   SteamAPPInit                                                 @ 006f89cc  body=6, callers=0
//   SteamAPPLoad                                                 @ 006f896c  body=63, callers=0
//   SteamAPPTriggerAchievements                                  @ 006f89d4  body=21, callers=0
//   SteamAPPUnload                                               @ 006f89bc  body=6, callers=0
//   SteamGetWorkshopAutoupdate                                   @ 006fb040  body=29, callers=0
//   SteamGetWorkshopCreate                                       @ 006fb0b0  body=44, callers=0
//   SteamGetWorkshopHandle                                       @ 006fb108  body=24, callers=0
//   SteamGetWorkshopNumsloaded                                   @ 006fb080  body=24, callers=0
//   SteamGetWorkshopNumsubscribed                                @ 006fb098  body=24, callers=0
//   SteamGetWorkshopUpdBytesDone                                 @ 006fb138  body=77, callers=0
//   SteamGetWorkshopUpdBytesTotal                                @ 006fb198  body=77, callers=0
//   SteamGetWorkshopUpdStatus                                    @ 006fb120  body=24, callers=0
//   SteamGetWorkshopUpload                                       @ 006fb0dc  body=44, callers=0
//   SteamIsWorkshopDownloading                                   @ 006fae74  body=29, callers=0
//   SteamIsWorkshopPrepared                                      @ 006fae54  body=29, callers=0
//   SteamIsWorkshopUploading                                     @ 006fae94  body=29, callers=0
//   SteamLoadWorkshopItems                                       @ 006faf48  body=47, callers=0
//   SteamPrepareWorkshop                                         @ 006faeb4  body=146, callers=0
//   SteamSetWorkshopAutoupdate                                   @ 006fb060  body=30, callers=0
//   SteamSyncWorkshopItems                                       @ 006fb008  body=56, callers=0
//   SteamWorkshopCallback                                        @ 006faf78  body=143, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006f89c4
// name:      IsSteamAPPLoaded
// signature: DWS-native: function IsSteamAPPLoaded: boolean
// body_size: 6
// callers (0): (none)
// callees (1): FUN_006ece58
// ====================================================================== //


/* DWS-native: function IsSteamAPPLoaded: boolean */

bool __stdcall IsSteamAPPLoaded(void)

{
  bool bVar1;
  
  bVar1 = (bool)FUN_006ece58();
  return bVar1;
}


// ====================================================================== //
// addr:      006f89ec
// name:      SteamAPPClearAchievements
// signature: DWS-native: function SteamAPPClearAchievements(const list: string; const delimiter, quote: char): integer
// body_size: 21
// callers (0): (none)
// callees (1): FUN_006ecff8
// ====================================================================== //


/* DWS-native: function SteamAPPClearAchievements(const list: string; const delimiter, quote: char):
   integer */

int __stdcall SteamAPPClearAchievements(char *list,int delimiter,int quote)

{
  int iVar1;
  
  iVar1 = FUN_006ecff8(list,(undefined1)delimiter,(undefined1)quote);
  return iVar1;
}


// ====================================================================== //
// addr:      006f89cc
// name:      SteamAPPInit
// signature: DWS-native: function SteamAPPInit: integer
// body_size: 6
// callers (0): (none)
// callees (1): FUN_006ece64
// ====================================================================== //


/* DWS-native: function SteamAPPInit: integer */

int __stdcall SteamAPPInit(void)

{
  int iVar1;
  
  iVar1 = FUN_006ece64();
  return iVar1;
}


// ====================================================================== //
// addr:      006f896c
// name:      SteamAPPLoad
// signature: DWS-native: function SteamAPPLoad(libname: string): boolean
// body_size: 63
// callers (0): (none)
// callees (4): FUN_00405400, FUN_004058b0, FUN_004058c0, FUN_006ecca0
// ====================================================================== //


/* DWS-native: function SteamAPPLoad(libname: string): boolean */

bool __stdcall SteamAPPLoad(char *libname)

{
  undefined1 *puVar1;
  undefined1 uVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x6f8978;
  FUN_004058b0(libname);
  puStack_10 = &LAB_006f89ab;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  FUN_004058c0(libname);
  FUN_006ecca0();
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006f89b2;
  puStack_10 = (undefined1 *)0x6f89aa;
  uVar2 = FUN_00405400(&libname,uStack_14,puVar1);
  return (bool)uVar2;
}


// ====================================================================== //
// addr:      006f89d4
// name:      SteamAPPTriggerAchievements
// signature: DWS-native: function SteamAPPTriggerAchievements(const list: string; const delimiter, quote: char): integer
// body_size: 21
// callers (0): (none)
// callees (1): FUN_006eceb8
// ====================================================================== //


/* DWS-native: function SteamAPPTriggerAchievements(const list: string; const delimiter, quote:
   char): integer */

int __stdcall SteamAPPTriggerAchievements(char *list,int delimiter,int quote)

{
  int iVar1;
  
  iVar1 = FUN_006eceb8(list,(undefined1)delimiter,(undefined1)quote);
  return iVar1;
}


// ====================================================================== //
// addr:      006f89bc
// name:      SteamAPPUnload
// signature: DWS-native: procedure SteamAPPUnload
// body_size: 6
// callers (0): (none)
// callees (1): FUN_006ece00
// ====================================================================== //


/* DWS-native: procedure SteamAPPUnload */

void __stdcall SteamAPPUnload(void)

{
  FUN_006ece00();
  return;
}


// ====================================================================== //
// addr:      006fb040
// name:      SteamGetWorkshopAutoupdate
// signature: DWS-native: function SteamGetWorkshopAutoupdate: boolean
// body_size: 29
// callers (0): (none)
// callees (1): FUN_00703bfc
// ====================================================================== //


/* DWS-native: function SteamGetWorkshopAutoupdate: boolean */

bool __stdcall SteamGetWorkshopAutoupdate(void)

{
  int iVar1;
  
  iVar1 = FUN_00703bfc();
  if (iVar1 != 0) {
    iVar1 = FUN_00703bfc();
    if (*(char *)(iVar1 + 0x2c0) != '\0') {
      return true;
    }
  }
  return false;
}


// ====================================================================== //
// addr:      006fb0b0
// name:      SteamGetWorkshopCreate
// signature: DWS-native: function SteamGetWorkshopCreate: integer
// body_size: 44
// callers (0): (none)
// callees (2): FUN_00703bfc, FUN_0089316c
// ====================================================================== //


/* DWS-native: function SteamGetWorkshopCreate: integer */

int __stdcall SteamGetWorkshopCreate(void)

{
  int iVar1;
  
  iVar1 = FUN_00703bfc();
  if (iVar1 != 0) {
    iVar1 = FUN_00703bfc();
    if (*(int *)(iVar1 + 0x288) != 0) {
      iVar1 = FUN_00703bfc();
      iVar1 = FUN_0089316c(*(undefined4 *)(iVar1 + 0x288));
      return iVar1;
    }
  }
  return -1;
}


// ====================================================================== //
// addr:      006fb108
// name:      SteamGetWorkshopHandle
// signature: DWS-native: function SteamGetWorkshopHandle: integer
// body_size: 24
// callers (0): (none)
// callees (1): FUN_00703bfc
// ====================================================================== //


/* DWS-native: function SteamGetWorkshopHandle: integer */

int __stdcall SteamGetWorkshopHandle(void)

{
  int iVar1;
  
  iVar1 = FUN_00703bfc();
  if (iVar1 != 0) {
    iVar1 = FUN_00703bfc();
    return *(int *)(iVar1 + 0x290);
  }
  return 0;
}


// ====================================================================== //
// addr:      006fb080
// name:      SteamGetWorkshopNumsloaded
// signature: DWS-native: function SteamGetWorkshopNumsloaded: integer
// body_size: 24
// callers (0): (none)
// callees (1): FUN_00703bfc
// ====================================================================== //


/* DWS-native: function SteamGetWorkshopNumsloaded: integer */

int __stdcall SteamGetWorkshopNumsloaded(void)

{
  int iVar1;
  
  iVar1 = FUN_00703bfc();
  if (iVar1 != 0) {
    iVar1 = FUN_00703bfc();
    return *(int *)(iVar1 + 0x2c4);
  }
  return 0;
}


// ====================================================================== //
// addr:      006fb098
// name:      SteamGetWorkshopNumsubscribed
// signature: DWS-native: function SteamGetWorkshopNumsubscribed: integer
// body_size: 24
// callers (0): (none)
// callees (1): FUN_00703bfc
// ====================================================================== //


/* DWS-native: function SteamGetWorkshopNumsubscribed: integer */

int __stdcall SteamGetWorkshopNumsubscribed(void)

{
  int iVar1;
  
  iVar1 = FUN_00703bfc();
  if (iVar1 != 0) {
    iVar1 = FUN_00703bfc();
    return *(int *)(iVar1 + 0x2c8);
  }
  return 0;
}


// ====================================================================== //
// addr:      006fb138
// name:      SteamGetWorkshopUpdBytesDone
// signature: DWS-native: function SteamGetWorkshopUpdBytesDone: integer
// body_size: 77
// callers (0): (none)
// callees (2): FUN_004a6a5c, FUN_00703bfc
// ====================================================================== //


/* DWS-native: function SteamGetWorkshopUpdBytesDone: integer */

int __stdcall SteamGetWorkshopUpdBytesDone(void)

{
  int iVar1;
  
  iVar1 = FUN_00703bfc();
  if (iVar1 != 0) {
    FUN_00703bfc();
    iVar1 = FUN_004a6a5c();
    return iVar1;
  }
  return 0;
}


// ====================================================================== //
// addr:      006fb198
// name:      SteamGetWorkshopUpdBytesTotal
// signature: DWS-native: function SteamGetWorkshopUpdBytesTotal: integer
// body_size: 77
// callers (0): (none)
// callees (2): FUN_004a6a5c, FUN_00703bfc
// ====================================================================== //


/* DWS-native: function SteamGetWorkshopUpdBytesTotal: integer */

int __stdcall SteamGetWorkshopUpdBytesTotal(void)

{
  int iVar1;
  
  iVar1 = FUN_00703bfc();
  if (iVar1 != 0) {
    FUN_00703bfc();
    iVar1 = FUN_004a6a5c();
    return iVar1;
  }
  return 0;
}


// ====================================================================== //
// addr:      006fb120
// name:      SteamGetWorkshopUpdStatus
// signature: DWS-native: function SteamGetWorkshopUpdStatus: integer
// body_size: 24
// callers (0): (none)
// callees (1): FUN_00703bfc
// ====================================================================== //


/* DWS-native: function SteamGetWorkshopUpdStatus: integer */

int __stdcall SteamGetWorkshopUpdStatus(void)

{
  int iVar1;
  
  iVar1 = FUN_00703bfc();
  if (iVar1 != 0) {
    iVar1 = FUN_00703bfc();
    return *(int *)(iVar1 + 0x2a8);
  }
  return 0;
}


// ====================================================================== //
// addr:      006fb0dc
// name:      SteamGetWorkshopUpload
// signature: DWS-native: function SteamGetWorkshopUpload: integer
// body_size: 44
// callers (0): (none)
// callees (2): FUN_00703bfc, FUN_0089316c
// ====================================================================== //


/* DWS-native: function SteamGetWorkshopUpload: integer */

int __stdcall SteamGetWorkshopUpload(void)

{
  int iVar1;
  
  iVar1 = FUN_00703bfc();
  if (iVar1 != 0) {
    iVar1 = FUN_00703bfc();
    if (*(int *)(iVar1 + 0x28c) != 0) {
      iVar1 = FUN_00703bfc();
      iVar1 = FUN_0089316c(*(undefined4 *)(iVar1 + 0x28c));
      return iVar1;
    }
  }
  return -1;
}


// ====================================================================== //
// addr:      006fae74
// name:      SteamIsWorkshopDownloading
// signature: DWS-native: function SteamIsWorkshopDownloading: boolean
// body_size: 29
// callers (0): (none)
// callees (2): FUN_00703bfc, FUN_007047b4
// ====================================================================== //


/* DWS-native: function SteamIsWorkshopDownloading: boolean */

bool __stdcall SteamIsWorkshopDownloading(void)

{
  char cVar1;
  int iVar2;
  
  iVar2 = FUN_00703bfc();
  if (iVar2 != 0) {
    FUN_00703bfc();
    cVar1 = FUN_007047b4();
    if (cVar1 != '\0') {
      return true;
    }
  }
  return false;
}


// ====================================================================== //
// addr:      006fae54
// name:      SteamIsWorkshopPrepared
// signature: DWS-native: function SteamIsWorkshopPrepared: boolean
// body_size: 29
// callers (0): (none)
// callees (2): FUN_00703bfc, FUN_007047ac
// ====================================================================== //


/* DWS-native: function SteamIsWorkshopPrepared: boolean */

bool __stdcall SteamIsWorkshopPrepared(void)

{
  char cVar1;
  int iVar2;
  
  iVar2 = FUN_00703bfc();
  if (iVar2 != 0) {
    FUN_00703bfc();
    cVar1 = FUN_007047ac();
    if (cVar1 != '\0') {
      return true;
    }
  }
  return false;
}


// ====================================================================== //
// addr:      006fae94
// name:      SteamIsWorkshopUploading
// signature: DWS-native: function SteamIsWorkshopUploading: boolean
// body_size: 29
// callers (0): (none)
// callees (2): FUN_00703bfc, FUN_007047c4
// ====================================================================== //


/* DWS-native: function SteamIsWorkshopUploading: boolean */

bool __stdcall SteamIsWorkshopUploading(void)

{
  char cVar1;
  int iVar2;
  
  iVar2 = FUN_00703bfc();
  if (iVar2 != 0) {
    FUN_00703bfc();
    cVar1 = FUN_007047c4();
    if (cVar1 != '\0') {
      return true;
    }
  }
  return false;
}


// ====================================================================== //
// addr:      006faf48
// name:      SteamLoadWorkshopItems
// signature: DWS-native: function SteamLoadWorkshopItems: integer
// body_size: 47
// callers (0): (none)
// callees (4): FUN_00703be8, FUN_00703bfc, FUN_007047ac, FUN_00704e80
// ====================================================================== //


/* DWS-native: function SteamLoadWorkshopItems: integer */

int __stdcall SteamLoadWorkshopItems(void)

{
  char cVar1;
  int iVar2;
  int unaff_EBX;
  
  cVar1 = FUN_00703be8();
  if (cVar1 != '\0') {
    iVar2 = FUN_00703bfc();
    if (iVar2 != 0) {
      FUN_00703bfc();
      cVar1 = FUN_007047ac();
      if (cVar1 != '\0') {
        FUN_00703bfc();
        FUN_00704e80();
      }
    }
  }
  return unaff_EBX;
}


// ====================================================================== //
// addr:      006faeb4
// name:      SteamPrepareWorkshop
// signature: DWS-native: function SteamPrepareWorkshop(const loading, autoupdate: boolean): boolean
// body_size: 146
// callers (0): (none)
// callees (6): FUN_00703be8, FUN_00703bfc, FUN_00703c04, FUN_007047ac, FUN_007047dc, FUN_00704e80
// ====================================================================== //


/* DWS-native: function SteamPrepareWorkshop(const loading, autoupdate: boolean): boolean */

bool __stdcall SteamPrepareWorkshop(bool loading,bool autoupdate)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 extraout_ECX;
  undefined4 uVar4;
  undefined4 uVar5;
  
  cVar1 = FUN_00703be8();
  if (cVar1 != '\0') {
    iVar2 = FUN_00703bfc();
    if (iVar2 == 0) {
      FUN_00703c04(0);
    }
    iVar2 = FUN_00703bfc();
    if (iVar2 != 0) {
      FUN_00703bfc();
      cVar1 = FUN_007047ac();
      if (cVar1 == '\0') {
        iVar2 = FUN_00703bfc();
        uVar5 = *(undefined4 *)(iVar2 + 0x2a4);
        uVar4 = *(undefined4 *)(iVar2 + 0x2a0);
        uVar3 = FUN_00703bfc();
        FUN_007047dc(uVar3,loading,extraout_ECX,uVar4,uVar5);
      }
      else if (loading) {
        FUN_00703bfc();
        FUN_00704e80();
      }
      iVar2 = FUN_00703bfc();
      *(bool *)(iVar2 + 0x2c0) = autoupdate;
    }
  }
  iVar2 = FUN_00703bfc();
  if (iVar2 != 0) {
    FUN_00703bfc();
    cVar1 = FUN_007047ac();
    if (cVar1 != '\0') {
      return true;
    }
  }
  return false;
}


// ====================================================================== //
// addr:      006fb060
// name:      SteamSetWorkshopAutoupdate
// signature: DWS-native: procedure SteamSetWorkshopAutoupdate(const val: boolean)
// body_size: 30
// callers (0): (none)
// callees (1): FUN_00703bfc
// ====================================================================== //


/* DWS-native: procedure SteamSetWorkshopAutoupdate(const val: boolean) */

void __stdcall SteamSetWorkshopAutoupdate(bool val)

{
  int iVar1;
  
  iVar1 = FUN_00703bfc();
  if (iVar1 != 0) {
    iVar1 = FUN_00703bfc();
    *(bool *)(iVar1 + 0x2c0) = val;
  }
  return;
}


// ====================================================================== //
// addr:      006fb008
// name:      SteamSyncWorkshopItems
// signature: DWS-native: function SteamSyncWorkshopItems(const parser: integer): integer
// body_size: 56
// callers (0): (none)
// callees (4): FUN_00703be8, FUN_00703bfc, FUN_007047ac, FUN_007053b8
// ====================================================================== //


/* DWS-native: function SteamSyncWorkshopItems(const parser: integer): integer */

int __stdcall SteamSyncWorkshopItems(int parser)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  
  cVar1 = FUN_00703be8();
  if ((cVar1 != '\0') && (iVar2 = FUN_00703bfc(), iVar2 != 0)) {
    FUN_00703bfc();
    cVar1 = FUN_007047ac();
    if (cVar1 != '\0') {
      uVar3 = FUN_00703bfc();
      iVar2 = FUN_007053b8(uVar3,parser);
      return iVar2;
    }
  }
  return 0;
}


// ====================================================================== //
// addr:      006faf78
// name:      SteamWorkshopCallback
// signature: DWS-native: procedure SteamWorkshopCallback(const smhnd: integer; const onrequestugcdetails, oncreateitem, onsubmititemupdate, ongetitemupdateprogress, onworkshopautoupdate: string)
// body_size: 143
// callers (0): (none)
// callees (5): FUN_00405454, FUN_00703be8, FUN_00703bfc, FUN_00706000, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SteamWorkshopCallback(const smhnd: integer; const onrequestugcdetails,
   oncreateitem, onsubmititemupdate, ongetitemupdateprogress, onworkshopautoupdate: string) */

void __stdcall
SteamWorkshopCallback
          (int smhnd,char *onrequestugcdetails,char *oncreateitem,char *onsubmititemupdate,
          char *ongetitemupdateprogress,char *onworkshopautoupdate)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  
  cVar1 = FUN_00703be8();
  if (cVar1 != '\0') {
    iVar2 = FUN_00703bfc();
    if (iVar2 != 0) {
      uVar3 = GetDMScriptRoot();
      uVar3 = FUN_00706000(uVar3,smhnd);
      iVar2 = FUN_00703bfc();
      *(undefined4 *)(iVar2 + 0x2cc) = uVar3;
      iVar2 = FUN_00703bfc();
      FUN_00405454(iVar2 + 0x2d0,onrequestugcdetails);
      iVar2 = FUN_00703bfc();
      FUN_00405454(iVar2 + 0x2d4,oncreateitem);
      iVar2 = FUN_00703bfc();
      FUN_00405454(iVar2 + 0x2d8,onsubmititemupdate);
      iVar2 = FUN_00703bfc();
      FUN_00405454(iVar2 + 0x2dc,ongetitemupdateprogress);
      iVar2 = FUN_00703bfc();
      FUN_00405454(iVar2 + 0x2e0,onworkshopautoupdate);
    }
  }
  return;
}


