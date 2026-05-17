// =============================================================== //
// Bucket: enemy
// Functions: 8
// =============================================================== //
//
// Table of contents:
//   ClearEnemyPlayersByHandle                                    @ 006982b0  body=29, callers=0
//   GetEnemyGroupBetweenGroupByHandle                            @ 00663fbc  body=71, callers=0
//   GetEnemyGroupBetweenGroupInMyFOVByHandle                     @ 0066404c  body=74, callers=0
//   GetEnemyGroupBetweenGroupLineByHandle                        @ 00664004  body=71, callers=0
//   GetEnemyPlayerHandleByIndex                                  @ 00694f50  body=99, callers=0
//   GetEnemyPlayerNameByIndex                                    @ 00694efc  body=84, callers=0
//   GetIsEnemyPlayers                                            @ 00694c64  body=82, callers=0
//   GetIsEnemyPlayersByHandle                                    @ 00694d54  body=72, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006982b0
// name:      ClearEnemyPlayersByHandle
// signature: DWS-native: procedure ClearEnemyPlayersByHandle(plhandle: Integer)
// body_size: 29
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0078eb98, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ClearEnemyPlayersByHandle(plhandle: Integer) */

void __stdcall ClearEnemyPlayersByHandle(int plhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    FUN_0078eb98();
  }
  return;
}


// ====================================================================== //
// addr:      00663fbc
// name:      GetEnemyGroupBetweenGroupByHandle
// signature: DWS-native: function GetEnemyGroupBetweenGroupByHandle(grhandle: Integer; togrhandle: Integer): Integer
// body_size: 71
// callers (0): (none)
// callees (4): FUN_007060d8, FUN_007b03c0, FUN_007b32ac, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetEnemyGroupBetweenGroupByHandle(grhandle: Integer; togrhandle: Integer):
   Integer */

int __stdcall GetEnemyGroupBetweenGroupByHandle(int grhandle,int togrhandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  uVar1 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar1,togrhandle);
  if ((iVar2 == 0) || (iVar3 == 0)) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007b32ac(iVar2,iVar3);
    if (iVar2 == 0) {
      iVar2 = 0;
    }
    else {
      iVar2 = FUN_007b03c0();
    }
  }
  return iVar2;
}


// ====================================================================== //
// addr:      0066404c
// name:      GetEnemyGroupBetweenGroupInMyFOVByHandle
// signature: DWS-native: function GetEnemyGroupBetweenGroupInMyFOVByHandle(grhandle: Integer; togrhandle: Integer; afov: Float): Integer
// body_size: 74
// callers (0): (none)
// callees (4): FUN_007060d8, FUN_007b03c0, FUN_007b3490, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetEnemyGroupBetweenGroupInMyFOVByHandle(grhandle: Integer; togrhandle:
   Integer; afov: Float): Integer */

int __stdcall GetEnemyGroupBetweenGroupInMyFOVByHandle(int grhandle,int togrhandle,float afov)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  undefined4 extraout_ECX;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  uVar1 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar1,togrhandle);
  if ((iVar2 == 0) || (iVar3 == 0)) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007b3490(iVar2,iVar3,extraout_ECX,afov);
    if (iVar2 == 0) {
      iVar2 = 0;
    }
    else {
      iVar2 = FUN_007b03c0();
    }
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00664004
// name:      GetEnemyGroupBetweenGroupLineByHandle
// signature: DWS-native: function GetEnemyGroupBetweenGroupLineByHandle(grhandle: Integer; togrhandle: Integer): Integer
// body_size: 71
// callers (0): (none)
// callees (4): FUN_007060d8, FUN_007b03c0, FUN_007b3334, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetEnemyGroupBetweenGroupLineByHandle(grhandle: Integer; togrhandle:
   Integer): Integer */

int __stdcall GetEnemyGroupBetweenGroupLineByHandle(int grhandle,int togrhandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  uVar1 = GetDMScriptRoot();
  iVar3 = FUN_007060d8(uVar1,togrhandle);
  if ((iVar2 == 0) || (iVar3 == 0)) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007b3334(iVar2,iVar3);
    if (iVar2 == 0) {
      iVar2 = 0;
    }
    else {
      iVar2 = FUN_007b03c0();
    }
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00694f50
// name:      GetEnemyPlayerHandleByIndex
// signature: DWS-native: function GetEnemyPlayerHandleByIndex(playerhandle: Integer; index: Integer): Integer
// body_size: 99
// callers (0): (none)
// callees (6): FUN_00706180, FUN_0078e3a8, FUN_0078ebd0, FUN_0078f90c, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetEnemyPlayerHandleByIndex(playerhandle: Integer; index: Integer): Integer
    */

int __stdcall GetEnemyPlayerHandleByIndex(int playerhandle,int index)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 uVar4;
  int iVar5;
  
  iVar5 = 0;
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    uVar2 = GetDMScriptRoot();
    iVar1 = FUN_00706180(uVar2,playerhandle);
    if ((iVar1 != 0) && (-1 < index)) {
      iVar3 = FUN_0078ebd0(iVar1);
      if (index < iVar3) {
        iVar1 = FUN_0078e3a8(iVar1,index);
        uVar2 = *(undefined4 *)(iVar1 + 0xc);
        GetDMScriptRoot();
        uVar4 = GetPlayersCollection();
        iVar5 = FUN_0078f90c(uVar4,uVar2);
      }
    }
  }
  return iVar5;
}


// ====================================================================== //
// addr:      00694efc
// name:      GetEnemyPlayerNameByIndex
// signature: DWS-native: function GetEnemyPlayerNameByIndex(const playername: String; index: Integer): String
// body_size: 84
// callers (0): (none)
// callees (7): FUN_00405400, FUN_00405454, FUN_0078e3a8, FUN_0078ebd0, FUN_0078f90c, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetEnemyPlayerNameByIndex(const playername: String; index: Integer): String
    */

char * __stdcall GetEnemyPlayerNameByIndex(char *playername,int index)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  int in_stack_0000000c;
  
  GetDMScriptRoot();
  uVar1 = GetPlayersCollection();
  iVar2 = FUN_0078f90c(uVar1,index);
  pcVar3 = (char *)FUN_00405400(playername);
  if ((iVar2 != 0) && (-1 < in_stack_0000000c)) {
    pcVar3 = (char *)FUN_0078ebd0(iVar2);
    if (in_stack_0000000c < (int)pcVar3) {
      iVar2 = FUN_0078e3a8(iVar2,in_stack_0000000c);
      pcVar3 = (char *)FUN_00405454(playername,*(undefined4 *)(iVar2 + 0xc));
    }
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00694c64
// name:      GetIsEnemyPlayers
// signature: DWS-native: function GetIsEnemyPlayers(const playername1: String; const playername2: String): Boolean
// body_size: 82
// callers (0): (none)
// callees (4): FUN_0078ebd8, FUN_0078f90c, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetIsEnemyPlayers(const playername1: String; const playername2: String):
   Boolean */

bool __stdcall GetIsEnemyPlayers(char *playername1,char *playername2)

{
  undefined1 uVar1;
  int iVar2;
  undefined4 uVar3;
  
  uVar1 = 0;
  GetDMScriptRoot();
  iVar2 = GetPlayersCollection();
  if (iVar2 != 0) {
    GetDMScriptRoot();
    uVar3 = GetPlayersCollection();
    iVar2 = FUN_0078f90c(uVar3,playername1);
    GetDMScriptRoot();
    uVar3 = GetPlayersCollection();
    uVar3 = FUN_0078f90c(uVar3,playername2);
    if (iVar2 != 0) {
      uVar1 = FUN_0078ebd8(iVar2,uVar3);
    }
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00694d54
// name:      GetIsEnemyPlayersByHandle
// signature: DWS-native: function GetIsEnemyPlayersByHandle(playerhandle1: Integer; playerhandle2: Integer): Boolean
// body_size: 72
// callers (0): (none)
// callees (4): FUN_00706180, FUN_0078ebd8, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetIsEnemyPlayersByHandle(playerhandle1: Integer; playerhandle2: Integer):
   Boolean */

bool __stdcall GetIsEnemyPlayersByHandle(int playerhandle1,int playerhandle2)

{
  undefined1 uVar1;
  int iVar2;
  undefined4 uVar3;
  
  uVar1 = 0;
  GetDMScriptRoot();
  iVar2 = GetPlayersCollection();
  if (iVar2 != 0) {
    uVar3 = GetDMScriptRoot();
    iVar2 = FUN_00706180(uVar3,playerhandle1);
    uVar3 = GetDMScriptRoot();
    uVar3 = FUN_00706180(uVar3,playerhandle2);
    if (iVar2 != 0) {
      uVar1 = FUN_0078ebd8(iVar2,uVar3);
    }
  }
  return (bool)uVar1;
}


