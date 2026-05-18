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
  undefined *root;
  TPlayer *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle(root,plhandle);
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
  undefined *puVar1;
  int iVar2;
  char *pcVar3;
  float local_10;
  float local_c;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    iVar2 = _PlayersCollection_FindByName(puVar1,racename);
  }
  pcVar3 = _System_LStrClr((char **)playername);
  if (iVar2 != 0) {
    local_10 = positiony;
    local_c = positionz;
    iVar2 = FUN_0078ec3c(iVar2,basename,positionx,0,0,0,0,0,0,0,&local_10);
    pcVar3 = (char *)0x0;
    if (iVar2 != 0) {
      pcVar3 = (char *)_TGameObject_GetCustomName(iVar2,playername);
    }
  }
  return pcVar3;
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
  undefined *puVar1;
  int iVar2;
  char *pcVar3;
  float local_10;
  float local_c;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    iVar2 = _PlayersCollection_FindByName(puVar1,racename);
  }
  pcVar3 = _System_LStrClr((char **)playername);
  if (iVar2 != 0) {
    local_10 = positiony;
    local_c = positionz;
    iVar2 = FUN_0078ec3c(iVar2,basename,meshname,0,0,0,0,0,0,0,&local_10);
    pcVar3 = (char *)0x0;
    if (iVar2 != 0) {
      _TGameObject_GetCustomName(iVar2,playername);
      FUN_007c7470(iVar2,materialname);
      pcVar3 = (char *)FUN_007c7cbc(iVar2,positionx);
    }
  }
  return pcVar3;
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
  undefined *puVar1;
  int iVar2;
  int iVar3;
  float local_10;
  float local_c;
  float local_8;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    iVar2 = _PlayersCollection_FindByName(puVar1,playername);
  }
  iVar3 = 0;
  if (iVar2 != 0) {
    local_10 = positionx;
    local_c = positiony;
    local_8 = positionz;
    iVar3 = FUN_0078ec3c(iVar2,racename,basename,0,0,0,0,0,0,0,&local_10);
    if (iVar3 == 0) {
      iVar3 = 0;
    }
  }
  return iVar3;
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
  undefined *root;
  TPlayer *pTVar1;
  int iVar2;
  int iVar3;
  float local_10;
  float local_c;
  float local_8;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidatePlayerHandle(root,playerhandle);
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
  undefined *puVar1;
  TPlayer *pTVar2;
  int iVar3;
  
  iVar3 = 0;
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 != (undefined *)0x0) {
    puVar1 = GetDMScriptRoot();
    pTVar2 = ValidatePlayerHandle(puVar1,playerhandle);
    if (pTVar2 != (TPlayer *)0x0) {
      iVar3 = FUN_0078edec();
    }
  }
  return iVar3;
}


// --- PlayerGameObjectByBaseNameSwitchToState  @00694698  body=174  c=0/10 ---
//   callees: FUN_00405498, FUN_0078e3e8, FUN_0078edec, FUN_007ca2fc, GetDMScriptRoot, GetPlayersCollection, _PlayersCollection_FindByName, _System_LStrArrayClr, ... +2 more


/* DWS-native: procedure PlayerGameObjectByBaseNameSwitchToState(const playername: String; const
   basename: String; const statename: String) */

void __stdcall
PlayerGameObjectByBaseNameSwitchToState(char *playername,char *basename,char *statename)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  int iVar4;
  undefined4 uVar5;
  int iVar6;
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
  FUN_00405498(&local_8,statename);
  puVar2 = GetDMScriptRoot();
  puVar2 = GetPlayersCollection(puVar2);
  if (puVar2 == (undefined *)0x0) {
    iVar3 = 0;
  }
  else {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetPlayersCollection(puVar2);
    iVar3 = _PlayersCollection_FindByName(puVar2,playername);
  }
  if (iVar3 != 0) {
    iVar4 = FUN_0078edec(iVar3);
    if (-1 < iVar4 + -1) {
      iVar6 = 0;
      do {
        uVar5 = FUN_0078e3e8(iVar3,iVar6);
        _TGameObject_GetBaseName(uVar5,&local_c);
        bVar1 = _System_LStrEqu(local_c,local_8);
        if (bVar1) {
          uVar5 = FUN_0078e3e8(iVar3,iVar6);
          FUN_007ca2fc(uVar5,statename);
        }
        iVar6 = iVar6 + 1;
        iVar4 = iVar4 + -1;
      } while (iVar4 != 0);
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
  undefined *puVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  int iVar5;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    iVar2 = _PlayersCollection_FindByName(puVar1,playername);
  }
  if (iVar2 != 0) {
    iVar3 = FUN_0078edec(iVar2);
    if (-1 < iVar3 + -1) {
      iVar5 = 0;
      do {
        uVar4 = FUN_0078e3e8(iVar2,iVar5);
        FUN_007ca2fc(uVar4,statename);
        iVar5 = iVar5 + 1;
        iVar3 = iVar3 + -1;
      } while (iVar3 != 0);
    }
  }
  return;
}


