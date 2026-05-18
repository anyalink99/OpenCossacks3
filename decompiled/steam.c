// =============================================================== //
// Bucket: steam
// Functions: 23
// =============================================================== //
//
// Table of contents:
//   IsSteamAPPLoaded                                             @ 006f89c4  body=6, c=0/1
//   SteamAPPClearAchievements                                    @ 006f89ec  body=21, c=0/1
//   SteamAPPInit                                                 @ 006f89cc  body=6, c=0/1
//   SteamAPPLoad                                                 @ 006f896c  body=63, c=0/4
//   SteamAPPTriggerAchievements                                  @ 006f89d4  body=21, c=0/1
//   SteamAPPUnload                                               @ 006f89bc  body=6, c=0/1
//   SteamGetWorkshopAutoupdate                                   @ 006fb040  body=29, c=0/1
//   SteamGetWorkshopCreate                                       @ 006fb0b0  body=44, c=0/2
//   SteamGetWorkshopHandle                                       @ 006fb108  body=24, c=0/1
//   SteamGetWorkshopNumsloaded                                   @ 006fb080  body=24, c=0/1
//   SteamGetWorkshopNumsubscribed                                @ 006fb098  body=24, c=0/1
//   SteamGetWorkshopUpdBytesDone                                 @ 006fb138  body=77, c=0/2
//   SteamGetWorkshopUpdBytesTotal                                @ 006fb198  body=77, c=0/2
//   SteamGetWorkshopUpdStatus                                    @ 006fb120  body=24, c=0/1
//   SteamGetWorkshopUpload                                       @ 006fb0dc  body=44, c=0/2
//   SteamIsWorkshopDownloading                                   @ 006fae74  body=29, c=0/2
//   SteamIsWorkshopPrepared                                      @ 006fae54  body=29, c=0/2
//   SteamIsWorkshopUploading                                     @ 006fae94  body=29, c=0/2
//   SteamLoadWorkshopItems                                       @ 006faf48  body=47, c=0/4
//   SteamPrepareWorkshop                                         @ 006faeb4  body=146, c=0/6
//   SteamSetWorkshopAutoupdate                                   @ 006fb060  body=30, c=0/1
//   SteamSyncWorkshopItems                                       @ 006fb008  body=56, c=0/4
//   SteamWorkshopCallback                                        @ 006faf78  body=143, c=0/5
//
// =============================================================== //

// --- IsSteamAPPLoaded  @006f89c4  body=6  c=0/1 ---
//   callees: FUN_006ece58


/* DWS-native: function IsSteamAPPLoaded: boolean */

bool __stdcall IsSteamAPPLoaded(void)

{
  bool bVar1;
  
  bVar1 = (bool)FUN_006ece58();
  return bVar1;
}


// --- SteamAPPClearAchievements  @006f89ec  body=21  c=0/1 ---
//   callees: FUN_006ecff8


/* DWS-native: function SteamAPPClearAchievements(const list: string; const delimiter, quote: char):
   integer */

int __stdcall SteamAPPClearAchievements(char *list,int delimiter,int quote)

{
  int iVar1;
  
  iVar1 = FUN_006ecff8(list,(undefined1)delimiter,(undefined1)quote);
  return iVar1;
}


// --- SteamAPPInit  @006f89cc  body=6  c=0/1 ---
//   callees: FUN_006ece64


/* DWS-native: function SteamAPPInit: integer */

int __stdcall SteamAPPInit(void)

{
  int iVar1;
  
  iVar1 = FUN_006ece64();
  return iVar1;
}


// --- SteamAPPLoad  @006f896c  body=63  c=0/4 ---
//   callees: FUN_006ecca0, _PChar_NullToEmpty, _System_LStrAddRef, _System_LStrClr


/* DWS-native: function SteamAPPLoad(libname: string): boolean */

bool __stdcall SteamAPPLoad(char *libname)

{
  char *pcVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x6f8978;
  _System_LStrAddRef(libname);
  puStack_10 = &LAB_006f89ab;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  _PChar_NullToEmpty(libname);
  FUN_006ecca0();
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006f89b2;
  puStack_10 = (undefined1 *)0x6f89aa;
  pcVar1 = _System_LStrClr(&libname);
  return SUB41(pcVar1,0);
}


// --- SteamAPPTriggerAchievements  @006f89d4  body=21  c=0/1 ---
//   callees: FUN_006eceb8


/* DWS-native: function SteamAPPTriggerAchievements(const list: string; const delimiter, quote:
   char): integer */

int __stdcall SteamAPPTriggerAchievements(char *list,int delimiter,int quote)

{
  int iVar1;
  
  iVar1 = FUN_006eceb8(list,(undefined1)delimiter,(undefined1)quote);
  return iVar1;
}


// --- SteamAPPUnload  @006f89bc  body=6  c=0/1 ---
//   callees: FUN_006ece00


/* DWS-native: procedure SteamAPPUnload */

void __stdcall SteamAPPUnload(void)

{
  FUN_006ece00();
  return;
}


// --- SteamGetWorkshopAutoupdate  @006fb040  body=29  c=0/1 ---
//   callees: FUN_00703bfc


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


// --- SteamGetWorkshopCreate  @006fb0b0  body=44  c=0/2 ---
//   callees: FUN_00703bfc, FUN_0089316c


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


// --- SteamGetWorkshopHandle  @006fb108  body=24  c=0/1 ---
//   callees: FUN_00703bfc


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


// --- SteamGetWorkshopNumsloaded  @006fb080  body=24  c=0/1 ---
//   callees: FUN_00703bfc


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


// --- SteamGetWorkshopNumsubscribed  @006fb098  body=24  c=0/1 ---
//   callees: FUN_00703bfc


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


// --- SteamGetWorkshopUpdBytesDone  @006fb138  body=77  c=0/2 ---
//   callees: FUN_00703bfc, _System_RoundFloatToInt


/* DWS-native: function SteamGetWorkshopUpdBytesDone: integer */

int __stdcall SteamGetWorkshopUpdBytesDone(void)

{
  int iVar1;
  
  iVar1 = FUN_00703bfc();
  if (iVar1 != 0) {
    FUN_00703bfc();
    iVar1 = _System_RoundFloatToInt();
    return iVar1;
  }
  return 0;
}


// --- SteamGetWorkshopUpdBytesTotal  @006fb198  body=77  c=0/2 ---
//   callees: FUN_00703bfc, _System_RoundFloatToInt


/* DWS-native: function SteamGetWorkshopUpdBytesTotal: integer */

int __stdcall SteamGetWorkshopUpdBytesTotal(void)

{
  int iVar1;
  
  iVar1 = FUN_00703bfc();
  if (iVar1 != 0) {
    FUN_00703bfc();
    iVar1 = _System_RoundFloatToInt();
    return iVar1;
  }
  return 0;
}


// --- SteamGetWorkshopUpdStatus  @006fb120  body=24  c=0/1 ---
//   callees: FUN_00703bfc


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


// --- SteamGetWorkshopUpload  @006fb0dc  body=44  c=0/2 ---
//   callees: FUN_00703bfc, FUN_0089316c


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


// --- SteamIsWorkshopDownloading  @006fae74  body=29  c=0/2 ---
//   callees: FUN_00703bfc, FUN_007047b4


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


// --- SteamIsWorkshopPrepared  @006fae54  body=29  c=0/2 ---
//   callees: FUN_00703bfc, FUN_007047ac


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


// --- SteamIsWorkshopUploading  @006fae94  body=29  c=0/2 ---
//   callees: FUN_00703bfc, FUN_007047c4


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


// --- SteamLoadWorkshopItems  @006faf48  body=47  c=0/4 ---
//   callees: FUN_00703be8, FUN_00703bfc, FUN_007047ac, FUN_00704e80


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


// --- SteamPrepareWorkshop  @006faeb4  body=146  c=0/6 ---
//   callees: FUN_00703be8, FUN_00703bfc, FUN_00703c04, FUN_007047ac, FUN_007047dc, FUN_00704e80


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


// --- SteamSetWorkshopAutoupdate  @006fb060  body=30  c=0/1 ---
//   callees: FUN_00703bfc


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


// --- SteamSyncWorkshopItems  @006fb008  body=56  c=0/4 ---
//   callees: FUN_00703be8, FUN_00703bfc, FUN_007047ac, FUN_007053b8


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


// --- SteamWorkshopCallback  @006faf78  body=143  c=0/5 ---
//   callees: FUN_00703be8, FUN_00703bfc, GetDMScriptRoot, ValidateStateMachineHandle, _System_LStrAsg


/* DWS-native: procedure SteamWorkshopCallback(const smhnd: integer; const onrequestugcdetails,
   oncreateitem, onsubmititemupdate, ongetitemupdateprogress, onworkshopautoupdate: string) */

void __stdcall
SteamWorkshopCallback
          (int smhnd,char *onrequestugcdetails,char *oncreateitem,char *onsubmititemupdate,
          char *ongetitemupdateprogress,char *onworkshopautoupdate)

{
  char cVar1;
  int iVar2;
  DMScriptRoot *root;
  TStateMachine *pTVar3;
  
  cVar1 = FUN_00703be8();
  if (cVar1 != '\0') {
    iVar2 = FUN_00703bfc();
    if (iVar2 != 0) {
      root = GetDMScriptRoot();
      pTVar3 = ValidateStateMachineHandle((undefined *)root,smhnd);
      iVar2 = FUN_00703bfc();
      *(TStateMachine **)(iVar2 + 0x2cc) = pTVar3;
      iVar2 = FUN_00703bfc();
      _System_LStrAsg((char **)(iVar2 + 0x2d0),onrequestugcdetails);
      iVar2 = FUN_00703bfc();
      _System_LStrAsg((char **)(iVar2 + 0x2d4),oncreateitem);
      iVar2 = FUN_00703bfc();
      _System_LStrAsg((char **)(iVar2 + 0x2d8),onsubmititemupdate);
      iVar2 = FUN_00703bfc();
      _System_LStrAsg((char **)(iVar2 + 0x2dc),ongetitemupdateprogress);
      iVar2 = FUN_00703bfc();
      _System_LStrAsg((char **)(iVar2 + 0x2e0),onworkshopautoupdate);
    }
  }
  return;
}


