// =============================================================== //
// Bucket: player/game
// Functions: 8
// =============================================================== //
//
// Table of contents:
//   ClearPlayerGameObjectsByHandle                               @ 00699ccc  body=29, callers=0
//   CreatePlayerGameObject                                       @ 00694790  body=132, callers=0
//   CreatePlayerGameObject2                                      @ 00694bb8  body=152, callers=0
//   CreatePlayerGameObjectHandle                                 @ 00694d9c  body=113, callers=0
//   CreatePlayerGameObjectHandleByHandle                         @ 00694e10  body=88, callers=0
//   GetPlayerGameObjectsCountByHandle                            @ 00696294  body=51, callers=0
//   PlayerGameObjectByBaseNameSwitchToState                      @ 00694698  body=174, callers=0
//   PlayerGameObjectsSwitchToState                               @ 00694638  body=93, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      00699ccc
// name:      ClearPlayerGameObjectsByHandle
// signature: DWS-native: procedure ClearPlayerGameObjectsByHandle(plhandle: Integer)
// body_size: 29
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0078edbc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ClearPlayerGameObjectsByHandle(plhandle: Integer) */

void __stdcall ClearPlayerGameObjectsByHandle(int plhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,plhandle);
  if (iVar2 != 0) {
    FUN_0078edbc();
  }
  return;
}


// ====================================================================== //
// addr:      00694790
// name:      CreatePlayerGameObject
// signature: DWS-native: function CreatePlayerGameObject(const playername: String; const racename: String; const basename: String; positionx: Float; positiony: Float; positionz: Float): String
// body_size: 132
// callers (0): (none)
// callees (6): FUN_00405400, FUN_0078ec3c, FUN_0078f90c, FUN_007c7d48, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function CreatePlayerGameObject(const playername: String; const racename: String;
   const basename: String; positionx: Float; positiony: Float; positionz: Float): String */

char * __stdcall
CreatePlayerGameObject
          (char *playername,char *racename,char *basename,float positionx,float positiony,
          float positionz)

{
  int iVar1;
  undefined4 uVar2;
  char *pcVar3;
  float local_10;
  float local_c;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    GetDMScriptRoot();
    uVar2 = GetPlayersCollection();
    iVar1 = FUN_0078f90c(uVar2,racename);
  }
  pcVar3 = (char *)FUN_00405400(playername);
  if (iVar1 != 0) {
    local_10 = positiony;
    local_c = positionz;
    iVar1 = FUN_0078ec3c(iVar1,basename,positionx,0,0,0,0,0,0,0,&local_10);
    pcVar3 = (char *)0x0;
    if (iVar1 != 0) {
      pcVar3 = (char *)FUN_007c7d48(iVar1,playername);
    }
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00694bb8
// name:      CreatePlayerGameObject2
// signature: DWS-native: function CreatePlayerGameObject2(const playername: String; const racename: String; const basename: String; const meshname: String; const materialname: String; positionx: Float; positiony: Float; positionz: Float): String
// body_size: 152
// callers (0): (none)
// callees (8): FUN_00405400, FUN_0078ec3c, FUN_0078f90c, FUN_007c7470, FUN_007c7cbc, FUN_007c7d48, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function CreatePlayerGameObject2(const playername: String; const racename: String;
   const basename: String; const meshname: String; const materialname: String; positionx: Float;
   positiony: Float; positionz: Float): String */

char * __stdcall
CreatePlayerGameObject2
          (char *playername,char *racename,char *basename,char *meshname,char *materialname,
          float positionx,float positiony,float positionz)

{
  int iVar1;
  undefined4 uVar2;
  char *pcVar3;
  float local_10;
  float local_c;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    GetDMScriptRoot();
    uVar2 = GetPlayersCollection();
    iVar1 = FUN_0078f90c(uVar2,racename);
  }
  pcVar3 = (char *)FUN_00405400(playername);
  if (iVar1 != 0) {
    local_10 = positiony;
    local_c = positionz;
    iVar1 = FUN_0078ec3c(iVar1,basename,meshname,0,0,0,0,0,0,0,&local_10);
    pcVar3 = (char *)0x0;
    if (iVar1 != 0) {
      FUN_007c7d48(iVar1,playername);
      FUN_007c7470(iVar1,materialname);
      pcVar3 = (char *)FUN_007c7cbc(iVar1,positionx);
    }
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      00694d9c
// name:      CreatePlayerGameObjectHandle
// signature: DWS-native: function CreatePlayerGameObjectHandle(const playername: String; const racename: String; const basename: String; positionx: Float; positiony: Float; positionz: Float): Integer
// body_size: 113
// callers (0): (none)
// callees (4): FUN_0078ec3c, FUN_0078f90c, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function CreatePlayerGameObjectHandle(const playername: String; const racename:
   String; const basename: String; positionx: Float; positiony: Float; positionz: Float): Integer */

int __stdcall
CreatePlayerGameObjectHandle
          (char *playername,char *racename,char *basename,float positionx,float positiony,
          float positionz)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  float local_10;
  float local_c;
  float local_8;
  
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
  iVar3 = 0;
  if (iVar1 != 0) {
    local_10 = positionx;
    local_c = positiony;
    local_8 = positionz;
    iVar3 = FUN_0078ec3c(iVar1,racename,basename,0,0,0,0,0,0,0,&local_10);
    if (iVar3 == 0) {
      iVar3 = 0;
    }
  }
  return iVar3;
}


// ====================================================================== //
// addr:      00694e10
// name:      CreatePlayerGameObjectHandleByHandle
// signature: DWS-native: function CreatePlayerGameObjectHandleByHandle(const playerhandle: Integer; const racename: String; const basename: String; positionx: Float; positiony: Float; positionz: Float): Integer
// body_size: 88
// callers (0): (none)
// callees (3): FUN_00706180, FUN_0078ec3c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function CreatePlayerGameObjectHandleByHandle(const playerhandle: Integer; const
   racename: String; const basename: String; positionx: Float; positiony: Float; positionz: Float):
   Integer */

int __stdcall
CreatePlayerGameObjectHandleByHandle
          (int playerhandle,char *racename,char *basename,float positionx,float positiony,
          float positionz)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  float local_10;
  float local_c;
  float local_8;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706180(uVar1,playerhandle);
  iVar3 = 0;
  if (iVar2 != 0) {
    local_10 = positionx;
    local_c = positiony;
    local_8 = positionz;
    iVar2 = FUN_0078ec3c(iVar2,racename,basename,0,0,0,0,0,0,0,&local_10);
    if (iVar2 != 0) {
      iVar3 = iVar2;
    }
  }
  return iVar3;
}


// ====================================================================== //
// addr:      00696294
// name:      GetPlayerGameObjectsCountByHandle
// signature: DWS-native: function GetPlayerGameObjectsCountByHandle(playerhandle: Integer): Integer
// body_size: 51
// callers (0): (none)
// callees (4): FUN_00706180, FUN_0078edec, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetPlayerGameObjectsCountByHandle(playerhandle: Integer): Integer */

int __stdcall GetPlayerGameObjectsCountByHandle(int playerhandle)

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
      iVar3 = FUN_0078edec();
    }
  }
  return iVar3;
}


// ====================================================================== //
// addr:      00694698
// name:      PlayerGameObjectByBaseNameSwitchToState
// signature: DWS-native: procedure PlayerGameObjectByBaseNameSwitchToState(const playername: String; const basename: String; const statename: String)
// body_size: 174
// callers (0): (none)
// callees (10): FUN_00405424, FUN_00405498, FUN_0040be30, FUN_0078e3e8, FUN_0078edec, FUN_0078f90c, FUN_007c7db8, FUN_007ca2fc, ... +2 more
// ====================================================================== //


/* DWS-native: procedure PlayerGameObjectByBaseNameSwitchToState(const playername: String; const
   basename: String; const statename: String) */

void __stdcall
PlayerGameObjectByBaseNameSwitchToState(char *playername,char *basename,char *statename)

{
  undefined1 *puVar1;
  char cVar2;
  int iVar3;
  undefined4 uVar4;
  int iVar5;
  int iVar6;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_24;
  undefined1 *puStack_20;
  undefined1 *puStack_1c;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_1c = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  puStack_20 = &LAB_00694746;
  uStack_24 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_24;
  FUN_00405498(&local_8,statename);
  GetDMScriptRoot();
  iVar3 = GetPlayersCollection();
  if (iVar3 == 0) {
    iVar3 = 0;
  }
  else {
    GetDMScriptRoot();
    uVar4 = GetPlayersCollection();
    iVar3 = FUN_0078f90c(uVar4,playername);
  }
  if (iVar3 != 0) {
    iVar5 = FUN_0078edec(iVar3);
    if (-1 < iVar5 + -1) {
      iVar6 = 0;
      do {
        uVar4 = FUN_0078e3e8(iVar3,iVar6);
        FUN_007c7db8(uVar4,&local_c);
        cVar2 = FUN_0040be30(local_c,local_8);
        if (cVar2 != '\0') {
          uVar4 = FUN_0078e3e8(iVar3,iVar6);
          FUN_007ca2fc(uVar4,statename);
        }
        iVar6 = iVar6 + 1;
        iVar5 = iVar5 + -1;
      } while (iVar5 != 0);
    }
  }
  puVar1 = puStack_1c;
  *in_FS_OFFSET = uStack_24;
  puStack_1c = &LAB_0069474d;
  puStack_20 = (undefined1 *)0x694745;
  FUN_00405424(&local_c,2,puVar1);
  return;
}


// ====================================================================== //
// addr:      00694638
// name:      PlayerGameObjectsSwitchToState
// signature: DWS-native: procedure PlayerGameObjectsSwitchToState(const playername: String; const statename: String)
// body_size: 93
// callers (0): (none)
// callees (6): FUN_0078e3e8, FUN_0078edec, FUN_0078f90c, FUN_007ca2fc, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: procedure PlayerGameObjectsSwitchToState(const playername: String; const statename:
   String) */

void __stdcall PlayerGameObjectsSwitchToState(char *playername,char *statename)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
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
    iVar3 = FUN_0078edec(iVar1);
    if (-1 < iVar3 + -1) {
      iVar4 = 0;
      do {
        uVar2 = FUN_0078e3e8(iVar1,iVar4);
        FUN_007ca2fc(uVar2,statename);
        iVar4 = iVar4 + 1;
        iVar3 = iVar3 + -1;
      } while (iVar3 != 0);
    }
  }
  return;
}


