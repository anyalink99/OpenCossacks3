// =============================================================== //
// Bucket: player/_misc
// Functions: 93
// =============================================================== //
//
// Table of contents:
//   AddPlayerEnemyPlayerByHandle                                 @ 006981d0  body=54, c=0/3
//   AddPlayerFriendPlayerByHandle                                @ 00698208  body=54, c=0/3
//   CreatePlayerFirst                                            @ 00694ae0  body=87, c=0/8
//   CreatePlayerInsert                                           @ 00694b38  body=94, c=0/8
//   DeletePlayerByHandle                                         @ 00698188  body=70, c=0/5
//   DeletePlayerEnemyPlayerByHandle                              @ 00698240  body=54, c=0/3
//   DeletePlayerFriendPlayerByHandle                             @ 00698278  body=54, c=0/3
//   GetPlayerArmiesCalcNeededByHandle                            @ 00697458  body=52, c=0/3
//   GetPlayerArmiesCountByHandle                                 @ 00696624  body=52, c=0/3
//   GetPlayerBoolValueByHandle                                   @ 006942f4  body=39, c=0/3
//   GetPlayerBoolValueIndByHandle                                @ 00694450  body=39, c=0/3
//   GetPlayerControlMode                                         @ 006944fc  body=77, c=0/4
//   GetPlayerControlModeByHandle                                 @ 00694590  body=54, c=0/3
//   GetPlayerControlModeByIndex                                  @ 006948d4  body=75, c=0/5
//   GetPlayerControlModeIntByHandle                              @ 006945f8  body=32, c=0/2
//   GetPlayerCountOfEnemyPlayers                                 @ 00694ea0  body=38, c=0/4
//   GetPlayerCountOfEnemyPlayersByHandle                         @ 00694ec8  body=51, c=0/4
//   GetPlayerCountOfFriendPlayersByHandle                        @ 00694fb4  body=33, c=0/3
//   GetPlayerCountOfGameObjects                                  @ 00694758  body=56, c=0/4
//   GetPlayerCountOfGroupsByHandle                               @ 00699d60  body=54, c=0/4
//   GetPlayerCountOfGroupsByName                                 @ 00699cec  body=102, c=0/6
//   GetPlayerCubeRandomValue                                     @ 00696258  body=57, c=0/4
//   GetPlayerCurrentPlHandle                                     @ 00697330  body=28, c=0/3
//   GetPlayerEnabled                                             @ 00694108  body=56, c=0/4
//   GetPlayerEnemyArmyDistanceToPointByHandle                    @ 0069862c  body=57, c=0/3
//   GetPlayerFirstCubeByHandle                                   @ 006961f8  body=47, c=0/3
//   GetPlayerFloatValueByHandle                                  @ 006942c0  body=49, c=0/3
//   GetPlayerFloatValueIndByHandle                               @ 006943f4  body=51, c=0/3
//   GetPlayerGRHandleInArmyByHandle                              @ 00696690  body=84, c=0/4
//   GetPlayerGlobalAfterLoadStateName                            @ 0069a144  body=52, c=0/4
//   GetPlayerGlobalBeforeSaveStateName                           @ 0069a0b4  body=52, c=0/4
//   GetPlayerGrHandle                                            @ 006973d4  body=36, c=0/3
//   GetPlayerGrHandleByHandle                                    @ 006973f8  body=48, c=0/4
//   GetPlayerGroupsAfterLoadStateName                            @ 0069a264  body=52, c=0/4
//   GetPlayerGroupsBeforeSaveStateName                           @ 0069a1d4  body=52, c=0/4
//   GetPlayerGroupsCountInArmyByHandle                           @ 00696658  body=55, c=0/3
//   GetPlayerHandleByIndex                                       @ 006948a0  body=49, c=0/3
//   GetPlayerHandleByName                                        @ 0069503c  body=25, c=0/3
//   GetPlayerHandleInterfaceIO                                   @ 00694a08  body=35, c=0/1
//   GetPlayerIndexByHandle                                       @ 006962fc  body=38, c=0/3
//   GetPlayerIndexInterfaceIO                                    @ 00694a2c  body=41, c=0/2
//   GetPlayerIntValueByHandle                                    @ 00694270  body=39, c=0/3
//   GetPlayerIntValueIndByHandle                                 @ 006943a4  body=39, c=0/3
//   GetPlayerNameByControlMode                                   @ 00694944  body=126, c=0/7
//   GetPlayerNameByHandle                                        @ 006962c8  body=50, c=0/4
//   GetPlayerNameByIndex                                         @ 00694814  body=75, c=0/5
//   GetPlayerNameInterfaceIO                                     @ 006949c4  body=68, c=0/3
//   GetPlayerRaceIndexByHandle                                   @ 0069834c  body=36, c=0/3
//   GetPlayerRaceNameByHandle                                    @ 006982f0  body=55, c=0/4
//   GetPlayerRaceTagByHandle                                     @ 00698328  body=34, c=0/2
//   GetPlayerSecondCubeByHandle                                  @ 00696228  body=47, c=0/3
//   GetPlayerStateMachineHandle                                  @ 006c5324  body=31, c=0/2
//   GetPlayerStatic                                              @ 00694178  body=54, c=0/3
//   GetPlayerValueByHandle                                       @ 00694210  body=53, c=0/4
//   GetPlayerValueIndByHandle                                    @ 0069436c  body=55, c=0/4
//   IsPlayerByHandle                                             @ 0060de24  body=25, c=0/2
//   PlayerAddArmyByHandle                                        @ 006976a8  body=78, c=0/4
//   PlayerAddGroupToArmyByHandle                                 @ 006976f8  body=142, c=0/6
//   PlayerCalcGroupsInArmiesByHandle                             @ 00696324  body=48, c=0/4
//   PlayerCalcRectangleInArmyByHandle                            @ 00696388  body=55, c=0/3
//   PlayerCalcRectangleInArmyExtByHandle                         @ 006963f8  body=57, c=0/3
//   PlayerCalcRectanglesInArmiesByHandle                         @ 00696354  body=52, c=0/3
//   PlayerCalcRectanglesInArmiesExtByHandle                      @ 006963c0  body=54, c=0/3
//   PlayerCastCubes2d6ByHandle                                   @ 006961cc  body=43, c=0/4
//   PlayerExecuteStateByHandle                                   @ 006944a0  body=80, c=0/5
//   PlayerGetArmySegmentDistanceByHandle                         @ 006993a8  body=147, c=0/7
//   PlayerMoveToPlayerByHandle                                   @ 00698668  body=251, c=0/10
//   PlayerRemoveArmyByHandle                                     @ 00697660  body=71, c=0/4
//   PlayerRemoveGroupFromArmyByHandle                            @ 006966e4  body=86, c=0/4
//   PlayerSaveCurrentArmiesRectanglesByHandle                    @ 00697428  body=48, c=0/3
//   PlayerSwitchToByHandle                                       @ 006ac904  body=32, c=0/3
//   SetPlayerBoolValueByHandle                                   @ 0069431c  body=38, c=0/3
//   SetPlayerBoolValueIndByHandle                                @ 00694478  body=38, c=0/3
//   SetPlayerControlMode                                         @ 0069454c  body=68, c=0/5
//   SetPlayerControlModeByHandle                                 @ 006945c8  body=45, c=0/4
//   SetPlayerControlModeIntByHandle                              @ 00694618  body=32, c=0/3
//   SetPlayerEnabled                                             @ 00694140  body=53, c=0/3
//   SetPlayerFloatValueByHandle                                  @ 00694298  body=38, c=0/3
//   SetPlayerFloatValueIndByHandle                               @ 00694428  body=38, c=0/3
//   SetPlayerGlobalAfterLoadStateName                            @ 0069a178  body=78, c=0/5
//   SetPlayerGlobalBeforeSaveStateName                           @ 0069a0e8  body=78, c=0/5
//   SetPlayerGroupsAfterLoadStateName                            @ 0069a298  body=78, c=0/5
//   SetPlayerGroupsBeforeSaveStateName                           @ 0069a208  body=78, c=0/5
//   SetPlayerHandleInterfaceIO                                   @ 00694a58  body=46, c=0/3
//   SetPlayerIntValueByHandle                                    @ 00694248  body=38, c=0/3
//   SetPlayerIntValueIndByHandle                                 @ 006943cc  body=38, c=0/3
//   SetPlayerNameByIndex                                         @ 00694860  body=62, c=0/4
//   SetPlayerRaceIndexByHandle                                   @ 006983f8  body=101, c=0/6
//   SetPlayerRaceNameByHandle                                    @ 00698370  body=67, c=0/5
//   SetPlayerRaceTagByHandle                                     @ 006983b4  body=67, c=0/5
//   SetPlayerStatic                                              @ 006941b0  body=53, c=0/3
//   SetPlayerValueByHandle                                       @ 006941e8  body=38, c=0/3
//   SetPlayerValueIndByHandle                                    @ 00694344  body=38, c=0/3
//
// =============================================================== //

// --- AddPlayerEnemyPlayerByHandle  @006981d0  body=54  c=0/3 ---
//   callees: FUN_0078eba4, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure AddPlayerEnemyPlayerByHandle(plhandle, enemyplhandle: Integer) */

void __stdcall AddPlayerEnemyPlayerByHandle(int plhandle,int enemyplhandle)

{
  DMScriptRoot *pDVar1;
  TPlayer *pTVar2;
  TPlayer *pTVar3;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)pDVar1,plhandle);
  pDVar1 = GetDMScriptRoot();
  pTVar3 = ValidatePlayerHandle((undefined *)pDVar1,enemyplhandle);
  if ((pTVar2 != (TPlayer *)0x0) && (pTVar3 != (TPlayer *)0x0)) {
    FUN_0078eba4(pTVar2,pTVar3);
  }
  return;
}


// --- AddPlayerFriendPlayerByHandle  @00698208  body=54  c=0/3 ---
//   callees: FUN_0078eb44, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure AddPlayerFriendPlayerByHandle(plhandle, friendplhandle: Integer) */

void __stdcall AddPlayerFriendPlayerByHandle(int plhandle,int friendplhandle)

{
  DMScriptRoot *pDVar1;
  TPlayer *pTVar2;
  TPlayer *pTVar3;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)pDVar1,plhandle);
  pDVar1 = GetDMScriptRoot();
  pTVar3 = ValidatePlayerHandle((undefined *)pDVar1,friendplhandle);
  if ((pTVar2 != (TPlayer *)0x0) && (pTVar3 != (TPlayer *)0x0)) {
    FUN_0078eb44(pTVar2,pTVar3);
  }
  return;
}


// --- CreatePlayerFirst  @00694ae0  body=87  c=0/8 ---
//   callees: FUN_00572df0, FUN_00710068, FUN_0078e320, FUN_0078e444, FUN_0078fe5c, FUN_00846de4, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function CreatePlayerFirst(const playername, racename, controlmode: String): Integer
    */

int __stdcall CreatePlayerFirst(char *playername,char *racename,char *controlmode)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 uVar3;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0078fe5c(pDVar1->submanager->players_collection);
  pDVar1 = GetDMScriptRoot();
  uVar3 = FUN_00710068(pDVar1->submanager);
  uVar3 = FUN_00572df0(uVar3,racename);
  FUN_0078e320(iVar2,uVar3);
  _System_LStrAsg((char **)(iVar2 + 0xc),playername);
  uVar3 = FUN_00846de4(controlmode);
  FUN_0078e444(iVar2,uVar3);
  return iVar2;
}


// --- CreatePlayerInsert  @00694b38  body=94  c=0/8 ---
//   callees: FUN_00572df0, FUN_00710068, FUN_0078e320, FUN_0078e444, FUN_0078fe84, FUN_00846de4, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function CreatePlayerInsert(const playername, racename, controlmode: String; const
   index: Integer): Integer */

int __stdcall CreatePlayerInsert(char *playername,char *racename,char *controlmode,int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 uVar3;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0078fe84(pDVar1->submanager->players_collection,index);
  if (iVar2 != 0) {
    pDVar1 = GetDMScriptRoot();
    uVar3 = FUN_00710068(pDVar1->submanager);
    uVar3 = FUN_00572df0(uVar3,racename);
    FUN_0078e320(iVar2,uVar3);
    _System_LStrAsg((char **)(iVar2 + 0xc),playername);
    uVar3 = FUN_00846de4(controlmode);
    FUN_0078e444(iVar2,uVar3);
  }
  return iVar2;
}


// --- DeletePlayerByHandle  @00698188  body=70  c=0/5 ---
//   callees: FUN_005d8460, FUN_0078ff98, GetDMScriptRoot, GetUIRootManager, ValidatePlayerHandle


/* DWS-native: procedure DeletePlayerByHandle(plhandle: Integer) */

void __stdcall DeletePlayerByHandle(int plhandle)

{
  DMScriptRoot *pDVar1;
  TPlayer *pTVar2;
  undefined *puVar3;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)pDVar1,plhandle);
  if (pTVar2 != (TPlayer *)0x0) {
    pDVar1 = GetDMScriptRoot();
    puVar3 = GetUIRootManager((undefined *)pDVar1->submanager);
    FUN_005d8460(*(undefined4 *)(puVar3 + 0xe8));
    pDVar1 = GetDMScriptRoot();
    FUN_0078ff98(pDVar1->submanager->players_collection,pTVar2);
  }
  return;
}


// --- DeletePlayerEnemyPlayerByHandle  @00698240  body=54  c=0/3 ---
//   callees: FUN_0078ebc4, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure DeletePlayerEnemyPlayerByHandle(plhandle, enemyplhandle: Integer) */

void __stdcall DeletePlayerEnemyPlayerByHandle(int plhandle,int enemyplhandle)

{
  DMScriptRoot *pDVar1;
  TPlayer *pTVar2;
  TPlayer *pTVar3;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)pDVar1,plhandle);
  pDVar1 = GetDMScriptRoot();
  pTVar3 = ValidatePlayerHandle((undefined *)pDVar1,enemyplhandle);
  if ((pTVar2 != (TPlayer *)0x0) && (pTVar3 != (TPlayer *)0x0)) {
    FUN_0078ebc4(pTVar2,pTVar3);
  }
  return;
}


// --- DeletePlayerFriendPlayerByHandle  @00698278  body=54  c=0/3 ---
//   callees: FUN_0078eb64, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure DeletePlayerFriendPlayerByHandle(plhandle, friendplhandle: Integer) */

void __stdcall DeletePlayerFriendPlayerByHandle(int plhandle,int friendplhandle)

{
  DMScriptRoot *pDVar1;
  TPlayer *pTVar2;
  TPlayer *pTVar3;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)pDVar1,plhandle);
  pDVar1 = GetDMScriptRoot();
  pTVar3 = ValidatePlayerHandle((undefined *)pDVar1,friendplhandle);
  if ((pTVar2 != (TPlayer *)0x0) && (pTVar3 != (TPlayer *)0x0)) {
    FUN_0078eb64(pTVar2,pTVar3);
  }
  return;
}


// --- GetPlayerArmiesCalcNeededByHandle  @00697458  body=52  c=0/3 ---
//   callees: FUN_0078d808, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerArmiesCalcNeededByHandle(plhandle: Integer; enemyarmies: Boolean):
   Boolean */

bool __stdcall GetPlayerArmiesCalcNeededByHandle(int plhandle,bool enemyarmies)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  TPlayer *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar2 == (TPlayer *)0x0) {
    uVar1 = 0;
  }
  else if (enemyarmies) {
    uVar1 = FUN_0078d808(*(undefined4 *)&pTVar2->field_0x6c);
  }
  else {
    uVar1 = FUN_0078d808(*(undefined4 *)&pTVar2->field_0x68);
  }
  return (bool)uVar1;
}


// --- GetPlayerArmiesCountByHandle  @00696624  body=52  c=0/3 ---
//   callees: FUN_0078a374, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerArmiesCountByHandle(plhandle: Integer; enemyarmies: Boolean):
   Integer */

int __stdcall GetPlayerArmiesCountByHandle(int plhandle,bool enemyarmies)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 == (TPlayer *)0x0) {
    iVar2 = 0;
  }
  else if (enemyarmies) {
    iVar2 = FUN_0078a374(*(undefined4 *)&pTVar1->field_0x6c);
  }
  else {
    iVar2 = FUN_0078a374(*(undefined4 *)&pTVar1->field_0x68);
  }
  return iVar2;
}


// --- GetPlayerBoolValueByHandle  @006942f4  body=39  c=0/3 ---
//   callees: FUN_0086414c, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerBoolValueByHandle(plhandle: Integer; const key: String): Boolean */

bool __stdcall GetPlayerBoolValueByHandle(int plhandle,char *key)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  TPlayer *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar2 == (TPlayer *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_0086414c(pTVar2->state_machine,key);
  }
  return (bool)uVar1;
}


// --- GetPlayerBoolValueIndByHandle  @00694450  body=39  c=0/3 ---
//   callees: FUN_008643a8, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerBoolValueIndByHandle(plhandle: Integer; index: Integer): Boolean */

bool __stdcall GetPlayerBoolValueIndByHandle(int plhandle,int index)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  TPlayer *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar2 == (TPlayer *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_008643a8(pTVar2->state_machine,index);
  }
  return (bool)uVar1;
}


// --- GetPlayerControlMode  @006944fc  body=77  c=0/4 ---
//   callees: GetDMScriptRoot, GetPlayersCollection, _LocaleString_LookupByIndex, _PlayersCollection_FindByName


/* DWS-native: function GetPlayerControlMode(const playername: String): String */

char * __stdcall GetPlayerControlMode(char *playername)

{
  TGameSubManager *pTVar1;
  undefined *puVar2;
  int iVar3;
  char *pcVar4;
  undefined4 in_stack_00000008;
  
  pTVar1 = (TGameSubManager *)GetDMScriptRoot();
  puVar2 = GetPlayersCollection(pTVar1);
  if (puVar2 == (undefined *)0x0) {
    iVar3 = 0;
  }
  else {
    pTVar1 = (TGameSubManager *)GetDMScriptRoot();
    puVar2 = GetPlayersCollection(pTVar1);
    iVar3 = _PlayersCollection_FindByName(puVar2,in_stack_00000008);
  }
  if (iVar3 == 0) {
    pcVar4 = (char *)_LocaleString_LookupByIndex(0,playername);
  }
  else {
    pcVar4 = (char *)_LocaleString_LookupByIndex(*(undefined1 *)(iVar3 + 0x1c),playername);
  }
  return pcVar4;
}


// --- GetPlayerControlModeByHandle  @00694590  body=54  c=0/3 ---
//   callees: GetDMScriptRoot, ValidatePlayerHandle, _LocaleString_LookupByIndex


/* DWS-native: function GetPlayerControlModeByHandle(plhandle: Integer): String */

char * __stdcall GetPlayerControlModeByHandle(int plhandle)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  char *pcVar2;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,in_stack_00000008);
  if (pTVar1 == (TPlayer *)0x0) {
    pcVar2 = (char *)_LocaleString_LookupByIndex(0,plhandle);
  }
  else {
    pcVar2 = (char *)_LocaleString_LookupByIndex(pTVar1->control_mode,plhandle);
  }
  return pcVar2;
}


// --- GetPlayerControlModeByIndex  @006948d4  body=75  c=0/5 ---
//   callees: FUN_0078f8e4, GetDMScriptRoot, GetPlayersCollection, _LocaleString_LookupByIndex, _System_LStrClr


/* DWS-native: function GetPlayerControlModeByIndex(playerindex: Integer): String */

char * __stdcall GetPlayerControlModeByIndex(int playerindex)

{
  TGameSubManager *pTVar1;
  undefined *puVar2;
  int iVar3;
  char *pcVar4;
  undefined4 in_stack_00000008;
  
  pTVar1 = (TGameSubManager *)GetDMScriptRoot();
  puVar2 = GetPlayersCollection(pTVar1);
  if (puVar2 == (undefined *)0x0) {
    iVar3 = 0;
  }
  else {
    pTVar1 = (TGameSubManager *)GetDMScriptRoot();
    puVar2 = GetPlayersCollection(pTVar1);
    iVar3 = FUN_0078f8e4(puVar2,in_stack_00000008);
  }
  if (iVar3 == 0) {
    pcVar4 = _System_LStrClr((char **)playerindex);
  }
  else {
    pcVar4 = (char *)_LocaleString_LookupByIndex(*(undefined1 *)(iVar3 + 0x1c),playerindex);
  }
  return pcVar4;
}


// --- GetPlayerControlModeIntByHandle  @006945f8  body=32  c=0/2 ---
//   callees: GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerControlModeIntByHandle(plhandle: Integer): Integer */

int __stdcall GetPlayerControlModeIntByHandle(int plhandle)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  uint uVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 == (TPlayer *)0x0) {
    uVar2 = 0;
  }
  else {
    uVar2 = (uint)pTVar1->control_mode;
  }
  return uVar2;
}


// --- GetPlayerCountOfEnemyPlayers  @00694ea0  body=38  c=0/4 ---
//   callees: FUN_0078ebd0, GetDMScriptRoot, GetPlayersCollection, _PlayersCollection_FindByName


/* DWS-native: function GetPlayerCountOfEnemyPlayers(const playername: String): Integer */

int __stdcall GetPlayerCountOfEnemyPlayers(char *playername)

{
  TGameSubManager *submanager;
  undefined *puVar1;
  int iVar2;
  
  submanager = (TGameSubManager *)GetDMScriptRoot();
  puVar1 = GetPlayersCollection(submanager);
  iVar2 = _PlayersCollection_FindByName(puVar1,playername);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_0078ebd0();
  }
  return iVar2;
}


// --- GetPlayerCountOfEnemyPlayersByHandle  @00694ec8  body=51  c=0/4 ---
//   callees: FUN_0078ebd0, GetDMScriptRoot, GetPlayersCollection, ValidatePlayerHandle


/* DWS-native: function GetPlayerCountOfEnemyPlayersByHandle(playerhandle: Integer): Integer */

int __stdcall GetPlayerCountOfEnemyPlayersByHandle(int playerhandle)

{
  TGameSubManager *submanager;
  undefined *puVar1;
  DMScriptRoot *root;
  TPlayer *pTVar2;
  int iVar3;
  
  iVar3 = 0;
  submanager = (TGameSubManager *)GetDMScriptRoot();
  puVar1 = GetPlayersCollection(submanager);
  if (puVar1 != (undefined *)0x0) {
    root = GetDMScriptRoot();
    pTVar2 = ValidatePlayerHandle((undefined *)root,playerhandle);
    if (pTVar2 != (TPlayer *)0x0) {
      iVar3 = FUN_0078ebd0();
    }
  }
  return iVar3;
}


// --- GetPlayerCountOfFriendPlayersByHandle  @00694fb4  body=33  c=0/3 ---
//   callees: FUN_0078eb70, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerCountOfFriendPlayersByHandle(playerhandle: Integer): Integer */

int __stdcall GetPlayerCountOfFriendPlayersByHandle(int playerhandle)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,playerhandle);
  if (pTVar1 == (TPlayer *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_0078eb70();
  }
  return iVar2;
}


// --- GetPlayerCountOfGameObjects  @00694758  body=56  c=0/4 ---
//   callees: FUN_0078edec, GetDMScriptRoot, GetPlayersCollection, _PlayersCollection_FindByName


/* DWS-native: function GetPlayerCountOfGameObjects(const playername: String): Integer */

int __stdcall GetPlayerCountOfGameObjects(char *playername)

{
  TGameSubManager *pTVar1;
  undefined *puVar2;
  int iVar3;
  
  pTVar1 = (TGameSubManager *)GetDMScriptRoot();
  puVar2 = GetPlayersCollection(pTVar1);
  if (puVar2 == (undefined *)0x0) {
    iVar3 = 0;
  }
  else {
    pTVar1 = (TGameSubManager *)GetDMScriptRoot();
    puVar2 = GetPlayersCollection(pTVar1);
    iVar3 = _PlayersCollection_FindByName(puVar2,playername);
  }
  if (iVar3 == 0) {
    iVar3 = 0;
  }
  else {
    iVar3 = FUN_0078edec();
  }
  return iVar3;
}


// --- GetPlayerCountOfGroupsByHandle  @00699d60  body=54  c=0/4 ---
//   callees: GetDMScriptRoot, GetPlayersCollection, ValidatePlayerHandle, _Collection_Count


/* DWS-native: function GetPlayerCountOfGroupsByHandle(plhandle: Integer): Integer */

int __stdcall GetPlayerCountOfGroupsByHandle(int plhandle)

{
  TGameSubManager *submanager;
  undefined *puVar1;
  DMScriptRoot *root;
  TPlayer *pTVar2;
  int iVar3;
  
  submanager = (TGameSubManager *)GetDMScriptRoot();
  puVar1 = GetPlayersCollection(submanager);
  if (puVar1 == (undefined *)0x0) {
    iVar3 = 0;
  }
  else {
    root = GetDMScriptRoot();
    pTVar2 = ValidatePlayerHandle((undefined *)root,plhandle);
    if (pTVar2 == (TPlayer *)0x0) {
      iVar3 = 0;
    }
    else {
      iVar3 = _Collection_Count(*(TCollection_Internal **)&pTVar2->field_0x30);
    }
  }
  return iVar3;
}


// --- GetPlayerCountOfGroupsByName  @00699cec  body=102  c=0/6 ---
//   callees: GetDMScriptRoot, GetPlayersCollection, _Collection_Count, _PlayersCollection_FindByName, _System_LStrAddRef, _System_LStrClr


/* DWS-native: function GetPlayerCountOfGroupsByName(plname: String): Integer */

int __stdcall GetPlayerCountOfGroupsByName(char *plname)

{
  TGameSubManager *pTVar1;
  undefined *puVar2;
  int iVar3;
  char *pcVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x699cf8;
  _System_LStrAddRef(plname);
  puStack_10 = &LAB_00699d52;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  pTVar1 = (TGameSubManager *)GetDMScriptRoot();
  puVar2 = GetPlayersCollection(pTVar1);
  if (puVar2 != (undefined *)0x0) {
    pTVar1 = (TGameSubManager *)GetDMScriptRoot();
    puVar2 = GetPlayersCollection(pTVar1);
    iVar3 = _PlayersCollection_FindByName(puVar2,plname);
    if (iVar3 != 0) {
      _Collection_Count(*(TCollection_Internal **)(iVar3 + 0x30));
    }
  }
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_00699d59;
  puStack_10 = (undefined1 *)0x699d51;
  pcVar4 = _System_LStrClr(&plname);
  return (int)pcVar4;
}


// --- GetPlayerCubeRandomValue  @00696258  body=57  c=0/4 ---
//   callees: FUN_0078e2bc, GetDMScriptRoot, GetPlayersCollection, ValidatePlayerHandle


/* DWS-native: function GetPlayerCubeRandomValue(playerhandle: Integer): Float */

float __stdcall GetPlayerCubeRandomValue(int playerhandle)

{
  TGameSubManager *submanager;
  undefined *puVar1;
  DMScriptRoot *root;
  TPlayer *pTVar2;
  float fVar3;
  
  submanager = (TGameSubManager *)GetDMScriptRoot();
  puVar1 = GetPlayersCollection(submanager);
  fVar3 = 0.0;
  if (puVar1 != (undefined *)0x0) {
    root = GetDMScriptRoot();
    pTVar2 = ValidatePlayerHandle((undefined *)root,playerhandle);
    fVar3 = 0.0;
    if (pTVar2 != (TPlayer *)0x0) {
      fVar3 = (float)FUN_0078e2bc();
    }
  }
  return fVar3;
}


// --- GetPlayerCurrentPlHandle  @00697330  body=28  c=0/3 ---
//   callees: GetCurrentExecutionTarget, GetDMScriptRoot, IsCurrentExecutionTargetPlayer


/* DWS-native: function GetPlayerCurrentPlHandle(): Integer */

int __stdcall GetPlayerCurrentPlHandle(void)

{
  char cVar1;
  DMScriptRoot *root;
  undefined *puVar2;
  
  GetDMScriptRoot();
  cVar1 = IsCurrentExecutionTargetPlayer();
  if (cVar1 != '\0') {
    root = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget((undefined *)root);
    return (int)puVar2;
  }
  return 0;
}


// --- GetPlayerEnabled  @00694108  body=56  c=0/4 ---
//   callees: FUN_0078e2f8, GetDMScriptRoot, GetPlayersCollection, _PlayersCollection_FindByName


/* DWS-native: function GetPlayerEnabled(const playername: String): Boolean */

bool __stdcall GetPlayerEnabled(char *playername)

{
  undefined1 uVar1;
  TGameSubManager *pTVar2;
  undefined *puVar3;
  int iVar4;
  
  pTVar2 = (TGameSubManager *)GetDMScriptRoot();
  puVar3 = GetPlayersCollection(pTVar2);
  if (puVar3 == (undefined *)0x0) {
    iVar4 = 0;
  }
  else {
    pTVar2 = (TGameSubManager *)GetDMScriptRoot();
    puVar3 = GetPlayersCollection(pTVar2);
    iVar4 = _PlayersCollection_FindByName(puVar3,playername);
  }
  if (iVar4 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_0078e2f8();
  }
  return (bool)uVar1;
}


// --- GetPlayerEnemyArmyDistanceToPointByHandle  @0069862c  body=57  c=0/3 ---
//   callees: FUN_0078c510, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerEnemyArmyDistanceToPointByHandle(plhandle: Integer; armyindex:
   Integer; px, pz: Float): Float */

float __stdcall
GetPlayerEnemyArmyDistanceToPointByHandle(int plhandle,int armyindex,float px,float pz)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 == (TPlayer *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = (float)FUN_0078c510(*(undefined4 *)&pTVar1->field_0x6c,armyindex);
  }
  return fVar2;
}


// --- GetPlayerFirstCubeByHandle  @006961f8  body=47  c=0/3 ---
//   callees: GetDMScriptRoot, GetPlayersCollection, ValidatePlayerHandle


/* DWS-native: function GetPlayerFirstCubeByHandle(playerhandle: Integer): Integer */

int __stdcall GetPlayerFirstCubeByHandle(int playerhandle)

{
  TGameSubManager *submanager;
  undefined *puVar1;
  DMScriptRoot *root;
  TPlayer *pTVar2;
  int iVar3;
  
  iVar3 = 0;
  submanager = (TGameSubManager *)GetDMScriptRoot();
  puVar1 = GetPlayersCollection(submanager);
  if (puVar1 != (undefined *)0x0) {
    root = GetDMScriptRoot();
    pTVar2 = ValidatePlayerHandle((undefined *)root,playerhandle);
    if (pTVar2 != (TPlayer *)0x0) {
      iVar3 = *(int *)&pTVar2->field_0x50;
    }
  }
  return iVar3;
}


// --- GetPlayerFloatValueByHandle  @006942c0  body=49  c=0/3 ---
//   callees: FUN_00863fdc, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerFloatValueByHandle(plhandle: Integer; const key: String): Float */

float __stdcall GetPlayerFloatValueByHandle(int plhandle,char *key)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  fVar2 = 0.0;
  if (pTVar1 != (TPlayer *)0x0) {
    fVar2 = (float)FUN_00863fdc(pTVar1->state_machine,key);
  }
  return fVar2;
}


// --- GetPlayerFloatValueIndByHandle  @006943f4  body=51  c=0/3 ---
//   callees: FUN_00864238, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerFloatValueIndByHandle(plhandle: Integer; index: Integer): Float */

float __stdcall GetPlayerFloatValueIndByHandle(int plhandle,int index)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 == (TPlayer *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = (float)FUN_00864238(pTVar1->state_machine,index);
  }
  return fVar2;
}


// --- GetPlayerGRHandleInArmyByHandle  @00696690  body=84  c=0/4 ---
//   callees: FUN_0078a3f4, GetDMScriptRoot, ValidatePlayerHandle, _GroupStruct_GetHandle


/* DWS-native: function GetPlayerGRHandleInArmyByHandle(plhandle: Integer; armyindex: Integer;
   groupindex: Integer; enemyarmy: Boolean): Integer */

int __stdcall
GetPlayerGRHandleInArmyByHandle(int plhandle,int armyindex,int groupindex,bool enemyarmy)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 == (TPlayer *)0x0) {
    iVar2 = 0;
  }
  else if (enemyarmy) {
    FUN_0078a3f4(*(undefined4 *)&pTVar1->field_0x6c,armyindex,groupindex);
    iVar2 = _GroupStruct_GetHandle();
  }
  else {
    FUN_0078a3f4(*(undefined4 *)&pTVar1->field_0x68,armyindex,groupindex);
    iVar2 = _GroupStruct_GetHandle();
  }
  return iVar2;
}


// --- GetPlayerGlobalAfterLoadStateName  @0069a144  body=52  c=0/4 ---
//   callees: GetDMScriptRoot, ValidatePlayerHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetPlayerGlobalAfterLoadStateName(plhnd: Integer): String */

char * __stdcall GetPlayerGlobalAfterLoadStateName(int plhnd)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,in_stack_00000008);
  if (pTVar1 == (TPlayer *)0x0) {
    plhnd = (int)_System_LStrClr((char **)plhnd);
  }
  else {
    _System_LStrAsg((char **)plhnd,*(char **)&pTVar1->field_0x5c);
  }
  return (char *)plhnd;
}


// --- GetPlayerGlobalBeforeSaveStateName  @0069a0b4  body=52  c=0/4 ---
//   callees: GetDMScriptRoot, ValidatePlayerHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetPlayerGlobalBeforeSaveStateName(plhnd: Integer): String */

char * __stdcall GetPlayerGlobalBeforeSaveStateName(int plhnd)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,in_stack_00000008);
  if (pTVar1 == (TPlayer *)0x0) {
    plhnd = (int)_System_LStrClr((char **)plhnd);
  }
  else {
    _System_LStrAsg((char **)plhnd,*(char **)&pTVar1->field_0x58);
  }
  return (char *)plhnd;
}


// --- GetPlayerGrHandle  @006973d4  body=36  c=0/3 ---
//   callees: FUN_00705ea4, GetDMScriptRoot, _GroupStruct_GetHandle


/* DWS-native: function GetPlayerGrHandle(const playername: String; const groupname: String):
   Integer */

int __stdcall GetPlayerGrHandle(char *playername,char *groupname)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_00705ea4(pDVar1,playername,groupname);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = _GroupStruct_GetHandle();
  }
  return iVar2;
}


// --- GetPlayerGrHandleByHandle  @006973f8  body=48  c=0/4 ---
//   callees: FUN_007c0104, GetDMScriptRoot, ValidatePlayerHandle, _GroupStruct_GetHandle


/* DWS-native: function GetPlayerGrHandleByHandle(const playerhandle: Integer; const groupname:
   String): Integer */

int __stdcall GetPlayerGrHandleByHandle(int playerhandle,char *groupname)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,playerhandle);
  if (pTVar1 == (TPlayer *)0x0) {
    iVar2 = 0;
  }
  else {
    FUN_007c0104(*(undefined4 *)&pTVar1->field_0x30,groupname);
    iVar2 = _GroupStruct_GetHandle();
  }
  return iVar2;
}


// --- GetPlayerGroupsAfterLoadStateName  @0069a264  body=52  c=0/4 ---
//   callees: GetDMScriptRoot, ValidatePlayerHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetPlayerGroupsAfterLoadStateName(plhnd: Integer): String */

char * __stdcall GetPlayerGroupsAfterLoadStateName(int plhnd)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,in_stack_00000008);
  if (pTVar1 == (TPlayer *)0x0) {
    plhnd = (int)_System_LStrClr((char **)plhnd);
  }
  else {
    _System_LStrAsg((char **)plhnd,*(char **)&pTVar1->field_0x64);
  }
  return (char *)plhnd;
}


// --- GetPlayerGroupsBeforeSaveStateName  @0069a1d4  body=52  c=0/4 ---
//   callees: GetDMScriptRoot, ValidatePlayerHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetPlayerGroupsBeforeSaveStateName(plhnd: Integer): String */

char * __stdcall GetPlayerGroupsBeforeSaveStateName(int plhnd)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,in_stack_00000008);
  if (pTVar1 == (TPlayer *)0x0) {
    plhnd = (int)_System_LStrClr((char **)plhnd);
  }
  else {
    _System_LStrAsg((char **)plhnd,*(char **)&pTVar1->field_0x60);
  }
  return (char *)plhnd;
}


// --- GetPlayerGroupsCountInArmyByHandle  @00696658  body=55  c=0/3 ---
//   callees: FUN_0078a3c8, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerGroupsCountInArmyByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean): Integer */

int __stdcall GetPlayerGroupsCountInArmyByHandle(int plhandle,int armyindex,bool enemyarmy)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 == (TPlayer *)0x0) {
    iVar2 = 0;
  }
  else if (enemyarmy) {
    iVar2 = FUN_0078a3c8(*(undefined4 *)&pTVar1->field_0x6c,armyindex);
  }
  else {
    iVar2 = FUN_0078a3c8(*(undefined4 *)&pTVar1->field_0x68,armyindex);
  }
  return iVar2;
}


// --- GetPlayerHandleByIndex  @006948a0  body=49  c=0/3 ---
//   callees: FUN_0078f8e4, GetDMScriptRoot, GetPlayersCollection


/* DWS-native: function GetPlayerHandleByIndex(playerindex: Integer): Integer */

int __stdcall GetPlayerHandleByIndex(int playerindex)

{
  TGameSubManager *pTVar1;
  undefined *puVar2;
  int iVar3;
  
  pTVar1 = (TGameSubManager *)GetDMScriptRoot();
  puVar2 = GetPlayersCollection(pTVar1);
  if (puVar2 == (undefined *)0x0) {
    iVar3 = 0;
  }
  else {
    pTVar1 = (TGameSubManager *)GetDMScriptRoot();
    puVar2 = GetPlayersCollection(pTVar1);
    iVar3 = FUN_0078f8e4(puVar2,playerindex);
  }
  if (iVar3 == 0) {
    iVar3 = 0;
  }
  return iVar3;
}


// --- GetPlayerHandleByName  @0069503c  body=25  c=0/3 ---
//   callees: GetDMScriptRoot, GetPlayersCollection, _PlayersCollection_FindByName


/* DWS-native: function GetPlayerHandleByName(const playername: String): Integer */

int __stdcall GetPlayerHandleByName(char *playername)

{
  TGameSubManager *submanager;
  undefined *puVar1;
  int iVar2;
  
  submanager = (TGameSubManager *)GetDMScriptRoot();
  puVar1 = GetPlayersCollection(submanager);
  iVar2 = _PlayersCollection_FindByName(puVar1,playername);
  return iVar2;
}


// --- GetPlayerHandleInterfaceIO  @00694a08  body=35  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetPlayerHandleInterfaceIO(): Integer */

int __stdcall GetPlayerHandleInterfaceIO(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)&pDVar1->submanager->field_0x68 != 0) {
    pDVar1 = GetDMScriptRoot();
    return *(int *)(*(int *)&pDVar1->submanager->field_0x68 + 0x108);
  }
  return 0;
}


// --- GetPlayerIndexByHandle  @006962fc  body=38  c=0/3 ---
//   callees: FUN_0078e2b0, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerIndexByHandle(plhandle: Integer): Integer */

int __stdcall GetPlayerIndexByHandle(int plhandle)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  
  iVar2 = -1;
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 != (TPlayer *)0x0) {
    iVar2 = FUN_0078e2b0();
  }
  return iVar2;
}


// --- GetPlayerIndexInterfaceIO  @00694a2c  body=41  c=0/2 ---
//   callees: FUN_0078e2b0, GetDMScriptRoot


/* DWS-native: function GetPlayerIndexInterfaceIO(): Integer */

int __stdcall GetPlayerIndexInterfaceIO(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)&pDVar1->submanager->field_0x68 != 0) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = FUN_0078e2b0(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x68 + 0x108));
    return iVar2;
  }
  return -1;
}


// --- GetPlayerIntValueByHandle  @00694270  body=39  c=0/3 ---
//   callees: GetDMScriptRoot, ValidatePlayerHandle, _StateMachine_GetVariableInt


/* DWS-native: function GetPlayerIntValueByHandle(plhandle: Integer; const key: String): Integer */

int __stdcall GetPlayerIntValueByHandle(int plhandle,char *key)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 == (TPlayer *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = _StateMachine_GetVariableInt(pTVar1->state_machine,key);
  }
  return iVar2;
}


// --- GetPlayerIntValueIndByHandle  @006943a4  body=39  c=0/3 ---
//   callees: FUN_008642f8, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerIntValueIndByHandle(plhandle: Integer; index: Integer): Integer */

int __stdcall GetPlayerIntValueIndByHandle(int plhandle,int index)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 == (TPlayer *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_008642f8(pTVar1->state_machine,index);
  }
  return iVar2;
}


// --- GetPlayerNameByControlMode  @00694944  body=126  c=0/7 ---
//   callees: FUN_0078f8e4, FUN_00846de4, GetDMScriptRoot, GetPlayersCollection, _PlayersCollection_Count, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetPlayerNameByControlMode(const controlmode: String): String */

char * __stdcall GetPlayerNameByControlMode(char *controlmode)

{
  char cVar1;
  TGameSubManager *pTVar2;
  undefined *puVar3;
  char *pcVar4;
  char *pcVar5;
  int iVar6;
  undefined4 in_stack_00000008;
  
  _System_LStrClr((char **)controlmode);
  cVar1 = FUN_00846de4(in_stack_00000008);
  pTVar2 = (TGameSubManager *)GetDMScriptRoot();
  puVar3 = GetPlayersCollection(pTVar2);
  pcVar4 = (char *)0x0;
  if (puVar3 != (undefined *)0x0) {
    pTVar2 = (TGameSubManager *)GetDMScriptRoot();
    GetPlayersCollection(pTVar2);
    pcVar4 = (char *)_PlayersCollection_Count();
    if (-1 < (int)(pcVar4 + -1)) {
      iVar6 = 0;
      pcVar5 = pcVar4;
      do {
        pTVar2 = (TGameSubManager *)GetDMScriptRoot();
        puVar3 = GetPlayersCollection(pTVar2);
        pcVar4 = (char *)FUN_0078f8e4(puVar3,iVar6);
        if (cVar1 == pcVar4[0x1c]) {
          pTVar2 = (TGameSubManager *)GetDMScriptRoot();
          puVar3 = GetPlayersCollection(pTVar2);
          iVar6 = FUN_0078f8e4(puVar3,iVar6);
          _System_LStrAsg((char **)controlmode,*(char **)(iVar6 + 0xc));
          return controlmode;
        }
        iVar6 = iVar6 + 1;
        pcVar5 = pcVar5 + -1;
      } while (pcVar5 != (char *)0x0);
    }
  }
  return pcVar4;
}


// --- GetPlayerNameByHandle  @006962c8  body=50  c=0/4 ---
//   callees: GetDMScriptRoot, ValidatePlayerHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetPlayerNameByHandle(plhandle: Integer): String */

char * __stdcall GetPlayerNameByHandle(int plhandle)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  char *pcVar2;
  int in_stack_00000008;
  
  _System_LStrClr((char **)plhandle);
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,in_stack_00000008);
  pcVar2 = (char *)0x0;
  if (pTVar1 != (TPlayer *)0x0) {
    _System_LStrAsg((char **)plhandle,pTVar1->name);
    pcVar2 = (char *)plhandle;
  }
  return pcVar2;
}


// --- GetPlayerNameByIndex  @00694814  body=75  c=0/5 ---
//   callees: FUN_0078f8e4, GetDMScriptRoot, GetPlayersCollection, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetPlayerNameByIndex(playerindex: Integer): String */

char * __stdcall GetPlayerNameByIndex(int playerindex)

{
  TGameSubManager *pTVar1;
  undefined *puVar2;
  int iVar3;
  undefined4 in_stack_00000008;
  
  pTVar1 = (TGameSubManager *)GetDMScriptRoot();
  puVar2 = GetPlayersCollection(pTVar1);
  if (puVar2 == (undefined *)0x0) {
    iVar3 = 0;
  }
  else {
    pTVar1 = (TGameSubManager *)GetDMScriptRoot();
    puVar2 = GetPlayersCollection(pTVar1);
    iVar3 = FUN_0078f8e4(puVar2,in_stack_00000008);
  }
  if (iVar3 == 0) {
    playerindex = (int)_System_LStrClr((char **)playerindex);
  }
  else {
    _System_LStrAsg((char **)playerindex,*(char **)(iVar3 + 0xc));
  }
  return (char *)playerindex;
}


// --- GetPlayerNameInterfaceIO  @006949c4  body=68  c=0/3 ---
//   callees: GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetPlayerNameInterfaceIO(): String */

char * __stdcall GetPlayerNameInterfaceIO(void)

{
  DMScriptRoot *pDVar1;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)&pDVar1->submanager->field_0x68 + 0x108) == 0) {
    in_stack_00000004 = (char **)_System_LStrClr(in_stack_00000004);
  }
  else {
    pDVar1 = GetDMScriptRoot();
    _System_LStrAsg(in_stack_00000004,
                    *(char **)(*(int *)(*(int *)&pDVar1->submanager->field_0x68 + 0x108) + 0xc));
  }
  return (char *)in_stack_00000004;
}


// --- GetPlayerRaceIndexByHandle  @0069834c  body=36  c=0/3 ---
//   callees: FUN_00425a7c, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerRaceIndexByHandle(plhnd: Integer): Integer */

int __stdcall GetPlayerRaceIndexByHandle(int plhnd)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhnd);
  if (pTVar1 == (TPlayer *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_00425a7c(pTVar1->race_info);
  }
  return iVar2;
}


// --- GetPlayerRaceNameByHandle  @006982f0  body=55  c=0/4 ---
//   callees: GetDMScriptRoot, ValidatePlayerHandle, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetPlayerRaceNameByHandle(plhandle: Integer): String */

char * __stdcall GetPlayerRaceNameByHandle(int plhandle)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,in_stack_00000008);
  if (pTVar1 == (TPlayer *)0x0) {
    plhandle = (int)_System_LStrClr((char **)plhandle);
  }
  else {
    _System_LStrAsg((char **)plhandle,*(char **)(pTVar1->race_info + 0x10));
  }
  return (char *)plhandle;
}


// --- GetPlayerRaceTagByHandle  @00698328  body=34  c=0/2 ---
//   callees: GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerRaceTagByHandle(plhandle: Integer): Integer */

int __stdcall GetPlayerRaceTagByHandle(int plhandle)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 == (TPlayer *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(pTVar1->race_info + 0xc);
  }
  return iVar2;
}


// --- GetPlayerSecondCubeByHandle  @00696228  body=47  c=0/3 ---
//   callees: GetDMScriptRoot, GetPlayersCollection, ValidatePlayerHandle


/* DWS-native: function GetPlayerSecondCubeByHandle(playerhandle: Integer): Integer */

int __stdcall GetPlayerSecondCubeByHandle(int playerhandle)

{
  TGameSubManager *submanager;
  undefined *puVar1;
  DMScriptRoot *root;
  TPlayer *pTVar2;
  int iVar3;
  
  iVar3 = 0;
  submanager = (TGameSubManager *)GetDMScriptRoot();
  puVar1 = GetPlayersCollection(submanager);
  if (puVar1 != (undefined *)0x0) {
    root = GetDMScriptRoot();
    pTVar2 = ValidatePlayerHandle((undefined *)root,playerhandle);
    if (pTVar2 != (TPlayer *)0x0) {
      iVar3 = *(int *)&pTVar2->field_0x54;
    }
  }
  return iVar3;
}


// --- GetPlayerStateMachineHandle  @006c5324  body=31  c=0/2 ---
//   callees: GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function GetPlayerStateMachineHandle(const plhnd: Integer): Integer */

int __stdcall GetPlayerStateMachineHandle(int plhnd)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  TStateMachine *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhnd);
  if (pTVar1 == (TPlayer *)0x0) {
    pTVar2 = (TStateMachine *)0x0;
  }
  else {
    pTVar2 = pTVar1->state_machine;
  }
  return (int)pTVar2;
}


// --- GetPlayerStatic  @00694178  body=54  c=0/3 ---
//   callees: GetDMScriptRoot, GetPlayersCollection, _PlayersCollection_FindByName


/* DWS-native: function GetPlayerStatic(const playername: String): Boolean */

bool __stdcall GetPlayerStatic(char *playername)

{
  undefined1 uVar1;
  TGameSubManager *pTVar2;
  undefined *puVar3;
  int iVar4;
  
  pTVar2 = (TGameSubManager *)GetDMScriptRoot();
  puVar3 = GetPlayersCollection(pTVar2);
  if (puVar3 == (undefined *)0x0) {
    iVar4 = 0;
  }
  else {
    pTVar2 = (TGameSubManager *)GetDMScriptRoot();
    puVar3 = GetPlayersCollection(pTVar2);
    iVar4 = _PlayersCollection_FindByName(puVar3,playername);
  }
  if (iVar4 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar4 + 0x7c);
  }
  return (bool)uVar1;
}


// --- GetPlayerValueByHandle  @00694210  body=53  c=0/4 ---
//   callees: FUN_00863fb4, GetDMScriptRoot, ValidatePlayerHandle, _System_LStrClr


/* DWS-native: function GetPlayerValueByHandle(plhandle: Integer; const key: String): String */

char * __stdcall GetPlayerValueByHandle(int plhandle,char *key)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  char *pcVar2;
  undefined4 in_stack_0000000c;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,(int)key);
  pcVar2 = _System_LStrClr((char **)plhandle);
  if (pTVar1 != (TPlayer *)0x0) {
    pcVar2 = (char *)FUN_00863fb4(pTVar1->state_machine,in_stack_0000000c,plhandle);
  }
  return pcVar2;
}


// --- GetPlayerValueIndByHandle  @0069436c  body=55  c=0/4 ---
//   callees: FUN_00864210, GetDMScriptRoot, ValidatePlayerHandle, _System_LStrClr


/* DWS-native: function GetPlayerValueIndByHandle(plhandle: Integer; index: Integer): String */

char * __stdcall GetPlayerValueIndByHandle(int plhandle,int index)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  char *pcVar2;
  undefined4 in_stack_0000000c;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,index);
  if (pTVar1 == (TPlayer *)0x0) {
    pcVar2 = _System_LStrClr((char **)plhandle);
  }
  else {
    pcVar2 = (char *)FUN_00864210(pTVar1->state_machine,in_stack_0000000c,plhandle);
  }
  return pcVar2;
}


// --- IsPlayerByHandle  @0060de24  body=25  c=0/2 ---
//   callees: GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function IsPlayerByHandle(plhandle: Integer): Boolean */

bool __stdcall IsPlayerByHandle(int plhandle)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  return pTVar1 != (TPlayer *)0x0;
}


// --- PlayerAddArmyByHandle  @006976a8  body=78  c=0/4 ---
//   callees: FUN_0078a27c, FUN_0078a374, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function PlayerAddArmyByHandle(plhandle: Integer; enemyarmy: Boolean): integer */

int __stdcall PlayerAddArmyByHandle(int plhandle,bool enemyarmy)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  int unaff_ESI;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 != (TPlayer *)0x0) {
    if (enemyarmy) {
      FUN_0078a27c(*(undefined4 *)&pTVar1->field_0x6c);
      iVar2 = FUN_0078a374(*(undefined4 *)&pTVar1->field_0x6c);
      unaff_ESI = iVar2 + -1;
    }
    else {
      FUN_0078a27c(*(undefined4 *)&pTVar1->field_0x68);
      iVar2 = FUN_0078a374(*(undefined4 *)&pTVar1->field_0x68);
      unaff_ESI = iVar2 + -1;
    }
  }
  return unaff_ESI;
}


// --- PlayerAddGroupToArmyByHandle  @006976f8  body=142  c=0/6 ---
//   callees: FUN_0078a03c, GetDMScriptRoot, ResolveTaggedHandle, ValidatePlayerHandle, _Collection_Add, _Collection_IndexOf


/* DWS-native: function PlayerAddGroupToArmyByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; grouphandle: integer): integer */

int __stdcall
PlayerAddGroupToArmyByHandle(int plhandle,int armyindex,bool enemyarmy,int grouphandle)

{
  DMScriptRoot *pDVar1;
  TPlayer *pTVar2;
  int iVar3;
  undefined *value;
  int iVar4;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)pDVar1,plhandle);
  iVar4 = -1;
  if (pTVar2 != (TPlayer *)0x0) {
    if (enemyarmy) {
      iVar3 = FUN_0078a03c(*(undefined4 *)&pTVar2->field_0x6c,armyindex);
    }
    else {
      iVar3 = FUN_0078a03c(*(undefined4 *)&pTVar2->field_0x68,armyindex);
    }
    if (iVar3 != 0) {
      pDVar1 = GetDMScriptRoot();
      value = ResolveTaggedHandle((undefined *)pDVar1,grouphandle);
      if (value != (undefined *)0x0) {
        iVar4 = _Collection_IndexOf(*(TCollection_Internal **)(iVar3 + 8),value);
        if (iVar4 == -1) {
          _Collection_Add(*(TCollection_Internal **)(iVar3 + 8),value);
        }
        if (!enemyarmy) {
          *(int *)(value + 0x154) = armyindex;
        }
        iVar4 = _Collection_IndexOf(*(TCollection_Internal **)(iVar3 + 8),value);
      }
    }
  }
  return iVar4;
}


// --- PlayerCalcGroupsInArmiesByHandle  @00696324  body=48  c=0/4 ---
//   callees: FUN_0078a43c, FUN_0078ac34, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure PlayerCalcGroupsInArmiesByHandle(plhandle: Integer; enemyarmies: Boolean)
    */

void __stdcall PlayerCalcGroupsInArmiesByHandle(int plhandle,bool enemyarmies)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 != (TPlayer *)0x0) {
    if (enemyarmies) {
      FUN_0078ac34(*(undefined4 *)&pTVar1->field_0x6c);
    }
    else {
      FUN_0078a43c(*(undefined4 *)&pTVar1->field_0x68);
    }
  }
  return;
}


// --- PlayerCalcRectangleInArmyByHandle  @00696388  body=55  c=0/3 ---
//   callees: FUN_0078b8a8, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure PlayerCalcRectangleInArmyByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean) */

void __stdcall PlayerCalcRectangleInArmyByHandle(int plhandle,int armyindex,bool enemyarmy)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 != (TPlayer *)0x0) {
    if (enemyarmy) {
      FUN_0078b8a8(*(undefined4 *)&pTVar1->field_0x6c,armyindex,0);
    }
    else {
      FUN_0078b8a8(*(undefined4 *)&pTVar1->field_0x68,armyindex,0);
    }
  }
  return;
}


// --- PlayerCalcRectangleInArmyExtByHandle  @006963f8  body=57  c=0/3 ---
//   callees: FUN_0078b8a8, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure PlayerCalcRectangleInArmyExtByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; usedirection: Boolean) */

void __stdcall
PlayerCalcRectangleInArmyExtByHandle(int plhandle,int armyindex,bool enemyarmy,bool usedirection)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 != (TPlayer *)0x0) {
    if (enemyarmy) {
      FUN_0078b8a8(*(undefined4 *)&pTVar1->field_0x6c,armyindex,usedirection);
    }
    else {
      FUN_0078b8a8(*(undefined4 *)&pTVar1->field_0x68,armyindex,usedirection);
    }
  }
  return;
}


// --- PlayerCalcRectanglesInArmiesByHandle  @00696354  body=52  c=0/3 ---
//   callees: FUN_0078ac04, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure PlayerCalcRectanglesInArmiesByHandle(plhandle: Integer; enemyarmies:
   Boolean) */

void __stdcall PlayerCalcRectanglesInArmiesByHandle(int plhandle,bool enemyarmies)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 != (TPlayer *)0x0) {
    if (enemyarmies) {
      FUN_0078ac04(*(undefined4 *)&pTVar1->field_0x6c,0);
    }
    else {
      FUN_0078ac04(*(undefined4 *)&pTVar1->field_0x68,0);
    }
  }
  return;
}


// --- PlayerCalcRectanglesInArmiesExtByHandle  @006963c0  body=54  c=0/3 ---
//   callees: FUN_0078ac04, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure PlayerCalcRectanglesInArmiesExtByHandle(plhandle: Integer; enemyarmies:
   Boolean; usedirection: Boolean) */

void __stdcall
PlayerCalcRectanglesInArmiesExtByHandle(int plhandle,bool enemyarmies,bool usedirection)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 != (TPlayer *)0x0) {
    if (enemyarmies) {
      FUN_0078ac04(*(undefined4 *)&pTVar1->field_0x6c,usedirection);
    }
    else {
      FUN_0078ac04(*(undefined4 *)&pTVar1->field_0x68,usedirection);
    }
  }
  return;
}


// --- PlayerCastCubes2d6ByHandle  @006961cc  body=43  c=0/4 ---
//   callees: FUN_0078ee74, GetDMScriptRoot, GetPlayersCollection, ValidatePlayerHandle


/* DWS-native: procedure PlayerCastCubes2d6ByHandle(playerhandle: Integer) */

void __stdcall PlayerCastCubes2d6ByHandle(int playerhandle)

{
  TGameSubManager *submanager;
  undefined *puVar1;
  DMScriptRoot *root;
  TPlayer *pTVar2;
  
  submanager = (TGameSubManager *)GetDMScriptRoot();
  puVar1 = GetPlayersCollection(submanager);
  if (puVar1 != (undefined *)0x0) {
    root = GetDMScriptRoot();
    pTVar2 = ValidatePlayerHandle((undefined *)root,playerhandle);
    if (pTVar2 != (TPlayer *)0x0) {
      FUN_0078ee74();
    }
  }
  return;
}


// --- PlayerExecuteStateByHandle  @006944a0  body=80  c=0/5 ---
//   callees: FUN_008638e0, GetDMScriptRoot, ValidatePlayerHandle, _System_IntfCopy, _System_LStrClr


/* DWS-native: procedure PlayerExecuteStateByHandle(plhandle: Integer; const state: String) */

void __stdcall PlayerExecuteStateByHandle(int plhandle,char *state)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  char *local_8;
  
  puStack_c = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_10 = &LAB_006944f0;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  _System_IntfCopy(&local_8,state);
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 != (TPlayer *)0x0) {
    FUN_008638e0(pTVar1->state_machine,local_8);
  }
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006944f7;
  puStack_10 = (undefined1 *)0x6944ef;
  _System_LStrClr(&local_8);
  return;
}


// --- PlayerGetArmySegmentDistanceByHandle  @006993a8  body=147  c=0/7 ---
//   callees: FUN_004a6b30, FUN_00510324, FUN_0078a03c, FUN_0078a374, GetDMScriptRoot, ValidatePlayerHandle, _Vector_Init3Reversed


/* DWS-native: function PlayerGetArmySegmentDistanceByHandle(plhandle: Integer; armyindex: Integer;
   enemyarmy: Boolean; x1, z1, x2, z2: Float): Float */

float __stdcall
PlayerGetArmySegmentDistanceByHandle
          (int plhandle,int armyindex,bool enemyarmy,float x1,float z1,float x2,float z2)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  float fVar2;
  int iVar3;
  undefined1 local_20 [12];
  undefined1 local_14 [12];
  undefined4 local_8;
  
  local_8 = 0xbf800000;
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  fVar2 = 0.0;
  if (pTVar1 != (TPlayer *)0x0) {
    FUN_0078a374(*(undefined4 *)&pTVar1->field_0x68);
    fVar2 = (float)FUN_004a6b30();
    if (SUB41(fVar2,0) != '\0') {
      _Vector_Init3Reversed(local_14);
      _Vector_Init3Reversed(local_20);
      iVar3 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x68,armyindex);
      fVar2 = (float)FUN_00510324(iVar3 + 0xc,local_14,local_20);
    }
  }
  return fVar2;
}


// --- PlayerMoveToPlayerByHandle  @00698668  body=251  c=0/10 ---
//   callees: FUN_0078ac04, FUN_0078ac34, FUN_0078d5c8, FUN_0078ebd8, FUN_0078f770, FUN_0078f8e4, GetDMScriptRoot, GetPlayersCollection, ... +2 more


/* DWS-native: procedure PlayerMoveToPlayerByHandle(plhandle, toplhandle: Integer) */

void __stdcall PlayerMoveToPlayerByHandle(int plhandle,int toplhandle)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  TPlayer *pTVar3;
  TPlayer *pTVar4;
  TGameSubManager *pTVar5;
  undefined *puVar6;
  undefined4 uVar7;
  int iVar8;
  int iVar9;
  undefined4 local_8;
  
  pDVar2 = GetDMScriptRoot();
  pTVar3 = ValidatePlayerHandle((undefined *)pDVar2,plhandle);
  pDVar2 = GetDMScriptRoot();
  pTVar4 = ValidatePlayerHandle((undefined *)pDVar2,toplhandle);
  if (((pTVar3 != (TPlayer *)0x0) && (pTVar4 != (TPlayer *)0x0)) && (pTVar4 != pTVar3)) {
    FUN_0078f770(pTVar3,pTVar4);
    pTVar5 = (TGameSubManager *)GetDMScriptRoot();
    GetPlayersCollection(pTVar5);
    local_8 = _PlayersCollection_Count();
    if (-1 < local_8 + -1) {
      iVar9 = 0;
      do {
        pTVar5 = (TGameSubManager *)GetDMScriptRoot();
        puVar6 = GetPlayersCollection(pTVar5);
        uVar7 = FUN_0078f8e4(puVar6,iVar9);
        cVar1 = FUN_0078ebd8(uVar7,pTVar4);
        if (cVar1 == '\0') {
          pTVar5 = (TGameSubManager *)GetDMScriptRoot();
          puVar6 = GetPlayersCollection(pTVar5);
          uVar7 = FUN_0078f8e4(puVar6,iVar9);
          cVar1 = FUN_0078ebd8(uVar7,pTVar3);
          if (cVar1 != '\0') goto LAB_00698704;
        }
        else {
LAB_00698704:
          pTVar5 = (TGameSubManager *)GetDMScriptRoot();
          puVar6 = GetPlayersCollection(pTVar5);
          iVar8 = FUN_0078f8e4(puVar6,iVar9);
          FUN_0078ac34(*(undefined4 *)(iVar8 + 0x6c));
          pTVar5 = (TGameSubManager *)GetDMScriptRoot();
          puVar6 = GetPlayersCollection(pTVar5);
          iVar8 = FUN_0078f8e4(puVar6,iVar9);
          FUN_0078ac04(*(undefined4 *)(iVar8 + 0x6c),0);
          pTVar5 = (TGameSubManager *)GetDMScriptRoot();
          puVar6 = GetPlayersCollection(pTVar5);
          iVar8 = FUN_0078f8e4(puVar6,iVar9);
          FUN_0078d5c8(*(undefined4 *)(iVar8 + 0x6c));
        }
        iVar9 = iVar9 + 1;
        local_8 = local_8 + -1;
      } while (local_8 != 0);
    }
  }
  return;
}


// --- PlayerRemoveArmyByHandle  @00697660  body=71  c=0/4 ---
//   callees: FUN_0078a304, FUN_0078a374, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure PlayerRemoveArmyByHandle(plhandle: Integer; armyindex: Integer; enemyarmy:
   Boolean) */

void __stdcall PlayerRemoveArmyByHandle(int plhandle,int armyindex,bool enemyarmy)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 != (TPlayer *)0x0) {
    iVar2 = FUN_0078a374(*(undefined4 *)&pTVar1->field_0x68);
    if (armyindex < iVar2) {
      if (enemyarmy) {
        FUN_0078a304(*(undefined4 *)&pTVar1->field_0x6c,armyindex);
      }
      else {
        FUN_0078a304(*(undefined4 *)&pTVar1->field_0x68,armyindex);
      }
    }
  }
  return;
}


// --- PlayerRemoveGroupFromArmyByHandle  @006966e4  body=86  c=0/4 ---
//   callees: FUN_0078a03c, FUN_0089de54, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure PlayerRemoveGroupFromArmyByHandle(plhandle: Integer; armyindex: Integer;
   groupindex: Integer; enemyarmy: Boolean) */

void __stdcall
PlayerRemoveGroupFromArmyByHandle(int plhandle,int armyindex,int groupindex,bool enemyarmy)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 != (TPlayer *)0x0) {
    if (enemyarmy) {
      iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x6c,armyindex);
      FUN_0089de54(*(undefined4 *)(iVar2 + 8),groupindex);
    }
    else {
      iVar2 = FUN_0078a03c(*(undefined4 *)&pTVar1->field_0x68,armyindex);
      FUN_0089de54(*(undefined4 *)(iVar2 + 8),groupindex);
    }
  }
  return;
}


// --- PlayerSaveCurrentArmiesRectanglesByHandle  @00697428  body=48  c=0/3 ---
//   callees: FUN_0078d5c8, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure PlayerSaveCurrentArmiesRectanglesByHandle(plhandle: Integer; enemyarmies:
   Boolean) */

void __stdcall PlayerSaveCurrentArmiesRectanglesByHandle(int plhandle,bool enemyarmies)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 != (TPlayer *)0x0) {
    if (enemyarmies) {
      FUN_0078d5c8(*(undefined4 *)&pTVar1->field_0x6c);
    }
    else {
      FUN_0078d5c8(*(undefined4 *)&pTVar1->field_0x68);
    }
  }
  return;
}


// --- PlayerSwitchToByHandle  @006ac904  body=32  c=0/3 ---
//   callees: FUN_0078f664, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure PlayerSwitchToByHandle(plhandle: Integer; const state: String) */

void __stdcall PlayerSwitchToByHandle(int plhandle,char *state)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 != (TPlayer *)0x0) {
    FUN_0078f664(pTVar1,state);
  }
  return;
}


// --- SetPlayerBoolValueByHandle  @0069431c  body=38  c=0/3 ---
//   callees: FUN_008641d8, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure SetPlayerBoolValueByHandle(plhandle: Integer; const key: String; value:
   Boolean) */

void __stdcall SetPlayerBoolValueByHandle(int plhandle,char *key,bool value)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 != (TPlayer *)0x0) {
    FUN_008641d8(pTVar1->state_machine,key,value);
  }
  return;
}


// --- SetPlayerBoolValueIndByHandle  @00694478  body=38  c=0/3 ---
//   callees: FUN_0086444c, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure SetPlayerBoolValueIndByHandle(plhandle: Integer; index: Integer; value:
   Boolean) */

void __stdcall SetPlayerBoolValueIndByHandle(int plhandle,int index,bool value)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 != (TPlayer *)0x0) {
    FUN_0086444c(pTVar1->state_machine,index,value);
  }
  return;
}


// --- SetPlayerControlMode  @0069454c  body=68  c=0/5 ---
//   callees: FUN_0078e444, FUN_00846de4, GetDMScriptRoot, GetPlayersCollection, _PlayersCollection_FindByName


/* DWS-native: procedure SetPlayerControlMode(const playername: String; const controlmode: String)
    */

void __stdcall SetPlayerControlMode(char *playername,char *controlmode)

{
  TGameSubManager *pTVar1;
  undefined *puVar2;
  int iVar3;
  undefined4 uVar4;
  
  pTVar1 = (TGameSubManager *)GetDMScriptRoot();
  puVar2 = GetPlayersCollection(pTVar1);
  if (puVar2 == (undefined *)0x0) {
    iVar3 = 0;
  }
  else {
    pTVar1 = (TGameSubManager *)GetDMScriptRoot();
    puVar2 = GetPlayersCollection(pTVar1);
    iVar3 = _PlayersCollection_FindByName(puVar2,playername);
  }
  if (iVar3 != 0) {
    uVar4 = FUN_00846de4(controlmode);
    FUN_0078e444(iVar3,uVar4);
  }
  return;
}


// --- SetPlayerControlModeByHandle  @006945c8  body=45  c=0/4 ---
//   callees: FUN_0078e444, FUN_00846de4, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure SetPlayerControlModeByHandle(plhandle: Integer; const controlmode: String)
    */

void __stdcall SetPlayerControlModeByHandle(int plhandle,char *controlmode)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  undefined4 uVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 != (TPlayer *)0x0) {
    uVar2 = FUN_00846de4(controlmode);
    FUN_0078e444(pTVar1,uVar2);
  }
  return;
}


// --- SetPlayerControlModeIntByHandle  @00694618  body=32  c=0/3 ---
//   callees: FUN_0078e444, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure SetPlayerControlModeIntByHandle(plhandle: Integer; controlmode: Integer) */

void __stdcall SetPlayerControlModeIntByHandle(int plhandle,int controlmode)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 != (TPlayer *)0x0) {
    FUN_0078e444(pTVar1,controlmode & 0xff);
  }
  return;
}


// --- SetPlayerEnabled  @00694140  body=53  c=0/3 ---
//   callees: GetDMScriptRoot, GetPlayersCollection, _PlayersCollection_FindByName


/* DWS-native: procedure SetPlayerEnabled(const playername: String; enabled: Boolean) */

void __stdcall SetPlayerEnabled(char *playername,bool enabled)

{
  TGameSubManager *pTVar1;
  undefined *puVar2;
  int iVar3;
  
  pTVar1 = (TGameSubManager *)GetDMScriptRoot();
  puVar2 = GetPlayersCollection(pTVar1);
  if (puVar2 == (undefined *)0x0) {
    iVar3 = 0;
  }
  else {
    pTVar1 = (TGameSubManager *)GetDMScriptRoot();
    puVar2 = GetPlayersCollection(pTVar1);
    iVar3 = _PlayersCollection_FindByName(puVar2,playername);
  }
  if (iVar3 != 0) {
    *(bool *)(iVar3 + 0x44) = enabled;
  }
  return;
}


// --- SetPlayerFloatValueByHandle  @00694298  body=38  c=0/3 ---
//   callees: FUN_00864040, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure SetPlayerFloatValueByHandle(plhandle: Integer; const key: String; value:
   Float) */

void __stdcall SetPlayerFloatValueByHandle(int plhandle,char *key,float value)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  undefined4 extraout_ECX;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 != (TPlayer *)0x0) {
    FUN_00864040(pTVar1->state_machine,key,extraout_ECX,value);
  }
  return;
}


// --- SetPlayerFloatValueIndByHandle  @00694428  body=38  c=0/3 ---
//   callees: FUN_0086429c, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure SetPlayerFloatValueIndByHandle(plhandle: Integer; index: Integer; value:
   Float) */

void __stdcall SetPlayerFloatValueIndByHandle(int plhandle,int index,float value)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  undefined4 extraout_ECX;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 != (TPlayer *)0x0) {
    FUN_0086429c(pTVar1->state_machine,index,extraout_ECX,value);
  }
  return;
}


// --- SetPlayerGlobalAfterLoadStateName  @0069a178  body=78  c=0/5 ---
//   callees: GetDMScriptRoot, ValidatePlayerHandle, _System_LStrAddRef, _System_LStrAsg, _System_LStrClr


/* DWS-native: procedure SetPlayerGlobalAfterLoadStateName(plhnd: Integer; state: String) */

void __stdcall SetPlayerGlobalAfterLoadStateName(int plhnd,char *state)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x69a184;
  _System_LStrAddRef(state);
  puStack_10 = &LAB_0069a1c6;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhnd);
  if (pTVar1 != (TPlayer *)0x0) {
    _System_LStrAsg((char **)&pTVar1->field_0x5c,state);
  }
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_0069a1cd;
  puStack_10 = (undefined1 *)0x69a1c5;
  _System_LStrClr(&state);
  return;
}


// --- SetPlayerGlobalBeforeSaveStateName  @0069a0e8  body=78  c=0/5 ---
//   callees: GetDMScriptRoot, ValidatePlayerHandle, _System_LStrAddRef, _System_LStrAsg, _System_LStrClr


/* DWS-native: procedure SetPlayerGlobalBeforeSaveStateName(plhnd: Integer; state: String) */

void __stdcall SetPlayerGlobalBeforeSaveStateName(int plhnd,char *state)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x69a0f4;
  _System_LStrAddRef(state);
  puStack_10 = &LAB_0069a136;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhnd);
  if (pTVar1 != (TPlayer *)0x0) {
    _System_LStrAsg((char **)&pTVar1->field_0x58,state);
  }
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_0069a13d;
  puStack_10 = (undefined1 *)0x69a135;
  _System_LStrClr(&state);
  return;
}


// --- SetPlayerGroupsAfterLoadStateName  @0069a298  body=78  c=0/5 ---
//   callees: GetDMScriptRoot, ValidatePlayerHandle, _System_LStrAddRef, _System_LStrAsg, _System_LStrClr


/* DWS-native: procedure SetPlayerGroupsAfterLoadStateName(plhnd: Integer; state: String) */

void __stdcall SetPlayerGroupsAfterLoadStateName(int plhnd,char *state)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x69a2a4;
  _System_LStrAddRef(state);
  puStack_10 = &LAB_0069a2e6;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhnd);
  if (pTVar1 != (TPlayer *)0x0) {
    _System_LStrAsg((char **)&pTVar1->field_0x64,state);
  }
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_0069a2ed;
  puStack_10 = (undefined1 *)0x69a2e5;
  _System_LStrClr(&state);
  return;
}


// --- SetPlayerGroupsBeforeSaveStateName  @0069a208  body=78  c=0/5 ---
//   callees: GetDMScriptRoot, ValidatePlayerHandle, _System_LStrAddRef, _System_LStrAsg, _System_LStrClr


/* DWS-native: procedure SetPlayerGroupsBeforeSaveStateName(plhnd: Integer; state: String) */

void __stdcall SetPlayerGroupsBeforeSaveStateName(int plhnd,char *state)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x69a214;
  _System_LStrAddRef(state);
  puStack_10 = &LAB_0069a256;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhnd);
  if (pTVar1 != (TPlayer *)0x0) {
    _System_LStrAsg((char **)&pTVar1->field_0x60,state);
  }
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_0069a25d;
  puStack_10 = (undefined1 *)0x69a255;
  _System_LStrClr(&state);
  return;
}


// --- SetPlayerHandleInterfaceIO  @00694a58  body=46  c=0/3 ---
//   callees: FUN_007408e4, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure SetPlayerHandleInterfaceIO(const plhandle: Integer) */

void __stdcall SetPlayerHandleInterfaceIO(int plhandle)

{
  DMScriptRoot *pDVar1;
  TPlayer *pTVar2;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)pDVar1,plhandle);
  if (pTVar2 != (TPlayer *)0x0) {
    pDVar1 = GetDMScriptRoot();
    FUN_007408e4(*(undefined4 *)&pDVar1->submanager->field_0x68,pTVar2);
  }
  return;
}


// --- SetPlayerIntValueByHandle  @00694248  body=38  c=0/3 ---
//   callees: FUN_008640f4, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure SetPlayerIntValueByHandle(plhandle: Integer; const key: String; value:
   Integer) */

void __stdcall SetPlayerIntValueByHandle(int plhandle,char *key,int value)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 != (TPlayer *)0x0) {
    FUN_008640f4(pTVar1->state_machine,key,value);
  }
  return;
}


// --- SetPlayerIntValueIndByHandle  @006943cc  body=38  c=0/3 ---
//   callees: FUN_00864350, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure SetPlayerIntValueIndByHandle(plhandle: Integer; index: Integer; value:
   Integer) */

void __stdcall SetPlayerIntValueIndByHandle(int plhandle,int index,int value)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 != (TPlayer *)0x0) {
    FUN_00864350(pTVar1->state_machine,index,value);
  }
  return;
}


// --- SetPlayerNameByIndex  @00694860  body=62  c=0/4 ---
//   callees: FUN_0078f8e4, GetDMScriptRoot, GetPlayersCollection, _System_LStrAsg


/* DWS-native: procedure SetPlayerNameByIndex(playerindex: Integer; const newplayername: String) */

void __stdcall SetPlayerNameByIndex(int playerindex,char *newplayername)

{
  TGameSubManager *pTVar1;
  undefined *puVar2;
  int iVar3;
  
  pTVar1 = (TGameSubManager *)GetDMScriptRoot();
  puVar2 = GetPlayersCollection(pTVar1);
  if (puVar2 == (undefined *)0x0) {
    iVar3 = 0;
  }
  else {
    pTVar1 = (TGameSubManager *)GetDMScriptRoot();
    puVar2 = GetPlayersCollection(pTVar1);
    iVar3 = FUN_0078f8e4(puVar2,playerindex);
  }
  if (iVar3 != 0) {
    _System_LStrAsg((char **)(iVar3 + 0xc),newplayername);
  }
  return;
}


// --- SetPlayerRaceIndexByHandle  @006983f8  body=101  c=0/6 ---
//   callees: FUN_00572ddc, FUN_00710068, FUN_0078e320, GetDMScriptRoot, ValidatePlayerHandle, _Collection_Count


/* DWS-native: procedure SetPlayerRaceIndexByHandle(const plhnd, raceindex: Integer) */

void __stdcall SetPlayerRaceIndexByHandle(int plhnd,int raceindex)

{
  DMScriptRoot *pDVar1;
  TPlayer *pTVar2;
  TCollection_Internal *self;
  int iVar3;
  undefined4 uVar4;
  undefined *puVar5;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)pDVar1,plhnd);
  if (pTVar2 == (TPlayer *)0x0) {
    return;
  }
  if (-1 < raceindex) {
    pDVar1 = GetDMScriptRoot();
    self = (TCollection_Internal *)FUN_00710068(pDVar1->submanager);
    iVar3 = _Collection_Count(self);
    if (raceindex < iVar3) {
      pDVar1 = GetDMScriptRoot();
      uVar4 = FUN_00710068(pDVar1->submanager);
      puVar5 = (undefined *)FUN_00572ddc(uVar4,raceindex);
      goto LAB_00698445;
    }
  }
  puVar5 = (undefined *)0x0;
LAB_00698445:
  if ((puVar5 != (undefined *)0x0) && (puVar5 != pTVar2->race_info)) {
    FUN_0078e320(pTVar2,puVar5);
  }
  return;
}


// --- SetPlayerRaceNameByHandle  @00698370  body=67  c=0/5 ---
//   callees: FUN_00572df0, FUN_00710068, FUN_0078e320, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure SetPlayerRaceNameByHandle(const plhnd: Integer; const racename: String) */

void __stdcall SetPlayerRaceNameByHandle(int plhnd,char *racename)

{
  DMScriptRoot *pDVar1;
  TPlayer *pTVar2;
  undefined4 uVar3;
  undefined *puVar4;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)pDVar1,plhnd);
  if (pTVar2 != (TPlayer *)0x0) {
    pDVar1 = GetDMScriptRoot();
    uVar3 = FUN_00710068(pDVar1->submanager);
    puVar4 = (undefined *)FUN_00572df0(uVar3,racename);
    if ((puVar4 != (undefined *)0x0) && (puVar4 != pTVar2->race_info)) {
      FUN_0078e320(pTVar2,puVar4);
    }
  }
  return;
}


// --- SetPlayerRaceTagByHandle  @006983b4  body=67  c=0/5 ---
//   callees: FUN_00572dd4, FUN_00710068, FUN_0078e320, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure SetPlayerRaceTagByHandle(const plhnd, racetag: Integer) */

void __stdcall SetPlayerRaceTagByHandle(int plhnd,int racetag)

{
  DMScriptRoot *pDVar1;
  TPlayer *pTVar2;
  undefined4 uVar3;
  undefined *puVar4;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidatePlayerHandle((undefined *)pDVar1,plhnd);
  if (pTVar2 != (TPlayer *)0x0) {
    pDVar1 = GetDMScriptRoot();
    uVar3 = FUN_00710068(pDVar1->submanager);
    puVar4 = (undefined *)FUN_00572dd4(uVar3,racetag);
    if ((puVar4 != (undefined *)0x0) && (puVar4 != pTVar2->race_info)) {
      FUN_0078e320(pTVar2,puVar4);
    }
  }
  return;
}


// --- SetPlayerStatic  @006941b0  body=53  c=0/3 ---
//   callees: GetDMScriptRoot, GetPlayersCollection, _PlayersCollection_FindByName


/* DWS-native: procedure SetPlayerStatic(const playername: String; Static: Boolean) */

void __stdcall SetPlayerStatic(char *playername,bool Static)

{
  TGameSubManager *pTVar1;
  undefined *puVar2;
  int iVar3;
  
  pTVar1 = (TGameSubManager *)GetDMScriptRoot();
  puVar2 = GetPlayersCollection(pTVar1);
  if (puVar2 == (undefined *)0x0) {
    iVar3 = 0;
  }
  else {
    pTVar1 = (TGameSubManager *)GetDMScriptRoot();
    puVar2 = GetPlayersCollection(pTVar1);
    iVar3 = _PlayersCollection_FindByName(puVar2,playername);
  }
  if (iVar3 != 0) {
    *(bool *)(iVar3 + 0x7c) = Static;
  }
  return;
}


// --- SetPlayerValueByHandle  @006941e8  body=38  c=0/3 ---
//   callees: FUN_00863fd0, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure SetPlayerValueByHandle(plhandle: Integer; const key: String; const value:
   String) */

void __stdcall SetPlayerValueByHandle(int plhandle,char *key,char *value)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 != (TPlayer *)0x0) {
    FUN_00863fd0(pTVar1->state_machine,key,value);
  }
  return;
}


// --- SetPlayerValueIndByHandle  @00694344  body=38  c=0/3 ---
//   callees: FUN_0086422c, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure SetPlayerValueIndByHandle(plhandle: Integer; index: Integer; const value:
   String) */

void __stdcall SetPlayerValueIndByHandle(int plhandle,int index,char *value)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 != (TPlayer *)0x0) {
    FUN_0086422c(pTVar1->state_machine,index,value);
  }
  return;
}


