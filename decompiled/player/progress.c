// =============================================================== //
// Bucket: player/progress
// Functions: 21
// =============================================================== //
//
// Table of contents:
//   GetPlayerProgressOnEditByHandle                              @ 0069a034  body=31, c=0/2
//   GetPlayerProgressOnLanByHandle                               @ 00699ff4  body=31, c=0/2
//   GetPlayerProgressOnceByHandle                                @ 0069a074  body=31, c=0/2
//   GetPlayerProgressSectionAutoClear                            @ 0069a394  body=45, c=0/3
//   GetPlayerProgressSectionAutoClearInterval                    @ 0069a3e4  body=33, c=0/3
//   GetPlayerProgressSectionCount                                @ 0069a428  body=36, c=0/3
//   GetPlayerProgressSectionCountGOByIndex                       @ 0069a48c  body=66, c=0/4
//   GetPlayerProgressSectionGOHandleByIndex                      @ 0069a5e4  body=69, c=0/4
//   GetPlayerProgressSectionIndexByInterval                      @ 0069a4d0  body=40, c=0/3
//   GetPlayerProgressSectionIntervalByIndex                      @ 0069a44c  body=64, c=0/3
//   GetPlayerProgressSectionMax                                  @ 0069a2f4  body=8, c=0/0
//   GetPlayerProgressSectionMaxByHandle                          @ 0069a348  body=39, c=0/2
//   GetPlayerProgressSectionOnReachedFuncByIndex                 @ 0069a594  body=78, c=0/5
//   SetPlayerProgressOnEditByHandle                              @ 0069a054  body=30, c=0/2
//   SetPlayerProgressOnLanByHandle                               @ 0069a014  body=30, c=0/2
//   SetPlayerProgressOnceByHandle                                @ 0069a094  body=30, c=0/2
//   SetPlayerProgressSectionAutoClear                            @ 0069a3c4  body=32, c=0/3
//   SetPlayerProgressSectionAutoClearInterval                    @ 0069a408  body=32, c=0/3
//   SetPlayerProgressSectionMax                                  @ 0069a2fc  body=75, c=0/4
//   SetPlayerProgressSectionMaxByHandle                          @ 0069a370  body=33, c=0/2
//   SetPlayerProgressSectionOnReachedFuncByIndex                 @ 0069a520  body=103, c=0/6
//
// =============================================================== //

// --- GetPlayerProgressOnEditByHandle  @0069a034  body=31  c=0/2 ---
//   callees: FUN_00706180, GetDMScriptRoot


/* DWS-native: function GetPlayerProgressOnEditByHandle(plhnd: Integer): Boolean */

bool __stdcall GetPlayerProgressOnEditByHandle(int plhnd)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhnd);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x7e);
  }
  return (bool)uVar1;
}


// --- GetPlayerProgressOnLanByHandle  @00699ff4  body=31  c=0/2 ---
//   callees: FUN_00706180, GetDMScriptRoot


/* DWS-native: function GetPlayerProgressOnLanByHandle(plhnd: Integer): Boolean */

bool __stdcall GetPlayerProgressOnLanByHandle(int plhnd)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhnd);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x7d);
  }
  return (bool)uVar1;
}


// --- GetPlayerProgressOnceByHandle  @0069a074  body=31  c=0/2 ---
//   callees: FUN_00706180, GetDMScriptRoot


/* DWS-native: function GetPlayerProgressOnceByHandle(plhnd: Integer): Boolean */

bool __stdcall GetPlayerProgressOnceByHandle(int plhnd)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhnd);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x7f);
  }
  return (bool)uVar1;
}


// --- GetPlayerProgressSectionAutoClear  @0069a394  body=45  c=0/3 ---
//   callees: FUN_00706180, FUN_0078e460, GetDMScriptRoot


/* DWS-native: function GetPlayerProgressSectionAutoClear(plhnd: Integer): Boolean */

bool __stdcall GetPlayerProgressSectionAutoClear(int plhnd)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhnd);
  if ((iVar3 != 0) && (cVar1 = FUN_0078e460(iVar3), cVar1 != '\0')) {
    return true;
  }
  return false;
}


// --- GetPlayerProgressSectionAutoClearInterval  @0069a3e4  body=33  c=0/3 ---
//   callees: FUN_00706180, FUN_0078e468, GetDMScriptRoot


/* DWS-native: function GetPlayerProgressSectionAutoClearInterval(plhnd: Integer): Integer */

int __stdcall GetPlayerProgressSectionAutoClearInterval(int plhnd)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhnd);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_0078e468();
  }
  return iVar2;
}


// --- GetPlayerProgressSectionCount  @0069a428  body=36  c=0/3 ---
//   callees: FUN_00706180, FUN_0078def8, GetDMScriptRoot


/* DWS-native: function GetPlayerProgressSectionCount(plhnd: Integer): Integer */

int __stdcall GetPlayerProgressSectionCount(int plhnd)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhnd);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_0078def8(*(undefined4 *)(iVar2 + 0x18));
  }
  return iVar2;
}


// --- GetPlayerProgressSectionCountGOByIndex  @0069a48c  body=66  c=0/4 ---
//   callees: FUN_00706180, FUN_0078dbd4, FUN_0078ddfc, GetDMScriptRoot


/* DWS-native: function GetPlayerProgressSectionCountGOByIndex(plhnd, psindex: Integer): Integer */

int __stdcall GetPlayerProgressSectionCountGOByIndex(int plhnd,int psindex)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhnd);
  if ((iVar2 != 0) && (iVar3 = FUN_0078ddfc(*(undefined4 *)(iVar2 + 0x18),psindex), iVar3 != 0)) {
    FUN_0078ddfc(*(undefined4 *)(iVar2 + 0x18),psindex);
    iVar2 = FUN_0078dbd4();
    return iVar2;
  }
  return 0;
}


// --- GetPlayerProgressSectionGOHandleByIndex  @0069a5e4  body=69  c=0/4 ---
//   callees: FUN_00706180, FUN_0078d830, FUN_0078ddfc, GetDMScriptRoot


/* DWS-native: function GetPlayerProgressSectionGOHandleByIndex(plhnd, psindex, goindex: Integer):
   Integer */

int __stdcall GetPlayerProgressSectionGOHandleByIndex(int plhnd,int psindex,int goindex)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhnd);
  if ((iVar2 != 0) && (iVar3 = FUN_0078ddfc(*(undefined4 *)(iVar2 + 0x18),psindex), iVar3 != 0)) {
    uVar1 = FUN_0078ddfc(*(undefined4 *)(iVar2 + 0x18),psindex);
    iVar2 = FUN_0078d830(uVar1,goindex);
    return iVar2;
  }
  return 0;
}


// --- GetPlayerProgressSectionIndexByInterval  @0069a4d0  body=40  c=0/3 ---
//   callees: FUN_00706180, FUN_0078de6c, GetDMScriptRoot


/* DWS-native: function GetPlayerProgressSectionIndexByInterval(plhnd, psinterval: Integer): Integer
    */

int __stdcall GetPlayerProgressSectionIndexByInterval(int plhnd,int psinterval)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhnd);
  if (iVar2 == 0) {
    iVar2 = -1;
  }
  else {
    iVar2 = FUN_0078de6c(*(undefined4 *)(iVar2 + 0x18),psinterval);
  }
  return iVar2;
}


// --- GetPlayerProgressSectionIntervalByIndex  @0069a44c  body=64  c=0/3 ---
//   callees: FUN_00706180, FUN_0078ddfc, GetDMScriptRoot


/* DWS-native: function GetPlayerProgressSectionIntervalByIndex(plhnd, psindex: Integer): Integer */

int __stdcall GetPlayerProgressSectionIntervalByIndex(int plhnd,int psindex)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhnd);
  if ((iVar2 != 0) && (iVar3 = FUN_0078ddfc(*(undefined4 *)(iVar2 + 0x18),psindex), iVar3 != 0)) {
    iVar2 = FUN_0078ddfc(*(undefined4 *)(iVar2 + 0x18),psindex);
    return *(int *)(iVar2 + 4);
  }
  return 0;
}


// --- GetPlayerProgressSectionMax  @0069a2f4  body=8  c=0/0 ---


/* DWS-native: function GetPlayerProgressSectionMax: Integer */

int __stdcall GetPlayerProgressSectionMax(void)

{
  return *(int *)PTR_DAT_008fc5ec;
}


// --- GetPlayerProgressSectionMaxByHandle  @0069a348  body=39  c=0/2 ---
//   callees: FUN_00706180, GetDMScriptRoot


/* DWS-native: function GetPlayerProgressSectionMaxByHandle(plhnd: Integer): Integer */

int __stdcall GetPlayerProgressSectionMaxByHandle(int plhnd)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhnd);
  if (iVar2 == 0) {
    iVar2 = *(int *)PTR_DAT_008fc5ec;
  }
  else {
    iVar2 = *(int *)(*(int *)(iVar2 + 0x18) + 0x20);
  }
  return iVar2;
}


// --- GetPlayerProgressSectionOnReachedFuncByIndex  @0069a594  body=78  c=0/5 ---
//   callees: FUN_00706180, FUN_0078d868, FUN_0078ddfc, GetDMScriptRoot, _System_LStrClr


/* DWS-native: function GetPlayerProgressSectionOnReachedFuncByIndex(plhnd, psindex: Integer):
   String */

char * __stdcall GetPlayerProgressSectionOnReachedFuncByIndex(int plhnd,int psindex)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  char *pcVar4;
  undefined4 in_stack_0000000c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,psindex);
  if ((iVar2 != 0) &&
     (iVar3 = FUN_0078ddfc(*(undefined4 *)(iVar2 + 0x18),in_stack_0000000c), iVar3 != 0)) {
    uVar1 = FUN_0078ddfc(*(undefined4 *)(iVar2 + 0x18),in_stack_0000000c);
    pcVar4 = (char *)FUN_0078d868(uVar1,plhnd);
    return pcVar4;
  }
  pcVar4 = (char *)_System_LStrClr(plhnd);
  return pcVar4;
}


// --- SetPlayerProgressOnEditByHandle  @0069a054  body=30  c=0/2 ---
//   callees: FUN_00706180, GetDMScriptRoot


/* DWS-native: procedure SetPlayerProgressOnEditByHandle(plhnd: Integer; val: Boolean) */

void __stdcall SetPlayerProgressOnEditByHandle(int plhnd,bool val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhnd);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x7e) = val;
  }
  return;
}


// --- SetPlayerProgressOnLanByHandle  @0069a014  body=30  c=0/2 ---
//   callees: FUN_00706180, GetDMScriptRoot


/* DWS-native: procedure SetPlayerProgressOnLanByHandle(plhnd: Integer; val: Boolean) */

void __stdcall SetPlayerProgressOnLanByHandle(int plhnd,bool val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhnd);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x7d) = val;
  }
  return;
}


// --- SetPlayerProgressOnceByHandle  @0069a094  body=30  c=0/2 ---
//   callees: FUN_00706180, GetDMScriptRoot


/* DWS-native: procedure SetPlayerProgressOnceByHandle(plhnd: Integer; val: Boolean) */

void __stdcall SetPlayerProgressOnceByHandle(int plhnd,bool val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhnd);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x7f) = val;
  }
  return;
}


// --- SetPlayerProgressSectionAutoClear  @0069a3c4  body=32  c=0/3 ---
//   callees: FUN_00706180, FUN_0078e450, GetDMScriptRoot


/* DWS-native: procedure SetPlayerProgressSectionAutoClear(plhnd: Integer; val: Boolean) */

void __stdcall SetPlayerProgressSectionAutoClear(int plhnd,bool val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhnd);
  if (iVar2 != 0) {
    FUN_0078e450(iVar2,val);
  }
  return;
}


// --- SetPlayerProgressSectionAutoClearInterval  @0069a408  body=32  c=0/3 ---
//   callees: FUN_00706180, FUN_0078e458, GetDMScriptRoot


/* DWS-native: procedure SetPlayerProgressSectionAutoClearInterval(plhnd, val: Integer) */

void __stdcall SetPlayerProgressSectionAutoClearInterval(int plhnd,int val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhnd);
  if (iVar2 != 0) {
    FUN_0078e458(iVar2,val);
  }
  return;
}


// --- SetPlayerProgressSectionMax  @0069a2fc  body=75  c=0/4 ---
//   callees: FUN_0078f8e4, FUN_0078fff4, GetDMScriptRoot, GetPlayersCollection


/* DWS-native: procedure SetPlayerProgressSectionMax(val: Integer) */

void __stdcall SetPlayerProgressSectionMax(int val)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  GetDMScriptRoot();
  GetPlayersCollection();
  iVar1 = FUN_0078fff4();
  if (-1 < iVar1 + -1) {
    iVar4 = 0;
    do {
      GetDMScriptRoot();
      uVar2 = GetPlayersCollection();
      iVar3 = FUN_0078f8e4(uVar2,iVar4);
      *(int *)(*(int *)(iVar3 + 0x18) + 0x20) = val;
      iVar4 = iVar4 + 1;
      iVar1 = iVar1 + -1;
    } while (iVar1 != 0);
  }
  *(int *)PTR_DAT_008fc5ec = val;
  return;
}


// --- SetPlayerProgressSectionMaxByHandle  @0069a370  body=33  c=0/2 ---
//   callees: FUN_00706180, GetDMScriptRoot


/* DWS-native: procedure SetPlayerProgressSectionMaxByHandle(plhnd: Integer; val: Integer) */

void __stdcall SetPlayerProgressSectionMaxByHandle(int plhnd,int val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhnd);
  if (iVar2 != 0) {
    *(int *)(*(int *)(iVar2 + 0x18) + 0x20) = val;
  }
  return;
}


// --- SetPlayerProgressSectionOnReachedFuncByIndex  @0069a520  body=103  c=0/6 ---
//   callees: FUN_004058b0, FUN_00706180, FUN_0078d890, FUN_0078ddfc, GetDMScriptRoot, _System_LStrClr


/* DWS-native: procedure SetPlayerProgressSectionOnReachedFuncByIndex(plhnd, psindex: Integer;
   psfunc: String) */

void __stdcall SetPlayerProgressSectionOnReachedFuncByIndex(int plhnd,int psindex,char *psfunc)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  
  puStack_10 = (undefined1 *)0x69a530;
  FUN_004058b0(psfunc);
  puStack_14 = &LAB_0069a587;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  puStack_10 = &stack0xfffffffc;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhnd);
  if (iVar3 != 0) {
    iVar4 = FUN_0078ddfc(*(undefined4 *)(iVar3 + 0x18),psindex);
    if (iVar4 != 0) {
      uVar2 = FUN_0078ddfc(*(undefined4 *)(iVar3 + 0x18),psindex);
      FUN_0078d890(uVar2,psfunc);
    }
  }
  puVar1 = puStack_10;
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_0069a58e;
  puStack_14 = (undefined1 *)0x69a586;
  _System_LStrClr(&psfunc,uStack_18,puVar1);
  return;
}


