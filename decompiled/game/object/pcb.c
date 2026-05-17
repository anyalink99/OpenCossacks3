// =============================================================== //
// Bucket: game/object/pcb
// Functions: 9
// =============================================================== //
//
// Table of contents:
//   GameObjectPCBAddPOByHandle                                   @ 00650bb8  body=91, callers=0
//   GameObjectPCBClearPOByHandle                                 @ 00650c90  body=57, callers=0
//   GameObjectPCBCountPOByHandle                                 @ 00650ccc  body=61, callers=0
//   GameObjectPCBDeletePOByHandle                                @ 00650c14  body=60, callers=0
//   GameObjectPCBGetPOByHandle                                   @ 00650d68  body=70, callers=0
//   GameObjectPCBIndexOfPOByHandle                               @ 00650d0c  body=91, callers=0
//   GameObjectPCBRemovePOByHandle                                @ 00650c50  body=64, callers=0
//   GetGameObjectPCBFullProgressByHandle                         @ 00650b7c  body=59, callers=0
//   SetGameObjectPCBFullProgressByHandle                         @ 00650b40  body=58, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      00650bb8
// name:      GameObjectPCBAddPOByHandle
// signature: DWS-native: function GameObjectPCBAddPOByHandle(gohandle: Integer; const go: Integer): Integer
// body_size: 91
// callers (0): (none)
// callees (5): FUN_004c4a80, FUN_004cc3e4, FUN_00614ea0, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GameObjectPCBAddPOByHandle(gohandle: Integer; const go: Integer): Integer */

int __stdcall GameObjectPCBAddPOByHandle(int gohandle,int go)

{
  undefined4 uVar1;
  int iVar2;
  int in_ECX;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  iVar3 = 0;
  if (iVar2 != 0) {
    uVar1 = FUN_004cc3e4(iVar2);
    iVar3 = FUN_004c4a80(uVar1,&PTR_FUN_00611de8);
  }
  if (iVar3 != 0) {
    uVar1 = GetDMScriptRoot();
    iVar2 = FUN_00706090(uVar1,go);
    if (iVar2 != 0) {
      FUN_00614ea0(iVar3,go);
    }
  }
  return in_ECX;
}


// ====================================================================== //
// addr:      00650c90
// name:      GameObjectPCBClearPOByHandle
// signature: DWS-native: procedure GameObjectPCBClearPOByHandle(gohandle: Integer)
// body_size: 57
// callers (0): (none)
// callees (5): FUN_004c4a80, FUN_004cc3e4, FUN_00614ec4, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectPCBClearPOByHandle(gohandle: Integer) */

void __stdcall GameObjectPCBClearPOByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  iVar3 = 0;
  if (iVar2 != 0) {
    uVar1 = FUN_004cc3e4(iVar2);
    iVar3 = FUN_004c4a80(uVar1,&PTR_FUN_00611de8);
  }
  if (iVar3 != 0) {
    FUN_00614ec4();
  }
  return;
}


// ====================================================================== //
// addr:      00650ccc
// name:      GameObjectPCBCountPOByHandle
// signature: DWS-native: function GameObjectPCBCountPOByHandle(gohandle: Integer): Integer
// body_size: 61
// callers (0): (none)
// callees (5): FUN_004c4a80, FUN_004cc3e4, FUN_00614ed0, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GameObjectPCBCountPOByHandle(gohandle: Integer): Integer */

int __stdcall GameObjectPCBCountPOByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  iVar3 = 0;
  if (iVar2 != 0) {
    uVar1 = FUN_004cc3e4(iVar2);
    iVar3 = FUN_004c4a80(uVar1,&PTR_FUN_00611de8);
  }
  if (iVar3 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_00614ed0();
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00650c14
// name:      GameObjectPCBDeletePOByHandle
// signature: DWS-native: procedure GameObjectPCBDeletePOByHandle(gohandle: Integer; const index: Integer)
// body_size: 60
// callers (0): (none)
// callees (5): FUN_004c4a80, FUN_004cc3e4, FUN_00614eac, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure GameObjectPCBDeletePOByHandle(gohandle: Integer; const index: Integer) */

void __stdcall GameObjectPCBDeletePOByHandle(int gohandle,int index)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  iVar3 = 0;
  if (iVar2 != 0) {
    uVar1 = FUN_004cc3e4(iVar2);
    iVar3 = FUN_004c4a80(uVar1,&PTR_FUN_00611de8);
  }
  if (iVar3 != 0) {
    FUN_00614eac(iVar3,index);
  }
  return;
}


// ====================================================================== //
// addr:      00650d68
// name:      GameObjectPCBGetPOByHandle
// signature: DWS-native: function GameObjectPCBGetPOByHandle(gohandle: Integer; const index: integer): Integer
// body_size: 70
// callers (0): (none)
// callees (5): FUN_004c4a80, FUN_004cc3e4, FUN_006148cc, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GameObjectPCBGetPOByHandle(gohandle: Integer; const index: integer): Integer
    */

int __stdcall GameObjectPCBGetPOByHandle(int gohandle,int index)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  iVar3 = 0;
  if (iVar2 != 0) {
    uVar1 = FUN_004cc3e4(iVar2);
    iVar3 = FUN_004c4a80(uVar1,&PTR_FUN_00611de8);
  }
  if (iVar3 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_006148cc(iVar3,index);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      00650d0c
// name:      GameObjectPCBIndexOfPOByHandle
// signature: DWS-native: function GameObjectPCBIndexOfPOByHandle(gohandle: Integer; const go: Integer): Integer
// body_size: 91
// callers (0): (none)
// callees (5): FUN_004c4a80, FUN_004cc3e4, FUN_00614ed8, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GameObjectPCBIndexOfPOByHandle(gohandle: Integer; const go: Integer):
   Integer */

int __stdcall GameObjectPCBIndexOfPOByHandle(int gohandle,int go)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  iVar3 = 0;
  if (iVar2 != 0) {
    uVar1 = FUN_004cc3e4(iVar2);
    iVar3 = FUN_004c4a80(uVar1,&PTR_FUN_00611de8);
  }
  if (iVar3 != 0) {
    uVar1 = GetDMScriptRoot();
    iVar2 = FUN_00706090(uVar1,go);
    if (iVar2 != 0) {
      iVar2 = FUN_00614ed8(iVar3,go);
      return iVar2;
    }
  }
  return -1;
}


// ====================================================================== //
// addr:      00650c50
// name:      GameObjectPCBRemovePOByHandle
// signature: DWS-native: function GameObjectPCBRemovePOByHandle(gohandle: Integer; const go: Integer): Integer
// body_size: 64
// callers (0): (none)
// callees (5): FUN_004c4a80, FUN_004cc3e4, FUN_00614eb8, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GameObjectPCBRemovePOByHandle(gohandle: Integer; const go: Integer): Integer
    */

int __stdcall GameObjectPCBRemovePOByHandle(int gohandle,int go)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  int unaff_ESI;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  iVar3 = 0;
  if (iVar2 != 0) {
    uVar1 = FUN_004cc3e4(iVar2);
    iVar3 = FUN_004c4a80(uVar1,&PTR_FUN_00611de8);
  }
  if (iVar3 != 0) {
    FUN_00614eb8(iVar3,go);
  }
  return unaff_ESI;
}


// ====================================================================== //
// addr:      00650b7c
// name:      GetGameObjectPCBFullProgressByHandle
// signature: DWS-native: function GetGameObjectPCBFullProgressByHandle(gohandle: Integer): Boolean
// body_size: 59
// callers (0): (none)
// callees (4): FUN_004c4a80, FUN_004cc3e4, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectPCBFullProgressByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectPCBFullProgressByHandle(int gohandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohandle);
  iVar4 = 0;
  if (iVar3 != 0) {
    uVar2 = FUN_004cc3e4(iVar3);
    iVar4 = FUN_004c4a80(uVar2,&PTR_FUN_00611de8);
  }
  if (iVar4 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar4 + 0xc);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00650b40
// name:      SetGameObjectPCBFullProgressByHandle
// signature: DWS-native: procedure SetGameObjectPCBFullProgressByHandle(gohandle: Integer; const fullprogress: Boolean)
// body_size: 58
// callers (0): (none)
// callees (4): FUN_004c4a80, FUN_004cc3e4, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectPCBFullProgressByHandle(gohandle: Integer; const fullprogress:
   Boolean) */

void __stdcall SetGameObjectPCBFullProgressByHandle(int gohandle,bool fullprogress)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohandle);
  iVar3 = 0;
  if (iVar2 != 0) {
    uVar1 = FUN_004cc3e4(iVar2);
    iVar3 = FUN_004c4a80(uVar1,&PTR_FUN_00611de8);
  }
  if (iVar3 != 0) {
    *(bool *)(iVar3 + 0xc) = fullprogress;
  }
  return;
}


