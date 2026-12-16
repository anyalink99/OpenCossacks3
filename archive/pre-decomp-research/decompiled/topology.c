// =============================================================== //
// Bucket: topology
// Functions: 62
// =============================================================== //
//
// Table of contents:
//   IsTopologyExist                                              @ 006b64a8  body=22, c=0/1
//   TopologyAddPathGameObjectByHandle                            @ 006b64c0  body=72, c=0/3
//   TopologyAddPathGroupByHandle                                 @ 006b6534  body=72, c=0/3
//   TopologyBuild                                                @ 006b6670  body=43, c=0/2
//   TopologyClearPathGameObjects                                 @ 006b6508  body=43, c=0/2
//   TopologyClearPathGroups                                      @ 006b657c  body=43, c=0/2
//   TopologyCreate                                               @ 006b6460  body=71, c=0/2
//   TopologyGetBufferSize                                        @ 006b6b34  body=44, c=0/1
//   TopologyGetBypassMap                                         @ 006b6a68  body=119, c=0/1
//   TopologyGetConnectionRadius                                  @ 006b6b94  body=44, c=0/1
//   TopologyGetDistValue                                         @ 006b7884  body=146, c=0/3
//   TopologyGetMaxZoneSize                                       @ 006b6818  body=44, c=0/1
//   TopologyGetPath                                              @ 006b65a8  body=43, c=0/2
//   TopologyGetPathAroundCollision                               @ 006b7bb8  body=127, c=0/3
//   TopologyGetPathDistance                                      @ 006b6ae0  body=82, c=0/2
//   TopologyGetPathExt                                           @ 006b65d4  body=144, c=0/6
//   TopologyGetPathPriority                                      @ 006b69a0  body=45, c=0/1
//   TopologyGetPathQuadTree                                      @ 006b68dc  body=45, c=0/1
//   TopologyGetPathToZone                                        @ 006b79fc  body=125, c=0/4
//   TopologyGetPosSearchRadius                                   @ 006b6a04  body=45, c=0/1
//   TopologyGetPositionInRegion                                  @ 006b782c  body=85, c=0/2
//   TopologyGetTopologyPriority                                  @ 006b6940  body=44, c=0/1
//   TopologyGetTopologyQuadTree                                  @ 006b6878  body=45, c=0/1
//   TopologyGetWeightPathFromZone                                @ 006b7b10  body=104, c=0/4
//   TopologyGetZoneBufferByIndex                                 @ 006b7048  body=129, c=0/3
//   TopologyGetZoneCenterByIndex                                 @ 006b6d18  body=175, c=0/3
//   TopologyGetZoneCheckedByIndex                                @ 006b7624  body=129, c=0/3
//   TopologyGetZoneConnectionByIndex                             @ 006b7154  body=210, c=0/3
//   TopologyGetZoneConnectionDistByIndex                         @ 006b7228  body=211, c=0/3
//   TopologyGetZoneConnectionsCountByIndex                       @ 006b70cc  body=135, c=0/3
//   TopologyGetZoneExtents                                       @ 006b7564  body=190, c=0/3
//   TopologyGetZoneIndex                                         @ 006b6bf4  body=144, c=0/3
//   TopologyGetZoneIndexByArrayIndices                           @ 006b6c88  body=92, c=0/2
//   TopologyGetZoneNeedPathByIndex                               @ 006b7460  body=129, c=0/3
//   TopologyGetZoneNeighbourByIndex                              @ 006b7384  body=217, c=0/3
//   TopologyGetZoneNeighboursCountByIndex                        @ 006b72fc  body=135, c=0/3
//   TopologyGetZoneRegionByIndex                                 @ 006b7728  body=130, c=0/3
//   TopologyGetZoneSize                                          @ 006b67b8  body=44, c=0/1
//   TopologyGetZoneTrackPointCoordsByIndex                       @ 006b6e50  body=236, c=0/3
//   TopologyGetZoneTrackPointsCountByIndex                       @ 006b6dc8  body=135, c=0/3
//   TopologyGetZoneWeightByIndex                                 @ 006b6f3c  body=138, c=0/3
//   TopologyGetZonesCount                                        @ 006b6ce4  body=50, c=0/2
//   TopologyGetZonesGraphDist                                    @ 006b7b78  body=64, c=0/2
//   TopologyGetZonesPath                                         @ 006b791c  body=221, c=0/4
//   TopologyGetZonesWeightPath                                   @ 006b7a7c  body=147, c=0/4
//   TopologyLoadFromFile                                         @ 006b7c7c  body=52, c=0/2
//   TopologyRecalcAllQuadTrees                                   @ 006b669c  body=55, c=0/2
//   TopologySaveToFile                                           @ 006b7c48  body=52, c=0/2
//   TopologySetBufferSize                                        @ 006b6b60  body=52, c=0/2
//   TopologySetConnectionRadius                                  @ 006b6bc0  body=52, c=0/2
//   TopologySetMaxZoneSize                                       @ 006b6844  body=50, c=0/1
//   TopologySetPathPriority                                      @ 006b69d0  body=52, c=0/2
//   TopologySetPathQuadTree                                      @ 006b690c  body=50, c=0/1
//   TopologySetPosSearchRadius                                   @ 006b6a34  body=50, c=0/1
//   TopologySetTopologyPriority                                  @ 006b696c  body=52, c=0/2
//   TopologySetTopologyQuadTree                                  @ 006b68a8  body=50, c=0/1
//   TopologySetZoneCheckedByIndex                                @ 006b76a8  body=128, c=0/3
//   TopologySetZoneNeedPathByIndex                               @ 006b74e4  body=128, c=0/3
//   TopologySetZoneRegionByIndex                                 @ 006b77ac  body=128, c=0/3
//   TopologySetZoneSize                                          @ 006b67e4  body=50, c=0/1
//   TopologySetZoneWeightByIndex                                 @ 006b6fc8  body=128, c=0/3
//   TopologyUpdate                                               @ 006b66d4  body=224, c=0/3
//
// =============================================================== //

// --- IsTopologyExist  @006b64a8  body=22  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function IsTopologyExist: Boolean */

bool __stdcall IsTopologyExist(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) != 0;
}


// --- TopologyAddPathGameObjectByHandle  @006b64c0  body=72  c=0/3 ---
//   callees: GetDMScriptRoot, ValidateGameObjectHandle, _Topology_AddPathGameObject


/* DWS-native: procedure TopologyAddPathGameObjectByHandle(gohandle: Integer) */

void __stdcall TopologyAddPathGameObjectByHandle(int gohandle)

{
  DMScriptRoot *pDVar1;
  TGameObject *pTVar2;
  
  pDVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)pDVar1,gohandle);
  if (pTVar2 != (TGameObject *)0x0) {
    pDVar1 = GetDMScriptRoot();
    if (*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) != 0) {
      pDVar1 = GetDMScriptRoot();
      _Topology_AddPathGameObject
                (*(undefined4 *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60),pTVar2);
    }
  }
  return;
}


// --- TopologyAddPathGroupByHandle  @006b6534  body=72  c=0/3 ---
//   callees: FUN_007dc63c, GetDMScriptRoot, ResolveTaggedHandle


/* DWS-native: procedure TopologyAddPathGroupByHandle(grhandle: Integer) */

void __stdcall TopologyAddPathGroupByHandle(int grhandle)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = ResolveTaggedHandle((undefined *)pDVar1,grhandle);
  if (puVar2 != (undefined *)0x0) {
    pDVar1 = GetDMScriptRoot();
    if (*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) != 0) {
      pDVar1 = GetDMScriptRoot();
      FUN_007dc63c(*(undefined4 *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60),puVar2
                  );
    }
  }
  return;
}


// --- TopologyBuild  @006b6670  body=43  c=0/2 ---
//   callees: GetDMScriptRoot, _Topology_Build


/* DWS-native: procedure TopologyBuild */

void __stdcall TopologyBuild(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar1 = GetDMScriptRoot();
    _Topology_Build(*(undefined4 *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60));
  }
  return;
}


// --- TopologyClearPathGameObjects  @006b6508  body=43  c=0/2 ---
//   callees: FUN_007dc630, GetDMScriptRoot


/* DWS-native: procedure TopologyClearPathGameObjects */

void __stdcall TopologyClearPathGameObjects(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar1 = GetDMScriptRoot();
    FUN_007dc630(*(undefined4 *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60));
  }
  return;
}


// --- TopologyClearPathGroups  @006b657c  body=43  c=0/2 ---
//   callees: FUN_007dc660, GetDMScriptRoot


/* DWS-native: procedure TopologyClearPathGroups */

void __stdcall TopologyClearPathGroups(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar1 = GetDMScriptRoot();
    FUN_007dc660(*(undefined4 *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60));
  }
  return;
}


// --- TopologyCreate  @006b6460  body=71  c=0/2 ---
//   callees: FUN_007dad44, GetDMScriptRoot


/* DWS-native: procedure TopologyCreate */

void __stdcall TopologyCreate(void)

{
  int iVar1;
  DMScriptRoot *pDVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  
  pDVar2 = GetDMScriptRoot();
  if (*(int *)(pDVar2->submanager->path_pool_holder + 4) != 0) {
    pDVar2 = GetDMScriptRoot();
    iVar1 = *(int *)(pDVar2->submanager->path_pool_holder + 4);
    uVar3 = *(undefined4 *)(iVar1 + 4);
    uVar4 = *(undefined4 *)(iVar1 + 8);
    pDVar2 = GetDMScriptRoot();
    uVar3 = FUN_007dad44(&DAT_007d9f8c,1,*(undefined4 *)(pDVar2->submanager->path_pool_holder + 4),
                         uVar4,uVar3);
    *(undefined4 *)(iVar1 + 0x60) = uVar3;
  }
  return;
}


// --- TopologyGetBufferSize  @006b6b34  body=44  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function TopologyGetBufferSize: Integer */

int __stdcall TopologyGetBufferSize(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar1 = GetDMScriptRoot();
    return *(int *)(*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) + 0x2c);
  }
  return 0;
}


// --- TopologyGetBypassMap  @006b6a68  body=119  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure TopologyGetBypassMap(i, j: Integer; var index, val: Integer) */

void __stdcall TopologyGetBypassMap(int i,int j,int *index,int val)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) == 0) {
    *index = -1;
    *(undefined4 *)val = 0xffffffff;
  }
  else {
    pDVar1 = GetDMScriptRoot();
    *index = *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4)
                                                + 0x60) + 0x50) + i * 4) + j * 8);
    pDVar1 = GetDMScriptRoot();
    *(undefined4 *)val =
         *(undefined4 *)
          (*(int *)(*(int *)(*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) +
                            0x50) + i * 4) + 4 + j * 8);
  }
  return;
}


// --- TopologyGetConnectionRadius  @006b6b94  body=44  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function TopologyGetConnectionRadius: Integer */

int __stdcall TopologyGetConnectionRadius(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar1 = GetDMScriptRoot();
    return *(int *)(*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) + 0x30);
  }
  return 0;
}


// --- TopologyGetDistValue  @006b7884  body=146  c=0/3 ---
//   callees: FUN_004a6aa0, FUN_007db03c, GetDMScriptRoot


/* DWS-native: function TopologyGetDistValue(x, y: Float): Integer */

int __stdcall TopologyGetDistValue(float x,float y)

{
  undefined4 uVar1;
  DMScriptRoot *pDVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  int iVar5;
  
  pDVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60) == 0) {
    iVar5 = -1;
  }
  else {
    pDVar2 = GetDMScriptRoot();
    uVar1 = *(undefined4 *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60);
    uVar3 = FUN_004a6aa0();
    uVar4 = FUN_004a6aa0();
    iVar5 = FUN_007db03c(uVar1,uVar3,uVar4);
  }
  return iVar5;
}


// --- TopologyGetMaxZoneSize  @006b6818  body=44  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function TopologyGetMaxZoneSize: Integer */

int __stdcall TopologyGetMaxZoneSize(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar1 = GetDMScriptRoot();
    return *(int *)(*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) + 0x10);
  }
  return 0;
}


// --- TopologyGetPath  @006b65a8  body=43  c=0/2 ---
//   callees: FUN_007e0d7c, GetDMScriptRoot


/* DWS-native: procedure TopologyGetPath */

void __stdcall TopologyGetPath(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar1 = GetDMScriptRoot();
    FUN_007e0d7c(*(undefined4 *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60));
  }
  return;
}


// --- TopologyGetPathAroundCollision  @006b7bb8  body=127  c=0/3 ---
//   callees: FUN_00406e7c, GetDMScriptRoot, _Topology_FindPathAroundCollision


/* DWS-native: procedure TopologyGetPathAroundCollision(xStart, yStart, xEnd, yEnd: Float) */

void __stdcall TopologyGetPathAroundCollision(float xStart,float yStart,float xEnd,float yEnd)

{
  int iVar1;
  undefined4 uVar2;
  undefined1 *puVar3;
  DMScriptRoot *pDVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  puStack_18 = &LAB_006b7c37;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  pDVar4 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar4->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar4 = GetDMScriptRoot();
    iVar1 = *(int *)(pDVar4->submanager->path_pool_holder + 4);
    uVar2 = *(undefined4 *)(*(int *)(iVar1 + 0x54) + 0x14);
    *(undefined4 *)(*(int *)(iVar1 + 0x54) + 0x14) = *(undefined4 *)(*(int *)(iVar1 + 0x60) + 0x1c);
    _Topology_FindPathAroundCollision(*(undefined4 *)(iVar1 + 0x60),&local_8);
    *(undefined4 *)(*(int *)(iVar1 + 0x54) + 0x14) = uVar2;
  }
  puVar3 = puStack_14;
  *in_FS_OFFSET = uStack_1c;
  puStack_14 = &LAB_006b7c3e;
  puStack_18 = (undefined1 *)0x6b7c36;
  FUN_00406e7c(&local_8,&DAT_007d9d04,puVar3);
  return;
}


// --- TopologyGetPathDistance  @006b6ae0  body=82  c=0/2 ---
//   callees: FUN_007e3680, GetDMScriptRoot


/* DWS-native: function TopologyGetPathDistance(stx, sty, endx, endy: Float; birregular: Boolean):
   Float */

float __stdcall TopologyGetPathDistance(float stx,float sty,float endx,float endy,bool birregular)

{
  DMScriptRoot *pDVar1;
  float fVar2;
  
  pDVar1 = GetDMScriptRoot();
  fVar2 = *(float *)(pDVar1->submanager->path_pool_holder + 4);
  if (*(int *)((int)fVar2 + 0x60) != 0) {
    pDVar1 = GetDMScriptRoot();
    fVar2 = (float)FUN_007e3680(*(undefined4 *)
                                 (*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60),
                                birregular);
  }
  return fVar2;
}


// --- TopologyGetPathExt  @006b65d4  body=144  c=0/6 ---
//   callees: FUN_007e0d8c, FUN_00895358, GetDMScriptRoot, _System_LStrAddRef, _System_LStrClr, _Topology_GetWorld


/* DWS-native: procedure TopologyGetPathExt(quadtree, prior: Integer; tpo: String) */

void __stdcall TopologyGetPathExt(int quadtree,int prior,char *tpo)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x6b65e0;
  _System_LStrAddRef(tpo);
  puStack_10 = &LAB_006b6664;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  pDVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = _Topology_GetWorld(*(undefined4 *)
                                (*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60));
    uVar3 = FUN_00895358(PTR_PTR_008fbde0,7,tpo,*(undefined1 *)(iVar2 + 0x28));
    pDVar1 = GetDMScriptRoot();
    FUN_007e0d8c(*(undefined4 *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60),quadtree
                 ,prior,uVar3);
  }
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006b666b;
  puStack_10 = (undefined1 *)0x6b6663;
  _System_LStrClr(&tpo);
  return;
}


// --- TopologyGetPathPriority  @006b69a0  body=45  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function TopologyGetPathPriority: Integer */

int __stdcall TopologyGetPathPriority(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar1 = GetDMScriptRoot();
    return *(int *)(*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) + 0x1c);
  }
  return -1;
}


// --- TopologyGetPathQuadTree  @006b68dc  body=45  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function TopologyGetPathQuadTree: Integer */

int __stdcall TopologyGetPathQuadTree(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar1 = GetDMScriptRoot();
    return *(int *)(*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) + 0x24);
  }
  return -1;
}


// --- TopologyGetPathToZone  @006b79fc  body=125  c=0/4 ---
//   callees: FUN_004a6b30, FUN_007e0854, GetDMScriptRoot, _Collection_HighIndex


/* DWS-native: procedure TopologyGetPathToZone(zone: Integer) */

void __stdcall TopologyGetPathToZone(int zone)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar2 = GetDMScriptRoot();
    _Collection_HighIndex
              (*(TCollection_Internal **)
                (*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60) + 0x4c));
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      pDVar2 = GetDMScriptRoot();
      FUN_007e0854(*(undefined4 *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60),zone,0
                  );
    }
  }
  return;
}


// --- TopologyGetPosSearchRadius  @006b6a04  body=45  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function TopologyGetPosSearchRadius: Integer */

int __stdcall TopologyGetPosSearchRadius(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar1 = GetDMScriptRoot();
    return *(int *)(*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) + 0x28);
  }
  return -1;
}


// --- TopologyGetPositionInRegion  @006b782c  body=85  c=0/2 ---
//   callees: FUN_007dc8e0, GetDMScriptRoot


/* DWS-native: function TopologyGetPositionInRegion(x, y : Float; region, rad : Integer; var resX,
   resY : Float) : Boolean */

bool __stdcall
TopologyGetPositionInRegion(float x,float y,int region,int rad,float *resX,float resY)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60) == 0) {
    uVar1 = 0;
    *resX = 0.0;
    *(undefined4 *)resY = 0;
  }
  else {
    pDVar2 = GetDMScriptRoot();
    uVar1 = FUN_007dc8e0(*(undefined4 *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60),
                         region,rad,resY,resX,y,x);
  }
  return (bool)uVar1;
}


// --- TopologyGetTopologyPriority  @006b6940  body=44  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function TopologyGetTopologyPriority: Integer */

int __stdcall TopologyGetTopologyPriority(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar1 = GetDMScriptRoot();
    return *(int *)(*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) + 0x18);
  }
  return 0;
}


// --- TopologyGetTopologyQuadTree  @006b6878  body=45  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function TopologyGetTopologyQuadTree: Integer */

int __stdcall TopologyGetTopologyQuadTree(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar1 = GetDMScriptRoot();
    return *(int *)(*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) + 0x20);
  }
  return -1;
}


// --- TopologyGetWeightPathFromZone  @006b7b10  body=104  c=0/4 ---
//   callees: FUN_0050fba0, FUN_007e04c4, GetDMScriptRoot, _Collection_HighIndex


/* DWS-native: function TopologyGetWeightPathFromZone(zone: Integer; onlyNearest: Boolean): Integer
    */

int __stdcall TopologyGetWeightPathFromZone(int zone,bool onlyNearest)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar2 = GetDMScriptRoot();
    iVar3 = _Collection_HighIndex
                      (*(TCollection_Internal **)
                        (*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60) + 0x4c)
                      );
    cVar1 = FUN_0050fba0(zone,0,iVar3);
    if (cVar1 != '\0') {
      pDVar2 = GetDMScriptRoot();
      iVar3 = FUN_007e04c4(*(undefined4 *)
                            (*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60),zone,
                           onlyNearest);
      return iVar3;
    }
  }
  return -1;
}


// --- TopologyGetZoneBufferByIndex  @006b7048  body=129  c=0/3 ---
//   callees: FUN_004a6b30, GetDMScriptRoot, _Collection_HighIndex


/* DWS-native: function TopologyGetZoneBufferByIndex(ind: Integer): Pointer */

undefined * __stdcall TopologyGetZoneBufferByIndex(int ind)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar2 = GetDMScriptRoot();
    _Collection_HighIndex
              (*(TCollection_Internal **)
                (*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60) + 0x4c));
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      pDVar2 = GetDMScriptRoot();
      return *(undefined **)
              (*(int *)(*(int *)(*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60)
                                + 0x4c) + ind * 4) + 0x48);
    }
  }
  return (undefined *)0x0;
}


// --- TopologyGetZoneCenterByIndex  @006b6d18  body=175  c=0/3 ---
//   callees: FUN_004a6b30, GetDMScriptRoot, _Collection_HighIndex


/* DWS-native: procedure TopologyGetZoneCenterByIndex(ind: Integer; var x, y: Float) */

void __stdcall TopologyGetZoneCenterByIndex(int ind,float *x,float y)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar2 = GetDMScriptRoot();
    _Collection_HighIndex
              (*(TCollection_Internal **)
                (*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60) + 0x4c));
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      pDVar2 = GetDMScriptRoot();
      *x = *(float *)(*(int *)(*(int *)(*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4)
                                                + 0x60) + 0x4c) + ind * 4) + 0x14);
      pDVar2 = GetDMScriptRoot();
      *(undefined4 *)y =
           *(undefined4 *)
            (*(int *)(*(int *)(*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60) +
                              0x4c) + ind * 4) + 0x18);
      return;
    }
  }
  *x = 0.0;
  *(undefined4 *)y = 0;
  return;
}


// --- TopologyGetZoneCheckedByIndex  @006b7624  body=129  c=0/3 ---
//   callees: FUN_004a6b30, GetDMScriptRoot, _Collection_HighIndex


/* DWS-native: function TopologyGetZoneCheckedByIndex(ind: Integer): Boolean */

bool __stdcall TopologyGetZoneCheckedByIndex(int ind)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar2 = GetDMScriptRoot();
    _Collection_HighIndex
              (*(TCollection_Internal **)
                (*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60) + 0x4c));
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      pDVar2 = GetDMScriptRoot();
      return (bool)*(undefined1 *)
                    (*(int *)(*(int *)(*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) +
                                               0x60) + 0x4c) + ind * 4) + 0x2f);
    }
  }
  return false;
}


// --- TopologyGetZoneConnectionByIndex  @006b7154  body=210  c=0/3 ---
//   callees: FUN_004a6b30, GetDMScriptRoot, _Collection_HighIndex


/* DWS-native: function TopologyGetZoneConnectionByIndex(zone, ind: Integer): Integer */

int __stdcall TopologyGetZoneConnectionByIndex(int zone,int ind)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar2 = GetDMScriptRoot();
    _Collection_HighIndex
              (*(TCollection_Internal **)
                (*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60) + 0x4c));
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      pDVar2 = GetDMScriptRoot();
      _Collection_HighIndex
                (*(TCollection_Internal **)
                  (*(int *)(*(int *)(*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) +
                                             0x60) + 0x4c) + zone * 4) + 0x58));
      cVar1 = FUN_004a6b30();
      if (cVar1 != '\0') {
        pDVar2 = GetDMScriptRoot();
        return *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(pDVar2->submanager->
                                                                     path_pool_holder + 4) + 0x60) +
                                                  0x4c) + zone * 4) + 0x58) + ind * 8);
      }
    }
  }
  return -1;
}


// --- TopologyGetZoneConnectionDistByIndex  @006b7228  body=211  c=0/3 ---
//   callees: FUN_004a6b30, GetDMScriptRoot, _Collection_HighIndex


/* DWS-native: function TopologyGetZoneConnectionDistByIndex(zone, ind: Integer): Integer */

int __stdcall TopologyGetZoneConnectionDistByIndex(int zone,int ind)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar2 = GetDMScriptRoot();
    _Collection_HighIndex
              (*(TCollection_Internal **)
                (*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60) + 0x4c));
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      pDVar2 = GetDMScriptRoot();
      _Collection_HighIndex
                (*(TCollection_Internal **)
                  (*(int *)(*(int *)(*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) +
                                             0x60) + 0x4c) + zone * 4) + 0x58));
      cVar1 = FUN_004a6b30();
      if (cVar1 != '\0') {
        pDVar2 = GetDMScriptRoot();
        return *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(pDVar2->submanager->
                                                                     path_pool_holder + 4) + 0x60) +
                                                  0x4c) + zone * 4) + 0x58) + 4 + ind * 8);
      }
    }
  }
  return -1;
}


// --- TopologyGetZoneConnectionsCountByIndex  @006b70cc  body=135  c=0/3 ---
//   callees: FUN_004a6b30, GetDMScriptRoot, _Collection_HighIndex


/* DWS-native: function TopologyGetZoneConnectionsCountByIndex(zone: Integer): Integer */

int __stdcall TopologyGetZoneConnectionsCountByIndex(int zone)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar2 = GetDMScriptRoot();
    _Collection_HighIndex
              (*(TCollection_Internal **)
                (*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60) + 0x4c));
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      pDVar2 = GetDMScriptRoot();
      iVar3 = _Collection_HighIndex
                        (*(TCollection_Internal **)
                          (*(int *)(*(int *)(*(int *)(*(int *)(pDVar2->submanager->path_pool_holder
                                                              + 4) + 0x60) + 0x4c) + zone * 4) +
                          0x58));
      return iVar3 + 1;
    }
  }
  return 0;
}


// --- TopologyGetZoneExtents  @006b7564  body=190  c=0/3 ---
//   callees: FUN_004a6b30, GetDMScriptRoot, _Collection_HighIndex


/* DWS-native: procedure TopologyGetZoneExtents(zone: Integer; var imin, jmin, imax, jmax: Integer)
    */

void __stdcall TopologyGetZoneExtents(int zone,int *imin,int jmin,int imax,int jmax)

{
  int iVar1;
  char cVar2;
  DMScriptRoot *pDVar3;
  
  pDVar3 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar3->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar3 = GetDMScriptRoot();
    _Collection_HighIndex
              (*(TCollection_Internal **)
                (*(int *)(*(int *)(pDVar3->submanager->path_pool_holder + 4) + 0x60) + 0x4c));
    cVar2 = FUN_004a6b30();
    if (cVar2 != '\0') {
      pDVar3 = GetDMScriptRoot();
      iVar1 = *(int *)(*(int *)(*(int *)(*(int *)(pDVar3->submanager->path_pool_holder + 4) + 0x60)
                               + 0x4c) + zone * 4);
      *imin = *(int *)(iVar1 + 0x38);
      *(undefined4 *)jmin = *(undefined4 *)(iVar1 + 0x40);
      *(undefined4 *)imax = *(undefined4 *)(iVar1 + 0x3c);
      *(undefined4 *)jmax = *(undefined4 *)(iVar1 + 0x44);
      return;
    }
  }
  *imin = -1;
  *(undefined4 *)jmin = 0xffffffff;
  *(undefined4 *)imax = 0xffffffff;
  *(undefined4 *)jmax = 0xffffffff;
  return;
}


// --- TopologyGetZoneIndex  @006b6bf4  body=144  c=0/3 ---
//   callees: FUN_004a6aa0, GetDMScriptRoot, _Topology_GetCellZoneIndex


/* DWS-native: function TopologyGetZoneIndex(x, y: Float): Integer */

int __stdcall TopologyGetZoneIndex(float x,float y)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  int iVar4;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) == 0) {
    iVar4 = -1;
  }
  else {
    pDVar1 = GetDMScriptRoot();
    iVar4 = *(int *)(pDVar1->submanager->path_pool_holder + 4);
    uVar2 = FUN_004a6aa0();
    uVar3 = FUN_004a6aa0();
    iVar4 = _Topology_GetCellZoneIndex(*(undefined4 *)(iVar4 + 0x60),uVar2,uVar3);
  }
  return iVar4;
}


// --- TopologyGetZoneIndexByArrayIndices  @006b6c88  body=92  c=0/2 ---
//   callees: GetDMScriptRoot, _Topology_GetCellZoneIndex


/* DWS-native: function TopologyGetZoneIndexByArrayIndices(i, j: Integer): Integer */

int __stdcall TopologyGetZoneIndexByArrayIndices(int i,int j)

{
  int iVar1;
  DMScriptRoot *pDVar2;
  int unaff_EDI;
  
  pDVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar2 = GetDMScriptRoot();
    iVar1 = *(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60);
    if ((((i < 0) || (*(int *)(iVar1 + 4) <= i)) || (j < 0)) || (*(int *)(iVar1 + 8) <= j)) {
      unaff_EDI = -1;
    }
    else {
      unaff_EDI = _Topology_GetCellZoneIndex(iVar1,i,j);
    }
  }
  return unaff_EDI;
}


// --- TopologyGetZoneNeedPathByIndex  @006b7460  body=129  c=0/3 ---
//   callees: FUN_004a6b30, GetDMScriptRoot, _Collection_HighIndex


/* DWS-native: function TopologyGetZoneNeedPathByIndex(zone: Integer): Boolean */

bool __stdcall TopologyGetZoneNeedPathByIndex(int zone)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar2 = GetDMScriptRoot();
    _Collection_HighIndex
              (*(TCollection_Internal **)
                (*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60) + 0x4c));
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      pDVar2 = GetDMScriptRoot();
      return (bool)*(undefined1 *)
                    (*(int *)(*(int *)(*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) +
                                               0x60) + 0x4c) + zone * 4) + 0x2d);
    }
  }
  return false;
}


// --- TopologyGetZoneNeighbourByIndex  @006b7384  body=217  c=0/3 ---
//   callees: FUN_004a6b30, GetDMScriptRoot, _Collection_HighIndex


/* DWS-native: function TopologyGetZoneNeighbourByIndex(zone, ind: Integer): Integer */

int __stdcall TopologyGetZoneNeighbourByIndex(int zone,int ind)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar2 = GetDMScriptRoot();
    _Collection_HighIndex
              (*(TCollection_Internal **)
                (*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60) + 0x4c));
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      pDVar2 = GetDMScriptRoot();
      _Collection_HighIndex
                (*(TCollection_Internal **)
                  (*(int *)(*(int *)(*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) +
                                             0x60) + 0x4c) + zone * 4) + 0x54));
      cVar1 = FUN_004a6b30();
      if (cVar1 != '\0') {
        pDVar2 = GetDMScriptRoot();
        return *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(pDVar2->submanager->
                                                                     path_pool_holder + 4) + 0x60) +
                                                  0x4c) + zone * 4) + 0x54) + ind * 0x1c);
      }
    }
  }
  return -1;
}


// --- TopologyGetZoneNeighboursCountByIndex  @006b72fc  body=135  c=0/3 ---
//   callees: FUN_004a6b30, GetDMScriptRoot, _Collection_HighIndex


/* DWS-native: function TopologyGetZoneNeighboursCountByIndex(zone: Integer): Integer */

int __stdcall TopologyGetZoneNeighboursCountByIndex(int zone)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar2 = GetDMScriptRoot();
    _Collection_HighIndex
              (*(TCollection_Internal **)
                (*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60) + 0x4c));
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      pDVar2 = GetDMScriptRoot();
      iVar3 = _Collection_HighIndex
                        (*(TCollection_Internal **)
                          (*(int *)(*(int *)(*(int *)(*(int *)(pDVar2->submanager->path_pool_holder
                                                              + 4) + 0x60) + 0x4c) + zone * 4) +
                          0x54));
      return iVar3 + 1;
    }
  }
  return 0;
}


// --- TopologyGetZoneRegionByIndex  @006b7728  body=130  c=0/3 ---
//   callees: FUN_004a6b30, GetDMScriptRoot, _Collection_HighIndex


/* DWS-native: function TopologyGetZoneRegionByIndex(ind: Integer): Integer */

int __stdcall TopologyGetZoneRegionByIndex(int ind)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar2 = GetDMScriptRoot();
    _Collection_HighIndex
              (*(TCollection_Internal **)
                (*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60) + 0x4c));
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      pDVar2 = GetDMScriptRoot();
      return *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4)
                                                + 0x60) + 0x4c) + ind * 4) + 0x4c);
    }
  }
  return -1;
}


// --- TopologyGetZoneSize  @006b67b8  body=44  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function TopologyGetZoneSize: Integer */

int __stdcall TopologyGetZoneSize(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar1 = GetDMScriptRoot();
    return *(int *)(*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) + 0xc);
  }
  return 0;
}


// --- TopologyGetZoneTrackPointCoordsByIndex  @006b6e50  body=236  c=0/3 ---
//   callees: FUN_004a6b30, GetDMScriptRoot, _Collection_HighIndex


/* DWS-native: procedure TopologyGetZoneTrackPointCoordsByIndex(tzind, tpind: Integer; var x, y:
   Float) */

void __stdcall TopologyGetZoneTrackPointCoordsByIndex(int tzind,int tpind,float *x,float y)

{
  int iVar1;
  char cVar2;
  DMScriptRoot *pDVar3;
  
  pDVar3 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar3->submanager->path_pool_holder + 4) + 0x60) == 0) {
    *x = 0.0;
    *(undefined4 *)y = 0;
  }
  else {
    pDVar3 = GetDMScriptRoot();
    iVar1 = *(int *)(*(int *)(pDVar3->submanager->path_pool_holder + 4) + 0x60);
    _Collection_HighIndex(*(TCollection_Internal **)(iVar1 + 0x4c));
    cVar2 = FUN_004a6b30();
    if (cVar2 != '\0') {
      _Collection_HighIndex
                (*(TCollection_Internal **)(*(int *)(*(int *)(iVar1 + 0x4c) + tzind * 4) + 0x5c));
      cVar2 = FUN_004a6b30();
      if (cVar2 != '\0') {
        *x = *(float *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + tzind * 4) + 0x5c) + tpind * 0x10
                       );
        *(undefined4 *)y =
             *(undefined4 *)
              (*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + tzind * 4) + 0x5c) + 4 + tpind * 0x10);
        return;
      }
    }
    *x = 0.0;
    *(undefined4 *)y = 0;
  }
  return;
}


// --- TopologyGetZoneTrackPointsCountByIndex  @006b6dc8  body=135  c=0/3 ---
//   callees: FUN_004a6b30, GetDMScriptRoot, _Collection_HighIndex


/* DWS-native: function TopologyGetZoneTrackPointsCountByIndex(ind: Integer): Integer */

int __stdcall TopologyGetZoneTrackPointsCountByIndex(int ind)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar2 = GetDMScriptRoot();
    _Collection_HighIndex
              (*(TCollection_Internal **)
                (*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60) + 0x4c));
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      pDVar2 = GetDMScriptRoot();
      iVar3 = _Collection_HighIndex
                        (*(TCollection_Internal **)
                          (*(int *)(*(int *)(*(int *)(*(int *)(pDVar2->submanager->path_pool_holder
                                                              + 4) + 0x60) + 0x4c) + ind * 4) + 0x5c
                          ));
      return iVar3 + 1;
    }
  }
  return 0;
}


// --- TopologyGetZoneWeightByIndex  @006b6f3c  body=138  c=0/3 ---
//   callees: FUN_004a6b30, GetDMScriptRoot, _Collection_HighIndex


/* DWS-native: function TopologyGetZoneWeightByIndex(ind: Integer): Float */

float __stdcall TopologyGetZoneWeightByIndex(int ind)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar2 = GetDMScriptRoot();
    _Collection_HighIndex
              (*(TCollection_Internal **)
                (*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60) + 0x4c));
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      pDVar2 = GetDMScriptRoot();
      return *(float *)(*(int *)(*(int *)(*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4
                                                           ) + 0x60) + 0x4c) + ind * 4) + 0x34);
    }
  }
  return 0.0;
}


// --- TopologyGetZonesCount  @006b6ce4  body=50  c=0/2 ---
//   callees: GetDMScriptRoot, _Collection_HighIndex


/* DWS-native: function TopologyGetZonesCount: Integer */

int __stdcall TopologyGetZonesCount(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = _Collection_HighIndex
                      (*(TCollection_Internal **)
                        (*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) + 0x4c)
                      );
    return iVar2 + 1;
  }
  return 0;
}


// --- TopologyGetZonesGraphDist  @006b7b78  body=64  c=0/2 ---
//   callees: FUN_007e34dc, GetDMScriptRoot


/* DWS-native: function TopologyGetZonesGraphDist(stind, endind, maxdist: Integer): Integer */

int __stdcall TopologyGetZonesGraphDist(int stind,int endind,int maxdist)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) == 0) {
    iVar2 = -1;
  }
  else {
    pDVar1 = GetDMScriptRoot();
    iVar2 = FUN_007e34dc(*(undefined4 *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60),
                         stind,endind,maxdist);
  }
  return iVar2;
}


// --- TopologyGetZonesPath  @006b791c  body=221  c=0/4 ---
//   callees: FUN_004a6b30, FUN_007e0854, GetDMScriptRoot, _Collection_HighIndex


/* DWS-native: function TopologyGetZonesPath(stind, endind: Integer): Boolean */

bool __stdcall TopologyGetZonesPath(int stind,int endind)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined1 unaff_BL;
  
  pDVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar2 = GetDMScriptRoot();
    iVar4 = *(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60);
    _Collection_HighIndex(*(TCollection_Internal **)(iVar4 + 0x4c));
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      _Collection_HighIndex(*(TCollection_Internal **)(iVar4 + 0x4c));
      cVar1 = FUN_004a6b30();
      if (cVar1 != '\0') {
        iVar3 = _Collection_HighIndex(*(TCollection_Internal **)(iVar4 + 0x4c));
        if (-1 < iVar3 + -1) {
          iVar5 = 0;
          do {
            *(undefined1 *)(*(int *)(*(int *)(iVar4 + 0x4c) + iVar5 * 4) + 0x2d) = 0;
            iVar5 = iVar5 + 1;
            iVar3 = iVar3 + -1;
          } while (iVar3 != 0);
        }
        *(undefined1 *)(*(int *)(*(int *)(iVar4 + 0x4c) + endind * 4) + 0x2d) = 1;
        FUN_007e0854(iVar4,stind,0);
        iVar4 = _Collection_HighIndex
                          (*(TCollection_Internal **)
                            (*(int *)(*(int *)(iVar4 + 0x4c) + endind * 4) + 0x5c));
        return -1 < iVar4;
      }
    }
    unaff_BL = 0;
  }
  return (bool)unaff_BL;
}


// --- TopologyGetZonesWeightPath  @006b7a7c  body=147  c=0/4 ---
//   callees: FUN_0050fba0, FUN_007e0810, GetDMScriptRoot, _Collection_HighIndex


/* DWS-native: function TopologyGetZonesWeightPath(stind, endind: Integer): Boolean */

bool __stdcall TopologyGetZonesWeightPath(int stind,int endind)

{
  char cVar1;
  undefined1 uVar2;
  DMScriptRoot *pDVar3;
  int iVar4;
  
  pDVar3 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar3->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar3 = GetDMScriptRoot();
    iVar4 = _Collection_HighIndex
                      (*(TCollection_Internal **)
                        (*(int *)(*(int *)(pDVar3->submanager->path_pool_holder + 4) + 0x60) + 0x4c)
                      );
    cVar1 = FUN_0050fba0(stind,0,iVar4);
    if (cVar1 != '\0') {
      pDVar3 = GetDMScriptRoot();
      iVar4 = _Collection_HighIndex
                        (*(TCollection_Internal **)
                          (*(int *)(*(int *)(pDVar3->submanager->path_pool_holder + 4) + 0x60) +
                          0x4c));
      cVar1 = FUN_0050fba0(endind,0,iVar4);
      if (cVar1 != '\0') {
        pDVar3 = GetDMScriptRoot();
        uVar2 = FUN_007e0810(*(undefined4 *)
                              (*(int *)(pDVar3->submanager->path_pool_holder + 4) + 0x60),stind,
                             endind);
        return (bool)uVar2;
      }
    }
  }
  return false;
}


// --- TopologyLoadFromFile  @006b7c7c  body=52  c=0/2 ---
//   callees: FUN_007e3c94, GetDMScriptRoot


/* DWS-native: procedure TopologyLoadFromFile(const filename: String) */

void __stdcall TopologyLoadFromFile(char *filename)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar1 = GetDMScriptRoot();
    FUN_007e3c94(*(undefined4 *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60),filename
                );
  }
  return;
}


// --- TopologyRecalcAllQuadTrees  @006b669c  body=55  c=0/2 ---
//   callees: FUN_007d9bf4, GetDMScriptRoot


/* DWS-native: procedure TopologyRecalcAllQuadTrees */

void __stdcall TopologyRecalcAllQuadTrees(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)(pDVar1->submanager->path_pool_holder + 4) != 0) {
    pDVar1 = GetDMScriptRoot();
    *(undefined1 *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x65) = 1;
    pDVar1 = GetDMScriptRoot();
    FUN_007d9bf4(*(undefined4 *)(pDVar1->submanager->path_pool_holder + 4));
  }
  return;
}


// --- TopologySaveToFile  @006b7c48  body=52  c=0/2 ---
//   callees: FUN_007e3920, GetDMScriptRoot


/* DWS-native: procedure TopologySaveToFile(const filename: String) */

void __stdcall TopologySaveToFile(char *filename)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar1 = GetDMScriptRoot();
    FUN_007e3920(*(undefined4 *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60),filename
                );
  }
  return;
}


// --- TopologySetBufferSize  @006b6b60  body=52  c=0/2 ---
//   callees: FUN_007db120, GetDMScriptRoot


/* DWS-native: procedure TopologySetBufferSize(val: Integer) */

void __stdcall TopologySetBufferSize(int val)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar1 = GetDMScriptRoot();
    FUN_007db120(*(undefined4 *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60),val);
  }
  return;
}


// --- TopologySetConnectionRadius  @006b6bc0  body=52  c=0/2 ---
//   callees: FUN_007db17c, GetDMScriptRoot


/* DWS-native: procedure TopologySetConnectionRadius(val: Integer) */

void __stdcall TopologySetConnectionRadius(int val)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar1 = GetDMScriptRoot();
    FUN_007db17c(*(undefined4 *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60),val);
  }
  return;
}


// --- TopologySetMaxZoneSize  @006b6844  body=50  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure TopologySetMaxZoneSize(val: Integer) */

void __stdcall TopologySetMaxZoneSize(int val)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar1 = GetDMScriptRoot();
    *(int *)(*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) + 0x10) = val;
  }
  return;
}


// --- TopologySetPathPriority  @006b69d0  body=52  c=0/2 ---
//   callees: FUN_007db0f8, GetDMScriptRoot


/* DWS-native: procedure TopologySetPathPriority(val: Integer) */

void __stdcall TopologySetPathPriority(int val)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar1 = GetDMScriptRoot();
    FUN_007db0f8(*(undefined4 *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60),val);
  }
  return;
}


// --- TopologySetPathQuadTree  @006b690c  body=50  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure TopologySetPathQuadTree(val: Integer) */

void __stdcall TopologySetPathQuadTree(int val)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar1 = GetDMScriptRoot();
    *(int *)(*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) + 0x24) = val;
  }
  return;
}


// --- TopologySetPosSearchRadius  @006b6a34  body=50  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure TopologySetPosSearchRadius(val: Integer) */

void __stdcall TopologySetPosSearchRadius(int val)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar1 = GetDMScriptRoot();
    *(int *)(*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) + 0x28) = val;
  }
  return;
}


// --- TopologySetTopologyPriority  @006b696c  body=52  c=0/2 ---
//   callees: FUN_007db0d0, GetDMScriptRoot


/* DWS-native: procedure TopologySetTopologyPriority(val: Integer) */

void __stdcall TopologySetTopologyPriority(int val)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar1 = GetDMScriptRoot();
    FUN_007db0d0(*(undefined4 *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60),val);
  }
  return;
}


// --- TopologySetTopologyQuadTree  @006b68a8  body=50  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure TopologySetTopologyQuadTree(val: Integer) */

void __stdcall TopologySetTopologyQuadTree(int val)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar1 = GetDMScriptRoot();
    *(int *)(*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) + 0x20) = val;
  }
  return;
}


// --- TopologySetZoneCheckedByIndex  @006b76a8  body=128  c=0/3 ---
//   callees: FUN_004a6b30, GetDMScriptRoot, _Collection_HighIndex


/* DWS-native: procedure TopologySetZoneCheckedByIndex(ind: Integer; val: Boolean) */

void __stdcall TopologySetZoneCheckedByIndex(int ind,bool val)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar2 = GetDMScriptRoot();
    _Collection_HighIndex
              (*(TCollection_Internal **)
                (*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60) + 0x4c));
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      pDVar2 = GetDMScriptRoot();
      *(bool *)(*(int *)(*(int *)(*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60
                                          ) + 0x4c) + ind * 4) + 0x2f) = val;
    }
  }
  return;
}


// --- TopologySetZoneNeedPathByIndex  @006b74e4  body=128  c=0/3 ---
//   callees: FUN_004a6b30, GetDMScriptRoot, _Collection_HighIndex


/* DWS-native: procedure TopologySetZoneNeedPathByIndex(zone: Integer; needpath: Boolean) */

void __stdcall TopologySetZoneNeedPathByIndex(int zone,bool needpath)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar2 = GetDMScriptRoot();
    _Collection_HighIndex
              (*(TCollection_Internal **)
                (*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60) + 0x4c));
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      pDVar2 = GetDMScriptRoot();
      *(bool *)(*(int *)(*(int *)(*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60
                                          ) + 0x4c) + zone * 4) + 0x2d) = needpath;
    }
  }
  return;
}


// --- TopologySetZoneRegionByIndex  @006b77ac  body=128  c=0/3 ---
//   callees: FUN_004a6b30, GetDMScriptRoot, _Collection_HighIndex


/* DWS-native: procedure TopologySetZoneRegionByIndex(ind: Integer; val: Integer) */

void __stdcall TopologySetZoneRegionByIndex(int ind,int val)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar2 = GetDMScriptRoot();
    _Collection_HighIndex
              (*(TCollection_Internal **)
                (*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60) + 0x4c));
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      pDVar2 = GetDMScriptRoot();
      *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60)
                                + 0x4c) + ind * 4) + 0x4c) = val;
    }
  }
  return;
}


// --- TopologySetZoneSize  @006b67e4  body=50  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure TopologySetZoneSize(val: Integer) */

void __stdcall TopologySetZoneSize(int val)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar1 = GetDMScriptRoot();
    *(int *)(*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) + 0xc) = val;
  }
  return;
}


// --- TopologySetZoneWeightByIndex  @006b6fc8  body=128  c=0/3 ---
//   callees: FUN_004a6b30, GetDMScriptRoot, _Collection_HighIndex


/* DWS-native: procedure TopologySetZoneWeightByIndex(ind: Integer; val: Float) */

void __stdcall TopologySetZoneWeightByIndex(int ind,float val)

{
  char cVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60) != 0) {
    pDVar2 = GetDMScriptRoot();
    _Collection_HighIndex
              (*(TCollection_Internal **)
                (*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) + 0x60) + 0x4c));
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      pDVar2 = GetDMScriptRoot();
      *(float *)(*(int *)(*(int *)(*(int *)(*(int *)(pDVar2->submanager->path_pool_holder + 4) +
                                           0x60) + 0x4c) + ind * 4) + 0x34) = val;
    }
  }
  return;
}


// --- TopologyUpdate  @006b66d4  body=224  c=0/3 ---
//   callees: FUN_004a6aa0, GetDMScriptRoot, _Topology_UpdateRect


/* DWS-native: procedure TopologyUpdate(minx, miny, maxx, maxy: Float) */

void __stdcall TopologyUpdate(float minx,float miny,float maxx,float maxy)

{
  DMScriptRoot *pDVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60) != 0) {
    GetDMScriptRoot();
    uVar2 = FUN_004a6aa0();
    uVar3 = FUN_004a6aa0();
    uVar4 = FUN_004a6aa0();
    uVar5 = FUN_004a6aa0();
    pDVar1 = GetDMScriptRoot();
    _Topology_UpdateRect
              (*(undefined4 *)(*(int *)(pDVar1->submanager->path_pool_holder + 4) + 0x60),uVar2,
               uVar3,uVar5,uVar4);
  }
  return;
}


