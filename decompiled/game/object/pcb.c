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
//   callees: BehaviourListAdd, FUN_00614ea0, GetDMScriptRoot, GetGameObjectBehaviours, ValidateGameObjectHandle


/* DWS-native: function GameObjectPCBAddPOByHandle(gohandle: Integer; const go: Integer): Integer */

int __stdcall GameObjectPCBAddPOByHandle(int gohandle,int go)

{
  undefined *puVar1;
  TGameObject *pTVar2;
  undefined *root;
  int in_ECX;
  
  puVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle(puVar1,gohandle);
  puVar1 = (undefined *)0x0;
  if (pTVar2 != (TGameObject *)0x0) {
    puVar1 = (undefined *)GetGameObjectBehaviours(pTVar2);
    BehaviourListAdd(puVar1,(undefined *)&PTR_FUN_00611de8);
  }
  if (puVar1 != (undefined *)0x0) {
    root = GetDMScriptRoot();
    pTVar2 = ValidateGameObjectHandle(root,go);
    if (pTVar2 != (TGameObject *)0x0) {
      FUN_00614ea0(puVar1,go);
    }
  }
  return in_ECX;
}


// --- GameObjectPCBClearPOByHandle  @00650c90  body=57  c=0/5 ---
//   callees: BehaviourListAdd, FUN_00614ec4, GetDMScriptRoot, GetGameObjectBehaviours, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectPCBClearPOByHandle(gohandle: Integer) */

void __stdcall GameObjectPCBClearPOByHandle(int gohandle)

{
  undefined *puVar1;
  TGameObject *pTVar2;
  
  puVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle(puVar1,gohandle);
  puVar1 = (undefined *)0x0;
  if (pTVar2 != (TGameObject *)0x0) {
    puVar1 = (undefined *)GetGameObjectBehaviours(pTVar2);
    BehaviourListAdd(puVar1,(undefined *)&PTR_FUN_00611de8);
  }
  if (puVar1 != (undefined *)0x0) {
    FUN_00614ec4();
  }
  return;
}


// --- GameObjectPCBCountPOByHandle  @00650ccc  body=61  c=0/5 ---
//   callees: BehaviourListAdd, FUN_00614ed0, GetDMScriptRoot, GetGameObjectBehaviours, ValidateGameObjectHandle


/* DWS-native: function GameObjectPCBCountPOByHandle(gohandle: Integer): Integer */

int __stdcall GameObjectPCBCountPOByHandle(int gohandle)

{
  undefined *puVar1;
  TGameObject *pTVar2;
  int iVar3;
  
  puVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle(puVar1,gohandle);
  puVar1 = (undefined *)0x0;
  if (pTVar2 != (TGameObject *)0x0) {
    puVar1 = (undefined *)GetGameObjectBehaviours(pTVar2);
    BehaviourListAdd(puVar1,(undefined *)&PTR_FUN_00611de8);
  }
  if (puVar1 == (undefined *)0x0) {
    iVar3 = 0;
  }
  else {
    iVar3 = FUN_00614ed0();
  }
  return iVar3;
}


// --- GameObjectPCBDeletePOByHandle  @00650c14  body=60  c=0/5 ---
//   callees: BehaviourListAdd, FUN_00614eac, GetDMScriptRoot, GetGameObjectBehaviours, ValidateGameObjectHandle


/* DWS-native: procedure GameObjectPCBDeletePOByHandle(gohandle: Integer; const index: Integer) */

void __stdcall GameObjectPCBDeletePOByHandle(int gohandle,int index)

{
  undefined *puVar1;
  TGameObject *pTVar2;
  
  puVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle(puVar1,gohandle);
  puVar1 = (undefined *)0x0;
  if (pTVar2 != (TGameObject *)0x0) {
    puVar1 = (undefined *)GetGameObjectBehaviours(pTVar2);
    BehaviourListAdd(puVar1,(undefined *)&PTR_FUN_00611de8);
  }
  if (puVar1 != (undefined *)0x0) {
    FUN_00614eac();
  }
  return;
}


// --- GameObjectPCBGetPOByHandle  @00650d68  body=70  c=0/5 ---
//   callees: BehaviourListAdd, FUN_006148cc, GetDMScriptRoot, GetGameObjectBehaviours, ValidateGameObjectHandle


/* DWS-native: function GameObjectPCBGetPOByHandle(gohandle: Integer; const index: integer): Integer
    */

int __stdcall GameObjectPCBGetPOByHandle(int gohandle,int index)

{
  undefined *puVar1;
  TGameObject *pTVar2;
  int iVar3;
  
  puVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle(puVar1,gohandle);
  puVar1 = (undefined *)0x0;
  if (pTVar2 != (TGameObject *)0x0) {
    puVar1 = (undefined *)GetGameObjectBehaviours(pTVar2);
    BehaviourListAdd(puVar1,(undefined *)&PTR_FUN_00611de8);
  }
  if (puVar1 == (undefined *)0x0) {
    iVar3 = 0;
  }
  else {
    iVar3 = FUN_006148cc(puVar1,index);
  }
  return iVar3;
}


// --- GameObjectPCBIndexOfPOByHandle  @00650d0c  body=91  c=0/5 ---
//   callees: BehaviourListAdd, FUN_00614ed8, GetDMScriptRoot, GetGameObjectBehaviours, ValidateGameObjectHandle


/* DWS-native: function GameObjectPCBIndexOfPOByHandle(gohandle: Integer; const go: Integer):
   Integer */

int __stdcall GameObjectPCBIndexOfPOByHandle(int gohandle,int go)

{
  undefined *puVar1;
  TGameObject *pTVar2;
  undefined *root;
  int iVar3;
  
  puVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle(puVar1,gohandle);
  puVar1 = (undefined *)0x0;
  if (pTVar2 != (TGameObject *)0x0) {
    puVar1 = (undefined *)GetGameObjectBehaviours(pTVar2);
    BehaviourListAdd(puVar1,(undefined *)&PTR_FUN_00611de8);
  }
  if (puVar1 != (undefined *)0x0) {
    root = GetDMScriptRoot();
    pTVar2 = ValidateGameObjectHandle(root,go);
    if (pTVar2 != (TGameObject *)0x0) {
      iVar3 = FUN_00614ed8(puVar1,go);
      return iVar3;
    }
  }
  return -1;
}


// --- GameObjectPCBRemovePOByHandle  @00650c50  body=64  c=0/5 ---
//   callees: BehaviourListAdd, FUN_00614eb8, GetDMScriptRoot, GetGameObjectBehaviours, ValidateGameObjectHandle


/* DWS-native: function GameObjectPCBRemovePOByHandle(gohandle: Integer; const go: Integer): Integer
    */

int __stdcall GameObjectPCBRemovePOByHandle(int gohandle,int go)

{
  undefined *puVar1;
  TGameObject *pTVar2;
  int unaff_ESI;
  
  puVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle(puVar1,gohandle);
  puVar1 = (undefined *)0x0;
  if (pTVar2 != (TGameObject *)0x0) {
    puVar1 = (undefined *)GetGameObjectBehaviours(pTVar2);
    BehaviourListAdd(puVar1,(undefined *)&PTR_FUN_00611de8);
  }
  if (puVar1 != (undefined *)0x0) {
    FUN_00614eb8();
  }
  return unaff_ESI;
}


// --- GetGameObjectPCBFullProgressByHandle  @00650b7c  body=59  c=0/4 ---
//   callees: BehaviourListAdd, GetDMScriptRoot, GetGameObjectBehaviours, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectPCBFullProgressByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectPCBFullProgressByHandle(int gohandle)

{
  undefined1 uVar1;
  undefined *puVar2;
  TGameObject *pTVar3;
  
  puVar2 = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle(puVar2,gohandle);
  puVar2 = (undefined *)0x0;
  if (pTVar3 != (TGameObject *)0x0) {
    puVar2 = (undefined *)GetGameObjectBehaviours(pTVar3);
    BehaviourListAdd(puVar2,(undefined *)&PTR_FUN_00611de8);
  }
  if (puVar2 == (undefined *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = puVar2[0xc];
  }
  return (bool)uVar1;
}


// --- SetGameObjectPCBFullProgressByHandle  @00650b40  body=58  c=0/4 ---
//   callees: BehaviourListAdd, GetDMScriptRoot, GetGameObjectBehaviours, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectPCBFullProgressByHandle(gohandle: Integer; const fullprogress:
   Boolean) */

void __stdcall SetGameObjectPCBFullProgressByHandle(int gohandle,bool fullprogress)

{
  undefined *puVar1;
  TGameObject *pTVar2;
  
  puVar1 = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle(puVar1,gohandle);
  puVar1 = (undefined *)0x0;
  if (pTVar2 != (TGameObject *)0x0) {
    puVar1 = (undefined *)GetGameObjectBehaviours(pTVar2);
    BehaviourListAdd(puVar1,(undefined *)&PTR_FUN_00611de8);
  }
  if (puVar1 != (undefined *)0x0) {
    puVar1[0xc] = fullprogress;
  }
  return;
}


