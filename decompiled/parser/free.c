// =============================================================== //
// Bucket: parser/free
// Functions: 8
// =============================================================== //
//
// Table of contents:
//   ParserFree                                                   @ 006e9cd0  body=58, c=0/3
//   ParserFreeAll                                                @ 006e9d4c  body=24, c=0/2
//   ParserFreeByHandle                                           @ 006e9d0c  body=61, c=0/3
//   ParserFreeCurrentStateMachine                                @ 006e9fd4  body=17, c=0/2
//   ParserFreeGameObject                                         @ 006e9fe8  body=43, c=0/4
//   ParserFreeGroup                                              @ 006ea014  body=35, c=0/3
//   ParserFreePlayer                                             @ 006ea038  body=35, c=0/3
//   ParserFreeStateMachineByHandle                               @ 006ea0a8  body=18, c=0/1
//
// =============================================================== //

// --- ParserFree  @006e9cd0  body=58  c=0/3 ---
//   callees: FUN_008959f8, GetDMScriptRoot, _TObject_Free


/* DWS-native: procedure ParserFree(const aparser: String) */

void __stdcall ParserFree(char *aparser)

{
  undefined *puVar1;
  undefined *puVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = (undefined *)FUN_008959f8(*(undefined4 *)(puVar1 + 0x70),aparser);
  if (puVar1 != (undefined *)0x0) {
    puVar2 = GetDMScriptRoot();
    if (puVar1 == *(undefined **)(puVar2 + 0x74)) {
      puVar2 = GetDMScriptRoot();
      *(undefined4 *)(puVar2 + 0x74) = 0;
    }
    _TObject_Free(puVar1);
  }
  return;
}


// --- ParserFreeAll  @006e9d4c  body=24  c=0/2 ---
//   callees: FUN_00895878, GetDMScriptRoot


/* DWS-native: procedure ParserFreeAll */

void __stdcall ParserFreeAll(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  FUN_00895878(*(undefined4 *)(puVar1 + 0x70));
  puVar1 = GetDMScriptRoot();
  *(undefined4 *)(puVar1 + 0x74) = 0;
  return;
}


// --- ParserFreeByHandle  @006e9d0c  body=61  c=0/3 ---
//   callees: FUN_0070643c, GetDMScriptRoot, _TObject_Free


/* DWS-native: procedure ParserFreeByHandle(const aparser: Integer) */

void __stdcall ParserFreeByHandle(int aparser)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(puVar1,aparser);
  if (iVar2 != 0) {
    puVar1 = GetDMScriptRoot();
    if (*(int *)(puVar1 + 0x74) == aparser) {
      puVar1 = GetDMScriptRoot();
      *(undefined4 *)(puVar1 + 0x74) = 0;
    }
    _TObject_Free((undefined *)aparser);
  }
  return;
}


// --- ParserFreeCurrentStateMachine  @006e9fd4  body=17  c=0/2 ---
//   callees: FUN_00866140, GetDMScriptRoot


/* DWS-native: procedure ParserFreeCurrentStateMachine */

void __stdcall ParserFreeCurrentStateMachine(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  FUN_00866140(*(undefined4 *)(*(int *)(puVar1 + 0x50) + 0x18));
  return;
}


// --- ParserFreeGameObject  @006e9fe8  body=43  c=0/4 ---
//   callees: FUN_00866140, GetDMScriptRoot, ValidateGameObjectHandle, _TGameObject_GetSyncContext


/* DWS-native: procedure ParserFreeGameObject(const gohandle: Integer) */

void __stdcall ParserFreeGameObject(int gohandle)

{
  undefined *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle(root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    iVar2 = _TGameObject_GetSyncContext(pTVar1);
    FUN_00866140(*(undefined4 *)(iVar2 + 0x18));
  }
  return;
}


// --- ParserFreeGroup  @006ea014  body=35  c=0/3 ---
//   callees: FUN_00866140, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure ParserFreeGroup(const grhandle: Integer) */

void __stdcall ParserFreeGroup(int grhandle)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,grhandle);
  if (puVar1 != (undefined *)0x0) {
    FUN_00866140(*(undefined4 *)(*(int *)(puVar1 + 0x18) + 0x18));
  }
  return;
}


// --- ParserFreePlayer  @006ea038  body=35  c=0/3 ---
//   callees: FUN_00866140, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure ParserFreePlayer(const plhandle: Integer) */

void __stdcall ParserFreePlayer(int plhandle)

{
  undefined *root;
  TPlayer *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle(root,plhandle);
  if (pTVar1 != (TPlayer *)0x0) {
    FUN_00866140(*(undefined4 *)(pTVar1->variables + 0x18));
  }
  return;
}


// --- ParserFreeStateMachineByHandle  @006ea0a8  body=18  c=0/1 ---
//   callees: FUN_00866140


/* DWS-native: procedure ParserFreeStateMachineByHandle(const handle: Integer) */

void __stdcall ParserFreeStateMachineByHandle(int handle)

{
  FUN_00866140(*(undefined4 *)(handle + 0x18));
  return;
}


