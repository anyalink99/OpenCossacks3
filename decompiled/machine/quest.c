// =============================================================== //
// Bucket: machine/quest
// Functions: 10
// =============================================================== //
//
// Table of contents:
//   QueryMachineQuestLoadFromParserFile                          @ 006e77e8  body=25, callers=0
//   QueryMachineQuestQueriesClear                                @ 006e7894  body=16, callers=0
//   QueryMachineQuestQueriesCount                                @ 006e78a4  body=16, callers=0
//   QueryMachineQuestQueryAddNew                                 @ 006e7878  body=25, callers=0
//   QueryMachineQuestQueryCreate                                 @ 006e785c  body=25, callers=0
//   QueryMachineQuestQueryDelete                                 @ 006e7830  body=25, callers=0
//   QueryMachineQuestQueryDeleteLast                             @ 006e784c  body=16, callers=0
//   QueryMachineQuestQueryGet                                    @ 006e7814  body=25, callers=0
//   QueryMachineQuestQueryLast                                   @ 006e7804  body=16, callers=0
//   QueryMachineQuestSaveToParserFile                            @ 006e77cc  body=25, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006e77e8
// name:      QueryMachineQuestLoadFromParserFile
// signature: DWS-native: procedure QueryMachineQuestLoadFromParserFile(const filename : String)
// body_size: 25
// callers (0): (none)
// callees (3): FUN_005e3d34, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineQuestLoadFromParserFile(const filename : String) */

void __stdcall QueryMachineQuestLoadFromParserFile(char *filename)

{
  undefined4 uVar1;
  
  GetDMScriptRoot();
  uVar1 = FUN_00705e48();
  FUN_005e3d34(uVar1,filename);
  return;
}


// ====================================================================== //
// addr:      006e7894
// name:      QueryMachineQuestQueriesClear
// signature: DWS-native: procedure QueryMachineQuestQueriesClear
// body_size: 16
// callers (0): (none)
// callees (3): FUN_005e3a54, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineQuestQueriesClear */

void __stdcall QueryMachineQuestQueriesClear(void)

{
  GetDMScriptRoot();
  FUN_00705e48();
  FUN_005e3a54();
  return;
}


// ====================================================================== //
// addr:      006e78a4
// name:      QueryMachineQuestQueriesCount
// signature: DWS-native: function QueryMachineQuestQueriesCount : Integer
// body_size: 16
// callers (0): (none)
// callees (3): FUN_005e3a60, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineQuestQueriesCount : Integer */

int __stdcall QueryMachineQuestQueriesCount(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  FUN_00705e48();
  iVar1 = FUN_005e3a60();
  return iVar1;
}


// ====================================================================== //
// addr:      006e7878
// name:      QueryMachineQuestQueryAddNew
// signature: DWS-native: function QueryMachineQuestQueryAddNew(const id : String) : Integer
// body_size: 25
// callers (0): (none)
// callees (3): FUN_005e3a24, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineQuestQueryAddNew(const id : String) : Integer */

int __stdcall QueryMachineQuestQueryAddNew(char *id)

{
  undefined4 uVar1;
  int iVar2;
  
  GetDMScriptRoot();
  uVar1 = FUN_00705e48();
  iVar2 = FUN_005e3a24(uVar1,id);
  return iVar2;
}


// ====================================================================== //
// addr:      006e785c
// name:      QueryMachineQuestQueryCreate
// signature: DWS-native: function QueryMachineQuestQueryCreate(const id : String) : Integer
// body_size: 25
// callers (0): (none)
// callees (3): FUN_005e39ec, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineQuestQueryCreate(const id : String) : Integer */

int __stdcall QueryMachineQuestQueryCreate(char *id)

{
  undefined4 uVar1;
  int iVar2;
  
  GetDMScriptRoot();
  uVar1 = FUN_00705e48();
  iVar2 = FUN_005e39ec(uVar1,id);
  return iVar2;
}


// ====================================================================== //
// addr:      006e7830
// name:      QueryMachineQuestQueryDelete
// signature: DWS-native: procedure QueryMachineQuestQueryDelete(const id : String)
// body_size: 25
// callers (0): (none)
// callees (3): FUN_005e39a4, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineQuestQueryDelete(const id : String) */

void __stdcall QueryMachineQuestQueryDelete(char *id)

{
  undefined4 uVar1;
  
  GetDMScriptRoot();
  uVar1 = FUN_00705e48();
  FUN_005e39a4(uVar1,id);
  return;
}


// ====================================================================== //
// addr:      006e784c
// name:      QueryMachineQuestQueryDeleteLast
// signature: DWS-native: procedure QueryMachineQuestQueryDeleteLast
// body_size: 16
// callers (0): (none)
// callees (3): FUN_005e39c4, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineQuestQueryDeleteLast */

void __stdcall QueryMachineQuestQueryDeleteLast(void)

{
  GetDMScriptRoot();
  FUN_00705e48();
  FUN_005e39c4();
  return;
}


// ====================================================================== //
// addr:      006e7814
// name:      QueryMachineQuestQueryGet
// signature: DWS-native: function QueryMachineQuestQueryGet(const id : String) : Integer
// body_size: 25
// callers (0): (none)
// callees (3): FUN_005e3998, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineQuestQueryGet(const id : String) : Integer */

int __stdcall QueryMachineQuestQueryGet(char *id)

{
  undefined4 uVar1;
  int iVar2;
  
  GetDMScriptRoot();
  uVar1 = FUN_00705e48();
  iVar2 = FUN_005e3998(uVar1,id);
  return iVar2;
}


// ====================================================================== //
// addr:      006e7804
// name:      QueryMachineQuestQueryLast
// signature: DWS-native: function QueryMachineQuestQueryLast : Integer
// body_size: 16
// callers (0): (none)
// callees (3): FUN_005e3978, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function QueryMachineQuestQueryLast : Integer */

int __stdcall QueryMachineQuestQueryLast(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  FUN_00705e48();
  iVar1 = FUN_005e3978();
  return iVar1;
}


// ====================================================================== //
// addr:      006e77cc
// name:      QueryMachineQuestSaveToParserFile
// signature: DWS-native: procedure QueryMachineQuestSaveToParserFile(const filename : String)
// body_size: 25
// callers (0): (none)
// callees (3): FUN_005e3a6c, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineQuestSaveToParserFile(const filename : String) */

void __stdcall QueryMachineQuestSaveToParserFile(char *filename)

{
  undefined4 uVar1;
  
  GetDMScriptRoot();
  uVar1 = FUN_00705e48();
  FUN_005e3a6c(uVar1,filename);
  return;
}


