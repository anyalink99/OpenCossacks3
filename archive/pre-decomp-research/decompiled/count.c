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
//   callees: GetDMScriptRoot, GetPlayersCollection, _Collection_Count, _PlayersCollection_FindByName


/* DWS-native: function CountGroup(const playername: String): Integer */

int __stdcall CountGroup(char *playername)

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
    iVar3 = _Collection_Count(*(TCollection_Internal **)(iVar3 + 0x30));
  }
  return iVar3;
}


// --- CountGroupByHandle  @00660e50  body=54  c=0/4 ---
//   callees: GetDMScriptRoot, GetPlayersCollection, ValidatePlayerHandle, _Collection_Count


/* DWS-native: function CountGroupByHandle(playerhandle: Integer): Integer */

int __stdcall CountGroupByHandle(int playerhandle)

{
  TGameSubManager *submanager;
  undefined *puVar1;
  DMScriptRoot *root;
  TPlayer *pTVar2;
  int iVar3;
  
  submanager = (TGameSubManager *)GetDMScriptRoot();
  puVar1 = GetPlayersCollection(submanager);
  if (puVar1 == (undefined *)0x0) {
    pTVar2 = (TPlayer *)0x0;
  }
  else {
    root = GetDMScriptRoot();
    pTVar2 = ValidatePlayerHandle((undefined *)root,playerhandle);
  }
  if (pTVar2 == (TPlayer *)0x0) {
    iVar3 = 0;
  }
  else {
    iVar3 = _Collection_Count(*(TCollection_Internal **)&pTVar2->field_0x30);
  }
  return iVar3;
}


// --- CountLocaleTableList  @006ae780  body=23  c=0/2 ---
//   callees: FUN_005de0bc, GetDMScriptRoot


/* DWS-native: function CountLocaleTableList: Integer */

int __stdcall CountLocaleTableList(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_005de0bc(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x13c));
  return iVar2;
}


// --- CountOfAIRegions  @006a9d60  body=36  c=0/3 ---
//   callees: GetAIRegionManager, GetDMScriptRoot, _Collection_Count


/* DWS-native: function CountOfAIRegions(): Integer */

int __stdcall CountOfAIRegions(void)

{
  undefined *puVar1;
  int iVar2;
  
  GetDMScriptRoot();
  puVar1 = GetAIRegionManager();
  if (puVar1 != (undefined *)0x0) {
    GetDMScriptRoot();
    puVar1 = GetAIRegionManager();
    iVar2 = _Collection_Count(*(TCollection_Internal **)(puVar1 + 0x34));
    return iVar2;
  }
  return 0;
}


// --- GetCountEditManagerPickedObjects  @006b7d3c  body=23  c=0/2 ---
//   callees: FUN_0075e0f4, GetDMScriptRoot


/* DWS-native: function GetCountEditManagerPickedObjects(): Integer */

int __stdcall GetCountEditManagerPickedObjects(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0075e0f4(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x64 + 0x164));
  return iVar2;
}


// --- GetCountGameManagerPickedObjects  @006b7ddc  body=23  c=0/2 ---
//   callees: FUN_0075e0f4, GetDMScriptRoot


/* DWS-native: function GetCountGameManagerPickedObjects(): Integer */

int __stdcall GetCountGameManagerPickedObjects(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0075e0f4(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x68 + 0xf0));
  return iVar2;
}


// --- GetCountMeshesOfObjectByIndex  @006aa7bc  body=88  c=0/6 ---
//   callees: FUN_00572adc, FUN_00572df0, FUN_00573ad8, FUN_00710068, FUN_0083e2e0, GetDMScriptRoot


/* DWS-native: function GetCountMeshesOfObjectByIndex(const racename: String; index: Integer):
   Integer */

int __stdcall GetCountMeshesOfObjectByIndex(char *racename,int index)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  
  pDVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710068(pDVar1->submanager);
  iVar3 = FUN_00572df0(uVar2,racename);
  if (iVar3 == 0) {
    iVar3 = 0;
  }
  else {
    iVar3 = FUN_00572adc(iVar3,index);
  }
  iVar5 = 0;
  if (iVar3 != 0) {
    iVar4 = FUN_00573ad8(iVar3);
    if (*(int *)(iVar4 + 0x20) != 0) {
      iVar3 = FUN_00573ad8(iVar3);
      iVar5 = FUN_0083e2e0(*(undefined4 *)(iVar3 + 0x20));
    }
  }
  return iVar5;
}


// --- GetCountOfObjectsByRaceName  @006aa660  body=41  c=0/4 ---
//   callees: FUN_00572b60, FUN_00572df0, FUN_00710068, GetDMScriptRoot


/* DWS-native: function GetCountOfObjectsByRaceName(const racename: String): Integer */

int __stdcall GetCountOfObjectsByRaceName(char *racename)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  int iVar3;
  
  pDVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710068(pDVar1->submanager);
  iVar3 = FUN_00572df0(uVar2,racename);
  if (iVar3 == 0) {
    iVar3 = 0;
  }
  else {
    iVar3 = FUN_00572b60();
  }
  return iVar3;
}


// --- GetCountOfPlayers  @00694920  body=33  c=0/3 ---
//   callees: GetDMScriptRoot, GetPlayersCollection, _PlayersCollection_Count


/* DWS-native: function GetCountOfPlayers(): Integer */

int __stdcall GetCountOfPlayers(void)

{
  TGameSubManager *pTVar1;
  undefined *puVar2;
  int iVar3;
  
  pTVar1 = (TGameSubManager *)GetDMScriptRoot();
  puVar2 = GetPlayersCollection(pTVar1);
  if (puVar2 != (undefined *)0x0) {
    pTVar1 = (TGameSubManager *)GetDMScriptRoot();
    GetPlayersCollection(pTVar1);
    iVar3 = _PlayersCollection_Count();
    return iVar3;
  }
  return 0;
}


// --- GetCountOfRaces  @006aa600  body=36  c=0/3 ---
//   callees: FUN_00572ee0, FUN_00710068, GetDMScriptRoot


/* DWS-native: function GetCountOfRaces(): Integer */

int __stdcall GetCountOfRaces(void)

{
  DMScriptRoot *pDVar1;
  int unaff_EBX;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    FUN_00710068(pDVar1->submanager);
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
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  int *piVar5;
  int iVar6;
  
  pDVar1 = GetDMScriptRoot();
  uVar2 = FUN_00710068(pDVar1->submanager);
  iVar3 = FUN_00572df0(uVar2,racename);
  if (iVar3 == 0) {
    iVar3 = 0;
  }
  else {
    iVar3 = FUN_00572adc(iVar3,index);
  }
  iVar6 = 0;
  if (iVar3 != 0) {
    iVar4 = FUN_00573ad8(iVar3);
    if (*(int *)(iVar4 + 0x24) != 0) {
      iVar4 = FUN_00573ad8(iVar3);
      iVar4 = FUN_0083f060(*(undefined4 *)(iVar4 + 0x24),indexmesh);
      if (iVar4 != 0) {
        iVar3 = FUN_00573ad8(iVar3);
        FUN_0083f060(*(undefined4 *)(iVar3 + 0x24),indexmesh);
        piVar5 = (int *)FUN_0083e724();
        iVar6 = (**(code **)(*piVar5 + 0x14))();
      }
    }
  }
  return iVar6;
}


