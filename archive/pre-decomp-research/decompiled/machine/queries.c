// =============================================================== //
// Bucket: machine/queries
// Functions: 11
// =============================================================== //
//
// Table of contents:
//   QueryMachineQueriesAdd                                       @ 006e61bc  body=39, c=0/3
//   QueryMachineQueriesClear                                     @ 006e6290  body=29, c=0/3
//   QueryMachineQueriesCount                                     @ 006e626c  body=33, c=0/3
//   QueryMachineQueriesDelete                                    @ 006e61e4  body=32, c=0/3
//   QueryMachineQueriesGetByID                                   @ 006e6340  body=42, c=0/3
//   QueryMachineQueriesGetByIndex                                @ 006e6314  body=42, c=0/3
//   QueryMachineQueriesGetOrAddByID                              @ 006e636c  body=42, c=0/3
//   QueryMachineQueriesIndexOfByHandle                           @ 006e62b0  body=59, c=0/4
//   QueryMachineQueriesIndexOfByID                               @ 006e62ec  body=37, c=0/3
//   QueryMachineQueriesInsert                                    @ 006e6204  body=42, c=0/3
//   QueryMachineQueriesRemove                                    @ 006e6230  body=59, c=0/4
//
// =============================================================== //

// --- QueryMachineQueriesAdd  @006e61bc  body=39  c=0/3 ---
//   callees: FUN_005e25bc, FUN_00705f28, GetDMScriptRoot


/* DWS-native: function QueryMachineQueriesAdd(const querieshandle : Integer) : Integer */

int __stdcall QueryMachineQueriesAdd(int querieshandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f28(pDVar1,querieshandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_005e25bc(iVar2);
  }
  return iVar2;
}


// --- QueryMachineQueriesClear  @006e6290  body=29  c=0/3 ---
//   callees: FUN_005e26f0, FUN_00705f28, GetDMScriptRoot


/* DWS-native: procedure QueryMachineQueriesClear(const querieshandle : Integer) */

void __stdcall QueryMachineQueriesClear(int querieshandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f28(pDVar1,querieshandle);
  if (iVar2 != 0) {
    FUN_005e26f0();
  }
  return;
}


// --- QueryMachineQueriesCount  @006e626c  body=33  c=0/3 ---
//   callees: FUN_005e26e8, FUN_00705f28, GetDMScriptRoot


/* DWS-native: function QueryMachineQueriesCount(const querieshandle : Integer) : Integer */

int __stdcall QueryMachineQueriesCount(int querieshandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f28(pDVar1,querieshandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_005e26e8();
  }
  return iVar2;
}


// --- QueryMachineQueriesDelete  @006e61e4  body=32  c=0/3 ---
//   callees: FUN_005e263c, FUN_00705f28, GetDMScriptRoot


/* DWS-native: procedure QueryMachineQueriesDelete(const querieshandle, index : Integer) */

void __stdcall QueryMachineQueriesDelete(int querieshandle,int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f28(pDVar1,querieshandle);
  if (iVar2 != 0) {
    FUN_005e263c(iVar2,index);
  }
  return;
}


// --- QueryMachineQueriesGetByID  @006e6340  body=42  c=0/3 ---
//   callees: FUN_005e2774, FUN_00705f28, GetDMScriptRoot


/* DWS-native: function QueryMachineQueriesGetByID(const querieshandle : Integer; const cid :
   String) : Integer */

int __stdcall QueryMachineQueriesGetByID(int querieshandle,char *cid)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f28(pDVar1,querieshandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_005e2774(iVar2,cid);
  }
  return iVar2;
}


// --- QueryMachineQueriesGetByIndex  @006e6314  body=42  c=0/3 ---
//   callees: FUN_005e2750, FUN_00705f28, GetDMScriptRoot


/* DWS-native: function QueryMachineQueriesGetByIndex(const querieshandle, index : Integer) :
   Integer */

int __stdcall QueryMachineQueriesGetByIndex(int querieshandle,int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f28(pDVar1,querieshandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_005e2750(iVar2,index);
  }
  return iVar2;
}


// --- QueryMachineQueriesGetOrAddByID  @006e636c  body=42  c=0/3 ---
//   callees: FUN_005e27c4, FUN_00705f28, GetDMScriptRoot


/* DWS-native: function QueryMachineQueriesGetOrAddByID(const querieshandle : Integer; const cid :
   String) : Integer */

int __stdcall QueryMachineQueriesGetOrAddByID(int querieshandle,char *cid)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f28(pDVar1,querieshandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_005e27c4(iVar2,cid);
  }
  return iVar2;
}


// --- QueryMachineQueriesIndexOfByHandle  @006e62b0  body=59  c=0/4 ---
//   callees: FUN_005e26fc, FUN_00705f28, FUN_00705fb8, GetDMScriptRoot


/* DWS-native: function QueryMachineQueriesIndexOfByHandle(const querieshandle, queryhandle :
   Integer) : Integer */

int __stdcall QueryMachineQueriesIndexOfByHandle(int querieshandle,int queryhandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f28(pDVar1,querieshandle);
  pDVar1 = GetDMScriptRoot();
  iVar3 = FUN_00705fb8(pDVar1,queryhandle);
  if ((iVar2 == 0) || (iVar3 == 0)) {
    iVar2 = -1;
  }
  else {
    iVar2 = FUN_005e26fc(iVar2,iVar3);
  }
  return iVar2;
}


// --- QueryMachineQueriesIndexOfByID  @006e62ec  body=37  c=0/3 ---
//   callees: FUN_005e2708, FUN_00705f28, GetDMScriptRoot


/* DWS-native: function QueryMachineQueriesIndexOfByID(const querieshandle : Integer; const cid :
   String) : Integer */

int __stdcall QueryMachineQueriesIndexOfByID(int querieshandle,char *cid)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f28(pDVar1,querieshandle);
  if (iVar2 == 0) {
    iVar2 = -1;
  }
  else {
    iVar2 = FUN_005e2708(iVar2,cid);
  }
  return iVar2;
}


// --- QueryMachineQueriesInsert  @006e6204  body=42  c=0/3 ---
//   callees: FUN_005e2654, FUN_00705f28, GetDMScriptRoot


/* DWS-native: function QueryMachineQueriesInsert(const querieshandle, index : Integer) : Integer */

int __stdcall QueryMachineQueriesInsert(int querieshandle,int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f28(pDVar1,querieshandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_005e2654(iVar2,index);
  }
  return iVar2;
}


// --- QueryMachineQueriesRemove  @006e6230  body=59  c=0/4 ---
//   callees: FUN_005e26dc, FUN_00705f28, FUN_00705fb8, GetDMScriptRoot


/* DWS-native: function QueryMachineQueriesRemove(const querieshandle, queryhandle : Integer) :
   Integer */

int __stdcall QueryMachineQueriesRemove(int querieshandle,int queryhandle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705f28(pDVar1,querieshandle);
  pDVar1 = GetDMScriptRoot();
  iVar3 = FUN_00705fb8(pDVar1,queryhandle);
  if ((iVar2 == 0) || (iVar3 == 0)) {
    iVar2 = -1;
  }
  else {
    iVar2 = FUN_005e26dc(iVar2,iVar3);
  }
  return iVar2;
}


