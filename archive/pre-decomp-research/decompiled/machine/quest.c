// =============================================================== //
// Bucket: machine/quest
// Functions: 10
// =============================================================== //
//
// Table of contents:
//   QueryMachineQuestLoadFromParserFile                          @ 006e77e8  body=25, c=0/3
//   QueryMachineQuestQueriesClear                                @ 006e7894  body=16, c=0/3
//   QueryMachineQuestQueriesCount                                @ 006e78a4  body=16, c=0/3
//   QueryMachineQuestQueryAddNew                                 @ 006e7878  body=25, c=0/3
//   QueryMachineQuestQueryCreate                                 @ 006e785c  body=25, c=0/3
//   QueryMachineQuestQueryDelete                                 @ 006e7830  body=25, c=0/3
//   QueryMachineQuestQueryDeleteLast                             @ 006e784c  body=16, c=0/3
//   QueryMachineQuestQueryGet                                    @ 006e7814  body=25, c=0/3
//   QueryMachineQuestQueryLast                                   @ 006e7804  body=16, c=0/3
//   QueryMachineQuestSaveToParserFile                            @ 006e77cc  body=25, c=0/3
//
// =============================================================== //

// --- QueryMachineQuestLoadFromParserFile  @006e77e8  body=25  c=0/3 ---
//   callees: FUN_005e3d34, FUN_00705e48, GetDMScriptRoot


/* DWS-native: procedure QueryMachineQuestLoadFromParserFile(const filename : String) */

void __stdcall QueryMachineQuestLoadFromParserFile(char *filename)

{
  undefined4 uVar1;
  
  GetDMScriptRoot();
  uVar1 = FUN_00705e48();
  FUN_005e3d34(uVar1,filename);
  return;
}


// --- QueryMachineQuestQueriesClear  @006e7894  body=16  c=0/3 ---
//   callees: FUN_005e3a54, FUN_00705e48, GetDMScriptRoot


/* DWS-native: procedure QueryMachineQuestQueriesClear */

void __stdcall QueryMachineQuestQueriesClear(void)

{
  GetDMScriptRoot();
  FUN_00705e48();
  FUN_005e3a54();
  return;
}


// --- QueryMachineQuestQueriesCount  @006e78a4  body=16  c=0/3 ---
//   callees: FUN_005e3a60, FUN_00705e48, GetDMScriptRoot


/* DWS-native: function QueryMachineQuestQueriesCount : Integer */

int __stdcall QueryMachineQuestQueriesCount(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  FUN_00705e48();
  iVar1 = FUN_005e3a60();
  return iVar1;
}


// --- QueryMachineQuestQueryAddNew  @006e7878  body=25  c=0/3 ---
//   callees: FUN_005e3a24, FUN_00705e48, GetDMScriptRoot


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


// --- QueryMachineQuestQueryCreate  @006e785c  body=25  c=0/3 ---
//   callees: FUN_005e39ec, FUN_00705e48, GetDMScriptRoot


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


// --- QueryMachineQuestQueryDelete  @006e7830  body=25  c=0/3 ---
//   callees: FUN_005e39a4, FUN_00705e48, GetDMScriptRoot


/* DWS-native: procedure QueryMachineQuestQueryDelete(const id : String) */

void __stdcall QueryMachineQuestQueryDelete(char *id)

{
  undefined4 uVar1;
  
  GetDMScriptRoot();
  uVar1 = FUN_00705e48();
  FUN_005e39a4(uVar1,id);
  return;
}


// --- QueryMachineQuestQueryDeleteLast  @006e784c  body=16  c=0/3 ---
//   callees: FUN_005e39c4, FUN_00705e48, GetDMScriptRoot


/* DWS-native: procedure QueryMachineQuestQueryDeleteLast */

void __stdcall QueryMachineQuestQueryDeleteLast(void)

{
  GetDMScriptRoot();
  FUN_00705e48();
  FUN_005e39c4();
  return;
}


// --- QueryMachineQuestQueryGet  @006e7814  body=25  c=0/3 ---
//   callees: FUN_005e3998, FUN_00705e48, GetDMScriptRoot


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


// --- QueryMachineQuestQueryLast  @006e7804  body=16  c=0/3 ---
//   callees: FUN_005e3978, FUN_00705e48, GetDMScriptRoot


/* DWS-native: function QueryMachineQuestQueryLast : Integer */

int __stdcall QueryMachineQuestQueryLast(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  FUN_00705e48();
  iVar1 = FUN_005e3978();
  return iVar1;
}


// --- QueryMachineQuestSaveToParserFile  @006e77cc  body=25  c=0/3 ---
//   callees: FUN_005e3a6c, FUN_00705e48, GetDMScriptRoot


/* DWS-native: procedure QueryMachineQuestSaveToParserFile(const filename : String) */

void __stdcall QueryMachineQuestSaveToParserFile(char *filename)

{
  undefined4 uVar1;
  
  GetDMScriptRoot();
  uVar1 = FUN_00705e48();
  FUN_005e3a6c(uVar1,filename);
  return;
}


