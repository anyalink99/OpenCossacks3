// =============================================================== //
// Bucket: parser/_misc
// Functions: 19
// =============================================================== //
//
// Table of contents:
//   ParserAddChildByIndex                                        @ 006eb388  body=68, c=0/3
//   ParserClearByHandle                                          @ 006e9cac  body=35, c=0/3
//   ParserCopyFromByHandle                                       @ 006ea298  body=77, c=0/4
//   ParserCopyFromByKey                                          @ 006ea1fc  body=80, c=0/4
//   ParserCopyToByHandle                                         @ 006ea2e8  body=73, c=0/4
//   ParserCopyToByKey                                            @ 006ea24c  body=74, c=0/4
//   ParserCreate                                                 @ 006e9c60  body=74, c=0/3
//   ParserCreateCurrentStateMachine                              @ 006e9ec4  body=37, c=0/2
//   ParserCreateGameObject                                       @ 006e9eec  body=73, c=0/4
//   ParserCreateGroup                                            @ 006e9f38  body=82, c=0/4
//   ParserCreatePlayer                                           @ 006e9f8c  body=69, c=0/3
//   ParserCreateStateMachineByHandle                             @ 006ea080  body=38, c=0/2
//   ParserFindChildIndexByEqualChildKey                          @ 006eb204  body=133, c=0/6
//   ParserFindChildIndexByNotEqualChildKey                       @ 006eb29c  body=217, c=0/6
//   ParserIsValueExistsByKeyByHandle                             @ 006eb424  body=42, c=0/3
//   ParserLoadFromFile                                           @ 006ea3bc  body=156, c=0/8
//   ParserLoadFromFileByHandle                                   @ 006ea4ec  body=154, c=0/9
//   ParserSaveToFile                                             @ 006ea334  body=129, c=0/6
//   ParserSaveToFileByHandle                                     @ 006ea460  body=131, c=0/7
//
// =============================================================== //

// --- ParserAddChildByIndex  @006eb388  body=68  c=0/3 ---
//   callees: FUN_0070643c, FUN_00895430, GetDMScriptRoot


/* DWS-native: function ParserAddChildByIndex(aparser: Integer; const achild: String): Integer */

int __stdcall ParserAddChildByIndex(int aparser,char *achild)

{
  undefined *puVar1;
  int iVar2;
  undefined4 uVar3;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(puVar1,aparser);
  if (iVar2 == 0) {
    puVar1 = GetDMScriptRoot();
    *(undefined4 *)(puVar1 + 0x74) = 0;
  }
  else {
    uVar3 = FUN_00895430(aparser,achild);
    puVar1 = GetDMScriptRoot();
    *(undefined4 *)(puVar1 + 0x74) = uVar3;
  }
  puVar1 = GetDMScriptRoot();
  return *(int *)(puVar1 + 0x74);
}


// --- ParserClearByHandle  @006e9cac  body=35  c=0/3 ---
//   callees: FUN_0070643c, FUN_00895878, GetDMScriptRoot


/* DWS-native: procedure ParserClearByHandle(const aparser: Integer) */

void __stdcall ParserClearByHandle(int aparser)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(puVar1,aparser);
  if (iVar2 != 0) {
    FUN_00895878(aparser);
  }
  return;
}


// --- ParserCopyFromByHandle  @006ea298  body=77  c=0/4 ---
//   callees: FUN_0070643c, FUN_00895878, FUN_00898270, GetDMScriptRoot


/* DWS-native: function ParserCopyFromByHandle(const aparser: Integer):Boolean */

bool __stdcall ParserCopyFromByHandle(int aparser)

{
  undefined *puVar1;
  int iVar2;
  bool bVar3;
  
  bVar3 = false;
  puVar1 = GetDMScriptRoot();
  if (*(int *)(puVar1 + 0x74) != 0) {
    puVar1 = GetDMScriptRoot();
    iVar2 = FUN_0070643c(puVar1,aparser);
    if (iVar2 != 0) {
      puVar1 = GetDMScriptRoot();
      FUN_00895878(*(undefined4 *)(puVar1 + 0x74));
      puVar1 = GetDMScriptRoot();
      FUN_00898270(*(undefined4 *)(puVar1 + 0x74),aparser,1);
      bVar3 = true;
    }
  }
  return bVar3;
}


// --- ParserCopyFromByKey  @006ea1fc  body=80  c=0/4 ---
//   callees: FUN_00895878, FUN_008959f8, FUN_00898270, GetDMScriptRoot


/* DWS-native: function ParserCopyFromByKey(const aparser: String):Boolean */

bool __stdcall ParserCopyFromByKey(char *aparser)

{
  undefined *puVar1;
  int iVar2;
  bool bVar3;
  
  bVar3 = false;
  puVar1 = GetDMScriptRoot();
  if (*(int *)(puVar1 + 0x74) != 0) {
    puVar1 = GetDMScriptRoot();
    iVar2 = FUN_008959f8(*(undefined4 *)(puVar1 + 0x70),aparser);
    if (iVar2 != 0) {
      puVar1 = GetDMScriptRoot();
      FUN_00895878(*(undefined4 *)(puVar1 + 0x74));
      puVar1 = GetDMScriptRoot();
      FUN_00898270(*(undefined4 *)(puVar1 + 0x74),iVar2,1);
      bVar3 = true;
    }
  }
  return bVar3;
}


// --- ParserCopyToByHandle  @006ea2e8  body=73  c=0/4 ---
//   callees: FUN_0070643c, FUN_00895878, FUN_00898270, GetDMScriptRoot


/* DWS-native: function ParserCopyToByHandle(const aparser: Integer):Boolean */

bool __stdcall ParserCopyToByHandle(int aparser)

{
  undefined *puVar1;
  int iVar2;
  bool bVar3;
  
  bVar3 = false;
  puVar1 = GetDMScriptRoot();
  if (*(int *)(puVar1 + 0x74) != 0) {
    puVar1 = GetDMScriptRoot();
    iVar2 = FUN_0070643c(puVar1,aparser);
    if (iVar2 != 0) {
      FUN_00895878(aparser);
      puVar1 = GetDMScriptRoot();
      FUN_00898270(aparser,*(undefined4 *)(puVar1 + 0x74),1);
      bVar3 = true;
    }
  }
  return bVar3;
}


// --- ParserCopyToByKey  @006ea24c  body=74  c=0/4 ---
//   callees: FUN_00895878, FUN_008959f8, FUN_00898270, GetDMScriptRoot


/* DWS-native: function ParserCopyToByKey(const aparser: String):Boolean */

bool __stdcall ParserCopyToByKey(char *aparser)

{
  undefined *puVar1;
  int iVar2;
  bool bVar3;
  
  bVar3 = false;
  puVar1 = GetDMScriptRoot();
  if (*(int *)(puVar1 + 0x74) != 0) {
    puVar1 = GetDMScriptRoot();
    iVar2 = FUN_008959f8(*(undefined4 *)(puVar1 + 0x70),aparser);
    if (iVar2 != 0) {
      FUN_00895878(iVar2);
      puVar1 = GetDMScriptRoot();
      FUN_00898270(iVar2,*(undefined4 *)(puVar1 + 0x74),1);
      bVar3 = true;
    }
  }
  return bVar3;
}


// --- ParserCreate  @006e9c60  body=74  c=0/3 ---
//   callees: FUN_00895430, FUN_00895878, GetDMScriptRoot


/* DWS-native: function ParserCreate(const aparser: String):Integer */

int __stdcall ParserCreate(char *aparser)

{
  undefined *puVar1;
  undefined4 uVar2;
  
  if (aparser == (char *)0x0) {
    puVar1 = GetDMScriptRoot();
    *(undefined4 *)(puVar1 + 0x74) = 0;
  }
  else {
    puVar1 = GetDMScriptRoot();
    uVar2 = FUN_00895430(*(undefined4 *)(puVar1 + 0x70),aparser);
    puVar1 = GetDMScriptRoot();
    *(undefined4 *)(puVar1 + 0x74) = uVar2;
    puVar1 = GetDMScriptRoot();
    FUN_00895878(*(undefined4 *)(puVar1 + 0x74));
  }
  puVar1 = GetDMScriptRoot();
  return *(int *)(puVar1 + 0x74);
}


// --- ParserCreateCurrentStateMachine  @006e9ec4  body=37  c=0/2 ---
//   callees: FUN_00866120, GetDMScriptRoot


/* DWS-native: function ParserCreateCurrentStateMachine: Integer */

int __stdcall ParserCreateCurrentStateMachine(void)

{
  undefined *puVar1;
  undefined4 uVar2;
  
  puVar1 = GetDMScriptRoot();
  uVar2 = FUN_00866120(*(undefined4 *)(*(int *)(puVar1 + 0x50) + 0x18));
  puVar1 = GetDMScriptRoot();
  *(undefined4 *)(puVar1 + 0x74) = uVar2;
  puVar1 = GetDMScriptRoot();
  return *(int *)(puVar1 + 0x74);
}


// --- ParserCreateGameObject  @006e9eec  body=73  c=0/4 ---
//   callees: FUN_00866120, GetDMScriptRoot, ValidateGameObjectHandle, _TGameObject_GetSyncContext


/* DWS-native: function ParserCreateGameObject(const gohandle: Integer): Integer */

int __stdcall ParserCreateGameObject(int gohandle)

{
  undefined *puVar1;
  TGameObject *pTVar2;
  int iVar3;
  undefined4 uVar4;
  
  puVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle(puVar1,gohandle);
  if (pTVar2 == (TGameObject *)0x0) {
    puVar1 = GetDMScriptRoot();
    *(undefined4 *)(puVar1 + 0x74) = 0;
  }
  else {
    iVar3 = _TGameObject_GetSyncContext(pTVar2);
    uVar4 = FUN_00866120(*(undefined4 *)(iVar3 + 0x18));
    puVar1 = GetDMScriptRoot();
    *(undefined4 *)(puVar1 + 0x74) = uVar4;
  }
  puVar1 = GetDMScriptRoot();
  return *(int *)(puVar1 + 0x74);
}


// --- ParserCreateGroup  @006e9f38  body=82  c=0/4 ---
//   callees: FUN_00866120, FUN_00895878, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: function ParserCreateGroup(const grhandle: Integer): Integer */

int __stdcall ParserCreateGroup(int grhandle)

{
  undefined *puVar1;
  undefined4 uVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,grhandle);
  if (puVar1 == (undefined *)0x0) {
    puVar1 = GetDMScriptRoot();
    *(undefined4 *)(puVar1 + 0x74) = 0;
  }
  else {
    uVar2 = FUN_00866120(*(undefined4 *)(*(int *)(puVar1 + 0x18) + 0x18));
    puVar1 = GetDMScriptRoot();
    *(undefined4 *)(puVar1 + 0x74) = uVar2;
    puVar1 = GetDMScriptRoot();
    FUN_00895878(*(undefined4 *)(puVar1 + 0x74));
  }
  puVar1 = GetDMScriptRoot();
  return *(int *)(puVar1 + 0x74);
}


// --- ParserCreatePlayer  @006e9f8c  body=69  c=0/3 ---
//   callees: FUN_00866120, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function ParserCreatePlayer(const plhandle: Integer): Integer */

int __stdcall ParserCreatePlayer(int plhandle)

{
  undefined *puVar1;
  TPlayer *pTVar2;
  undefined4 uVar3;
  
  puVar1 = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle(puVar1,plhandle);
  if (pTVar2 == (TPlayer *)0x0) {
    puVar1 = GetDMScriptRoot();
    *(undefined4 *)(puVar1 + 0x74) = 0;
  }
  else {
    uVar3 = FUN_00866120(*(undefined4 *)(pTVar2->variables + 0x18));
    puVar1 = GetDMScriptRoot();
    *(undefined4 *)(puVar1 + 0x74) = uVar3;
  }
  puVar1 = GetDMScriptRoot();
  return *(int *)(puVar1 + 0x74);
}


// --- ParserCreateStateMachineByHandle  @006ea080  body=38  c=0/2 ---
//   callees: FUN_00866120, GetDMScriptRoot


/* DWS-native: function ParserCreateStateMachineByHandle(const handle: Integer): Integer */

int __stdcall ParserCreateStateMachineByHandle(int handle)

{
  undefined4 uVar1;
  undefined *puVar2;
  
  uVar1 = FUN_00866120(*(undefined4 *)(handle + 0x18));
  puVar2 = GetDMScriptRoot();
  *(undefined4 *)(puVar2 + 0x74) = uVar1;
  puVar2 = GetDMScriptRoot();
  return *(int *)(puVar2 + 0x74);
}


// --- ParserFindChildIndexByEqualChildKey  @006eb204  body=133  c=0/6 ---
//   callees: FUN_008959b0, FUN_00895d5c, FUN_00896bac, GetDMScriptRoot, _System_LStrClr, _System_LStrEqu


/* DWS-native: function ParserFindChildIndexByEqualChildKey(const akey: String; const avalue:
   String):Integer */

int __stdcall ParserFindChildIndexByEqualChildKey(char *akey,char *avalue)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  undefined4 uVar4;
  char *pcVar5;
  int *in_FS_OFFSET;
  undefined4 uVar6;
  char **ppcStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  char *local_8;
  
  puStack_18 = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_1c = &LAB_006eb289;
  ppcStack_20 = (char **)*in_FS_OFFSET;
  *in_FS_OFFSET = (int)&ppcStack_20;
  puVar2 = GetDMScriptRoot();
  if (*(int *)(puVar2 + 0x74) != 0) {
    puVar2 = GetDMScriptRoot();
    uVar6 = 0x6eb238;
    iVar3 = FUN_008959b0(*(undefined4 *)(puVar2 + 0x74));
    iVar3 = iVar3 + -1;
    if (-1 < iVar3) {
      do {
        ppcStack_20 = &local_8;
        puVar2 = GetDMScriptRoot();
        uVar4 = FUN_00895d5c(*(undefined4 *)(puVar2 + 0x74),iVar3);
        FUN_00896bac(uVar4,akey,0,uVar6);
        bVar1 = _System_LStrEqu(local_8,avalue);
        if (bVar1) break;
        iVar3 = iVar3 + -1;
      } while (iVar3 != -1);
    }
  }
  *in_FS_OFFSET = (int)ppcStack_20;
  puStack_18 = &LAB_006eb290;
  puStack_1c = (undefined1 *)0x6eb288;
  pcVar5 = _System_LStrClr(&local_8);
  return (int)pcVar5;
}


// --- ParserFindChildIndexByNotEqualChildKey  @006eb29c  body=217  c=0/6 ---
//   callees: FUN_008959b0, FUN_00895d5c, FUN_00896bac, GetDMScriptRoot, _System_LStrArrayClr, _System_LStrEqu


/* DWS-native: function ParserFindChildIndexByNotEqualChildKey(const akey: String; const avalue:
   String):Integer */

int __stdcall ParserFindChildIndexByNotEqualChildKey(char *akey,char *avalue)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  undefined4 uVar4;
  char **array_ptr;
  int *in_FS_OFFSET;
  undefined4 uVar5;
  char **ppcStack_24;
  undefined1 *puStack_20;
  undefined1 *puStack_1c;
  char *local_c;
  char *local_8;
  
  puStack_1c = &stack0xfffffffc;
  local_8 = (char *)0x0;
  local_c = (char *)0x0;
  puStack_20 = &LAB_006eb375;
  ppcStack_24 = (char **)*in_FS_OFFSET;
  *in_FS_OFFSET = (int)&ppcStack_24;
  puVar2 = GetDMScriptRoot();
  if (*(int *)(puVar2 + 0x74) != 0) {
    if (avalue == (char *)0x0) {
      puVar2 = GetDMScriptRoot();
      uVar5 = 0x6eb2da;
      iVar3 = FUN_008959b0(*(undefined4 *)(puVar2 + 0x74));
      iVar3 = iVar3 + -1;
      if (-1 < iVar3) {
        do {
          ppcStack_24 = &local_c;
          puVar2 = GetDMScriptRoot();
          uVar4 = FUN_00895d5c(*(undefined4 *)(puVar2 + 0x74),iVar3);
          FUN_00896bac(uVar4,akey,0,uVar5);
          if (local_c != (char *)0x0) break;
          iVar3 = iVar3 + -1;
        } while (iVar3 != -1);
      }
    }
    else {
      puVar2 = GetDMScriptRoot();
      uVar5 = 0x6eb319;
      iVar3 = FUN_008959b0(*(undefined4 *)(puVar2 + 0x74));
      iVar3 = iVar3 + -1;
      if (-1 < iVar3) {
        do {
          ppcStack_24 = &local_8;
          puVar2 = GetDMScriptRoot();
          uVar4 = FUN_00895d5c(*(undefined4 *)(puVar2 + 0x74),iVar3);
          FUN_00896bac(uVar4,akey,0,uVar5);
          if ((local_8 != (char *)0x0) && (bVar1 = _System_LStrEqu(local_8,avalue), !bVar1)) break;
          iVar3 = iVar3 + -1;
        } while (iVar3 != -1);
      }
    }
  }
  *in_FS_OFFSET = (int)ppcStack_24;
  puStack_1c = &LAB_006eb37c;
  array_ptr = &local_c;
  puStack_20 = (undefined1 *)0x6eb374;
  _System_LStrArrayClr(array_ptr,2);
  return (int)array_ptr;
}


// --- ParserIsValueExistsByKeyByHandle  @006eb424  body=42  c=0/3 ---
//   callees: FUN_0070643c, FUN_0089847c, GetDMScriptRoot


/* DWS-native: function ParserIsValueExistsByKeyByHandle(aparser: Integer; const akey: String):
   Boolean */

bool __stdcall ParserIsValueExistsByKeyByHandle(int aparser,char *akey)

{
  undefined1 uVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_0070643c(puVar2,aparser);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_0089847c(aparser,akey);
  }
  return (bool)uVar1;
}


// --- ParserLoadFromFile  @006ea3bc  body=156  c=0/8 ---
//   callees: FUN_00895878, FUN_00898270, FUN_008986c0, FUN_0089909c, FUN_008990a4, FUN_008990cc, GetDMScriptRoot, _TObject_Free


/* DWS-native: function ParserLoadFromFile(const afilename: String): Boolean */

bool __stdcall ParserLoadFromFile(char *afilename)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  undefined4 uVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  undefined *local_c;
  undefined1 local_5;
  
  local_5 = 0;
  puStack_10 = (undefined1 *)0x6ea3cb;
  puVar2 = GetDMScriptRoot();
  if (*(int *)(puVar2 + 0x74) != 0) {
    puStack_10 = (undefined1 *)0x6ea3e1;
    local_c = (undefined *)FUN_008986c0(&PTR_FUN_00894eb4,1);
    puStack_14 = &LAB_006ea44f;
    uStack_18 = *in_FS_OFFSET;
    *in_FS_OFFSET = &uStack_18;
    puStack_10 = &stack0xfffffffc;
    puVar2 = GetDMScriptRoot();
    FUN_00895878(*(undefined4 *)(puVar2 + 0x74));
    cVar1 = FUN_008990cc(local_c,afilename);
    if (cVar1 != '\0') {
      iVar3 = FUN_0089909c(local_c);
      if (0 < iVar3) {
        uVar4 = FUN_008990a4(local_c,0);
        puVar2 = GetDMScriptRoot();
        FUN_00898270(*(undefined4 *)(puVar2 + 0x74),uVar4,1);
      }
      local_5 = 1;
    }
    *in_FS_OFFSET = uStack_18;
    puStack_10 = (undefined1 *)0x6ea456;
    puStack_14 = (undefined1 *)0x6ea44e;
    _TObject_Free(local_c);
    return SUB41(local_c,0);
  }
  return (bool)local_5;
}


// --- ParserLoadFromFileByHandle  @006ea4ec  body=154  c=0/9 ---
//   callees: FUN_0070643c, FUN_00895878, FUN_00898270, FUN_008986c0, FUN_0089909c, FUN_008990a4, FUN_008990cc, GetDMScriptRoot, ... +1 more


/* DWS-native: function ParserLoadFromFileByHandle(const parser: Integer; const filename: String):
   Boolean */

bool __stdcall ParserLoadFromFileByHandle(int parser,char *filename)

{
  char cVar1;
  undefined *puVar2;
  int iVar3;
  undefined4 uVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  
  puStack_18 = (undefined1 *)0x6ea500;
  puVar2 = GetDMScriptRoot();
  puStack_18 = (undefined1 *)0x6ea507;
  iVar3 = FUN_0070643c(puVar2,parser);
  if (iVar3 == 0) {
    return false;
  }
  puStack_18 = (undefined1 *)0x6ea517;
  puVar2 = (undefined *)FUN_008986c0(&PTR_FUN_00894eb4,1);
  puStack_1c = &LAB_006ea57b;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  puStack_18 = &stack0xfffffffc;
  FUN_00895878(parser);
  cVar1 = FUN_008990cc(puVar2,filename);
  if ((cVar1 != '\0') && (iVar3 = FUN_0089909c(puVar2), 0 < iVar3)) {
    uVar4 = FUN_008990a4(puVar2,0);
    FUN_00898270(parser,uVar4,1);
  }
  *in_FS_OFFSET = uStack_20;
  puStack_18 = (undefined1 *)0x6ea582;
  puStack_1c = (undefined1 *)0x6ea57a;
  _TObject_Free(puVar2);
  return SUB41(puVar2,0);
}


// --- ParserSaveToFile  @006ea334  body=129  c=0/6 ---
//   callees: FUN_00898270, FUN_008986c0, FUN_0089940c, FUN_00899dbc, GetDMScriptRoot, _TObject_Free


/* DWS-native: function ParserSaveToFile(const afilename: String): Boolean */

bool __stdcall ParserSaveToFile(char *afilename)

{
  undefined *puVar1;
  undefined4 uVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uVar3;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  undefined *local_c;
  undefined1 local_5;
  
  local_5 = 0;
  puStack_10 = (undefined1 *)0x6ea343;
  puVar1 = GetDMScriptRoot();
  if (*(int *)(puVar1 + 0x74) != 0) {
    puStack_10 = (undefined1 *)0x6ea355;
    local_c = (undefined *)FUN_008986c0(&PTR_FUN_00894eb4,1);
    puStack_14 = &LAB_006ea3ac;
    uStack_18 = *in_FS_OFFSET;
    *in_FS_OFFSET = &uStack_18;
    uVar3 = 0;
    puStack_10 = &stack0xfffffffc;
    uVar2 = FUN_00899dbc(local_c,0,0,0,0);
    puVar1 = GetDMScriptRoot();
    FUN_00898270(uVar2,*(undefined4 *)(puVar1 + 0x74),1);
    FUN_0089940c(local_c,afilename);
    local_5 = 1;
    *in_FS_OFFSET = uVar3;
    uStack_18 = 0x6ea3b3;
    _TObject_Free(local_c);
    return SUB41(local_c,0);
  }
  return (bool)local_5;
}


// --- ParserSaveToFileByHandle  @006ea460  body=131  c=0/7 ---
//   callees: FUN_0070643c, FUN_00898270, FUN_008986c0, FUN_0089940c, FUN_00899dbc, GetDMScriptRoot, _TObject_Free


/* DWS-native: function ParserSaveToFileByHandle(const parser: Integer; const filename: String):
   Boolean */

bool __stdcall ParserSaveToFileByHandle(int parser,char *filename)

{
  undefined *puVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uVar4;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = (undefined1 *)0x6ea473;
  puVar1 = GetDMScriptRoot();
  puStack_14 = (undefined1 *)0x6ea47a;
  iVar2 = FUN_0070643c(puVar1,parser);
  if (iVar2 != 0) {
    puStack_14 = (undefined1 *)0x6ea48a;
    puVar1 = (undefined *)FUN_008986c0(&PTR_FUN_00894eb4,1);
    puStack_18 = &LAB_006ea4d9;
    uStack_1c = *in_FS_OFFSET;
    *in_FS_OFFSET = &uStack_1c;
    uVar4 = 0;
    puStack_14 = &stack0xfffffffc;
    uVar3 = FUN_00899dbc(puVar1,0,0,0,0);
    FUN_00898270(uVar3,parser,1);
    FUN_0089940c(puVar1,filename);
    *in_FS_OFFSET = uVar4;
    uStack_1c = 0x6ea4e0;
    _TObject_Free(puVar1);
    return SUB41(puVar1,0);
  }
  return false;
}


