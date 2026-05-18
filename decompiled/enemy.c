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
  undefined *root;
  TPlayer *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle(root,plhandle);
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
  undefined *puVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,grhandle);
  puVar2 = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle(puVar2,togrhandle);
  if ((puVar1 == (undefined *)0x0) || (puVar2 == (undefined *)0x0)) {
    iVar3 = 0;
  }
  else {
    iVar3 = FUN_007b32ac(puVar1,puVar2);
    if (iVar3 == 0) {
      iVar3 = 0;
    }
    else {
      iVar3 = _GroupStruct_GetHandle();
    }
  }
  return iVar3;
}


// --- GetEnemyGroupBetweenGroupInMyFOVByHandle  @0066404c  body=74  c=0/4 ---
//   callees: FUN_007b3490, GetDMScriptRoot, ResolveTaggedHandle, _GroupStruct_GetHandle


/* DWS-native: function GetEnemyGroupBetweenGroupInMyFOVByHandle(grhandle: Integer; togrhandle:
   Integer; afov: Float): Integer */

int __stdcall GetEnemyGroupBetweenGroupInMyFOVByHandle(int grhandle,int togrhandle,float afov)

{
  undefined *puVar1;
  undefined *puVar2;
  int iVar3;
  undefined4 extraout_ECX;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,grhandle);
  puVar2 = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle(puVar2,togrhandle);
  if ((puVar1 == (undefined *)0x0) || (puVar2 == (undefined *)0x0)) {
    iVar3 = 0;
  }
  else {
    iVar3 = FUN_007b3490(puVar1,puVar2,extraout_ECX,afov);
    if (iVar3 == 0) {
      iVar3 = 0;
    }
    else {
      iVar3 = _GroupStruct_GetHandle();
    }
  }
  return iVar3;
}


// --- GetEnemyGroupBetweenGroupLineByHandle  @00664004  body=71  c=0/4 ---
//   callees: FUN_007b3334, GetDMScriptRoot, ResolveTaggedHandle, _GroupStruct_GetHandle


/* DWS-native: function GetEnemyGroupBetweenGroupLineByHandle(grhandle: Integer; togrhandle:
   Integer): Integer */

int __stdcall GetEnemyGroupBetweenGroupLineByHandle(int grhandle,int togrhandle)

{
  undefined *puVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,grhandle);
  puVar2 = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle(puVar2,togrhandle);
  if ((puVar1 == (undefined *)0x0) || (puVar2 == (undefined *)0x0)) {
    iVar3 = 0;
  }
  else {
    iVar3 = FUN_007b3334(puVar1,puVar2);
    if (iVar3 == 0) {
      iVar3 = 0;
    }
    else {
      iVar3 = _GroupStruct_GetHandle();
    }
  }
  return iVar3;
}


// --- GetEnemyPlayerHandleByIndex  @00694f50  body=99  c=0/6 ---
//   callees: FUN_0078e3a8, FUN_0078ebd0, GetDMScriptRoot, GetPlayersCollection, ValidatePlayerHandle, _PlayersCollection_FindByName


/* DWS-native: function GetEnemyPlayerHandleByIndex(playerhandle: Integer; index: Integer): Integer
    */

int __stdcall GetEnemyPlayerHandleByIndex(int playerhandle,int index)

{
  undefined4 uVar1;
  undefined *puVar2;
  TPlayer *pTVar3;
  int iVar4;
  int iVar5;
  
  iVar5 = 0;
  puVar2 = GetDMScriptRoot();
  puVar2 = GetPlayersCollection(puVar2);
  if (puVar2 != (undefined *)0x0) {
    puVar2 = GetDMScriptRoot();
    pTVar3 = ValidatePlayerHandle(puVar2,playerhandle);
    if ((pTVar3 != (TPlayer *)0x0) && (-1 < index)) {
      iVar4 = FUN_0078ebd0(pTVar3);
      if (index < iVar4) {
        iVar5 = FUN_0078e3a8(pTVar3,index);
        uVar1 = *(undefined4 *)(iVar5 + 0xc);
        puVar2 = GetDMScriptRoot();
        puVar2 = GetPlayersCollection(puVar2);
        iVar5 = _PlayersCollection_FindByName(puVar2,uVar1);
      }
    }
  }
  return iVar5;
}


// --- GetEnemyPlayerNameByIndex  @00694efc  body=84  c=0/7 ---
//   callees: FUN_0078e3a8, FUN_0078ebd0, GetDMScriptRoot, GetPlayersCollection, _PlayersCollection_FindByName, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetEnemyPlayerNameByIndex(const playername: String; index: Integer): String
    */

char * __stdcall GetEnemyPlayerNameByIndex(char *playername,int index)

{
  undefined *puVar1;
  int iVar2;
  char *pcVar3;
  int in_stack_0000000c;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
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
  undefined *puVar2;
  int iVar3;
  undefined4 uVar4;
  
  uVar1 = 0;
  puVar2 = GetDMScriptRoot();
  puVar2 = GetPlayersCollection(puVar2);
  if (puVar2 != (undefined *)0x0) {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetPlayersCollection(puVar2);
    iVar3 = _PlayersCollection_FindByName(puVar2,playername1);
    puVar2 = GetDMScriptRoot();
    puVar2 = GetPlayersCollection(puVar2);
    uVar4 = _PlayersCollection_FindByName(puVar2,playername2);
    if (iVar3 != 0) {
      uVar1 = FUN_0078ebd8(iVar3,uVar4);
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
  undefined *puVar2;
  TPlayer *pTVar3;
  TPlayer *pTVar4;
  
  uVar1 = 0;
  puVar2 = GetDMScriptRoot();
  puVar2 = GetPlayersCollection(puVar2);
  if (puVar2 != (undefined *)0x0) {
    puVar2 = GetDMScriptRoot();
    pTVar3 = ValidatePlayerHandle(puVar2,playerhandle1);
    puVar2 = GetDMScriptRoot();
    pTVar4 = ValidatePlayerHandle(puVar2,playerhandle2);
    if (pTVar3 != (TPlayer *)0x0) {
      uVar1 = FUN_0078ebd8(pTVar3,pTVar4);
    }
  }
  return (bool)uVar1;
}


