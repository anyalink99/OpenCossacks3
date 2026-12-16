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
//   callees: GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerProgressOnEditByHandle(plhnd: Integer): Boolean */

bool __stdcall GetPlayerProgressOnEditByHandle(int plhnd)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  TPlayer *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)root,plhnd);
  if (pTVar2 == (TPlayer *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = pTVar2->field_0x7e;
  }
  return (bool)uVar1;
}


// --- GetPlayerProgressOnLanByHandle  @00699ff4  body=31  c=0/2 ---
//   callees: GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerProgressOnLanByHandle(plhnd: Integer): Boolean */

bool __stdcall GetPlayerProgressOnLanByHandle(int plhnd)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  TPlayer *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)root,plhnd);
  if (pTVar2 == (TPlayer *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = pTVar2->field_0x7d;
  }
  return (bool)uVar1;
}


// --- GetPlayerProgressOnceByHandle  @0069a074  body=31  c=0/2 ---
//   callees: GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerProgressOnceByHandle(plhnd: Integer): Boolean */

bool __stdcall GetPlayerProgressOnceByHandle(int plhnd)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  TPlayer *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)root,plhnd);
  if (pTVar2 == (TPlayer *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = pTVar2->field_0x7f;
  }
  return (bool)uVar1;
}


// --- GetPlayerProgressSectionAutoClear  @0069a394  body=45  c=0/3 ---
//   callees: FUN_0078e460, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerProgressSectionAutoClear(plhnd: Integer): Boolean */

bool __stdcall GetPlayerProgressSectionAutoClear(int plhnd)

{
  char cVar1;
  DMScriptRoot *root;
  TPlayer *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)root,plhnd);
  if ((pTVar2 != (TPlayer *)0x0) && (cVar1 = FUN_0078e460(pTVar2), cVar1 != '\0')) {
    return true;
  }
  return false;
}


// --- GetPlayerProgressSectionAutoClearInterval  @0069a3e4  body=33  c=0/3 ---
//   callees: FUN_0078e468, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerProgressSectionAutoClearInterval(plhnd: Integer): Integer */

int __stdcall GetPlayerProgressSectionAutoClearInterval(int plhnd)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhnd);
  if (pTVar1 == (TPlayer *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_0078e468();
  }
  return iVar2;
}


// --- GetPlayerProgressSectionCount  @0069a428  body=36  c=0/3 ---
//   callees: FUN_0078def8, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerProgressSectionCount(plhnd: Integer): Integer */

int __stdcall GetPlayerProgressSectionCount(int plhnd)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhnd);
  if (pTVar1 == (TPlayer *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_0078def8(*(undefined4 *)&pTVar1->field_0x18);
  }
  return iVar2;
}


// --- GetPlayerProgressSectionCountGOByIndex  @0069a48c  body=66  c=0/4 ---
//   callees: FUN_0078dbd4, FUN_0078ddfc, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerProgressSectionCountGOByIndex(plhnd, psindex: Integer): Integer */

int __stdcall GetPlayerProgressSectionCountGOByIndex(int plhnd,int psindex)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhnd);
  if ((pTVar1 != (TPlayer *)0x0) &&
     (iVar2 = FUN_0078ddfc(*(undefined4 *)&pTVar1->field_0x18,psindex), iVar2 != 0)) {
    FUN_0078ddfc(*(undefined4 *)&pTVar1->field_0x18,psindex);
    iVar2 = FUN_0078dbd4();
    return iVar2;
  }
  return 0;
}


// --- GetPlayerProgressSectionGOHandleByIndex  @0069a5e4  body=69  c=0/4 ---
//   callees: FUN_0078d830, FUN_0078ddfc, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerProgressSectionGOHandleByIndex(plhnd, psindex, goindex: Integer):
   Integer */

int __stdcall GetPlayerProgressSectionGOHandleByIndex(int plhnd,int psindex,int goindex)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  undefined4 uVar3;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhnd);
  if ((pTVar1 != (TPlayer *)0x0) &&
     (iVar2 = FUN_0078ddfc(*(undefined4 *)&pTVar1->field_0x18,psindex), iVar2 != 0)) {
    uVar3 = FUN_0078ddfc(*(undefined4 *)&pTVar1->field_0x18,psindex);
    iVar2 = FUN_0078d830(uVar3,goindex);
    return iVar2;
  }
  return 0;
}


// --- GetPlayerProgressSectionIndexByInterval  @0069a4d0  body=40  c=0/3 ---
//   callees: FUN_0078de6c, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerProgressSectionIndexByInterval(plhnd, psinterval: Integer): Integer
    */

int __stdcall GetPlayerProgressSectionIndexByInterval(int plhnd,int psinterval)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhnd);
  if (pTVar1 == (TPlayer *)0x0) {
    iVar2 = -1;
  }
  else {
    iVar2 = FUN_0078de6c(*(undefined4 *)&pTVar1->field_0x18,psinterval);
  }
  return iVar2;
}


// --- GetPlayerProgressSectionIntervalByIndex  @0069a44c  body=64  c=0/3 ---
//   callees: FUN_0078ddfc, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerProgressSectionIntervalByIndex(plhnd, psindex: Integer): Integer */

int __stdcall GetPlayerProgressSectionIntervalByIndex(int plhnd,int psindex)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhnd);
  if ((pTVar1 != (TPlayer *)0x0) &&
     (iVar2 = FUN_0078ddfc(*(undefined4 *)&pTVar1->field_0x18,psindex), iVar2 != 0)) {
    iVar2 = FUN_0078ddfc(*(undefined4 *)&pTVar1->field_0x18,psindex);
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
//   callees: GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerProgressSectionMaxByHandle(plhnd: Integer): Integer */

int __stdcall GetPlayerProgressSectionMaxByHandle(int plhnd)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhnd);
  if (pTVar1 == (TPlayer *)0x0) {
    iVar2 = *(int *)PTR_DAT_008fc5ec;
  }
  else {
    iVar2 = *(int *)(*(int *)&pTVar1->field_0x18 + 0x20);
  }
  return iVar2;
}


// --- GetPlayerProgressSectionOnReachedFuncByIndex  @0069a594  body=78  c=0/5 ---
//   callees: FUN_0078d868, FUN_0078ddfc, GetDMScriptRoot, ValidatePlayerHandle, _System_LStrClr


/* DWS-native: function GetPlayerProgressSectionOnReachedFuncByIndex(plhnd, psindex: Integer):
   String */

char * __stdcall GetPlayerProgressSectionOnReachedFuncByIndex(int plhnd,int psindex)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  undefined4 uVar3;
  char *pcVar4;
  undefined4 in_stack_0000000c;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,psindex);
  if ((pTVar1 != (TPlayer *)0x0) &&
     (iVar2 = FUN_0078ddfc(*(undefined4 *)&pTVar1->field_0x18,in_stack_0000000c), iVar2 != 0)) {
    uVar3 = FUN_0078ddfc(*(undefined4 *)&pTVar1->field_0x18,in_stack_0000000c);
    pcVar4 = (char *)FUN_0078d868(uVar3,plhnd);
    return pcVar4;
  }
  pcVar4 = _System_LStrClr((char **)plhnd);
  return pcVar4;
}


// --- SetPlayerProgressOnEditByHandle  @0069a054  body=30  c=0/2 ---
//   callees: GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure SetPlayerProgressOnEditByHandle(plhnd: Integer; val: Boolean) */

void __stdcall SetPlayerProgressOnEditByHandle(int plhnd,bool val)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhnd);
  if (pTVar1 != (TPlayer *)0x0) {
    pTVar1->field_0x7e = val;
  }
  return;
}


// --- SetPlayerProgressOnLanByHandle  @0069a014  body=30  c=0/2 ---
//   callees: GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure SetPlayerProgressOnLanByHandle(plhnd: Integer; val: Boolean) */

void __stdcall SetPlayerProgressOnLanByHandle(int plhnd,bool val)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhnd);
  if (pTVar1 != (TPlayer *)0x0) {
    pTVar1->field_0x7d = val;
  }
  return;
}


// --- SetPlayerProgressOnceByHandle  @0069a094  body=30  c=0/2 ---
//   callees: GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure SetPlayerProgressOnceByHandle(plhnd: Integer; val: Boolean) */

void __stdcall SetPlayerProgressOnceByHandle(int plhnd,bool val)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhnd);
  if (pTVar1 != (TPlayer *)0x0) {
    pTVar1->field_0x7f = val;
  }
  return;
}


// --- SetPlayerProgressSectionAutoClear  @0069a3c4  body=32  c=0/3 ---
//   callees: FUN_0078e450, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure SetPlayerProgressSectionAutoClear(plhnd: Integer; val: Boolean) */

void __stdcall SetPlayerProgressSectionAutoClear(int plhnd,bool val)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhnd);
  if (pTVar1 != (TPlayer *)0x0) {
    FUN_0078e450(pTVar1,val);
  }
  return;
}


// --- SetPlayerProgressSectionAutoClearInterval  @0069a408  body=32  c=0/3 ---
//   callees: FUN_0078e458, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure SetPlayerProgressSectionAutoClearInterval(plhnd, val: Integer) */

void __stdcall SetPlayerProgressSectionAutoClearInterval(int plhnd,int val)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhnd);
  if (pTVar1 != (TPlayer *)0x0) {
    FUN_0078e458(pTVar1,val);
  }
  return;
}


// --- SetPlayerProgressSectionMax  @0069a2fc  body=75  c=0/4 ---
//   callees: FUN_0078f8e4, GetDMScriptRoot, GetPlayersCollection, _PlayersCollection_Count


/* DWS-native: procedure SetPlayerProgressSectionMax(val: Integer) */

void __stdcall SetPlayerProgressSectionMax(int val)

{
  TGameSubManager *pTVar1;
  int iVar2;
  undefined *puVar3;
  int iVar4;
  int iVar5;
  
  pTVar1 = (TGameSubManager *)GetDMScriptRoot();
  GetPlayersCollection(pTVar1);
  iVar2 = _PlayersCollection_Count();
  if (-1 < iVar2 + -1) {
    iVar5 = 0;
    do {
      pTVar1 = (TGameSubManager *)GetDMScriptRoot();
      puVar3 = GetPlayersCollection(pTVar1);
      iVar4 = FUN_0078f8e4(puVar3,iVar5);
      *(int *)(*(int *)(iVar4 + 0x18) + 0x20) = val;
      iVar5 = iVar5 + 1;
      iVar2 = iVar2 + -1;
    } while (iVar2 != 0);
  }
  *(int *)PTR_DAT_008fc5ec = val;
  return;
}


// --- SetPlayerProgressSectionMaxByHandle  @0069a370  body=33  c=0/2 ---
//   callees: GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure SetPlayerProgressSectionMaxByHandle(plhnd: Integer; val: Integer) */

void __stdcall SetPlayerProgressSectionMaxByHandle(int plhnd,int val)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhnd);
  if (pTVar1 != (TPlayer *)0x0) {
    *(int *)(*(int *)&pTVar1->field_0x18 + 0x20) = val;
  }
  return;
}


// --- SetPlayerProgressSectionOnReachedFuncByIndex  @0069a520  body=103  c=0/6 ---
//   callees: FUN_0078d890, FUN_0078ddfc, GetDMScriptRoot, ValidatePlayerHandle, _System_LStrAddRef, _System_LStrClr


/* DWS-native: procedure SetPlayerProgressSectionOnReachedFuncByIndex(plhnd, psindex: Integer;
   psfunc: String) */

void __stdcall SetPlayerProgressSectionOnReachedFuncByIndex(int plhnd,int psindex,char *psfunc)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  
  puStack_10 = (undefined1 *)0x69a530;
  _System_LStrAddRef(psfunc);
  puStack_14 = &LAB_0069a587;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  puStack_10 = &stack0xfffffffc;
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhnd);
  if (pTVar1 != (TPlayer *)0x0) {
    iVar2 = FUN_0078ddfc(*(undefined4 *)&pTVar1->field_0x18,psindex);
    if (iVar2 != 0) {
      uVar3 = FUN_0078ddfc(*(undefined4 *)&pTVar1->field_0x18,psindex);
      FUN_0078d890(uVar3,psfunc);
    }
  }
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_0069a58e;
  puStack_14 = (undefined1 *)0x69a586;
  _System_LStrClr(&psfunc);
  return;
}


