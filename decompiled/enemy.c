// =============================================================== //
// Bucket: enemy
// Functions: 8
// =============================================================== //
//
// Table of contents:
//   ClearEnemyPlayersByHandle                                    @ 006982b0  body=29, c=0/3
//   GetEnemyGroupBetweenGroupByHandle                            @ 00663fbc  body=71, c=0/4
//   GetEnemyGroupBetweenGroupInMyFOVByHandle                     @ 0066404c  body=74, c=0/4
//   GetEnemyGroupBetweenGroupLineByHandle                        @ 00664004  body=71, c=0/4
//   GetEnemyPlayerHandleByIndex                                  @ 00694f50  body=99, c=0/6
//   GetEnemyPlayerNameByIndex                                    @ 00694efc  body=84, c=0/7
//   GetIsEnemyPlayers                                            @ 00694c64  body=82, c=0/4
//   GetIsEnemyPlayersByHandle                                    @ 00694d54  body=72, c=0/4
//
// =============================================================== //

// --- ClearEnemyPlayersByHandle  @006982b0  body=29  c=0/3 ---
//   callees: FUN_0078eb98, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure ClearEnemyPlayersByHandle(plhandle: Integer) */

void __stdcall ClearEnemyPlayersByHandle(int plhandle)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 != (TPlayer *)0x0) {
    FUN_0078eb98();
  }
  return;
}


// --- GetEnemyGroupBetweenGroupByHandle  @00663fbc  body=71  c=0/4 ---
//   callees: FUN_007b32ac, GetDMScriptRoot, ResolveTaggedHandle, _GroupStruct_GetHandle


/* DWS-native: function GetEnemyGroupBetweenGroupByHandle(grhandle: Integer; togrhandle: Integer):
   Integer */

int __stdcall GetEnemyGroupBetweenGroupByHandle(int grhandle,int togrhandle)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined *puVar3;
  int iVar4;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)pDVar1,grhandle);
  pDVar1 = GetDMScriptRoot();
  puVar3 = ResolveTaggedHandle((undefined *)pDVar1,togrhandle);
  if ((puVar2 == (undefined *)0x0) || (puVar3 == (undefined *)0x0)) {
    iVar4 = 0;
  }
  else {
    iVar4 = FUN_007b32ac(puVar2,puVar3);
    if (iVar4 == 0) {
      iVar4 = 0;
    }
    else {
      iVar4 = _GroupStruct_GetHandle();
    }
  }
  return iVar4;
}


// --- GetEnemyGroupBetweenGroupInMyFOVByHandle  @0066404c  body=74  c=0/4 ---
//   callees: FUN_007b3490, GetDMScriptRoot, ResolveTaggedHandle, _GroupStruct_GetHandle


/* DWS-native: function GetEnemyGroupBetweenGroupInMyFOVByHandle(grhandle: Integer; togrhandle:
   Integer; afov: Float): Integer */

int __stdcall GetEnemyGroupBetweenGroupInMyFOVByHandle(int grhandle,int togrhandle,float afov)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined *puVar3;
  int iVar4;
  undefined4 extraout_ECX;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)pDVar1,grhandle);
  pDVar1 = GetDMScriptRoot();
  puVar3 = ResolveTaggedHandle((undefined *)pDVar1,togrhandle);
  if ((puVar2 == (undefined *)0x0) || (puVar3 == (undefined *)0x0)) {
    iVar4 = 0;
  }
  else {
    iVar4 = FUN_007b3490(puVar2,puVar3,extraout_ECX,afov);
    if (iVar4 == 0) {
      iVar4 = 0;
    }
    else {
      iVar4 = _GroupStruct_GetHandle();
    }
  }
  return iVar4;
}


// --- GetEnemyGroupBetweenGroupLineByHandle  @00664004  body=71  c=0/4 ---
//   callees: FUN_007b3334, GetDMScriptRoot, ResolveTaggedHandle, _GroupStruct_GetHandle


/* DWS-native: function GetEnemyGroupBetweenGroupLineByHandle(grhandle: Integer; togrhandle:
   Integer): Integer */

int __stdcall GetEnemyGroupBetweenGroupLineByHandle(int grhandle,int togrhandle)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  undefined *puVar3;
  int iVar4;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)pDVar1,grhandle);
  pDVar1 = GetDMScriptRoot();
  puVar3 = ResolveTaggedHandle((undefined *)pDVar1,togrhandle);
  if ((puVar2 == (undefined *)0x0) || (puVar3 == (undefined *)0x0)) {
    iVar4 = 0;
  }
  else {
    iVar4 = FUN_007b3334(puVar2,puVar3);
    if (iVar4 == 0) {
      iVar4 = 0;
    }
    else {
      iVar4 = _GroupStruct_GetHandle();
    }
  }
  return iVar4;
}


// --- GetEnemyPlayerHandleByIndex  @00694f50  body=99  c=0/6 ---
//   callees: FUN_0078e3a8, FUN_0078ebd0, GetDMScriptRoot, GetPlayersCollection, ValidatePlayerHandle, _PlayersCollection_FindByName


/* DWS-native: function GetEnemyPlayerHandleByIndex(playerhandle: Integer; index: Integer): Integer
    */

int __stdcall GetEnemyPlayerHandleByIndex(int playerhandle,int index)

{
  undefined4 uVar1;
  TGameSubManager *pTVar2;
  undefined *puVar3;
  DMScriptRoot *root;
  TPlayer *pTVar4;
  int iVar5;
  int iVar6;
  
  iVar6 = 0;
  pTVar2 = (TGameSubManager *)GetDMScriptRoot();
  puVar3 = GetPlayersCollection(pTVar2);
  if (puVar3 != (undefined *)0x0) {
    root = GetDMScriptRoot();
    pTVar4 = ValidatePlayerHandle((undefined *)root,playerhandle);
    if ((pTVar4 != (TPlayer *)0x0) && (-1 < index)) {
      iVar5 = FUN_0078ebd0(pTVar4);
      if (index < iVar5) {
        iVar6 = FUN_0078e3a8(pTVar4,index);
        uVar1 = *(undefined4 *)(iVar6 + 0xc);
        pTVar2 = (TGameSubManager *)GetDMScriptRoot();
        puVar3 = GetPlayersCollection(pTVar2);
        iVar6 = _PlayersCollection_FindByName(puVar3,uVar1);
      }
    }
  }
  return iVar6;
}


// --- GetEnemyPlayerNameByIndex  @00694efc  body=84  c=0/7 ---
//   callees: FUN_0078e3a8, FUN_0078ebd0, GetDMScriptRoot, GetPlayersCollection, _PlayersCollection_FindByName, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetEnemyPlayerNameByIndex(const playername: String; index: Integer): String
    */

char * __stdcall GetEnemyPlayerNameByIndex(char *playername,int index)

{
  TGameSubManager *submanager;
  undefined *puVar1;
  int iVar2;
  char *pcVar3;
  int in_stack_0000000c;
  
  submanager = (TGameSubManager *)GetDMScriptRoot();
  puVar1 = GetPlayersCollection(submanager);
  iVar2 = _PlayersCollection_FindByName(puVar1,index);
  pcVar3 = _System_LStrClr((char **)playername);
  if ((iVar2 != 0) && (-1 < in_stack_0000000c)) {
    pcVar3 = (char *)FUN_0078ebd0(iVar2);
    if (in_stack_0000000c < (int)pcVar3) {
      iVar2 = FUN_0078e3a8(iVar2,in_stack_0000000c);
      _System_LStrAsg((char **)playername,*(char **)(iVar2 + 0xc));
      pcVar3 = playername;
    }
  }
  return pcVar3;
}


// --- GetIsEnemyPlayers  @00694c64  body=82  c=0/4 ---
//   callees: FUN_0078ebd8, GetDMScriptRoot, GetPlayersCollection, _PlayersCollection_FindByName


/* DWS-native: function GetIsEnemyPlayers(const playername1: String; const playername2: String):
   Boolean */

bool __stdcall GetIsEnemyPlayers(char *playername1,char *playername2)

{
  undefined1 uVar1;
  TGameSubManager *pTVar2;
  undefined *puVar3;
  int iVar4;
  undefined4 uVar5;
  
  uVar1 = 0;
  pTVar2 = (TGameSubManager *)GetDMScriptRoot();
  puVar3 = GetPlayersCollection(pTVar2);
  if (puVar3 != (undefined *)0x0) {
    pTVar2 = (TGameSubManager *)GetDMScriptRoot();
    puVar3 = GetPlayersCollection(pTVar2);
    iVar4 = _PlayersCollection_FindByName(puVar3,playername1);
    pTVar2 = (TGameSubManager *)GetDMScriptRoot();
    puVar3 = GetPlayersCollection(pTVar2);
    uVar5 = _PlayersCollection_FindByName(puVar3,playername2);
    if (iVar4 != 0) {
      uVar1 = FUN_0078ebd8(iVar4,uVar5);
    }
  }
  return (bool)uVar1;
}


// --- GetIsEnemyPlayersByHandle  @00694d54  body=72  c=0/4 ---
//   callees: FUN_0078ebd8, GetDMScriptRoot, GetPlayersCollection, ValidatePlayerHandle


/* DWS-native: function GetIsEnemyPlayersByHandle(playerhandle1: Integer; playerhandle2: Integer):
   Boolean */

bool __stdcall GetIsEnemyPlayersByHandle(int playerhandle1,int playerhandle2)

{
  undefined1 uVar1;
  TGameSubManager *submanager;
  undefined *puVar2;
  DMScriptRoot *pDVar3;
  TPlayer *pTVar4;
  TPlayer *pTVar5;
  
  uVar1 = 0;
  submanager = (TGameSubManager *)GetDMScriptRoot();
  puVar2 = GetPlayersCollection(submanager);
  if (puVar2 != (undefined *)0x0) {
    pDVar3 = GetDMScriptRoot();
    pTVar4 = ValidatePlayerHandle((undefined *)pDVar3,playerhandle1);
    pDVar3 = GetDMScriptRoot();
    pTVar5 = ValidatePlayerHandle((undefined *)pDVar3,playerhandle2);
    if (pTVar4 != (TPlayer *)0x0) {
      uVar1 = FUN_0078ebd8(pTVar4,pTVar5);
    }
  }
  return (bool)uVar1;
}


