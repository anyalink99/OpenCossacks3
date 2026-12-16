// =============================================================== //
// Bucket: parser/select
// Functions: 12
// =============================================================== //
//
// Table of contents:
//   ParserSelectByHandle                                         @ 006ea0e8  body=56, c=0/2
//   ParserSelectByHandleByIndex                                  @ 006ea174  body=134, c=0/4
//   ParserSelectByHandleByKey                                    @ 006ea120  body=82, c=0/3
//   ParserSelectByKey                                            @ 006ea0bc  body=43, c=0/2
//   ParserSelectCurrentStateMachine                              @ 006e9dd0  body=33, c=0/1
//   ParserSelectGameObject                                       @ 006e9df4  body=69, c=0/3
//   ParserSelectGroup                                            @ 006e9e3c  body=65, c=0/2
//   ParserSelectMap                                              @ 006e9d64  body=36, c=0/1
//   ParserSelectPlayer                                           @ 006e9e80  body=65, c=0/2
//   ParserSelectRecordManager                                    @ 006e9dac  body=36, c=0/1
//   ParserSelectStateMachineByHandle                             @ 006ea05c  body=34, c=0/1
//   ParserSelectUser                                             @ 006e9d88  body=36, c=0/1
//
// =============================================================== //

// --- ParserSelectByHandle  @006ea0e8  body=56  c=0/2 ---
//   callees: FUN_0070643c, GetDMScriptRoot


/* DWS-native: function ParserSelectByHandle(const aparser: Integer):Integer */

int __stdcall ParserSelectByHandle(int aparser)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(pDVar1,aparser);
  if (iVar2 == 0) {
    pDVar1 = GetDMScriptRoot();
    *(undefined4 *)&pDVar1->field_0x74 = 0;
  }
  else {
    pDVar1 = GetDMScriptRoot();
    *(int *)&pDVar1->field_0x74 = aparser;
  }
  pDVar1 = GetDMScriptRoot();
  return *(int *)&pDVar1->field_0x74;
}


// --- ParserSelectByHandleByIndex  @006ea174  body=134  c=0/4 ---
//   callees: FUN_0070643c, GetDMScriptRoot, _ParserCollection_Count, _ParserCollection_GetItem


/* DWS-native: function ParserSelectByHandleByIndex(const aparser: Integer; index: Integer):Integer
    */

int __stdcall ParserSelectByHandleByIndex(int aparser,int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  uint uVar3;
  undefined4 uVar4;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(pDVar1,aparser);
  if (iVar2 == 0) {
    pDVar1 = GetDMScriptRoot();
    *(undefined4 *)&pDVar1->field_0x74 = 0;
    goto LAB_006ea1ed;
  }
  pDVar1 = GetDMScriptRoot();
  *(int *)&pDVar1->field_0x74 = aparser;
  pDVar1 = GetDMScriptRoot();
  uVar3 = _ParserCollection_Count(*(undefined4 *)&pDVar1->field_0x74);
  if ((int)uVar3 < 0) {
    if ((int)uVar3 >> 0x1f < 1) goto LAB_006ea1d7;
  }
  else if (uVar3 <= (uint)index) {
LAB_006ea1d7:
    pDVar1 = GetDMScriptRoot();
    *(undefined4 *)&pDVar1->field_0x74 = 0;
    goto LAB_006ea1ed;
  }
  pDVar1 = GetDMScriptRoot();
  uVar4 = _ParserCollection_GetItem(*(undefined4 *)&pDVar1->field_0x74,index);
  pDVar1 = GetDMScriptRoot();
  *(undefined4 *)&pDVar1->field_0x74 = uVar4;
LAB_006ea1ed:
  pDVar1 = GetDMScriptRoot();
  return *(int *)&pDVar1->field_0x74;
}


// --- ParserSelectByHandleByKey  @006ea120  body=82  c=0/3 ---
//   callees: FUN_0070643c, FUN_008959f8, GetDMScriptRoot


/* DWS-native: function ParserSelectByHandleByKey(const aparser: Integer; const akey:
   String):Integer */

int __stdcall ParserSelectByHandleByKey(int aparser,char *akey)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 uVar3;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(pDVar1,aparser);
  if (iVar2 == 0) {
    pDVar1 = GetDMScriptRoot();
    *(undefined4 *)&pDVar1->field_0x74 = 0;
  }
  else {
    pDVar1 = GetDMScriptRoot();
    *(int *)&pDVar1->field_0x74 = aparser;
    pDVar1 = GetDMScriptRoot();
    uVar3 = FUN_008959f8(*(undefined4 *)&pDVar1->field_0x74,akey);
    pDVar1 = GetDMScriptRoot();
    *(undefined4 *)&pDVar1->field_0x74 = uVar3;
  }
  pDVar1 = GetDMScriptRoot();
  return *(int *)&pDVar1->field_0x74;
}


// --- ParserSelectByKey  @006ea0bc  body=43  c=0/2 ---
//   callees: FUN_008959f8, GetDMScriptRoot


/* DWS-native: function ParserSelectByKey(const aparser: String):Integer */

int __stdcall ParserSelectByKey(char *aparser)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  
  pDVar1 = GetDMScriptRoot();
  uVar2 = FUN_008959f8(*(undefined4 *)&pDVar1->field_0x70,aparser);
  pDVar1 = GetDMScriptRoot();
  *(undefined4 *)&pDVar1->field_0x74 = uVar2;
  pDVar1 = GetDMScriptRoot();
  return *(int *)&pDVar1->field_0x74;
}


// --- ParserSelectCurrentStateMachine  @006e9dd0  body=33  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function ParserSelectCurrentStateMachine: Integer */

int __stdcall ParserSelectCurrentStateMachine(void)

{
  undefined4 uVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  uVar1 = *(undefined4 *)(*(int *)(pDVar2->exec_context + 0x18) + 8);
  pDVar2 = GetDMScriptRoot();
  *(undefined4 *)&pDVar2->field_0x74 = uVar1;
  pDVar2 = GetDMScriptRoot();
  return *(int *)&pDVar2->field_0x74;
}


// --- ParserSelectGameObject  @006e9df4  body=69  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _TGameObject_GetSyncContext


/* DWS-native: function ParserSelectGameObject(const gohandle: Integer): Integer */

int __stdcall ParserSelectGameObject(int gohandle)

{
  undefined4 uVar1;
  DMScriptRoot *pDVar2;
  TGameObject *pTVar3;
  int iVar4;
  
  pDVar2 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle((undefined *)pDVar2,gohandle);
  if (pTVar3 == (TGameObject *)0x0) {
    pDVar2 = GetDMScriptRoot();
    *(undefined4 *)&pDVar2->field_0x74 = 0;
  }
  else {
    iVar4 = _TGameObject_GetSyncContext(pTVar3);
    uVar1 = *(undefined4 *)(*(int *)(iVar4 + 0x18) + 8);
    pDVar2 = GetDMScriptRoot();
    *(undefined4 *)&pDVar2->field_0x74 = uVar1;
  }
  pDVar2 = GetDMScriptRoot();
  return *(int *)&pDVar2->field_0x74;
}


// --- ParserSelectGroup  @006e9e3c  body=65  c=0/2 ---
//   callees: GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function ParserSelectGroup(const grhandle: Integer): Integer */

int __stdcall ParserSelectGroup(int grhandle)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)pDVar1,grhandle);
  if (puVar2 == (undefined *)0x0) {
    pDVar1 = GetDMScriptRoot();
    *(undefined4 *)&pDVar1->field_0x74 = 0;
  }
  else {
    pDVar1 = GetDMScriptRoot();
    *(undefined4 *)&pDVar1->field_0x74 =
         *(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x18) + 0x18) + 8);
  }
  pDVar1 = GetDMScriptRoot();
  return *(int *)&pDVar1->field_0x74;
}


// --- ParserSelectMap  @006e9d64  body=36  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function ParserSelectMap: Integer */

int __stdcall ParserSelectMap(void)

{
  undefined4 uVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  uVar1 = *(undefined4 *)(pDVar2->submanager->path_pool_holder + 0x88);
  pDVar2 = GetDMScriptRoot();
  *(undefined4 *)&pDVar2->field_0x74 = uVar1;
  pDVar2 = GetDMScriptRoot();
  return *(int *)&pDVar2->field_0x74;
}


// --- ParserSelectPlayer  @006e9e80  body=65  c=0/2 ---
//   callees: GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function ParserSelectPlayer(const plhandle: Integer): Integer */

int __stdcall ParserSelectPlayer(int plhandle)

{
  DMScriptRoot *pDVar1;
  TPlayer *pTVar2;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)pDVar1,plhandle);
  if (pTVar2 == (TPlayer *)0x0) {
    pDVar1 = GetDMScriptRoot();
    *(undefined4 *)&pDVar1->field_0x74 = 0;
  }
  else {
    pDVar1 = GetDMScriptRoot();
    *(undefined4 *)&pDVar1->field_0x74 = *(undefined4 *)(pTVar2->state_machine->variables + 8);
  }
  pDVar1 = GetDMScriptRoot();
  return *(int *)&pDVar1->field_0x74;
}


// --- ParserSelectRecordManager  @006e9dac  body=36  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function ParserSelectRecordManager: Integer */

int __stdcall ParserSelectRecordManager(void)

{
  undefined4 uVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  uVar1 = *(undefined4 *)&pDVar2->submanager->record_manager->field_0x134;
  pDVar2 = GetDMScriptRoot();
  *(undefined4 *)&pDVar2->field_0x74 = uVar1;
  pDVar2 = GetDMScriptRoot();
  return *(int *)&pDVar2->field_0x74;
}


// --- ParserSelectStateMachineByHandle  @006ea05c  body=34  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function ParserSelectStateMachineByHandle(const handle: Integer): Integer */

int __stdcall ParserSelectStateMachineByHandle(int handle)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  *(undefined4 *)&pDVar1->field_0x74 = *(undefined4 *)(*(int *)(handle + 0x18) + 8);
  pDVar1 = GetDMScriptRoot();
  return *(int *)&pDVar1->field_0x74;
}


// --- ParserSelectUser  @006e9d88  body=36  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function ParserSelectUser: Integer */

int __stdcall ParserSelectUser(void)

{
  undefined4 uVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  uVar1 = *(undefined4 *)(*(int *)&pDVar2->submanager->field_0x190 + 0x20);
  pDVar2 = GetDMScriptRoot();
  *(undefined4 *)&pDVar2->field_0x74 = uVar1;
  pDVar2 = GetDMScriptRoot();
  return *(int *)&pDVar2->field_0x74;
}


