// =============================================================== //
// Bucket: machine/results
// Functions: 13
// =============================================================== //
//
// Table of contents:
//   QueryMachineResultsAdd                                       @ 006e6b60  body=39, callers=0
//   QueryMachineResultsAssign                                    @ 006e6b28  body=54, callers=0
//   QueryMachineResultsClear                                     @ 006e6c34  body=29, callers=0
//   QueryMachineResultsCount                                     @ 006e6c10  body=33, callers=0
//   QueryMachineResultsDelete                                    @ 006e6b88  body=32, callers=0
//   QueryMachineResultsGetByID                                   @ 006e6ce4  body=42, callers=0
//   QueryMachineResultsGetByIndex                                @ 006e6cb8  body=42, callers=0
//   QueryMachineResultsGetOrAddByID                              @ 006e6d10  body=42, callers=0
//   QueryMachineResultsGetQuery                                  @ 006e6b08  body=31, callers=0
//   QueryMachineResultsIndexOfByHandle                           @ 006e6c54  body=59, callers=0
//   QueryMachineResultsIndexOfByID                               @ 006e6c90  body=37, callers=0
//   QueryMachineResultsInsert                                    @ 006e6ba8  body=42, callers=0
//   QueryMachineResultsRemove                                    @ 006e6bd4  body=59, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006e6b60
// name:      QueryMachineResultsAdd
// signature: DWS-native: function QueryMachineResultsAdd(const resultshandle : Integer) : Integer
// body_size: 39
// callers (0): (none)
// callees (3): FUN_005e184c, FUN_00705ee0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineResultsAdd(const resultshandle : Integer) : Integer */

int __stdcall QueryMachineResultsAdd(int resultshandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705ee0(uVar1,resultshandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_005e184c(iVar2);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006e6b28
// name:      QueryMachineResultsAssign
// signature: DWS-native: procedure QueryMachineResultsAssign(const resultshandle, sourceresultshandle : Integer)
// body_size: 54
// callers (0): (none)
// callees (3): FUN_005e1808, FUN_00705ee0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineResultsAssign(const resultshandle, sourceresultshandle :
   Integer) */

void __stdcall QueryMachineResultsAssign(int resultshandle,int sourceresultshandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705ee0(uVar1,resultshandle);
  uVar1 = GetDMScriptRoot();
  iVar3 = FUN_00705ee0(uVar1,sourceresultshandle);
  if ((iVar2 != 0) && (iVar3 != 0)) {
    FUN_005e1808(iVar2,iVar3);
  }
  return;
}


// ====================================================================== //
// addr:      006e6c34
// name:      QueryMachineResultsClear
// signature: DWS-native: procedure QueryMachineResultsClear(const resultshandle : Integer)
// body_size: 29
// callers (0): (none)
// callees (3): FUN_005e19b8, FUN_00705ee0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineResultsClear(const resultshandle : Integer) */

void __stdcall QueryMachineResultsClear(int resultshandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705ee0(uVar1,resultshandle);
  if (iVar2 != 0) {
    FUN_005e19b8();
  }
  return;
}


// ====================================================================== //
// addr:      006e6c10
// name:      QueryMachineResultsCount
// signature: DWS-native: function QueryMachineResultsCount(const resultshandle : Integer) : Integer
// body_size: 33
// callers (0): (none)
// callees (3): FUN_005e19b0, FUN_00705ee0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineResultsCount(const resultshandle : Integer) : Integer */

int __stdcall QueryMachineResultsCount(int resultshandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705ee0(uVar1,resultshandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_005e19b0();
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006e6b88
// name:      QueryMachineResultsDelete
// signature: DWS-native: procedure QueryMachineResultsDelete(const resultshandle, index : Integer)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_005e18e8, FUN_00705ee0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineResultsDelete(const resultshandle, index : Integer) */

void __stdcall QueryMachineResultsDelete(int resultshandle,int index)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705ee0(uVar1,resultshandle);
  if (iVar2 != 0) {
    FUN_005e18e8(iVar2,index);
  }
  return;
}


// ====================================================================== //
// addr:      006e6ce4
// name:      QueryMachineResultsGetByID
// signature: DWS-native: function QueryMachineResultsGetByID(const resultshandle : Integer; const cid : String) : Integer
// body_size: 42
// callers (0): (none)
// callees (3): FUN_005e1a3c, FUN_00705ee0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineResultsGetByID(const resultshandle : Integer; const cid :
   String) : Integer */

int __stdcall QueryMachineResultsGetByID(int resultshandle,char *cid)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705ee0(uVar1,resultshandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_005e1a3c(iVar2,cid);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006e6cb8
// name:      QueryMachineResultsGetByIndex
// signature: DWS-native: function QueryMachineResultsGetByIndex(const resultshandle, index : Integer) : Integer
// body_size: 42
// callers (0): (none)
// callees (3): FUN_005e1a18, FUN_00705ee0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineResultsGetByIndex(const resultshandle, index : Integer) :
   Integer */

int __stdcall QueryMachineResultsGetByIndex(int resultshandle,int index)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705ee0(uVar1,resultshandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_005e1a18(iVar2,index);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006e6d10
// name:      QueryMachineResultsGetOrAddByID
// signature: DWS-native: function QueryMachineResultsGetOrAddByID(const resultshandle : Integer; const cid : String) : Integer
// body_size: 42
// callers (0): (none)
// callees (3): FUN_005e1a8c, FUN_00705ee0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineResultsGetOrAddByID(const resultshandle : Integer; const cid :
   String) : Integer */

int __stdcall QueryMachineResultsGetOrAddByID(int resultshandle,char *cid)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705ee0(uVar1,resultshandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_005e1a8c(iVar2,cid);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006e6b08
// name:      QueryMachineResultsGetQuery
// signature: DWS-native: function QueryMachineResultsGetQuery(const resultshandle : Integer) : Integer
// body_size: 31
// callers (0): (none)
// callees (2): FUN_00705ee0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineResultsGetQuery(const resultshandle : Integer) : Integer */

int __stdcall QueryMachineResultsGetQuery(int resultshandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705ee0(uVar1,resultshandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 8);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006e6c54
// name:      QueryMachineResultsIndexOfByHandle
// signature: DWS-native: function QueryMachineResultsIndexOfByHandle(const resultshandle, resulthandle : Integer) : Integer
// body_size: 59
// callers (0): (none)
// callees (4): FUN_005e19c4, FUN_00705ee0, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineResultsIndexOfByHandle(const resultshandle, resulthandle :
   Integer) : Integer */

int __stdcall QueryMachineResultsIndexOfByHandle(int resultshandle,int resulthandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705ee0(uVar1,resultshandle);
  uVar1 = GetDMScriptRoot();
  iVar3 = FUN_00705f70(uVar1,resulthandle);
  if ((iVar2 == 0) || (iVar3 == 0)) {
    iVar2 = -1;
  }
  else {
    iVar2 = FUN_005e19c4(iVar2,iVar3);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006e6c90
// name:      QueryMachineResultsIndexOfByID
// signature: DWS-native: function QueryMachineResultsIndexOfByID(const resultshandle : Integer; const cid : String) : Integer
// body_size: 37
// callers (0): (none)
// callees (3): FUN_005e19d0, FUN_00705ee0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineResultsIndexOfByID(const resultshandle : Integer; const cid :
   String) : Integer */

int __stdcall QueryMachineResultsIndexOfByID(int resultshandle,char *cid)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705ee0(uVar1,resultshandle);
  if (iVar2 == 0) {
    iVar2 = -1;
  }
  else {
    iVar2 = FUN_005e19d0(iVar2,cid);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006e6ba8
// name:      QueryMachineResultsInsert
// signature: DWS-native: function QueryMachineResultsInsert(const resultshandle, index : Integer) : Integer
// body_size: 42
// callers (0): (none)
// callees (3): FUN_005e1900, FUN_00705ee0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineResultsInsert(const resultshandle, index : Integer) : Integer */

int __stdcall QueryMachineResultsInsert(int resultshandle,int index)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705ee0(uVar1,resultshandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_005e1900(iVar2,index);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006e6bd4
// name:      QueryMachineResultsRemove
// signature: DWS-native: function QueryMachineResultsRemove(const resultshandle, resulthandle : Integer) : Integer
// body_size: 59
// callers (0): (none)
// callees (4): FUN_005e19a4, FUN_00705ee0, FUN_00705f70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineResultsRemove(const resultshandle, resulthandle : Integer) :
   Integer */

int __stdcall QueryMachineResultsRemove(int resultshandle,int resulthandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705ee0(uVar1,resultshandle);
  uVar1 = GetDMScriptRoot();
  iVar3 = FUN_00705f70(uVar1,resulthandle);
  if ((iVar2 == 0) || (iVar3 == 0)) {
    iVar2 = -1;
  }
  else {
    iVar2 = FUN_005e19a4(iVar2,iVar3);
  }
  return iVar2;
}


