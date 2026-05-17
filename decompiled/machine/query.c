// =============================================================== //
// Bucket: machine/query
// Functions: 47
// =============================================================== //
//
// Table of contents:
//   QueryMachineQueryAssign                                      @ 006e63b8  body=54, callers=0
//   QueryMachineQueryDoCloseExecute                              @ 006e646c  body=29, callers=0
//   QueryMachineQueryDoCreateExecute                             @ 006e642c  body=29, callers=0
//   QueryMachineQueryDoParserExecute                             @ 006e644c  body=29, callers=0
//   QueryMachineQueryDoProgressExecute                           @ 006e648c  body=29, callers=0
//   QueryMachineQueryExecuteState                                @ 006e63f0  body=58, callers=0
//   QueryMachineQueryGetBackgroundImage                          @ 006e67dc  body=52, callers=0
//   QueryMachineQueryGetCaption                                  @ 006e674c  body=52, callers=0
//   QueryMachineQueryGetCaptionValue                             @ 006e6780  body=51, callers=0
//   QueryMachineQueryGetClear                                    @ 006e6614  body=31, callers=0
//   QueryMachineQueryGetCustomParserHandle                       @ 006e6ae8  body=31, callers=0
//   QueryMachineQueryGetEnable                                   @ 006e69e8  body=31, callers=0
//   QueryMachineQueryGetHistory                                  @ 006e6654  body=31, callers=0
//   QueryMachineQueryGetID                                       @ 006e64cc  body=52, callers=0
//   QueryMachineQueryGetIcon                                     @ 006e6694  body=52, callers=0
//   QueryMachineQueryGetKey                                      @ 006e6584  body=52, callers=0
//   QueryMachineQueryGetKeyValue                                 @ 006e65b8  body=51, callers=0
//   QueryMachineQueryGetOnClose                                  @ 006e6930  body=52, callers=0
//   QueryMachineQueryGetOnCreate                                 @ 006e6878  body=52, callers=0
//   QueryMachineQueryGetOnParser                                 @ 006e68d4  body=52, callers=0
//   QueryMachineQueryGetOnProgress                               @ 006e698c  body=52, callers=0
//   QueryMachineQueryGetPriority                                 @ 006e6838  body=31, callers=0
//   QueryMachineQueryGetQueries                                  @ 006e6398  body=31, callers=0
//   QueryMachineQueryGetResults                                  @ 006e64ac  body=31, callers=0
//   QueryMachineQueryGetStyle                                    @ 006e66f0  body=52, callers=0
//   QueryMachineQueryGetTable                                    @ 006e6528  body=52, callers=0
//   QueryMachineQueryGetUnique                                   @ 006e6a68  body=31, callers=0
//   QueryMachineQueryGetUniqueEnable                             @ 006e6aa8  body=31, callers=0
//   QueryMachineQueryGetVisible                                  @ 006e6a28  body=31, callers=0
//   QueryMachineQuerySetBackgroundImage                          @ 006e6810  body=39, callers=0
//   QueryMachineQuerySetCaption                                  @ 006e67b4  body=39, callers=0
//   QueryMachineQuerySetClear                                    @ 006e6634  body=30, callers=0
//   QueryMachineQuerySetEnable                                   @ 006e6a08  body=30, callers=0
//   QueryMachineQuerySetHistory                                  @ 006e6674  body=30, callers=0
//   QueryMachineQuerySetID                                       @ 006e6500  body=39, callers=0
//   QueryMachineQuerySetIcon                                     @ 006e66c8  body=39, callers=0
//   QueryMachineQuerySetKey                                      @ 006e65ec  body=39, callers=0
//   QueryMachineQuerySetOnClose                                  @ 006e6964  body=39, callers=0
//   QueryMachineQuerySetOnCreate                                 @ 006e68ac  body=39, callers=0
//   QueryMachineQuerySetOnParser                                 @ 006e6908  body=39, callers=0
//   QueryMachineQuerySetOnProgress                               @ 006e69c0  body=39, callers=0
//   QueryMachineQuerySetPriority                                 @ 006e6858  body=30, callers=0
//   QueryMachineQuerySetStyle                                    @ 006e6724  body=39, callers=0
//   QueryMachineQuerySetTable                                    @ 006e655c  body=39, callers=0
//   QueryMachineQuerySetUnique                                   @ 006e6a88  body=30, callers=0
//   QueryMachineQuerySetUniqueEnable                             @ 006e6ac8  body=30, callers=0
//   QueryMachineQuerySetVisible                                  @ 006e6a48  body=30, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006e63b8
// name:      QueryMachineQueryAssign
// signature: DWS-native: procedure QueryMachineQueryAssign(const queryhandle, sourcequeryhandle : Integer)
// body_size: 54
// callers (0): (none)
// callees (3): FUN_005e1ce0, FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineQueryAssign(const queryhandle, sourcequeryhandle : Integer) */

void __stdcall QueryMachineQueryAssign(int queryhandle,int sourcequeryhandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,queryhandle);
  uVar1 = GetDMScriptRoot();
  iVar3 = FUN_00705fb8(uVar1,sourcequeryhandle);
  if ((iVar2 != 0) && (iVar3 != 0)) {
    FUN_005e1ce0(iVar2,iVar3);
  }
  return;
}


// ====================================================================== //
// addr:      006e646c
// name:      QueryMachineQueryDoCloseExecute
// signature: DWS-native: procedure QueryMachineQueryDoCloseExecute(const queryhandle : Integer)
// body_size: 29
// callers (0): (none)
// callees (3): FUN_005e2514, FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineQueryDoCloseExecute(const queryhandle : Integer) */

void __stdcall QueryMachineQueryDoCloseExecute(int queryhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,queryhandle);
  if (iVar2 != 0) {
    FUN_005e2514();
  }
  return;
}


// ====================================================================== //
// addr:      006e642c
// name:      QueryMachineQueryDoCreateExecute
// signature: DWS-native: procedure QueryMachineQueryDoCreateExecute(const queryhandle : Integer)
// body_size: 29
// callers (0): (none)
// callees (3): FUN_005e2494, FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineQueryDoCreateExecute(const queryhandle : Integer) */

void __stdcall QueryMachineQueryDoCreateExecute(int queryhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,queryhandle);
  if (iVar2 != 0) {
    FUN_005e2494();
  }
  return;
}


// ====================================================================== //
// addr:      006e644c
// name:      QueryMachineQueryDoParserExecute
// signature: DWS-native: procedure QueryMachineQueryDoParserExecute(const queryhandle : Integer)
// body_size: 29
// callers (0): (none)
// callees (3): FUN_005e24d4, FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineQueryDoParserExecute(const queryhandle : Integer) */

void __stdcall QueryMachineQueryDoParserExecute(int queryhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,queryhandle);
  if (iVar2 != 0) {
    FUN_005e24d4();
  }
  return;
}


// ====================================================================== //
// addr:      006e648c
// name:      QueryMachineQueryDoProgressExecute
// signature: DWS-native: procedure QueryMachineQueryDoProgressExecute(const queryhandle : Integer)
// body_size: 29
// callers (0): (none)
// callees (3): FUN_005e252c, FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineQueryDoProgressExecute(const queryhandle : Integer) */

void __stdcall QueryMachineQueryDoProgressExecute(int queryhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,queryhandle);
  if (iVar2 != 0) {
    FUN_005e252c();
  }
  return;
}


// ====================================================================== //
// addr:      006e63f0
// name:      QueryMachineQueryExecuteState
// signature: DWS-native: procedure QueryMachineQueryExecuteState(const queryhandle : Integer; const state : String; const execevent : String)
// body_size: 58
// callers (0): (none)
// callees (4): FUN_005e2470, FUN_00705fb8, FUN_00895358, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineQueryExecuteState(const queryhandle : Integer; const state :
   String; const execevent : String) */

void __stdcall QueryMachineQueryExecuteState(int queryhandle,char *state,char *execevent)

{
  undefined4 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar1 = FUN_00895358(PTR_PTR_008fcb94,7,execevent,0);
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00705fb8(uVar2,queryhandle);
  if (iVar3 != 0) {
    FUN_005e2470(iVar3,state,uVar1);
  }
  return;
}


// ====================================================================== //
// addr:      006e67dc
// name:      QueryMachineQueryGetBackgroundImage
// signature: DWS-native: function QueryMachineQueryGetBackgroundImage(const queryhandle : Integer) : String
// body_size: 52
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineQueryGetBackgroundImage(const queryhandle : Integer) : String */

char * __stdcall QueryMachineQueryGetBackgroundImage(int queryhandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(queryhandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(queryhandle,*(undefined4 *)(iVar2 + 0x28));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006e674c
// name:      QueryMachineQueryGetCaption
// signature: DWS-native: function QueryMachineQueryGetCaption(const queryhandle : Integer) : String
// body_size: 52
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineQueryGetCaption(const queryhandle : Integer) : String */

char * __stdcall QueryMachineQueryGetCaption(int queryhandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(queryhandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(queryhandle,*(undefined4 *)(iVar2 + 0x24));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006e6780
// name:      QueryMachineQueryGetCaptionValue
// signature: DWS-native: function QueryMachineQueryGetCaptionValue(const queryhandle : Integer) : String
// body_size: 51
// callers (0): (none)
// callees (4): FUN_00405400, FUN_005e2430, FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineQueryGetCaptionValue(const queryhandle : Integer) : String */

char * __stdcall QueryMachineQueryGetCaptionValue(int queryhandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(queryhandle);
  }
  else {
    pcVar3 = (char *)FUN_005e2430(iVar2,queryhandle);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006e6614
// name:      QueryMachineQueryGetClear
// signature: DWS-native: function QueryMachineQueryGetClear(const queryhandle : Integer) : Boolean)
// body_size: 31
// callers (0): (none)
// callees (2): FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineQueryGetClear(const queryhandle : Integer) : Boolean) */

int __stdcall QueryMachineQueryGetClear(int queryhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,queryhandle);
  if (iVar2 == 0) {
    iVar2 = 1;
  }
  else {
    iVar2 = CONCAT31((int3)((uint)iVar2 >> 8),*(undefined1 *)(iVar2 + 0x18));
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006e6ae8
// name:      QueryMachineQueryGetCustomParserHandle
// signature: DWS-native: function QueryMachineQueryGetCustomParserHandle(const queryhandle : Integer) : Integer
// body_size: 31
// callers (0): (none)
// callees (2): FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineQueryGetCustomParserHandle(const queryhandle : Integer) :
   Integer */

int __stdcall QueryMachineQueryGetCustomParserHandle(int queryhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,queryhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0x44);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006e69e8
// name:      QueryMachineQueryGetEnable
// signature: DWS-native: function QueryMachineQueryGetEnable(const queryhandle : Integer) : Boolean
// body_size: 31
// callers (0): (none)
// callees (2): FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineQueryGetEnable(const queryhandle : Integer) : Boolean */

bool __stdcall QueryMachineQueryGetEnable(int queryhandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00705fb8(uVar2,queryhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x40);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006e6654
// name:      QueryMachineQueryGetHistory
// signature: DWS-native: function QueryMachineQueryGetHistory(const queryhandle : Integer) : Boolean)
// body_size: 31
// callers (0): (none)
// callees (2): FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineQueryGetHistory(const queryhandle : Integer) : Boolean) */

int __stdcall QueryMachineQueryGetHistory(int queryhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,queryhandle);
  if (iVar2 == 0) {
    iVar2 = 1;
  }
  else {
    iVar2 = CONCAT31((int3)((uint)iVar2 >> 8),*(undefined1 *)(iVar2 + 0x19));
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006e64cc
// name:      QueryMachineQueryGetID
// signature: DWS-native: function QueryMachineQueryGetID(const queryhandle : Integer) : String
// body_size: 52
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineQueryGetID(const queryhandle : Integer) : String */

char * __stdcall QueryMachineQueryGetID(int queryhandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(queryhandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(queryhandle,*(undefined4 *)(iVar2 + 0xc));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006e6694
// name:      QueryMachineQueryGetIcon
// signature: DWS-native: function QueryMachineQueryGetIcon(const queryhandle : Integer) : String
// body_size: 52
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineQueryGetIcon(const queryhandle : Integer) : String */

char * __stdcall QueryMachineQueryGetIcon(int queryhandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(queryhandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(queryhandle,*(undefined4 *)(iVar2 + 0x1c));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006e6584
// name:      QueryMachineQueryGetKey
// signature: DWS-native: function QueryMachineQueryGetKey(const queryhandle : Integer) : String
// body_size: 52
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineQueryGetKey(const queryhandle : Integer) : String */

char * __stdcall QueryMachineQueryGetKey(int queryhandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(queryhandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(queryhandle,*(undefined4 *)(iVar2 + 0x14));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006e65b8
// name:      QueryMachineQueryGetKeyValue
// signature: DWS-native: function QueryMachineQueryGetKeyValue(const queryhandle : Integer) : String
// body_size: 51
// callers (0): (none)
// callees (4): FUN_00405400, FUN_005e23f0, FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineQueryGetKeyValue(const queryhandle : Integer) : String */

char * __stdcall QueryMachineQueryGetKeyValue(int queryhandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(queryhandle);
  }
  else {
    pcVar3 = (char *)FUN_005e23f0(iVar2,queryhandle);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006e6930
// name:      QueryMachineQueryGetOnClose
// signature: DWS-native: function QueryMachineQueryGetOnClose(const queryhandle : Integer) : String
// body_size: 52
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineQueryGetOnClose(const queryhandle : Integer) : String */

char * __stdcall QueryMachineQueryGetOnClose(int queryhandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(queryhandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(queryhandle,*(undefined4 *)(iVar2 + 0x38));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006e6878
// name:      QueryMachineQueryGetOnCreate
// signature: DWS-native: function QueryMachineQueryGetOnCreate(const queryhandle : Integer) : String
// body_size: 52
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineQueryGetOnCreate(const queryhandle : Integer) : String */

char * __stdcall QueryMachineQueryGetOnCreate(int queryhandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(queryhandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(queryhandle,*(undefined4 *)(iVar2 + 0x30));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006e68d4
// name:      QueryMachineQueryGetOnParser
// signature: DWS-native: function QueryMachineQueryGetOnParser(const queryhandle : Integer) : String
// body_size: 52
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineQueryGetOnParser(const queryhandle : Integer) : String */

char * __stdcall QueryMachineQueryGetOnParser(int queryhandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(queryhandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(queryhandle,*(undefined4 *)(iVar2 + 0x34));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006e698c
// name:      QueryMachineQueryGetOnProgress
// signature: DWS-native: function QueryMachineQueryGetOnProgress(const queryhandle : Integer) : String
// body_size: 52
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineQueryGetOnProgress(const queryhandle : Integer) : String */

char * __stdcall QueryMachineQueryGetOnProgress(int queryhandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(queryhandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(queryhandle,*(undefined4 *)(iVar2 + 0x3c));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006e6838
// name:      QueryMachineQueryGetPriority
// signature: DWS-native: function QueryMachineQueryGetPriority(const queryhandle : Integer) : Integer
// body_size: 31
// callers (0): (none)
// callees (2): FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineQueryGetPriority(const queryhandle : Integer) : Integer */

int __stdcall QueryMachineQueryGetPriority(int queryhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,queryhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0x2c);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006e6398
// name:      QueryMachineQueryGetQueries
// signature: DWS-native: function QueryMachineQueryGetQueries(const queryhandle : Integer) : Integer
// body_size: 31
// callers (0): (none)
// callees (2): FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineQueryGetQueries(const queryhandle : Integer) : Integer */

int __stdcall QueryMachineQueryGetQueries(int queryhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,queryhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 4);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006e64ac
// name:      QueryMachineQueryGetResults
// signature: DWS-native: function QueryMachineQueryGetResults(const queryhandle : Integer) : Integer
// body_size: 31
// callers (0): (none)
// callees (2): FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineQueryGetResults(const queryhandle : Integer) : Integer */

int __stdcall QueryMachineQueryGetResults(int queryhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,queryhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 8);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006e66f0
// name:      QueryMachineQueryGetStyle
// signature: DWS-native: function QueryMachineQueryGetStyle(const queryhandle : Integer) : String
// body_size: 52
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineQueryGetStyle(const queryhandle : Integer) : String */

char * __stdcall QueryMachineQueryGetStyle(int queryhandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(queryhandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(queryhandle,*(undefined4 *)(iVar2 + 0x20));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006e6528
// name:      QueryMachineQueryGetTable
// signature: DWS-native: function QueryMachineQueryGetTable(const queryhandle : Integer) : String
// body_size: 52
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineQueryGetTable(const queryhandle : Integer) : String */

char * __stdcall QueryMachineQueryGetTable(int queryhandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(queryhandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(queryhandle,*(undefined4 *)(iVar2 + 0x10));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006e6a68
// name:      QueryMachineQueryGetUnique
// signature: DWS-native: function QueryMachineQueryGetUnique(const queryhandle : Integer) : Boolean
// body_size: 31
// callers (0): (none)
// callees (2): FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineQueryGetUnique(const queryhandle : Integer) : Boolean */

bool __stdcall QueryMachineQueryGetUnique(int queryhandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00705fb8(uVar2,queryhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x42);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006e6aa8
// name:      QueryMachineQueryGetUniqueEnable
// signature: DWS-native: function QueryMachineQueryGetUniqueEnable(const queryhandle : Integer) : Boolean
// body_size: 31
// callers (0): (none)
// callees (2): FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineQueryGetUniqueEnable(const queryhandle : Integer) : Boolean */

bool __stdcall QueryMachineQueryGetUniqueEnable(int queryhandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00705fb8(uVar2,queryhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x43);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006e6a28
// name:      QueryMachineQueryGetVisible
// signature: DWS-native: function QueryMachineQueryGetVisible(const queryhandle : Integer) : Boolean
// body_size: 31
// callers (0): (none)
// callees (2): FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineQueryGetVisible(const queryhandle : Integer) : Boolean */

bool __stdcall QueryMachineQueryGetVisible(int queryhandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00705fb8(uVar2,queryhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x41);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006e6810
// name:      QueryMachineQuerySetBackgroundImage
// signature: DWS-native: procedure QueryMachineQuerySetBackgroundImage(const queryhandle : Integer; const backgroundimage : String)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineQuerySetBackgroundImage(const queryhandle : Integer; const
   backgroundimage : String) */

void __stdcall QueryMachineQuerySetBackgroundImage(int queryhandle,char *backgroundimage)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,queryhandle);
  if (iVar2 != 0) {
    FUN_00405454(iVar2 + 0x28,backgroundimage);
  }
  return;
}


// ====================================================================== //
// addr:      006e67b4
// name:      QueryMachineQuerySetCaption
// signature: DWS-native: procedure QueryMachineQuerySetCaption(const queryhandle : Integer; const caption : String)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineQuerySetCaption(const queryhandle : Integer; const caption :
   String) */

void __stdcall QueryMachineQuerySetCaption(int queryhandle,char *caption)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,queryhandle);
  if (iVar2 != 0) {
    FUN_00405454(iVar2 + 0x24,caption);
  }
  return;
}


// ====================================================================== //
// addr:      006e6634
// name:      QueryMachineQuerySetClear
// signature: DWS-native: procedure QueryMachineQuerySetClear(const queryhandle : Integer; const clear : Boolean)
// body_size: 30
// callers (0): (none)
// callees (2): FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineQuerySetClear(const queryhandle : Integer; const clear :
   Boolean) */

void __stdcall QueryMachineQuerySetClear(int queryhandle,bool clear)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,queryhandle);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x18) = clear;
  }
  return;
}


// ====================================================================== //
// addr:      006e6a08
// name:      QueryMachineQuerySetEnable
// signature: DWS-native: procedure QueryMachineQuerySetEnable(const queryhandle : Integer; const enable : Boolean)
// body_size: 30
// callers (0): (none)
// callees (2): FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineQuerySetEnable(const queryhandle : Integer; const enable :
   Boolean) */

void __stdcall QueryMachineQuerySetEnable(int queryhandle,bool enable)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,queryhandle);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x40) = enable;
  }
  return;
}


// ====================================================================== //
// addr:      006e6674
// name:      QueryMachineQuerySetHistory
// signature: DWS-native: procedure QueryMachineQuerySetHistory(const queryhandle : Integer; const history : Boolean)
// body_size: 30
// callers (0): (none)
// callees (2): FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineQuerySetHistory(const queryhandle : Integer; const history :
   Boolean) */

void __stdcall QueryMachineQuerySetHistory(int queryhandle,bool history)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,queryhandle);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x19) = history;
  }
  return;
}


// ====================================================================== //
// addr:      006e6500
// name:      QueryMachineQuerySetID
// signature: DWS-native: procedure QueryMachineQuerySetID(const queryhandle : Integer; const cid : String)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineQuerySetID(const queryhandle : Integer; const cid : String) */

void __stdcall QueryMachineQuerySetID(int queryhandle,char *cid)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,queryhandle);
  if (iVar2 != 0) {
    FUN_00405454(iVar2 + 0xc,cid);
  }
  return;
}


// ====================================================================== //
// addr:      006e66c8
// name:      QueryMachineQuerySetIcon
// signature: DWS-native: procedure QueryMachineQuerySetIcon(const queryhandle : Integer; const icon : String)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineQuerySetIcon(const queryhandle : Integer; const icon : String)
    */

void __stdcall QueryMachineQuerySetIcon(int queryhandle,char *icon)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,queryhandle);
  if (iVar2 != 0) {
    FUN_00405454(iVar2 + 0x1c,icon);
  }
  return;
}


// ====================================================================== //
// addr:      006e65ec
// name:      QueryMachineQuerySetKey
// signature: DWS-native: procedure QueryMachineQuerySetKey(const queryhandle : Integer; const key : String)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineQuerySetKey(const queryhandle : Integer; const key : String) */

void __stdcall QueryMachineQuerySetKey(int queryhandle,char *key)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,queryhandle);
  if (iVar2 != 0) {
    FUN_00405454(iVar2 + 0x14,key);
  }
  return;
}


// ====================================================================== //
// addr:      006e6964
// name:      QueryMachineQuerySetOnClose
// signature: DWS-native: procedure QueryMachineQuerySetOnClose(const queryhandle : Integer; const onclose : String)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineQuerySetOnClose(const queryhandle : Integer; const onclose :
   String) */

void __stdcall QueryMachineQuerySetOnClose(int queryhandle,char *onclose)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,queryhandle);
  if (iVar2 != 0) {
    FUN_00405454(iVar2 + 0x38,onclose);
  }
  return;
}


// ====================================================================== //
// addr:      006e68ac
// name:      QueryMachineQuerySetOnCreate
// signature: DWS-native: procedure QueryMachineQuerySetOnCreate(const queryhandle : Integer; const oncreate : String)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineQuerySetOnCreate(const queryhandle : Integer; const oncreate :
   String) */

void __stdcall QueryMachineQuerySetOnCreate(int queryhandle,char *oncreate)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,queryhandle);
  if (iVar2 != 0) {
    FUN_00405454(iVar2 + 0x30,oncreate);
  }
  return;
}


// ====================================================================== //
// addr:      006e6908
// name:      QueryMachineQuerySetOnParser
// signature: DWS-native: procedure QueryMachineQuerySetOnParser(const queryhandle : Integer; const onparser : String)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineQuerySetOnParser(const queryhandle : Integer; const onparser :
   String) */

void __stdcall QueryMachineQuerySetOnParser(int queryhandle,char *onparser)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,queryhandle);
  if (iVar2 != 0) {
    FUN_00405454(iVar2 + 0x34,onparser);
  }
  return;
}


// ====================================================================== //
// addr:      006e69c0
// name:      QueryMachineQuerySetOnProgress
// signature: DWS-native: procedure QueryMachineQuerySetOnProgress(const queryhandle : Integer; const onprogress : String)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineQuerySetOnProgress(const queryhandle : Integer; const
   onprogress : String) */

void __stdcall QueryMachineQuerySetOnProgress(int queryhandle,char *onprogress)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,queryhandle);
  if (iVar2 != 0) {
    FUN_00405454(iVar2 + 0x3c,onprogress);
  }
  return;
}


// ====================================================================== //
// addr:      006e6858
// name:      QueryMachineQuerySetPriority
// signature: DWS-native: procedure QueryMachineQuerySetPriority(const queryhandle : Integer; const priority : Integer)
// body_size: 30
// callers (0): (none)
// callees (2): FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineQuerySetPriority(const queryhandle : Integer; const priority :
   Integer) */

void __stdcall QueryMachineQuerySetPriority(int queryhandle,int priority)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,queryhandle);
  if (iVar2 != 0) {
    *(int *)(iVar2 + 0x2c) = priority;
  }
  return;
}


// ====================================================================== //
// addr:      006e6724
// name:      QueryMachineQuerySetStyle
// signature: DWS-native: procedure QueryMachineQuerySetStyle(const queryhandle : Integer; const style : String)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineQuerySetStyle(const queryhandle : Integer; const style :
   String) */

void __stdcall QueryMachineQuerySetStyle(int queryhandle,char *style)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,queryhandle);
  if (iVar2 != 0) {
    FUN_00405454(iVar2 + 0x20,style);
  }
  return;
}


// ====================================================================== //
// addr:      006e655c
// name:      QueryMachineQuerySetTable
// signature: DWS-native: procedure QueryMachineQuerySetTable(const queryhandle : Integer; const table : String)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineQuerySetTable(const queryhandle : Integer; const table :
   String) */

void __stdcall QueryMachineQuerySetTable(int queryhandle,char *table)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,queryhandle);
  if (iVar2 != 0) {
    FUN_00405454(iVar2 + 0x10,table);
  }
  return;
}


// ====================================================================== //
// addr:      006e6a88
// name:      QueryMachineQuerySetUnique
// signature: DWS-native: procedure QueryMachineQuerySetUnique(const queryhandle : Integer; const unique : Boolean)
// body_size: 30
// callers (0): (none)
// callees (2): FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineQuerySetUnique(const queryhandle : Integer; const unique :
   Boolean) */

void __stdcall QueryMachineQuerySetUnique(int queryhandle,bool unique)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,queryhandle);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x42) = unique;
  }
  return;
}


// ====================================================================== //
// addr:      006e6ac8
// name:      QueryMachineQuerySetUniqueEnable
// signature: DWS-native: procedure QueryMachineQuerySetUniqueEnable(const queryhandle : Integer; const uniqueenable : Boolean)
// body_size: 30
// callers (0): (none)
// callees (2): FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineQuerySetUniqueEnable(const queryhandle : Integer; const
   uniqueenable : Boolean) */

void __stdcall QueryMachineQuerySetUniqueEnable(int queryhandle,bool uniqueenable)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,queryhandle);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x43) = uniqueenable;
  }
  return;
}


// ====================================================================== //
// addr:      006e6a48
// name:      QueryMachineQuerySetVisible
// signature: DWS-native: procedure QueryMachineQuerySetVisible(const queryhandle : Integer; const visible : Boolean)
// body_size: 30
// callers (0): (none)
// callees (2): FUN_00705fb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineQuerySetVisible(const queryhandle : Integer; const visible :
   Boolean) */

void __stdcall QueryMachineQuerySetVisible(int queryhandle,bool visible)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(uVar1,queryhandle);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x41) = visible;
  }
  return;
}


