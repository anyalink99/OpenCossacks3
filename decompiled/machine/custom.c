// =============================================================== //
// Bucket: machine/custom
// Functions: 9
// =============================================================== //
//
// Table of contents:
//   QueryMachineCustomLoadFromParserFile                         @ 006e5e74  body=25, callers=0
//   QueryMachineCustomQueriesClear                               @ 006e5f04  body=16, callers=0
//   QueryMachineCustomQueriesCount                               @ 006e5f14  body=16, callers=0
//   QueryMachineCustomQueryCreate                                @ 006e5ee8  body=25, callers=0
//   QueryMachineCustomQueryDelete                                @ 006e5ebc  body=25, callers=0
//   QueryMachineCustomQueryDeleteLast                            @ 006e5ed8  body=16, callers=0
//   QueryMachineCustomQueryGet                                   @ 006e5ea0  body=25, callers=0
//   QueryMachineCustomQueryLast                                  @ 006e5e90  body=16, callers=0
//   QueryMachineCustomSaveToParserFile                           @ 006e5e58  body=25, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006e5e74
// name:      QueryMachineCustomLoadFromParserFile
// signature: DWS-native: procedure QueryMachineCustomLoadFromParserFile(const filename : String)
// body_size: 25
// callers (0): (none)
// callees (3): FUN_005e37f8, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineCustomLoadFromParserFile(const filename : String) */

void __stdcall QueryMachineCustomLoadFromParserFile(char *filename)

{
  undefined4 uVar1;
  
  GetDMScriptRoot();
  uVar1 = FUN_00705e48();
  FUN_005e37f8(uVar1,filename);
  return;
}


// ====================================================================== //
// addr:      006e5f04
// name:      QueryMachineCustomQueriesClear
// signature: DWS-native: procedure QueryMachineCustomQueriesClear
// body_size: 16
// callers (0): (none)
// callees (3): FUN_005e36cc, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineCustomQueriesClear */

void __stdcall QueryMachineCustomQueriesClear(void)

{
  GetDMScriptRoot();
  FUN_00705e48();
  FUN_005e36cc();
  return;
}


// ====================================================================== //
// addr:      006e5f14
// name:      QueryMachineCustomQueriesCount
// signature: DWS-native: function QueryMachineCustomQueriesCount : Integer
// body_size: 16
// callers (0): (none)
// callees (3): FUN_005e36d8, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineCustomQueriesCount : Integer */

int __stdcall QueryMachineCustomQueriesCount(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  FUN_00705e48();
  iVar1 = FUN_005e36d8();
  return iVar1;
}


// ====================================================================== //
// addr:      006e5ee8
// name:      QueryMachineCustomQueryCreate
// signature: DWS-native: function QueryMachineCustomQueryCreate(const id : String) : Integer
// body_size: 25
// callers (0): (none)
// callees (3): FUN_005e3694, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineCustomQueryCreate(const id : String) : Integer */

int __stdcall QueryMachineCustomQueryCreate(char *id)

{
  undefined4 uVar1;
  int iVar2;
  
  GetDMScriptRoot();
  uVar1 = FUN_00705e48();
  iVar2 = FUN_005e3694(uVar1,id);
  return iVar2;
}


// ====================================================================== //
// addr:      006e5ebc
// name:      QueryMachineCustomQueryDelete
// signature: DWS-native: procedure QueryMachineCustomQueryDelete(const id : String)
// body_size: 25
// callers (0): (none)
// callees (3): FUN_005e364c, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineCustomQueryDelete(const id : String) */

void __stdcall QueryMachineCustomQueryDelete(char *id)

{
  undefined4 uVar1;
  
  GetDMScriptRoot();
  uVar1 = FUN_00705e48();
  FUN_005e364c(uVar1,id);
  return;
}


// ====================================================================== //
// addr:      006e5ed8
// name:      QueryMachineCustomQueryDeleteLast
// signature: DWS-native: procedure QueryMachineCustomQueryDeleteLast
// body_size: 16
// callers (0): (none)
// callees (3): FUN_005e366c, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineCustomQueryDeleteLast */

void __stdcall QueryMachineCustomQueryDeleteLast(void)

{
  GetDMScriptRoot();
  FUN_00705e48();
  FUN_005e366c();
  return;
}


// ====================================================================== //
// addr:      006e5ea0
// name:      QueryMachineCustomQueryGet
// signature: DWS-native: function QueryMachineCustomQueryGet(const id : String) : Integer
// body_size: 25
// callers (0): (none)
// callees (3): FUN_005e3640, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineCustomQueryGet(const id : String) : Integer */

int __stdcall QueryMachineCustomQueryGet(char *id)

{
  undefined4 uVar1;
  int iVar2;
  
  GetDMScriptRoot();
  uVar1 = FUN_00705e48();
  iVar2 = FUN_005e3640(uVar1,id);
  return iVar2;
}


// ====================================================================== //
// addr:      006e5e90
// name:      QueryMachineCustomQueryLast
// signature: DWS-native: function QueryMachineCustomQueryLast : Integer
// body_size: 16
// callers (0): (none)
// callees (3): FUN_005e3620, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineCustomQueryLast : Integer */

int __stdcall QueryMachineCustomQueryLast(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  FUN_00705e48();
  iVar1 = FUN_005e3620();
  return iVar1;
}


// ====================================================================== //
// addr:      006e5e58
// name:      QueryMachineCustomSaveToParserFile
// signature: DWS-native: procedure QueryMachineCustomSaveToParserFile(const filename : String)
// body_size: 25
// callers (0): (none)
// callees (3): FUN_005e36e4, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineCustomSaveToParserFile(const filename : String) */

void __stdcall QueryMachineCustomSaveToParserFile(char *filename)

{
  undefined4 uVar1;
  
  GetDMScriptRoot();
  uVar1 = FUN_00705e48();
  FUN_005e36e4(uVar1,filename);
  return;
}


