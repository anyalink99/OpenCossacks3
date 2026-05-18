// =============================================================== //
// Bucket: map/get
// Functions: 14
// =============================================================== //
//
// Table of contents:
//   MapGetAngleByAxisX                                           @ 0068b6cc  body=46, c=0/3
//   MapGetAngleByAxisZ                                           @ 0068b6fc  body=46, c=0/3
//   MapGetInfoStructReset                                        @ 0068a558  body=18, c=0/1
//   MapGetInfoStructStore                                        @ 0068a528  body=18, c=0/1
//   MapGetInitMachineFileName                                    @ 0068a56c  body=32, c=0/2
//   MapGetInitState                                              @ 0068a3b4  body=29, c=0/2
//   MapGetLoadFullState                                          @ 0068a474  body=29, c=0/2
//   MapGetLoadState                                              @ 0068a434  body=29, c=0/2
//   MapGetSaveState                                              @ 0068a3f4  body=29, c=0/2
//   MapGetStackStore                                             @ 0068a4d4  body=15, c=0/1
//   MapGetStateMachineReset                                      @ 0068a4fc  body=15, c=0/1
//   MapGetStateMachineStore                                      @ 0068a4ac  body=15, c=0/1
//   MapGetTileBlockByTileIndex                                   @ 0068b5fc  body=94, c=0/6
//   MapGetTileIndexByTileBlock                                   @ 0068b65c  body=111, c=0/5
//
// =============================================================== //

// --- MapGetAngleByAxisX  @0068b6cc  body=46  c=0/3 ---
//   callees: FUN_00739bf8, FUN_00811e70, GetDMScriptRoot


/* DWS-native: function MapGetAngleByAxisX(const x, z, dx : Float) : Float */

float __stdcall MapGetAngleByAxisX(float x,float z,float dx)

{
  undefined *puVar1;
  float fVar2;
  
  puVar1 = GetDMScriptRoot();
  FUN_00739bf8(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x5c));
  fVar2 = (float)FUN_00811e70();
  return fVar2;
}


// --- MapGetAngleByAxisZ  @0068b6fc  body=46  c=0/3 ---
//   callees: FUN_00739bf8, FUN_00811ed4, GetDMScriptRoot


/* DWS-native: function MapGetAngleByAxisZ(const x, z, dz : Float) : Float */

float __stdcall MapGetAngleByAxisZ(float x,float z,float dz)

{
  undefined *puVar1;
  float fVar2;
  
  puVar1 = GetDMScriptRoot();
  FUN_00739bf8(*(undefined4 *)(*(int *)(puVar1 + 0x4c) + 0x5c));
  fVar2 = (float)FUN_00811ed4();
  return fVar2;
}


// --- MapGetInfoStructReset  @0068a558  body=18  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function MapGetInfoStructReset : Boolean */

bool __stdcall MapGetInfoStructReset(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 0x8d);
}


// --- MapGetInfoStructStore  @0068a528  body=18  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function MapGetInfoStructStore : Boolean */

bool __stdcall MapGetInfoStructStore(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 0x8c);
}


// --- MapGetInitMachineFileName  @0068a56c  body=32  c=0/2 ---
//   callees: GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function MapGetInitMachineFileName : String */

char * __stdcall MapGetInitMachineFileName(void)

{
  undefined *puVar1;
  char **in_stack_00000004;
  
  puVar1 = GetDMScriptRoot();
  _System_LStrAsg(in_stack_00000004,
                  *(char **)(*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 0x58) + 0x20));
  return (char *)in_stack_00000004;
}


// --- MapGetInitState  @0068a3b4  body=29  c=0/2 ---
//   callees: GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function MapGetInitState : String */

char * __stdcall MapGetInitState(void)

{
  undefined *puVar1;
  char **in_stack_00000004;
  
  puVar1 = GetDMScriptRoot();
  _System_LStrAsg(in_stack_00000004,*(char **)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 0x44));
  return (char *)in_stack_00000004;
}


// --- MapGetLoadFullState  @0068a474  body=29  c=0/2 ---
//   callees: GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function MapGetLoadFullState : String */

char * __stdcall MapGetLoadFullState(void)

{
  undefined *puVar1;
  char **in_stack_00000004;
  
  puVar1 = GetDMScriptRoot();
  _System_LStrAsg(in_stack_00000004,*(char **)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 0x50));
  return (char *)in_stack_00000004;
}


// --- MapGetLoadState  @0068a434  body=29  c=0/2 ---
//   callees: GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function MapGetLoadState : String */

char * __stdcall MapGetLoadState(void)

{
  undefined *puVar1;
  char **in_stack_00000004;
  
  puVar1 = GetDMScriptRoot();
  _System_LStrAsg(in_stack_00000004,*(char **)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 0x4c));
  return (char *)in_stack_00000004;
}


// --- MapGetSaveState  @0068a3f4  body=29  c=0/2 ---
//   callees: GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function MapGetSaveState : String */

char * __stdcall MapGetSaveState(void)

{
  undefined *puVar1;
  char **in_stack_00000004;
  
  puVar1 = GetDMScriptRoot();
  _System_LStrAsg(in_stack_00000004,*(char **)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 0x48));
  return (char *)in_stack_00000004;
}


// --- MapGetStackStore  @0068a4d4  body=15  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function MapGetStackStore : Boolean */

bool __stdcall MapGetStackStore(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 0x54);
}


// --- MapGetStateMachineReset  @0068a4fc  body=15  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function MapGetStateMachineReset : Boolean */

bool __stdcall MapGetStateMachineReset(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 0x55);
}


// --- MapGetStateMachineStore  @0068a4ac  body=15  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function MapGetStateMachineStore : Boolean */

bool __stdcall MapGetStateMachineStore(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 0x56);
}


// --- MapGetTileBlockByTileIndex  @0068b5fc  body=94  c=0/6 ---
//   callees: FUN_00576e34, FUN_0082e2f4, FUN_0082e3dc, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function MapGetTileBlockByTileIndex(const index : Integer) : String */

char * __stdcall MapGetTileBlockByTileIndex(int index)

{
  undefined *puVar1;
  int iVar2;
  undefined4 uVar3;
  char *pcVar4;
  int in_stack_00000008;
  
  if (-1 < in_stack_00000008) {
    puVar1 = GetDMScriptRoot();
    FUN_00576e34(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 0x18));
    iVar2 = FUN_0082e3dc();
    if (in_stack_00000008 < iVar2) {
      puVar1 = GetDMScriptRoot();
      uVar3 = FUN_00576e34(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 0x18));
      iVar2 = FUN_0082e2f4(uVar3,in_stack_00000008);
      _System_LStrAsg((char **)index,*(char **)(iVar2 + 0x18));
      return (char *)index;
    }
  }
  pcVar4 = _System_LStrClr((char **)index);
  return pcVar4;
}


// --- MapGetTileIndexByTileBlock  @0068b65c  body=111  c=0/5 ---
//   callees: FUN_00576e34, FUN_0082e2f4, FUN_0082e3dc, GetDMScriptRoot, _System_LStrEqu


/* DWS-native: function MapGetTileIndexByTileBlock(const tile : String): Integer */

int __stdcall MapGetTileIndexByTileBlock(char *tile)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  undefined4 uVar4;
  int iVar5;
  int iVar6;
  
  puVar2 = GetDMScriptRoot();
  FUN_00576e34(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x5c) + 0x18));
  iVar3 = FUN_0082e3dc();
  if (-1 < iVar3 + -1) {
    iVar6 = 0;
    do {
      puVar2 = GetDMScriptRoot();
      uVar4 = FUN_00576e34(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x5c) + 0x18));
      iVar5 = FUN_0082e2f4(uVar4,iVar6);
      bVar1 = _System_LStrEqu(tile,*(char **)(iVar5 + 0x18));
      if (bVar1) {
        return iVar6;
      }
      iVar6 = iVar6 + 1;
      iVar3 = iVar3 + -1;
    } while (iVar3 != 0);
  }
  return -1;
}


