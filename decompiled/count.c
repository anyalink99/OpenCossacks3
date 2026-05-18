// =============================================================== //
// Bucket: count
// Functions: 11
// =============================================================== //
//
// Table of contents:
//   CountGroup                                                   @ 00660e14  body=59, c=0/4
//   CountGroupByHandle                                           @ 00660e50  body=54, c=0/4
//   CountLocaleTableList                                         @ 006ae780  body=23, c=0/2
//   CountOfAIRegions                                             @ 006a9d60  body=36, c=0/3
//   GetCountEditManagerPickedObjects                             @ 006b7d3c  body=23, c=0/2
//   GetCountGameManagerPickedObjects                             @ 006b7ddc  body=23, c=0/2
//   GetCountMeshesOfObjectByIndex                                @ 006aa7bc  body=88, c=0/6
//   GetCountOfObjectsByRaceName                                  @ 006aa660  body=41, c=0/4
//   GetCountOfPlayers                                            @ 00694920  body=33, c=0/3
//   GetCountOfRaces                                              @ 006aa600  body=36, c=0/3
//   GetCountUseableMaterialsOfObjectByIndex                      @ 006aa914  body=126, c=0/7
//
// =============================================================== //

// --- CountGroup  @00660e14  body=59  c=0/4 ---
//   callees: FUN_00425ddc, FUN_0078f90c, GetDMScriptRoot, GetPlayersCollection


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


// --- CountGroupByHandle  @00660e50  body=54  c=0/4 ---
//   callees: FUN_00425ddc, FUN_00706180, GetDMScriptRoot, GetPlayersCollection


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


// --- CountLocaleTableList  @006ae780  body=23  c=0/2 ---
//   callees: FUN_005de0bc, GetDMScriptRoot


/* DWS-native: function CountLocaleTableList: Integer */

int __stdcall CountLocaleTableList(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_005de0bc(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x13c));
  return iVar1;
}


// --- CountOfAIRegions  @006a9d60  body=36  c=0/3 ---
//   callees: FUN_00425ddc, GetAIRegionManager, GetDMScriptRoot


/* DWS-native: function CountOfAIRegions(): Integer */

int __stdcall CountOfAIRegions(void)

{
  int iVar1;
  
  GetDMScriptRoot();
  iVar1 = GetAIRegionManager();
  if (iVar1 != 0) {
    GetDMScriptRoot();
    iVar1 = GetAIRegionManager();
    iVar1 = FUN_00425ddc(*(undefined4 *)(iVar1 + 0x34));
    return iVar1;
  }
  return 0;
}


// --- GetCountEditManagerPickedObjects  @006b7d3c  body=23  c=0/2 ---
//   callees: FUN_0075e0f4, GetDMScriptRoot


/* DWS-native: function GetCountEditManagerPickedObjects(): Integer */

int __stdcall GetCountEditManagerPickedObjects(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0075e0f4(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 100) + 0x164));
  return iVar1;
}


// --- GetCountGameManagerPickedObjects  @006b7ddc  body=23  c=0/2 ---
//   callees: FUN_0075e0f4, GetDMScriptRoot


/* DWS-native: function GetCountGameManagerPickedObjects(): Integer */

int __stdcall GetCountGameManagerPickedObjects(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_0075e0f4(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0xf0));
  return iVar1;
}


// --- GetCountMeshesOfObjectByIndex  @006aa7bc  body=88  c=0/6 ---
//   callees: FUN_00572adc, FUN_00572df0, FUN_00573ad8, FUN_00710068, FUN_0083e2e0, GetDMScriptRoot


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


// --- GetCountOfObjectsByRaceName  @006aa660  body=41  c=0/4 ---
//   callees: FUN_00572b60, FUN_00572df0, FUN_00710068, GetDMScriptRoot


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


// --- GetCountOfPlayers  @00694920  body=33  c=0/3 ---
//   callees: FUN_0078fff4, GetDMScriptRoot, GetPlayersCollection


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


// --- GetCountOfRaces  @006aa600  body=36  c=0/3 ---
//   callees: FUN_00572ee0, FUN_00710068, GetDMScriptRoot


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


// --- GetCountUseableMaterialsOfObjectByIndex  @006aa914  body=126  c=0/7 ---
//   callees: FUN_00572adc, FUN_00572df0, FUN_00573ad8, FUN_00710068, FUN_0083e724, FUN_0083f060, GetDMScriptRoot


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


