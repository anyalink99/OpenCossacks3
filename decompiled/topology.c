// =============================================================== //
// Bucket: topology
// Functions: 62
// =============================================================== //
//
// Table of contents:
//   IsTopologyExist                                              @ 006b64a8  body=22, callers=0
//   TopologyAddPathGameObjectByHandle                            @ 006b64c0  body=72, callers=0
//   TopologyAddPathGroupByHandle                                 @ 006b6534  body=72, callers=0
//   TopologyBuild                                                @ 006b6670  body=43, callers=0
//   TopologyClearPathGameObjects                                 @ 006b6508  body=43, callers=0
//   TopologyClearPathGroups                                      @ 006b657c  body=43, callers=0
//   TopologyCreate                                               @ 006b6460  body=71, callers=0
//   TopologyGetBufferSize                                        @ 006b6b34  body=44, callers=0
//   TopologyGetBypassMap                                         @ 006b6a68  body=119, callers=0
//   TopologyGetConnectionRadius                                  @ 006b6b94  body=44, callers=0
//   TopologyGetDistValue                                         @ 006b7884  body=146, callers=0
//   TopologyGetMaxZoneSize                                       @ 006b6818  body=44, callers=0
//   TopologyGetPath                                              @ 006b65a8  body=43, callers=0
//   TopologyGetPathAroundCollision                               @ 006b7bb8  body=127, callers=0
//   TopologyGetPathDistance                                      @ 006b6ae0  body=82, callers=0
//   TopologyGetPathExt                                           @ 006b65d4  body=144, callers=0
//   TopologyGetPathPriority                                      @ 006b69a0  body=45, callers=0
//   TopologyGetPathQuadTree                                      @ 006b68dc  body=45, callers=0
//   TopologyGetPathToZone                                        @ 006b79fc  body=125, callers=0
//   TopologyGetPosSearchRadius                                   @ 006b6a04  body=45, callers=0
//   TopologyGetPositionInRegion                                  @ 006b782c  body=85, callers=0
//   TopologyGetTopologyPriority                                  @ 006b6940  body=44, callers=0
//   TopologyGetTopologyQuadTree                                  @ 006b6878  body=45, callers=0
//   TopologyGetWeightPathFromZone                                @ 006b7b10  body=104, callers=0
//   TopologyGetZoneBufferByIndex                                 @ 006b7048  body=129, callers=0
//   TopologyGetZoneCenterByIndex                                 @ 006b6d18  body=175, callers=0
//   TopologyGetZoneCheckedByIndex                                @ 006b7624  body=129, callers=0
//   TopologyGetZoneConnectionByIndex                             @ 006b7154  body=210, callers=0
//   TopologyGetZoneConnectionDistByIndex                         @ 006b7228  body=211, callers=0
//   TopologyGetZoneConnectionsCountByIndex                       @ 006b70cc  body=135, callers=0
//   TopologyGetZoneExtents                                       @ 006b7564  body=190, callers=0
//   TopologyGetZoneIndex                                         @ 006b6bf4  body=144, callers=0
//   TopologyGetZoneIndexByArrayIndices                           @ 006b6c88  body=92, callers=0
//   TopologyGetZoneNeedPathByIndex                               @ 006b7460  body=129, callers=0
//   TopologyGetZoneNeighbourByIndex                              @ 006b7384  body=217, callers=0
//   TopologyGetZoneNeighboursCountByIndex                        @ 006b72fc  body=135, callers=0
//   TopologyGetZoneRegionByIndex                                 @ 006b7728  body=130, callers=0
//   TopologyGetZoneSize                                          @ 006b67b8  body=44, callers=0
//   TopologyGetZoneTrackPointCoordsByIndex                       @ 006b6e50  body=236, callers=0
//   TopologyGetZoneTrackPointsCountByIndex                       @ 006b6dc8  body=135, callers=0
//   TopologyGetZoneWeightByIndex                                 @ 006b6f3c  body=138, callers=0
//   TopologyGetZonesCount                                        @ 006b6ce4  body=50, callers=0
//   TopologyGetZonesGraphDist                                    @ 006b7b78  body=64, callers=0
//   TopologyGetZonesPath                                         @ 006b791c  body=221, callers=0
//   TopologyGetZonesWeightPath                                   @ 006b7a7c  body=147, callers=0
//   TopologyLoadFromFile                                         @ 006b7c7c  body=52, callers=0
//   TopologyRecalcAllQuadTrees                                   @ 006b669c  body=55, callers=0
//   TopologySaveToFile                                           @ 006b7c48  body=52, callers=0
//   TopologySetBufferSize                                        @ 006b6b60  body=52, callers=0
//   TopologySetConnectionRadius                                  @ 006b6bc0  body=52, callers=0
//   TopologySetMaxZoneSize                                       @ 006b6844  body=50, callers=0
//   TopologySetPathPriority                                      @ 006b69d0  body=52, callers=0
//   TopologySetPathQuadTree                                      @ 006b690c  body=50, callers=0
//   TopologySetPosSearchRadius                                   @ 006b6a34  body=50, callers=0
//   TopologySetTopologyPriority                                  @ 006b696c  body=52, callers=0
//   TopologySetTopologyQuadTree                                  @ 006b68a8  body=50, callers=0
//   TopologySetZoneCheckedByIndex                                @ 006b76a8  body=128, callers=0
//   TopologySetZoneNeedPathByIndex                               @ 006b74e4  body=128, callers=0
//   TopologySetZoneRegionByIndex                                 @ 006b77ac  body=128, callers=0
//   TopologySetZoneSize                                          @ 006b67e4  body=50, callers=0
//   TopologySetZoneWeightByIndex                                 @ 006b6fc8  body=128, callers=0
//   TopologyUpdate                                               @ 006b66d4  body=224, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006b64a8
// name:      IsTopologyExist
// signature: DWS-native: function IsTopologyExist: Boolean
// body_size: 22
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function IsTopologyExist: Boolean */

bool __stdcall IsTopologyExist(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) != 0;
}


// ====================================================================== //
// addr:      006b64c0
// name:      TopologyAddPathGameObjectByHandle
// signature: DWS-native: procedure TopologyAddPathGameObjectByHandle(gohandle: Integer)
// body_size: 72
// callers (0): (none)
// callees (3): FUN_00706090, FUN_007dc60c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TopologyAddPathGameObjectByHandle(gohandle: Integer) */

void __stdcall TopologyAddPathGameObjectByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    iVar3 = GetDMScriptRoot();
    if (*(int *)(*(int *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
      iVar3 = GetDMScriptRoot();
      FUN_007dc60c(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x5c) + 4) + 0x60),
                   iVar2);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006b6534
// name:      TopologyAddPathGroupByHandle
// signature: DWS-native: procedure TopologyAddPathGroupByHandle(grhandle: Integer)
// body_size: 72
// callers (0): (none)
// callees (3): FUN_007060d8, FUN_007dc63c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TopologyAddPathGroupByHandle(grhandle: Integer) */

void __stdcall TopologyAddPathGroupByHandle(int grhandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    iVar3 = GetDMScriptRoot();
    if (*(int *)(*(int *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
      iVar3 = GetDMScriptRoot();
      FUN_007dc63c(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x5c) + 4) + 0x60),
                   iVar2);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006b6670
// name:      TopologyBuild
// signature: DWS-native: procedure TopologyBuild
// body_size: 43
// callers (0): (none)
// callees (2): FUN_007dcbc0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TopologyBuild */

void __stdcall TopologyBuild(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar1 = GetDMScriptRoot();
    FUN_007dcbc0(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60));
  }
  return;
}


// ====================================================================== //
// addr:      006b6508
// name:      TopologyClearPathGameObjects
// signature: DWS-native: procedure TopologyClearPathGameObjects
// body_size: 43
// callers (0): (none)
// callees (2): FUN_007dc630, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TopologyClearPathGameObjects */

void __stdcall TopologyClearPathGameObjects(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar1 = GetDMScriptRoot();
    FUN_007dc630(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60));
  }
  return;
}


// ====================================================================== //
// addr:      006b657c
// name:      TopologyClearPathGroups
// signature: DWS-native: procedure TopologyClearPathGroups
// body_size: 43
// callers (0): (none)
// callees (2): FUN_007dc660, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TopologyClearPathGroups */

void __stdcall TopologyClearPathGroups(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar1 = GetDMScriptRoot();
    FUN_007dc660(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60));
  }
  return;
}


// ====================================================================== //
// addr:      006b6460
// name:      TopologyCreate
// signature: DWS-native: procedure TopologyCreate
// body_size: 71
// callers (0): (none)
// callees (2): FUN_007dad44, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TopologyCreate */

void __stdcall TopologyCreate(void)

{
  int iVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = *(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4);
    uVar3 = *(undefined4 *)(iVar1 + 4);
    uVar4 = *(undefined4 *)(iVar1 + 8);
    iVar2 = GetDMScriptRoot();
    uVar3 = FUN_007dad44(&DAT_007d9f8c,1,
                         *(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4),uVar4,uVar3);
    *(undefined4 *)(iVar1 + 0x60) = uVar3;
  }
  return;
}


// ====================================================================== //
// addr:      006b6b34
// name:      TopologyGetBufferSize
// signature: DWS-native: function TopologyGetBufferSize: Integer
// body_size: 44
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function TopologyGetBufferSize: Integer */

int __stdcall TopologyGetBufferSize(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar1 = GetDMScriptRoot();
    return *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) + 0x2c);
  }
  return 0;
}


// ====================================================================== //
// addr:      006b6a68
// name:      TopologyGetBypassMap
// signature: DWS-native: procedure TopologyGetBypassMap(i, j: Integer; var index, val: Integer)
// body_size: 119
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TopologyGetBypassMap(i, j: Integer; var index, val: Integer) */

void __stdcall TopologyGetBypassMap(int i,int j,int *index,int val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) == 0) {
    *index = -1;
    *(undefined4 *)val = 0xffffffff;
  }
  else {
    iVar1 = GetDMScriptRoot();
    *index = *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) +
                                                         4) + 0x60) + 0x50) + i * 4) + j * 8);
    iVar1 = GetDMScriptRoot();
    *(undefined4 *)val =
         *(undefined4 *)
          (*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60)
                            + 0x50) + i * 4) + 4 + j * 8);
  }
  return;
}


// ====================================================================== //
// addr:      006b6b94
// name:      TopologyGetConnectionRadius
// signature: DWS-native: function TopologyGetConnectionRadius: Integer
// body_size: 44
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function TopologyGetConnectionRadius: Integer */

int __stdcall TopologyGetConnectionRadius(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar1 = GetDMScriptRoot();
    return *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) + 0x30);
  }
  return 0;
}


// ====================================================================== //
// addr:      006b7884
// name:      TopologyGetDistValue
// signature: DWS-native: function TopologyGetDistValue(x, y: Float): Integer
// body_size: 146
// callers (0): (none)
// callees (3): FUN_004a6aa0, FUN_007db03c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function TopologyGetDistValue(x, y: Float): Integer */

int __stdcall TopologyGetDistValue(float x,float y)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) == 0) {
    iVar2 = -1;
  }
  else {
    iVar2 = GetDMScriptRoot();
    uVar1 = *(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60);
    uVar3 = FUN_004a6aa0();
    uVar4 = FUN_004a6aa0();
    iVar2 = FUN_007db03c(uVar1,uVar3,uVar4);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006b6818
// name:      TopologyGetMaxZoneSize
// signature: DWS-native: function TopologyGetMaxZoneSize: Integer
// body_size: 44
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function TopologyGetMaxZoneSize: Integer */

int __stdcall TopologyGetMaxZoneSize(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar1 = GetDMScriptRoot();
    return *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) + 0x10);
  }
  return 0;
}


// ====================================================================== //
// addr:      006b65a8
// name:      TopologyGetPath
// signature: DWS-native: procedure TopologyGetPath
// body_size: 43
// callers (0): (none)
// callees (2): FUN_007e0d7c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TopologyGetPath */

void __stdcall TopologyGetPath(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar1 = GetDMScriptRoot();
    FUN_007e0d7c(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60));
  }
  return;
}


// ====================================================================== //
// addr:      006b7bb8
// name:      TopologyGetPathAroundCollision
// signature: DWS-native: procedure TopologyGetPathAroundCollision(xStart, yStart, xEnd, yEnd: Float)
// body_size: 127
// callers (0): (none)
// callees (3): FUN_00406e7c, FUN_007dfe14, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TopologyGetPathAroundCollision(xStart, yStart, xEnd, yEnd: Float) */

void __stdcall TopologyGetPathAroundCollision(float xStart,float yStart,float xEnd,float yEnd)

{
  undefined4 uVar1;
  undefined1 *puVar2;
  int iVar3;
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
  iVar3 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar3 = GetDMScriptRoot();
    iVar3 = *(int *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x5c) + 4);
    uVar1 = *(undefined4 *)(*(int *)(iVar3 + 0x54) + 0x14);
    *(undefined4 *)(*(int *)(iVar3 + 0x54) + 0x14) = *(undefined4 *)(*(int *)(iVar3 + 0x60) + 0x1c);
    FUN_007dfe14(*(undefined4 *)(iVar3 + 0x60),&local_8);
    *(undefined4 *)(*(int *)(iVar3 + 0x54) + 0x14) = uVar1;
  }
  puVar2 = puStack_14;
  *in_FS_OFFSET = uStack_1c;
  puStack_14 = &LAB_006b7c3e;
  puStack_18 = (undefined1 *)0x6b7c36;
  FUN_00406e7c(&local_8,&DAT_007d9d04,puVar2);
  return;
}


// ====================================================================== //
// addr:      006b6ae0
// name:      TopologyGetPathDistance
// signature: DWS-native: function TopologyGetPathDistance(stx, sty, endx, endy: Float; birregular: Boolean): Float
// body_size: 82
// callers (0): (none)
// callees (2): FUN_007e3680, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function TopologyGetPathDistance(stx, sty, endx, endy: Float; birregular: Boolean):
   Float */

float __stdcall TopologyGetPathDistance(float stx,float sty,float endx,float endy,bool birregular)

{
  int iVar1;
  float fVar2;
  
  iVar1 = GetDMScriptRoot();
  fVar2 = *(float *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4);
  if (*(int *)((int)fVar2 + 0x60) != 0) {
    iVar1 = GetDMScriptRoot();
    fVar2 = (float)FUN_007e3680(*(undefined4 *)
                                 (*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60),
                                birregular);
  }
  return fVar2;
}


// ====================================================================== //
// addr:      006b65d4
// name:      TopologyGetPathExt
// signature: DWS-native: procedure TopologyGetPathExt(quadtree, prior: Integer; tpo: String)
// body_size: 144
// callers (0): (none)
// callees (6): FUN_00405400, FUN_004058b0, FUN_007db0c0, FUN_007e0d8c, FUN_00895358, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TopologyGetPathExt(quadtree, prior: Integer; tpo: String) */

void __stdcall TopologyGetPathExt(int quadtree,int prior,char *tpo)

{
  undefined1 *puVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x6b65e0;
  FUN_004058b0(tpo);
  puStack_10 = &LAB_006b6664;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar2 = GetDMScriptRoot();
    iVar2 = FUN_007db0c0(*(undefined4 *)
                          (*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60));
    uVar3 = FUN_00895358(PTR_PTR_008fbde0,7,tpo,*(undefined1 *)(iVar2 + 0x28));
    iVar2 = GetDMScriptRoot();
    FUN_007e0d8c(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60),
                 quadtree,prior,uVar3);
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006b666b;
  puStack_10 = (undefined1 *)0x6b6663;
  FUN_00405400(&tpo,uStack_14,puVar1);
  return;
}


// ====================================================================== //
// addr:      006b69a0
// name:      TopologyGetPathPriority
// signature: DWS-native: function TopologyGetPathPriority: Integer
// body_size: 45
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function TopologyGetPathPriority: Integer */

int __stdcall TopologyGetPathPriority(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar1 = GetDMScriptRoot();
    return *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) + 0x1c);
  }
  return -1;
}


// ====================================================================== //
// addr:      006b68dc
// name:      TopologyGetPathQuadTree
// signature: DWS-native: function TopologyGetPathQuadTree: Integer
// body_size: 45
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function TopologyGetPathQuadTree: Integer */

int __stdcall TopologyGetPathQuadTree(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar1 = GetDMScriptRoot();
    return *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) + 0x24);
  }
  return -1;
}


// ====================================================================== //
// addr:      006b79fc
// name:      TopologyGetPathToZone
// signature: DWS-native: procedure TopologyGetPathToZone(zone: Integer)
// body_size: 125
// callers (0): (none)
// callees (4): FUN_00406b7c, FUN_004a6b30, FUN_007e0854, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TopologyGetPathToZone(zone: Integer) */

void __stdcall TopologyGetPathToZone(int zone)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar2 = GetDMScriptRoot();
    FUN_00406b7c(*(undefined4 *)
                  (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) + 0x4c));
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      iVar2 = GetDMScriptRoot();
      FUN_007e0854(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60),
                   zone,0);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006b6a04
// name:      TopologyGetPosSearchRadius
// signature: DWS-native: function TopologyGetPosSearchRadius: Integer
// body_size: 45
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function TopologyGetPosSearchRadius: Integer */

int __stdcall TopologyGetPosSearchRadius(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar1 = GetDMScriptRoot();
    return *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) + 0x28);
  }
  return -1;
}


// ====================================================================== //
// addr:      006b782c
// name:      TopologyGetPositionInRegion
// signature: DWS-native: function TopologyGetPositionInRegion(x, y : Float; region, rad : Integer; var resX, resY : Float) : Boolean
// body_size: 85
// callers (0): (none)
// callees (2): FUN_007dc8e0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function TopologyGetPositionInRegion(x, y : Float; region, rad : Integer; var resX,
   resY : Float) : Boolean */

bool __stdcall
TopologyGetPositionInRegion(float x,float y,int region,int rad,float *resX,float resY)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) == 0) {
    uVar1 = 0;
    *resX = 0.0;
    *(undefined4 *)resY = 0;
  }
  else {
    iVar2 = GetDMScriptRoot();
    uVar1 = FUN_007dc8e0(*(undefined4 *)
                          (*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60),region,rad,
                         resY,resX,y,x);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006b6940
// name:      TopologyGetTopologyPriority
// signature: DWS-native: function TopologyGetTopologyPriority: Integer
// body_size: 44
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function TopologyGetTopologyPriority: Integer */

int __stdcall TopologyGetTopologyPriority(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar1 = GetDMScriptRoot();
    return *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) + 0x18);
  }
  return 0;
}


// ====================================================================== //
// addr:      006b6878
// name:      TopologyGetTopologyQuadTree
// signature: DWS-native: function TopologyGetTopologyQuadTree: Integer
// body_size: 45
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function TopologyGetTopologyQuadTree: Integer */

int __stdcall TopologyGetTopologyQuadTree(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar1 = GetDMScriptRoot();
    return *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) + 0x20);
  }
  return -1;
}


// ====================================================================== //
// addr:      006b7b10
// name:      TopologyGetWeightPathFromZone
// signature: DWS-native: function TopologyGetWeightPathFromZone(zone: Integer; onlyNearest: Boolean): Integer
// body_size: 104
// callers (0): (none)
// callees (4): FUN_00406b7c, FUN_0050fba0, FUN_007e04c4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function TopologyGetWeightPathFromZone(zone: Integer; onlyNearest: Boolean): Integer
    */

int __stdcall TopologyGetWeightPathFromZone(int zone,bool onlyNearest)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar2 = GetDMScriptRoot();
    uVar3 = FUN_00406b7c(*(undefined4 *)
                          (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) +
                          0x4c));
    cVar1 = FUN_0050fba0(zone,0,uVar3);
    if (cVar1 != '\0') {
      iVar2 = GetDMScriptRoot();
      iVar2 = FUN_007e04c4(*(undefined4 *)
                            (*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60),zone,
                           onlyNearest);
      return iVar2;
    }
  }
  return -1;
}


// ====================================================================== //
// addr:      006b7048
// name:      TopologyGetZoneBufferByIndex
// signature: DWS-native: function TopologyGetZoneBufferByIndex(ind: Integer): Pointer
// body_size: 129
// callers (0): (none)
// callees (3): FUN_00406b7c, FUN_004a6b30, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function TopologyGetZoneBufferByIndex(ind: Integer): Pointer */

undefined * __stdcall TopologyGetZoneBufferByIndex(int ind)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar2 = GetDMScriptRoot();
    FUN_00406b7c(*(undefined4 *)
                  (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) + 0x4c));
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      iVar2 = GetDMScriptRoot();
      return *(undefined **)
              (*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) +
                                         0x60) + 0x4c) + ind * 4) + 0x48);
    }
  }
  return (undefined *)0x0;
}


// ====================================================================== //
// addr:      006b6d18
// name:      TopologyGetZoneCenterByIndex
// signature: DWS-native: procedure TopologyGetZoneCenterByIndex(ind: Integer; var x, y: Float)
// body_size: 175
// callers (0): (none)
// callees (3): FUN_00406b7c, FUN_004a6b30, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TopologyGetZoneCenterByIndex(ind: Integer; var x, y: Float) */

void __stdcall TopologyGetZoneCenterByIndex(int ind,float *x,float y)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar2 = GetDMScriptRoot();
    FUN_00406b7c(*(undefined4 *)
                  (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) + 0x4c));
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      iVar2 = GetDMScriptRoot();
      *x = *(float *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) +
                                                         4) + 0x60) + 0x4c) + ind * 4) + 0x14);
      iVar2 = GetDMScriptRoot();
      *(undefined4 *)y =
           *(undefined4 *)
            (*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60
                                       ) + 0x4c) + ind * 4) + 0x18);
      return;
    }
  }
  *x = 0.0;
  *(undefined4 *)y = 0;
  return;
}


// ====================================================================== //
// addr:      006b7624
// name:      TopologyGetZoneCheckedByIndex
// signature: DWS-native: function TopologyGetZoneCheckedByIndex(ind: Integer): Boolean
// body_size: 129
// callers (0): (none)
// callees (3): FUN_00406b7c, FUN_004a6b30, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function TopologyGetZoneCheckedByIndex(ind: Integer): Boolean */

bool __stdcall TopologyGetZoneCheckedByIndex(int ind)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar2 = GetDMScriptRoot();
    FUN_00406b7c(*(undefined4 *)
                  (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) + 0x4c));
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      iVar2 = GetDMScriptRoot();
      return (bool)*(undefined1 *)
                    (*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4
                                                        ) + 0x60) + 0x4c) + ind * 4) + 0x2f);
    }
  }
  return false;
}


// ====================================================================== //
// addr:      006b7154
// name:      TopologyGetZoneConnectionByIndex
// signature: DWS-native: function TopologyGetZoneConnectionByIndex(zone, ind: Integer): Integer
// body_size: 210
// callers (0): (none)
// callees (3): FUN_00406b7c, FUN_004a6b30, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function TopologyGetZoneConnectionByIndex(zone, ind: Integer): Integer */

int __stdcall TopologyGetZoneConnectionByIndex(int zone,int ind)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar2 = GetDMScriptRoot();
    FUN_00406b7c(*(undefined4 *)
                  (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) + 0x4c));
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      iVar2 = GetDMScriptRoot();
      FUN_00406b7c(*(undefined4 *)
                    (*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4
                                                        ) + 0x60) + 0x4c) + zone * 4) + 0x58));
      cVar1 = FUN_004a6b30();
      if (cVar1 != '\0') {
        iVar2 = GetDMScriptRoot();
        return *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c)
                                                                             + 0x5c) + 4) + 0x60) +
                                                  0x4c) + zone * 4) + 0x58) + ind * 8);
      }
    }
  }
  return -1;
}


// ====================================================================== //
// addr:      006b7228
// name:      TopologyGetZoneConnectionDistByIndex
// signature: DWS-native: function TopologyGetZoneConnectionDistByIndex(zone, ind: Integer): Integer
// body_size: 211
// callers (0): (none)
// callees (3): FUN_00406b7c, FUN_004a6b30, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function TopologyGetZoneConnectionDistByIndex(zone, ind: Integer): Integer */

int __stdcall TopologyGetZoneConnectionDistByIndex(int zone,int ind)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar2 = GetDMScriptRoot();
    FUN_00406b7c(*(undefined4 *)
                  (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) + 0x4c));
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      iVar2 = GetDMScriptRoot();
      FUN_00406b7c(*(undefined4 *)
                    (*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4
                                                        ) + 0x60) + 0x4c) + zone * 4) + 0x58));
      cVar1 = FUN_004a6b30();
      if (cVar1 != '\0') {
        iVar2 = GetDMScriptRoot();
        return *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c)
                                                                             + 0x5c) + 4) + 0x60) +
                                                  0x4c) + zone * 4) + 0x58) + 4 + ind * 8);
      }
    }
  }
  return -1;
}


// ====================================================================== //
// addr:      006b70cc
// name:      TopologyGetZoneConnectionsCountByIndex
// signature: DWS-native: function TopologyGetZoneConnectionsCountByIndex(zone: Integer): Integer
// body_size: 135
// callers (0): (none)
// callees (3): FUN_00406b7c, FUN_004a6b30, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function TopologyGetZoneConnectionsCountByIndex(zone: Integer): Integer */

int __stdcall TopologyGetZoneConnectionsCountByIndex(int zone)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar2 = GetDMScriptRoot();
    FUN_00406b7c(*(undefined4 *)
                  (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) + 0x4c));
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      iVar2 = GetDMScriptRoot();
      iVar2 = FUN_00406b7c(*(undefined4 *)
                            (*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) +
                                                                         0x5c) + 4) + 0x60) + 0x4c)
                                     + zone * 4) + 0x58));
      return iVar2 + 1;
    }
  }
  return 0;
}


// ====================================================================== //
// addr:      006b7564
// name:      TopologyGetZoneExtents
// signature: DWS-native: procedure TopologyGetZoneExtents(zone: Integer; var imin, jmin, imax, jmax: Integer)
// body_size: 190
// callers (0): (none)
// callees (3): FUN_00406b7c, FUN_004a6b30, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TopologyGetZoneExtents(zone: Integer; var imin, jmin, imax, jmax: Integer)
    */

void __stdcall TopologyGetZoneExtents(int zone,int *imin,int jmin,int imax,int jmax)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar2 = GetDMScriptRoot();
    FUN_00406b7c(*(undefined4 *)
                  (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) + 0x4c));
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      iVar2 = GetDMScriptRoot();
      iVar2 = *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) +
                                        0x60) + 0x4c) + zone * 4);
      *imin = *(int *)(iVar2 + 0x38);
      *(undefined4 *)jmin = *(undefined4 *)(iVar2 + 0x40);
      *(undefined4 *)imax = *(undefined4 *)(iVar2 + 0x3c);
      *(undefined4 *)jmax = *(undefined4 *)(iVar2 + 0x44);
      return;
    }
  }
  *imin = -1;
  *(undefined4 *)jmin = 0xffffffff;
  *(undefined4 *)imax = 0xffffffff;
  *(undefined4 *)jmax = 0xffffffff;
  return;
}


// ====================================================================== //
// addr:      006b6bf4
// name:      TopologyGetZoneIndex
// signature: DWS-native: function TopologyGetZoneIndex(x, y: Float): Integer
// body_size: 144
// callers (0): (none)
// callees (3): FUN_004a6aa0, FUN_007dafb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function TopologyGetZoneIndex(x, y: Float): Integer */

int __stdcall TopologyGetZoneIndex(float x,float y)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) == 0) {
    iVar1 = -1;
  }
  else {
    iVar1 = GetDMScriptRoot();
    iVar1 = *(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4);
    uVar2 = FUN_004a6aa0();
    uVar3 = FUN_004a6aa0();
    iVar1 = FUN_007dafb8(*(undefined4 *)(iVar1 + 0x60),uVar2,uVar3);
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006b6c88
// name:      TopologyGetZoneIndexByArrayIndices
// signature: DWS-native: function TopologyGetZoneIndexByArrayIndices(i, j: Integer): Integer
// body_size: 92
// callers (0): (none)
// callees (2): FUN_007dafb8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function TopologyGetZoneIndexByArrayIndices(i, j: Integer): Integer */

int __stdcall TopologyGetZoneIndexByArrayIndices(int i,int j)

{
  int iVar1;
  int unaff_EDI;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = *(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60);
    if ((((i < 0) || (*(int *)(iVar1 + 4) <= i)) || (j < 0)) || (*(int *)(iVar1 + 8) <= j)) {
      unaff_EDI = -1;
    }
    else {
      unaff_EDI = FUN_007dafb8(iVar1,i,j);
    }
  }
  return unaff_EDI;
}


// ====================================================================== //
// addr:      006b7460
// name:      TopologyGetZoneNeedPathByIndex
// signature: DWS-native: function TopologyGetZoneNeedPathByIndex(zone: Integer): Boolean
// body_size: 129
// callers (0): (none)
// callees (3): FUN_00406b7c, FUN_004a6b30, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function TopologyGetZoneNeedPathByIndex(zone: Integer): Boolean */

bool __stdcall TopologyGetZoneNeedPathByIndex(int zone)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar2 = GetDMScriptRoot();
    FUN_00406b7c(*(undefined4 *)
                  (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) + 0x4c));
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      iVar2 = GetDMScriptRoot();
      return (bool)*(undefined1 *)
                    (*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4
                                                        ) + 0x60) + 0x4c) + zone * 4) + 0x2d);
    }
  }
  return false;
}


// ====================================================================== //
// addr:      006b7384
// name:      TopologyGetZoneNeighbourByIndex
// signature: DWS-native: function TopologyGetZoneNeighbourByIndex(zone, ind: Integer): Integer
// body_size: 217
// callers (0): (none)
// callees (3): FUN_00406b7c, FUN_004a6b30, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function TopologyGetZoneNeighbourByIndex(zone, ind: Integer): Integer */

int __stdcall TopologyGetZoneNeighbourByIndex(int zone,int ind)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar2 = GetDMScriptRoot();
    FUN_00406b7c(*(undefined4 *)
                  (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) + 0x4c));
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      iVar2 = GetDMScriptRoot();
      FUN_00406b7c(*(undefined4 *)
                    (*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4
                                                        ) + 0x60) + 0x4c) + zone * 4) + 0x54));
      cVar1 = FUN_004a6b30();
      if (cVar1 != '\0') {
        iVar2 = GetDMScriptRoot();
        return *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c)
                                                                             + 0x5c) + 4) + 0x60) +
                                                  0x4c) + zone * 4) + 0x54) + ind * 0x1c);
      }
    }
  }
  return -1;
}


// ====================================================================== //
// addr:      006b72fc
// name:      TopologyGetZoneNeighboursCountByIndex
// signature: DWS-native: function TopologyGetZoneNeighboursCountByIndex(zone: Integer): Integer
// body_size: 135
// callers (0): (none)
// callees (3): FUN_00406b7c, FUN_004a6b30, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function TopologyGetZoneNeighboursCountByIndex(zone: Integer): Integer */

int __stdcall TopologyGetZoneNeighboursCountByIndex(int zone)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar2 = GetDMScriptRoot();
    FUN_00406b7c(*(undefined4 *)
                  (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) + 0x4c));
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      iVar2 = GetDMScriptRoot();
      iVar2 = FUN_00406b7c(*(undefined4 *)
                            (*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) +
                                                                         0x5c) + 4) + 0x60) + 0x4c)
                                     + zone * 4) + 0x54));
      return iVar2 + 1;
    }
  }
  return 0;
}


// ====================================================================== //
// addr:      006b7728
// name:      TopologyGetZoneRegionByIndex
// signature: DWS-native: function TopologyGetZoneRegionByIndex(ind: Integer): Integer
// body_size: 130
// callers (0): (none)
// callees (3): FUN_00406b7c, FUN_004a6b30, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function TopologyGetZoneRegionByIndex(ind: Integer): Integer */

int __stdcall TopologyGetZoneRegionByIndex(int ind)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar2 = GetDMScriptRoot();
    FUN_00406b7c(*(undefined4 *)
                  (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) + 0x4c));
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      iVar2 = GetDMScriptRoot();
      return *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) +
                                                         4) + 0x60) + 0x4c) + ind * 4) + 0x4c);
    }
  }
  return -1;
}


// ====================================================================== //
// addr:      006b67b8
// name:      TopologyGetZoneSize
// signature: DWS-native: function TopologyGetZoneSize: Integer
// body_size: 44
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function TopologyGetZoneSize: Integer */

int __stdcall TopologyGetZoneSize(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar1 = GetDMScriptRoot();
    return *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) + 0xc);
  }
  return 0;
}


// ====================================================================== //
// addr:      006b6e50
// name:      TopologyGetZoneTrackPointCoordsByIndex
// signature: DWS-native: procedure TopologyGetZoneTrackPointCoordsByIndex(tzind, tpind: Integer; var x, y: Float)
// body_size: 236
// callers (0): (none)
// callees (3): FUN_00406b7c, FUN_004a6b30, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TopologyGetZoneTrackPointCoordsByIndex(tzind, tpind: Integer; var x, y:
   Float) */

void __stdcall TopologyGetZoneTrackPointCoordsByIndex(int tzind,int tpind,float *x,float y)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) == 0) {
    *x = 0.0;
    *(undefined4 *)y = 0;
  }
  else {
    iVar2 = GetDMScriptRoot();
    iVar2 = *(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60);
    FUN_00406b7c(*(undefined4 *)(iVar2 + 0x4c));
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      FUN_00406b7c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + tzind * 4) + 0x5c));
      cVar1 = FUN_004a6b30();
      if (cVar1 != '\0') {
        *x = *(float *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + tzind * 4) + 0x5c) + tpind * 0x10
                       );
        *(undefined4 *)y =
             *(undefined4 *)
              (*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + tzind * 4) + 0x5c) + 4 + tpind * 0x10);
        return;
      }
    }
    *x = 0.0;
    *(undefined4 *)y = 0;
  }
  return;
}


// ====================================================================== //
// addr:      006b6dc8
// name:      TopologyGetZoneTrackPointsCountByIndex
// signature: DWS-native: function TopologyGetZoneTrackPointsCountByIndex(ind: Integer): Integer
// body_size: 135
// callers (0): (none)
// callees (3): FUN_00406b7c, FUN_004a6b30, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function TopologyGetZoneTrackPointsCountByIndex(ind: Integer): Integer */

int __stdcall TopologyGetZoneTrackPointsCountByIndex(int ind)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar2 = GetDMScriptRoot();
    FUN_00406b7c(*(undefined4 *)
                  (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) + 0x4c));
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      iVar2 = GetDMScriptRoot();
      iVar2 = FUN_00406b7c(*(undefined4 *)
                            (*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) +
                                                                         0x5c) + 4) + 0x60) + 0x4c)
                                     + ind * 4) + 0x5c));
      return iVar2 + 1;
    }
  }
  return 0;
}


// ====================================================================== //
// addr:      006b6f3c
// name:      TopologyGetZoneWeightByIndex
// signature: DWS-native: function TopologyGetZoneWeightByIndex(ind: Integer): Float
// body_size: 138
// callers (0): (none)
// callees (3): FUN_00406b7c, FUN_004a6b30, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function TopologyGetZoneWeightByIndex(ind: Integer): Float */

float __stdcall TopologyGetZoneWeightByIndex(int ind)

{
  char cVar1;
  int iVar2;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  undefined4 uVar3;
  float fVar4;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    fVar4 = (float)ind;
    uVar3 = 0;
    iVar2 = GetDMScriptRoot();
    FUN_00406b7c(*(undefined4 *)
                  (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) + 0x4c),
                 extraout_EDX,extraout_ECX,uVar3,fVar4);
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      iVar2 = GetDMScriptRoot();
      return *(float *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c)
                                                           + 4) + 0x60) + 0x4c) + ind * 4) + 0x34);
    }
  }
  return 0.0;
}


// ====================================================================== //
// addr:      006b6ce4
// name:      TopologyGetZonesCount
// signature: DWS-native: function TopologyGetZonesCount: Integer
// body_size: 50
// callers (0): (none)
// callees (2): FUN_00406b7c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function TopologyGetZonesCount: Integer */

int __stdcall TopologyGetZonesCount(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_00406b7c(*(undefined4 *)
                          (*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) +
                          0x4c));
    return iVar1 + 1;
  }
  return 0;
}


// ====================================================================== //
// addr:      006b7b78
// name:      TopologyGetZonesGraphDist
// signature: DWS-native: function TopologyGetZonesGraphDist(stind, endind, maxdist: Integer): Integer
// body_size: 64
// callers (0): (none)
// callees (2): FUN_007e34dc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function TopologyGetZonesGraphDist(stind, endind, maxdist: Integer): Integer */

int __stdcall TopologyGetZonesGraphDist(int stind,int endind,int maxdist)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) == 0) {
    iVar1 = -1;
  }
  else {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_007e34dc(*(undefined4 *)
                          (*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60),stind,
                         endind,maxdist);
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006b791c
// name:      TopologyGetZonesPath
// signature: DWS-native: function TopologyGetZonesPath(stind, endind: Integer): Boolean
// body_size: 221
// callers (0): (none)
// callees (4): FUN_00406b7c, FUN_004a6b30, FUN_007e0854, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function TopologyGetZonesPath(stind, endind: Integer): Boolean */

bool __stdcall TopologyGetZonesPath(int stind,int endind)

{
  char cVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined1 unaff_BL;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar2 = GetDMScriptRoot();
    iVar2 = *(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60);
    FUN_00406b7c(*(undefined4 *)(iVar2 + 0x4c));
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      FUN_00406b7c(*(undefined4 *)(iVar2 + 0x4c));
      cVar1 = FUN_004a6b30();
      if (cVar1 != '\0') {
        iVar3 = FUN_00406b7c(*(undefined4 *)(iVar2 + 0x4c));
        if (-1 < iVar3 + -1) {
          iVar4 = 0;
          do {
            *(undefined1 *)(*(int *)(*(int *)(iVar2 + 0x4c) + iVar4 * 4) + 0x2d) = 0;
            iVar4 = iVar4 + 1;
            iVar3 = iVar3 + -1;
          } while (iVar3 != 0);
        }
        *(undefined1 *)(*(int *)(*(int *)(iVar2 + 0x4c) + endind * 4) + 0x2d) = 1;
        FUN_007e0854(iVar2,stind,0);
        iVar2 = FUN_00406b7c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + endind * 4) + 0x5c));
        return -1 < iVar2;
      }
    }
    unaff_BL = 0;
  }
  return (bool)unaff_BL;
}


// ====================================================================== //
// addr:      006b7a7c
// name:      TopologyGetZonesWeightPath
// signature: DWS-native: function TopologyGetZonesWeightPath(stind, endind: Integer): Boolean
// body_size: 147
// callers (0): (none)
// callees (4): FUN_00406b7c, FUN_0050fba0, FUN_007e0810, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function TopologyGetZonesWeightPath(stind, endind: Integer): Boolean */

bool __stdcall TopologyGetZonesWeightPath(int stind,int endind)

{
  char cVar1;
  undefined1 uVar2;
  int iVar3;
  undefined4 uVar4;
  
  iVar3 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar3 = GetDMScriptRoot();
    uVar4 = FUN_00406b7c(*(undefined4 *)
                          (*(int *)(*(int *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x5c) + 4) + 0x60) +
                          0x4c));
    cVar1 = FUN_0050fba0(stind,0,uVar4);
    if (cVar1 != '\0') {
      iVar3 = GetDMScriptRoot();
      uVar4 = FUN_00406b7c(*(undefined4 *)
                            (*(int *)(*(int *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x5c) + 4) + 0x60)
                            + 0x4c));
      cVar1 = FUN_0050fba0(endind,0,uVar4);
      if (cVar1 != '\0') {
        iVar3 = GetDMScriptRoot();
        uVar2 = FUN_007e0810(*(undefined4 *)
                              (*(int *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x5c) + 4) + 0x60),stind,
                             endind);
        return (bool)uVar2;
      }
    }
  }
  return false;
}


// ====================================================================== //
// addr:      006b7c7c
// name:      TopologyLoadFromFile
// signature: DWS-native: procedure TopologyLoadFromFile(const filename: String)
// body_size: 52
// callers (0): (none)
// callees (2): FUN_007e3c94, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TopologyLoadFromFile(const filename: String) */

void __stdcall TopologyLoadFromFile(char *filename)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar1 = GetDMScriptRoot();
    FUN_007e3c94(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60),
                 filename);
  }
  return;
}


// ====================================================================== //
// addr:      006b669c
// name:      TopologyRecalcAllQuadTrees
// signature: DWS-native: procedure TopologyRecalcAllQuadTrees
// body_size: 55
// callers (0): (none)
// callees (2): FUN_007d9bf4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TopologyRecalcAllQuadTrees */

void __stdcall TopologyRecalcAllQuadTrees(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) != 0) {
    iVar1 = GetDMScriptRoot();
    *(undefined1 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x65) = 1;
    iVar1 = GetDMScriptRoot();
    FUN_007d9bf4(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4));
  }
  return;
}


// ====================================================================== //
// addr:      006b7c48
// name:      TopologySaveToFile
// signature: DWS-native: procedure TopologySaveToFile(const filename: String)
// body_size: 52
// callers (0): (none)
// callees (2): FUN_007e3920, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TopologySaveToFile(const filename: String) */

void __stdcall TopologySaveToFile(char *filename)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar1 = GetDMScriptRoot();
    FUN_007e3920(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60),
                 filename);
  }
  return;
}


// ====================================================================== //
// addr:      006b6b60
// name:      TopologySetBufferSize
// signature: DWS-native: procedure TopologySetBufferSize(val: Integer)
// body_size: 52
// callers (0): (none)
// callees (2): FUN_007db120, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TopologySetBufferSize(val: Integer) */

void __stdcall TopologySetBufferSize(int val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar1 = GetDMScriptRoot();
    FUN_007db120(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60),val);
  }
  return;
}


// ====================================================================== //
// addr:      006b6bc0
// name:      TopologySetConnectionRadius
// signature: DWS-native: procedure TopologySetConnectionRadius(val: Integer)
// body_size: 52
// callers (0): (none)
// callees (2): FUN_007db17c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TopologySetConnectionRadius(val: Integer) */

void __stdcall TopologySetConnectionRadius(int val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar1 = GetDMScriptRoot();
    FUN_007db17c(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60),val);
  }
  return;
}


// ====================================================================== //
// addr:      006b6844
// name:      TopologySetMaxZoneSize
// signature: DWS-native: procedure TopologySetMaxZoneSize(val: Integer)
// body_size: 50
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TopologySetMaxZoneSize(val: Integer) */

void __stdcall TopologySetMaxZoneSize(int val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar1 = GetDMScriptRoot();
    *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) + 0x10) = val;
  }
  return;
}


// ====================================================================== //
// addr:      006b69d0
// name:      TopologySetPathPriority
// signature: DWS-native: procedure TopologySetPathPriority(val: Integer)
// body_size: 52
// callers (0): (none)
// callees (2): FUN_007db0f8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TopologySetPathPriority(val: Integer) */

void __stdcall TopologySetPathPriority(int val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar1 = GetDMScriptRoot();
    FUN_007db0f8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60),val);
  }
  return;
}


// ====================================================================== //
// addr:      006b690c
// name:      TopologySetPathQuadTree
// signature: DWS-native: procedure TopologySetPathQuadTree(val: Integer)
// body_size: 50
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TopologySetPathQuadTree(val: Integer) */

void __stdcall TopologySetPathQuadTree(int val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar1 = GetDMScriptRoot();
    *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) + 0x24) = val;
  }
  return;
}


// ====================================================================== //
// addr:      006b6a34
// name:      TopologySetPosSearchRadius
// signature: DWS-native: procedure TopologySetPosSearchRadius(val: Integer)
// body_size: 50
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TopologySetPosSearchRadius(val: Integer) */

void __stdcall TopologySetPosSearchRadius(int val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar1 = GetDMScriptRoot();
    *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) + 0x28) = val;
  }
  return;
}


// ====================================================================== //
// addr:      006b696c
// name:      TopologySetTopologyPriority
// signature: DWS-native: procedure TopologySetTopologyPriority(val: Integer)
// body_size: 52
// callers (0): (none)
// callees (2): FUN_007db0d0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TopologySetTopologyPriority(val: Integer) */

void __stdcall TopologySetTopologyPriority(int val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar1 = GetDMScriptRoot();
    FUN_007db0d0(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60),val);
  }
  return;
}


// ====================================================================== //
// addr:      006b68a8
// name:      TopologySetTopologyQuadTree
// signature: DWS-native: procedure TopologySetTopologyQuadTree(val: Integer)
// body_size: 50
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TopologySetTopologyQuadTree(val: Integer) */

void __stdcall TopologySetTopologyQuadTree(int val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar1 = GetDMScriptRoot();
    *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) + 0x20) = val;
  }
  return;
}


// ====================================================================== //
// addr:      006b76a8
// name:      TopologySetZoneCheckedByIndex
// signature: DWS-native: procedure TopologySetZoneCheckedByIndex(ind: Integer; val: Boolean)
// body_size: 128
// callers (0): (none)
// callees (3): FUN_00406b7c, FUN_004a6b30, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TopologySetZoneCheckedByIndex(ind: Integer; val: Boolean) */

void __stdcall TopologySetZoneCheckedByIndex(int ind,bool val)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar2 = GetDMScriptRoot();
    FUN_00406b7c(*(undefined4 *)
                  (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) + 0x4c));
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      iVar2 = GetDMScriptRoot();
      *(bool *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) +
                                          0x60) + 0x4c) + ind * 4) + 0x2f) = val;
    }
  }
  return;
}


// ====================================================================== //
// addr:      006b74e4
// name:      TopologySetZoneNeedPathByIndex
// signature: DWS-native: procedure TopologySetZoneNeedPathByIndex(zone: Integer; needpath: Boolean)
// body_size: 128
// callers (0): (none)
// callees (3): FUN_00406b7c, FUN_004a6b30, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TopologySetZoneNeedPathByIndex(zone: Integer; needpath: Boolean) */

void __stdcall TopologySetZoneNeedPathByIndex(int zone,bool needpath)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar2 = GetDMScriptRoot();
    FUN_00406b7c(*(undefined4 *)
                  (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) + 0x4c));
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      iVar2 = GetDMScriptRoot();
      *(bool *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) +
                                          0x60) + 0x4c) + zone * 4) + 0x2d) = needpath;
    }
  }
  return;
}


// ====================================================================== //
// addr:      006b77ac
// name:      TopologySetZoneRegionByIndex
// signature: DWS-native: procedure TopologySetZoneRegionByIndex(ind: Integer; val: Integer)
// body_size: 128
// callers (0): (none)
// callees (3): FUN_00406b7c, FUN_004a6b30, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TopologySetZoneRegionByIndex(ind: Integer; val: Integer) */

void __stdcall TopologySetZoneRegionByIndex(int ind,int val)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar2 = GetDMScriptRoot();
    FUN_00406b7c(*(undefined4 *)
                  (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) + 0x4c));
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      iVar2 = GetDMScriptRoot();
      *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) +
                                         0x60) + 0x4c) + ind * 4) + 0x4c) = val;
    }
  }
  return;
}


// ====================================================================== //
// addr:      006b67e4
// name:      TopologySetZoneSize
// signature: DWS-native: procedure TopologySetZoneSize(val: Integer)
// body_size: 50
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TopologySetZoneSize(val: Integer) */

void __stdcall TopologySetZoneSize(int val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar1 = GetDMScriptRoot();
    *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) + 0xc) = val;
  }
  return;
}


// ====================================================================== //
// addr:      006b6fc8
// name:      TopologySetZoneWeightByIndex
// signature: DWS-native: procedure TopologySetZoneWeightByIndex(ind: Integer; val: Float)
// body_size: 128
// callers (0): (none)
// callees (3): FUN_00406b7c, FUN_004a6b30, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TopologySetZoneWeightByIndex(ind: Integer; val: Float) */

void __stdcall TopologySetZoneWeightByIndex(int ind,float val)

{
  char cVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    iVar2 = GetDMScriptRoot();
    FUN_00406b7c(*(undefined4 *)
                  (*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x60) + 0x4c));
    cVar1 = FUN_004a6b30();
    if (cVar1 != '\0') {
      iVar2 = GetDMScriptRoot();
      *(float *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) +
                                           0x60) + 0x4c) + ind * 4) + 0x34) = val;
    }
  }
  return;
}


// ====================================================================== //
// addr:      006b66d4
// name:      TopologyUpdate
// signature: DWS-native: procedure TopologyUpdate(minx, miny, maxx, maxy: Float)
// body_size: 224
// callers (0): (none)
// callees (3): FUN_004a6aa0, FUN_007de2c0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure TopologyUpdate(minx, miny, maxx, maxy: Float) */

void __stdcall TopologyUpdate(float minx,float miny,float maxx,float maxy)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    GetDMScriptRoot();
    uVar2 = FUN_004a6aa0();
    uVar3 = FUN_004a6aa0();
    uVar4 = FUN_004a6aa0();
    uVar5 = FUN_004a6aa0();
    iVar1 = GetDMScriptRoot();
    FUN_007de2c0(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x60),uVar2
                 ,uVar3,uVar5,uVar4);
  }
  return;
}


