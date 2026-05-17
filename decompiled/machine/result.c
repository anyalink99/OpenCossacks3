// =============================================================== //
// Bucket: machine/result
// Functions: 65
// =============================================================== //
//
// Table of contents:
//   QueryMachineResultAssign                                     @ 006e6d84  body=54, callers=0
//   QueryMachineResultDoCreateExecute                            @ 006e6e18  body=29, callers=0
//   QueryMachineResultDoParserExecute                            @ 006e6df8  body=29, callers=0
//   QueryMachineResultDoSelectExecute                            @ 006e6e38  body=29, callers=0
//   QueryMachineResultDoTargetCollideExecute                     @ 006e6e58  body=29, callers=0
//   QueryMachineResultDoTargetUncollideExecute                   @ 006e6e78  body=29, callers=0
//   QueryMachineResultExecuteState                               @ 006e6dbc  body=58, callers=0
//   QueryMachineResultGetCustomParserHandle                      @ 006e77ac  body=31, callers=0
//   QueryMachineResultGetDisableQueryID                          @ 006e7698  body=52, callers=0
//   QueryMachineResultGetDisableResultID                         @ 006e76f4  body=52, callers=0
//   QueryMachineResultGetEnable                                  @ 006e6fe0  body=31, callers=0
//   QueryMachineResultGetID                                      @ 006e6e98  body=52, callers=0
//   QueryMachineResultGetIcon                                    @ 006e70bc  body=52, callers=0
//   QueryMachineResultGetKey                                     @ 006e6f50  body=52, callers=0
//   QueryMachineResultGetKeyValue                                @ 006e6f84  body=51, callers=0
//   QueryMachineResultGetNextQuery                               @ 006e7060  body=52, callers=0
//   QueryMachineResultGetNextResultID                            @ 006e7750  body=52, callers=0
//   QueryMachineResultGetOnCreate                                @ 006e71d0  body=52, callers=0
//   QueryMachineResultGetOnParser                                @ 006e7174  body=52, callers=0
//   QueryMachineResultGetOnSelect                                @ 006e722c  body=52, callers=0
//   QueryMachineResultGetQuery                                   @ 006e6d5c  body=39, callers=0
//   QueryMachineResultGetResults                                 @ 006e6d3c  body=31, callers=0
//   QueryMachineResultGetStyle                                   @ 006e7118  body=52, callers=0
//   QueryMachineResultGetTable                                   @ 006e6ef4  body=52, callers=0
//   QueryMachineResultGetTagFloat                                @ 006e7324  body=42, callers=0
//   QueryMachineResultGetTagInteger                              @ 006e7288  body=31, callers=0
//   QueryMachineResultGetTagString                               @ 006e72c8  body=52, callers=0
//   QueryMachineResultGetTargetCustomName                        @ 006e7468  body=52, callers=0
//   QueryMachineResultGetTargetDoCollide                         @ 006e7560  body=31, callers=0
//   QueryMachineResultGetTargetDoUncollide                       @ 006e75a0  body=31, callers=0
//   QueryMachineResultGetTargetMarkerID                          @ 006e7520  body=31, callers=0
//   QueryMachineResultGetTargetObject                            @ 006e7370  body=52, callers=0
//   QueryMachineResultGetTargetOnCollide                         @ 006e75e0  body=52, callers=0
//   QueryMachineResultGetTargetOnUncollide                       @ 006e763c  body=52, callers=0
//   QueryMachineResultGetTargetPlayerName                        @ 006e740c  body=52, callers=0
//   QueryMachineResultGetTargetQueryID                           @ 006e74c4  body=52, callers=0
//   QueryMachineResultGetTargetUniqID                            @ 006e73cc  body=31, callers=0
//   QueryMachineResultGetVisible                                 @ 006e7020  body=31, callers=0
//   QueryMachineResultSetDisableQueryID                          @ 006e76cc  body=39, callers=0
//   QueryMachineResultSetDisableResultID                         @ 006e7728  body=39, callers=0
//   QueryMachineResultSetEnable                                  @ 006e7000  body=30, callers=0
//   QueryMachineResultSetID                                      @ 006e6ecc  body=39, callers=0
//   QueryMachineResultSetIcon                                    @ 006e70f0  body=39, callers=0
//   QueryMachineResultSetKey                                     @ 006e6fb8  body=39, callers=0
//   QueryMachineResultSetNextQuery                               @ 006e7094  body=39, callers=0
//   QueryMachineResultSetNextResultID                            @ 006e7784  body=39, callers=0
//   QueryMachineResultSetOnCreate                                @ 006e7204  body=39, callers=0
//   QueryMachineResultSetOnParser                                @ 006e71a8  body=39, callers=0
//   QueryMachineResultSetOnSelect                                @ 006e7260  body=39, callers=0
//   QueryMachineResultSetStyle                                   @ 006e714c  body=39, callers=0
//   QueryMachineResultSetTable                                   @ 006e6f28  body=39, callers=0
//   QueryMachineResultSetTagFloat                                @ 006e7350  body=30, callers=0
//   QueryMachineResultSetTagInteger                              @ 006e72a8  body=30, callers=0
//   QueryMachineResultSetTagString                               @ 006e72fc  body=39, callers=0
//   QueryMachineResultSetTargetCustomName                        @ 006e749c  body=39, callers=0
//   QueryMachineResultSetTargetDoCollide                         @ 006e7580  body=30, callers=0
//   QueryMachineResultSetTargetDoUncollide                       @ 006e75c0  body=30, callers=0
//   QueryMachineResultSetTargetMarkerID                          @ 006e7540  body=30, callers=0
//   QueryMachineResultSetTargetObject                            @ 006e73a4  body=39, callers=0
//   QueryMachineResultSetTargetOnCollide                         @ 006e7614  body=39, callers=0
//   QueryMachineResultSetTargetOnUncollide                       @ 006e7670  body=39, callers=0
//   QueryMachineResultSetTargetPlayerName                        @ 006e7440  body=39, callers=0
//   QueryMachineResultSetTargetQueryID                           @ 006e74f8  body=39, callers=0
//   QueryMachineResultSetTargetUniqID                            @ 006e73ec  body=30, callers=0
//   QueryMachineResultSetVisible                                 @ 006e7040  body=30, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006e6d84
// name:      QueryMachineResultAssign
// signature: DWS-native: procedure QueryMachineResultAssign(const resulthandle, sourceresulthandle : Integer)
// body_size: 54
// callers (0): (none)
// callees (3): FUN_005e0ba4, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineResultAssign(const resulthandle, sourceresulthandle : Integer)
    */

void __stdcall QueryMachineResultAssign(int resulthandle,int sourceresulthandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,resulthandle);
  uVar1 = GetDMScriptRoot();
  iVar3 = FUN_00705f70(uVar1,sourceresulthandle);
  if ((iVar2 != 0) && (iVar3 != 0)) {
    FUN_005e0ba4(iVar2,iVar3);
  }
  return;
}


// ====================================================================== //
// addr:      006e6e18
// name:      QueryMachineResultDoCreateExecute
// signature: DWS-native: procedure QueryMachineResultDoCreateExecute(const resulthandle : Integer)
// body_size: 29
// callers (0): (none)
// callees (3): FUN_005e1730, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineResultDoCreateExecute(const resulthandle : Integer) */

void __stdcall QueryMachineResultDoCreateExecute(int resulthandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,resulthandle);
  if (iVar2 != 0) {
    FUN_005e1730();
  }
  return;
}


// ====================================================================== //
// addr:      006e6df8
// name:      QueryMachineResultDoParserExecute
// signature: DWS-native: procedure QueryMachineResultDoParserExecute(const resulthandle : Integer)
// body_size: 29
// callers (0): (none)
// callees (3): FUN_005e1718, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineResultDoParserExecute(const resulthandle : Integer) */

void __stdcall QueryMachineResultDoParserExecute(int resulthandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,resulthandle);
  if (iVar2 != 0) {
    FUN_005e1718();
  }
  return;
}


// ====================================================================== //
// addr:      006e6e38
// name:      QueryMachineResultDoSelectExecute
// signature: DWS-native: procedure QueryMachineResultDoSelectExecute(const resulthandle : Integer)
// body_size: 29
// callers (0): (none)
// callees (3): FUN_005e1748, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineResultDoSelectExecute(const resulthandle : Integer) */

void __stdcall QueryMachineResultDoSelectExecute(int resulthandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,resulthandle);
  if (iVar2 != 0) {
    FUN_005e1748();
  }
  return;
}


// ====================================================================== //
// addr:      006e6e58
// name:      QueryMachineResultDoTargetCollideExecute
// signature: DWS-native: procedure QueryMachineResultDoTargetCollideExecute(const resulthandle : Integer)
// body_size: 29
// callers (0): (none)
// callees (3): FUN_005e1760, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineResultDoTargetCollideExecute(const resulthandle : Integer) */

void __stdcall QueryMachineResultDoTargetCollideExecute(int resulthandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,resulthandle);
  if (iVar2 != 0) {
    FUN_005e1760();
  }
  return;
}


// ====================================================================== //
// addr:      006e6e78
// name:      QueryMachineResultDoTargetUncollideExecute
// signature: DWS-native: procedure QueryMachineResultDoTargetUncollideExecute(const resulthandle : Integer)
// body_size: 29
// callers (0): (none)
// callees (3): FUN_005e1778, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineResultDoTargetUncollideExecute(const resulthandle : Integer) */

void __stdcall QueryMachineResultDoTargetUncollideExecute(int resulthandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,resulthandle);
  if (iVar2 != 0) {
    FUN_005e1778();
  }
  return;
}


// ====================================================================== //
// addr:      006e6dbc
// name:      QueryMachineResultExecuteState
// signature: DWS-native: procedure QueryMachineResultExecuteState(const resulthandle : Integer; const state : String; const execevent : String)
// body_size: 58
// callers (0): (none)
// callees (4): FUN_005e16f4, FUN_00705f70, FUN_00895358, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineResultExecuteState(const resulthandle : Integer; const state :
   String; const execevent : String) */

void __stdcall QueryMachineResultExecuteState(int resulthandle,char *state,char *execevent)

{
  undefined4 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar1 = FUN_00895358(PTR_PTR_008fcb94,7,execevent,0);
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00705f70(uVar2,resulthandle);
  if (iVar3 != 0) {
    FUN_005e16f4(iVar3,state,uVar1);
  }
  return;
}


// ====================================================================== //
// addr:      006e77ac
// name:      QueryMachineResultGetCustomParserHandle
// signature: DWS-native: function QueryMachineResultGetCustomParserHandle(const resulthandle : Integer) : Integer
// body_size: 31
// callers (0): (none)
// callees (2): FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineResultGetCustomParserHandle(const resulthandle : Integer) :
   Integer */

int __stdcall QueryMachineResultGetCustomParserHandle(int resulthandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,resulthandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0x6c);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006e7698
// name:      QueryMachineResultGetDisableQueryID
// signature: DWS-native: function QueryMachineResultGetDisableQueryID(const resulthandle : Integer) : String
// body_size: 52
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineResultGetDisableQueryID(const resulthandle : Integer) : String
    */

char * __stdcall QueryMachineResultGetDisableQueryID(int resulthandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(resulthandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(resulthandle,*(undefined4 *)(iVar2 + 0x60));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006e76f4
// name:      QueryMachineResultGetDisableResultID
// signature: DWS-native: function QueryMachineResultGetDisableResultID(const resulthandle : Integer) : String
// body_size: 52
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineResultGetDisableResultID(const resulthandle : Integer) : String
    */

char * __stdcall QueryMachineResultGetDisableResultID(int resulthandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(resulthandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(resulthandle,*(undefined4 *)(iVar2 + 100));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006e6fe0
// name:      QueryMachineResultGetEnable
// signature: DWS-native: function QueryMachineResultGetEnable(const resulthandle : Integer) : Boolean
// body_size: 31
// callers (0): (none)
// callees (2): FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineResultGetEnable(const resulthandle : Integer) : Boolean */

bool __stdcall QueryMachineResultGetEnable(int resulthandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00705f70(uVar2,resulthandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x14);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006e6e98
// name:      QueryMachineResultGetID
// signature: DWS-native: function QueryMachineResultGetID(const resulthandle : Integer) : String
// body_size: 52
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineResultGetID(const resulthandle : Integer) : String */

char * __stdcall QueryMachineResultGetID(int resulthandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(resulthandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(resulthandle,*(undefined4 *)(iVar2 + 8));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006e70bc
// name:      QueryMachineResultGetIcon
// signature: DWS-native: function QueryMachineResultGetIcon(const resulthandle : Integer) : String
// body_size: 52
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineResultGetIcon(const resulthandle : Integer) : String */

char * __stdcall QueryMachineResultGetIcon(int resulthandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(resulthandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(resulthandle,*(undefined4 *)(iVar2 + 0x1c));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006e6f50
// name:      QueryMachineResultGetKey
// signature: DWS-native: function QueryMachineResultGetKey(const resulthandle : Integer) : String
// body_size: 52
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineResultGetKey(const resulthandle : Integer) : String */

char * __stdcall QueryMachineResultGetKey(int resulthandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(resulthandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(resulthandle,*(undefined4 *)(iVar2 + 0x10));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006e6f84
// name:      QueryMachineResultGetKeyValue
// signature: DWS-native: function QueryMachineResultGetKeyValue(const resulthandle : Integer) : String
// body_size: 51
// callers (0): (none)
// callees (4): FUN_00405400, FUN_005e16b4, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineResultGetKeyValue(const resulthandle : Integer) : String */

char * __stdcall QueryMachineResultGetKeyValue(int resulthandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(resulthandle);
  }
  else {
    pcVar3 = (char *)FUN_005e16b4(iVar2,resulthandle);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006e7060
// name:      QueryMachineResultGetNextQuery
// signature: DWS-native: function QueryMachineResultGetNextQuery(const resulthandle : Integer) : String
// body_size: 52
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineResultGetNextQuery(const resulthandle : Integer) : String */

char * __stdcall QueryMachineResultGetNextQuery(int resulthandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(resulthandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(resulthandle,*(undefined4 *)(iVar2 + 0x18));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006e7750
// name:      QueryMachineResultGetNextResultID
// signature: DWS-native: function QueryMachineResultGetNextResultID(const resulthandle : Integer) : String
// body_size: 52
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineResultGetNextResultID(const resulthandle : Integer) : String */

char * __stdcall QueryMachineResultGetNextResultID(int resulthandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(resulthandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(resulthandle,*(undefined4 *)(iVar2 + 0x68));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006e71d0
// name:      QueryMachineResultGetOnCreate
// signature: DWS-native: function QueryMachineResultGetOnCreate(const resulthandle : Integer) : String
// body_size: 52
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineResultGetOnCreate(const resulthandle : Integer) : String */

char * __stdcall QueryMachineResultGetOnCreate(int resulthandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(resulthandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(resulthandle,*(undefined4 *)(iVar2 + 0x28));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006e7174
// name:      QueryMachineResultGetOnParser
// signature: DWS-native: function QueryMachineResultGetOnParser(const resulthandle : Integer) : String
// body_size: 52
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineResultGetOnParser(const resulthandle : Integer) : String */

char * __stdcall QueryMachineResultGetOnParser(int resulthandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(resulthandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(resulthandle,*(undefined4 *)(iVar2 + 0x24));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006e722c
// name:      QueryMachineResultGetOnSelect
// signature: DWS-native: function QueryMachineResultGetOnSelect(const resulthandle : Integer) : String
// body_size: 52
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineResultGetOnSelect(const resulthandle : Integer) : String */

char * __stdcall QueryMachineResultGetOnSelect(int resulthandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(resulthandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(resulthandle,*(undefined4 *)(iVar2 + 0x2c));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006e6d5c
// name:      QueryMachineResultGetQuery
// signature: DWS-native: function QueryMachineResultGetQuery(const resulthandle : Integer) : Integer
// body_size: 39
// callers (0): (none)
// callees (3): FUN_005e16a4, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineResultGetQuery(const resulthandle : Integer) : Integer */

int __stdcall QueryMachineResultGetQuery(int resulthandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,resulthandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_005e16a4(iVar2);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006e6d3c
// name:      QueryMachineResultGetResults
// signature: DWS-native: function QueryMachineResultGetResults(const resulthandle : Integer) : Integer
// body_size: 31
// callers (0): (none)
// callees (2): FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineResultGetResults(const resulthandle : Integer) : Integer */

int __stdcall QueryMachineResultGetResults(int resulthandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,resulthandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 4);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006e7118
// name:      QueryMachineResultGetStyle
// signature: DWS-native: function QueryMachineResultGetStyle(const resulthandle : Integer) : String
// body_size: 52
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineResultGetStyle(const resulthandle : Integer) : String */

char * __stdcall QueryMachineResultGetStyle(int resulthandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(resulthandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(resulthandle,*(undefined4 *)(iVar2 + 0x20));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006e6ef4
// name:      QueryMachineResultGetTable
// signature: DWS-native: function QueryMachineResultGetTable(const resulthandle : Integer) : String
// body_size: 52
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineResultGetTable(const resulthandle : Integer) : String */

char * __stdcall QueryMachineResultGetTable(int resulthandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(resulthandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(resulthandle,*(undefined4 *)(iVar2 + 0xc));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006e7324
// name:      QueryMachineResultGetTagFloat
// signature: DWS-native: function QueryMachineResultGetTagFloat(const resulthandle : Integer) : Float
// body_size: 42
// callers (0): (none)
// callees (2): FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineResultGetTagFloat(const resulthandle : Integer) : Float */

float __stdcall QueryMachineResultGetTagFloat(int resulthandle)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,resulthandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(iVar2 + 0x38);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      006e7288
// name:      QueryMachineResultGetTagInteger
// signature: DWS-native: function QueryMachineResultGetTagInteger(const resulthandle : Integer) : Integer
// body_size: 31
// callers (0): (none)
// callees (2): FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineResultGetTagInteger(const resulthandle : Integer) : Integer */

int __stdcall QueryMachineResultGetTagInteger(int resulthandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,resulthandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0x30);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006e72c8
// name:      QueryMachineResultGetTagString
// signature: DWS-native: function QueryMachineResultGetTagString(const resulthandle : Integer) : String
// body_size: 52
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineResultGetTagString(const resulthandle : Integer) : String */

char * __stdcall QueryMachineResultGetTagString(int resulthandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(resulthandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(resulthandle,*(undefined4 *)(iVar2 + 0x34));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006e7468
// name:      QueryMachineResultGetTargetCustomName
// signature: DWS-native: function QueryMachineResultGetTargetCustomName(const resulthandle : Integer) : String
// body_size: 52
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineResultGetTargetCustomName(const resulthandle : Integer) : String
    */

char * __stdcall QueryMachineResultGetTargetCustomName(int resulthandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(resulthandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(resulthandle,*(undefined4 *)(iVar2 + 0x48));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006e7560
// name:      QueryMachineResultGetTargetDoCollide
// signature: DWS-native: function QueryMachineResultGetTargetDoCollide(const resulthandle : Integer) : Boolean
// body_size: 31
// callers (0): (none)
// callees (2): FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineResultGetTargetDoCollide(const resulthandle : Integer) : Boolean
    */

bool __stdcall QueryMachineResultGetTargetDoCollide(int resulthandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00705f70(uVar2,resulthandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x54);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006e75a0
// name:      QueryMachineResultGetTargetDoUncollide
// signature: DWS-native: function QueryMachineResultGetTargetDoUncollide(const resulthandle : Integer) : Boolean
// body_size: 31
// callers (0): (none)
// callees (2): FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineResultGetTargetDoUncollide(const resulthandle : Integer) :
   Boolean */

bool __stdcall QueryMachineResultGetTargetDoUncollide(int resulthandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00705f70(uVar2,resulthandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x55);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006e7520
// name:      QueryMachineResultGetTargetMarkerID
// signature: DWS-native: function QueryMachineResultGetTargetMarkerID(const resulthandle : Integer) : Integer
// body_size: 31
// callers (0): (none)
// callees (2): FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineResultGetTargetMarkerID(const resulthandle : Integer) : Integer
    */

int __stdcall QueryMachineResultGetTargetMarkerID(int resulthandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,resulthandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0x50);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006e7370
// name:      QueryMachineResultGetTargetObject
// signature: DWS-native: function QueryMachineResultGetTargetObject(const resulthandle : Integer) : String
// body_size: 52
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineResultGetTargetObject(const resulthandle : Integer) : String */

char * __stdcall QueryMachineResultGetTargetObject(int resulthandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(resulthandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(resulthandle,*(undefined4 *)(iVar2 + 0x3c));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006e75e0
// name:      QueryMachineResultGetTargetOnCollide
// signature: DWS-native: function QueryMachineResultGetTargetOnCollide(const resulthandle : Integer) : String
// body_size: 52
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineResultGetTargetOnCollide(const resulthandle : Integer) : String
    */

char * __stdcall QueryMachineResultGetTargetOnCollide(int resulthandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(resulthandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(resulthandle,*(undefined4 *)(iVar2 + 0x58));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006e763c
// name:      QueryMachineResultGetTargetOnUncollide
// signature: DWS-native: function QueryMachineResultGetTargetOnUncollide(const resulthandle : Integer) : String
// body_size: 52
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineResultGetTargetOnUncollide(const resulthandle : Integer) :
   String */

char * __stdcall QueryMachineResultGetTargetOnUncollide(int resulthandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(resulthandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(resulthandle,*(undefined4 *)(iVar2 + 0x5c));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006e740c
// name:      QueryMachineResultGetTargetPlayerName
// signature: DWS-native: function QueryMachineResultGetTargetPlayerName(const resulthandle : Integer) : String
// body_size: 52
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineResultGetTargetPlayerName(const resulthandle : Integer) : String
    */

char * __stdcall QueryMachineResultGetTargetPlayerName(int resulthandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(resulthandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(resulthandle,*(undefined4 *)(iVar2 + 0x44));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006e74c4
// name:      QueryMachineResultGetTargetQueryID
// signature: DWS-native: function QueryMachineResultGetTargetQueryID(const resulthandle : Integer) : String
// body_size: 52
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineResultGetTargetQueryID(const resulthandle : Integer) : String */

char * __stdcall QueryMachineResultGetTargetQueryID(int resulthandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(resulthandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(resulthandle,*(undefined4 *)(iVar2 + 0x4c));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006e73cc
// name:      QueryMachineResultGetTargetUniqID
// signature: DWS-native: function QueryMachineResultGetTargetUniqID(const resulthandle : Integer) : Integer
// body_size: 31
// callers (0): (none)
// callees (2): FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineResultGetTargetUniqID(const resulthandle : Integer) : Integer */

int __stdcall QueryMachineResultGetTargetUniqID(int resulthandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,resulthandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0x40);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006e7020
// name:      QueryMachineResultGetVisible
// signature: DWS-native: function QueryMachineResultGetVisible(const resulthandle : Integer) : Boolean
// body_size: 31
// callers (0): (none)
// callees (2): FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineResultGetVisible(const resulthandle : Integer) : Boolean */

bool __stdcall QueryMachineResultGetVisible(int resulthandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00705f70(uVar2,resulthandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x15);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006e76cc
// name:      QueryMachineResultSetDisableQueryID
// signature: DWS-native: procedure QueryMachineResultSetDisableQueryID(const resulthandle : Integer; const val : String)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineResultSetDisableQueryID(const resulthandle : Integer; const val
   : String) */

void __stdcall QueryMachineResultSetDisableQueryID(int resulthandle,char *val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,resulthandle);
  if (iVar2 != 0) {
    FUN_00405454(iVar2 + 0x60,val);
  }
  return;
}


// ====================================================================== //
// addr:      006e7728
// name:      QueryMachineResultSetDisableResultID
// signature: DWS-native: procedure QueryMachineResultSetDisableResultID(const resulthandle : Integer; const val : String)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineResultSetDisableResultID(const resulthandle : Integer; const
   val : String) */

void __stdcall QueryMachineResultSetDisableResultID(int resulthandle,char *val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,resulthandle);
  if (iVar2 != 0) {
    FUN_00405454(iVar2 + 100,val);
  }
  return;
}


// ====================================================================== //
// addr:      006e7000
// name:      QueryMachineResultSetEnable
// signature: DWS-native: procedure QueryMachineResultSetEnable(const resulthandle : Integer; const enable : Boolean)
// body_size: 30
// callers (0): (none)
// callees (2): FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineResultSetEnable(const resulthandle : Integer; const enable :
   Boolean) */

void __stdcall QueryMachineResultSetEnable(int resulthandle,bool enable)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,resulthandle);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x14) = enable;
  }
  return;
}


// ====================================================================== //
// addr:      006e6ecc
// name:      QueryMachineResultSetID
// signature: DWS-native: procedure QueryMachineResultSetID(const resulthandle : Integer; const cid : String)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineResultSetID(const resulthandle : Integer; const cid : String)
    */

void __stdcall QueryMachineResultSetID(int resulthandle,char *cid)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,resulthandle);
  if (iVar2 != 0) {
    FUN_00405454(iVar2 + 8,cid);
  }
  return;
}


// ====================================================================== //
// addr:      006e70f0
// name:      QueryMachineResultSetIcon
// signature: DWS-native: procedure QueryMachineResultSetIcon(const resulthandle : Integer; const icon : String)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineResultSetIcon(const resulthandle : Integer; const icon :
   String) */

void __stdcall QueryMachineResultSetIcon(int resulthandle,char *icon)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,resulthandle);
  if (iVar2 != 0) {
    FUN_00405454(iVar2 + 0x1c,icon);
  }
  return;
}


// ====================================================================== //
// addr:      006e6fb8
// name:      QueryMachineResultSetKey
// signature: DWS-native: procedure QueryMachineResultSetKey(const resulthandle : Integer; const key : String)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineResultSetKey(const resulthandle : Integer; const key : String)
    */

void __stdcall QueryMachineResultSetKey(int resulthandle,char *key)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,resulthandle);
  if (iVar2 != 0) {
    FUN_00405454(iVar2 + 0x10,key);
  }
  return;
}


// ====================================================================== //
// addr:      006e7094
// name:      QueryMachineResultSetNextQuery
// signature: DWS-native: procedure QueryMachineResultSetNextQuery(const resulthandle : Integer; const nextQuery : String)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineResultSetNextQuery(const resulthandle : Integer; const
   nextQuery : String) */

void __stdcall QueryMachineResultSetNextQuery(int resulthandle,char *nextQuery)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,resulthandle);
  if (iVar2 != 0) {
    FUN_00405454(iVar2 + 0x18,nextQuery);
  }
  return;
}


// ====================================================================== //
// addr:      006e7784
// name:      QueryMachineResultSetNextResultID
// signature: DWS-native: procedure QueryMachineResultSetNextResultID(const resulthandle : Integer; const val : String)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineResultSetNextResultID(const resulthandle : Integer; const val :
   String) */

void __stdcall QueryMachineResultSetNextResultID(int resulthandle,char *val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,resulthandle);
  if (iVar2 != 0) {
    FUN_00405454(iVar2 + 0x68,val);
  }
  return;
}


// ====================================================================== //
// addr:      006e7204
// name:      QueryMachineResultSetOnCreate
// signature: DWS-native: procedure QueryMachineResultSetOnCreate(const resulthandle : Integer; const oncreate : String)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineResultSetOnCreate(const resulthandle : Integer; const oncreate
   : String) */

void __stdcall QueryMachineResultSetOnCreate(int resulthandle,char *oncreate)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,resulthandle);
  if (iVar2 != 0) {
    FUN_00405454(iVar2 + 0x28,oncreate);
  }
  return;
}


// ====================================================================== //
// addr:      006e71a8
// name:      QueryMachineResultSetOnParser
// signature: DWS-native: procedure QueryMachineResultSetOnParser(const resulthandle : Integer; const onparser : String)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineResultSetOnParser(const resulthandle : Integer; const onparser
   : String) */

void __stdcall QueryMachineResultSetOnParser(int resulthandle,char *onparser)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,resulthandle);
  if (iVar2 != 0) {
    FUN_00405454(iVar2 + 0x24,onparser);
  }
  return;
}


// ====================================================================== //
// addr:      006e7260
// name:      QueryMachineResultSetOnSelect
// signature: DWS-native: procedure QueryMachineResultSetOnSelect(const resulthandle : Integer; const onselect : String)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineResultSetOnSelect(const resulthandle : Integer; const onselect
   : String) */

void __stdcall QueryMachineResultSetOnSelect(int resulthandle,char *onselect)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,resulthandle);
  if (iVar2 != 0) {
    FUN_00405454(iVar2 + 0x2c,onselect);
  }
  return;
}


// ====================================================================== //
// addr:      006e714c
// name:      QueryMachineResultSetStyle
// signature: DWS-native: procedure QueryMachineResultSetStyle(const resulthandle : Integer; const style : String)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineResultSetStyle(const resulthandle : Integer; const style :
   String) */

void __stdcall QueryMachineResultSetStyle(int resulthandle,char *style)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,resulthandle);
  if (iVar2 != 0) {
    FUN_00405454(iVar2 + 0x20,style);
  }
  return;
}


// ====================================================================== //
// addr:      006e6f28
// name:      QueryMachineResultSetTable
// signature: DWS-native: procedure QueryMachineResultSetTable(const resulthandle : Integer; const table : String)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineResultSetTable(const resulthandle : Integer; const table :
   String) */

void __stdcall QueryMachineResultSetTable(int resulthandle,char *table)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,resulthandle);
  if (iVar2 != 0) {
    FUN_00405454(iVar2 + 0xc,table);
  }
  return;
}


// ====================================================================== //
// addr:      006e7350
// name:      QueryMachineResultSetTagFloat
// signature: DWS-native: procedure QueryMachineResultSetTagFloat(const resulthandle : Integer; const tagfloat : Float)
// body_size: 30
// callers (0): (none)
// callees (2): FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineResultSetTagFloat(const resulthandle : Integer; const tagfloat
   : Float) */

void __stdcall QueryMachineResultSetTagFloat(int resulthandle,float tagfloat)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,resulthandle);
  if (iVar2 != 0) {
    *(float *)(iVar2 + 0x38) = tagfloat;
  }
  return;
}


// ====================================================================== //
// addr:      006e72a8
// name:      QueryMachineResultSetTagInteger
// signature: DWS-native: procedure QueryMachineResultSetTagInteger(const resulthandle : Integer; const taginteger : Integer)
// body_size: 30
// callers (0): (none)
// callees (2): FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineResultSetTagInteger(const resulthandle : Integer; const
   taginteger : Integer) */

void __stdcall QueryMachineResultSetTagInteger(int resulthandle,int taginteger)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,resulthandle);
  if (iVar2 != 0) {
    *(int *)(iVar2 + 0x30) = taginteger;
  }
  return;
}


// ====================================================================== //
// addr:      006e72fc
// name:      QueryMachineResultSetTagString
// signature: DWS-native: procedure QueryMachineResultSetTagString(const resulthandle : Integer; const tagstring : String)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineResultSetTagString(const resulthandle : Integer; const
   tagstring : String) */

void __stdcall QueryMachineResultSetTagString(int resulthandle,char *tagstring)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,resulthandle);
  if (iVar2 != 0) {
    FUN_00405454(iVar2 + 0x34,tagstring);
  }
  return;
}


// ====================================================================== //
// addr:      006e749c
// name:      QueryMachineResultSetTargetCustomName
// signature: DWS-native: procedure QueryMachineResultSetTargetCustomName(const resulthandle : Integer; const targetcustomname : String)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineResultSetTargetCustomName(const resulthandle : Integer; const
   targetcustomname : String) */

void __stdcall QueryMachineResultSetTargetCustomName(int resulthandle,char *targetcustomname)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,resulthandle);
  if (iVar2 != 0) {
    FUN_00405454(iVar2 + 0x48,targetcustomname);
  }
  return;
}


// ====================================================================== //
// addr:      006e7580
// name:      QueryMachineResultSetTargetDoCollide
// signature: DWS-native: procedure QueryMachineResultSetTargetDoCollide(const resulthandle : Integer; const targetdocollide : Boolean)
// body_size: 30
// callers (0): (none)
// callees (2): FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineResultSetTargetDoCollide(const resulthandle : Integer; const
   targetdocollide : Boolean) */

void __stdcall QueryMachineResultSetTargetDoCollide(int resulthandle,bool targetdocollide)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,resulthandle);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x54) = targetdocollide;
  }
  return;
}


// ====================================================================== //
// addr:      006e75c0
// name:      QueryMachineResultSetTargetDoUncollide
// signature: DWS-native: procedure QueryMachineResultSetTargetDoUncollide(const resulthandle : Integer; const targetdouncollide : Boolean)
// body_size: 30
// callers (0): (none)
// callees (2): FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineResultSetTargetDoUncollide(const resulthandle : Integer; const
   targetdouncollide : Boolean) */

void __stdcall QueryMachineResultSetTargetDoUncollide(int resulthandle,bool targetdouncollide)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,resulthandle);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x55) = targetdouncollide;
  }
  return;
}


// ====================================================================== //
// addr:      006e7540
// name:      QueryMachineResultSetTargetMarkerID
// signature: DWS-native: procedure QueryMachineResultSetTargetMarkerID(const resulthandle : Integer; const targetmarkerid : Integer)
// body_size: 30
// callers (0): (none)
// callees (2): FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineResultSetTargetMarkerID(const resulthandle : Integer; const
   targetmarkerid : Integer) */

void __stdcall QueryMachineResultSetTargetMarkerID(int resulthandle,int targetmarkerid)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,resulthandle);
  if (iVar2 != 0) {
    *(int *)(iVar2 + 0x50) = targetmarkerid;
  }
  return;
}


// ====================================================================== //
// addr:      006e73a4
// name:      QueryMachineResultSetTargetObject
// signature: DWS-native: procedure QueryMachineResultSetTargetObject(const resulthandle : Integer; const targetobject : String)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineResultSetTargetObject(const resulthandle : Integer; const
   targetobject : String) */

void __stdcall QueryMachineResultSetTargetObject(int resulthandle,char *targetobject)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,resulthandle);
  if (iVar2 != 0) {
    FUN_00405454(iVar2 + 0x3c,targetobject);
  }
  return;
}


// ====================================================================== //
// addr:      006e7614
// name:      QueryMachineResultSetTargetOnCollide
// signature: DWS-native: procedure QueryMachineResultSetTargetOnCollide(const resulthandle : Integer; const targetoncollide : String)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineResultSetTargetOnCollide(const resulthandle : Integer; const
   targetoncollide : String) */

void __stdcall QueryMachineResultSetTargetOnCollide(int resulthandle,char *targetoncollide)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,resulthandle);
  if (iVar2 != 0) {
    FUN_00405454(iVar2 + 0x58,targetoncollide);
  }
  return;
}


// ====================================================================== //
// addr:      006e7670
// name:      QueryMachineResultSetTargetOnUncollide
// signature: DWS-native: procedure QueryMachineResultSetTargetOnUncollide(const resulthandle : Integer; const targetonuncollide : String)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineResultSetTargetOnUncollide(const resulthandle : Integer; const
   targetonuncollide : String) */

void __stdcall QueryMachineResultSetTargetOnUncollide(int resulthandle,char *targetonuncollide)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,resulthandle);
  if (iVar2 != 0) {
    FUN_00405454(iVar2 + 0x5c,targetonuncollide);
  }
  return;
}


// ====================================================================== //
// addr:      006e7440
// name:      QueryMachineResultSetTargetPlayerName
// signature: DWS-native: procedure QueryMachineResultSetTargetPlayerName(const resulthandle : Integer; const targetplayername : String)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineResultSetTargetPlayerName(const resulthandle : Integer; const
   targetplayername : String) */

void __stdcall QueryMachineResultSetTargetPlayerName(int resulthandle,char *targetplayername)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,resulthandle);
  if (iVar2 != 0) {
    FUN_00405454(iVar2 + 0x44,targetplayername);
  }
  return;
}


// ====================================================================== //
// addr:      006e74f8
// name:      QueryMachineResultSetTargetQueryID
// signature: DWS-native: procedure QueryMachineResultSetTargetQueryID(const resulthandle : Integer; const targetqueryid : String)
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineResultSetTargetQueryID(const resulthandle : Integer; const
   targetqueryid : String) */

void __stdcall QueryMachineResultSetTargetQueryID(int resulthandle,char *targetqueryid)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,resulthandle);
  if (iVar2 != 0) {
    FUN_00405454(iVar2 + 0x4c,targetqueryid);
  }
  return;
}


// ====================================================================== //
// addr:      006e73ec
// name:      QueryMachineResultSetTargetUniqID
// signature: DWS-native: procedure QueryMachineResultSetTargetUniqID(const resulthandle : Integer; const targetuniqid : Integer)
// body_size: 30
// callers (0): (none)
// callees (2): FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineResultSetTargetUniqID(const resulthandle : Integer; const
   targetuniqid : Integer) */

void __stdcall QueryMachineResultSetTargetUniqID(int resulthandle,int targetuniqid)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,resulthandle);
  if (iVar2 != 0) {
    *(int *)(iVar2 + 0x40) = targetuniqid;
  }
  return;
}


// ====================================================================== //
// addr:      006e7040
// name:      QueryMachineResultSetVisible
// signature: DWS-native: procedure QueryMachineResultSetVisible(const resulthandle : Integer; const visible : Boolean)
// body_size: 30
// callers (0): (none)
// callees (2): FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineResultSetVisible(const resulthandle : Integer; const visible :
   Boolean) */

void __stdcall QueryMachineResultSetVisible(int resulthandle,bool visible)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f70(uVar1,resulthandle);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x15) = visible;
  }
  return;
}


