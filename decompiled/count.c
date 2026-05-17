// =============================================================== //
// Bucket: count
// Functions: 11
// =============================================================== //
//
// Table of contents:
//   CountGroup                                                   @ 00660e14  body=59, callers=0
//   CountGroupByHandle                                           @ 00660e50  body=54, callers=0
//   CountLocaleTableList                                         @ 006ae780  body=23, callers=0
//   CountOfAIRegions                                             @ 006a9d60  body=36, callers=0
//   GetCountEditManagerPickedObjects                             @ 006b7d3c  body=23, callers=0
//   GetCountGameManagerPickedObjects                             @ 006b7ddc  body=23, callers=0
//   GetCountMeshesOfObjectByIndex                                @ 006aa7bc  body=88, callers=0
//   GetCountOfObjectsByRaceName                                  @ 006aa660  body=41, callers=0
//   GetCountOfPlayers                                            @ 00694920  body=33, callers=0
//   GetCountOfRaces                                              @ 006aa600  body=36, callers=0
//   GetCountUseableMaterialsOfObjectByIndex                      @ 006aa914  body=126, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      00660e14
// name:      CountGroup
// signature: DWS-native: function CountGroup(const playername: String): Integer
// body_size: 59
// callers (0): (none)
// callees (4): FUN_00425ddc, FUN_0078f90c, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function CountGroup(const playername: String): Integer */

int __stdcall CountGroup(char *playername)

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
    iVar1 = FUN_00425ddc(*(undefined4 *)(iVar1 + 0x30));
  }
  return iVar1;
}


// ====================================================================== //
// addr:      00660e50
// name:      CountGroupByHandle
// signature: DWS-native: function CountGroupByHandle(playerhandle: Integer): Integer
// body_size: 54
// callers (0): (none)
// callees (4): FUN_00425ddc, FUN_00706180, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function CountGroupByHandle(playerhandle: Integer): Integer */

int __stdcall CountGroupByHandle(int playerhandle)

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
    iVar1 = FUN_00706180(uVar2,playerhandle);
  }
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = FUN_00425ddc(*(undefined4 *)(iVar1 + 0x30));
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006ae780
// name:      CountLocaleTableList
// signature: DWS-native: function CountLocaleTableList: Integer
// body_size: 23
// callers (0): (none)
// callees (2): FUN_005de0bc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function CountLocaleTableList: Integer */

int __stdcall CountLocaleTableList(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_005de0bc(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x13c));
  return iVar1;
}


// ====================================================================== //
// addr:      006a9d60
// name:      CountOfAIRegions
// signature: DWS-native: function CountOfAIRegions(): Integer
// body_size: 36
// callers (0): (none)
// callees (3): FUN_00425ddc, FUN_00705de0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function CountOfAIRegions(): Integer */

int __stdcall CountOfAIRegions(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = FUN_00705de0();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = FUN_00705de0();
    iVar1 = FUN_00425ddc(*(undefined4 *)(iVar1 + 0x34));
    return iVar1;
  }
  return 0;
}


// ====================================================================== //
// addr:      006b7d3c
// name:      GetCountEditManagerPickedObjects
// signature: DWS-native: function GetCountEditManagerPickedObjects(): Integer
// body_size: 23
// callers (0): (none)
// callees (2): FUN_0075e0f4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCountEditManagerPickedObjects(): Integer */

int __stdcall GetCountEditManagerPickedObjects(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0075e0f4(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 100) + 0x164));
  return iVar1;
}


// ====================================================================== //
// addr:      006b7ddc
// name:      GetCountGameManagerPickedObjects
// signature: DWS-native: function GetCountGameManagerPickedObjects(): Integer
// body_size: 23
// callers (0): (none)
// callees (2): FUN_0075e0f4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCountGameManagerPickedObjects(): Integer */

int __stdcall GetCountGameManagerPickedObjects(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0075e0f4(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0xf0));
  return iVar1;
}


// ====================================================================== //
// addr:      006aa7bc
// name:      GetCountMeshesOfObjectByIndex
// signature: DWS-native: function GetCountMeshesOfObjectByIndex(const racename: String; index: Integer): Integer
// body_size: 88
// callers (0): (none)
// callees (6): FUN_00572adc, FUN_00572df0, FUN_00573ad8, FUN_00710068, FUN_0083e2e0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCountMeshesOfObjectByIndex(const racename: String; index: Integer):
   Integer */

int __stdcall GetCountMeshesOfObjectByIndex(char *racename,int index)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710068(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_00572df0(uVar2,racename);
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = FUN_00572adc(iVar1,index);
  }
  iVar4 = 0;
  if (iVar1 != 0) {
    iVar3 = FUN_00573ad8(iVar1);
    if (*(int *)(iVar3 + 0x20) != 0) {
      iVar1 = FUN_00573ad8(iVar1);
      iVar4 = FUN_0083e2e0(*(undefined4 *)(iVar1 + 0x20));
    }
  }
  return iVar4;
}


// ====================================================================== //
// addr:      006aa660
// name:      GetCountOfObjectsByRaceName
// signature: DWS-native: function GetCountOfObjectsByRaceName(const racename: String): Integer
// body_size: 41
// callers (0): (none)
// callees (4): FUN_00572b60, FUN_00572df0, FUN_00710068, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCountOfObjectsByRaceName(const racename: String): Integer */

int __stdcall GetCountOfObjectsByRaceName(char *racename)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710068(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_00572df0(uVar2,racename);
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = FUN_00572b60();
  }
  return iVar1;
}


// ====================================================================== //
// addr:      00694920
// name:      GetCountOfPlayers
// signature: DWS-native: function GetCountOfPlayers(): Integer
// body_size: 33
// callers (0): (none)
// callees (3): FUN_0078fff4, GetDMScriptRoot, GetPlayersCollection
// ====================================================================== //


/* DWS-native: function GetCountOfPlayers(): Integer */

int __stdcall GetCountOfPlayers(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    GetPlayersCollection();
    iVar1 = FUN_0078fff4();
    return iVar1;
  }
  return 0;
}


// ====================================================================== //
// addr:      006aa600
// name:      GetCountOfRaces
// signature: DWS-native: function GetCountOfRaces(): Integer
// body_size: 36
// callers (0): (none)
// callees (3): FUN_00572ee0, FUN_00710068, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCountOfRaces(): Integer */

int __stdcall GetCountOfRaces(void)

{
  int iVar1;
  int unaff_EBX;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    FUN_00710068(*(undefined4 *)(iVar1 + 0x4c));
    unaff_EBX = FUN_00572ee0();
  }
  return unaff_EBX;
}


// ====================================================================== //
// addr:      006aa914
// name:      GetCountUseableMaterialsOfObjectByIndex
// signature: DWS-native: function GetCountUseableMaterialsOfObjectByIndex(const racename: String; index: Integer; indexmesh: Integer): Integer
// body_size: 126
// callers (0): (none)
// callees (7): FUN_00572adc, FUN_00572df0, FUN_00573ad8, FUN_00710068, FUN_0083e724, FUN_0083f060, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetCountUseableMaterialsOfObjectByIndex(const racename: String; index:
   Integer; indexmesh: Integer): Integer */

int __stdcall GetCountUseableMaterialsOfObjectByIndex(char *racename,int index,int indexmesh)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  int *piVar4;
  int iVar5;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710068(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_00572df0(uVar2,racename);
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = FUN_00572adc(iVar1,index);
  }
  iVar5 = 0;
  if (iVar1 != 0) {
    iVar3 = FUN_00573ad8(iVar1);
    if (*(int *)(iVar3 + 0x24) != 0) {
      iVar3 = FUN_00573ad8(iVar1);
      iVar3 = FUN_0083f060(*(undefined4 *)(iVar3 + 0x24),indexmesh);
      if (iVar3 != 0) {
        iVar1 = FUN_00573ad8(iVar1);
        FUN_0083f060(*(undefined4 *)(iVar1 + 0x24),indexmesh);
        piVar4 = (int *)FUN_0083e724();
        iVar5 = (**(code **)(*piVar4 + 0x14))();
      }
    }
  }
  return iVar5;
}


