// =============================================================== //
// Bucket: game/object/pcb
// Functions: 9
// =============================================================== //
//
// Table of contents:
//   GameObjectPCBAddPOByHandle                                   @ 00650bb8  body=91, c=0/5
//   GameObjectPCBClearPOByHandle                                 @ 00650c90  body=57, c=0/5
//   GameObjectPCBCountPOByHandle                                 @ 00650ccc  body=61, c=0/5
//   GameObjectPCBDeletePOByHandle                                @ 00650c14  body=60, c=0/5
//   GameObjectPCBGetPOByHandle                                   @ 00650d68  body=70, c=0/5
//   GameObjectPCBIndexOfPOByHandle                               @ 00650d0c  body=91, c=0/5
//   GameObjectPCBRemovePOByHandle                                @ 00650c50  body=64, c=0/5
//   GetGameObjectPCBFullProgressByHandle                         @ 00650b7c  body=59, c=0/4
//   SetGameObjectPCBFullProgressByHandle                         @ 00650b40  body=58, c=0/4
//
// =============================================================== //

// --- GameObjectPCBAddPOByHandle  @00650bb8  body=91  c=0/5 ---
//   callees: FUN_004c4a80, FUN_00614ea0, GetDMScriptRoot, GetGameObjectBehaviours, ValidateGameObjectHandle


/* DWS-native: function GameObjectPCBAddPOByHandle(gohandle: Integer; const go: Integer): Integer */

int __stdcall GameObjectPCBAddPOByHandle(int gohandle,int go)

{
  undefined4 uVar1;
  int iVar2;
  int in_ECX;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  iVar3 = 0;
  if (iVar2 != 0) {
    uVar1 = GetGameObjectBehaviours(iVar2);
    iVar3 = FUN_004c4a80(uVar1,&PTR_FUN_00611de8);
  }
  if (iVar3 != 0) {
    uVar1 = GetDMScriptRoot();
    iVar2 = ValidateGameObjectHandle(uVar1,go);
    if (iVar2 != 0) {
      FUN_00614ea0(iVar3,go);
    }
  }
  return in_ECX;
}


// --- GameObjectPCBClearPOByHandle  @00650c90  body=57  c=0/5 ---
//   callees: FUN_004c4a80, FUN_00614ec4, GetDMScriptRoot, GetGameObjectBehaviours, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectPCBClearPOByHandle(gohandle: Integer) */

void __stdcall GameObjectPCBClearPOByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  iVar3 = 0;
  if (iVar2 != 0) {
    uVar1 = GetGameObjectBehaviours(iVar2);
    iVar3 = FUN_004c4a80(uVar1,&PTR_FUN_00611de8);
  }
  if (iVar3 != 0) {
    FUN_00614ec4();
  }
  return;
}


// --- GameObjectPCBCountPOByHandle  @00650ccc  body=61  c=0/5 ---
//   callees: FUN_004c4a80, FUN_00614ed0, GetDMScriptRoot, GetGameObjectBehaviours, ValidateGameObjectHandle


/* DWS-native: function GameObjectPCBCountPOByHandle(gohandle: Integer): Integer */

int __stdcall GameObjectPCBCountPOByHandle(int gohandle)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  iVar3 = 0;
  if (iVar2 != 0) {
    uVar1 = GetGameObjectBehaviours(iVar2);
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


// --- GameObjectPCBDeletePOByHandle  @00650c14  body=60  c=0/5 ---
//   callees: FUN_004c4a80, FUN_00614eac, GetDMScriptRoot, GetGameObjectBehaviours, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectPCBDeletePOByHandle(gohandle: Integer; const index: Integer) */

void __stdcall GameObjectPCBDeletePOByHandle(int gohandle,int index)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  iVar3 = 0;
  if (iVar2 != 0) {
    uVar1 = GetGameObjectBehaviours(iVar2);
    iVar3 = FUN_004c4a80(uVar1,&PTR_FUN_00611de8);
  }
  if (iVar3 != 0) {
    FUN_00614eac(iVar3,index);
  }
  return;
}


// --- GameObjectPCBGetPOByHandle  @00650d68  body=70  c=0/5 ---
//   callees: FUN_004c4a80, FUN_006148cc, GetDMScriptRoot, GetGameObjectBehaviours, ValidateGameObjectHandle


/* DWS-native: function GameObjectPCBGetPOByHandle(gohandle: Integer; const index: integer): Integer
    */

int __stdcall GameObjectPCBGetPOByHandle(int gohandle,int index)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  iVar3 = 0;
  if (iVar2 != 0) {
    uVar1 = GetGameObjectBehaviours(iVar2);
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


// --- GameObjectPCBIndexOfPOByHandle  @00650d0c  body=91  c=0/5 ---
//   callees: FUN_004c4a80, FUN_00614ed8, GetDMScriptRoot, GetGameObjectBehaviours, ValidateGameObjectHandle


/* DWS-native: function GameObjectPCBIndexOfPOByHandle(gohandle: Integer; const go: Integer):
   Integer */

int __stdcall GameObjectPCBIndexOfPOByHandle(int gohandle,int go)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  iVar3 = 0;
  if (iVar2 != 0) {
    uVar1 = GetGameObjectBehaviours(iVar2);
    iVar3 = FUN_004c4a80(uVar1,&PTR_FUN_00611de8);
  }
  if (iVar3 != 0) {
    uVar1 = GetDMScriptRoot();
    iVar2 = ValidateGameObjectHandle(uVar1,go);
    if (iVar2 != 0) {
      iVar2 = FUN_00614ed8(iVar3,go);
      return iVar2;
    }
  }
  return -1;
}


// --- GameObjectPCBRemovePOByHandle  @00650c50  body=64  c=0/5 ---
//   callees: FUN_004c4a80, FUN_00614eb8, GetDMScriptRoot, GetGameObjectBehaviours, ValidateGameObjectHandle


/* DWS-native: function GameObjectPCBRemovePOByHandle(gohandle: Integer; const go: Integer): Integer
    */

int __stdcall GameObjectPCBRemovePOByHandle(int gohandle,int go)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  int unaff_ESI;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  iVar3 = 0;
  if (iVar2 != 0) {
    uVar1 = GetGameObjectBehaviours(iVar2);
    iVar3 = FUN_004c4a80(uVar1,&PTR_FUN_00611de8);
  }
  if (iVar3 != 0) {
    FUN_00614eb8(iVar3,go);
  }
  return unaff_ESI;
}


// --- GetGameObjectPCBFullProgressByHandle  @00650b7c  body=59  c=0/4 ---
//   callees: FUN_004c4a80, GetDMScriptRoot, GetGameObjectBehaviours, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectPCBFullProgressByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectPCBFullProgressByHandle(int gohandle)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = ValidateGameObjectHandle(uVar2,gohandle);
  iVar4 = 0;
  if (iVar3 != 0) {
    uVar2 = GetGameObjectBehaviours(iVar3);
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


// --- SetGameObjectPCBFullProgressByHandle  @00650b40  body=58  c=0/4 ---
//   callees: FUN_004c4a80, GetDMScriptRoot, GetGameObjectBehaviours, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectPCBFullProgressByHandle(gohandle: Integer; const fullprogress:
   Boolean) */

void __stdcall SetGameObjectPCBFullProgressByHandle(int gohandle,bool fullprogress)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(uVar1,gohandle);
  iVar3 = 0;
  if (iVar2 != 0) {
    uVar1 = GetGameObjectBehaviours(iVar2);
    iVar3 = FUN_004c4a80(uVar1,&PTR_FUN_00611de8);
  }
  if (iVar3 != 0) {
    *(bool *)(iVar3 + 0xc) = fullprogress;
  }
  return;
}


