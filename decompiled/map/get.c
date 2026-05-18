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
  int iVar1;
  float fVar2;
  
  iVar1 = GetDMScriptRoot();
  FUN_00739bf8(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x5c));
  fVar2 = (float)FUN_00811e70();
  return fVar2;
}


// --- MapGetAngleByAxisZ  @0068b6fc  body=46  c=0/3 ---
//   callees: FUN_00739bf8, FUN_00811ed4, GetDMScriptRoot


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


// --- MapGetInfoStructReset  @0068a558  body=18  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function MapGetInfoStructReset : Boolean */

bool __stdcall MapGetInfoStructReset(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x8d);
}


// --- MapGetInfoStructStore  @0068a528  body=18  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function MapGetInfoStructStore : Boolean */

bool __stdcall MapGetInfoStructStore(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x8c);
}


// --- MapGetInitMachineFileName  @0068a56c  body=32  c=0/2 ---
//   callees: GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function MapGetInitMachineFileName : String */

char * __stdcall MapGetInitMachineFileName(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  pcVar2 = (char *)_System_LStrAsg(in_stack_00000004,
                                   *(undefined4 *)
                                    (*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x58) + 0x20
                                    ));
  return pcVar2;
}


// --- MapGetInitState  @0068a3b4  body=29  c=0/2 ---
//   callees: GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function MapGetInitState : String */

char * __stdcall MapGetInitState(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  pcVar2 = (char *)_System_LStrAsg(in_stack_00000004,
                                   *(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x44));
  return pcVar2;
}


// --- MapGetLoadFullState  @0068a474  body=29  c=0/2 ---
//   callees: GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function MapGetLoadFullState : String */

char * __stdcall MapGetLoadFullState(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  pcVar2 = (char *)_System_LStrAsg(in_stack_00000004,
                                   *(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x50));
  return pcVar2;
}


// --- MapGetLoadState  @0068a434  body=29  c=0/2 ---
//   callees: GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function MapGetLoadState : String */

char * __stdcall MapGetLoadState(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  pcVar2 = (char *)_System_LStrAsg(in_stack_00000004,
                                   *(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x4c));
  return pcVar2;
}


// --- MapGetSaveState  @0068a3f4  body=29  c=0/2 ---
//   callees: GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function MapGetSaveState : String */

char * __stdcall MapGetSaveState(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  pcVar2 = (char *)_System_LStrAsg(in_stack_00000004,
                                   *(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x48));
  return pcVar2;
}


// --- MapGetStackStore  @0068a4d4  body=15  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function MapGetStackStore : Boolean */

bool __stdcall MapGetStackStore(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x54);
}


// --- MapGetStateMachineReset  @0068a4fc  body=15  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function MapGetStateMachineReset : Boolean */

bool __stdcall MapGetStateMachineReset(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x55);
}


// --- MapGetStateMachineStore  @0068a4ac  body=15  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function MapGetStateMachineStore : Boolean */

bool __stdcall MapGetStateMachineStore(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x56);
}


// --- MapGetTileBlockByTileIndex  @0068b5fc  body=94  c=0/6 ---
//   callees: FUN_00576e34, FUN_0082e2f4, FUN_0082e3dc, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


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
      pcVar3 = (char *)_System_LStrAsg(index,*(undefined4 *)(iVar1 + 0x18));
      return pcVar3;
    }
  }
  pcVar3 = (char *)_System_LStrClr(index);
  return pcVar3;
}


// --- MapGetTileIndexByTileBlock  @0068b65c  body=111  c=0/5 ---
//   callees: FUN_0040be30, FUN_00576e34, FUN_0082e2f4, FUN_0082e3dc, GetDMScriptRoot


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


