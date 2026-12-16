// =============================================================== //
// Bucket: machine/custom
// Functions: 9
// =============================================================== //
//
// Table of contents:
//   QueryMachineCustomLoadFromParserFile                         @ 006e5e74  body=25, c=0/3
//   QueryMachineCustomQueriesClear                               @ 006e5f04  body=16, c=0/3
//   QueryMachineCustomQueriesCount                               @ 006e5f14  body=16, c=0/3
//   QueryMachineCustomQueryCreate                                @ 006e5ee8  body=25, c=0/3
//   QueryMachineCustomQueryDelete                                @ 006e5ebc  body=25, c=0/3
//   QueryMachineCustomQueryDeleteLast                            @ 006e5ed8  body=16, c=0/3
//   QueryMachineCustomQueryGet                                   @ 006e5ea0  body=25, c=0/3
//   QueryMachineCustomQueryLast                                  @ 006e5e90  body=16, c=0/3
//   QueryMachineCustomSaveToParserFile                           @ 006e5e58  body=25, c=0/3
//
// =============================================================== //

// --- QueryMachineCustomLoadFromParserFile  @006e5e74  body=25  c=0/3 ---
//   callees: FUN_005e37f8, FUN_00705e48, GetDMScriptRoot


/* DWS-native: procedure QueryMachineCustomLoadFromParserFile(const filename : String) */

void __stdcall QueryMachineCustomLoadFromParserFile(char *filename)

{
  undefined4 uVar1;
  
  GetDMScriptRoot();
  uVar1 = FUN_00705e48();
  FUN_005e37f8(uVar1,filename);
  return;
}


// --- QueryMachineCustomQueriesClear  @006e5f04  body=16  c=0/3 ---
//   callees: FUN_005e36cc, FUN_00705e48, GetDMScriptRoot


/* DWS-native: procedure QueryMachineCustomQueriesClear */

void __stdcall QueryMachineCustomQueriesClear(void)

{
  GetDMScriptRoot();
  FUN_00705e48();
  FUN_005e36cc();
  return;
}


// --- QueryMachineCustomQueriesCount  @006e5f14  body=16  c=0/3 ---
//   callees: FUN_005e36d8, FUN_00705e48, GetDMScriptRoot


/* DWS-native: function QueryMachineCustomQueriesCount : Integer */

int __stdcall QueryMachineCustomQueriesCount(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  FUN_00705e48();
  iVar1 = FUN_005e36d8();
  return iVar1;
}


// --- QueryMachineCustomQueryCreate  @006e5ee8  body=25  c=0/3 ---
//   callees: FUN_005e3694, FUN_00705e48, GetDMScriptRoot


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


// --- QueryMachineCustomQueryDelete  @006e5ebc  body=25  c=0/3 ---
//   callees: FUN_005e364c, FUN_00705e48, GetDMScriptRoot


/* DWS-native: procedure QueryMachineCustomQueryDelete(const id : String) */

void __stdcall QueryMachineCustomQueryDelete(char *id)

{
  undefined4 uVar1;
  
  GetDMScriptRoot();
  uVar1 = FUN_00705e48();
  FUN_005e364c(uVar1,id);
  return;
}


// --- QueryMachineCustomQueryDeleteLast  @006e5ed8  body=16  c=0/3 ---
//   callees: FUN_005e366c, FUN_00705e48, GetDMScriptRoot


/* DWS-native: procedure QueryMachineCustomQueryDeleteLast */

void __stdcall QueryMachineCustomQueryDeleteLast(void)

{
  GetDMScriptRoot();
  FUN_00705e48();
  FUN_005e366c();
  return;
}


// --- QueryMachineCustomQueryGet  @006e5ea0  body=25  c=0/3 ---
//   callees: FUN_005e3640, FUN_00705e48, GetDMScriptRoot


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


// --- QueryMachineCustomQueryLast  @006e5e90  body=16  c=0/3 ---
//   callees: FUN_005e3620, FUN_00705e48, GetDMScriptRoot


/* DWS-native: function QueryMachineCustomQueryLast : Integer */

int __stdcall QueryMachineCustomQueryLast(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  FUN_00705e48();
  iVar1 = FUN_005e3620();
  return iVar1;
}


// --- QueryMachineCustomSaveToParserFile  @006e5e58  body=25  c=0/3 ---
//   callees: FUN_005e36e4, FUN_00705e48, GetDMScriptRoot


/* DWS-native: procedure QueryMachineCustomSaveToParserFile(const filename : String) */

void __stdcall QueryMachineCustomSaveToParserFile(char *filename)

{
  undefined4 uVar1;
  
  GetDMScriptRoot();
  uVar1 = FUN_00705e48();
  FUN_005e36e4(uVar1,filename);
  return;
}


