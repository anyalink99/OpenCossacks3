// =============================================================== //
// Bucket: track
// Functions: 38
// =============================================================== //
//
// Table of contents:
//   AddTrackNode                                                 @ 0068a5e8  body=51, c=0/3
//   AddTrackNodeCheckPos                                         @ 0068a61c  body=53, c=0/3
//   ClearTrackNodeList                                           @ 0068a5c0  body=37, c=0/3
//   DeleteTrackNodeByIndex                                       @ 0068ae98  body=37, c=0/3
//   GetTrackNodeCount                                            @ 0068a654  body=26, c=0/2
//   GetTrackNodeDistFactorByHandle                               @ 0068adfc  body=66, c=0/3
//   GetTrackNodeEnabledByHandle                                  @ 0068ad90  body=53, c=0/3
//   GetTrackNodeHandleByGOHandle                                 @ 0068a76c  body=80, c=0/5
//   GetTrackNodeHandleByIndex                                    @ 0068a670  body=61, c=0/3
//   GetTrackNodeHandleByLayerByIndex                             @ 0068a964  body=40, c=0/3
//   GetTrackNodeHandleByPosition                                 @ 0068a6b0  body=61, c=0/4
//   GetTrackNodeIndexByHandle                                    @ 0068aec0  body=54, c=0/3
//   GetTrackNodeIndexByName                                      @ 0068aef8  body=49, c=0/3
//   GetTrackNodeLayerByHandle                                    @ 0068a9e4  body=31, c=0/2
//   GetTrackNodeNameByHandle                                     @ 0068ac4c  body=74, c=0/5
//   GetTrackNodeNameByIndex                                      @ 0068af2c  body=69, c=0/5
//   GetTrackNodeNeighbourHandleByHandleByIndex                   @ 0068a8cc  body=43, c=0/3
//   GetTrackNodeNeighboursCountByHandle                          @ 0068a8a8  body=34, c=0/2
//   GetTrackNodePathByHandle                                     @ 0068a98c  body=88, c=0/4
//   GetTrackNodePathLength                                       @ 0068ae74  body=34, c=0/2
//   GetTrackNodePositionByHandle                                 @ 0068a8f8  body=68, c=0/2
//   GetTrackNodePositionByIndex                                  @ 0068a6f0  body=121, c=0/3
//   GetTrackNodeTPByIndex                                        @ 0068acf8  body=108, c=0/3
//   GetTrackNodeTPCount                                          @ 0068acd8  body=29, c=0/2
//   GetTrackNodesConnectedByHandle                               @ 0068aa98  body=107, c=0/4
//   GetTrackNodesCountByGroup                                    @ 0068ab04  body=37, c=0/3
//   GetTrackPointAddTraceDist                                    @ 0065764c  body=16, c=0/0
//   SetTrackNodeBoundedByHandle                                  @ 0068ab2c  body=52, c=0/3
//   SetTrackNodeBoundingDirectionByHandle                        @ 0068abbc  body=90, c=0/4
//   SetTrackNodeBoundingPositionByHandle                         @ 0068ab60  body=90, c=0/4
//   SetTrackNodeDistFactorByHandle                               @ 0068ae40  body=52, c=0/3
//   SetTrackNodeEnabledByHandle                                  @ 0068adc8  body=52, c=0/3
//   SetTrackNodeFOVByHandle                                      @ 0068ac18  body=52, c=0/3
//   SetTrackNodeNameByHandle                                     @ 0068ac98  body=61, c=0/4
//   SetTrackNodeNameByIndex                                      @ 0068af74  body=56, c=0/4
//   SetTrackNodePositionByHandle                                 @ 0068aa04  body=60, c=0/4
//   SetTrackPointAddTraceDist                                    @ 0065765c  body=17, c=0/0
//   TrackNodePathExistByHandle                                   @ 0068aa40  body=86, c=0/4
//
// =============================================================== //

// --- AddTrackNode  @0068a5e8  body=51  c=0/3 ---
//   callees: FUN_007e4ba4, FUN_007e5fa8, GetDMScriptRoot


/* DWS-native: function AddTrackNode(const group: String; const x, y, z : Float; const alayer :
   Integer) : Integer */

int __stdcall AddTrackNode(char *group,float x,float y,float z,int alayer)

{
  undefined *puVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 uVar4;
  
  uVar4 = 1;
  puVar1 = GetDMScriptRoot();
  uVar2 = FUN_007e5fa8(*(undefined4 *)
                        (*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4) + 0x5c));
  iVar3 = FUN_007e4ba4(uVar2,group,alayer,uVar4,z,y,x);
  return iVar3;
}


// --- AddTrackNodeCheckPos  @0068a61c  body=53  c=0/3 ---
//   callees: FUN_007e4ba4, FUN_007e5fa8, GetDMScriptRoot


/* DWS-native: function AddTrackNodeCheckPos(const group: String; const x, y, z : Float; const
   alayer : Integer; const checkpos : Boolean) : Integer */

int __stdcall AddTrackNodeCheckPos(char *group,float x,float y,float z,int alayer,bool checkpos)

{
  uint uVar1;
  undefined *puVar2;
  undefined4 uVar3;
  int iVar4;
  
  uVar1 = (uint)checkpos;
  puVar2 = GetDMScriptRoot();
  uVar3 = FUN_007e5fa8(*(undefined4 *)
                        (*(int *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x5c) + 4) + 0x5c));
  iVar4 = FUN_007e4ba4(uVar3,group,alayer,uVar1,z,y,x);
  return iVar4;
}


// --- ClearTrackNodeList  @0068a5c0  body=37  c=0/3 ---
//   callees: FUN_007e5220, FUN_007e5fa8, GetDMScriptRoot


/* DWS-native: procedure ClearTrackNodeList(const group: String) */

void __stdcall ClearTrackNodeList(char *group)

{
  undefined *puVar1;
  undefined4 uVar2;
  
  puVar1 = GetDMScriptRoot();
  uVar2 = FUN_007e5fa8(*(undefined4 *)
                        (*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4) + 0x5c));
  FUN_007e5220(uVar2,group);
  return;
}


// --- DeleteTrackNodeByIndex  @0068ae98  body=37  c=0/3 ---
//   callees: FUN_007e4a64, FUN_007e5fa8, GetDMScriptRoot


/* DWS-native: procedure DeleteTrackNodeByIndex(const index : Integer) */

void __stdcall DeleteTrackNodeByIndex(int index)

{
  undefined *puVar1;
  undefined4 uVar2;
  
  puVar1 = GetDMScriptRoot();
  uVar2 = FUN_007e5fa8(*(undefined4 *)
                        (*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4) + 0x5c));
  FUN_007e4a64(uVar2,index);
  return;
}


// --- GetTrackNodeCount  @0068a654  body=26  c=0/2 ---
//   callees: FUN_007e5fa8, GetDMScriptRoot


/* DWS-native: function GetTrackNodeCount : Integer */

int __stdcall GetTrackNodeCount(void)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007e5fa8(*(undefined4 *)
                        (*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4) + 0x5c));
  return *(int *)(iVar2 + 0xc);
}


// --- GetTrackNodeDistFactorByHandle  @0068adfc  body=66  c=0/3 ---
//   callees: FUN_007063ac, FUN_007e5fa8, GetDMScriptRoot


/* DWS-native: function GetTrackNodeDistFactorByHandle(const tnhandle : Integer) : Float */

float __stdcall GetTrackNodeDistFactorByHandle(int tnhandle)

{
  undefined *puVar1;
  int iVar2;
  float fVar3;
  
  puVar1 = GetDMScriptRoot();
  FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4) + 0x5c));
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063ac(puVar1,tnhandle);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = *(float *)(iVar2 + 0x1c);
  }
  return fVar3;
}


// --- GetTrackNodeEnabledByHandle  @0068ad90  body=53  c=0/3 ---
//   callees: FUN_007063ac, FUN_007e5fa8, GetDMScriptRoot


/* DWS-native: function GetTrackNodeEnabledByHandle(const tnhandle : Integer) : Boolean */

bool __stdcall GetTrackNodeEnabledByHandle(int tnhandle)

{
  undefined1 uVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x5c) + 4) + 0x5c));
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_007063ac(puVar2,tnhandle);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar3 + 0x4c);
  }
  return (bool)uVar1;
}


// --- GetTrackNodeHandleByGOHandle  @0068a76c  body=80  c=0/5 ---
//   callees: FUN_007e4d2c, FUN_007e5fa8, FUN_00890d28, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetTrackNodeHandleByGOHandle(const gohandle : Integer) : Integer */

int __stdcall GetTrackNodeHandleByGOHandle(int gohandle)

{
  undefined *puVar1;
  TGameObject *pTVar2;
  undefined4 uVar3;
  int unaff_ESI;
  undefined1 local_10 [12];
  
  puVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle(puVar1,gohandle);
  if (pTVar2 != (TGameObject *)0x0) {
    FUN_00890d28(pTVar2->transform,local_10);
    puVar1 = GetDMScriptRoot();
    uVar3 = FUN_007e5fa8(*(undefined4 *)
                          (*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4) + 0x5c));
    unaff_ESI = FUN_007e4d2c(uVar3,local_10);
  }
  return unaff_ESI;
}


// --- GetTrackNodeHandleByIndex  @0068a670  body=61  c=0/3 ---
//   callees: FUN_007e4a40, FUN_007e5fa8, GetDMScriptRoot


/* DWS-native: function GetTrackNodeHandleByIndex(const index : Integer) : Integer */

int __stdcall GetTrackNodeHandleByIndex(int index)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007e5fa8(*(undefined4 *)
                        (*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4) + 0x5c));
  if ((index < 0) || (*(int *)(iVar2 + 0xc) <= index)) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007e4a40(iVar2,index);
  }
  return iVar2;
}


// --- GetTrackNodeHandleByLayerByIndex  @0068a964  body=40  c=0/3 ---
//   callees: FUN_007e5d1c, FUN_007e5fa8, GetDMScriptRoot


/* DWS-native: function GetTrackNodeHandleByLayerByIndex(const layer, index : Integer) : Integer */

int __stdcall GetTrackNodeHandleByLayerByIndex(int layer,int index)

{
  undefined *puVar1;
  undefined4 uVar2;
  int iVar3;
  
  puVar1 = GetDMScriptRoot();
  uVar2 = FUN_007e5fa8(*(undefined4 *)
                        (*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4) + 0x5c));
  iVar3 = FUN_007e5d1c(uVar2,layer,index);
  return iVar3;
}


// --- GetTrackNodeHandleByPosition  @0068a6b0  body=61  c=0/4 ---
//   callees: FUN_004a2144, FUN_007e4d2c, FUN_007e5fa8, GetDMScriptRoot


/* DWS-native: function GetTrackNodeHandleByPosition(const x, y, z : Float) : Integer */

int __stdcall GetTrackNodeHandleByPosition(float x,float y,float z)

{
  undefined *puVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 in_ECX;
  undefined4 in_EDX;
  undefined1 *puVar4;
  undefined1 local_10 [12];
  
  FUN_004a2144(local_10,in_EDX,in_ECX,z,y,x);
  puVar4 = local_10;
  puVar1 = GetDMScriptRoot();
  uVar2 = FUN_007e5fa8(*(undefined4 *)
                        (*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4) + 0x5c));
  iVar3 = FUN_007e4d2c(uVar2,puVar4);
  return iVar3;
}


// --- GetTrackNodeIndexByHandle  @0068aec0  body=54  c=0/3 ---
//   callees: FUN_007063ac, FUN_007e5fa8, GetDMScriptRoot


/* DWS-native: function GetTrackNodeIndexByHandle(const tnhandle : Integer) : Integer */

int __stdcall GetTrackNodeIndexByHandle(int tnhandle)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4) + 0x5c));
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063ac(puVar1,tnhandle);
  if (iVar2 == 0) {
    iVar2 = -1;
  }
  else {
    iVar2 = *(int *)(iVar2 + 4);
  }
  return iVar2;
}


// --- GetTrackNodeIndexByName  @0068aef8  body=49  c=0/3 ---
//   callees: FUN_007e4ca8, FUN_007e5fa8, GetDMScriptRoot


/* DWS-native: function GetTrackNodeIndexByName(const name : String) : Integer */

int __stdcall GetTrackNodeIndexByName(char *name)

{
  undefined *puVar1;
  undefined4 uVar2;
  int iVar3;
  
  puVar1 = GetDMScriptRoot();
  uVar2 = FUN_007e5fa8(*(undefined4 *)
                        (*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4) + 0x5c));
  iVar3 = FUN_007e4ca8(uVar2,name);
  if (iVar3 == 0) {
    iVar3 = -1;
  }
  else {
    iVar3 = *(int *)(iVar3 + 4);
  }
  return iVar3;
}


// --- GetTrackNodeLayerByHandle  @0068a9e4  body=31  c=0/2 ---
//   callees: FUN_007063ac, GetDMScriptRoot


/* DWS-native: function GetTrackNodeLayerByHandle(const tnhandle: Integer) : Integer */

int __stdcall GetTrackNodeLayerByHandle(int tnhandle)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063ac(puVar1,tnhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(iVar2 + 0x20);
  }
  return iVar2;
}


// --- GetTrackNodeNameByHandle  @0068ac4c  body=74  c=0/5 ---
//   callees: FUN_007063ac, FUN_007e5fa8, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetTrackNodeNameByHandle(const tnhandle : Integer) : String */

char * __stdcall GetTrackNodeNameByHandle(int tnhandle)

{
  undefined *puVar1;
  int iVar2;
  undefined4 in_stack_00000008;
  
  puVar1 = GetDMScriptRoot();
  FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4) + 0x5c));
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063ac(puVar1,in_stack_00000008);
  if (iVar2 == 0) {
    tnhandle = (int)_System_LStrClr((char **)tnhandle);
  }
  else {
    _System_LStrAsg((char **)tnhandle,*(char **)(iVar2 + 8));
  }
  return (char *)tnhandle;
}


// --- GetTrackNodeNameByIndex  @0068af2c  body=69  c=0/5 ---
//   callees: FUN_007e4a40, FUN_007e5fa8, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetTrackNodeNameByIndex(const index : Integer) : String */

char * __stdcall GetTrackNodeNameByIndex(int index)

{
  undefined *puVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 in_stack_00000008;
  
  puVar1 = GetDMScriptRoot();
  uVar2 = FUN_007e5fa8(*(undefined4 *)
                        (*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4) + 0x5c));
  iVar3 = FUN_007e4a40(uVar2,in_stack_00000008);
  if (iVar3 == 0) {
    index = (int)_System_LStrClr((char **)index);
  }
  else {
    _System_LStrAsg((char **)index,*(char **)(iVar3 + 8));
  }
  return (char *)index;
}


// --- GetTrackNodeNeighbourHandleByHandleByIndex  @0068a8cc  body=43  c=0/3 ---
//   callees: FUN_007063ac, GetDMScriptRoot, _TList_GetItem


/* DWS-native: function GetTrackNodeNeighbourHandleByHandleByIndex(const tnhandle, index : Integer)
   : Integer */

int __stdcall GetTrackNodeNeighbourHandleByHandleByIndex(int tnhandle,int index)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063ac(puVar1,tnhandle);
  if (iVar2 == 0) {
    puVar1 = (undefined *)0x0;
  }
  else {
    puVar1 = _TList_GetItem(*(undefined **)(iVar2 + 0x28),index);
  }
  return (int)puVar1;
}


// --- GetTrackNodeNeighboursCountByHandle  @0068a8a8  body=34  c=0/2 ---
//   callees: FUN_007063ac, GetDMScriptRoot


/* DWS-native: function GetTrackNodeNeighboursCountByHandle(const tnhandle : Integer) : Integer */

int __stdcall GetTrackNodeNeighboursCountByHandle(int tnhandle)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063ac(puVar1,tnhandle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(*(int *)(iVar2 + 0x28) + 8);
  }
  return iVar2;
}


// --- GetTrackNodePathByHandle  @0068a98c  body=88  c=0/4 ---
//   callees: FUN_007063ac, FUN_007e56bc, FUN_007e5fa8, GetDMScriptRoot


/* DWS-native: function GetTrackNodePathByHandle(const tnhandle1, tnhandle2 : Integer) : Boolean */

bool __stdcall GetTrackNodePathByHandle(int tnhandle1,int tnhandle2)

{
  undefined1 uVar1;
  undefined *puVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  
  puVar2 = GetDMScriptRoot();
  uVar3 = FUN_007e5fa8(*(undefined4 *)
                        (*(int *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x5c) + 4) + 0x5c));
  puVar2 = GetDMScriptRoot();
  iVar4 = FUN_007063ac(puVar2,tnhandle1);
  puVar2 = GetDMScriptRoot();
  iVar5 = FUN_007063ac(puVar2,tnhandle2);
  if ((iVar4 == 0) || (iVar5 == 0)) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007e56bc(uVar3,iVar4,iVar5,1);
  }
  return (bool)uVar1;
}


// --- GetTrackNodePathLength  @0068ae74  body=34  c=0/2 ---
//   callees: FUN_007e5fa8, GetDMScriptRoot


/* DWS-native: function GetTrackNodePathLength : Float */

float __stdcall GetTrackNodePathLength(void)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007e5fa8(*(undefined4 *)
                        (*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4) + 0x5c));
  return *(float *)(iVar2 + 0x24);
}


// --- GetTrackNodePositionByHandle  @0068a8f8  body=68  c=0/2 ---
//   callees: FUN_007063ac, GetDMScriptRoot


/* DWS-native: procedure GetTrackNodePositionByHandle(const tnhandle : Integer; var x, y, z : Float)
    */

void __stdcall GetTrackNodePositionByHandle(int tnhandle,float *x,float y,float z)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063ac(puVar1,tnhandle);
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


// --- GetTrackNodePositionByIndex  @0068a6f0  body=121  c=0/3 ---
//   callees: FUN_007e4a40, FUN_007e5fa8, GetDMScriptRoot


/* DWS-native: procedure GetTrackNodePositionByIndex(const index : Integer; var x, y, z : Float) */

void __stdcall GetTrackNodePositionByIndex(int index,float *x,float y,float z)

{
  undefined *puVar1;
  int iVar2;
  int iVar3;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007e5fa8(*(undefined4 *)
                        (*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4) + 0x5c));
  if ((index < 0) || (*(int *)(iVar2 + 0xc) <= index)) {
    *x = 0.0;
    *(undefined4 *)y = 0;
    *(undefined4 *)z = 0;
  }
  else {
    iVar3 = FUN_007e4a40(iVar2,index);
    *x = *(float *)(iVar3 + 0x10);
    iVar3 = FUN_007e4a40(iVar2,index);
    *(undefined4 *)y = *(undefined4 *)(iVar3 + 0x14);
    iVar2 = FUN_007e4a40(iVar2,index);
    *(undefined4 *)z = *(undefined4 *)(iVar2 + 0x18);
  }
  return;
}


// --- GetTrackNodeTPByIndex  @0068acf8  body=108  c=0/3 ---
//   callees: FUN_004a9d98, FUN_007e5fa8, GetDMScriptRoot


/* DWS-native: procedure GetTrackNodeTPByIndex(const tpIndex : Integer; var x, y : Float) */

void __stdcall GetTrackNodeTPByIndex(int tpIndex,float *x,float y)

{
  undefined *puVar1;
  int iVar2;
  float local_10 [2];
  undefined4 local_8;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007e5fa8(*(undefined4 *)
                        (*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4) + 0x5c));
  if (tpIndex < *(int *)(*(int *)(iVar2 + 0x1c) + 8)) {
    FUN_004a9d98(*(undefined4 *)(iVar2 + 0x1c),tpIndex,local_10);
    *x = local_10[0];
    FUN_004a9d98(*(undefined4 *)(iVar2 + 0x1c),tpIndex,local_10);
    *(undefined4 *)y = local_8;
  }
  else {
    *x = 0.0;
    *(undefined4 *)y = 0;
  }
  return;
}


// --- GetTrackNodeTPCount  @0068acd8  body=29  c=0/2 ---
//   callees: FUN_007e5fa8, GetDMScriptRoot


/* DWS-native: function GetTrackNodeTPCount : Integer */

int __stdcall GetTrackNodeTPCount(void)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007e5fa8(*(undefined4 *)
                        (*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4) + 0x5c));
  return *(int *)(*(int *)(iVar2 + 0x1c) + 8);
}


// --- GetTrackNodesConnectedByHandle  @0068aa98  body=107  c=0/4 ---
//   callees: FUN_00424dac, FUN_007063ac, FUN_007e5fa8, GetDMScriptRoot


/* DWS-native: function GetTrackNodesConnectedByHandle(const tnhandle1, tnhandle2 : Integer) :
   Boolean */

bool __stdcall GetTrackNodesConnectedByHandle(int tnhandle1,int tnhandle2)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  int iVar4;
  uint uVar5;
  
  puVar2 = GetDMScriptRoot();
  FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x5c) + 4) + 0x5c));
  puVar2 = GetDMScriptRoot();
  iVar3 = FUN_007063ac(puVar2,tnhandle1);
  puVar2 = GetDMScriptRoot();
  iVar4 = FUN_007063ac(puVar2,tnhandle2);
  if ((iVar3 == 0) || (iVar4 == 0)) {
    bVar1 = false;
  }
  else {
    uVar5 = FUN_00424dac(*(undefined4 *)(iVar3 + 0x28),iVar4);
    if ((0x7fffffff < uVar5) &&
       (iVar3 = FUN_00424dac(*(undefined4 *)(iVar4 + 0x28),iVar3), iVar3 < 0)) {
      return false;
    }
    bVar1 = true;
  }
  return bVar1;
}


// --- GetTrackNodesCountByGroup  @0068ab04  body=37  c=0/3 ---
//   callees: FUN_007e5e24, FUN_007e5fa8, GetDMScriptRoot


/* DWS-native: function GetTrackNodesCountByGroup(const agroup : String) : Integer */

int __stdcall GetTrackNodesCountByGroup(char *agroup)

{
  undefined *puVar1;
  undefined4 uVar2;
  int iVar3;
  
  puVar1 = GetDMScriptRoot();
  uVar2 = FUN_007e5fa8(*(undefined4 *)
                        (*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4) + 0x5c));
  iVar3 = FUN_007e5e24(uVar2,agroup);
  return iVar3;
}


// --- GetTrackPointAddTraceDist  @0065764c  body=16  c=0/0 ---


/* DWS-native: function GetTrackPointAddTraceDist: Float */

float __stdcall GetTrackPointAddTraceDist(void)

{
  return *(float *)PTR_DAT_008fcaf8;
}


// --- SetTrackNodeBoundedByHandle  @0068ab2c  body=52  c=0/3 ---
//   callees: FUN_007063ac, FUN_007e5fa8, GetDMScriptRoot


/* DWS-native: procedure SetTrackNodeBoundedByHandle(const tnhandle : Integer; const cbounded :
   Boolean) */

void __stdcall SetTrackNodeBoundedByHandle(int tnhandle,bool cbounded)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4) + 0x5c));
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063ac(puVar1,tnhandle);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x2c) = cbounded;
  }
  return;
}


// --- SetTrackNodeBoundingDirectionByHandle  @0068abbc  body=90  c=0/4 ---
//   callees: FUN_004a2144, FUN_007063ac, FUN_007e5fa8, GetDMScriptRoot


/* DWS-native: procedure SetTrackNodeBoundingDirectionByHandle(const tnhandle : Integer; const dirx,
   diry, dirz : Float) */

void __stdcall SetTrackNodeBoundingDirectionByHandle(int tnhandle,float dirx,float diry,float dirz)

{
  undefined *puVar1;
  int iVar2;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puVar1 = GetDMScriptRoot();
  FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4) + 0x5c));
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063ac(puVar1,tnhandle);
  if (iVar2 != 0) {
    FUN_004a2144(&local_10);
    *(undefined4 *)(iVar2 + 0x3c) = local_10;
    *(undefined4 *)(iVar2 + 0x40) = local_c;
    *(undefined4 *)(iVar2 + 0x44) = local_8;
  }
  return;
}


// --- SetTrackNodeBoundingPositionByHandle  @0068ab60  body=90  c=0/4 ---
//   callees: FUN_004a2144, FUN_007063ac, FUN_007e5fa8, GetDMScriptRoot


/* DWS-native: procedure SetTrackNodeBoundingPositionByHandle(const tnhandle : Integer; const posx,
   posy, posz : Float) */

void __stdcall SetTrackNodeBoundingPositionByHandle(int tnhandle,float posx,float posy,float posz)

{
  undefined *puVar1;
  int iVar2;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puVar1 = GetDMScriptRoot();
  FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4) + 0x5c));
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063ac(puVar1,tnhandle);
  if (iVar2 != 0) {
    FUN_004a2144(&local_10);
    *(undefined4 *)(iVar2 + 0x30) = local_10;
    *(undefined4 *)(iVar2 + 0x34) = local_c;
    *(undefined4 *)(iVar2 + 0x38) = local_8;
  }
  return;
}


// --- SetTrackNodeDistFactorByHandle  @0068ae40  body=52  c=0/3 ---
//   callees: FUN_007063ac, FUN_007e5fa8, GetDMScriptRoot


/* DWS-native: procedure SetTrackNodeDistFactorByHandle(const tnhandle : Integer; const adistfactor
   : Float) */

void __stdcall SetTrackNodeDistFactorByHandle(int tnhandle,float adistfactor)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4) + 0x5c));
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063ac(puVar1,tnhandle);
  if (iVar2 != 0) {
    *(float *)(iVar2 + 0x1c) = adistfactor;
  }
  return;
}


// --- SetTrackNodeEnabledByHandle  @0068adc8  body=52  c=0/3 ---
//   callees: FUN_007063ac, FUN_007e5fa8, GetDMScriptRoot


/* DWS-native: procedure SetTrackNodeEnabledByHandle(const tnhandle : Integer; const aenabled :
   Boolean) */

void __stdcall SetTrackNodeEnabledByHandle(int tnhandle,bool aenabled)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4) + 0x5c));
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063ac(puVar1,tnhandle);
  if (iVar2 != 0) {
    *(bool *)(iVar2 + 0x4c) = aenabled;
  }
  return;
}


// --- SetTrackNodeFOVByHandle  @0068ac18  body=52  c=0/3 ---
//   callees: FUN_007063ac, FUN_007e5fa8, GetDMScriptRoot


/* DWS-native: procedure SetTrackNodeFOVByHandle(const tnhandle : Integer; const fov : Float) */

void __stdcall SetTrackNodeFOVByHandle(int tnhandle,float fov)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4) + 0x5c));
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063ac(puVar1,tnhandle);
  if (iVar2 != 0) {
    *(float *)(iVar2 + 0x48) = fov;
  }
  return;
}


// --- SetTrackNodeNameByHandle  @0068ac98  body=61  c=0/4 ---
//   callees: FUN_007063ac, FUN_007e5fa8, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure SetTrackNodeNameByHandle(const tnhandle : Integer; const aname : String) */

void __stdcall SetTrackNodeNameByHandle(int tnhandle,char *aname)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  FUN_007e5fa8(*(undefined4 *)(*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4) + 0x5c));
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063ac(puVar1,tnhandle);
  if (iVar2 != 0) {
    _System_LStrAsg((char **)(iVar2 + 8),aname);
  }
  return;
}


// --- SetTrackNodeNameByIndex  @0068af74  body=56  c=0/4 ---
//   callees: FUN_007e4a40, FUN_007e5fa8, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure SetTrackNodeNameByIndex(const index : Integer; const name : String) */

void __stdcall SetTrackNodeNameByIndex(int index,char *name)

{
  undefined *puVar1;
  undefined4 uVar2;
  int iVar3;
  
  puVar1 = GetDMScriptRoot();
  uVar2 = FUN_007e5fa8(*(undefined4 *)
                        (*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4) + 0x5c));
  iVar3 = FUN_007e4a40(uVar2,index);
  if (iVar3 != 0) {
    _System_LStrAsg((char **)(iVar3 + 8),name);
  }
  return;
}


// --- SetTrackNodePositionByHandle  @0068aa04  body=60  c=0/4 ---
//   callees: FUN_004a2144, FUN_007063ac, FUN_007e4758, GetDMScriptRoot


/* DWS-native: procedure SetTrackNodePositionByHandle(const tnhandle : Integer; x, y, z : Float) */

void __stdcall SetTrackNodePositionByHandle(int tnhandle,float x,float y,float z)

{
  undefined *puVar1;
  int iVar2;
  undefined1 local_10 [12];
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_007063ac(puVar1,tnhandle);
  if (iVar2 != 0) {
    FUN_004a2144(local_10);
    FUN_007e4758(iVar2,local_10);
  }
  return;
}


// --- SetTrackPointAddTraceDist  @0065765c  body=17  c=0/0 ---


/* DWS-native: procedure SetTrackPointAddTraceDist(dist: Float) */

void __stdcall SetTrackPointAddTraceDist(float dist)

{
  *(float *)PTR_DAT_008fcaf8 = dist;
  return;
}


// --- TrackNodePathExistByHandle  @0068aa40  body=86  c=0/4 ---
//   callees: FUN_007063ac, FUN_007e56fc, FUN_007e5fa8, GetDMScriptRoot


/* DWS-native: function TrackNodePathExistByHandle(const tnhandle1, tnhandle2 : Integer) : Boolean
    */

bool __stdcall TrackNodePathExistByHandle(int tnhandle1,int tnhandle2)

{
  undefined1 uVar1;
  undefined *puVar2;
  undefined4 uVar3;
  int iVar4;
  int iVar5;
  
  puVar2 = GetDMScriptRoot();
  uVar3 = FUN_007e5fa8(*(undefined4 *)
                        (*(int *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x5c) + 4) + 0x5c));
  puVar2 = GetDMScriptRoot();
  iVar4 = FUN_007063ac(puVar2,tnhandle1);
  puVar2 = GetDMScriptRoot();
  iVar5 = FUN_007063ac(puVar2,tnhandle2);
  if ((iVar4 == 0) || (iVar5 == 0)) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007e56fc(uVar3,iVar4,iVar5);
  }
  return (bool)uVar1;
}


