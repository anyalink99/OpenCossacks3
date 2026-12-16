// =============================================================== //
// Bucket: player/game
// Functions: 8
// =============================================================== //
//
// Table of contents:
//   ClearPlayerGameObjectsByHandle                               @ 00699ccc  body=29, c=0/3
//   CreatePlayerGameObject                                       @ 00694790  body=132, c=0/6
//   CreatePlayerGameObject2                                      @ 00694bb8  body=152, c=0/8
//   CreatePlayerGameObjectHandle                                 @ 00694d9c  body=113, c=0/4
//   CreatePlayerGameObjectHandleByHandle                         @ 00694e10  body=88, c=0/3
//   GetPlayerGameObjectsCountByHandle                            @ 00696294  body=51, c=0/4
//   PlayerGameObjectByBaseNameSwitchToState                      @ 00694698  body=174, c=0/10
//   PlayerGameObjectsSwitchToState                               @ 00694638  body=93, c=0/6
//
// =============================================================== //

// --- ClearPlayerGameObjectsByHandle  @00699ccc  body=29  c=0/3 ---
//   callees: FUN_0078edbc, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: procedure ClearPlayerGameObjectsByHandle(plhandle: Integer) */

void __stdcall ClearPlayerGameObjectsByHandle(int plhandle)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,plhandle);
  if (pTVar1 != (TPlayer *)0x0) {
    FUN_0078edbc();
  }
  return;
}


// --- CreatePlayerGameObject  @00694790  body=132  c=0/6 ---
//   callees: FUN_0078ec3c, GetDMScriptRoot, GetPlayersCollection, _PlayersCollection_FindByName, _System_LStrClr, _TGameObject_GetCustomName


/* DWS-native: function CreatePlayerGameObject(const playername: String; const racename: String;
   const basename: String; positionx: Float; positiony: Float; positionz: Float): String */

char * __stdcall
CreatePlayerGameObject
          (char *playername,char *racename,char *basename,float positionx,float positiony,
          float positionz)

{
  TGameSubManager *pTVar1;
  undefined *puVar2;
  int iVar3;
  char *pcVar4;
  float local_10;
  float local_c;
  
  pTVar1 = (TGameSubManager *)GetDMScriptRoot();
  puVar2 = GetPlayersCollection(pTVar1);
  if (puVar2 == (undefined *)0x0) {
    iVar3 = 0;
  }
  else {
    pTVar1 = (TGameSubManager *)GetDMScriptRoot();
    puVar2 = GetPlayersCollection(pTVar1);
    iVar3 = _PlayersCollection_FindByName(puVar2,racename);
  }
  pcVar4 = _System_LStrClr((char **)playername);
  if (iVar3 != 0) {
    local_10 = positiony;
    local_c = positionz;
    iVar3 = FUN_0078ec3c(iVar3,basename,positionx,0,0,0,0,0,0,0,&local_10);
    pcVar4 = (char *)0x0;
    if (iVar3 != 0) {
      pcVar4 = (char *)_TGameObject_GetCustomName(iVar3,playername);
    }
  }
  return pcVar4;
}


// --- CreatePlayerGameObject2  @00694bb8  body=152  c=0/8 ---
//   callees: FUN_0078ec3c, FUN_007c7470, FUN_007c7cbc, GetDMScriptRoot, GetPlayersCollection, _PlayersCollection_FindByName, _System_LStrClr, _TGameObject_GetCustomName


/* DWS-native: function CreatePlayerGameObject2(const playername: String; const racename: String;
   const basename: String; const meshname: String; const materialname: String; positionx: Float;
   positiony: Float; positionz: Float): String */

char * __stdcall
CreatePlayerGameObject2
          (char *playername,char *racename,char *basename,char *meshname,char *materialname,
          float positionx,float positiony,float positionz)

{
  TGameSubManager *pTVar1;
  undefined *puVar2;
  int iVar3;
  char *pcVar4;
  float local_10;
  float local_c;
  
  pTVar1 = (TGameSubManager *)GetDMScriptRoot();
  puVar2 = GetPlayersCollection(pTVar1);
  if (puVar2 == (undefined *)0x0) {
    iVar3 = 0;
  }
  else {
    pTVar1 = (TGameSubManager *)GetDMScriptRoot();
    puVar2 = GetPlayersCollection(pTVar1);
    iVar3 = _PlayersCollection_FindByName(puVar2,racename);
  }
  pcVar4 = _System_LStrClr((char **)playername);
  if (iVar3 != 0) {
    local_10 = positiony;
    local_c = positionz;
    iVar3 = FUN_0078ec3c(iVar3,basename,meshname,0,0,0,0,0,0,0,&local_10);
    pcVar4 = (char *)0x0;
    if (iVar3 != 0) {
      _TGameObject_GetCustomName(iVar3,playername);
      FUN_007c7470(iVar3,materialname);
      pcVar4 = (char *)FUN_007c7cbc(iVar3,positionx);
    }
  }
  return pcVar4;
}


// --- CreatePlayerGameObjectHandle  @00694d9c  body=113  c=0/4 ---
//   callees: FUN_0078ec3c, GetDMScriptRoot, GetPlayersCollection, _PlayersCollection_FindByName


/* DWS-native: function CreatePlayerGameObjectHandle(const playername: String; const racename:
   String; const basename: String; positionx: Float; positiony: Float; positionz: Float): Integer */

int __stdcall
CreatePlayerGameObjectHandle
          (char *playername,char *racename,char *basename,float positionx,float positiony,
          float positionz)

{
  TGameSubManager *pTVar1;
  undefined *puVar2;
  int iVar3;
  int iVar4;
  float local_10;
  float local_c;
  float local_8;
  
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
  iVar4 = 0;
  if (iVar3 != 0) {
    local_10 = positionx;
    local_c = positiony;
    local_8 = positionz;
    iVar4 = FUN_0078ec3c(iVar3,racename,basename,0,0,0,0,0,0,0,&local_10);
    if (iVar4 == 0) {
      iVar4 = 0;
    }
  }
  return iVar4;
}


// --- CreatePlayerGameObjectHandleByHandle  @00694e10  body=88  c=0/3 ---
//   callees: FUN_0078ec3c, GetDMScriptRoot, ValidatePlayerHandle


/* DWS-native: function CreatePlayerGameObjectHandleByHandle(const playerhandle: Integer; const
   racename: String; const basename: String; positionx: Float; positiony: Float; positionz: Float):
   Integer */

int __stdcall
CreatePlayerGameObjectHandleByHandle
          (int playerhandle,char *racename,char *basename,float positionx,float positiony,
          float positionz)

{
  DMScriptRoot *root;
  TPlayer *pTVar1;
  int iVar2;
  int iVar3;
  float local_10;
  float local_c;
  float local_8;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle((undefined *)root,playerhandle);
  iVar3 = 0;
  if (pTVar1 != (TPlayer *)0x0) {
    local_10 = positionx;
    local_c = positiony;
    local_8 = positionz;
    iVar2 = FUN_0078ec3c(pTVar1,racename,basename,0,0,0,0,0,0,0,&local_10);
    if (iVar2 != 0) {
      iVar3 = iVar2;
    }
  }
  return iVar3;
}


// --- GetPlayerGameObjectsCountByHandle  @00696294  body=51  c=0/4 ---
//   callees: FUN_0078edec, GetDMScriptRoot, GetPlayersCollection, ValidatePlayerHandle


/* DWS-native: function GetPlayerGameObjectsCountByHandle(playerhandle: Integer): Integer */

int __stdcall GetPlayerGameObjectsCountByHandle(int playerhandle)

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
      iVar3 = FUN_0078edec();
    }
  }
  return iVar3;
}


// --- PlayerGameObjectByBaseNameSwitchToState  @00694698  body=174  c=0/10 ---
//   callees: FUN_0078e3e8, FUN_0078edec, FUN_007ca2fc, GetDMScriptRoot, GetPlayersCollection, _PlayersCollection_FindByName, _System_IntfCopy, _System_LStrArrayClr, ... +2 more


/* DWS-native: procedure PlayerGameObjectByBaseNameSwitchToState(const playername: String; const
   basename: String; const statename: String) */

void __stdcall
PlayerGameObjectByBaseNameSwitchToState(char *playername,char *basename,char *statename)

{
  bool bVar1;
  TGameSubManager *pTVar2;
  undefined *puVar3;
  int iVar4;
  int iVar5;
  undefined4 uVar6;
  int iVar7;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_24;
  undefined1 *puStack_20;
  undefined1 *puStack_1c;
  char *local_c;
  char *local_8;
  
  puStack_1c = &stack0xfffffffc;
  local_8 = (char *)0x0;
  local_c = (char *)0x0;
  puStack_20 = &LAB_00694746;
  uStack_24 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_24;
  _System_IntfCopy(&local_8,statename);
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
  if (iVar4 != 0) {
    iVar5 = FUN_0078edec(iVar4);
    if (-1 < iVar5 + -1) {
      iVar7 = 0;
      do {
        uVar6 = FUN_0078e3e8(iVar4,iVar7);
        _TGameObject_GetBaseName(uVar6,&local_c);
        bVar1 = _System_LStrEqu(local_c,local_8);
        if (bVar1) {
          uVar6 = FUN_0078e3e8(iVar4,iVar7);
          FUN_007ca2fc(uVar6,statename);
        }
        iVar7 = iVar7 + 1;
        iVar5 = iVar5 + -1;
      } while (iVar5 != 0);
    }
  }
  *in_FS_OFFSET = uStack_24;
  puStack_1c = &LAB_0069474d;
  puStack_20 = (undefined1 *)0x694745;
  _System_LStrArrayClr(&local_c,2);
  return;
}


// --- PlayerGameObjectsSwitchToState  @00694638  body=93  c=0/6 ---
//   callees: FUN_0078e3e8, FUN_0078edec, FUN_007ca2fc, GetDMScriptRoot, GetPlayersCollection, _PlayersCollection_FindByName


/* DWS-native: procedure PlayerGameObjectsSwitchToState(const playername: String; const statename:
   String) */

void __stdcall PlayerGameObjectsSwitchToState(char *playername,char *statename)

{
  TGameSubManager *pTVar1;
  undefined *puVar2;
  int iVar3;
  int iVar4;
  undefined4 uVar5;
  int iVar6;
  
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
    iVar4 = FUN_0078edec(iVar3);
    if (-1 < iVar4 + -1) {
      iVar6 = 0;
      do {
        uVar5 = FUN_0078e3e8(iVar3,iVar6);
        FUN_007ca2fc(uVar5,statename);
        iVar6 = iVar6 + 1;
        iVar4 = iVar4 + -1;
      } while (iVar4 != 0);
    }
  }
  return;
}


