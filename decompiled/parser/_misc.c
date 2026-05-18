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
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(uVar1,aparser);
  if (iVar2 == 0) {
    iVar2 = GetDMScriptRoot();
    *(undefined4 *)(iVar2 + 0x74) = 0;
  }
  else {
    uVar1 = FUN_00895430(aparser,achild);
    iVar2 = GetDMScriptRoot();
    *(undefined4 *)(iVar2 + 0x74) = uVar1;
  }
  iVar2 = GetDMScriptRoot();
  return *(int *)(iVar2 + 0x74);
}


// --- ParserClearByHandle  @006e9cac  body=35  c=0/3 ---
//   callees: FUN_0070643c, FUN_00895878, GetDMScriptRoot


/* DWS-native: procedure ParserClearByHandle(const aparser: Integer) */

void __stdcall ParserClearByHandle(int aparser)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(uVar1,aparser);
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
  int iVar1;
  undefined4 uVar2;
  bool bVar3;
  
  bVar3 = false;
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x74) != 0) {
    uVar2 = GetDMScriptRoot();
    iVar1 = FUN_0070643c(uVar2,aparser);
    if (iVar1 != 0) {
      iVar1 = GetDMScriptRoot();
      FUN_00895878(*(undefined4 *)(iVar1 + 0x74));
      iVar1 = GetDMScriptRoot();
      FUN_00898270(*(undefined4 *)(iVar1 + 0x74),aparser,1);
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
  int iVar1;
  int iVar2;
  bool bVar3;
  
  bVar3 = false;
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x74) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_008959f8(*(undefined4 *)(iVar1 + 0x70),aparser);
    if (iVar1 != 0) {
      iVar2 = GetDMScriptRoot();
      FUN_00895878(*(undefined4 *)(iVar2 + 0x74));
      iVar2 = GetDMScriptRoot();
      FUN_00898270(*(undefined4 *)(iVar2 + 0x74),iVar1,1);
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
  int iVar1;
  undefined4 uVar2;
  bool bVar3;
  
  bVar3 = false;
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x74) != 0) {
    uVar2 = GetDMScriptRoot();
    iVar1 = FUN_0070643c(uVar2,aparser);
    if (iVar1 != 0) {
      FUN_00895878(aparser);
      iVar1 = GetDMScriptRoot();
      FUN_00898270(aparser,*(undefined4 *)(iVar1 + 0x74),1);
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
  int iVar1;
  int iVar2;
  bool bVar3;
  
  bVar3 = false;
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x74) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_008959f8(*(undefined4 *)(iVar1 + 0x70),aparser);
    if (iVar1 != 0) {
      FUN_00895878(iVar1);
      iVar2 = GetDMScriptRoot();
      FUN_00898270(iVar1,*(undefined4 *)(iVar2 + 0x74),1);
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
  int iVar1;
  undefined4 uVar2;
  
  if (aparser == (char *)0x0) {
    iVar1 = GetDMScriptRoot();
    *(undefined4 *)(iVar1 + 0x74) = 0;
  }
  else {
    iVar1 = GetDMScriptRoot();
    uVar2 = FUN_00895430(*(undefined4 *)(iVar1 + 0x70),aparser);
    iVar1 = GetDMScriptRoot();
    *(undefined4 *)(iVar1 + 0x74) = uVar2;
    iVar1 = GetDMScriptRoot();
    FUN_00895878(*(undefined4 *)(iVar1 + 0x74));
  }
  iVar1 = GetDMScriptRoot();
  return *(int *)(iVar1 + 0x74);
}


// --- ParserCreateCurrentStateMachine  @006e9ec4  body=37  c=0/2 ---
//   callees: FUN_00866120, GetDMScriptRoot


/* DWS-native: function ParserCreateCurrentStateMachine: Integer */

int __stdcall ParserCreateCurrentStateMachine(void)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00866120(*(undefined4 *)(*(int *)(iVar1 + 0x50) + 0x18));
  iVar1 = GetDMScriptRoot();
  *(undefined4 *)(iVar1 + 0x74) = uVar2;
  iVar1 = GetDMScriptRoot();
  return *(int *)(iVar1 + 0x74);
}


// --- ParserCreateGameObject  @006e9eec  body=73  c=0/4 ---
//   callees: FUN_007c32ec, FUN_00866120, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function ParserCreateGameObject(const gohandle: Integer): Integer */

int __stdcall ParserCreateGameObject(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  if (iVar2 == 0) {
    iVar2 = GetDMScriptRoot();
    *(undefined4 *)(iVar2 + 0x74) = 0;
  }
  else {
    iVar2 = FUN_007c32ec(iVar2);
    uVar1 = FUN_00866120(*(undefined4 *)(iVar2 + 0x18));
    iVar2 = GetDMScriptRoot();
    *(undefined4 *)(iVar2 + 0x74) = uVar1;
  }
  iVar2 = GetDMScriptRoot();
  return *(int *)(iVar2 + 0x74);
}


// --- ParserCreateGroup  @006e9f38  body=82  c=0/4 ---
//   callees: FUN_007060d8, FUN_00866120, FUN_00895878, GetDMScriptRoot


/* DWS-native: function ParserCreateGroup(const grhandle: Integer): Integer */

int __stdcall ParserCreateGroup(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 == 0) {
    iVar2 = GetDMScriptRoot();
    *(undefined4 *)(iVar2 + 0x74) = 0;
  }
  else {
    uVar1 = FUN_00866120(*(undefined4 *)(*(int *)(iVar2 + 0x18) + 0x18));
    iVar2 = GetDMScriptRoot();
    *(undefined4 *)(iVar2 + 0x74) = uVar1;
    iVar2 = GetDMScriptRoot();
    FUN_00895878(*(undefined4 *)(iVar2 + 0x74));
  }
  iVar2 = GetDMScriptRoot();
  return *(int *)(iVar2 + 0x74);
}


// --- ParserCreatePlayer  @006e9f8c  body=69  c=0/3 ---
//   callees: FUN_00706180, FUN_00866120, GetDMScriptRoot


/* DWS-native: function ParserCreatePlayer(const plhandle: Integer): Integer */

int __stdcall ParserCreatePlayer(int plhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 == 0) {
    iVar2 = GetDMScriptRoot();
    *(undefined4 *)(iVar2 + 0x74) = 0;
  }
  else {
    uVar1 = FUN_00866120(*(undefined4 *)(*(int *)(iVar2 + 0x24) + 0x18));
    iVar2 = GetDMScriptRoot();
    *(undefined4 *)(iVar2 + 0x74) = uVar1;
  }
  iVar2 = GetDMScriptRoot();
  return *(int *)(iVar2 + 0x74);
}


// --- ParserCreateStateMachineByHandle  @006ea080  body=38  c=0/2 ---
//   callees: FUN_00866120, GetDMScriptRoot


/* DWS-native: function ParserCreateStateMachineByHandle(const handle: Integer): Integer */

int __stdcall ParserCreateStateMachineByHandle(int handle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = FUN_00866120(*(undefined4 *)(handle + 0x18));
  iVar2 = GetDMScriptRoot();
  *(undefined4 *)(iVar2 + 0x74) = uVar1;
  iVar2 = GetDMScriptRoot();
  return *(int *)(iVar2 + 0x74);
}


// --- ParserFindChildIndexByEqualChildKey  @006eb204  body=133  c=0/6 ---
//   callees: FUN_0040be30, FUN_008959b0, FUN_00895d5c, FUN_00896bac, GetDMScriptRoot, _System_LStrClr


/* DWS-native: function ParserFindChildIndexByEqualChildKey(const akey: String; const avalue:
   String):Integer */

int __stdcall ParserFindChildIndexByEqualChildKey(char *akey,char *avalue)

{
  undefined1 *puVar1;
  char cVar2;
  int iVar3;
  int iVar4;
  undefined4 uVar5;
  int *in_FS_OFFSET;
  undefined4 uVar6;
  undefined4 *puStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  undefined4 local_8;
  
  puStack_18 = &stack0xfffffffc;
  local_8 = 0;
  puStack_1c = &LAB_006eb289;
  puStack_20 = (undefined4 *)*in_FS_OFFSET;
  *in_FS_OFFSET = (int)&puStack_20;
  iVar3 = GetDMScriptRoot();
  if (*(int *)(iVar3 + 0x74) != 0) {
    iVar3 = GetDMScriptRoot();
    uVar6 = 0x6eb238;
    iVar3 = FUN_008959b0(*(undefined4 *)(iVar3 + 0x74));
    iVar3 = iVar3 + -1;
    if (-1 < iVar3) {
      do {
        puStack_20 = &local_8;
        iVar4 = GetDMScriptRoot();
        uVar5 = FUN_00895d5c(*(undefined4 *)(iVar4 + 0x74),iVar3);
        FUN_00896bac(uVar5,akey,0,uVar6);
        cVar2 = FUN_0040be30(local_8,avalue);
        if (cVar2 != '\0') break;
        iVar3 = iVar3 + -1;
      } while (iVar3 != -1);
    }
  }
  puVar1 = puStack_18;
  *in_FS_OFFSET = (int)puStack_20;
  puStack_18 = &LAB_006eb290;
  puStack_1c = (undefined1 *)0x6eb288;
  iVar3 = _System_LStrClr(&local_8,puStack_20,puVar1);
  return iVar3;
}


// --- ParserFindChildIndexByNotEqualChildKey  @006eb29c  body=217  c=0/6 ---
//   callees: FUN_00405424, FUN_0040be30, FUN_008959b0, FUN_00895d5c, FUN_00896bac, GetDMScriptRoot


/* DWS-native: function ParserFindChildIndexByNotEqualChildKey(const akey: String; const avalue:
   String):Integer */

int __stdcall ParserFindChildIndexByNotEqualChildKey(char *akey,char *avalue)

{
  undefined1 *puVar1;
  char cVar2;
  int iVar3;
  int iVar4;
  undefined4 uVar5;
  int *in_FS_OFFSET;
  undefined4 uVar6;
  int *piStack_24;
  undefined1 *puStack_20;
  undefined1 *puStack_1c;
  int local_c;
  int local_8;
  
  puStack_1c = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  puStack_20 = &LAB_006eb375;
  piStack_24 = (int *)*in_FS_OFFSET;
  *in_FS_OFFSET = (int)&piStack_24;
  iVar3 = GetDMScriptRoot();
  if (*(int *)(iVar3 + 0x74) != 0) {
    if (avalue == (char *)0x0) {
      iVar3 = GetDMScriptRoot();
      uVar6 = 0x6eb2da;
      iVar3 = FUN_008959b0(*(undefined4 *)(iVar3 + 0x74));
      iVar3 = iVar3 + -1;
      if (-1 < iVar3) {
        do {
          piStack_24 = &local_c;
          iVar4 = GetDMScriptRoot();
          uVar5 = FUN_00895d5c(*(undefined4 *)(iVar4 + 0x74),iVar3);
          FUN_00896bac(uVar5,akey,0,uVar6);
          if (local_c != 0) break;
          iVar3 = iVar3 + -1;
        } while (iVar3 != -1);
      }
    }
    else {
      iVar3 = GetDMScriptRoot();
      uVar6 = 0x6eb319;
      iVar3 = FUN_008959b0(*(undefined4 *)(iVar3 + 0x74));
      iVar3 = iVar3 + -1;
      if (-1 < iVar3) {
        do {
          piStack_24 = &local_8;
          iVar4 = GetDMScriptRoot();
          uVar5 = FUN_00895d5c(*(undefined4 *)(iVar4 + 0x74),iVar3);
          FUN_00896bac(uVar5,akey,0,uVar6);
          if ((local_8 != 0) && (cVar2 = FUN_0040be30(local_8,avalue), cVar2 == '\0')) break;
          iVar3 = iVar3 + -1;
        } while (iVar3 != -1);
      }
    }
  }
  puVar1 = puStack_1c;
  *in_FS_OFFSET = (int)piStack_24;
  puStack_1c = &LAB_006eb37c;
  puStack_20 = (undefined1 *)0x6eb374;
  iVar3 = FUN_00405424(&local_c,2,puVar1);
  return iVar3;
}


// --- ParserIsValueExistsByKeyByHandle  @006eb424  body=42  c=0/3 ---
//   callees: FUN_0070643c, FUN_0089847c, GetDMScriptRoot


/* DWS-native: function ParserIsValueExistsByKeyByHandle(aparser: Integer; const akey: String):
   Boolean */

bool __stdcall ParserIsValueExistsByKeyByHandle(int aparser,char *akey)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_0070643c(uVar2,aparser);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_0089847c(aparser,akey);
  }
  return (bool)uVar1;
}


// --- ParserLoadFromFile  @006ea3bc  body=156  c=0/8 ---
//   callees: FUN_00404574, FUN_00895878, FUN_00898270, FUN_008986c0, FUN_0089909c, FUN_008990a4, FUN_008990cc, GetDMScriptRoot


/* DWS-native: function ParserLoadFromFile(const afilename: String): Boolean */

bool __stdcall ParserLoadFromFile(char *afilename)

{
  undefined1 *puVar1;
  char cVar2;
  undefined1 uVar3;
  int iVar4;
  undefined4 uVar5;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  undefined4 local_c;
  undefined1 local_5;
  
  local_5 = 0;
  puStack_10 = (undefined1 *)0x6ea3cb;
  iVar4 = GetDMScriptRoot();
  if (*(int *)(iVar4 + 0x74) != 0) {
    puStack_10 = (undefined1 *)0x6ea3e1;
    local_c = FUN_008986c0(&PTR_FUN_00894eb4,1);
    puStack_14 = &LAB_006ea44f;
    uStack_18 = *in_FS_OFFSET;
    *in_FS_OFFSET = &uStack_18;
    puStack_10 = &stack0xfffffffc;
    iVar4 = GetDMScriptRoot();
    FUN_00895878(*(undefined4 *)(iVar4 + 0x74));
    cVar2 = FUN_008990cc(local_c,afilename);
    if (cVar2 != '\0') {
      iVar4 = FUN_0089909c(local_c);
      if (0 < iVar4) {
        uVar5 = FUN_008990a4(local_c,0);
        iVar4 = GetDMScriptRoot();
        FUN_00898270(*(undefined4 *)(iVar4 + 0x74),uVar5,1);
      }
      local_5 = 1;
    }
    puVar1 = puStack_10;
    *in_FS_OFFSET = uStack_18;
    puStack_10 = (undefined1 *)0x6ea456;
    puStack_14 = (undefined1 *)0x6ea44e;
    uVar3 = FUN_00404574(local_c,uStack_18,puVar1);
    return (bool)uVar3;
  }
  return (bool)local_5;
}


// --- ParserLoadFromFileByHandle  @006ea4ec  body=154  c=0/9 ---
//   callees: FUN_00404574, FUN_0070643c, FUN_00895878, FUN_00898270, FUN_008986c0, FUN_0089909c, FUN_008990a4, FUN_008990cc, ... +1 more


/* DWS-native: function ParserLoadFromFileByHandle(const parser: Integer; const filename: String):
   Boolean */

bool __stdcall ParserLoadFromFileByHandle(int parser,char *filename)

{
  undefined1 *puVar1;
  char cVar2;
  undefined1 uVar3;
  undefined4 uVar4;
  int iVar5;
  undefined4 uVar6;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  
  puStack_18 = (undefined1 *)0x6ea500;
  uVar4 = GetDMScriptRoot();
  puStack_18 = (undefined1 *)0x6ea507;
  iVar5 = FUN_0070643c(uVar4,parser);
  if (iVar5 == 0) {
    return false;
  }
  puStack_18 = (undefined1 *)0x6ea517;
  uVar4 = FUN_008986c0(&PTR_FUN_00894eb4,1);
  puStack_1c = &LAB_006ea57b;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  puStack_18 = &stack0xfffffffc;
  FUN_00895878(parser);
  cVar2 = FUN_008990cc(uVar4,filename);
  if ((cVar2 != '\0') && (iVar5 = FUN_0089909c(uVar4), 0 < iVar5)) {
    uVar6 = FUN_008990a4(uVar4,0);
    FUN_00898270(parser,uVar6,1);
  }
  puVar1 = puStack_18;
  *in_FS_OFFSET = uStack_20;
  puStack_18 = (undefined1 *)0x6ea582;
  puStack_1c = (undefined1 *)0x6ea57a;
  uVar3 = FUN_00404574(uVar4,uStack_20,puVar1);
  return (bool)uVar3;
}


// --- ParserSaveToFile  @006ea334  body=129  c=0/6 ---
//   callees: FUN_00404574, FUN_00898270, FUN_008986c0, FUN_0089940c, FUN_00899dbc, GetDMScriptRoot


/* DWS-native: function ParserSaveToFile(const afilename: String): Boolean */

bool __stdcall ParserSaveToFile(char *afilename)

{
  undefined1 uVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uVar4;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  undefined4 local_c;
  undefined1 local_5;
  
  local_5 = 0;
  puStack_10 = (undefined1 *)0x6ea343;
  iVar2 = GetDMScriptRoot();
  if (*(int *)(iVar2 + 0x74) != 0) {
    puStack_10 = (undefined1 *)0x6ea355;
    local_c = FUN_008986c0(&PTR_FUN_00894eb4,1);
    puStack_14 = &LAB_006ea3ac;
    uStack_18 = *in_FS_OFFSET;
    *in_FS_OFFSET = &uStack_18;
    uVar4 = 0;
    puStack_10 = &stack0xfffffffc;
    uVar3 = FUN_00899dbc(local_c,0,0,0,0);
    iVar2 = GetDMScriptRoot();
    FUN_00898270(uVar3,*(undefined4 *)(iVar2 + 0x74),1);
    FUN_0089940c(local_c,afilename);
    uVar3 = uStack_18;
    local_5 = 1;
    *in_FS_OFFSET = uVar4;
    uStack_18 = 0x6ea3b3;
    uVar1 = FUN_00404574(local_c,uVar4,uVar3);
    return (bool)uVar1;
  }
  return (bool)local_5;
}


// --- ParserSaveToFileByHandle  @006ea460  body=131  c=0/7 ---
//   callees: FUN_00404574, FUN_0070643c, FUN_00898270, FUN_008986c0, FUN_0089940c, FUN_00899dbc, GetDMScriptRoot


/* DWS-native: function ParserSaveToFileByHandle(const parser: Integer; const filename: String):
   Boolean */

bool __stdcall ParserSaveToFileByHandle(int parser,char *filename)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 uVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uVar5;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = (undefined1 *)0x6ea473;
  uVar2 = GetDMScriptRoot();
  puStack_14 = (undefined1 *)0x6ea47a;
  iVar3 = FUN_0070643c(uVar2,parser);
  if (iVar3 != 0) {
    puStack_14 = (undefined1 *)0x6ea48a;
    uVar4 = FUN_008986c0(&PTR_FUN_00894eb4,1);
    puStack_18 = &LAB_006ea4d9;
    uStack_1c = *in_FS_OFFSET;
    *in_FS_OFFSET = &uStack_1c;
    uVar5 = 0;
    puStack_14 = &stack0xfffffffc;
    uVar2 = FUN_00899dbc(uVar4,0,0,0,0);
    FUN_00898270(uVar2,parser,1);
    FUN_0089940c(uVar4,filename);
    uVar2 = uStack_1c;
    *in_FS_OFFSET = uVar5;
    uStack_1c = 0x6ea4e0;
    uVar1 = FUN_00404574(uVar4,uVar5,uVar2);
    return (bool)uVar1;
  }
  return false;
}


