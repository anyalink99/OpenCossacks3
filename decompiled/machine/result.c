// =============================================================== //
// Bucket: machine/result
// Functions: 65
// =============================================================== //
//
// Table of contents:
//   QueryMachineResultAssign                                     @ 006e6d84  body=54, c=0/3
//   QueryMachineResultDoCreateExecute                            @ 006e6e18  body=29, c=0/3
//   QueryMachineResultDoParserExecute                            @ 006e6df8  body=29, c=0/3
//   QueryMachineResultDoSelectExecute                            @ 006e6e38  body=29, c=0/3
//   QueryMachineResultDoTargetCollideExecute                     @ 006e6e58  body=29, c=0/3
//   QueryMachineResultDoTargetUncollideExecute                   @ 006e6e78  body=29, c=0/3
//   QueryMachineResultExecuteState                               @ 006e6dbc  body=58, c=0/4
//   QueryMachineResultGetCustomParserHandle                      @ 006e77ac  body=31, c=0/2
//   QueryMachineResultGetDisableQueryID                          @ 006e7698  body=52, c=0/4
//   QueryMachineResultGetDisableResultID                         @ 006e76f4  body=52, c=0/4
//   QueryMachineResultGetEnable                                  @ 006e6fe0  body=31, c=0/2
//   QueryMachineResultGetID                                      @ 006e6e98  body=52, c=0/4
//   QueryMachineResultGetIcon                                    @ 006e70bc  body=52, c=0/4
//   QueryMachineResultGetKey                                     @ 006e6f50  body=52, c=0/4
//   QueryMachineResultGetKeyValue                                @ 006e6f84  body=51, c=0/4
//   QueryMachineResultGetNextQuery                               @ 006e7060  body=52, c=0/4
//   QueryMachineResultGetNextResultID                            @ 006e7750  body=52, c=0/4
//   QueryMachineResultGetOnCreate                                @ 006e71d0  body=52, c=0/4
//   QueryMachineResultGetOnParser                                @ 006e7174  body=52, c=0/4
//   QueryMachineResultGetOnSelect                                @ 006e722c  body=52, c=0/4
//   QueryMachineResultGetQuery                                   @ 006e6d5c  body=39, c=0/3
//   QueryMachineResultGetResults                                 @ 006e6d3c  body=31, c=0/2
//   QueryMachineResultGetStyle                                   @ 006e7118  body=52, c=0/4
//   QueryMachineResultGetTable                                   @ 006e6ef4  body=52, c=0/4
//   QueryMachineResultGetTagFloat                                @ 006e7324  body=42, c=0/2
//   QueryMachineResultGetTagInteger                              @ 006e7288  body=31, c=0/2
//   QueryMachineResultGetTagString                               @ 006e72c8  body=52, c=0/4
//   QueryMachineResultGetTargetCustomName                        @ 006e7468  body=52, c=0/4
//   QueryMachineResultGetTargetDoCollide                         @ 006e7560  body=31, c=0/2
//   QueryMachineResultGetTargetDoUncollide                       @ 006e75a0  body=31, c=0/2
//   QueryMachineResultGetTargetMarkerID                          @ 006e7520  body=31, c=0/2
//   QueryMachineResultGetTargetObject                            @ 006e7370  body=52, c=0/4
//   QueryMachineResultGetTargetOnCollide                         @ 006e75e0  body=52, c=0/4
//   QueryMachineResultGetTargetOnUncollide                       @ 006e763c  body=52, c=0/4
//   QueryMachineResultGetTargetPlayerName                        @ 006e740c  body=52, c=0/4
//   QueryMachineResultGetTargetQueryID                           @ 006e74c4  body=52, c=0/4
//   QueryMachineResultGetTargetUniqID                            @ 006e73cc  body=31, c=0/2
//   QueryMachineResultGetVisible                                 @ 006e7020  body=31, c=0/2
//   QueryMachineResultSetDisableQueryID                          @ 006e76cc  body=39, c=0/3
//   QueryMachineResultSetDisableResultID                         @ 006e7728  body=39, c=0/3
//   QueryMachineResultSetEnable                                  @ 006e7000  body=30, c=0/2
//   QueryMachineResultSetID                                      @ 006e6ecc  body=39, c=0/3
//   QueryMachineResultSetIcon                                    @ 006e70f0  body=39, c=0/3
//   QueryMachineResultSetKey                                     @ 006e6fb8  body=39, c=0/3
//   QueryMachineResultSetNextQuery                               @ 006e7094  body=39, c=0/3
//   QueryMachineResultSetNextResultID                            @ 006e7784  body=39, c=0/3
//   QueryMachineResultSetOnCreate                                @ 006e7204  body=39, c=0/3
//   QueryMachineResultSetOnParser                                @ 006e71a8  body=39, c=0/3
//   QueryMachineResultSetOnSelect                                @ 006e7260  body=39, c=0/3
//   QueryMachineResultSetStyle                                   @ 006e714c  body=39, c=0/3
//   QueryMachineResultSetTable                                   @ 006e6f28  body=39, c=0/3
//   QueryMachineResultSetTagFloat                                @ 006e7350  body=30, c=0/2
//   QueryMachineResultSetTagInteger                              @ 006e72a8  body=30, c=0/2
//   QueryMachineResultSetTagString                               @ 006e72fc  body=39, c=0/3
//   QueryMachineResultSetTargetCustomName                        @ 006e749c  body=39, c=0/3
//   QueryMachineResultSetTargetDoCollide                         @ 006e7580  body=30, c=0/2
//   QueryMachineResultSetTargetDoUncollide                       @ 006e75c0  body=30, c=0/2
//   QueryMachineResultSetTargetMarkerID                          @ 006e7540  body=30, c=0/2
//   QueryMachineResultSetTargetObject                            @ 006e73a4  body=39, c=0/3
//   QueryMachineResultSetTargetOnCollide                         @ 006e7614  body=39, c=0/3
//   QueryMachineResultSetTargetOnUncollide                       @ 006e7670  body=39, c=0/3
//   QueryMachineResultSetTargetPlayerName                        @ 006e7440  body=39, c=0/3
//   QueryMachineResultSetTargetQueryID                           @ 006e74f8  body=39, c=0/3
//   QueryMachineResultSetTargetUniqID                            @ 006e73ec  body=30, c=0/2
//   QueryMachineResultSetVisible                                 @ 006e7040  body=30, c=0/2
//
// =============================================================== //

// --- QueryMachineResultAssign  @006e6d84  body=54  c=0/3 ---
//   callees: FUN_005e0ba4, FUN_00705f70, GetDMScriptRoot


/* DWS-native: procedure QueryMachineResultAssign(const resulthandle, sourceresulthandle : Integer)
    */

void __stdcall QueryMachineResultAssign(int resulthandle,int sourceresulthandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,resulthandle);
  pDVar1 = GetDMScriptRoot();
  iVar3 = FUN_00705f70(pDVar1,sourceresulthandle);
  if ((iVar2 != 0) && (iVar3 != 0)) {
    FUN_005e0ba4(iVar2,iVar3);
  }
  return;
}


// --- QueryMachineResultDoCreateExecute  @006e6e18  body=29  c=0/3 ---
//   callees: FUN_005e1730, FUN_00705f70, GetDMScriptRoot


/* DWS-native: procedure QueryMachineResultDoCreateExecute(const resulthandle : Integer) */

void __stdcall QueryMachineResultDoCreateExecute(int resulthandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,resulthandle);
  if (iVar2 != 0) {
    FUN_005e1730();
  }
  return;
}


// --- QueryMachineResultDoParserExecute  @006e6df8  body=29  c=0/3 ---
//   callees: FUN_005e1718, FUN_00705f70, GetDMScriptRoot


/* DWS-native: procedure QueryMachineResultDoParserExecute(const resulthandle : Integer) */

void __stdcall QueryMachineResultDoParserExecute(int resulthandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,resulthandle);
  if (iVar2 != 0) {
    FUN_005e1718();
  }
  return;
}


// --- QueryMachineResultDoSelectExecute  @006e6e38  body=29  c=0/3 ---
//   callees: FUN_005e1748, FUN_00705f70, GetDMScriptRoot


/* DWS-native: procedure QueryMachineResultDoSelectExecute(const resulthandle : Integer) */

void __stdcall QueryMachineResultDoSelectExecute(int resulthandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,resulthandle);
  if (iVar2 != 0) {
    FUN_005e1748();
  }
  return;
}


// --- QueryMachineResultDoTargetCollideExecute  @006e6e58  body=29  c=0/3 ---
//   callees: FUN_005e1760, FUN_00705f70, GetDMScriptRoot


/* DWS-native: procedure QueryMachineResultDoTargetCollideExecute(const resulthandle : Integer) */

void __stdcall QueryMachineResultDoTargetCollideExecute(int resulthandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,resulthandle);
  if (iVar2 != 0) {
    FUN_005e1760();
  }
  return;
}


// --- QueryMachineResultDoTargetUncollideExecute  @006e6e78  body=29  c=0/3 ---
//   callees: FUN_005e1778, FUN_00705f70, GetDMScriptRoot


/* DWS-native: procedure QueryMachineResultDoTargetUncollideExecute(const resulthandle : Integer) */

void __stdcall QueryMachineResultDoTargetUncollideExecute(int resulthandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,resulthandle);
  if (iVar2 != 0) {
    FUN_005e1778();
  }
  return;
}


// --- QueryMachineResultExecuteState  @006e6dbc  body=58  c=0/4 ---
//   callees: FUN_005e16f4, FUN_00705f70, FUN_00895358, GetDMScriptRoot


/* DWS-native: procedure QueryMachineResultExecuteState(const resulthandle : Integer; const state :
   String; const execevent : String) */

void __stdcall QueryMachineResultExecuteState(int resulthandle,char *state,char *execevent)

{
  undefined4 uVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  uVar1 = FUN_00895358(PTR_PTR_008fcb94,7,execevent,0);
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_00705f70(pDVar2,resulthandle);
  if (iVar3 != 0) {
    FUN_005e16f4(iVar3,state,uVar1);
  }
  return;
}


// --- QueryMachineResultGetCustomParserHandle  @006e77ac  body=31  c=0/2 ---
//   callees: FUN_00705f70, GetDMScriptRoot


/* DWS-native: function QueryMachineResultGetCustomParserHandle(const resulthandle : Integer) :
   Integer */

int __stdcall QueryMachineResultGetCustomParserHandle(int resulthandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,resulthandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0x6c);
  }
  return iVar2;
}


// --- QueryMachineResultGetDisableQueryID  @006e7698  body=52  c=0/4 ---
//   callees: FUN_00705f70, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function QueryMachineResultGetDisableQueryID(const resulthandle : Integer) : String
    */

char * __stdcall QueryMachineResultGetDisableQueryID(int resulthandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,in_stack_00000008);
  if (iVar2 == 0) {
    resulthandle = (int)_System_LStrClr((char **)resulthandle);
  }
  else {
    _System_LStrAsg((char **)resulthandle,*(char **)(iVar2 + 0x60));
  }
  return (char *)resulthandle;
}


// --- QueryMachineResultGetDisableResultID  @006e76f4  body=52  c=0/4 ---
//   callees: FUN_00705f70, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function QueryMachineResultGetDisableResultID(const resulthandle : Integer) : String
    */

char * __stdcall QueryMachineResultGetDisableResultID(int resulthandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,in_stack_00000008);
  if (iVar2 == 0) {
    resulthandle = (int)_System_LStrClr((char **)resulthandle);
  }
  else {
    _System_LStrAsg((char **)resulthandle,*(char **)(iVar2 + 100));
  }
  return (char *)resulthandle;
}


// --- QueryMachineResultGetEnable  @006e6fe0  body=31  c=0/2 ---
//   callees: FUN_00705f70, GetDMScriptRoot


/* DWS-native: function QueryMachineResultGetEnable(const resulthandle : Integer) : Boolean */

bool __stdcall QueryMachineResultGetEnable(int resulthandle)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_00705f70(pDVar2,resulthandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x14);
  }
  return (bool)uVar1;
}


// --- QueryMachineResultGetID  @006e6e98  body=52  c=0/4 ---
//   callees: FUN_00705f70, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function QueryMachineResultGetID(const resulthandle : Integer) : String */

char * __stdcall QueryMachineResultGetID(int resulthandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,in_stack_00000008);
  if (iVar2 == 0) {
    resulthandle = (int)_System_LStrClr((char **)resulthandle);
  }
  else {
    _System_LStrAsg((char **)resulthandle,*(char **)(iVar2 + 8));
  }
  return (char *)resulthandle;
}


// --- QueryMachineResultGetIcon  @006e70bc  body=52  c=0/4 ---
//   callees: FUN_00705f70, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function QueryMachineResultGetIcon(const resulthandle : Integer) : String */

char * __stdcall QueryMachineResultGetIcon(int resulthandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,in_stack_00000008);
  if (iVar2 == 0) {
    resulthandle = (int)_System_LStrClr((char **)resulthandle);
  }
  else {
    _System_LStrAsg((char **)resulthandle,*(char **)(iVar2 + 0x1c));
  }
  return (char *)resulthandle;
}


// --- QueryMachineResultGetKey  @006e6f50  body=52  c=0/4 ---
//   callees: FUN_00705f70, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function QueryMachineResultGetKey(const resulthandle : Integer) : String */

char * __stdcall QueryMachineResultGetKey(int resulthandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,in_stack_00000008);
  if (iVar2 == 0) {
    resulthandle = (int)_System_LStrClr((char **)resulthandle);
  }
  else {
    _System_LStrAsg((char **)resulthandle,*(char **)(iVar2 + 0x10));
  }
  return (char *)resulthandle;
}


// --- QueryMachineResultGetKeyValue  @006e6f84  body=51  c=0/4 ---
//   callees: FUN_005e16b4, FUN_00705f70, GetDMScriptRoot, _System_LStrClr


/* DWS-native: function QueryMachineResultGetKeyValue(const resulthandle : Integer) : String */

char * __stdcall QueryMachineResultGetKeyValue(int resulthandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = _System_LStrClr((char **)resulthandle);
  }
  else {
    pcVar3 = (char *)FUN_005e16b4(iVar2,resulthandle);
  }
  return pcVar3;
}


// --- QueryMachineResultGetNextQuery  @006e7060  body=52  c=0/4 ---
//   callees: FUN_00705f70, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function QueryMachineResultGetNextQuery(const resulthandle : Integer) : String */

char * __stdcall QueryMachineResultGetNextQuery(int resulthandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,in_stack_00000008);
  if (iVar2 == 0) {
    resulthandle = (int)_System_LStrClr((char **)resulthandle);
  }
  else {
    _System_LStrAsg((char **)resulthandle,*(char **)(iVar2 + 0x18));
  }
  return (char *)resulthandle;
}


// --- QueryMachineResultGetNextResultID  @006e7750  body=52  c=0/4 ---
//   callees: FUN_00705f70, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function QueryMachineResultGetNextResultID(const resulthandle : Integer) : String */

char * __stdcall QueryMachineResultGetNextResultID(int resulthandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,in_stack_00000008);
  if (iVar2 == 0) {
    resulthandle = (int)_System_LStrClr((char **)resulthandle);
  }
  else {
    _System_LStrAsg((char **)resulthandle,*(char **)(iVar2 + 0x68));
  }
  return (char *)resulthandle;
}


// --- QueryMachineResultGetOnCreate  @006e71d0  body=52  c=0/4 ---
//   callees: FUN_00705f70, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function QueryMachineResultGetOnCreate(const resulthandle : Integer) : String */

char * __stdcall QueryMachineResultGetOnCreate(int resulthandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,in_stack_00000008);
  if (iVar2 == 0) {
    resulthandle = (int)_System_LStrClr((char **)resulthandle);
  }
  else {
    _System_LStrAsg((char **)resulthandle,*(char **)(iVar2 + 0x28));
  }
  return (char *)resulthandle;
}


// --- QueryMachineResultGetOnParser  @006e7174  body=52  c=0/4 ---
//   callees: FUN_00705f70, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function QueryMachineResultGetOnParser(const resulthandle : Integer) : String */

char * __stdcall QueryMachineResultGetOnParser(int resulthandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,in_stack_00000008);
  if (iVar2 == 0) {
    resulthandle = (int)_System_LStrClr((char **)resulthandle);
  }
  else {
    _System_LStrAsg((char **)resulthandle,*(char **)(iVar2 + 0x24));
  }
  return (char *)resulthandle;
}


// --- QueryMachineResultGetOnSelect  @006e722c  body=52  c=0/4 ---
//   callees: FUN_00705f70, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function QueryMachineResultGetOnSelect(const resulthandle : Integer) : String */

char * __stdcall QueryMachineResultGetOnSelect(int resulthandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,in_stack_00000008);
  if (iVar2 == 0) {
    resulthandle = (int)_System_LStrClr((char **)resulthandle);
  }
  else {
    _System_LStrAsg((char **)resulthandle,*(char **)(iVar2 + 0x2c));
  }
  return (char *)resulthandle;
}


// --- QueryMachineResultGetQuery  @006e6d5c  body=39  c=0/3 ---
//   callees: FUN_005e16a4, FUN_00705f70, GetDMScriptRoot


/* DWS-native: function QueryMachineResultGetQuery(const resulthandle : Integer) : Integer */

int __stdcall QueryMachineResultGetQuery(int resulthandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,resulthandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_005e16a4(iVar2);
  }
  return iVar2;
}


// --- QueryMachineResultGetResults  @006e6d3c  body=31  c=0/2 ---
//   callees: FUN_00705f70, GetDMScriptRoot


/* DWS-native: function QueryMachineResultGetResults(const resulthandle : Integer) : Integer */

int __stdcall QueryMachineResultGetResults(int resulthandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,resulthandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 4);
  }
  return iVar2;
}


// --- QueryMachineResultGetStyle  @006e7118  body=52  c=0/4 ---
//   callees: FUN_00705f70, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function QueryMachineResultGetStyle(const resulthandle : Integer) : String */

char * __stdcall QueryMachineResultGetStyle(int resulthandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,in_stack_00000008);
  if (iVar2 == 0) {
    resulthandle = (int)_System_LStrClr((char **)resulthandle);
  }
  else {
    _System_LStrAsg((char **)resulthandle,*(char **)(iVar2 + 0x20));
  }
  return (char *)resulthandle;
}


// --- QueryMachineResultGetTable  @006e6ef4  body=52  c=0/4 ---
//   callees: FUN_00705f70, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function QueryMachineResultGetTable(const resulthandle : Integer) : String */

char * __stdcall QueryMachineResultGetTable(int resulthandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,in_stack_00000008);
  if (iVar2 == 0) {
    resulthandle = (int)_System_LStrClr((char **)resulthandle);
  }
  else {
    _System_LStrAsg((char **)resulthandle,*(char **)(iVar2 + 0xc));
  }
  return (char *)resulthandle;
}


// --- QueryMachineResultGetTagFloat  @006e7324  body=42  c=0/2 ---
//   callees: FUN_00705f70, GetDMScriptRoot


/* DWS-native: function QueryMachineResultGetTagFloat(const resulthandle : Integer) : Float */

float __stdcall QueryMachineResultGetTagFloat(int resulthandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  float fVar3;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,resulthandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(iVar2 + 0x38);
  }
  return fVar3;
}


// --- QueryMachineResultGetTagInteger  @006e7288  body=31  c=0/2 ---
//   callees: FUN_00705f70, GetDMScriptRoot


/* DWS-native: function QueryMachineResultGetTagInteger(const resulthandle : Integer) : Integer */

int __stdcall QueryMachineResultGetTagInteger(int resulthandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,resulthandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0x30);
  }
  return iVar2;
}


// --- QueryMachineResultGetTagString  @006e72c8  body=52  c=0/4 ---
//   callees: FUN_00705f70, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function QueryMachineResultGetTagString(const resulthandle : Integer) : String */

char * __stdcall QueryMachineResultGetTagString(int resulthandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,in_stack_00000008);
  if (iVar2 == 0) {
    resulthandle = (int)_System_LStrClr((char **)resulthandle);
  }
  else {
    _System_LStrAsg((char **)resulthandle,*(char **)(iVar2 + 0x34));
  }
  return (char *)resulthandle;
}


// --- QueryMachineResultGetTargetCustomName  @006e7468  body=52  c=0/4 ---
//   callees: FUN_00705f70, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function QueryMachineResultGetTargetCustomName(const resulthandle : Integer) : String
    */

char * __stdcall QueryMachineResultGetTargetCustomName(int resulthandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,in_stack_00000008);
  if (iVar2 == 0) {
    resulthandle = (int)_System_LStrClr((char **)resulthandle);
  }
  else {
    _System_LStrAsg((char **)resulthandle,*(char **)(iVar2 + 0x48));
  }
  return (char *)resulthandle;
}


// --- QueryMachineResultGetTargetDoCollide  @006e7560  body=31  c=0/2 ---
//   callees: FUN_00705f70, GetDMScriptRoot


/* DWS-native: function QueryMachineResultGetTargetDoCollide(const resulthandle : Integer) : Boolean
    */

bool __stdcall QueryMachineResultGetTargetDoCollide(int resulthandle)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_00705f70(pDVar2,resulthandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x54);
  }
  return (bool)uVar1;
}


// --- QueryMachineResultGetTargetDoUncollide  @006e75a0  body=31  c=0/2 ---
//   callees: FUN_00705f70, GetDMScriptRoot


/* DWS-native: function QueryMachineResultGetTargetDoUncollide(const resulthandle : Integer) :
   Boolean */

bool __stdcall QueryMachineResultGetTargetDoUncollide(int resulthandle)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_00705f70(pDVar2,resulthandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x55);
  }
  return (bool)uVar1;
}


// --- QueryMachineResultGetTargetMarkerID  @006e7520  body=31  c=0/2 ---
//   callees: FUN_00705f70, GetDMScriptRoot


/* DWS-native: function QueryMachineResultGetTargetMarkerID(const resulthandle : Integer) : Integer
    */

int __stdcall QueryMachineResultGetTargetMarkerID(int resulthandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,resulthandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0x50);
  }
  return iVar2;
}


// --- QueryMachineResultGetTargetObject  @006e7370  body=52  c=0/4 ---
//   callees: FUN_00705f70, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function QueryMachineResultGetTargetObject(const resulthandle : Integer) : String */

char * __stdcall QueryMachineResultGetTargetObject(int resulthandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,in_stack_00000008);
  if (iVar2 == 0) {
    resulthandle = (int)_System_LStrClr((char **)resulthandle);
  }
  else {
    _System_LStrAsg((char **)resulthandle,*(char **)(iVar2 + 0x3c));
  }
  return (char *)resulthandle;
}


// --- QueryMachineResultGetTargetOnCollide  @006e75e0  body=52  c=0/4 ---
//   callees: FUN_00705f70, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function QueryMachineResultGetTargetOnCollide(const resulthandle : Integer) : String
    */

char * __stdcall QueryMachineResultGetTargetOnCollide(int resulthandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,in_stack_00000008);
  if (iVar2 == 0) {
    resulthandle = (int)_System_LStrClr((char **)resulthandle);
  }
  else {
    _System_LStrAsg((char **)resulthandle,*(char **)(iVar2 + 0x58));
  }
  return (char *)resulthandle;
}


// --- QueryMachineResultGetTargetOnUncollide  @006e763c  body=52  c=0/4 ---
//   callees: FUN_00705f70, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function QueryMachineResultGetTargetOnUncollide(const resulthandle : Integer) :
   String */

char * __stdcall QueryMachineResultGetTargetOnUncollide(int resulthandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,in_stack_00000008);
  if (iVar2 == 0) {
    resulthandle = (int)_System_LStrClr((char **)resulthandle);
  }
  else {
    _System_LStrAsg((char **)resulthandle,*(char **)(iVar2 + 0x5c));
  }
  return (char *)resulthandle;
}


// --- QueryMachineResultGetTargetPlayerName  @006e740c  body=52  c=0/4 ---
//   callees: FUN_00705f70, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function QueryMachineResultGetTargetPlayerName(const resulthandle : Integer) : String
    */

char * __stdcall QueryMachineResultGetTargetPlayerName(int resulthandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,in_stack_00000008);
  if (iVar2 == 0) {
    resulthandle = (int)_System_LStrClr((char **)resulthandle);
  }
  else {
    _System_LStrAsg((char **)resulthandle,*(char **)(iVar2 + 0x44));
  }
  return (char *)resulthandle;
}


// --- QueryMachineResultGetTargetQueryID  @006e74c4  body=52  c=0/4 ---
//   callees: FUN_00705f70, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function QueryMachineResultGetTargetQueryID(const resulthandle : Integer) : String */

char * __stdcall QueryMachineResultGetTargetQueryID(int resulthandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,in_stack_00000008);
  if (iVar2 == 0) {
    resulthandle = (int)_System_LStrClr((char **)resulthandle);
  }
  else {
    _System_LStrAsg((char **)resulthandle,*(char **)(iVar2 + 0x4c));
  }
  return (char *)resulthandle;
}


// --- QueryMachineResultGetTargetUniqID  @006e73cc  body=31  c=0/2 ---
//   callees: FUN_00705f70, GetDMScriptRoot


/* DWS-native: function QueryMachineResultGetTargetUniqID(const resulthandle : Integer) : Integer */

int __stdcall QueryMachineResultGetTargetUniqID(int resulthandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,resulthandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0x40);
  }
  return iVar2;
}


// --- QueryMachineResultGetVisible  @006e7020  body=31  c=0/2 ---
//   callees: FUN_00705f70, GetDMScriptRoot


/* DWS-native: function QueryMachineResultGetVisible(const resulthandle : Integer) : Boolean */

bool __stdcall QueryMachineResultGetVisible(int resulthandle)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_00705f70(pDVar2,resulthandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x15);
  }
  return (bool)uVar1;
}


// --- QueryMachineResultSetDisableQueryID  @006e76cc  body=39  c=0/3 ---
//   callees: FUN_00705f70, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineResultSetDisableQueryID(const resulthandle : Integer; const val
   : String) */

void __stdcall QueryMachineResultSetDisableQueryID(int resulthandle,char *val)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,resulthandle);
  if (iVar2 != 0) {
    _System_LStrAsg((char **)(iVar2 + 0x60),val);
  }
  return;
}


// --- QueryMachineResultSetDisableResultID  @006e7728  body=39  c=0/3 ---
//   callees: FUN_00705f70, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineResultSetDisableResultID(const resulthandle : Integer; const
   val : String) */

void __stdcall QueryMachineResultSetDisableResultID(int resulthandle,char *val)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,resulthandle);
  if (iVar2 != 0) {
    _System_LStrAsg((char **)(iVar2 + 100),val);
  }
  return;
}


// --- QueryMachineResultSetEnable  @006e7000  body=30  c=0/2 ---
//   callees: FUN_00705f70, GetDMScriptRoot


/* DWS-native: procedure QueryMachineResultSetEnable(const resulthandle : Integer; const enable :
   Boolean) */

void __stdcall QueryMachineResultSetEnable(int resulthandle,bool enable)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,resulthandle);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x14) = enable;
  }
  return;
}


// --- QueryMachineResultSetID  @006e6ecc  body=39  c=0/3 ---
//   callees: FUN_00705f70, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineResultSetID(const resulthandle : Integer; const cid : String)
    */

void __stdcall QueryMachineResultSetID(int resulthandle,char *cid)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,resulthandle);
  if (iVar2 != 0) {
    _System_LStrAsg((char **)(iVar2 + 8),cid);
  }
  return;
}


// --- QueryMachineResultSetIcon  @006e70f0  body=39  c=0/3 ---
//   callees: FUN_00705f70, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineResultSetIcon(const resulthandle : Integer; const icon :
   String) */

void __stdcall QueryMachineResultSetIcon(int resulthandle,char *icon)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,resulthandle);
  if (iVar2 != 0) {
    _System_LStrAsg((char **)(iVar2 + 0x1c),icon);
  }
  return;
}


// --- QueryMachineResultSetKey  @006e6fb8  body=39  c=0/3 ---
//   callees: FUN_00705f70, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineResultSetKey(const resulthandle : Integer; const key : String)
    */

void __stdcall QueryMachineResultSetKey(int resulthandle,char *key)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,resulthandle);
  if (iVar2 != 0) {
    _System_LStrAsg((char **)(iVar2 + 0x10),key);
  }
  return;
}


// --- QueryMachineResultSetNextQuery  @006e7094  body=39  c=0/3 ---
//   callees: FUN_00705f70, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineResultSetNextQuery(const resulthandle : Integer; const
   nextQuery : String) */

void __stdcall QueryMachineResultSetNextQuery(int resulthandle,char *nextQuery)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,resulthandle);
  if (iVar2 != 0) {
    _System_LStrAsg((char **)(iVar2 + 0x18),nextQuery);
  }
  return;
}


// --- QueryMachineResultSetNextResultID  @006e7784  body=39  c=0/3 ---
//   callees: FUN_00705f70, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineResultSetNextResultID(const resulthandle : Integer; const val :
   String) */

void __stdcall QueryMachineResultSetNextResultID(int resulthandle,char *val)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,resulthandle);
  if (iVar2 != 0) {
    _System_LStrAsg((char **)(iVar2 + 0x68),val);
  }
  return;
}


// --- QueryMachineResultSetOnCreate  @006e7204  body=39  c=0/3 ---
//   callees: FUN_00705f70, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineResultSetOnCreate(const resulthandle : Integer; const oncreate
   : String) */

void __stdcall QueryMachineResultSetOnCreate(int resulthandle,char *oncreate)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,resulthandle);
  if (iVar2 != 0) {
    _System_LStrAsg((char **)(iVar2 + 0x28),oncreate);
  }
  return;
}


// --- QueryMachineResultSetOnParser  @006e71a8  body=39  c=0/3 ---
//   callees: FUN_00705f70, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineResultSetOnParser(const resulthandle : Integer; const onparser
   : String) */

void __stdcall QueryMachineResultSetOnParser(int resulthandle,char *onparser)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,resulthandle);
  if (iVar2 != 0) {
    _System_LStrAsg((char **)(iVar2 + 0x24),onparser);
  }
  return;
}


// --- QueryMachineResultSetOnSelect  @006e7260  body=39  c=0/3 ---
//   callees: FUN_00705f70, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineResultSetOnSelect(const resulthandle : Integer; const onselect
   : String) */

void __stdcall QueryMachineResultSetOnSelect(int resulthandle,char *onselect)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,resulthandle);
  if (iVar2 != 0) {
    _System_LStrAsg((char **)(iVar2 + 0x2c),onselect);
  }
  return;
}


// --- QueryMachineResultSetStyle  @006e714c  body=39  c=0/3 ---
//   callees: FUN_00705f70, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineResultSetStyle(const resulthandle : Integer; const style :
   String) */

void __stdcall QueryMachineResultSetStyle(int resulthandle,char *style)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,resulthandle);
  if (iVar2 != 0) {
    _System_LStrAsg((char **)(iVar2 + 0x20),style);
  }
  return;
}


// --- QueryMachineResultSetTable  @006e6f28  body=39  c=0/3 ---
//   callees: FUN_00705f70, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineResultSetTable(const resulthandle : Integer; const table :
   String) */

void __stdcall QueryMachineResultSetTable(int resulthandle,char *table)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,resulthandle);
  if (iVar2 != 0) {
    _System_LStrAsg((char **)(iVar2 + 0xc),table);
  }
  return;
}


// --- QueryMachineResultSetTagFloat  @006e7350  body=30  c=0/2 ---
//   callees: FUN_00705f70, GetDMScriptRoot


/* DWS-native: procedure QueryMachineResultSetTagFloat(const resulthandle : Integer; const tagfloat
   : Float) */

void __stdcall QueryMachineResultSetTagFloat(int resulthandle,float tagfloat)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,resulthandle);
  if (iVar2 != 0) {
    *(float *)(iVar2 + 0x38) = tagfloat;
  }
  return;
}


// --- QueryMachineResultSetTagInteger  @006e72a8  body=30  c=0/2 ---
//   callees: FUN_00705f70, GetDMScriptRoot


/* DWS-native: procedure QueryMachineResultSetTagInteger(const resulthandle : Integer; const
   taginteger : Integer) */

void __stdcall QueryMachineResultSetTagInteger(int resulthandle,int taginteger)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,resulthandle);
  if (iVar2 != 0) {
    *(int *)(iVar2 + 0x30) = taginteger;
  }
  return;
}


// --- QueryMachineResultSetTagString  @006e72fc  body=39  c=0/3 ---
//   callees: FUN_00705f70, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineResultSetTagString(const resulthandle : Integer; const
   tagstring : String) */

void __stdcall QueryMachineResultSetTagString(int resulthandle,char *tagstring)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,resulthandle);
  if (iVar2 != 0) {
    _System_LStrAsg((char **)(iVar2 + 0x34),tagstring);
  }
  return;
}


// --- QueryMachineResultSetTargetCustomName  @006e749c  body=39  c=0/3 ---
//   callees: FUN_00705f70, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineResultSetTargetCustomName(const resulthandle : Integer; const
   targetcustomname : String) */

void __stdcall QueryMachineResultSetTargetCustomName(int resulthandle,char *targetcustomname)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,resulthandle);
  if (iVar2 != 0) {
    _System_LStrAsg((char **)(iVar2 + 0x48),targetcustomname);
  }
  return;
}


// --- QueryMachineResultSetTargetDoCollide  @006e7580  body=30  c=0/2 ---
//   callees: FUN_00705f70, GetDMScriptRoot


/* DWS-native: procedure QueryMachineResultSetTargetDoCollide(const resulthandle : Integer; const
   targetdocollide : Boolean) */

void __stdcall QueryMachineResultSetTargetDoCollide(int resulthandle,bool targetdocollide)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,resulthandle);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x54) = targetdocollide;
  }
  return;
}


// --- QueryMachineResultSetTargetDoUncollide  @006e75c0  body=30  c=0/2 ---
//   callees: FUN_00705f70, GetDMScriptRoot


/* DWS-native: procedure QueryMachineResultSetTargetDoUncollide(const resulthandle : Integer; const
   targetdouncollide : Boolean) */

void __stdcall QueryMachineResultSetTargetDoUncollide(int resulthandle,bool targetdouncollide)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,resulthandle);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x55) = targetdouncollide;
  }
  return;
}


// --- QueryMachineResultSetTargetMarkerID  @006e7540  body=30  c=0/2 ---
//   callees: FUN_00705f70, GetDMScriptRoot


/* DWS-native: procedure QueryMachineResultSetTargetMarkerID(const resulthandle : Integer; const
   targetmarkerid : Integer) */

void __stdcall QueryMachineResultSetTargetMarkerID(int resulthandle,int targetmarkerid)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,resulthandle);
  if (iVar2 != 0) {
    *(int *)(iVar2 + 0x50) = targetmarkerid;
  }
  return;
}


// --- QueryMachineResultSetTargetObject  @006e73a4  body=39  c=0/3 ---
//   callees: FUN_00705f70, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineResultSetTargetObject(const resulthandle : Integer; const
   targetobject : String) */

void __stdcall QueryMachineResultSetTargetObject(int resulthandle,char *targetobject)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,resulthandle);
  if (iVar2 != 0) {
    _System_LStrAsg((char **)(iVar2 + 0x3c),targetobject);
  }
  return;
}


// --- QueryMachineResultSetTargetOnCollide  @006e7614  body=39  c=0/3 ---
//   callees: FUN_00705f70, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineResultSetTargetOnCollide(const resulthandle : Integer; const
   targetoncollide : String) */

void __stdcall QueryMachineResultSetTargetOnCollide(int resulthandle,char *targetoncollide)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,resulthandle);
  if (iVar2 != 0) {
    _System_LStrAsg((char **)(iVar2 + 0x58),targetoncollide);
  }
  return;
}


// --- QueryMachineResultSetTargetOnUncollide  @006e7670  body=39  c=0/3 ---
//   callees: FUN_00705f70, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineResultSetTargetOnUncollide(const resulthandle : Integer; const
   targetonuncollide : String) */

void __stdcall QueryMachineResultSetTargetOnUncollide(int resulthandle,char *targetonuncollide)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,resulthandle);
  if (iVar2 != 0) {
    _System_LStrAsg((char **)(iVar2 + 0x5c),targetonuncollide);
  }
  return;
}


// --- QueryMachineResultSetTargetPlayerName  @006e7440  body=39  c=0/3 ---
//   callees: FUN_00705f70, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineResultSetTargetPlayerName(const resulthandle : Integer; const
   targetplayername : String) */

void __stdcall QueryMachineResultSetTargetPlayerName(int resulthandle,char *targetplayername)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,resulthandle);
  if (iVar2 != 0) {
    _System_LStrAsg((char **)(iVar2 + 0x44),targetplayername);
  }
  return;
}


// --- QueryMachineResultSetTargetQueryID  @006e74f8  body=39  c=0/3 ---
//   callees: FUN_00705f70, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineResultSetTargetQueryID(const resulthandle : Integer; const
   targetqueryid : String) */

void __stdcall QueryMachineResultSetTargetQueryID(int resulthandle,char *targetqueryid)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,resulthandle);
  if (iVar2 != 0) {
    _System_LStrAsg((char **)(iVar2 + 0x4c),targetqueryid);
  }
  return;
}


// --- QueryMachineResultSetTargetUniqID  @006e73ec  body=30  c=0/2 ---
//   callees: FUN_00705f70, GetDMScriptRoot


/* DWS-native: procedure QueryMachineResultSetTargetUniqID(const resulthandle : Integer; const
   targetuniqid : Integer) */

void __stdcall QueryMachineResultSetTargetUniqID(int resulthandle,int targetuniqid)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,resulthandle);
  if (iVar2 != 0) {
    *(int *)(iVar2 + 0x40) = targetuniqid;
  }
  return;
}


// --- QueryMachineResultSetVisible  @006e7040  body=30  c=0/2 ---
//   callees: FUN_00705f70, GetDMScriptRoot


/* DWS-native: procedure QueryMachineResultSetVisible(const resulthandle : Integer; const visible :
   Boolean) */

void __stdcall QueryMachineResultSetVisible(int resulthandle,bool visible)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(pDVar1,resulthandle);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x15) = visible;
  }
  return;
}


