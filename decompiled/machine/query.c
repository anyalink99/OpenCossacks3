// =============================================================== //
// Bucket: machine/query
// Functions: 47
// =============================================================== //
//
// Table of contents:
//   QueryMachineQueryAssign                                      @ 006e63b8  body=54, c=0/3
//   QueryMachineQueryDoCloseExecute                              @ 006e646c  body=29, c=0/3
//   QueryMachineQueryDoCreateExecute                             @ 006e642c  body=29, c=0/3
//   QueryMachineQueryDoParserExecute                             @ 006e644c  body=29, c=0/3
//   QueryMachineQueryDoProgressExecute                           @ 006e648c  body=29, c=0/3
//   QueryMachineQueryExecuteState                                @ 006e63f0  body=58, c=0/4
//   QueryMachineQueryGetBackgroundImage                          @ 006e67dc  body=52, c=0/4
//   QueryMachineQueryGetCaption                                  @ 006e674c  body=52, c=0/4
//   QueryMachineQueryGetCaptionValue                             @ 006e6780  body=51, c=0/4
//   QueryMachineQueryGetClear                                    @ 006e6614  body=31, c=0/2
//   QueryMachineQueryGetCustomParserHandle                       @ 006e6ae8  body=31, c=0/2
//   QueryMachineQueryGetEnable                                   @ 006e69e8  body=31, c=0/2
//   QueryMachineQueryGetHistory                                  @ 006e6654  body=31, c=0/2
//   QueryMachineQueryGetID                                       @ 006e64cc  body=52, c=0/4
//   QueryMachineQueryGetIcon                                     @ 006e6694  body=52, c=0/4
//   QueryMachineQueryGetKey                                      @ 006e6584  body=52, c=0/4
//   QueryMachineQueryGetKeyValue                                 @ 006e65b8  body=51, c=0/4
//   QueryMachineQueryGetOnClose                                  @ 006e6930  body=52, c=0/4
//   QueryMachineQueryGetOnCreate                                 @ 006e6878  body=52, c=0/4
//   QueryMachineQueryGetOnParser                                 @ 006e68d4  body=52, c=0/4
//   QueryMachineQueryGetOnProgress                               @ 006e698c  body=52, c=0/4
//   QueryMachineQueryGetPriority                                 @ 006e6838  body=31, c=0/2
//   QueryMachineQueryGetQueries                                  @ 006e6398  body=31, c=0/2
//   QueryMachineQueryGetResults                                  @ 006e64ac  body=31, c=0/2
//   QueryMachineQueryGetStyle                                    @ 006e66f0  body=52, c=0/4
//   QueryMachineQueryGetTable                                    @ 006e6528  body=52, c=0/4
//   QueryMachineQueryGetUnique                                   @ 006e6a68  body=31, c=0/2
//   QueryMachineQueryGetUniqueEnable                             @ 006e6aa8  body=31, c=0/2
//   QueryMachineQueryGetVisible                                  @ 006e6a28  body=31, c=0/2
//   QueryMachineQuerySetBackgroundImage                          @ 006e6810  body=39, c=0/3
//   QueryMachineQuerySetCaption                                  @ 006e67b4  body=39, c=0/3
//   QueryMachineQuerySetClear                                    @ 006e6634  body=30, c=0/2
//   QueryMachineQuerySetEnable                                   @ 006e6a08  body=30, c=0/2
//   QueryMachineQuerySetHistory                                  @ 006e6674  body=30, c=0/2
//   QueryMachineQuerySetID                                       @ 006e6500  body=39, c=0/3
//   QueryMachineQuerySetIcon                                     @ 006e66c8  body=39, c=0/3
//   QueryMachineQuerySetKey                                      @ 006e65ec  body=39, c=0/3
//   QueryMachineQuerySetOnClose                                  @ 006e6964  body=39, c=0/3
//   QueryMachineQuerySetOnCreate                                 @ 006e68ac  body=39, c=0/3
//   QueryMachineQuerySetOnParser                                 @ 006e6908  body=39, c=0/3
//   QueryMachineQuerySetOnProgress                               @ 006e69c0  body=39, c=0/3
//   QueryMachineQuerySetPriority                                 @ 006e6858  body=30, c=0/2
//   QueryMachineQuerySetStyle                                    @ 006e6724  body=39, c=0/3
//   QueryMachineQuerySetTable                                    @ 006e655c  body=39, c=0/3
//   QueryMachineQuerySetUnique                                   @ 006e6a88  body=30, c=0/2
//   QueryMachineQuerySetUniqueEnable                             @ 006e6ac8  body=30, c=0/2
//   QueryMachineQuerySetVisible                                  @ 006e6a48  body=30, c=0/2
//
// =============================================================== //

// --- QueryMachineQueryAssign  @006e63b8  body=54  c=0/3 ---
//   callees: FUN_005e1ce0, FUN_00705fb8, GetDMScriptRoot


/* DWS-native: procedure QueryMachineQueryAssign(const queryhandle, sourcequeryhandle : Integer) */

void __stdcall QueryMachineQueryAssign(int queryhandle,int sourcequeryhandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(pDVar1,queryhandle);
  pDVar1 = GetDMScriptRoot();
  iVar3 = FUN_00705fb8(pDVar1,sourcequeryhandle);
  if ((iVar2 != 0) && (iVar3 != 0)) {
    FUN_005e1ce0(iVar2,iVar3);
  }
  return;
}


// --- QueryMachineQueryDoCloseExecute  @006e646c  body=29  c=0/3 ---
//   callees: FUN_005e2514, FUN_00705fb8, GetDMScriptRoot


/* DWS-native: procedure QueryMachineQueryDoCloseExecute(const queryhandle : Integer) */

void __stdcall QueryMachineQueryDoCloseExecute(int queryhandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(pDVar1,queryhandle);
  if (iVar2 != 0) {
    FUN_005e2514();
  }
  return;
}


// --- QueryMachineQueryDoCreateExecute  @006e642c  body=29  c=0/3 ---
//   callees: FUN_005e2494, FUN_00705fb8, GetDMScriptRoot


/* DWS-native: procedure QueryMachineQueryDoCreateExecute(const queryhandle : Integer) */

void __stdcall QueryMachineQueryDoCreateExecute(int queryhandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(pDVar1,queryhandle);
  if (iVar2 != 0) {
    FUN_005e2494();
  }
  return;
}


// --- QueryMachineQueryDoParserExecute  @006e644c  body=29  c=0/3 ---
//   callees: FUN_005e24d4, FUN_00705fb8, GetDMScriptRoot


/* DWS-native: procedure QueryMachineQueryDoParserExecute(const queryhandle : Integer) */

void __stdcall QueryMachineQueryDoParserExecute(int queryhandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(pDVar1,queryhandle);
  if (iVar2 != 0) {
    FUN_005e24d4();
  }
  return;
}


// --- QueryMachineQueryDoProgressExecute  @006e648c  body=29  c=0/3 ---
//   callees: FUN_005e252c, FUN_00705fb8, GetDMScriptRoot


/* DWS-native: procedure QueryMachineQueryDoProgressExecute(const queryhandle : Integer) */

void __stdcall QueryMachineQueryDoProgressExecute(int queryhandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(pDVar1,queryhandle);
  if (iVar2 != 0) {
    FUN_005e252c();
  }
  return;
}


// --- QueryMachineQueryExecuteState  @006e63f0  body=58  c=0/4 ---
//   callees: FUN_005e2470, FUN_00705fb8, FUN_00895358, GetDMScriptRoot


/* DWS-native: procedure QueryMachineQueryExecuteState(const queryhandle : Integer; const state :
   String; const execevent : String) */

void __stdcall QueryMachineQueryExecuteState(int queryhandle,char *state,char *execevent)

{
  undefined4 uVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  uVar1 = FUN_00895358(PTR_PTR_008fcb94,7,execevent,0);
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_00705fb8(pDVar2,queryhandle);
  if (iVar3 != 0) {
    FUN_005e2470(iVar3,state,uVar1);
  }
  return;
}


// --- QueryMachineQueryGetBackgroundImage  @006e67dc  body=52  c=0/4 ---
//   callees: FUN_00705fb8, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function QueryMachineQueryGetBackgroundImage(const queryhandle : Integer) : String */

char * __stdcall QueryMachineQueryGetBackgroundImage(int queryhandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(pDVar1,in_stack_00000008);
  if (iVar2 == 0) {
    queryhandle = (int)_System_LStrClr((char **)queryhandle);
  }
  else {
    _System_LStrAsg((char **)queryhandle,*(char **)(iVar2 + 0x28));
  }
  return (char *)queryhandle;
}


// --- QueryMachineQueryGetCaption  @006e674c  body=52  c=0/4 ---
//   callees: FUN_00705fb8, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function QueryMachineQueryGetCaption(const queryhandle : Integer) : String */

char * __stdcall QueryMachineQueryGetCaption(int queryhandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(pDVar1,in_stack_00000008);
  if (iVar2 == 0) {
    queryhandle = (int)_System_LStrClr((char **)queryhandle);
  }
  else {
    _System_LStrAsg((char **)queryhandle,*(char **)(iVar2 + 0x24));
  }
  return (char *)queryhandle;
}


// --- QueryMachineQueryGetCaptionValue  @006e6780  body=51  c=0/4 ---
//   callees: FUN_005e2430, FUN_00705fb8, GetDMScriptRoot, _System_LStrClr


/* DWS-native: function QueryMachineQueryGetCaptionValue(const queryhandle : Integer) : String */

char * __stdcall QueryMachineQueryGetCaptionValue(int queryhandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(pDVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = _System_LStrClr((char **)queryhandle);
  }
  else {
    pcVar3 = (char *)FUN_005e2430(iVar2,queryhandle);
  }
  return pcVar3;
}


// --- QueryMachineQueryGetClear  @006e6614  body=31  c=0/2 ---
//   callees: FUN_00705fb8, GetDMScriptRoot


/* DWS-native: function QueryMachineQueryGetClear(const queryhandle : Integer) : Boolean) */

int __stdcall QueryMachineQueryGetClear(int queryhandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(pDVar1,queryhandle);
  if (iVar2 == 0) {
    iVar2 = 1;
  }
  else {
    iVar2 = CONCAT31((int3)((uint)iVar2 >> 8),*(undefined1 *)(iVar2 + 0x18));
  }
  return iVar2;
}


// --- QueryMachineQueryGetCustomParserHandle  @006e6ae8  body=31  c=0/2 ---
//   callees: FUN_00705fb8, GetDMScriptRoot


/* DWS-native: function QueryMachineQueryGetCustomParserHandle(const queryhandle : Integer) :
   Integer */

int __stdcall QueryMachineQueryGetCustomParserHandle(int queryhandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(pDVar1,queryhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0x44);
  }
  return iVar2;
}


// --- QueryMachineQueryGetEnable  @006e69e8  body=31  c=0/2 ---
//   callees: FUN_00705fb8, GetDMScriptRoot


/* DWS-native: function QueryMachineQueryGetEnable(const queryhandle : Integer) : Boolean */

bool __stdcall QueryMachineQueryGetEnable(int queryhandle)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_00705fb8(pDVar2,queryhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x40);
  }
  return (bool)uVar1;
}


// --- QueryMachineQueryGetHistory  @006e6654  body=31  c=0/2 ---
//   callees: FUN_00705fb8, GetDMScriptRoot


/* DWS-native: function QueryMachineQueryGetHistory(const queryhandle : Integer) : Boolean) */

int __stdcall QueryMachineQueryGetHistory(int queryhandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(pDVar1,queryhandle);
  if (iVar2 == 0) {
    iVar2 = 1;
  }
  else {
    iVar2 = CONCAT31((int3)((uint)iVar2 >> 8),*(undefined1 *)(iVar2 + 0x19));
  }
  return iVar2;
}


// --- QueryMachineQueryGetID  @006e64cc  body=52  c=0/4 ---
//   callees: FUN_00705fb8, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function QueryMachineQueryGetID(const queryhandle : Integer) : String */

char * __stdcall QueryMachineQueryGetID(int queryhandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(pDVar1,in_stack_00000008);
  if (iVar2 == 0) {
    queryhandle = (int)_System_LStrClr((char **)queryhandle);
  }
  else {
    _System_LStrAsg((char **)queryhandle,*(char **)(iVar2 + 0xc));
  }
  return (char *)queryhandle;
}


// --- QueryMachineQueryGetIcon  @006e6694  body=52  c=0/4 ---
//   callees: FUN_00705fb8, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function QueryMachineQueryGetIcon(const queryhandle : Integer) : String */

char * __stdcall QueryMachineQueryGetIcon(int queryhandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(pDVar1,in_stack_00000008);
  if (iVar2 == 0) {
    queryhandle = (int)_System_LStrClr((char **)queryhandle);
  }
  else {
    _System_LStrAsg((char **)queryhandle,*(char **)(iVar2 + 0x1c));
  }
  return (char *)queryhandle;
}


// --- QueryMachineQueryGetKey  @006e6584  body=52  c=0/4 ---
//   callees: FUN_00705fb8, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function QueryMachineQueryGetKey(const queryhandle : Integer) : String */

char * __stdcall QueryMachineQueryGetKey(int queryhandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(pDVar1,in_stack_00000008);
  if (iVar2 == 0) {
    queryhandle = (int)_System_LStrClr((char **)queryhandle);
  }
  else {
    _System_LStrAsg((char **)queryhandle,*(char **)(iVar2 + 0x14));
  }
  return (char *)queryhandle;
}


// --- QueryMachineQueryGetKeyValue  @006e65b8  body=51  c=0/4 ---
//   callees: FUN_005e23f0, FUN_00705fb8, GetDMScriptRoot, _System_LStrClr


/* DWS-native: function QueryMachineQueryGetKeyValue(const queryhandle : Integer) : String */

char * __stdcall QueryMachineQueryGetKeyValue(int queryhandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(pDVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = _System_LStrClr((char **)queryhandle);
  }
  else {
    pcVar3 = (char *)FUN_005e23f0(iVar2,queryhandle);
  }
  return pcVar3;
}


// --- QueryMachineQueryGetOnClose  @006e6930  body=52  c=0/4 ---
//   callees: FUN_00705fb8, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function QueryMachineQueryGetOnClose(const queryhandle : Integer) : String */

char * __stdcall QueryMachineQueryGetOnClose(int queryhandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(pDVar1,in_stack_00000008);
  if (iVar2 == 0) {
    queryhandle = (int)_System_LStrClr((char **)queryhandle);
  }
  else {
    _System_LStrAsg((char **)queryhandle,*(char **)(iVar2 + 0x38));
  }
  return (char *)queryhandle;
}


// --- QueryMachineQueryGetOnCreate  @006e6878  body=52  c=0/4 ---
//   callees: FUN_00705fb8, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function QueryMachineQueryGetOnCreate(const queryhandle : Integer) : String */

char * __stdcall QueryMachineQueryGetOnCreate(int queryhandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(pDVar1,in_stack_00000008);
  if (iVar2 == 0) {
    queryhandle = (int)_System_LStrClr((char **)queryhandle);
  }
  else {
    _System_LStrAsg((char **)queryhandle,*(char **)(iVar2 + 0x30));
  }
  return (char *)queryhandle;
}


// --- QueryMachineQueryGetOnParser  @006e68d4  body=52  c=0/4 ---
//   callees: FUN_00705fb8, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function QueryMachineQueryGetOnParser(const queryhandle : Integer) : String */

char * __stdcall QueryMachineQueryGetOnParser(int queryhandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(pDVar1,in_stack_00000008);
  if (iVar2 == 0) {
    queryhandle = (int)_System_LStrClr((char **)queryhandle);
  }
  else {
    _System_LStrAsg((char **)queryhandle,*(char **)(iVar2 + 0x34));
  }
  return (char *)queryhandle;
}


// --- QueryMachineQueryGetOnProgress  @006e698c  body=52  c=0/4 ---
//   callees: FUN_00705fb8, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function QueryMachineQueryGetOnProgress(const queryhandle : Integer) : String */

char * __stdcall QueryMachineQueryGetOnProgress(int queryhandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(pDVar1,in_stack_00000008);
  if (iVar2 == 0) {
    queryhandle = (int)_System_LStrClr((char **)queryhandle);
  }
  else {
    _System_LStrAsg((char **)queryhandle,*(char **)(iVar2 + 0x3c));
  }
  return (char *)queryhandle;
}


// --- QueryMachineQueryGetPriority  @006e6838  body=31  c=0/2 ---
//   callees: FUN_00705fb8, GetDMScriptRoot


/* DWS-native: function QueryMachineQueryGetPriority(const queryhandle : Integer) : Integer */

int __stdcall QueryMachineQueryGetPriority(int queryhandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(pDVar1,queryhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0x2c);
  }
  return iVar2;
}


// --- QueryMachineQueryGetQueries  @006e6398  body=31  c=0/2 ---
//   callees: FUN_00705fb8, GetDMScriptRoot


/* DWS-native: function QueryMachineQueryGetQueries(const queryhandle : Integer) : Integer */

int __stdcall QueryMachineQueryGetQueries(int queryhandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(pDVar1,queryhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 4);
  }
  return iVar2;
}


// --- QueryMachineQueryGetResults  @006e64ac  body=31  c=0/2 ---
//   callees: FUN_00705fb8, GetDMScriptRoot


/* DWS-native: function QueryMachineQueryGetResults(const queryhandle : Integer) : Integer */

int __stdcall QueryMachineQueryGetResults(int queryhandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(pDVar1,queryhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 8);
  }
  return iVar2;
}


// --- QueryMachineQueryGetStyle  @006e66f0  body=52  c=0/4 ---
//   callees: FUN_00705fb8, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function QueryMachineQueryGetStyle(const queryhandle : Integer) : String */

char * __stdcall QueryMachineQueryGetStyle(int queryhandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(pDVar1,in_stack_00000008);
  if (iVar2 == 0) {
    queryhandle = (int)_System_LStrClr((char **)queryhandle);
  }
  else {
    _System_LStrAsg((char **)queryhandle,*(char **)(iVar2 + 0x20));
  }
  return (char *)queryhandle;
}


// --- QueryMachineQueryGetTable  @006e6528  body=52  c=0/4 ---
//   callees: FUN_00705fb8, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function QueryMachineQueryGetTable(const queryhandle : Integer) : String */

char * __stdcall QueryMachineQueryGetTable(int queryhandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(pDVar1,in_stack_00000008);
  if (iVar2 == 0) {
    queryhandle = (int)_System_LStrClr((char **)queryhandle);
  }
  else {
    _System_LStrAsg((char **)queryhandle,*(char **)(iVar2 + 0x10));
  }
  return (char *)queryhandle;
}


// --- QueryMachineQueryGetUnique  @006e6a68  body=31  c=0/2 ---
//   callees: FUN_00705fb8, GetDMScriptRoot


/* DWS-native: function QueryMachineQueryGetUnique(const queryhandle : Integer) : Boolean */

bool __stdcall QueryMachineQueryGetUnique(int queryhandle)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_00705fb8(pDVar2,queryhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x42);
  }
  return (bool)uVar1;
}


// --- QueryMachineQueryGetUniqueEnable  @006e6aa8  body=31  c=0/2 ---
//   callees: FUN_00705fb8, GetDMScriptRoot


/* DWS-native: function QueryMachineQueryGetUniqueEnable(const queryhandle : Integer) : Boolean */

bool __stdcall QueryMachineQueryGetUniqueEnable(int queryhandle)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_00705fb8(pDVar2,queryhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x43);
  }
  return (bool)uVar1;
}


// --- QueryMachineQueryGetVisible  @006e6a28  body=31  c=0/2 ---
//   callees: FUN_00705fb8, GetDMScriptRoot


/* DWS-native: function QueryMachineQueryGetVisible(const queryhandle : Integer) : Boolean */

bool __stdcall QueryMachineQueryGetVisible(int queryhandle)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_00705fb8(pDVar2,queryhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x41);
  }
  return (bool)uVar1;
}


// --- QueryMachineQuerySetBackgroundImage  @006e6810  body=39  c=0/3 ---
//   callees: FUN_00705fb8, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineQuerySetBackgroundImage(const queryhandle : Integer; const
   backgroundimage : String) */

void __stdcall QueryMachineQuerySetBackgroundImage(int queryhandle,char *backgroundimage)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(pDVar1,queryhandle);
  if (iVar2 != 0) {
    _System_LStrAsg((char **)(iVar2 + 0x28),backgroundimage);
  }
  return;
}


// --- QueryMachineQuerySetCaption  @006e67b4  body=39  c=0/3 ---
//   callees: FUN_00705fb8, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineQuerySetCaption(const queryhandle : Integer; const caption :
   String) */

void __stdcall QueryMachineQuerySetCaption(int queryhandle,char *caption)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(pDVar1,queryhandle);
  if (iVar2 != 0) {
    _System_LStrAsg((char **)(iVar2 + 0x24),caption);
  }
  return;
}


// --- QueryMachineQuerySetClear  @006e6634  body=30  c=0/2 ---
//   callees: FUN_00705fb8, GetDMScriptRoot


/* DWS-native: procedure QueryMachineQuerySetClear(const queryhandle : Integer; const clear :
   Boolean) */

void __stdcall QueryMachineQuerySetClear(int queryhandle,bool clear)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(pDVar1,queryhandle);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x18) = clear;
  }
  return;
}


// --- QueryMachineQuerySetEnable  @006e6a08  body=30  c=0/2 ---
//   callees: FUN_00705fb8, GetDMScriptRoot


/* DWS-native: procedure QueryMachineQuerySetEnable(const queryhandle : Integer; const enable :
   Boolean) */

void __stdcall QueryMachineQuerySetEnable(int queryhandle,bool enable)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(pDVar1,queryhandle);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x40) = enable;
  }
  return;
}


// --- QueryMachineQuerySetHistory  @006e6674  body=30  c=0/2 ---
//   callees: FUN_00705fb8, GetDMScriptRoot


/* DWS-native: procedure QueryMachineQuerySetHistory(const queryhandle : Integer; const history :
   Boolean) */

void __stdcall QueryMachineQuerySetHistory(int queryhandle,bool history)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(pDVar1,queryhandle);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x19) = history;
  }
  return;
}


// --- QueryMachineQuerySetID  @006e6500  body=39  c=0/3 ---
//   callees: FUN_00705fb8, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineQuerySetID(const queryhandle : Integer; const cid : String) */

void __stdcall QueryMachineQuerySetID(int queryhandle,char *cid)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(pDVar1,queryhandle);
  if (iVar2 != 0) {
    _System_LStrAsg((char **)(iVar2 + 0xc),cid);
  }
  return;
}


// --- QueryMachineQuerySetIcon  @006e66c8  body=39  c=0/3 ---
//   callees: FUN_00705fb8, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineQuerySetIcon(const queryhandle : Integer; const icon : String)
    */

void __stdcall QueryMachineQuerySetIcon(int queryhandle,char *icon)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(pDVar1,queryhandle);
  if (iVar2 != 0) {
    _System_LStrAsg((char **)(iVar2 + 0x1c),icon);
  }
  return;
}


// --- QueryMachineQuerySetKey  @006e65ec  body=39  c=0/3 ---
//   callees: FUN_00705fb8, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineQuerySetKey(const queryhandle : Integer; const key : String) */

void __stdcall QueryMachineQuerySetKey(int queryhandle,char *key)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(pDVar1,queryhandle);
  if (iVar2 != 0) {
    _System_LStrAsg((char **)(iVar2 + 0x14),key);
  }
  return;
}


// --- QueryMachineQuerySetOnClose  @006e6964  body=39  c=0/3 ---
//   callees: FUN_00705fb8, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineQuerySetOnClose(const queryhandle : Integer; const onclose :
   String) */

void __stdcall QueryMachineQuerySetOnClose(int queryhandle,char *onclose)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(pDVar1,queryhandle);
  if (iVar2 != 0) {
    _System_LStrAsg((char **)(iVar2 + 0x38),onclose);
  }
  return;
}


// --- QueryMachineQuerySetOnCreate  @006e68ac  body=39  c=0/3 ---
//   callees: FUN_00705fb8, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineQuerySetOnCreate(const queryhandle : Integer; const oncreate :
   String) */

void __stdcall QueryMachineQuerySetOnCreate(int queryhandle,char *oncreate)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(pDVar1,queryhandle);
  if (iVar2 != 0) {
    _System_LStrAsg((char **)(iVar2 + 0x30),oncreate);
  }
  return;
}


// --- QueryMachineQuerySetOnParser  @006e6908  body=39  c=0/3 ---
//   callees: FUN_00705fb8, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineQuerySetOnParser(const queryhandle : Integer; const onparser :
   String) */

void __stdcall QueryMachineQuerySetOnParser(int queryhandle,char *onparser)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(pDVar1,queryhandle);
  if (iVar2 != 0) {
    _System_LStrAsg((char **)(iVar2 + 0x34),onparser);
  }
  return;
}


// --- QueryMachineQuerySetOnProgress  @006e69c0  body=39  c=0/3 ---
//   callees: FUN_00705fb8, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineQuerySetOnProgress(const queryhandle : Integer; const
   onprogress : String) */

void __stdcall QueryMachineQuerySetOnProgress(int queryhandle,char *onprogress)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(pDVar1,queryhandle);
  if (iVar2 != 0) {
    _System_LStrAsg((char **)(iVar2 + 0x3c),onprogress);
  }
  return;
}


// --- QueryMachineQuerySetPriority  @006e6858  body=30  c=0/2 ---
//   callees: FUN_00705fb8, GetDMScriptRoot


/* DWS-native: procedure QueryMachineQuerySetPriority(const queryhandle : Integer; const priority :
   Integer) */

void __stdcall QueryMachineQuerySetPriority(int queryhandle,int priority)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(pDVar1,queryhandle);
  if (iVar2 != 0) {
    *(int *)(iVar2 + 0x2c) = priority;
  }
  return;
}


// --- QueryMachineQuerySetStyle  @006e6724  body=39  c=0/3 ---
//   callees: FUN_00705fb8, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineQuerySetStyle(const queryhandle : Integer; const style :
   String) */

void __stdcall QueryMachineQuerySetStyle(int queryhandle,char *style)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(pDVar1,queryhandle);
  if (iVar2 != 0) {
    _System_LStrAsg((char **)(iVar2 + 0x20),style);
  }
  return;
}


// --- QueryMachineQuerySetTable  @006e655c  body=39  c=0/3 ---
//   callees: FUN_00705fb8, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineQuerySetTable(const queryhandle : Integer; const table :
   String) */

void __stdcall QueryMachineQuerySetTable(int queryhandle,char *table)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(pDVar1,queryhandle);
  if (iVar2 != 0) {
    _System_LStrAsg((char **)(iVar2 + 0x10),table);
  }
  return;
}


// --- QueryMachineQuerySetUnique  @006e6a88  body=30  c=0/2 ---
//   callees: FUN_00705fb8, GetDMScriptRoot


/* DWS-native: procedure QueryMachineQuerySetUnique(const queryhandle : Integer; const unique :
   Boolean) */

void __stdcall QueryMachineQuerySetUnique(int queryhandle,bool unique)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(pDVar1,queryhandle);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x42) = unique;
  }
  return;
}


// --- QueryMachineQuerySetUniqueEnable  @006e6ac8  body=30  c=0/2 ---
//   callees: FUN_00705fb8, GetDMScriptRoot


/* DWS-native: procedure QueryMachineQuerySetUniqueEnable(const queryhandle : Integer; const
   uniqueenable : Boolean) */

void __stdcall QueryMachineQuerySetUniqueEnable(int queryhandle,bool uniqueenable)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(pDVar1,queryhandle);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x43) = uniqueenable;
  }
  return;
}


// --- QueryMachineQuerySetVisible  @006e6a48  body=30  c=0/2 ---
//   callees: FUN_00705fb8, GetDMScriptRoot


/* DWS-native: procedure QueryMachineQuerySetVisible(const queryhandle : Integer; const visible :
   Boolean) */

void __stdcall QueryMachineQuerySetVisible(int queryhandle,bool visible)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705fb8(pDVar1,queryhandle);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x41) = visible;
  }
  return;
}


