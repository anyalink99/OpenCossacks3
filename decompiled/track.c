// =============================================================== //
// Bucket: track
// Functions: 38
// =============================================================== //
//
// Table of contents:
//   AddTrackNode                                                 @ 0068a5e8  body=51, callers=0
//   AddTrackNodeCheckPos                                         @ 0068a61c  body=53, callers=0
//   ClearTrackNodeList                                           @ 0068a5c0  body=37, callers=0
//   DeleteTrackNodeByIndex                                       @ 0068ae98  body=37, callers=0
//   GetTrackNodeCount                                            @ 0068a654  body=26, callers=0
//   GetTrackNodeDistFactorByHandle                               @ 0068adfc  body=66, callers=0
//   GetTrackNodeEnabledByHandle                                  @ 0068ad90  body=53, callers=0
//   GetTrackNodeHandleByGOHandle                                 @ 0068a76c  body=80, callers=0
//   GetTrackNodeHandleByIndex                                    @ 0068a670  body=61, callers=0
//   GetTrackNodeHandleByLayerByIndex                             @ 0068a964  body=40, callers=0
//   GetTrackNodeHandleByPosition                                 @ 0068a6b0  body=61, callers=0
//   GetTrackNodeIndexByHandle                                    @ 0068aec0  body=54, callers=0
//   GetTrackNodeIndexByName                                      @ 0068aef8  body=49, callers=0
//   GetTrackNodeLayerByHandle                                    @ 0068a9e4  body=31, callers=0
//   GetTrackNodeNameByHandle                                     @ 0068ac4c  body=74, callers=0
//   GetTrackNodeNameByIndex                                      @ 0068af2c  body=69, callers=0
//   GetTrackNodeNeighbourHandleByHandleByIndex                   @ 0068a8cc  body=43, callers=0
//   GetTrackNodeNeighboursCountByHandle                          @ 0068a8a8  body=34, callers=0
//   GetTrackNodePathByHandle                                     @ 0068a98c  body=88, callers=0
//   GetTrackNodePathLength                                       @ 0068ae74  body=34, callers=0
//   GetTrackNodePositionByHandle                                 @ 0068a8f8  body=68, callers=0
//   GetTrackNodePositionByIndex                                  @ 0068a6f0  body=121, callers=0
//   GetTrackNodeTPByIndex                                        @ 0068acf8  body=108, callers=0
//   GetTrackNodeTPCount                                          @ 0068acd8  body=29, callers=0
//   GetTrackNodesConnectedByHandle                               @ 0068aa98  body=107, callers=0
//   GetTrackNodesCountByGroup                                    @ 0068ab04  body=37, callers=0
//   GetTrackPointAddTraceDist                                    @ 0065764c  body=16, callers=0
//   SetTrackNodeBoundedByHandle                                  @ 0068ab2c  body=52, callers=0
//   SetTrackNodeBoundingDirectionByHandle                        @ 0068abbc  body=90, callers=0
//   SetTrackNodeBoundingPositionByHandle                         @ 0068ab60  body=90, callers=0
//   SetTrackNodeDistFactorByHandle                               @ 0068ae40  body=52, callers=0
//   SetTrackNodeEnabledByHandle                                  @ 0068adc8  body=52, callers=0
//   SetTrackNodeFOVByHandle                                      @ 0068ac18  body=52, callers=0
//   SetTrackNodeNameByHandle                                     @ 0068ac98  body=61, callers=0
//   SetTrackNodeNameByIndex                                      @ 0068af74  body=56, callers=0
//   SetTrackNodePositionByHandle                                 @ 0068aa04  body=60, callers=0
//   SetTrackPointAddTraceDist                                    @ 0065765c  body=17, callers=0
//   TrackNodePathExistByHandle                                   @ 0068aa40  body=86, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      0068a5e8
// name:      AddTrackNode
// signature: DWS-native: function AddTrackNode(const group: String; const x, y, z : Float; const alayer : Integer) : Integer
// body_size: 51
// callers (0): (none)
// callees (3): FUN_007e4ba4, FUN_007e5fa8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function AddTrackNode(const group: String; const x, y, z : Float; const alayer :
   Integer) : Integer */

int __stdcall AddTrackNode(char *group,float x,float y,float z,int alayer)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  
  uVar3 = 1;
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x5c)
                      );
  iVar1 = FUN_007e4ba4(uVar2,group,alayer,uVar3,z,y,x);
  return iVar1;
}


// ====================================================================== //
// addr:      0068a61c
// name:      AddTrackNodeCheckPos
// signature: DWS-native: function AddTrackNodeCheckPos(const group: String; const x, y, z : Float; const alayer : Integer; const checkpos : Boolean) : Integer
// body_size: 53
// callers (0): (none)
// callees (3): FUN_007e4ba4, FUN_007e5fa8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function AddTrackNodeCheckPos(const group: String; const x, y, z : Float; const
   alayer : Integer; const checkpos : Boolean) : Integer */

int __stdcall AddTrackNodeCheckPos(char *group,float x,float y,float z,int alayer,bool checkpos)

{
  uint uVar1;
  int iVar2;
  undefined4 uVar3;
  
  uVar1 = (uint)checkpos;
  iVar2 = GetDMScriptRoot();
  uVar3 = FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x5c)
                      );
  iVar2 = FUN_007e4ba4(uVar3,group,alayer,uVar1,z,y,x);
  return iVar2;
}


// ====================================================================== //
// addr:      0068a5c0
// name:      ClearTrackNodeList
// signature: DWS-native: procedure ClearTrackNodeList(const group: String)
// body_size: 37
// callers (0): (none)
// callees (3): FUN_007e5220, FUN_007e5fa8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ClearTrackNodeList(const group: String) */

void __stdcall ClearTrackNodeList(char *group)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x5c)
                      );
  FUN_007e5220(uVar2,group);
  return;
}


// ====================================================================== //
// addr:      0068ae98
// name:      DeleteTrackNodeByIndex
// signature: DWS-native: procedure DeleteTrackNodeByIndex(const index : Integer)
// body_size: 37
// callers (0): (none)
// callees (3): FUN_007e4a64, FUN_007e5fa8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure DeleteTrackNodeByIndex(const index : Integer) */

void __stdcall DeleteTrackNodeByIndex(int index)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x5c)
                      );
  FUN_007e4a64(uVar2,index);
  return;
}


// ====================================================================== //
// addr:      0068a654
// name:      GetTrackNodeCount
// signature: DWS-native: function GetTrackNodeCount : Integer
// body_size: 26
// callers (0): (none)
// callees (2): FUN_007e5fa8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetTrackNodeCount : Integer */

int __stdcall GetTrackNodeCount(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x5c)
                      );
  return *(int *)(iVar1 + 0xc);
}


// ====================================================================== //
// addr:      0068adfc
// name:      GetTrackNodeDistFactorByHandle
// signature: DWS-native: function GetTrackNodeDistFactorByHandle(const tnhandle : Integer) : Float
// body_size: 66
// callers (0): (none)
// callees (3): FUN_007063ac, FUN_007e5fa8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetTrackNodeDistFactorByHandle(const tnhandle : Integer) : Float */

float __stdcall GetTrackNodeDistFactorByHandle(int tnhandle)

{
  int iVar1;
  undefined4 uVar2;
  float fVar3;
  
  iVar1 = GetDMScriptRoot();
  FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x5c));
  uVar2 = GetDMScriptRoot();
  iVar1 = FUN_007063ac(uVar2,tnhandle);
  if (iVar1 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(iVar1 + 0x1c);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      0068ad90
// name:      GetTrackNodeEnabledByHandle
// signature: DWS-native: function GetTrackNodeEnabledByHandle(const tnhandle : Integer) : Boolean
// body_size: 53
// callers (0): (none)
// callees (3): FUN_007063ac, FUN_007e5fa8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetTrackNodeEnabledByHandle(const tnhandle : Integer) : Boolean */

bool __stdcall GetTrackNodeEnabledByHandle(int tnhandle)

{
  undefined1 uVar1;
  int iVar2;
  undefined4 uVar3;
  
  iVar2 = GetDMScriptRoot();
  FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x5c));
  uVar3 = GetDMScriptRoot();
  iVar2 = FUN_007063ac(uVar3,tnhandle);
  if (iVar2 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar2 + 0x4c);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      0068a76c
// name:      GetTrackNodeHandleByGOHandle
// signature: DWS-native: function GetTrackNodeHandleByGOHandle(const gohandle : Integer) : Integer
// body_size: 80
// callers (0): (none)
// callees (5): FUN_00706090, FUN_007e4d2c, FUN_007e5fa8, FUN_00890d28, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetTrackNodeHandleByGOHandle(const gohandle : Integer) : Integer */

int __stdcall GetTrackNodeHandleByGOHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  int unaff_ESI;
  undefined1 local_10 [12];
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  if (iVar2 != 0) {
    FUN_00890d28(*(undefined4 *)(iVar2 + 0x44),local_10);
    iVar2 = GetDMScriptRoot();
    uVar1 = FUN_007e5fa8(*(undefined4 *)
                          (*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x5c));
    unaff_ESI = FUN_007e4d2c(uVar1,local_10);
  }
  return unaff_ESI;
}


// ====================================================================== //
// addr:      0068a670
// name:      GetTrackNodeHandleByIndex
// signature: DWS-native: function GetTrackNodeHandleByIndex(const index : Integer) : Integer
// body_size: 61
// callers (0): (none)
// callees (3): FUN_007e4a40, FUN_007e5fa8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetTrackNodeHandleByIndex(const index : Integer) : Integer */

int __stdcall GetTrackNodeHandleByIndex(int index)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x5c)
                      );
  if ((index < 0) || (*(int *)(iVar1 + 0xc) <= index)) {
    iVar1 = 0;
  }
  else {
    iVar1 = FUN_007e4a40(iVar1,index);
  }
  return iVar1;
}


// ====================================================================== //
// addr:      0068a964
// name:      GetTrackNodeHandleByLayerByIndex
// signature: DWS-native: function GetTrackNodeHandleByLayerByIndex(const layer, index : Integer) : Integer
// body_size: 40
// callers (0): (none)
// callees (3): FUN_007e5d1c, FUN_007e5fa8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetTrackNodeHandleByLayerByIndex(const layer, index : Integer) : Integer */

int __stdcall GetTrackNodeHandleByLayerByIndex(int layer,int index)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x5c)
                      );
  iVar1 = FUN_007e5d1c(uVar2,layer,index);
  return iVar1;
}


// ====================================================================== //
// addr:      0068a6b0
// name:      GetTrackNodeHandleByPosition
// signature: DWS-native: function GetTrackNodeHandleByPosition(const x, y, z : Float) : Integer
// body_size: 61
// callers (0): (none)
// callees (4): FUN_004a2144, FUN_007e4d2c, FUN_007e5fa8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetTrackNodeHandleByPosition(const x, y, z : Float) : Integer */

int __stdcall GetTrackNodeHandleByPosition(float x,float y,float z)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 in_ECX;
  undefined4 in_EDX;
  undefined1 *puVar3;
  undefined1 local_10 [12];
  
  FUN_004a2144(local_10,in_EDX,in_ECX,z,y,x);
  puVar3 = local_10;
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x5c)
                      );
  iVar1 = FUN_007e4d2c(uVar2,puVar3);
  return iVar1;
}


// ====================================================================== //
// addr:      0068aec0
// name:      GetTrackNodeIndexByHandle
// signature: DWS-native: function GetTrackNodeIndexByHandle(const tnhandle : Integer) : Integer
// body_size: 54
// callers (0): (none)
// callees (3): FUN_007063ac, FUN_007e5fa8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetTrackNodeIndexByHandle(const tnhandle : Integer) : Integer */

int __stdcall GetTrackNodeIndexByHandle(int tnhandle)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x5c));
  uVar2 = GetDMScriptRoot();
  iVar1 = FUN_007063ac(uVar2,tnhandle);
  if (iVar1 == 0) {
    iVar1 = -1;
  }
  else {
    iVar1 = *(int *)(iVar1 + 4);
  }
  return iVar1;
}


// ====================================================================== //
// addr:      0068aef8
// name:      GetTrackNodeIndexByName
// signature: DWS-native: function GetTrackNodeIndexByName(const name : String) : Integer
// body_size: 49
// callers (0): (none)
// callees (3): FUN_007e4ca8, FUN_007e5fa8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetTrackNodeIndexByName(const name : String) : Integer */

int __stdcall GetTrackNodeIndexByName(char *name)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x5c)
                      );
  iVar1 = FUN_007e4ca8(uVar2,name);
  if (iVar1 == 0) {
    iVar1 = -1;
  }
  else {
    iVar1 = *(int *)(iVar1 + 4);
  }
  return iVar1;
}


// ====================================================================== //
// addr:      0068a9e4
// name:      GetTrackNodeLayerByHandle
// signature: DWS-native: function GetTrackNodeLayerByHandle(const tnhandle: Integer) : Integer
// body_size: 31
// callers (0): (none)
// callees (2): FUN_007063ac, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetTrackNodeLayerByHandle(const tnhandle: Integer) : Integer */

int __stdcall GetTrackNodeLayerByHandle(int tnhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063ac(uVar1,tnhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0x20);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      0068ac4c
// name:      GetTrackNodeNameByHandle
// signature: DWS-native: function GetTrackNodeNameByHandle(const tnhandle : Integer) : String
// body_size: 74
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_007063ac, FUN_007e5fa8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetTrackNodeNameByHandle(const tnhandle : Integer) : String */

char * __stdcall GetTrackNodeNameByHandle(int tnhandle)

{
  int iVar1;
  undefined4 uVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  iVar1 = GetDMScriptRoot();
  FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x5c));
  uVar2 = GetDMScriptRoot();
  iVar1 = FUN_007063ac(uVar2,in_stack_00000008);
  if (iVar1 == 0) {
    pcVar3 = (char *)FUN_00405400(tnhandle);
  }
  else {
    pcVar3 = (char *)FUN_00405454(tnhandle,*(undefined4 *)(iVar1 + 8));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0068af2c
// name:      GetTrackNodeNameByIndex
// signature: DWS-native: function GetTrackNodeNameByIndex(const index : Integer) : String
// body_size: 69
// callers (0): (none)
// callees (5): FUN_00405400, FUN_00405454, FUN_007e4a40, FUN_007e5fa8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetTrackNodeNameByIndex(const index : Integer) : String */

char * __stdcall GetTrackNodeNameByIndex(int index)

{
  int iVar1;
  undefined4 uVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x5c)
                      );
  iVar1 = FUN_007e4a40(uVar2,in_stack_00000008);
  if (iVar1 == 0) {
    pcVar3 = (char *)FUN_00405400(index);
  }
  else {
    pcVar3 = (char *)FUN_00405454(index,*(undefined4 *)(iVar1 + 8));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      0068a8cc
// name:      GetTrackNodeNeighbourHandleByHandleByIndex
// signature: DWS-native: function GetTrackNodeNeighbourHandleByHandleByIndex(const tnhandle, index : Integer) : Integer
// body_size: 43
// callers (0): (none)
// callees (3): FUN_00424d50, FUN_007063ac, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetTrackNodeNeighbourHandleByHandleByIndex(const tnhandle, index : Integer)
   : Integer */

int __stdcall GetTrackNodeNeighbourHandleByHandleByIndex(int tnhandle,int index)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063ac(uVar1,tnhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_00424d50(*(undefined4 *)(iVar2 + 0x28),index);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      0068a8a8
// name:      GetTrackNodeNeighboursCountByHandle
// signature: DWS-native: function GetTrackNodeNeighboursCountByHandle(const tnhandle : Integer) : Integer
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007063ac, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetTrackNodeNeighboursCountByHandle(const tnhandle : Integer) : Integer */

int __stdcall GetTrackNodeNeighboursCountByHandle(int tnhandle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063ac(uVar1,tnhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(*(int *)(iVar2 + 0x28) + 8);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      0068a98c
// name:      GetTrackNodePathByHandle
// signature: DWS-native: function GetTrackNodePathByHandle(const tnhandle1, tnhandle2 : Integer) : Boolean
// body_size: 88
// callers (0): (none)
// callees (4): FUN_007063ac, FUN_007e56bc, FUN_007e5fa8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetTrackNodePathByHandle(const tnhandle1, tnhandle2 : Integer) : Boolean */

bool __stdcall GetTrackNodePathByHandle(int tnhandle1,int tnhandle2)

{
  undefined1 uVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  int iVar5;
  
  iVar2 = GetDMScriptRoot();
  uVar3 = FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x5c)
                      );
  uVar4 = GetDMScriptRoot();
  iVar2 = FUN_007063ac(uVar4,tnhandle1);
  uVar4 = GetDMScriptRoot();
  iVar5 = FUN_007063ac(uVar4,tnhandle2);
  if ((iVar2 == 0) || (iVar5 == 0)) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007e56bc(uVar3,iVar2,iVar5,1);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      0068ae74
// name:      GetTrackNodePathLength
// signature: DWS-native: function GetTrackNodePathLength : Float
// body_size: 34
// callers (0): (none)
// callees (2): FUN_007e5fa8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetTrackNodePathLength : Float */

float __stdcall GetTrackNodePathLength(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x5c)
                      );
  return *(float *)(iVar1 + 0x24);
}


// ====================================================================== //
// addr:      0068a8f8
// name:      GetTrackNodePositionByHandle
// signature: DWS-native: procedure GetTrackNodePositionByHandle(const tnhandle : Integer; var x, y, z : Float)
// body_size: 68
// callers (0): (none)
// callees (2): FUN_007063ac, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetTrackNodePositionByHandle(const tnhandle : Integer; var x, y, z : Float)
    */

void __stdcall GetTrackNodePositionByHandle(int tnhandle,float *x,float y,float z)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063ac(uVar1,tnhandle);
  if (iVar2 == 0) {
    *x = 0.0;
    *(undefined4 *)y = 0;
    *(undefined4 *)z = 0;
  }
  else {
    *x = *(float *)(iVar2 + 0x10);
    *(undefined4 *)y = *(undefined4 *)(iVar2 + 0x14);
    *(undefined4 *)z = *(undefined4 *)(iVar2 + 0x18);
  }
  return;
}


// ====================================================================== //
// addr:      0068a6f0
// name:      GetTrackNodePositionByIndex
// signature: DWS-native: procedure GetTrackNodePositionByIndex(const index : Integer; var x, y, z : Float)
// body_size: 121
// callers (0): (none)
// callees (3): FUN_007e4a40, FUN_007e5fa8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetTrackNodePositionByIndex(const index : Integer; var x, y, z : Float) */

void __stdcall GetTrackNodePositionByIndex(int index,float *x,float y,float z)

{
  int iVar1;
  int iVar2;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x5c)
                      );
  if ((index < 0) || (*(int *)(iVar1 + 0xc) <= index)) {
    *x = 0.0;
    *(undefined4 *)y = 0;
    *(undefined4 *)z = 0;
  }
  else {
    iVar2 = FUN_007e4a40(iVar1,index);
    *x = *(float *)(iVar2 + 0x10);
    iVar2 = FUN_007e4a40(iVar1,index);
    *(undefined4 *)y = *(undefined4 *)(iVar2 + 0x14);
    iVar1 = FUN_007e4a40(iVar1,index);
    *(undefined4 *)z = *(undefined4 *)(iVar1 + 0x18);
  }
  return;
}


// ====================================================================== //
// addr:      0068acf8
// name:      GetTrackNodeTPByIndex
// signature: DWS-native: procedure GetTrackNodeTPByIndex(const tpIndex : Integer; var x, y : Float)
// body_size: 108
// callers (0): (none)
// callees (3): FUN_004a9d98, FUN_007e5fa8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GetTrackNodeTPByIndex(const tpIndex : Integer; var x, y : Float) */

void __stdcall GetTrackNodeTPByIndex(int tpIndex,float *x,float y)

{
  int iVar1;
  float local_10 [2];
  undefined4 local_8;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x5c)
                      );
  if (tpIndex < *(int *)(*(int *)(iVar1 + 0x1c) + 8)) {
    FUN_004a9d98(*(undefined4 *)(iVar1 + 0x1c),tpIndex,local_10);
    *x = local_10[0];
    FUN_004a9d98(*(undefined4 *)(iVar1 + 0x1c),tpIndex,local_10);
    *(undefined4 *)y = local_8;
  }
  else {
    *x = 0.0;
    *(undefined4 *)y = 0;
  }
  return;
}


// ====================================================================== //
// addr:      0068acd8
// name:      GetTrackNodeTPCount
// signature: DWS-native: function GetTrackNodeTPCount : Integer
// body_size: 29
// callers (0): (none)
// callees (2): FUN_007e5fa8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetTrackNodeTPCount : Integer */

int __stdcall GetTrackNodeTPCount(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x5c)
                      );
  return *(int *)(*(int *)(iVar1 + 0x1c) + 8);
}


// ====================================================================== //
// addr:      0068aa98
// name:      GetTrackNodesConnectedByHandle
// signature: DWS-native: function GetTrackNodesConnectedByHandle(const tnhandle1, tnhandle2 : Integer) : Boolean
// body_size: 107
// callers (0): (none)
// callees (4): FUN_00424dac, FUN_007063ac, FUN_007e5fa8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetTrackNodesConnectedByHandle(const tnhandle1, tnhandle2 : Integer) :
   Boolean */

bool __stdcall GetTrackNodesConnectedByHandle(int tnhandle1,int tnhandle2)

{
  bool bVar1;
  int iVar2;
  undefined4 uVar3;
  int iVar4;
  uint uVar5;
  
  iVar2 = GetDMScriptRoot();
  FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x5c));
  uVar3 = GetDMScriptRoot();
  iVar2 = FUN_007063ac(uVar3,tnhandle1);
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_007063ac(uVar3,tnhandle2);
  if ((iVar2 == 0) || (iVar4 == 0)) {
    bVar1 = false;
  }
  else {
    uVar5 = FUN_00424dac(*(undefined4 *)(iVar2 + 0x28),iVar4);
    if ((0x7fffffff < uVar5) &&
       (iVar2 = FUN_00424dac(*(undefined4 *)(iVar4 + 0x28),iVar2), iVar2 < 0)) {
      return false;
    }
    bVar1 = true;
  }
  return bVar1;
}


// ====================================================================== //
// addr:      0068ab04
// name:      GetTrackNodesCountByGroup
// signature: DWS-native: function GetTrackNodesCountByGroup(const agroup : String) : Integer
// body_size: 37
// callers (0): (none)
// callees (3): FUN_007e5e24, FUN_007e5fa8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetTrackNodesCountByGroup(const agroup : String) : Integer */

int __stdcall GetTrackNodesCountByGroup(char *agroup)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x5c)
                      );
  iVar1 = FUN_007e5e24(uVar2,agroup);
  return iVar1;
}


// ====================================================================== //
// addr:      0065764c
// name:      GetTrackPointAddTraceDist
// signature: DWS-native: function GetTrackPointAddTraceDist: Float
// body_size: 16
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetTrackPointAddTraceDist: Float */

float __stdcall GetTrackPointAddTraceDist(void)

{
  return *(float *)PTR_DAT_008fcaf8;
}


// ====================================================================== //
// addr:      0068ab2c
// name:      SetTrackNodeBoundedByHandle
// signature: DWS-native: procedure SetTrackNodeBoundedByHandle(const tnhandle : Integer; const cbounded : Boolean)
// body_size: 52
// callers (0): (none)
// callees (3): FUN_007063ac, FUN_007e5fa8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetTrackNodeBoundedByHandle(const tnhandle : Integer; const cbounded :
   Boolean) */

void __stdcall SetTrackNodeBoundedByHandle(int tnhandle,bool cbounded)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x5c));
  uVar2 = GetDMScriptRoot();
  iVar1 = FUN_007063ac(uVar2,tnhandle);
  if (iVar1 != 0) {
    *(bool *)(iVar1 + 0x2c) = cbounded;
  }
  return;
}


// ====================================================================== //
// addr:      0068abbc
// name:      SetTrackNodeBoundingDirectionByHandle
// signature: DWS-native: procedure SetTrackNodeBoundingDirectionByHandle(const tnhandle : Integer; const dirx, diry, dirz : Float)
// body_size: 90
// callers (0): (none)
// callees (4): FUN_004a2144, FUN_007063ac, FUN_007e5fa8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetTrackNodeBoundingDirectionByHandle(const tnhandle : Integer; const dirx,
   diry, dirz : Float) */

void __stdcall SetTrackNodeBoundingDirectionByHandle(int tnhandle,float dirx,float diry,float dirz)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  iVar1 = GetDMScriptRoot();
  FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x5c));
  uVar2 = GetDMScriptRoot();
  iVar1 = FUN_007063ac(uVar2,tnhandle);
  if (iVar1 != 0) {
    FUN_004a2144(&local_10);
    *(undefined4 *)(iVar1 + 0x3c) = local_10;
    *(undefined4 *)(iVar1 + 0x40) = local_c;
    *(undefined4 *)(iVar1 + 0x44) = local_8;
  }
  return;
}


// ====================================================================== //
// addr:      0068ab60
// name:      SetTrackNodeBoundingPositionByHandle
// signature: DWS-native: procedure SetTrackNodeBoundingPositionByHandle(const tnhandle : Integer; const posx, posy, posz : Float)
// body_size: 90
// callers (0): (none)
// callees (4): FUN_004a2144, FUN_007063ac, FUN_007e5fa8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetTrackNodeBoundingPositionByHandle(const tnhandle : Integer; const posx,
   posy, posz : Float) */

void __stdcall SetTrackNodeBoundingPositionByHandle(int tnhandle,float posx,float posy,float posz)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  iVar1 = GetDMScriptRoot();
  FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x5c));
  uVar2 = GetDMScriptRoot();
  iVar1 = FUN_007063ac(uVar2,tnhandle);
  if (iVar1 != 0) {
    FUN_004a2144(&local_10);
    *(undefined4 *)(iVar1 + 0x30) = local_10;
    *(undefined4 *)(iVar1 + 0x34) = local_c;
    *(undefined4 *)(iVar1 + 0x38) = local_8;
  }
  return;
}


// ====================================================================== //
// addr:      0068ae40
// name:      SetTrackNodeDistFactorByHandle
// signature: DWS-native: procedure SetTrackNodeDistFactorByHandle(const tnhandle : Integer; const adistfactor : Float)
// body_size: 52
// callers (0): (none)
// callees (3): FUN_007063ac, FUN_007e5fa8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetTrackNodeDistFactorByHandle(const tnhandle : Integer; const adistfactor
   : Float) */

void __stdcall SetTrackNodeDistFactorByHandle(int tnhandle,float adistfactor)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x5c));
  uVar2 = GetDMScriptRoot();
  iVar1 = FUN_007063ac(uVar2,tnhandle);
  if (iVar1 != 0) {
    *(float *)(iVar1 + 0x1c) = adistfactor;
  }
  return;
}


// ====================================================================== //
// addr:      0068adc8
// name:      SetTrackNodeEnabledByHandle
// signature: DWS-native: procedure SetTrackNodeEnabledByHandle(const tnhandle : Integer; const aenabled : Boolean)
// body_size: 52
// callers (0): (none)
// callees (3): FUN_007063ac, FUN_007e5fa8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetTrackNodeEnabledByHandle(const tnhandle : Integer; const aenabled :
   Boolean) */

void __stdcall SetTrackNodeEnabledByHandle(int tnhandle,bool aenabled)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x5c));
  uVar2 = GetDMScriptRoot();
  iVar1 = FUN_007063ac(uVar2,tnhandle);
  if (iVar1 != 0) {
    *(bool *)(iVar1 + 0x4c) = aenabled;
  }
  return;
}


// ====================================================================== //
// addr:      0068ac18
// name:      SetTrackNodeFOVByHandle
// signature: DWS-native: procedure SetTrackNodeFOVByHandle(const tnhandle : Integer; const fov : Float)
// body_size: 52
// callers (0): (none)
// callees (3): FUN_007063ac, FUN_007e5fa8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetTrackNodeFOVByHandle(const tnhandle : Integer; const fov : Float) */

void __stdcall SetTrackNodeFOVByHandle(int tnhandle,float fov)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x5c));
  uVar2 = GetDMScriptRoot();
  iVar1 = FUN_007063ac(uVar2,tnhandle);
  if (iVar1 != 0) {
    *(float *)(iVar1 + 0x48) = fov;
  }
  return;
}


// ====================================================================== //
// addr:      0068ac98
// name:      SetTrackNodeNameByHandle
// signature: DWS-native: procedure SetTrackNodeNameByHandle(const tnhandle : Integer; const aname : String)
// body_size: 61
// callers (0): (none)
// callees (4): FUN_00405454, FUN_007063ac, FUN_007e5fa8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetTrackNodeNameByHandle(const tnhandle : Integer; const aname : String) */

void __stdcall SetTrackNodeNameByHandle(int tnhandle,char *aname)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x5c));
  uVar2 = GetDMScriptRoot();
  iVar1 = FUN_007063ac(uVar2,tnhandle);
  if (iVar1 != 0) {
    FUN_00405454(iVar1 + 8,aname);
  }
  return;
}


// ====================================================================== //
// addr:      0068af74
// name:      SetTrackNodeNameByIndex
// signature: DWS-native: procedure SetTrackNodeNameByIndex(const index : Integer; const name : String)
// body_size: 56
// callers (0): (none)
// callees (4): FUN_00405454, FUN_007e4a40, FUN_007e5fa8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetTrackNodeNameByIndex(const index : Integer; const name : String) */

void __stdcall SetTrackNodeNameByIndex(int index,char *name)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  uVar2 = FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 4) + 0x5c)
                      );
  iVar1 = FUN_007e4a40(uVar2,index);
  if (iVar1 != 0) {
    FUN_00405454(iVar1 + 8,name);
  }
  return;
}


// ====================================================================== //
// addr:      0068aa04
// name:      SetTrackNodePositionByHandle
// signature: DWS-native: procedure SetTrackNodePositionByHandle(const tnhandle : Integer; x, y, z : Float)
// body_size: 60
// callers (0): (none)
// callees (4): FUN_004a2144, FUN_007063ac, FUN_007e4758, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetTrackNodePositionByHandle(const tnhandle : Integer; x, y, z : Float) */

void __stdcall SetTrackNodePositionByHandle(int tnhandle,float x,float y,float z)

{
  undefined4 uVar1;
  int iVar2;
  undefined1 local_10 [12];
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063ac(uVar1,tnhandle);
  if (iVar2 != 0) {
    FUN_004a2144(local_10);
    FUN_007e4758(iVar2,local_10);
  }
  return;
}


// ====================================================================== //
// addr:      0065765c
// name:      SetTrackPointAddTraceDist
// signature: DWS-native: procedure SetTrackPointAddTraceDist(dist: Float)
// body_size: 17
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: procedure SetTrackPointAddTraceDist(dist: Float) */

void __stdcall SetTrackPointAddTraceDist(float dist)

{
  *(float *)PTR_DAT_008fcaf8 = dist;
  return;
}


// ====================================================================== //
// addr:      0068aa40
// name:      TrackNodePathExistByHandle
// signature: DWS-native: function TrackNodePathExistByHandle(const tnhandle1, tnhandle2 : Integer) : Boolean
// body_size: 86
// callers (0): (none)
// callees (4): FUN_007063ac, FUN_007e56fc, FUN_007e5fa8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function TrackNodePathExistByHandle(const tnhandle1, tnhandle2 : Integer) : Boolean
    */

bool __stdcall TrackNodePathExistByHandle(int tnhandle1,int tnhandle2)

{
  undefined1 uVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  int iVar5;
  
  iVar2 = GetDMScriptRoot();
  uVar3 = FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 4) + 0x5c)
                      );
  uVar4 = GetDMScriptRoot();
  iVar2 = FUN_007063ac(uVar4,tnhandle1);
  uVar4 = GetDMScriptRoot();
  iVar5 = FUN_007063ac(uVar4,tnhandle2);
  if ((iVar2 == 0) || (iVar5 == 0)) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007e56fc(uVar3,iVar2,iVar5);
  }
  return (bool)uVar1;
}


