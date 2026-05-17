// =============================================================== //
// Bucket: parser/select
// Functions: 12
// =============================================================== //
//
// Table of contents:
//   ParserSelectByHandle                                         @ 006ea0e8  body=56, callers=0
//   ParserSelectByHandleByIndex                                  @ 006ea174  body=134, callers=0
//   ParserSelectByHandleByKey                                    @ 006ea120  body=82, callers=0
//   ParserSelectByKey                                            @ 006ea0bc  body=43, callers=0
//   ParserSelectCurrentStateMachine                              @ 006e9dd0  body=33, callers=0
//   ParserSelectGameObject                                       @ 006e9df4  body=69, callers=0
//   ParserSelectGroup                                            @ 006e9e3c  body=65, callers=0
//   ParserSelectMap                                              @ 006e9d64  body=36, callers=0
//   ParserSelectPlayer                                           @ 006e9e80  body=65, callers=0
//   ParserSelectRecordManager                                    @ 006e9dac  body=36, callers=0
//   ParserSelectStateMachineByHandle                             @ 006ea05c  body=34, callers=0
//   ParserSelectUser                                             @ 006e9d88  body=36, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006ea0e8
// name:      ParserSelectByHandle
// signature: DWS-native: function ParserSelectByHandle(const aparser: Integer):Integer
// body_size: 56
// callers (0): (none)
// callees (2): FUN_0070643c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ParserSelectByHandle(const aparser: Integer):Integer */

int __stdcall ParserSelectByHandle(int aparser)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(uVar1,aparser);
  if (iVar2 == 0) {
    iVar2 = GetDMScriptRoot();
    *(undefined4 *)(iVar2 + 0x74) = 0;
  }
  else {
    iVar2 = GetDMScriptRoot();
    *(int *)(iVar2 + 0x74) = aparser;
  }
  iVar2 = GetDMScriptRoot();
  return *(int *)(iVar2 + 0x74);
}


// ====================================================================== //
// addr:      006ea174
// name:      ParserSelectByHandleByIndex
// signature: DWS-native: function ParserSelectByHandleByIndex(const aparser: Integer; index: Integer):Integer
// body_size: 134
// callers (0): (none)
// callees (4): FUN_0070643c, FUN_008959b0, FUN_00895d5c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ParserSelectByHandleByIndex(const aparser: Integer; index: Integer):Integer
    */

int __stdcall ParserSelectByHandleByIndex(int aparser,int index)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(uVar1,aparser);
  if (iVar2 == 0) {
    iVar2 = GetDMScriptRoot();
    *(undefined4 *)(iVar2 + 0x74) = 0;
    goto LAB_006ea1ed;
  }
  iVar2 = GetDMScriptRoot();
  *(int *)(iVar2 + 0x74) = aparser;
  iVar2 = GetDMScriptRoot();
  uVar3 = FUN_008959b0(*(undefined4 *)(iVar2 + 0x74));
  iVar2 = (int)uVar3 >> 0x1f;
  if ((int)uVar3 < 0) {
    if (iVar2 < 1) goto LAB_006ea1d7;
  }
  else if (uVar3 <= (uint)index) {
LAB_006ea1d7:
    iVar2 = GetDMScriptRoot(iVar2,uVar3);
    *(undefined4 *)(iVar2 + 0x74) = 0;
    goto LAB_006ea1ed;
  }
  iVar2 = GetDMScriptRoot(iVar2,uVar3);
  uVar1 = FUN_00895d5c(*(undefined4 *)(iVar2 + 0x74),index);
  iVar2 = GetDMScriptRoot();
  *(undefined4 *)(iVar2 + 0x74) = uVar1;
LAB_006ea1ed:
  iVar2 = GetDMScriptRoot();
  return *(int *)(iVar2 + 0x74);
}


// ====================================================================== //
// addr:      006ea120
// name:      ParserSelectByHandleByKey
// signature: DWS-native: function ParserSelectByHandleByKey(const aparser: Integer; const akey: String):Integer
// body_size: 82
// callers (0): (none)
// callees (3): FUN_0070643c, FUN_008959f8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ParserSelectByHandleByKey(const aparser: Integer; const akey:
   String):Integer */

int __stdcall ParserSelectByHandleByKey(int aparser,char *akey)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(uVar1,aparser);
  if (iVar2 == 0) {
    iVar2 = GetDMScriptRoot();
    *(undefined4 *)(iVar2 + 0x74) = 0;
  }
  else {
    iVar2 = GetDMScriptRoot();
    *(int *)(iVar2 + 0x74) = aparser;
    iVar2 = GetDMScriptRoot();
    uVar1 = FUN_008959f8(*(undefined4 *)(iVar2 + 0x74),akey);
    iVar2 = GetDMScriptRoot();
    *(undefined4 *)(iVar2 + 0x74) = uVar1;
  }
  iVar2 = GetDMScriptRoot();
  return *(int *)(iVar2 + 0x74);
}


// ====================================================================== //
// addr:      006ea0bc
// name:      ParserSelectByKey
// signature: DWS-native: function ParserSelectByKey(const aparser: String):Integer
// body_size: 43
// callers (0): (none)
// callees (2): FUN_008959f8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ParserSelectByKey(const aparser: String):Integer */

int __stdcall ParserSelectByKey(char *aparser)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_008959f8(*(undefined4 *)(iVar1 + 0x70),aparser);
  iVar1 = GetDMScriptRoot();
  *(undefined4 *)(iVar1 + 0x74) = uVar2;
  iVar1 = GetDMScriptRoot();
  return *(int *)(iVar1 + 0x74);
}


// ====================================================================== //
// addr:      006e9dd0
// name:      ParserSelectCurrentStateMachine
// signature: DWS-native: function ParserSelectCurrentStateMachine: Integer
// body_size: 33
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ParserSelectCurrentStateMachine: Integer */

int __stdcall ParserSelectCurrentStateMachine(void)

{
  undefined4 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  uVar1 = *(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x50) + 0x18) + 8);
  iVar2 = GetDMScriptRoot();
  *(undefined4 *)(iVar2 + 0x74) = uVar1;
  iVar2 = GetDMScriptRoot();
  return *(int *)(iVar2 + 0x74);
}


// ====================================================================== //
// addr:      006e9df4
// name:      ParserSelectGameObject
// signature: DWS-native: function ParserSelectGameObject(const gohandle: Integer): Integer
// body_size: 69
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007c32ec, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ParserSelectGameObject(const gohandle: Integer): Integer */

int __stdcall ParserSelectGameObject(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = GetDMScriptRoot();
    *(undefined4 *)(iVar2 + 0x74) = 0;
  }
  else {
    iVar2 = FUN_007c32ec(iVar2);
    uVar1 = *(undefined4 *)(*(int *)(iVar2 + 0x18) + 8);
    iVar2 = GetDMScriptRoot();
    *(undefined4 *)(iVar2 + 0x74) = uVar1;
  }
  iVar2 = GetDMScriptRoot();
  return *(int *)(iVar2 + 0x74);
}


// ====================================================================== //
// addr:      006e9e3c
// name:      ParserSelectGroup
// signature: DWS-native: function ParserSelectGroup(const grhandle: Integer): Integer
// body_size: 65
// callers (0): (none)
// callees (2): FUN_007060d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ParserSelectGroup(const grhandle: Integer): Integer */

int __stdcall ParserSelectGroup(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = GetDMScriptRoot();
    *(undefined4 *)(iVar2 + 0x74) = 0;
  }
  else {
    iVar3 = GetDMScriptRoot();
    *(undefined4 *)(iVar3 + 0x74) = *(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x18) + 0x18) + 8);
  }
  iVar2 = GetDMScriptRoot();
  return *(int *)(iVar2 + 0x74);
}


// ====================================================================== //
// addr:      006e9d64
// name:      ParserSelectMap
// signature: DWS-native: function ParserSelectMap: Integer
// body_size: 36
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ParserSelectMap: Integer */

int __stdcall ParserSelectMap(void)

{
  undefined4 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  uVar1 = *(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 0x88);
  iVar2 = GetDMScriptRoot();
  *(undefined4 *)(iVar2 + 0x74) = uVar1;
  iVar2 = GetDMScriptRoot();
  return *(int *)(iVar2 + 0x74);
}


// ====================================================================== //
// addr:      006e9e80
// name:      ParserSelectPlayer
// signature: DWS-native: function ParserSelectPlayer(const plhandle: Integer): Integer
// body_size: 65
// callers (0): (none)
// callees (2): FUN_00706180, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ParserSelectPlayer(const plhandle: Integer): Integer */

int __stdcall ParserSelectPlayer(int plhandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 == 0) {
    iVar2 = GetDMScriptRoot();
    *(undefined4 *)(iVar2 + 0x74) = 0;
  }
  else {
    iVar3 = GetDMScriptRoot();
    *(undefined4 *)(iVar3 + 0x74) = *(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x24) + 0x18) + 8);
  }
  iVar2 = GetDMScriptRoot();
  return *(int *)(iVar2 + 0x74);
}


// ====================================================================== //
// addr:      006e9dac
// name:      ParserSelectRecordManager
// signature: DWS-native: function ParserSelectRecordManager: Integer
// body_size: 36
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ParserSelectRecordManager: Integer */

int __stdcall ParserSelectRecordManager(void)

{
  undefined4 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  uVar1 = *(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x6c) + 0x134);
  iVar2 = GetDMScriptRoot();
  *(undefined4 *)(iVar2 + 0x74) = uVar1;
  iVar2 = GetDMScriptRoot();
  return *(int *)(iVar2 + 0x74);
}


// ====================================================================== //
// addr:      006ea05c
// name:      ParserSelectStateMachineByHandle
// signature: DWS-native: function ParserSelectStateMachineByHandle(const handle: Integer): Integer
// body_size: 34
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ParserSelectStateMachineByHandle(const handle: Integer): Integer */

int __stdcall ParserSelectStateMachineByHandle(int handle)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(undefined4 *)(iVar1 + 0x74) = *(undefined4 *)(*(int *)(handle + 0x18) + 8);
  iVar1 = GetDMScriptRoot();
  return *(int *)(iVar1 + 0x74);
}


// ====================================================================== //
// addr:      006e9d88
// name:      ParserSelectUser
// signature: DWS-native: function ParserSelectUser: Integer
// body_size: 36
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ParserSelectUser: Integer */

int __stdcall ParserSelectUser(void)

{
  undefined4 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  uVar1 = *(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 400) + 0x20);
  iVar2 = GetDMScriptRoot();
  *(undefined4 *)(iVar2 + 0x74) = uVar1;
  iVar2 = GetDMScriptRoot();
  return *(int *)(iVar2 + 0x74);
}


