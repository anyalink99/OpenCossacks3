// =============================================================== //
// Bucket: machine/set
// Functions: 17
// =============================================================== //
//
// Table of contents:
//   QueryMachineSetCustomOnAfterLoad                             @ 006e6148  body=28, c=0/3
//   QueryMachineSetCustomOnBeforeSave                            @ 006e6180  body=28, c=0/3
//   QueryMachineSetCustomOnInitial                               @ 006e6110  body=28, c=0/3
//   QueryMachineSetOnAfterLoad                                   @ 006e60a0  body=28, c=0/3
//   QueryMachineSetOnBeforeSave                                  @ 006e60d8  body=28, c=0/3
//   QueryMachineSetOnInitial                                     @ 006e6068  body=28, c=0/3
//   QueryMachineSetQuestOnAfterBattle                            @ 006e79ec  body=30, c=0/3
//   QueryMachineSetQuestOnAfterLoad                              @ 006e7908  body=28, c=0/3
//   QueryMachineSetQuestOnBeforeBattle                           @ 006e7a2c  body=30, c=0/3
//   QueryMachineSetQuestOnBeforeSave                             @ 006e7940  body=28, c=0/3
//   QueryMachineSetQuestOnChangeArmy                             @ 006e7a6c  body=30, c=0/3
//   QueryMachineSetQuestOnChangeInventory                        @ 006e7aac  body=30, c=0/3
//   QueryMachineSetQuestOnCollideObject                          @ 006e7aec  body=30, c=0/3
//   QueryMachineSetQuestOnInitial                                @ 006e78d0  body=28, c=0/3
//   QueryMachineSetQuestOnProgress                               @ 006e7988  body=28, c=0/3
//   QueryMachineSetQuestOnUncollideObject                        @ 006e7b2c  body=30, c=0/3
//   QueryMachineSetQuestProgressInterval                         @ 006e79b4  body=23, c=0/2
//
// =============================================================== //

// --- QueryMachineSetCustomOnAfterLoad  @006e6148  body=28  c=0/3 ---
//   callees: FUN_00705e48, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineSetCustomOnAfterLoad(const val : String) */

void __stdcall QueryMachineSetCustomOnAfterLoad(char *val)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  _System_LStrAsg((char **)(iVar1 + 0x5c),val);
  return;
}


// --- QueryMachineSetCustomOnBeforeSave  @006e6180  body=28  c=0/3 ---
//   callees: FUN_00705e48, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineSetCustomOnBeforeSave(const val : String) */

void __stdcall QueryMachineSetCustomOnBeforeSave(char *val)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  _System_LStrAsg((char **)(iVar1 + 0x60),val);
  return;
}


// --- QueryMachineSetCustomOnInitial  @006e6110  body=28  c=0/3 ---
//   callees: FUN_00705e48, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineSetCustomOnInitial(const val : String) */

void __stdcall QueryMachineSetCustomOnInitial(char *val)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  _System_LStrAsg((char **)(iVar1 + 0x58),val);
  return;
}


// --- QueryMachineSetOnAfterLoad  @006e60a0  body=28  c=0/3 ---
//   callees: FUN_00705e48, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineSetOnAfterLoad(const val : String) */

void __stdcall QueryMachineSetOnAfterLoad(char *val)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  _System_LStrAsg((char **)(iVar1 + 0x44),val);
  return;
}


// --- QueryMachineSetOnBeforeSave  @006e60d8  body=28  c=0/3 ---
//   callees: FUN_00705e48, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineSetOnBeforeSave(const val : String) */

void __stdcall QueryMachineSetOnBeforeSave(char *val)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  _System_LStrAsg((char **)(iVar1 + 0x48),val);
  return;
}


// --- QueryMachineSetOnInitial  @006e6068  body=28  c=0/3 ---
//   callees: FUN_00705e48, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineSetOnInitial(const val : String) */

void __stdcall QueryMachineSetOnInitial(char *val)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  _System_LStrAsg((char **)(iVar1 + 0x40),val);
  return;
}


// --- QueryMachineSetQuestOnAfterBattle  @006e79ec  body=30  c=0/3 ---
//   callees: FUN_00705e48, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineSetQuestOnAfterBattle(const val : String) */

void __stdcall QueryMachineSetQuestOnAfterBattle(char *val)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  _System_LStrAsg((char **)(iVar1 + 0x88),val);
  return;
}


// --- QueryMachineSetQuestOnAfterLoad  @006e7908  body=28  c=0/3 ---
//   callees: FUN_00705e48, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineSetQuestOnAfterLoad(const val : String) */

void __stdcall QueryMachineSetQuestOnAfterLoad(char *val)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  _System_LStrAsg((char **)(iVar1 + 0x6c),val);
  return;
}


// --- QueryMachineSetQuestOnBeforeBattle  @006e7a2c  body=30  c=0/3 ---
//   callees: FUN_00705e48, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineSetQuestOnBeforeBattle(const val : String) */

void __stdcall QueryMachineSetQuestOnBeforeBattle(char *val)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  _System_LStrAsg((char **)(iVar1 + 0x8c),val);
  return;
}


// --- QueryMachineSetQuestOnBeforeSave  @006e7940  body=28  c=0/3 ---
//   callees: FUN_00705e48, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineSetQuestOnBeforeSave(const val : String) */

void __stdcall QueryMachineSetQuestOnBeforeSave(char *val)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  _System_LStrAsg((char **)(iVar1 + 0x70),val);
  return;
}


// --- QueryMachineSetQuestOnChangeArmy  @006e7a6c  body=30  c=0/3 ---
//   callees: FUN_00705e48, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineSetQuestOnChangeArmy(const val : String) */

void __stdcall QueryMachineSetQuestOnChangeArmy(char *val)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  _System_LStrAsg((char **)(iVar1 + 0x90),val);
  return;
}


// --- QueryMachineSetQuestOnChangeInventory  @006e7aac  body=30  c=0/3 ---
//   callees: FUN_00705e48, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineSetQuestOnChangeInventory(const val : String) */

void __stdcall QueryMachineSetQuestOnChangeInventory(char *val)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  _System_LStrAsg((char **)(iVar1 + 0x90),val);
  return;
}


// --- QueryMachineSetQuestOnCollideObject  @006e7aec  body=30  c=0/3 ---
//   callees: FUN_00705e48, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineSetQuestOnCollideObject(const val : String) */

void __stdcall QueryMachineSetQuestOnCollideObject(char *val)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  _System_LStrAsg((char **)(iVar1 + 0x98),val);
  return;
}


// --- QueryMachineSetQuestOnInitial  @006e78d0  body=28  c=0/3 ---
//   callees: FUN_00705e48, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineSetQuestOnInitial(const val : String) */

void __stdcall QueryMachineSetQuestOnInitial(char *val)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  _System_LStrAsg((char **)(iVar1 + 0x68),val);
  return;
}


// --- QueryMachineSetQuestOnProgress  @006e7988  body=28  c=0/3 ---
//   callees: FUN_00705e48, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineSetQuestOnProgress(const val : String) */

void __stdcall QueryMachineSetQuestOnProgress(char *val)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  _System_LStrAsg((char **)(iVar1 + 0x74),val);
  return;
}


// --- QueryMachineSetQuestOnUncollideObject  @006e7b2c  body=30  c=0/3 ---
//   callees: FUN_00705e48, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure QueryMachineSetQuestOnUncollideObject(const val : String) */

void __stdcall QueryMachineSetQuestOnUncollideObject(char *val)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  _System_LStrAsg((char **)(iVar1 + 0x9c),val);
  return;
}


// --- QueryMachineSetQuestProgressInterval  @006e79b4  body=23  c=0/2 ---
//   callees: FUN_00705e48, GetDMScriptRoot


/* DWS-native: procedure QueryMachineSetQuestProgressInterval(const val : Integer) */

void __stdcall QueryMachineSetQuestProgressInterval(int val)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705e48();
  *(int *)(iVar1 + 0x78) = val;
  return;
}


