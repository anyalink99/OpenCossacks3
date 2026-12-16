// =============================================================== //
// Bucket: machine/results
// Functions: 13
// =============================================================== //
//
// Table of contents:
//   QueryMachineResultsAdd                                       @ 006e6b60  body=39, c=0/3
//   QueryMachineResultsAssign                                    @ 006e6b28  body=54, c=0/3
//   QueryMachineResultsClear                                     @ 006e6c34  body=29, c=0/3
//   QueryMachineResultsCount                                     @ 006e6c10  body=33, c=0/3
//   QueryMachineResultsDelete                                    @ 006e6b88  body=32, c=0/3
//   QueryMachineResultsGetByID                                   @ 006e6ce4  body=42, c=0/3
//   QueryMachineResultsGetByIndex                                @ 006e6cb8  body=42, c=0/3
//   QueryMachineResultsGetOrAddByID                              @ 006e6d10  body=42, c=0/3
//   QueryMachineResultsGetQuery                                  @ 006e6b08  body=31, c=0/2
//   QueryMachineResultsIndexOfByHandle                           @ 006e6c54  body=59, c=0/4
//   QueryMachineResultsIndexOfByID                               @ 006e6c90  body=37, c=0/3
//   QueryMachineResultsInsert                                    @ 006e6ba8  body=42, c=0/3
//   QueryMachineResultsRemove                                    @ 006e6bd4  body=59, c=0/4
//
// =============================================================== //

// --- QueryMachineResultsAdd  @006e6b60  body=39  c=0/3 ---
//   callees: FUN_005e184c, FUN_00705ee0, GetDMScriptRoot


/* DWS-native: function QueryMachineResultsAdd(const resultshandle : Integer) : Integer */

int __stdcall QueryMachineResultsAdd(int resultshandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705ee0(pDVar1,resultshandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_005e184c(iVar2);
  }
  return iVar2;
}


// --- QueryMachineResultsAssign  @006e6b28  body=54  c=0/3 ---
//   callees: FUN_005e1808, FUN_00705ee0, GetDMScriptRoot


/* DWS-native: procedure QueryMachineResultsAssign(const resultshandle, sourceresultshandle :
   Integer) */

void __stdcall QueryMachineResultsAssign(int resultshandle,int sourceresultshandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705ee0(pDVar1,resultshandle);
  pDVar1 = GetDMScriptRoot();
  iVar3 = FUN_00705ee0(pDVar1,sourceresultshandle);
  if ((iVar2 != 0) && (iVar3 != 0)) {
    FUN_005e1808(iVar2,iVar3);
  }
  return;
}


// --- QueryMachineResultsClear  @006e6c34  body=29  c=0/3 ---
//   callees: FUN_005e19b8, FUN_00705ee0, GetDMScriptRoot


/* DWS-native: procedure QueryMachineResultsClear(const resultshandle : Integer) */

void __stdcall QueryMachineResultsClear(int resultshandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705ee0(pDVar1,resultshandle);
  if (iVar2 != 0) {
    FUN_005e19b8();
  }
  return;
}


// --- QueryMachineResultsCount  @006e6c10  body=33  c=0/3 ---
//   callees: FUN_005e19b0, FUN_00705ee0, GetDMScriptRoot


/* DWS-native: function QueryMachineResultsCount(const resultshandle : Integer) : Integer */

int __stdcall QueryMachineResultsCount(int resultshandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705ee0(pDVar1,resultshandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_005e19b0();
  }
  return iVar2;
}


// --- QueryMachineResultsDelete  @006e6b88  body=32  c=0/3 ---
//   callees: FUN_005e18e8, FUN_00705ee0, GetDMScriptRoot


/* DWS-native: procedure QueryMachineResultsDelete(const resultshandle, index : Integer) */

void __stdcall QueryMachineResultsDelete(int resultshandle,int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705ee0(pDVar1,resultshandle);
  if (iVar2 != 0) {
    FUN_005e18e8(iVar2,index);
  }
  return;
}


// --- QueryMachineResultsGetByID  @006e6ce4  body=42  c=0/3 ---
//   callees: FUN_005e1a3c, FUN_00705ee0, GetDMScriptRoot


/* DWS-native: function QueryMachineResultsGetByID(const resultshandle : Integer; const cid :
   String) : Integer */

int __stdcall QueryMachineResultsGetByID(int resultshandle,char *cid)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705ee0(pDVar1,resultshandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_005e1a3c(iVar2,cid);
  }
  return iVar2;
}


// --- QueryMachineResultsGetByIndex  @006e6cb8  body=42  c=0/3 ---
//   callees: FUN_005e1a18, FUN_00705ee0, GetDMScriptRoot


/* DWS-native: function QueryMachineResultsGetByIndex(const resultshandle, index : Integer) :
   Integer */

int __stdcall QueryMachineResultsGetByIndex(int resultshandle,int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705ee0(pDVar1,resultshandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_005e1a18(iVar2,index);
  }
  return iVar2;
}


// --- QueryMachineResultsGetOrAddByID  @006e6d10  body=42  c=0/3 ---
//   callees: FUN_005e1a8c, FUN_00705ee0, GetDMScriptRoot


/* DWS-native: function QueryMachineResultsGetOrAddByID(const resultshandle : Integer; const cid :
   String) : Integer */

int __stdcall QueryMachineResultsGetOrAddByID(int resultshandle,char *cid)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705ee0(pDVar1,resultshandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_005e1a8c(iVar2,cid);
  }
  return iVar2;
}


// --- QueryMachineResultsGetQuery  @006e6b08  body=31  c=0/2 ---
//   callees: FUN_00705ee0, GetDMScriptRoot


/* DWS-native: function QueryMachineResultsGetQuery(const resultshandle : Integer) : Integer */

int __stdcall QueryMachineResultsGetQuery(int resultshandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705ee0(pDVar1,resultshandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 8);
  }
  return iVar2;
}


// --- QueryMachineResultsIndexOfByHandle  @006e6c54  body=59  c=0/4 ---
//   callees: FUN_005e19c4, FUN_00705ee0, FUN_00705f70, GetDMScriptRoot


/* DWS-native: function QueryMachineResultsIndexOfByHandle(const resultshandle, resulthandle :
   Integer) : Integer */

int __stdcall QueryMachineResultsIndexOfByHandle(int resultshandle,int resulthandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705ee0(pDVar1,resultshandle);
  pDVar1 = GetDMScriptRoot();
  iVar3 = FUN_00705f70(pDVar1,resulthandle);
  if ((iVar2 == 0) || (iVar3 == 0)) {
    iVar2 = -1;
  }
  else {
    iVar2 = FUN_005e19c4(iVar2,iVar3);
  }
  return iVar2;
}


// --- QueryMachineResultsIndexOfByID  @006e6c90  body=37  c=0/3 ---
//   callees: FUN_005e19d0, FUN_00705ee0, GetDMScriptRoot


/* DWS-native: function QueryMachineResultsIndexOfByID(const resultshandle : Integer; const cid :
   String) : Integer */

int __stdcall QueryMachineResultsIndexOfByID(int resultshandle,char *cid)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705ee0(pDVar1,resultshandle);
  if (iVar2 == 0) {
    iVar2 = -1;
  }
  else {
    iVar2 = FUN_005e19d0(iVar2,cid);
  }
  return iVar2;
}


// --- QueryMachineResultsInsert  @006e6ba8  body=42  c=0/3 ---
//   callees: FUN_005e1900, FUN_00705ee0, GetDMScriptRoot


/* DWS-native: function QueryMachineResultsInsert(const resultshandle, index : Integer) : Integer */

int __stdcall QueryMachineResultsInsert(int resultshandle,int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705ee0(pDVar1,resultshandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_005e1900(iVar2,index);
  }
  return iVar2;
}


// --- QueryMachineResultsRemove  @006e6bd4  body=59  c=0/4 ---
//   callees: FUN_005e19a4, FUN_00705ee0, FUN_00705f70, GetDMScriptRoot


/* DWS-native: function QueryMachineResultsRemove(const resultshandle, resulthandle : Integer) :
   Integer */

int __stdcall QueryMachineResultsRemove(int resultshandle,int resulthandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705ee0(pDVar1,resultshandle);
  pDVar1 = GetDMScriptRoot();
  iVar3 = FUN_00705f70(pDVar1,resulthandle);
  if ((iVar2 == 0) || (iVar3 == 0)) {
    iVar2 = -1;
  }
  else {
    iVar2 = FUN_005e19a4(iVar2,iVar3);
  }
  return iVar2;
}


