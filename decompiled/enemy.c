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
//   callees: FUN_00706180, FUN_0078eb98, GetDMScriptRoot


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


// --- GetEnemyGroupBetweenGroupByHandle  @00663fbc  body=71  c=0/4 ---
//   callees: FUN_007060d8, FUN_007b03c0, FUN_007b32ac, GetDMScriptRoot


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


// --- GetEnemyGroupBetweenGroupInMyFOVByHandle  @0066404c  body=74  c=0/4 ---
//   callees: FUN_007060d8, FUN_007b03c0, FUN_007b3490, GetDMScriptRoot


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


// --- GetEnemyGroupBetweenGroupLineByHandle  @00664004  body=71  c=0/4 ---
//   callees: FUN_007060d8, FUN_007b03c0, FUN_007b3334, GetDMScriptRoot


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


// --- GetEnemyPlayerHandleByIndex  @00694f50  body=99  c=0/6 ---
//   callees: FUN_00706180, FUN_0078e3a8, FUN_0078ebd0, FUN_0078f90c, GetDMScriptRoot, GetPlayersCollection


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


// --- GetEnemyPlayerNameByIndex  @00694efc  body=84  c=0/7 ---
//   callees: FUN_0078e3a8, FUN_0078ebd0, FUN_0078f90c, GetDMScriptRoot, GetPlayersCollection, _System_LStrAsg, _System_LStrClr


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
  pcVar3 = (char *)_System_LStrClr(playername);
  if ((iVar2 != 0) && (-1 < in_stack_0000000c)) {
    pcVar3 = (char *)FUN_0078ebd0(iVar2);
    if (in_stack_0000000c < (int)pcVar3) {
      iVar2 = FUN_0078e3a8(iVar2,in_stack_0000000c);
      pcVar3 = (char *)_System_LStrAsg(playername,*(undefined4 *)(iVar2 + 0xc));
    }
  }
  return pcVar3;
}


// --- GetIsEnemyPlayers  @00694c64  body=82  c=0/4 ---
//   callees: FUN_0078ebd8, FUN_0078f90c, GetDMScriptRoot, GetPlayersCollection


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


// --- GetIsEnemyPlayersByHandle  @00694d54  body=72  c=0/4 ---
//   callees: FUN_00706180, FUN_0078ebd8, GetDMScriptRoot, GetPlayersCollection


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


