// =============================================================== //
// Bucket: parser/free
// Functions: 8
// =============================================================== //
//
// Table of contents:
//   ParserFree                                                   @ 006e9cd0  body=58, callers=0
//   ParserFreeAll                                                @ 006e9d4c  body=24, callers=0
//   ParserFreeByHandle                                           @ 006e9d0c  body=61, callers=0
//   ParserFreeCurrentStateMachine                                @ 006e9fd4  body=17, callers=0
//   ParserFreeGameObject                                         @ 006e9fe8  body=43, callers=0
//   ParserFreeGroup                                              @ 006ea014  body=35, callers=0
//   ParserFreePlayer                                             @ 006ea038  body=35, callers=0
//   ParserFreeStateMachineByHandle                               @ 006ea0a8  body=18, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006e9cd0
// name:      ParserFree
// signature: DWS-native: procedure ParserFree(const aparser: String)
// body_size: 58
// callers (0): (none)
// callees (3): FUN_00404574, FUN_008959f8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ParserFree(const aparser: String) */

void __stdcall ParserFree(char *aparser)

{
  int iVar1;
  int iVar2;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_008959f8(*(undefined4 *)(iVar1 + 0x70),aparser);
  if (iVar1 != 0) {
    iVar2 = GetDMScriptRoot();
    if (iVar1 == *(int *)(iVar2 + 0x74)) {
      iVar2 = GetDMScriptRoot();
      *(undefined4 *)(iVar2 + 0x74) = 0;
    }
    FUN_00404574(iVar1);
  }
  return;
}


// ====================================================================== //
// addr:      006e9d4c
// name:      ParserFreeAll
// signature: DWS-native: procedure ParserFreeAll
// body_size: 24
// callers (0): (none)
// callees (2): FUN_00895878, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ParserFreeAll */

void __stdcall ParserFreeAll(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00895878(*(undefined4 *)(iVar1 + 0x70));
  iVar1 = GetDMScriptRoot();
  *(undefined4 *)(iVar1 + 0x74) = 0;
  return;
}


// ====================================================================== //
// addr:      006e9d0c
// name:      ParserFreeByHandle
// signature: DWS-native: procedure ParserFreeByHandle(const aparser: Integer)
// body_size: 61
// callers (0): (none)
// callees (3): FUN_00404574, FUN_0070643c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ParserFreeByHandle(const aparser: Integer) */

void __stdcall ParserFreeByHandle(int aparser)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(uVar1,aparser);
  if (iVar2 != 0) {
    iVar2 = GetDMScriptRoot();
    if (*(int *)(iVar2 + 0x74) == aparser) {
      iVar2 = GetDMScriptRoot();
      *(undefined4 *)(iVar2 + 0x74) = 0;
    }
    FUN_00404574(aparser);
  }
  return;
}


// ====================================================================== //
// addr:      006e9fd4
// name:      ParserFreeCurrentStateMachine
// signature: DWS-native: procedure ParserFreeCurrentStateMachine
// body_size: 17
// callers (0): (none)
// callees (2): FUN_00866140, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ParserFreeCurrentStateMachine */

void __stdcall ParserFreeCurrentStateMachine(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00866140(*(undefined4 *)(*(int *)(iVar1 + 0x50) + 0x18));
  return;
}


// ====================================================================== //
// addr:      006e9fe8
// name:      ParserFreeGameObject
// signature: DWS-native: procedure ParserFreeGameObject(const gohandle: Integer)
// body_size: 43
// callers (0): (none)
// callees (4): FUN_00706090, FUN_007c32ec, FUN_00866140, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ParserFreeGameObject(const gohandle: Integer) */

void __stdcall ParserFreeGameObject(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    iVar2 = FUN_007c32ec(iVar2);
    FUN_00866140(*(undefined4 *)(iVar2 + 0x18));
  }
  return;
}


// ====================================================================== //
// addr:      006ea014
// name:      ParserFreeGroup
// signature: DWS-native: procedure ParserFreeGroup(const grhandle: Integer)
// body_size: 35
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_00866140, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ParserFreeGroup(const grhandle: Integer) */

void __stdcall ParserFreeGroup(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    FUN_00866140(*(undefined4 *)(*(int *)(iVar2 + 0x18) + 0x18));
  }
  return;
}


// ====================================================================== //
// addr:      006ea038
// name:      ParserFreePlayer
// signature: DWS-native: procedure ParserFreePlayer(const plhandle: Integer)
// body_size: 35
// callers (0): (none)
// callees (3): FUN_00706180, FUN_00866140, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ParserFreePlayer(const plhandle: Integer) */

void __stdcall ParserFreePlayer(int plhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    FUN_00866140(*(undefined4 *)(*(int *)(iVar2 + 0x24) + 0x18));
  }
  return;
}


// ====================================================================== //
// addr:      006ea0a8
// name:      ParserFreeStateMachineByHandle
// signature: DWS-native: procedure ParserFreeStateMachineByHandle(const handle: Integer)
// body_size: 18
// callers (0): (none)
// callees (1): FUN_00866140
// ====================================================================== //


/* DWS-native: procedure ParserFreeStateMachineByHandle(const handle: Integer) */

void __stdcall ParserFreeStateMachineByHandle(int handle)

{
  FUN_00866140(*(undefined4 *)(handle + 0x18));
  return;
}


