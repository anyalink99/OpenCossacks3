// =============================================================== //
// Bucket: player/_misc
// Functions: 93
// =============================================================== //
//
// Table of contents:
//   AddPlayerEnemyPlayerByHandle                                 @ 006981d0  body=54, callers=0
//   AddPlayerFriendPlayerByHandle                                @ 00698208  body=54, callers=0
//   CreatePlayerFirst                                            @ 00694ae0  body=87, callers=0
//   CreatePlayerInsert                                           @ 00694b38  body=94, callers=0
//   DeletePlayerByHandle                                         @ 00698188  body=70, callers=0
//   DeletePlayerEnemyPlayerByHandle                              @ 00698240  body=54, callers=0
//   DeletePlayerFriendPlayerByHandle                             @ 00698278  body=54, callers=0
//   GetPlayerArmiesCalcNeededByHandle                            @ 00697458  body=52, callers=0
//   GetPlayerArmiesCountByHandle                                 @ 00696624  body=52, callers=0
//   GetPlayerBoolValueByHandle                                   @ 006942f4  body=39, callers=0
//   GetPlayerBoolValueIndByHandle                                @ 00694450  body=39, callers=0
//   GetPlayerControlMode                                         @ 006944fc  body=77, callers=0
//   GetPlayerControlModeByHandle                                 @ 00694590  body=54, callers=0
//   GetPlayerControlModeByIndex                                  @ 006948d4  body=75, callers=0
//   GetPlayerControlModeIntByHandle                              @ 006945f8  body=32, callers=0
//   GetPlayerCountOfEnemyPlayers                                 @ 00694ea0  body=38, callers=0
//   GetPlayerCountOfEnemyPlayersByHandle                         @ 00694ec8  body=51, callers=0
//   GetPlayerCountOfFriendPlayersByHandle                        @ 00694fb4  body=33, callers=0
//   GetPlayerCountOfGameObjects                                  @ 00694758  body=56, callers=0
//   GetPlayerCountOfGroupsByHandle                               @ 00699d60  body=54, callers=0
//   GetPlayerCountOfGroupsByName                                 @ 00699cec  body=102, callers=0
//   GetPlayerCubeRandomValue                                     @ 00696258  body=57, callers=0
//   GetPlayerCurrentPlHandle                                     @ 00697330  body=28, callers=0
//   GetPlayerEnabled                                             @ 00694108  body=56, callers=0
//   GetPlayerEnemyArmyDistanceToPointByHandle                    @ 0069862c  body=57, callers=0
//   GetPlayerFirstCubeByHandle                                   @ 006961f8  body=47, callers=0
//   GetPlayerFloatValueByHandle                                  @ 006942c0  body=49, callers=0
//   GetPlayerFloatValueIndByHandle                               @ 006943f4  body=51, callers=0
//   GetPlayerGRHandleInArmyByHandle                              @ 00696690  body=84, callers=0
//   GetPlayerGlobalAfterLoadStateName                            @ 0069a144  body=52, callers=0
//   GetPlayerGlobalBeforeSaveStateName                           @ 0069a0b4  body=52, callers=0
//   GetPlayerGrHandle                                            @ 006973d4  body=36, callers=0
//   GetPlayerGrHandleByHandle                                    @ 006973f8  body=48, callers=0
//   GetPlayerGroupsAfterLoadStateName                            @ 0069a264  body=52, callers=0
//   GetPlayerGroupsBeforeSaveStateName                           @ 0069a1d4  body=52, callers=0
//   GetPlayerGroupsCountInArmyByHandle                           @ 00696658  body=55, callers=0
//   GetPlayerHandleByIndex                                       @ 006948a0  body=49, callers=0
//   GetPlayerHandleByName                                        @ 0069503c  body=25, callers=0
//   GetPlayerHandleInterfaceIO                                   @ 00694a08  body=35, callers=0
//   GetPlayerIndexByHandle                                       @ 006962fc  body=38, callers=0
//   GetPlayerIndexInterfaceIO                                    @ 00694a2c  body=41, callers=0
//   GetPlayerIntValueByHandle                                    @ 00694270  body=39, callers=0
//   GetPlayerIntValueIndByHandle                                 @ 006943a4  body=39, callers=0
//   GetPlayerNameByControlMode                                   @ 00694944  body=126, callers=0
//   GetPlayerNameByHandle                                        @ 006962c8  body=50, callers=0
//   GetPlayerNameByIndex                                         @ 00694814  body=75, callers=0
//   GetPlayerNameInterfaceIO                                     @ 006949c4  body=68, callers=0
//   GetPlayerRaceIndexByHandle                                   @ 0069834c  body=36, callers=0
//   GetPlayerRaceNameByHandle                                    @ 006982f0  body=55, callers=0
//   GetPlayerRaceTagByHandle                                     @ 00698328  body=34, callers=0
//   GetPlayerSecondCubeByHandle                                  @ 00696228  body=47, callers=0
//   GetPlayerStateMachineHandle                                  @ 006c5324  body=31, callers=0
//   GetPlayerStatic                                              @ 00694178  body=54, callers=0
//   GetPlayerValueByHandle                                       @ 00694210  body=53, callers=0
//   GetPlayerValueIndByHandle                                    @ 0069436c  body=55, callers=0
//   IsPlayerByHandle                                             @ 0060de24  body=25, callers=0
//   PlayerAddArmyByHandle                                        @ 006976a8  body=78, callers=0
//   PlayerAddGroupToArmyByHandle                                 @ 006976f8  body=142, callers=0
//   PlayerCalcGroupsInArmiesByHandle                             @ 00696324  body=48, callers=0
//   PlayerCalcRectangleInArmyByHandle                            @ 00696388  body=55, callers=0
//   PlayerCalcRectangleInArmyExtByHandle                         @ 006963f8  body=57, callers=0
//   PlayerCalcRectanglesInArmiesByHandle                         @ 00696354  body=52, callers=0
//   PlayerCalcRectanglesInArmiesExtByHandle                      @ 006963c0  body=54, callers=0
//   PlayerCastCubes2d6ByHandle                                   @ 006961cc  body=43, callers=0
//   PlayerExecuteStateByHandle                                   @ 006944a0  body=80, callers=0
//   PlayerGetArmySegmentDistanceByHandle                         @ 006993a8  body=147, callers=0
//   PlayerMoveToPlayerByHandle                                   @ 00698668  body=251, callers=0
//   PlayerRemoveArmyByHandle                                     @ 00697660  body=71, callers=0
//   PlayerRemoveGroupFromArmyByHandle                            @ 006966e4  body=86, callers=0
//   PlayerSaveCurrentArmiesRectanglesByHandle                    @ 00697428  body=48, callers=0
//   PlayerSwitchToByHandle                                       @ 006ac904  body=32, callers=0
//   SetPlayerBoolValueByHandle                                   @ 0069431c  body=38, callers=0
//   SetPlayerBoolValueIndByHandle                                @ 00694478  body=38, callers=0
//   SetPlayerControlMode                                         @ 0069454c  body=68, callers=0
//   SetPlayerControlModeByHandle                                 @ 006945c8  body=45, callers=0
//   SetPlayerControlModeIntByHandle                              @ 00694618  body=32, callers=0
//   SetPlayerEnabled                                             @ 00694140  body=53, callers=0
//   SetPlayerFloatValueByHandle                                  @ 00694298  body=38, callers=0
//   SetPlayerFloatValueIndByHandle                               @ 00694428  body=38, callers=0
//   SetPlayerGlobalAfterLoadStateName                            @ 0069a178  body=78, callers=0
//   SetPlayerGlobalBeforeSaveStateName                           @ 0069a0e8  body=78, callers=0
//   SetPlayerGroupsAfterLoadStateName                            @ 0069a298  body=78, callers=0
//   SetPlayerGroupsBeforeSaveStateName                           @ 0069a208  body=78, callers=0
//   SetPlayerHandleInterfaceIO                                   @ 00694a58  body=46, callers=0
//   SetPlayerIntValueByHandle                                    @ 00694248  body=38, callers=0
//   SetPlayerIntValueIndByHandle                                 @ 006943cc  body=38, callers=0
//   SetPlayerNameByIndex                                         @ 00694860  body=62, callers=0
//   SetPlayerRaceIndexByHandle                                   @ 006983f8  body=101, callers=0
//   SetPlayerRaceNameByHandle                                    @ 00698370  body=67, callers=0
//   SetPlayerRaceTagByHandle                                     @ 006983b4  body=67, callers=0
//   SetPlayerStatic                                              @ 006941b0  body=53, callers=0
//   SetPlayerValueByHandle                                       @ 006941e8  body=38, callers=0
//   SetPlayerValueIndByHandle                                    @ 00694344  body=38, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006981d0
// name:      AddPlayerEnemyPlayerByHandle
// signature: DWS-native: procedure AddPlayerEnemyPlayerByHandle(plhandle, enemyplhandle: Integer)
// body_size: 54
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0078eba4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure AddPlayerEnemyPlayerByHandle(plhandle, enemyplhandle: Integer) */

void __stdcall AddPlayerEnemyPlayerByHandle(int plhandle,int enemyplhandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  uVar1 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar1,enemyplhandle);
  if ((iVar2 != 0) && (iVar3 != 0)) {
    FUN_0078eba4(iVar2,iVar3);
  }
  return;
}


// ====================================================================== //
// addr:      00698208
// name:      AddPlayerFriendPlayerByHandle
// signature: DWS-native: procedure AddPlayerFriendPlayerByHandle(plhandle, friendplhandle: Integer)
// body_size: 54
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0078eb44, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure AddPlayerFriendPlayerByHandle(plhandle, friendplhandle: Integer) */

void __stdcall AddPlayerFriendPlayerByHandle(int plhandle,int friendplhandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  uVar1 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar1,friendplhandle);
  if ((iVar2 != 0) && (iVar3 != 0)) {
    FUN_0078eb44(iVar2,iVar3);
  }
  return;
}


// ====================================================================== //
// addr:      00694ae0
// name:      CreatePlayerFirst
// signature: DWS-native: function CreatePlayerFirst(const playername, racename, controlmode: String): Integer
// body_size: 87
// callers (0): (none)
// callees (8): FUN_00405454, FUN_00572df0, FUN_00710068, FUN_0078e320, FUN_0078e444, FUN_0078fe5c, FUN_00846de4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function CreatePlayerFirst(const playername, racename, controlmode: String): Integer
    */

int __stdcall CreatePlayerFirst(char *playername,char *racename,char *controlmode)

{
  int iVar1;
  int iVar2;
  undefined4 uVar3;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0078fe5c(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x60));
  iVar2 = GetDMScriptRoot();
  uVar3 = FUN_00710068(*(undefined4 *)(iVar2 + 0x4c));
  uVar3 = FUN_00572df0(uVar3,racename);
  FUN_0078e320(iVar1,uVar3);
  FUN_00405454(iVar1 + 0xc,playername);
  uVar3 = FUN_00846de4(controlmode);
  FUN_0078e444(iVar1,uVar3);
  return iVar1;
}


// ====================================================================== //
// addr:      00694b38
// name:      CreatePlayerInsert
// signature: DWS-native: function CreatePlayerInsert(const playername, racename, controlmode: String; const index: Integer): Integer
// body_size: 94
// callers (0): (none)
// callees (8): FUN_00405454, FUN_00572df0, FUN_00710068, FUN_0078e320, FUN_0078e444, FUN_0078fe84, FUN_00846de4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function CreatePlayerInsert(const playername, racename, controlmode: String; const
   index: Integer): Integer */

int __stdcall CreatePlayerInsert(char *playername,char *racename,char *controlmode,int index)

{
  int iVar1;
  int iVar2;
  undefined4 uVar3;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0078fe84(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x60),index);
  if (iVar1 != 0) {
    iVar2 = GetDMScriptRoot();
    uVar3 = FUN_00710068(*(undefined4 *)(iVar2 + 0x4c));
    uVar3 = FUN_00572df0(uVar3,racename);
    FUN_0078e320(iVar1,uVar3);
    FUN_00405454(iVar1 + 0xc,playername);
    uVar3 = FUN_00846de4(controlmode);
    FUN_0078e444(iVar1,uVar3);
  }
  return iVar1;
}


// ====================================================================== //
// addr:      00698188
// name:      DeletePlayerByHandle
// signature: DWS-native: procedure DeletePlayerByHandle(plhandle: Integer)
// body_size: 70
// callers (0): (none)
// callees (5): FUN_005d8460, FUN_00706180, FUN_007101f0, FUN_0078ff98, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure DeletePlayerByHandle(plhandle: Integer) */

void __stdcall DeletePlayerByHandle(int plhandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_007101f0(*(undefined4 *)(iVar3 + 0x4c));
    FUN_005d8460(*(undefined4 *)(iVar3 + 0xe8));
    iVar3 = GetDMScriptRoot();
    FUN_0078ff98(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x60),iVar2);
  }
  return;
}


// ====================================================================== //
// addr:      00698240
// name:      DeletePlayerEnemyPlayerByHandle
// signature: DWS-native: procedure DeletePlayerEnemyPlayerByHandle(plhandle, enemyplhandle: Integer)
// body_size: 54
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0078ebc4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure DeletePlayerEnemyPlayerByHandle(plhandle, enemyplhandle: Integer) */

void __stdcall DeletePlayerEnemyPlayerByHandle(int plhandle,int enemyplhandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  uVar1 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar1,enemyplhandle);
  if ((iVar2 != 0) && (iVar3 != 0)) {
    FUN_0078ebc4(iVar2,iVar3);
  }
  return;
}


// ====================================================================== //
// addr:      00698278
// name:      DeletePlayerFriendPlayerByHandle
// signature: DWS-native: procedure DeletePlayerFriendPlayerByHandle(plhandle, friendplhandle: Integer)
// body_size: 54
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0078eb64, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure DeletePlayerFriendPlayerByHandle(plhandle, friendplhandle: Integer) */

void __stdcall DeletePlayerFriendPlayerByHandle(int plhandle,int friendplhandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  uVar1 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar1,friendplhandle);
  if ((iVar2 != 0) && (iVar3 != 0)) {
    FUN_0078eb64(iVar2,iVar3);
  }
  return;
}


// ====================================================================== //
// addr:      00697458
// name:      GetPlayerArmiesCalcNeededByHandle
// signature: DWS-native: function GetPlayerArmiesCalcNeededByHandle(plhandle: Integer; enemyarmies: Boolean): Boolean
// body_size: 52
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0078d808, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerArmiesCalcNeededByHandle(plhandle: Integer; enemyarmies: Boolean):
   Boolean */

bool __stdcall GetPlayerArmiesCalcNeededByHandle(int plhandle,bool enemyarmies)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else if (enemyarmies) {
    uVar1 = FUN_0078d808(*(undefined4 *)(iVar3 + 0x6c));
  }
  else {
    uVar1 = FUN_0078d808(*(undefined4 *)(iVar3 + 0x68));
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00696624
// name:      GetPlayerArmiesCountByHandle
// signature: DWS-native: function GetPlayerArmiesCountByHandle(plhandle: Integer; enemyarmies: Boolean): Integer
// body_size: 52
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0078a374, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerArmiesCountByHandle(plhandle: Integer; enemyarmies: Boolean):
   Integer */

int __stdcall GetPlayerArmiesCountByHandle(int plhandle,bool enemyarmies)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else if (enemyarmies) {
    iVar2 = FUN_0078a374(*(undefined4 *)(iVar2 + 0x6c));
  }
  else {
    iVar2 = FUN_0078a374(*(undefined4 *)(iVar2 + 0x68));
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006942f4
// name:      GetPlayerBoolValueByHandle
// signature: DWS-native: function GetPlayerBoolValueByHandle(plhandle: Integer; const key: String): Boolean
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0086414c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerBoolValueByHandle(plhandle: Integer; const key: String): Boolean */

bool __stdcall GetPlayerBoolValueByHandle(int plhandle,char *key)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_0086414c(*(undefined4 *)(iVar3 + 0x24),key);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00694450
// name:      GetPlayerBoolValueIndByHandle
// signature: DWS-native: function GetPlayerBoolValueIndByHandle(plhandle: Integer; index: Integer): Boolean
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00706180, FUN_008643a8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerBoolValueIndByHandle(plhandle: Integer; index: Integer): Boolean */

bool __stdcall GetPlayerBoolValueIndByHandle(int plhandle,int index)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_008643a8(*(undefined4 *)(iVar3 + 0x24),index);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006944fc
// name:      GetPlayerControlMode
// signature: DWS-native: function GetPlayerControlMode(const playername: String): String
// body_size: 77
// callers (0): (none)
// callees (4): FUN_0078f90c, FUN_00846dc4, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetPlayerControlMode(const playername: String): String */

char * __stdcall GetPlayerControlMode(char *playername)

{
  int iVar1;
  undefined4 uVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    GetDMScriptRoot();
    uVar2 = GetPlayersCollection();
    iVar1 = FUN_0078f90c(uVar2,in_stack_00000008);
  }
  if (iVar1 == 0) {
    pcVar3 = (char *)FUN_00846dc4(0,playername);
  }
  else {
    pcVar3 = (char *)FUN_00846dc4(*(undefined1 *)(iVar1 + 0x1c),playername);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00694590
// name:      GetPlayerControlModeByHandle
// signature: DWS-native: function GetPlayerControlModeByHandle(plhandle: Integer): String
// body_size: 54
// callers (0): (none)
// callees (3): FUN_00706180, FUN_00846dc4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerControlModeByHandle(plhandle: Integer): String */

char * __stdcall GetPlayerControlModeByHandle(int plhandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00846dc4(0,plhandle);
  }
  else {
    pcVar3 = (char *)FUN_00846dc4(*(undefined1 *)(iVar2 + 0x1c),plhandle);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006948d4
// name:      GetPlayerControlModeByIndex
// signature: DWS-native: function GetPlayerControlModeByIndex(playerindex: Integer): String
// body_size: 75
// callers (0): (none)
// callees (5): FUN_00405400, FUN_0078f8e4, FUN_00846dc4, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetPlayerControlModeByIndex(playerindex: Integer): String */

char * __stdcall GetPlayerControlModeByIndex(int playerindex)

{
  int iVar1;
  undefined4 uVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    GetDMScriptRoot();
    uVar2 = GetPlayersCollection();
    iVar1 = FUN_0078f8e4(uVar2,in_stack_00000008);
  }
  if (iVar1 == 0) {
    pcVar3 = (char *)FUN_00405400(playerindex);
  }
  else {
    pcVar3 = (char *)FUN_00846dc4(*(undefined1 *)(iVar1 + 0x1c),playerindex);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006945f8
// name:      GetPlayerControlModeIntByHandle
// signature: DWS-native: function GetPlayerControlModeIntByHandle(plhandle: Integer): Integer
// body_size: 32
// callers (0): (none)
// callees (2): FUN_00706180, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerControlModeIntByHandle(plhandle: Integer): Integer */

int __stdcall GetPlayerControlModeIntByHandle(int plhandle)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 == 0) {
    uVar3 = 0;
  }
  else {
    uVar3 = (uint)*(byte *)(iVar2 + 0x1c);
  }
  return uVar3;
}


// ====================================================================== //
// addr:      00694ea0
// name:      GetPlayerCountOfEnemyPlayers
// signature: DWS-native: function GetPlayerCountOfEnemyPlayers(const playername: String): Integer
// body_size: 38
// callers (0): (none)
// callees (4): FUN_0078ebd0, FUN_0078f90c, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetPlayerCountOfEnemyPlayers(const playername: String): Integer */

int __stdcall GetPlayerCountOfEnemyPlayers(char *playername)

{
  undefined4 uVar1;
  int iVar2;
  
  GetDMScriptRoot();
  uVar1 = GetPlayersCollection();
  iVar2 = FUN_0078f90c(uVar1,playername);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_0078ebd0();
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00694ec8
// name:      GetPlayerCountOfEnemyPlayersByHandle
// signature: DWS-native: function GetPlayerCountOfEnemyPlayersByHandle(playerhandle: Integer): Integer
// body_size: 51
// callers (0): (none)
// callees (4): FUN_00706180, FUN_0078ebd0, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetPlayerCountOfEnemyPlayersByHandle(playerhandle: Integer): Integer */

int __stdcall GetPlayerCountOfEnemyPlayersByHandle(int playerhandle)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  
  iVar3 = 0;
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    uVar2 = GetDMScriptRoot();
    iVar1 = FUN_00706180(uVar2,playerhandle);
    if (iVar1 != 0) {
      iVar3 = FUN_0078ebd0();
    }
  }
  return iVar3;
}


// ====================================================================== //
// addr:      00694fb4
// name:      GetPlayerCountOfFriendPlayersByHandle
// signature: DWS-native: function GetPlayerCountOfFriendPlayersByHandle(playerhandle: Integer): Integer
// body_size: 33
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0078eb70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerCountOfFriendPlayersByHandle(playerhandle: Integer): Integer */

int __stdcall GetPlayerCountOfFriendPlayersByHandle(int playerhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,playerhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_0078eb70();
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00694758
// name:      GetPlayerCountOfGameObjects
// signature: DWS-native: function GetPlayerCountOfGameObjects(const playername: String): Integer
// body_size: 56
// callers (0): (none)
// callees (4): FUN_0078edec, FUN_0078f90c, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetPlayerCountOfGameObjects(const playername: String): Integer */

int __stdcall GetPlayerCountOfGameObjects(char *playername)

{
  int iVar1;
  undefined4 uVar2;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    GetDMScriptRoot();
    uVar2 = GetPlayersCollection();
    iVar1 = FUN_0078f90c(uVar2,playername);
  }
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = FUN_0078edec();
  }
  return iVar1;
}


// ====================================================================== //
// addr:      00699d60
// name:      GetPlayerCountOfGroupsByHandle
// signature: DWS-native: function GetPlayerCountOfGroupsByHandle(plhandle: Integer): Integer
// body_size: 54
// callers (0): (none)
// callees (4): FUN_00425ddc, FUN_00706180, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetPlayerCountOfGroupsByHandle(plhandle: Integer): Integer */

int __stdcall GetPlayerCountOfGroupsByHandle(int plhandle)

{
  int iVar1;
  undefined4 uVar2;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    uVar2 = GetDMScriptRoot();
    iVar1 = FUN_00706180(uVar2,plhandle);
    if (iVar1 == 0) {
      iVar1 = 0;
    }
    else {
      iVar1 = FUN_00425ddc(*(undefined4 *)(iVar1 + 0x30));
    }
  }
  return iVar1;
}


// ====================================================================== //
// addr:      00699cec
// name:      GetPlayerCountOfGroupsByName
// signature: DWS-native: function GetPlayerCountOfGroupsByName(plname: String): Integer
// body_size: 102
// callers (0): (none)
// callees (6): FUN_00405400, FUN_004058b0, FUN_00425ddc, FUN_0078f90c, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetPlayerCountOfGroupsByName(plname: String): Integer */

int __stdcall GetPlayerCountOfGroupsByName(char *plname)

{
  undefined1 *puVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x699cf8;
  FUN_004058b0(plname);
  puStack_10 = &LAB_00699d52;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  GetDMScriptRoot();
  iVar2 = GetPlayersCollection();
  if (iVar2 != 0) {
    GetDMScriptRoot();
    uVar3 = GetPlayersCollection();
    iVar2 = FUN_0078f90c(uVar3,plname);
    if (iVar2 != 0) {
      FUN_00425ddc(*(undefined4 *)(iVar2 + 0x30));
    }
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_00699d59;
  puStack_10 = (undefined1 *)0x699d51;
  iVar2 = FUN_00405400(&plname,uStack_14,puVar1);
  return iVar2;
}


// ====================================================================== //
// addr:      00696258
// name:      GetPlayerCubeRandomValue
// signature: DWS-native: function GetPlayerCubeRandomValue(playerhandle: Integer): Float
// body_size: 57
// callers (0): (none)
// callees (4): FUN_00706180, FUN_0078e2bc, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetPlayerCubeRandomValue(playerhandle: Integer): Float */

float __stdcall GetPlayerCubeRandomValue(int playerhandle)

{
  int iVar1;
  undefined4 uVar2;
  float fVar3;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  fVar3 = 0.0;
  if (iVar1 != 0) {
    uVar2 = GetDMScriptRoot();
    iVar1 = FUN_00706180(uVar2,playerhandle);
    fVar3 = 0.0;
    if (iVar1 != 0) {
      fVar3 = (float)FUN_0078e2bc();
    }
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00697330
// name:      GetPlayerCurrentPlHandle
// signature: DWS-native: function GetPlayerCurrentPlHandle(): Integer
// body_size: 28
// callers (0): (none)
// callees (3): FUN_00705d38, FUN_00705d90, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerCurrentPlHandle(): Integer */

int __stdcall GetPlayerCurrentPlHandle(void)

{
  char cVar1;
  int iVar2;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d90();
  if (cVar1 != '\0') {
    GetDMScriptRoot();
    iVar2 = FUN_00705d38();
    return iVar2;
  }
  return 0;
}


// ====================================================================== //
// addr:      00694108
// name:      GetPlayerEnabled
// signature: DWS-native: function GetPlayerEnabled(const playername: String): Boolean
// body_size: 56
// callers (0): (none)
// callees (4): FUN_0078e2f8, FUN_0078f90c, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetPlayerEnabled(const playername: String): Boolean */

bool __stdcall GetPlayerEnabled(char *playername)

{
  undefined1 uVar1;
  int iVar2;
  undefined4 uVar3;
  
  GetDMScriptRoot();
  iVar2 = GetPlayersCollection();
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    GetDMScriptRoot();
    uVar3 = GetPlayersCollection();
    iVar2 = FUN_0078f90c(uVar3,playername);
  }
  if (iVar2 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_0078e2f8();
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      0069862c
// name:      GetPlayerEnemyArmyDistanceToPointByHandle
// signature: DWS-native: function GetPlayerEnemyArmyDistanceToPointByHandle(plhandle: Integer; armyindex: Integer; px, pz: Float): Float
// body_size: 57
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0078c510, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerEnemyArmyDistanceToPointByHandle(plhandle: Integer; armyindex:
   Integer; px, pz: Float): Float */

float __stdcall
GetPlayerEnemyArmyDistanceToPointByHandle(int plhandle,int armyindex,float px,float pz)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = (float)FUN_0078c510(*(undefined4 *)(iVar2 + 0x6c),armyindex);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      006961f8
// name:      GetPlayerFirstCubeByHandle
// signature: DWS-native: function GetPlayerFirstCubeByHandle(playerhandle: Integer): Integer
// body_size: 47
// callers (0): (none)
// callees (3): FUN_00706180, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetPlayerFirstCubeByHandle(playerhandle: Integer): Integer */

int __stdcall GetPlayerFirstCubeByHandle(int playerhandle)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  
  iVar3 = 0;
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    uVar2 = GetDMScriptRoot();
    iVar1 = FUN_00706180(uVar2,playerhandle);
    if (iVar1 != 0) {
      iVar3 = *(int *)(iVar1 + 0x50);
    }
  }
  return iVar3;
}


// ====================================================================== //
// addr:      006942c0
// name:      GetPlayerFloatValueByHandle
// signature: DWS-native: function GetPlayerFloatValueByHandle(plhandle: Integer; const key: String): Float
// body_size: 49
// callers (0): (none)
// callees (3): FUN_00706180, FUN_00863fdc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerFloatValueByHandle(plhandle: Integer; const key: String): Float */

float __stdcall GetPlayerFloatValueByHandle(int plhandle,char *key)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  fVar3 = 0.0;
  if (iVar2 != 0) {
    fVar3 = (float)FUN_00863fdc(*(undefined4 *)(iVar2 + 0x24),key);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      006943f4
// name:      GetPlayerFloatValueIndByHandle
// signature: DWS-native: function GetPlayerFloatValueIndByHandle(plhandle: Integer; index: Integer): Float
// body_size: 51
// callers (0): (none)
// callees (3): FUN_00706180, FUN_00864238, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerFloatValueIndByHandle(plhandle: Integer; index: Integer): Float */

float __stdcall GetPlayerFloatValueIndByHandle(int plhandle,int index)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = (float)FUN_00864238(*(undefined4 *)(iVar2 + 0x24),index);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00696690
// name:      GetPlayerGRHandleInArmyByHandle
// signature: DWS-native: function GetPlayerGRHandleInArmyByHandle(plhandle: Integer; armyindex: Integer; groupindex: Integer; enemyarmy: Boolean): Integer
// body_size: 84
// callers (0): (none)
// callees (4): FUN_00706180, FUN_0078a3f4, FUN_007b03c0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerGRHandleInArmyByHandle(plhandle: Integer; armyindex: Integer;
   groupindex: Integer; enemyarmy: Boolean): Integer */

int __stdcall
GetPlayerGRHandleInArmyByHandle(int plhandle,int armyindex,int groupindex,bool enemyarmy)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else if (enemyarmy) {
    FUN_0078a3f4(*(undefined4 *)(iVar2 + 0x6c),armyindex,groupindex);
    iVar2 = FUN_007b03c0();
  }
  else {
    FUN_0078a3f4(*(undefined4 *)(iVar2 + 0x68),armyindex,groupindex);
    iVar2 = FUN_007b03c0();
  }
  return iVar2;
}


// ====================================================================== //
// addr:      0069a144
// name:      GetPlayerGlobalAfterLoadStateName
// signature: DWS-native: function GetPlayerGlobalAfterLoadStateName(plhnd: Integer): String
// body_size: 52
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00706180, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerGlobalAfterLoadStateName(plhnd: Integer): String */

char * __stdcall GetPlayerGlobalAfterLoadStateName(int plhnd)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(plhnd);
  }
  else {
    pcVar3 = (char *)FUN_00405454(plhnd,*(undefined4 *)(iVar2 + 0x5c));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0069a0b4
// name:      GetPlayerGlobalBeforeSaveStateName
// signature: DWS-native: function GetPlayerGlobalBeforeSaveStateName(plhnd: Integer): String
// body_size: 52
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00706180, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerGlobalBeforeSaveStateName(plhnd: Integer): String */

char * __stdcall GetPlayerGlobalBeforeSaveStateName(int plhnd)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(plhnd);
  }
  else {
    pcVar3 = (char *)FUN_00405454(plhnd,*(undefined4 *)(iVar2 + 0x58));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006973d4
// name:      GetPlayerGrHandle
// signature: DWS-native: function GetPlayerGrHandle(const playername: String; const groupname: String): Integer
// body_size: 36
// callers (0): (none)
// callees (3): FUN_00705ea4, FUN_007b03c0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerGrHandle(const playername: String; const groupname: String):
   Integer */

int __stdcall GetPlayerGrHandle(char *playername,char *groupname)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705ea4(uVar1,playername,groupname);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007b03c0();
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006973f8
// name:      GetPlayerGrHandleByHandle
// signature: DWS-native: function GetPlayerGrHandleByHandle(const playerhandle: Integer; const groupname: String): Integer
// body_size: 48
// callers (0): (none)
// callees (4): FUN_00706180, FUN_007b03c0, FUN_007c0104, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerGrHandleByHandle(const playerhandle: Integer; const groupname:
   String): Integer */

int __stdcall GetPlayerGrHandleByHandle(int playerhandle,char *groupname)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,playerhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    FUN_007c0104(*(undefined4 *)(iVar2 + 0x30),groupname);
    iVar2 = FUN_007b03c0();
  }
  return iVar2;
}


// ====================================================================== //
// addr:      0069a264
// name:      GetPlayerGroupsAfterLoadStateName
// signature: DWS-native: function GetPlayerGroupsAfterLoadStateName(plhnd: Integer): String
// body_size: 52
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00706180, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerGroupsAfterLoadStateName(plhnd: Integer): String */

char * __stdcall GetPlayerGroupsAfterLoadStateName(int plhnd)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(plhnd);
  }
  else {
    pcVar3 = (char *)FUN_00405454(plhnd,*(undefined4 *)(iVar2 + 100));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0069a1d4
// name:      GetPlayerGroupsBeforeSaveStateName
// signature: DWS-native: function GetPlayerGroupsBeforeSaveStateName(plhnd: Integer): String
// body_size: 52
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00706180, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerGroupsBeforeSaveStateName(plhnd: Integer): String */

char * __stdcall GetPlayerGroupsBeforeSaveStateName(int plhnd)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(plhnd);
  }
  else {
    pcVar3 = (char *)FUN_00405454(plhnd,*(undefined4 *)(iVar2 + 0x60));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00696658
// name:      GetPlayerGroupsCountInArmyByHandle
// signature: DWS-native: function GetPlayerGroupsCountInArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean): Integer
// body_size: 55
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0078a3c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerGroupsCountInArmyByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean): Integer */

int __stdcall GetPlayerGroupsCountInArmyByHandle(int plhandle,int armyindex,bool enemyarmy)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else if (enemyarmy) {
    iVar2 = FUN_0078a3c8(*(undefined4 *)(iVar2 + 0x6c),armyindex);
  }
  else {
    iVar2 = FUN_0078a3c8(*(undefined4 *)(iVar2 + 0x68),armyindex);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006948a0
// name:      GetPlayerHandleByIndex
// signature: DWS-native: function GetPlayerHandleByIndex(playerindex: Integer): Integer
// body_size: 49
// callers (0): (none)
// callees (3): FUN_0078f8e4, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetPlayerHandleByIndex(playerindex: Integer): Integer */

int __stdcall GetPlayerHandleByIndex(int playerindex)

{
  int iVar1;
  undefined4 uVar2;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    GetDMScriptRoot();
    uVar2 = GetPlayersCollection();
    iVar1 = FUN_0078f8e4(uVar2,playerindex);
  }
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  return iVar1;
}


// ====================================================================== //
// addr:      0069503c
// name:      GetPlayerHandleByName
// signature: DWS-native: function GetPlayerHandleByName(const playername: String): Integer
// body_size: 25
// callers (0): (none)
// callees (3): FUN_0078f90c, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetPlayerHandleByName(const playername: String): Integer */

int __stdcall GetPlayerHandleByName(char *playername)

{
  undefined4 uVar1;
  int iVar2;
  
  GetDMScriptRoot();
  uVar1 = GetPlayersCollection();
  iVar2 = FUN_0078f90c(uVar1,playername);
  return iVar2;
}


// ====================================================================== //
// addr:      00694a08
// name:      GetPlayerHandleInterfaceIO
// signature: DWS-native: function GetPlayerHandleInterfaceIO(): Integer
// body_size: 35
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerHandleInterfaceIO(): Integer */

int __stdcall GetPlayerHandleInterfaceIO(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) != 0) {
    iVar1 = GetDMScriptRoot();
    return *(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x108);
  }
  return 0;
}


// ====================================================================== //
// addr:      006962fc
// name:      GetPlayerIndexByHandle
// signature: DWS-native: function GetPlayerIndexByHandle(plhandle: Integer): Integer
// body_size: 38
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0078e2b0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerIndexByHandle(plhandle: Integer): Integer */

int __stdcall GetPlayerIndexByHandle(int plhandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  iVar3 = -1;
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    iVar3 = FUN_0078e2b0();
  }
  return iVar3;
}


// ====================================================================== //
// addr:      00694a2c
// name:      GetPlayerIndexInterfaceIO
// signature: DWS-native: function GetPlayerIndexInterfaceIO(): Integer
// body_size: 41
// callers (0): (none)
// callees (2): FUN_0078e2b0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerIndexInterfaceIO(): Integer */

int __stdcall GetPlayerIndexInterfaceIO(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_0078e2b0(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x108));
    return iVar1;
  }
  return -1;
}


// ====================================================================== //
// addr:      00694270
// name:      GetPlayerIntValueByHandle
// signature: DWS-native: function GetPlayerIntValueByHandle(plhandle: Integer; const key: String): Integer
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0086409c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerIntValueByHandle(plhandle: Integer; const key: String): Integer */

int __stdcall GetPlayerIntValueByHandle(int plhandle,char *key)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_0086409c(*(undefined4 *)(iVar2 + 0x24),key);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006943a4
// name:      GetPlayerIntValueIndByHandle
// signature: DWS-native: function GetPlayerIntValueIndByHandle(plhandle: Integer; index: Integer): Integer
// body_size: 39
// callers (0): (none)
// callees (3): FUN_00706180, FUN_008642f8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerIntValueIndByHandle(plhandle: Integer; index: Integer): Integer */

int __stdcall GetPlayerIntValueIndByHandle(int plhandle,int index)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_008642f8(*(undefined4 *)(iVar2 + 0x24),index);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00694944
// name:      GetPlayerNameByControlMode
// signature: DWS-native: function GetPlayerNameByControlMode(const controlmode: String): String
// body_size: 126
// callers (0): (none)
// callees (7): FUN_00405400, FUN_00405454, FUN_0078f8e4, FUN_0078fff4, FUN_00846de4, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetPlayerNameByControlMode(const controlmode: String): String */

char * __stdcall GetPlayerNameByControlMode(char *controlmode)

{
  char cVar1;
  int iVar2;
  char *pcVar3;
  undefined4 uVar4;
  char *pcVar5;
  undefined4 in_stack_00000008;
  
  FUN_00405400(controlmode);
  cVar1 = FUN_00846de4(in_stack_00000008);
  GetDMScriptRoot();
  iVar2 = GetPlayersCollection();
  pcVar3 = (char *)0x0;
  if (iVar2 != 0) {
    GetDMScriptRoot();
    GetPlayersCollection();
    pcVar3 = (char *)FUN_0078fff4();
    if (-1 < (int)(pcVar3 + -1)) {
      iVar2 = 0;
      pcVar5 = pcVar3;
      do {
        GetDMScriptRoot();
        uVar4 = GetPlayersCollection();
        pcVar3 = (char *)FUN_0078f8e4(uVar4,iVar2);
        if (cVar1 == pcVar3[0x1c]) {
          GetDMScriptRoot();
          uVar4 = GetPlayersCollection();
          iVar2 = FUN_0078f8e4(uVar4,iVar2);
          pcVar3 = (char *)FUN_00405454(controlmode,*(undefined4 *)(iVar2 + 0xc));
          return pcVar3;
        }
        iVar2 = iVar2 + 1;
        pcVar5 = pcVar5 + -1;
      } while (pcVar5 != (char *)0x0);
    }
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006962c8
// name:      GetPlayerNameByHandle
// signature: DWS-native: function GetPlayerNameByHandle(plhandle: Integer): String
// body_size: 50
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00706180, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerNameByHandle(plhandle: Integer): String */

char * __stdcall GetPlayerNameByHandle(int plhandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  FUN_00405400(plhandle);
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,in_stack_00000008);
  pcVar3 = (char *)0x0;
  if (iVar2 != 0) {
    pcVar3 = (char *)FUN_00405454(plhandle,*(undefined4 *)(iVar2 + 0xc));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00694814
// name:      GetPlayerNameByIndex
// signature: DWS-native: function GetPlayerNameByIndex(playerindex: Integer): String
// body_size: 75
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_0078f8e4, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetPlayerNameByIndex(playerindex: Integer): String */

char * __stdcall GetPlayerNameByIndex(int playerindex)

{
  int iVar1;
  undefined4 uVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    GetDMScriptRoot();
    uVar2 = GetPlayersCollection();
    iVar1 = FUN_0078f8e4(uVar2,in_stack_00000008);
  }
  if (iVar1 == 0) {
    pcVar3 = (char *)FUN_00405400(playerindex);
  }
  else {
    pcVar3 = (char *)FUN_00405454(playerindex,*(undefined4 *)(iVar1 + 0xc));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006949c4
// name:      GetPlayerNameInterfaceIO
// signature: DWS-native: function GetPlayerNameInterfaceIO(): String
// body_size: 68
// callers (0): (none)
// callees (3): FUN_00405400, FUN_00405454, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerNameInterfaceIO(): String */

char * __stdcall GetPlayerNameInterfaceIO(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x108) == 0) {
    pcVar2 = (char *)FUN_00405400(in_stack_00000004);
  }
  else {
    iVar1 = GetDMScriptRoot();
    pcVar2 = (char *)FUN_00405454(in_stack_00000004,
                                  *(undefined4 *)
                                   (*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x108) + 0xc)
                                 );
  }
  return pcVar2;
}


// ====================================================================== //
// addr:      0069834c
// name:      GetPlayerRaceIndexByHandle
// signature: DWS-native: function GetPlayerRaceIndexByHandle(plhnd: Integer): Integer
// body_size: 36
// callers (0): (none)
// callees (3): FUN_00425a7c, FUN_00706180, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerRaceIndexByHandle(plhnd: Integer): Integer */

int __stdcall GetPlayerRaceIndexByHandle(int plhnd)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhnd);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_00425a7c(*(undefined4 *)(iVar2 + 8));
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006982f0
// name:      GetPlayerRaceNameByHandle
// signature: DWS-native: function GetPlayerRaceNameByHandle(plhandle: Integer): String
// body_size: 55
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_00706180, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerRaceNameByHandle(plhandle: Integer): String */

char * __stdcall GetPlayerRaceNameByHandle(int plhandle)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(plhandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(plhandle,*(undefined4 *)(*(int *)(iVar2 + 8) + 0x10));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00698328
// name:      GetPlayerRaceTagByHandle
// signature: DWS-native: function GetPlayerRaceTagByHandle(plhandle: Integer): Integer
// body_size: 34
// callers (0): (none)
// callees (2): FUN_00706180, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerRaceTagByHandle(plhandle: Integer): Integer */

int __stdcall GetPlayerRaceTagByHandle(int plhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(*(int *)(iVar2 + 8) + 0xc);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00696228
// name:      GetPlayerSecondCubeByHandle
// signature: DWS-native: function GetPlayerSecondCubeByHandle(playerhandle: Integer): Integer
// body_size: 47
// callers (0): (none)
// callees (3): FUN_00706180, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetPlayerSecondCubeByHandle(playerhandle: Integer): Integer */

int __stdcall GetPlayerSecondCubeByHandle(int playerhandle)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  
  iVar3 = 0;
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    uVar2 = GetDMScriptRoot();
    iVar1 = FUN_00706180(uVar2,playerhandle);
    if (iVar1 != 0) {
      iVar3 = *(int *)(iVar1 + 0x54);
    }
  }
  return iVar3;
}


// ====================================================================== //
// addr:      006c5324
// name:      GetPlayerStateMachineHandle
// signature: DWS-native: function GetPlayerStateMachineHandle(const plhnd: Integer): Integer
// body_size: 31
// callers (0): (none)
// callees (2): FUN_00706180, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerStateMachineHandle(const plhnd: Integer): Integer */

int __stdcall GetPlayerStateMachineHandle(int plhnd)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhnd);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0x24);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00694178
// name:      GetPlayerStatic
// signature: DWS-native: function GetPlayerStatic(const playername: String): Boolean
// body_size: 54
// callers (0): (none)
// callees (3): FUN_0078f90c, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetPlayerStatic(const playername: String): Boolean */

bool __stdcall GetPlayerStatic(char *playername)

{
  undefined1 uVar1;
  int iVar2;
  undefined4 uVar3;
  
  GetDMScriptRoot();
  iVar2 = GetPlayersCollection();
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    GetDMScriptRoot();
    uVar3 = GetPlayersCollection();
    iVar2 = FUN_0078f90c(uVar3,playername);
  }
  if (iVar2 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar2 + 0x7c);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00694210
// name:      GetPlayerValueByHandle
// signature: DWS-native: function GetPlayerValueByHandle(plhandle: Integer; const key: String): String
// body_size: 53
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00706180, FUN_00863fb4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerValueByHandle(plhandle: Integer; const key: String): String */

char * __stdcall GetPlayerValueByHandle(int plhandle,char *key)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_0000000c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,key);
  pcVar3 = (char *)FUN_00405400(plhandle);
  if (iVar2 != 0) {
    pcVar3 = (char *)FUN_00863fb4(*(undefined4 *)(iVar2 + 0x24),in_stack_0000000c,plhandle);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0069436c
// name:      GetPlayerValueIndByHandle
// signature: DWS-native: function GetPlayerValueIndByHandle(plhandle: Integer; index: Integer): String
// body_size: 55
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00706180, FUN_00864210, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPlayerValueIndByHandle(plhandle: Integer; index: Integer): String */

char * __stdcall GetPlayerValueIndByHandle(int plhandle,int index)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_0000000c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,index);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(plhandle);
  }
  else {
    pcVar3 = (char *)FUN_00864210(*(undefined4 *)(iVar2 + 0x24),in_stack_0000000c,plhandle);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0060de24
// name:      IsPlayerByHandle
// signature: DWS-native: function IsPlayerByHandle(plhandle: Integer): Boolean
// body_size: 25
// callers (0): (none)
// callees (2): FUN_00706180, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function IsPlayerByHandle(plhandle: Integer): Boolean */

bool __stdcall IsPlayerByHandle(int plhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  return iVar2 != 0;
}


// ====================================================================== //
// addr:      006976a8
// name:      PlayerAddArmyByHandle
// signature: DWS-native: function PlayerAddArmyByHandle(plhandle: Integer; enemyarmy: Boolean): integer
// body_size: 78
// callers (0): (none)
// callees (4): FUN_00706180, FUN_0078a27c, FUN_0078a374, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function PlayerAddArmyByHandle(plhandle: Integer; enemyarmy: Boolean): integer */

int __stdcall PlayerAddArmyByHandle(int plhandle,bool enemyarmy)

{
  undefined4 uVar1;
  int iVar2;
  int unaff_ESI;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    if (enemyarmy) {
      FUN_0078a27c(*(undefined4 *)(iVar2 + 0x6c));
      iVar2 = FUN_0078a374(*(undefined4 *)(iVar2 + 0x6c));
      unaff_ESI = iVar2 + -1;
    }
    else {
      FUN_0078a27c(*(undefined4 *)(iVar2 + 0x68));
      iVar2 = FUN_0078a374(*(undefined4 *)(iVar2 + 0x68));
      unaff_ESI = iVar2 + -1;
    }
  }
  return unaff_ESI;
}


// ====================================================================== //
// addr:      006976f8
// name:      PlayerAddGroupToArmyByHandle
// signature: DWS-native: function PlayerAddGroupToArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; grouphandle: integer): integer
// body_size: 142
// callers (0): (none)
// callees (6): FUN_007060d8, FUN_00706180, FUN_0078a03c, FUN_0089dd90, FUN_0089df38, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function PlayerAddGroupToArmyByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; grouphandle: integer): integer */

int __stdcall
PlayerAddGroupToArmyByHandle(int plhandle,int armyindex,bool enemyarmy,int grouphandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  iVar4 = -1;
  if (iVar2 != 0) {
    if (enemyarmy) {
      iVar2 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x6c),armyindex);
    }
    else {
      iVar2 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x68),armyindex);
    }
    if (iVar2 != 0) {
      uVar1 = GetDMScriptRoot();
      iVar3 = FUN_007060d8(uVar1,grouphandle);
      if (iVar3 != 0) {
        iVar4 = FUN_0089df38(*(undefined4 *)(iVar2 + 8),iVar3);
        if (iVar4 == -1) {
          FUN_0089dd90(*(undefined4 *)(iVar2 + 8),iVar3);
        }
        if (!enemyarmy) {
          *(int *)(iVar3 + 0x154) = armyindex;
        }
        iVar4 = FUN_0089df38(*(undefined4 *)(iVar2 + 8),iVar3);
      }
    }
  }
  return iVar4;
}


// ====================================================================== //
// addr:      00696324
// name:      PlayerCalcGroupsInArmiesByHandle
// signature: DWS-native: procedure PlayerCalcGroupsInArmiesByHandle(plhandle: Integer; enemyarmies: Boolean)
// body_size: 48
// callers (0): (none)
// callees (4): FUN_00706180, FUN_0078a43c, FUN_0078ac34, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure PlayerCalcGroupsInArmiesByHandle(plhandle: Integer; enemyarmies: Boolean)
    */

void __stdcall PlayerCalcGroupsInArmiesByHandle(int plhandle,bool enemyarmies)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    if (enemyarmies) {
      FUN_0078ac34(*(undefined4 *)(iVar2 + 0x6c));
    }
    else {
      FUN_0078a43c(*(undefined4 *)(iVar2 + 0x68));
    }
  }
  return;
}


// ====================================================================== //
// addr:      00696388
// name:      PlayerCalcRectangleInArmyByHandle
// signature: DWS-native: procedure PlayerCalcRectangleInArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean)
// body_size: 55
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0078b8a8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure PlayerCalcRectangleInArmyByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean) */

void __stdcall PlayerCalcRectangleInArmyByHandle(int plhandle,int armyindex,bool enemyarmy)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    if (enemyarmy) {
      FUN_0078b8a8(*(undefined4 *)(iVar2 + 0x6c),armyindex,0);
    }
    else {
      FUN_0078b8a8(*(undefined4 *)(iVar2 + 0x68),armyindex,0);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006963f8
// name:      PlayerCalcRectangleInArmyExtByHandle
// signature: DWS-native: procedure PlayerCalcRectangleInArmyExtByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; usedirection: Boolean)
// body_size: 57
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0078b8a8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure PlayerCalcRectangleInArmyExtByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; usedirection: Boolean) */

void __stdcall
PlayerCalcRectangleInArmyExtByHandle(int plhandle,int armyindex,bool enemyarmy,bool usedirection)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    if (enemyarmy) {
      FUN_0078b8a8(*(undefined4 *)(iVar2 + 0x6c),armyindex,usedirection);
    }
    else {
      FUN_0078b8a8(*(undefined4 *)(iVar2 + 0x68),armyindex,usedirection);
    }
  }
  return;
}


// ====================================================================== //
// addr:      00696354
// name:      PlayerCalcRectanglesInArmiesByHandle
// signature: DWS-native: procedure PlayerCalcRectanglesInArmiesByHandle(plhandle: Integer; enemyarmies: Boolean)
// body_size: 52
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0078ac04, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure PlayerCalcRectanglesInArmiesByHandle(plhandle: Integer; enemyarmies:
   Boolean) */

void __stdcall PlayerCalcRectanglesInArmiesByHandle(int plhandle,bool enemyarmies)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    if (enemyarmies) {
      FUN_0078ac04(*(undefined4 *)(iVar2 + 0x6c),0);
    }
    else {
      FUN_0078ac04(*(undefined4 *)(iVar2 + 0x68),0);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006963c0
// name:      PlayerCalcRectanglesInArmiesExtByHandle
// signature: DWS-native: procedure PlayerCalcRectanglesInArmiesExtByHandle(plhandle: Integer; enemyarmies: Boolean; usedirection: Boolean)
// body_size: 54
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0078ac04, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure PlayerCalcRectanglesInArmiesExtByHandle(plhandle: Integer; enemyarmies:
   Boolean; usedirection: Boolean) */

void __stdcall
PlayerCalcRectanglesInArmiesExtByHandle(int plhandle,bool enemyarmies,bool usedirection)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    if (enemyarmies) {
      FUN_0078ac04(*(undefined4 *)(iVar2 + 0x6c),usedirection);
    }
    else {
      FUN_0078ac04(*(undefined4 *)(iVar2 + 0x68),usedirection);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006961cc
// name:      PlayerCastCubes2d6ByHandle
// signature: DWS-native: procedure PlayerCastCubes2d6ByHandle(playerhandle: Integer)
// body_size: 43
// callers (0): (none)
// callees (4): FUN_00706180, FUN_0078ee74, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure PlayerCastCubes2d6ByHandle(playerhandle: Integer) */

void __stdcall PlayerCastCubes2d6ByHandle(int playerhandle)

{
  int iVar1;
  undefined4 uVar2;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    uVar2 = GetDMScriptRoot();
    iVar1 = FUN_00706180(uVar2,playerhandle);
    if (iVar1 != 0) {
      FUN_0078ee74();
    }
  }
  return;
}


// ====================================================================== //
// addr:      006944a0
// name:      PlayerExecuteStateByHandle
// signature: DWS-native: procedure PlayerExecuteStateByHandle(plhandle: Integer; const state: String)
// body_size: 80
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405498, FUN_00706180, FUN_008638e0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure PlayerExecuteStateByHandle(plhandle: Integer; const state: String) */

void __stdcall PlayerExecuteStateByHandle(int plhandle,char *state)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  undefined4 local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = 0;
  puStack_10 = &LAB_006944f0;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  FUN_00405498(&local_8,state);
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhandle);
  if (iVar3 != 0) {
    FUN_008638e0(*(undefined4 *)(iVar3 + 0x24),local_8);
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006944f7;
  puStack_10 = (undefined1 *)0x6944ef;
  FUN_00405400(&local_8,uStack_14,puVar1);
  return;
}


// ====================================================================== //
// addr:      006993a8
// name:      PlayerGetArmySegmentDistanceByHandle
// signature: DWS-native: function PlayerGetArmySegmentDistanceByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean; x1, z1, x2, z2: Float): Float
// body_size: 147
// callers (0): (none)
// callees (7): FUN_004a2144, FUN_004a6b30, FUN_00510324, FUN_00706180, FUN_0078a03c, FUN_0078a374, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function PlayerGetArmySegmentDistanceByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; x1, z1, x2, z2: Float): Float */

float __stdcall
PlayerGetArmySegmentDistanceByHandle
          (int plhandle,int armyindex,bool enemyarmy,float x1,float z1,float x2,float z2)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  undefined1 local_20 [12];
  undefined1 local_14 [12];
  undefined4 local_8;
  
  local_8 = 0xbf800000;
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  fVar3 = 0.0;
  if (iVar2 != 0) {
    FUN_0078a374(*(undefined4 *)(iVar2 + 0x68));
    fVar3 = (float)FUN_004a6b30();
    if (SUB41(fVar3,0) != '\0') {
      FUN_004a2144(local_14);
      FUN_004a2144(local_20);
      iVar2 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x68),armyindex);
      fVar3 = (float)FUN_00510324(iVar2 + 0xc,local_14,local_20);
    }
  }
  return fVar3;
}


// ====================================================================== //
// addr:      00698668
// name:      PlayerMoveToPlayerByHandle
// signature: DWS-native: procedure PlayerMoveToPlayerByHandle(plhandle, toplhandle: Integer)
// body_size: 251
// callers (0): (none)
// callees (10): FUN_00706180, FUN_0078ac04, FUN_0078ac34, FUN_0078d5c8, FUN_0078ebd8, FUN_0078f770, FUN_0078f8e4, FUN_0078fff4, ... +2 more
// ====================================================================== //


/* DWS-native: procedure PlayerMoveToPlayerByHandle(plhandle, toplhandle: Integer) */

void __stdcall PlayerMoveToPlayerByHandle(int plhandle,int toplhandle)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  undefined4 local_8;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhandle);
  uVar2 = GetDMScriptRoot();
  iVar4 = FUN_00706180(uVar2,toplhandle);
  if (((iVar3 != 0) && (iVar4 != 0)) && (iVar4 != iVar3)) {
    FUN_0078f770(iVar3,iVar4);
    GetDMScriptRoot();
    GetPlayersCollection();
    local_8 = FUN_0078fff4();
    if (-1 < local_8 + -1) {
      iVar6 = 0;
      do {
        GetDMScriptRoot();
        uVar2 = GetPlayersCollection();
        uVar2 = FUN_0078f8e4(uVar2,iVar6);
        cVar1 = FUN_0078ebd8(uVar2,iVar4);
        if (cVar1 == '\0') {
          GetDMScriptRoot();
          uVar2 = GetPlayersCollection();
          uVar2 = FUN_0078f8e4(uVar2,iVar6);
          cVar1 = FUN_0078ebd8(uVar2,iVar3);
          if (cVar1 != '\0') goto LAB_00698704;
        }
        else {
LAB_00698704:
          GetDMScriptRoot();
          uVar2 = GetPlayersCollection();
          iVar5 = FUN_0078f8e4(uVar2,iVar6);
          FUN_0078ac34(*(undefined4 *)(iVar5 + 0x6c));
          GetDMScriptRoot();
          uVar2 = GetPlayersCollection();
          iVar5 = FUN_0078f8e4(uVar2,iVar6);
          FUN_0078ac04(*(undefined4 *)(iVar5 + 0x6c),0);
          GetDMScriptRoot();
          uVar2 = GetPlayersCollection();
          iVar5 = FUN_0078f8e4(uVar2,iVar6);
          FUN_0078d5c8(*(undefined4 *)(iVar5 + 0x6c));
        }
        iVar6 = iVar6 + 1;
        local_8 = local_8 + -1;
      } while (local_8 != 0);
    }
  }
  return;
}


// ====================================================================== //
// addr:      00697660
// name:      PlayerRemoveArmyByHandle
// signature: DWS-native: procedure PlayerRemoveArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmy: Boolean)
// body_size: 71
// callers (0): (none)
// callees (4): FUN_00706180, FUN_0078a304, FUN_0078a374, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure PlayerRemoveArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmy:
   Boolean) */

void __stdcall PlayerRemoveArmyByHandle(int plhandle,int armyindex,bool enemyarmy)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    iVar3 = FUN_0078a374(*(undefined4 *)(iVar2 + 0x68));
    if (armyindex < iVar3) {
      if (enemyarmy) {
        FUN_0078a304(*(undefined4 *)(iVar2 + 0x6c),armyindex);
      }
      else {
        FUN_0078a304(*(undefined4 *)(iVar2 + 0x68),armyindex);
      }
    }
  }
  return;
}


// ====================================================================== //
// addr:      006966e4
// name:      PlayerRemoveGroupFromArmyByHandle
// signature: DWS-native: procedure PlayerRemoveGroupFromArmyByHandle(plhandle: Integer; armyindex: Integer; groupindex: Integer; enemyarmy: Boolean)
// body_size: 86
// callers (0): (none)
// callees (4): FUN_00706180, FUN_0078a03c, FUN_0089de54, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure PlayerRemoveGroupFromArmyByHandle(plhandle: Integer; armyindex: Integer;
   groupindex: Integer; enemyarmy: Boolean) */

void __stdcall
PlayerRemoveGroupFromArmyByHandle(int plhandle,int armyindex,int groupindex,bool enemyarmy)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    if (enemyarmy) {
      iVar2 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x6c),armyindex);
      FUN_0089de54(*(undefined4 *)(iVar2 + 8),groupindex);
    }
    else {
      iVar2 = FUN_0078a03c(*(undefined4 *)(iVar2 + 0x68),armyindex);
      FUN_0089de54(*(undefined4 *)(iVar2 + 8),groupindex);
    }
  }
  return;
}


// ====================================================================== //
// addr:      00697428
// name:      PlayerSaveCurrentArmiesRectanglesByHandle
// signature: DWS-native: procedure PlayerSaveCurrentArmiesRectanglesByHandle(plhandle: Integer; enemyarmies: Boolean)
// body_size: 48
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0078d5c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure PlayerSaveCurrentArmiesRectanglesByHandle(plhandle: Integer; enemyarmies:
   Boolean) */

void __stdcall PlayerSaveCurrentArmiesRectanglesByHandle(int plhandle,bool enemyarmies)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    if (enemyarmies) {
      FUN_0078d5c8(*(undefined4 *)(iVar2 + 0x6c));
    }
    else {
      FUN_0078d5c8(*(undefined4 *)(iVar2 + 0x68));
    }
  }
  return;
}


// ====================================================================== //
// addr:      006ac904
// name:      PlayerSwitchToByHandle
// signature: DWS-native: procedure PlayerSwitchToByHandle(plhandle: Integer; const state: String)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0078f664, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure PlayerSwitchToByHandle(plhandle: Integer; const state: String) */

void __stdcall PlayerSwitchToByHandle(int plhandle,char *state)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    FUN_0078f664(iVar2,state);
  }
  return;
}


// ====================================================================== //
// addr:      0069431c
// name:      SetPlayerBoolValueByHandle
// signature: DWS-native: procedure SetPlayerBoolValueByHandle(plhandle: Integer; const key: String; value: Boolean)
// body_size: 38
// callers (0): (none)
// callees (3): FUN_00706180, FUN_008641d8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPlayerBoolValueByHandle(plhandle: Integer; const key: String; value:
   Boolean) */

void __stdcall SetPlayerBoolValueByHandle(int plhandle,char *key,bool value)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    FUN_008641d8(*(undefined4 *)(iVar2 + 0x24),key,value);
  }
  return;
}


// ====================================================================== //
// addr:      00694478
// name:      SetPlayerBoolValueIndByHandle
// signature: DWS-native: procedure SetPlayerBoolValueIndByHandle(plhandle: Integer; index: Integer; value: Boolean)
// body_size: 38
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0086444c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPlayerBoolValueIndByHandle(plhandle: Integer; index: Integer; value:
   Boolean) */

void __stdcall SetPlayerBoolValueIndByHandle(int plhandle,int index,bool value)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    FUN_0086444c(*(undefined4 *)(iVar2 + 0x24),index,value);
  }
  return;
}


// ====================================================================== //
// addr:      0069454c
// name:      SetPlayerControlMode
// signature: DWS-native: procedure SetPlayerControlMode(const playername: String; const controlmode: String)
// body_size: 68
// callers (0): (none)
// callees (5): FUN_0078e444, FUN_0078f90c, FUN_00846de4, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure SetPlayerControlMode(const playername: String; const controlmode: String)
    */

void __stdcall SetPlayerControlMode(char *playername,char *controlmode)

{
  int iVar1;
  undefined4 uVar2;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    GetDMScriptRoot();
    uVar2 = GetPlayersCollection();
    iVar1 = FUN_0078f90c(uVar2,playername);
  }
  if (iVar1 != 0) {
    uVar2 = FUN_00846de4(controlmode);
    FUN_0078e444(iVar1,uVar2);
  }
  return;
}


// ====================================================================== //
// addr:      006945c8
// name:      SetPlayerControlModeByHandle
// signature: DWS-native: procedure SetPlayerControlModeByHandle(plhandle: Integer; const controlmode: String)
// body_size: 45
// callers (0): (none)
// callees (4): FUN_00706180, FUN_0078e444, FUN_00846de4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPlayerControlModeByHandle(plhandle: Integer; const controlmode: String)
    */

void __stdcall SetPlayerControlModeByHandle(int plhandle,char *controlmode)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    uVar1 = FUN_00846de4(controlmode);
    FUN_0078e444(iVar2,uVar1);
  }
  return;
}


// ====================================================================== //
// addr:      00694618
// name:      SetPlayerControlModeIntByHandle
// signature: DWS-native: procedure SetPlayerControlModeIntByHandle(plhandle: Integer; controlmode: Integer)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0078e444, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPlayerControlModeIntByHandle(plhandle: Integer; controlmode: Integer) */

void __stdcall SetPlayerControlModeIntByHandle(int plhandle,int controlmode)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    FUN_0078e444(iVar2,controlmode & 0xff);
  }
  return;
}


// ====================================================================== //
// addr:      00694140
// name:      SetPlayerEnabled
// signature: DWS-native: procedure SetPlayerEnabled(const playername: String; enabled: Boolean)
// body_size: 53
// callers (0): (none)
// callees (3): FUN_0078f90c, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure SetPlayerEnabled(const playername: String; enabled: Boolean) */

void __stdcall SetPlayerEnabled(char *playername,bool enabled)

{
  int iVar1;
  undefined4 uVar2;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    GetDMScriptRoot();
    uVar2 = GetPlayersCollection();
    iVar1 = FUN_0078f90c(uVar2,playername);
  }
  if (iVar1 != 0) {
    *(bool *)(iVar1 + 0x44) = enabled;
  }
  return;
}


// ====================================================================== //
// addr:      00694298
// name:      SetPlayerFloatValueByHandle
// signature: DWS-native: procedure SetPlayerFloatValueByHandle(plhandle: Integer; const key: String; value: Float)
// body_size: 38
// callers (0): (none)
// callees (3): FUN_00706180, FUN_00864040, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPlayerFloatValueByHandle(plhandle: Integer; const key: String; value:
   Float) */

void __stdcall SetPlayerFloatValueByHandle(int plhandle,char *key,float value)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 extraout_ECX;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    FUN_00864040(*(undefined4 *)(iVar2 + 0x24),key,extraout_ECX,value);
  }
  return;
}


// ====================================================================== //
// addr:      00694428
// name:      SetPlayerFloatValueIndByHandle
// signature: DWS-native: procedure SetPlayerFloatValueIndByHandle(plhandle: Integer; index: Integer; value: Float)
// body_size: 38
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0086429c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPlayerFloatValueIndByHandle(plhandle: Integer; index: Integer; value:
   Float) */

void __stdcall SetPlayerFloatValueIndByHandle(int plhandle,int index,float value)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 extraout_ECX;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    FUN_0086429c(*(undefined4 *)(iVar2 + 0x24),index,extraout_ECX,value);
  }
  return;
}


// ====================================================================== //
// addr:      0069a178
// name:      SetPlayerGlobalAfterLoadStateName
// signature: DWS-native: procedure SetPlayerGlobalAfterLoadStateName(plhnd: Integer; state: String)
// body_size: 78
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_004058b0, FUN_00706180, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPlayerGlobalAfterLoadStateName(plhnd: Integer; state: String) */

void __stdcall SetPlayerGlobalAfterLoadStateName(int plhnd,char *state)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x69a184;
  FUN_004058b0(state);
  puStack_10 = &LAB_0069a1c6;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhnd);
  if (iVar3 != 0) {
    FUN_00405454(iVar3 + 0x5c,state);
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_0069a1cd;
  puStack_10 = (undefined1 *)0x69a1c5;
  FUN_00405400(&state,uStack_14,puVar1);
  return;
}


// ====================================================================== //
// addr:      0069a0e8
// name:      SetPlayerGlobalBeforeSaveStateName
// signature: DWS-native: procedure SetPlayerGlobalBeforeSaveStateName(plhnd: Integer; state: String)
// body_size: 78
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_004058b0, FUN_00706180, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPlayerGlobalBeforeSaveStateName(plhnd: Integer; state: String) */

void __stdcall SetPlayerGlobalBeforeSaveStateName(int plhnd,char *state)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x69a0f4;
  FUN_004058b0(state);
  puStack_10 = &LAB_0069a136;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhnd);
  if (iVar3 != 0) {
    FUN_00405454(iVar3 + 0x58,state);
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_0069a13d;
  puStack_10 = (undefined1 *)0x69a135;
  FUN_00405400(&state,uStack_14,puVar1);
  return;
}


// ====================================================================== //
// addr:      0069a298
// name:      SetPlayerGroupsAfterLoadStateName
// signature: DWS-native: procedure SetPlayerGroupsAfterLoadStateName(plhnd: Integer; state: String)
// body_size: 78
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_004058b0, FUN_00706180, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPlayerGroupsAfterLoadStateName(plhnd: Integer; state: String) */

void __stdcall SetPlayerGroupsAfterLoadStateName(int plhnd,char *state)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x69a2a4;
  FUN_004058b0(state);
  puStack_10 = &LAB_0069a2e6;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhnd);
  if (iVar3 != 0) {
    FUN_00405454(iVar3 + 100,state);
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_0069a2ed;
  puStack_10 = (undefined1 *)0x69a2e5;
  FUN_00405400(&state,uStack_14,puVar1);
  return;
}


// ====================================================================== //
// addr:      0069a208
// name:      SetPlayerGroupsBeforeSaveStateName
// signature: DWS-native: procedure SetPlayerGroupsBeforeSaveStateName(plhnd: Integer; state: String)
// body_size: 78
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_004058b0, FUN_00706180, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPlayerGroupsBeforeSaveStateName(plhnd: Integer; state: String) */

void __stdcall SetPlayerGroupsBeforeSaveStateName(int plhnd,char *state)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x69a214;
  FUN_004058b0(state);
  puStack_10 = &LAB_0069a256;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706180(uVar2,plhnd);
  if (iVar3 != 0) {
    FUN_00405454(iVar3 + 0x60,state);
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_0069a25d;
  puStack_10 = (undefined1 *)0x69a255;
  FUN_00405400(&state,uStack_14,puVar1);
  return;
}


// ====================================================================== //
// addr:      00694a58
// name:      SetPlayerHandleInterfaceIO
// signature: DWS-native: procedure SetPlayerHandleInterfaceIO(const plhandle: Integer)
// body_size: 46
// callers (0): (none)
// callees (3): FUN_00706180, FUN_007408e4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPlayerHandleInterfaceIO(const plhandle: Integer) */

void __stdcall SetPlayerHandleInterfaceIO(int plhandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    iVar3 = GetDMScriptRoot();
    FUN_007408e4(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x68),iVar2);
  }
  return;
}


// ====================================================================== //
// addr:      00694248
// name:      SetPlayerIntValueByHandle
// signature: DWS-native: procedure SetPlayerIntValueByHandle(plhandle: Integer; const key: String; value: Integer)
// body_size: 38
// callers (0): (none)
// callees (3): FUN_00706180, FUN_008640f4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPlayerIntValueByHandle(plhandle: Integer; const key: String; value:
   Integer) */

void __stdcall SetPlayerIntValueByHandle(int plhandle,char *key,int value)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    FUN_008640f4(*(undefined4 *)(iVar2 + 0x24),key,value);
  }
  return;
}


// ====================================================================== //
// addr:      006943cc
// name:      SetPlayerIntValueIndByHandle
// signature: DWS-native: procedure SetPlayerIntValueIndByHandle(plhandle: Integer; index: Integer; value: Integer)
// body_size: 38
// callers (0): (none)
// callees (3): FUN_00706180, FUN_00864350, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPlayerIntValueIndByHandle(plhandle: Integer; index: Integer; value:
   Integer) */

void __stdcall SetPlayerIntValueIndByHandle(int plhandle,int index,int value)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    FUN_00864350(*(undefined4 *)(iVar2 + 0x24),index,value);
  }
  return;
}


// ====================================================================== //
// addr:      00694860
// name:      SetPlayerNameByIndex
// signature: DWS-native: procedure SetPlayerNameByIndex(playerindex: Integer; const newplayername: String)
// body_size: 62
// callers (0): (none)
// callees (4): FUN_00405454, FUN_0078f8e4, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure SetPlayerNameByIndex(playerindex: Integer; const newplayername: String) */

void __stdcall SetPlayerNameByIndex(int playerindex,char *newplayername)

{
  int iVar1;
  undefined4 uVar2;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    GetDMScriptRoot();
    uVar2 = GetPlayersCollection();
    iVar1 = FUN_0078f8e4(uVar2,playerindex);
  }
  if (iVar1 != 0) {
    FUN_00405454(iVar1 + 0xc,newplayername);
  }
  return;
}


// ====================================================================== //
// addr:      006983f8
// name:      SetPlayerRaceIndexByHandle
// signature: DWS-native: procedure SetPlayerRaceIndexByHandle(const plhnd, raceindex: Integer)
// body_size: 101
// callers (0): (none)
// callees (6): FUN_00425ddc, FUN_00572ddc, FUN_00706180, FUN_00710068, FUN_0078e320, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPlayerRaceIndexByHandle(const plhnd, raceindex: Integer) */

void __stdcall SetPlayerRaceIndexByHandle(int plhnd,int raceindex)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhnd);
  if (iVar2 == 0) {
    return;
  }
  if (-1 < raceindex) {
    iVar3 = GetDMScriptRoot();
    FUN_00710068(*(undefined4 *)(iVar3 + 0x4c));
    iVar3 = FUN_00425ddc();
    if (raceindex < iVar3) {
      iVar3 = GetDMScriptRoot();
      uVar1 = FUN_00710068(*(undefined4 *)(iVar3 + 0x4c));
      iVar3 = FUN_00572ddc(uVar1,raceindex);
      goto LAB_00698445;
    }
  }
  iVar3 = 0;
LAB_00698445:
  if ((iVar3 != 0) && (iVar3 != *(int *)(iVar2 + 8))) {
    FUN_0078e320(iVar2,iVar3);
  }
  return;
}


// ====================================================================== //
// addr:      00698370
// name:      SetPlayerRaceNameByHandle
// signature: DWS-native: procedure SetPlayerRaceNameByHandle(const plhnd: Integer; const racename: String)
// body_size: 67
// callers (0): (none)
// callees (5): FUN_00572df0, FUN_00706180, FUN_00710068, FUN_0078e320, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPlayerRaceNameByHandle(const plhnd: Integer; const racename: String) */

void __stdcall SetPlayerRaceNameByHandle(int plhnd,char *racename)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhnd);
  if (iVar2 != 0) {
    iVar3 = GetDMScriptRoot();
    uVar1 = FUN_00710068(*(undefined4 *)(iVar3 + 0x4c));
    iVar3 = FUN_00572df0(uVar1,racename);
    if ((iVar3 != 0) && (iVar3 != *(int *)(iVar2 + 8))) {
      FUN_0078e320(iVar2,iVar3);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006983b4
// name:      SetPlayerRaceTagByHandle
// signature: DWS-native: procedure SetPlayerRaceTagByHandle(const plhnd, racetag: Integer)
// body_size: 67
// callers (0): (none)
// callees (5): FUN_00572dd4, FUN_00706180, FUN_00710068, FUN_0078e320, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPlayerRaceTagByHandle(const plhnd, racetag: Integer) */

void __stdcall SetPlayerRaceTagByHandle(int plhnd,int racetag)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhnd);
  if (iVar2 != 0) {
    iVar3 = GetDMScriptRoot();
    uVar1 = FUN_00710068(*(undefined4 *)(iVar3 + 0x4c));
    iVar3 = FUN_00572dd4(uVar1,racetag);
    if ((iVar3 != 0) && (iVar3 != *(int *)(iVar2 + 8))) {
      FUN_0078e320(iVar2,iVar3);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006941b0
// name:      SetPlayerStatic
// signature: DWS-native: procedure SetPlayerStatic(const playername: String; Static: Boolean)
// body_size: 53
// callers (0): (none)
// callees (3): FUN_0078f90c, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure SetPlayerStatic(const playername: String; Static: Boolean) */

void __stdcall SetPlayerStatic(char *playername,bool Static)

{
  int iVar1;
  undefined4 uVar2;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    GetDMScriptRoot();
    uVar2 = GetPlayersCollection();
    iVar1 = FUN_0078f90c(uVar2,playername);
  }
  if (iVar1 != 0) {
    *(bool *)(iVar1 + 0x7c) = Static;
  }
  return;
}


// ====================================================================== //
// addr:      006941e8
// name:      SetPlayerValueByHandle
// signature: DWS-native: procedure SetPlayerValueByHandle(plhandle: Integer; const key: String; const value: String)
// body_size: 38
// callers (0): (none)
// callees (3): FUN_00706180, FUN_00863fd0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPlayerValueByHandle(plhandle: Integer; const key: String; const value:
   String) */

void __stdcall SetPlayerValueByHandle(int plhandle,char *key,char *value)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    FUN_00863fd0(*(undefined4 *)(iVar2 + 0x24),key,value);
  }
  return;
}


// ====================================================================== //
// addr:      00694344
// name:      SetPlayerValueIndByHandle
// signature: DWS-native: procedure SetPlayerValueIndByHandle(plhandle: Integer; index: Integer; const value: String)
// body_size: 38
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0086422c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetPlayerValueIndByHandle(plhandle: Integer; index: Integer; const value:
   String) */

void __stdcall SetPlayerValueIndByHandle(int plhandle,int index,char *value)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    FUN_0086422c(*(undefined4 *)(iVar2 + 0x24),index,value);
  }
  return;
}


