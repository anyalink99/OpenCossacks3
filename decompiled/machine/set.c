// =============================================================== //
// Bucket: machine/set
// Functions: 17
// =============================================================== //
//
// Table of contents:
//   QueryMachineSetCustomOnAfterLoad                             @ 006e6148  body=28, callers=0
//   QueryMachineSetCustomOnBeforeSave                            @ 006e6180  body=28, callers=0
//   QueryMachineSetCustomOnInitial                               @ 006e6110  body=28, callers=0
//   QueryMachineSetOnAfterLoad                                   @ 006e60a0  body=28, callers=0
//   QueryMachineSetOnBeforeSave                                  @ 006e60d8  body=28, callers=0
//   QueryMachineSetOnInitial                                     @ 006e6068  body=28, callers=0
//   QueryMachineSetQuestOnAfterBattle                            @ 006e79ec  body=30, callers=0
//   QueryMachineSetQuestOnAfterLoad                              @ 006e7908  body=28, callers=0
//   QueryMachineSetQuestOnBeforeBattle                           @ 006e7a2c  body=30, callers=0
//   QueryMachineSetQuestOnBeforeSave                             @ 006e7940  body=28, callers=0
//   QueryMachineSetQuestOnChangeArmy                             @ 006e7a6c  body=30, callers=0
//   QueryMachineSetQuestOnChangeInventory                        @ 006e7aac  body=30, callers=0
//   QueryMachineSetQuestOnCollideObject                          @ 006e7aec  body=30, callers=0
//   QueryMachineSetQuestOnInitial                                @ 006e78d0  body=28, callers=0
//   QueryMachineSetQuestOnProgress                               @ 006e7988  body=28, callers=0
//   QueryMachineSetQuestOnUncollideObject                        @ 006e7b2c  body=30, callers=0
//   QueryMachineSetQuestProgressInterval                         @ 006e79b4  body=23, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006e6148
// name:      QueryMachineSetCustomOnAfterLoad
// signature: DWS-native: procedure QueryMachineSetCustomOnAfterLoad(const val : String)
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineSetCustomOnAfterLoad(const val : String) */

void __stdcall QueryMachineSetCustomOnAfterLoad(char *val)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  FUN_00405454(iVar1 + 0x5c,val);
  return;
}


// ====================================================================== //
// addr:      006e6180
// name:      QueryMachineSetCustomOnBeforeSave
// signature: DWS-native: procedure QueryMachineSetCustomOnBeforeSave(const val : String)
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineSetCustomOnBeforeSave(const val : String) */

void __stdcall QueryMachineSetCustomOnBeforeSave(char *val)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  FUN_00405454(iVar1 + 0x60,val);
  return;
}


// ====================================================================== //
// addr:      006e6110
// name:      QueryMachineSetCustomOnInitial
// signature: DWS-native: procedure QueryMachineSetCustomOnInitial(const val : String)
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineSetCustomOnInitial(const val : String) */

void __stdcall QueryMachineSetCustomOnInitial(char *val)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  FUN_00405454(iVar1 + 0x58,val);
  return;
}


// ====================================================================== //
// addr:      006e60a0
// name:      QueryMachineSetOnAfterLoad
// signature: DWS-native: procedure QueryMachineSetOnAfterLoad(const val : String)
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineSetOnAfterLoad(const val : String) */

void __stdcall QueryMachineSetOnAfterLoad(char *val)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  FUN_00405454(iVar1 + 0x44,val);
  return;
}


// ====================================================================== //
// addr:      006e60d8
// name:      QueryMachineSetOnBeforeSave
// signature: DWS-native: procedure QueryMachineSetOnBeforeSave(const val : String)
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineSetOnBeforeSave(const val : String) */

void __stdcall QueryMachineSetOnBeforeSave(char *val)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  FUN_00405454(iVar1 + 0x48,val);
  return;
}


// ====================================================================== //
// addr:      006e6068
// name:      QueryMachineSetOnInitial
// signature: DWS-native: procedure QueryMachineSetOnInitial(const val : String)
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineSetOnInitial(const val : String) */

void __stdcall QueryMachineSetOnInitial(char *val)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  FUN_00405454(iVar1 + 0x40,val);
  return;
}


// ====================================================================== //
// addr:      006e79ec
// name:      QueryMachineSetQuestOnAfterBattle
// signature: DWS-native: procedure QueryMachineSetQuestOnAfterBattle(const val : String)
// body_size: 30
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineSetQuestOnAfterBattle(const val : String) */

void __stdcall QueryMachineSetQuestOnAfterBattle(char *val)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  FUN_00405454(iVar1 + 0x88,val);
  return;
}


// ====================================================================== //
// addr:      006e7908
// name:      QueryMachineSetQuestOnAfterLoad
// signature: DWS-native: procedure QueryMachineSetQuestOnAfterLoad(const val : String)
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineSetQuestOnAfterLoad(const val : String) */

void __stdcall QueryMachineSetQuestOnAfterLoad(char *val)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  FUN_00405454(iVar1 + 0x6c,val);
  return;
}


// ====================================================================== //
// addr:      006e7a2c
// name:      QueryMachineSetQuestOnBeforeBattle
// signature: DWS-native: procedure QueryMachineSetQuestOnBeforeBattle(const val : String)
// body_size: 30
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineSetQuestOnBeforeBattle(const val : String) */

void __stdcall QueryMachineSetQuestOnBeforeBattle(char *val)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  FUN_00405454(iVar1 + 0x8c,val);
  return;
}


// ====================================================================== //
// addr:      006e7940
// name:      QueryMachineSetQuestOnBeforeSave
// signature: DWS-native: procedure QueryMachineSetQuestOnBeforeSave(const val : String)
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineSetQuestOnBeforeSave(const val : String) */

void __stdcall QueryMachineSetQuestOnBeforeSave(char *val)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  FUN_00405454(iVar1 + 0x70,val);
  return;
}


// ====================================================================== //
// addr:      006e7a6c
// name:      QueryMachineSetQuestOnChangeArmy
// signature: DWS-native: procedure QueryMachineSetQuestOnChangeArmy(const val : String)
// body_size: 30
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineSetQuestOnChangeArmy(const val : String) */

void __stdcall QueryMachineSetQuestOnChangeArmy(char *val)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  FUN_00405454(iVar1 + 0x90,val);
  return;
}


// ====================================================================== //
// addr:      006e7aac
// name:      QueryMachineSetQuestOnChangeInventory
// signature: DWS-native: procedure QueryMachineSetQuestOnChangeInventory(const val : String)
// body_size: 30
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineSetQuestOnChangeInventory(const val : String) */

void __stdcall QueryMachineSetQuestOnChangeInventory(char *val)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  FUN_00405454(iVar1 + 0x90,val);
  return;
}


// ====================================================================== //
// addr:      006e7aec
// name:      QueryMachineSetQuestOnCollideObject
// signature: DWS-native: procedure QueryMachineSetQuestOnCollideObject(const val : String)
// body_size: 30
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineSetQuestOnCollideObject(const val : String) */

void __stdcall QueryMachineSetQuestOnCollideObject(char *val)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  FUN_00405454(iVar1 + 0x98,val);
  return;
}


// ====================================================================== //
// addr:      006e78d0
// name:      QueryMachineSetQuestOnInitial
// signature: DWS-native: procedure QueryMachineSetQuestOnInitial(const val : String)
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineSetQuestOnInitial(const val : String) */

void __stdcall QueryMachineSetQuestOnInitial(char *val)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  FUN_00405454(iVar1 + 0x68,val);
  return;
}


// ====================================================================== //
// addr:      006e7988
// name:      QueryMachineSetQuestOnProgress
// signature: DWS-native: procedure QueryMachineSetQuestOnProgress(const val : String)
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineSetQuestOnProgress(const val : String) */

void __stdcall QueryMachineSetQuestOnProgress(char *val)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  FUN_00405454(iVar1 + 0x74,val);
  return;
}


// ====================================================================== //
// addr:      006e7b2c
// name:      QueryMachineSetQuestOnUncollideObject
// signature: DWS-native: procedure QueryMachineSetQuestOnUncollideObject(const val : String)
// body_size: 30
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineSetQuestOnUncollideObject(const val : String) */

void __stdcall QueryMachineSetQuestOnUncollideObject(char *val)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  FUN_00405454(iVar1 + 0x9c,val);
  return;
}


// ====================================================================== //
// addr:      006e79b4
// name:      QueryMachineSetQuestProgressInterval
// signature: DWS-native: procedure QueryMachineSetQuestProgressInterval(const val : Integer)
// body_size: 23
// callers (0): (none)
// callees (2): FUN_00705e48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure QueryMachineSetQuestProgressInterval(const val : Integer) */

void __stdcall QueryMachineSetQuestProgressInterval(int val)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  *(int *)(iVar1 + 0x78) = val;
  return;
}


