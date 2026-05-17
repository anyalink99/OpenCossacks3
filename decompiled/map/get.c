// =============================================================== //
// Bucket: map/get
// Functions: 14
// =============================================================== //
//
// Table of contents:
//   MapGetAngleByAxisX                                           @ 0068b6cc  body=46, callers=0
//   MapGetAngleByAxisZ                                           @ 0068b6fc  body=46, callers=0
//   MapGetInfoStructReset                                        @ 0068a558  body=18, callers=0
//   MapGetInfoStructStore                                        @ 0068a528  body=18, callers=0
//   MapGetInitMachineFileName                                    @ 0068a56c  body=32, callers=0
//   MapGetInitState                                              @ 0068a3b4  body=29, callers=0
//   MapGetLoadFullState                                          @ 0068a474  body=29, callers=0
//   MapGetLoadState                                              @ 0068a434  body=29, callers=0
//   MapGetSaveState                                              @ 0068a3f4  body=29, callers=0
//   MapGetStackStore                                             @ 0068a4d4  body=15, callers=0
//   MapGetStateMachineReset                                      @ 0068a4fc  body=15, callers=0
//   MapGetStateMachineStore                                      @ 0068a4ac  body=15, callers=0
//   MapGetTileBlockByTileIndex                                   @ 0068b5fc  body=94, callers=0
//   MapGetTileIndexByTileBlock                                   @ 0068b65c  body=111, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      0068b6cc
// name:      MapGetAngleByAxisX
// signature: DWS-native: function MapGetAngleByAxisX(const x, z, dx : Float) : Float
// body_size: 46
// callers (0): (none)
// callees (3): FUN_00739bf8, FUN_00811e70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function MapGetAngleByAxisX(const x, z, dx : Float) : Float */

float __stdcall MapGetAngleByAxisX(float x,float z,float dx)

{
  int iVar1;
  float fVar2;
  
  iVar1 = GetDMScriptRoot();
  FUN_00739bf8(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x5c));
  fVar2 = (float)FUN_00811e70();
  return fVar2;
}


// ====================================================================== //
// addr:      0068b6fc
// name:      MapGetAngleByAxisZ
// signature: DWS-native: function MapGetAngleByAxisZ(const x, z, dz : Float) : Float
// body_size: 46
// callers (0): (none)
// callees (3): FUN_00739bf8, FUN_00811ed4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function MapGetAngleByAxisZ(const x, z, dz : Float) : Float */

float __stdcall MapGetAngleByAxisZ(float x,float z,float dz)

{
  int iVar1;
  float fVar2;
  
  iVar1 = GetDMScriptRoot();
  FUN_00739bf8(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x5c));
  fVar2 = (float)FUN_00811ed4();
  return fVar2;
}


// ====================================================================== //
// addr:      0068a558
// name:      MapGetInfoStructReset
// signature: DWS-native: function MapGetInfoStructReset : Boolean
// body_size: 18
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function MapGetInfoStructReset : Boolean */

bool __stdcall MapGetInfoStructReset(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x8d);
}


// ====================================================================== //
// addr:      0068a528
// name:      MapGetInfoStructStore
// signature: DWS-native: function MapGetInfoStructStore : Boolean
// body_size: 18
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function MapGetInfoStructStore : Boolean */

bool __stdcall MapGetInfoStructStore(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x8c);
}


// ====================================================================== //
// addr:      0068a56c
// name:      MapGetInitMachineFileName
// signature: DWS-native: function MapGetInitMachineFileName : String
// body_size: 32
// callers (0): (none)
// callees (2): FUN_00405454, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function MapGetInitMachineFileName : String */

char * __stdcall MapGetInitMachineFileName(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,
                                *(undefined4 *)
                                 (*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x58) + 0x20));
  return pcVar2;
}


// ====================================================================== //
// addr:      0068a3b4
// name:      MapGetInitState
// signature: DWS-native: function MapGetInitState : String
// body_size: 29
// callers (0): (none)
// callees (2): FUN_00405454, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function MapGetInitState : String */

char * __stdcall MapGetInitState(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,
                                *(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x44));
  return pcVar2;
}


// ====================================================================== //
// addr:      0068a474
// name:      MapGetLoadFullState
// signature: DWS-native: function MapGetLoadFullState : String
// body_size: 29
// callers (0): (none)
// callees (2): FUN_00405454, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function MapGetLoadFullState : String */

char * __stdcall MapGetLoadFullState(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,
                                *(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x50));
  return pcVar2;
}


// ====================================================================== //
// addr:      0068a434
// name:      MapGetLoadState
// signature: DWS-native: function MapGetLoadState : String
// body_size: 29
// callers (0): (none)
// callees (2): FUN_00405454, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function MapGetLoadState : String */

char * __stdcall MapGetLoadState(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,
                                *(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x4c));
  return pcVar2;
}


// ====================================================================== //
// addr:      0068a3f4
// name:      MapGetSaveState
// signature: DWS-native: function MapGetSaveState : String
// body_size: 29
// callers (0): (none)
// callees (2): FUN_00405454, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function MapGetSaveState : String */

char * __stdcall MapGetSaveState(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  pcVar2 = (char *)FUN_00405454(in_stack_00000004,
                                *(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x48));
  return pcVar2;
}


// ====================================================================== //
// addr:      0068a4d4
// name:      MapGetStackStore
// signature: DWS-native: function MapGetStackStore : Boolean
// body_size: 15
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function MapGetStackStore : Boolean */

bool __stdcall MapGetStackStore(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x54);
}


// ====================================================================== //
// addr:      0068a4fc
// name:      MapGetStateMachineReset
// signature: DWS-native: function MapGetStateMachineReset : Boolean
// body_size: 15
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function MapGetStateMachineReset : Boolean */

bool __stdcall MapGetStateMachineReset(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x55);
}


// ====================================================================== //
// addr:      0068a4ac
// name:      MapGetStateMachineStore
// signature: DWS-native: function MapGetStateMachineStore : Boolean
// body_size: 15
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function MapGetStateMachineStore : Boolean */

bool __stdcall MapGetStateMachineStore(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x56);
}


// ====================================================================== //
// addr:      0068b5fc
// name:      MapGetTileBlockByTileIndex
// signature: DWS-native: function MapGetTileBlockByTileIndex(const index : Integer) : String
// body_size: 94
// callers (0): (none)
// callees (6): FUN_00405400, FUN_00405454, FUN_00576e34, FUN_0082e2f4, FUN_0082e3dc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function MapGetTileBlockByTileIndex(const index : Integer) : String */

char * __stdcall MapGetTileBlockByTileIndex(int index)

{
  int iVar1;
  undefined4 uVar2;
  char *pcVar3;
  int in_stack_00000008;
  
  if (-1 < in_stack_00000008) {
    iVar1 = GetDMScriptRoot();
    FUN_00576e34(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x18));
    iVar1 = FUN_0082e3dc();
    if (in_stack_00000008 < iVar1) {
      iVar1 = GetDMScriptRoot();
      uVar2 = FUN_00576e34(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x18));
      iVar1 = FUN_0082e2f4(uVar2,in_stack_00000008);
      pcVar3 = (char *)FUN_00405454(index,*(undefined4 *)(iVar1 + 0x18));
      return pcVar3;
    }
  }
  pcVar3 = (char *)FUN_00405400(index);
  return pcVar3;
}


// ====================================================================== //
// addr:      0068b65c
// name:      MapGetTileIndexByTileBlock
// signature: DWS-native: function MapGetTileIndexByTileBlock(const tile : String): Integer
// body_size: 111
// callers (0): (none)
// callees (5): FUN_0040be30, FUN_00576e34, FUN_0082e2f4, FUN_0082e3dc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function MapGetTileIndexByTileBlock(const tile : String): Integer */

int __stdcall MapGetTileIndexByTileBlock(char *tile)

{
  char cVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  int iVar5;
  
  iVar2 = GetDMScriptRoot();
  FUN_00576e34(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x5c) + 0x18));
  iVar2 = FUN_0082e3dc();
  if (-1 < iVar2 + -1) {
    iVar5 = 0;
    do {
      iVar3 = GetDMScriptRoot();
      uVar4 = FUN_00576e34(*(undefined4 *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x5c) + 0x18));
      iVar3 = FUN_0082e2f4(uVar4,iVar5);
      cVar1 = FUN_0040be30(tile,*(undefined4 *)(iVar3 + 0x18));
      if (cVar1 != '\0') {
        return iVar5;
      }
      iVar5 = iVar5 + 1;
      iVar2 = iVar2 + -1;
    } while (iVar2 != 0);
  }
  return -1;
}


