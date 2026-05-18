// =============================================================== //
// Bucket: game/object/use
// Functions: 12
// =============================================================== //
//
// Table of contents:
//   GetGameObjectUseCameraCollisionByHandle                      @ 00652534  body=64, c=0/4
//   GetGameObjectUseCustAABBinSPByHandle                         @ 006524b4  body=64, c=0/4
//   GetGameObjectUseCustTransformedByHandle                      @ 00652634  body=64, c=0/4
//   GetGameObjectUseIdentityMatrix                               @ 00653754  body=33, c=0/3
//   GetGameObjectUseNoChildrenRecTransformationChanged           @ 00653798  body=33, c=0/3
//   GetGameObjectUseNoSPCullByHandle                             @ 006525b4  body=64, c=0/4
//   SetGameObjectUseCameraCollisionByHandle                      @ 00652574  body=63, c=0/4
//   SetGameObjectUseCustAABBinSPByHandle                         @ 006524f4  body=63, c=0/4
//   SetGameObjectUseCustTransformedByHandle                      @ 00652674  body=63, c=0/4
//   SetGameObjectUseIdentityMatrix                               @ 00653734  body=32, c=0/3
//   SetGameObjectUseNoChildrenRecTransformationChanged           @ 00653778  body=32, c=0/3
//   SetGameObjectUseNoSPCullByHandle                             @ 006525f4  body=63, c=0/4
//
// =============================================================== //

// --- GetGameObjectUseCameraCollisionByHandle  @00652534  body=64  c=0/4 ---
//   callees: FUN_0081ffe0, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: function GetGameObjectUseCameraCollisionByHandle(const gohnd: Integer): Boolean */

bool __stdcall GetGameObjectUseCameraCollisionByHandle(int gohnd)

{
  bool bVar1;
  undefined1 uVar2;
  undefined *root;
  TGameObject *pTVar3;
  
  root = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle(root,gohnd);
  if ((pTVar3 != (TGameObject *)0x0) &&
     (bVar1 = _System_IsClass(*(undefined **)&pTVar3->field_0x98,&DAT_0081eca4), bVar1)) {
    uVar2 = FUN_0081ffe0(*(undefined4 *)&pTVar3->field_0x98);
    return (bool)uVar2;
  }
  return false;
}


// --- GetGameObjectUseCustAABBinSPByHandle  @006524b4  body=64  c=0/4 ---
//   callees: FUN_0081ffc4, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: function GetGameObjectUseCustAABBinSPByHandle(const gohnd: Integer): Boolean */

bool __stdcall GetGameObjectUseCustAABBinSPByHandle(int gohnd)

{
  bool bVar1;
  undefined1 uVar2;
  undefined *root;
  TGameObject *pTVar3;
  
  root = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle(root,gohnd);
  if ((pTVar3 != (TGameObject *)0x0) &&
     (bVar1 = _System_IsClass(*(undefined **)&pTVar3->field_0x98,&DAT_0081eca4), bVar1)) {
    uVar2 = FUN_0081ffc4(*(undefined4 *)&pTVar3->field_0x98);
    return (bool)uVar2;
  }
  return false;
}


// --- GetGameObjectUseCustTransformedByHandle  @00652634  body=64  c=0/4 ---
//   callees: FUN_00820050, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: function GetGameObjectUseCustTransformedByHandle(const gohnd: Integer): Boolean */

bool __stdcall GetGameObjectUseCustTransformedByHandle(int gohnd)

{
  bool bVar1;
  undefined1 uVar2;
  undefined *root;
  TGameObject *pTVar3;
  
  root = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle(root,gohnd);
  if ((pTVar3 != (TGameObject *)0x0) &&
     (bVar1 = _System_IsClass(*(undefined **)&pTVar3->field_0x98,&DAT_0081eca4), bVar1)) {
    uVar2 = FUN_00820050(*(undefined4 *)&pTVar3->field_0x98);
    return (bool)uVar2;
  }
  return false;
}


// --- GetGameObjectUseIdentityMatrix  @00653754  body=33  c=0/3 ---
//   callees: FUN_004c9de8, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectUseIdentityMatrix(const gohnd: Integer): Boolean */

bool __stdcall GetGameObjectUseIdentityMatrix(int gohnd)

{
  undefined1 uVar1;
  undefined *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle(root,gohnd);
  if (pTVar2 == (TGameObject *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_004c9de8();
  }
  return (bool)uVar1;
}


// --- GetGameObjectUseNoChildrenRecTransformationChanged  @00653798  body=33  c=0/3 ---
//   callees: FUN_004c9e30, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: function GetGameObjectUseNoChildrenRecTransformationChanged(const gohnd: Integer):
   Boolean */

bool __stdcall GetGameObjectUseNoChildrenRecTransformationChanged(int gohnd)

{
  undefined1 uVar1;
  undefined *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle(root,gohnd);
  if (pTVar2 == (TGameObject *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_004c9e30();
  }
  return (bool)uVar1;
}


// --- GetGameObjectUseNoSPCullByHandle  @006525b4  body=64  c=0/4 ---
//   callees: FUN_00820028, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: function GetGameObjectUseNoSPCullByHandle(const gohnd: Integer): Boolean */

bool __stdcall GetGameObjectUseNoSPCullByHandle(int gohnd)

{
  bool bVar1;
  undefined1 uVar2;
  undefined *root;
  TGameObject *pTVar3;
  
  root = GetDMScriptRoot();
  pTVar3 = ValidateGameObjectHandle(root,gohnd);
  if ((pTVar3 != (TGameObject *)0x0) &&
     (bVar1 = _System_IsClass(*(undefined **)&pTVar3->field_0x98,&DAT_0081eca4), bVar1)) {
    uVar2 = FUN_00820028(*(undefined4 *)&pTVar3->field_0x98);
    return (bool)uVar2;
  }
  return false;
}


// --- SetGameObjectUseCameraCollisionByHandle  @00652574  body=63  c=0/4 ---
//   callees: FUN_0081ffcc, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: procedure SetGameObjectUseCameraCollisionByHandle(const gohnd: Integer; val: Boolean)
    */

void __stdcall SetGameObjectUseCameraCollisionByHandle(int gohnd,bool val)

{
  bool bVar1;
  undefined *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle(root,gohnd);
  if (pTVar2 != (TGameObject *)0x0) {
    bVar1 = _System_IsClass(*(undefined **)&pTVar2->field_0x98,&DAT_0081eca4);
    if (bVar1) {
      FUN_0081ffcc(*(undefined4 *)&pTVar2->field_0x98,val);
    }
  }
  return;
}


// --- SetGameObjectUseCustAABBinSPByHandle  @006524f4  body=63  c=0/4 ---
//   callees: FUN_0081ff94, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: procedure SetGameObjectUseCustAABBinSPByHandle(const gohnd: Integer; val: Boolean) */

void __stdcall SetGameObjectUseCustAABBinSPByHandle(int gohnd,bool val)

{
  bool bVar1;
  undefined *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle(root,gohnd);
  if (pTVar2 != (TGameObject *)0x0) {
    bVar1 = _System_IsClass(*(undefined **)&pTVar2->field_0x98,&DAT_0081eca4);
    if (bVar1) {
      FUN_0081ff94(*(undefined4 *)&pTVar2->field_0x98,val);
    }
  }
  return;
}


// --- SetGameObjectUseCustTransformedByHandle  @00652674  body=63  c=0/4 ---
//   callees: FUN_00820030, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: procedure SetGameObjectUseCustTransformedByHandle(const gohnd: Integer; val: Boolean)
    */

void __stdcall SetGameObjectUseCustTransformedByHandle(int gohnd,bool val)

{
  bool bVar1;
  undefined *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle(root,gohnd);
  if (pTVar2 != (TGameObject *)0x0) {
    bVar1 = _System_IsClass(*(undefined **)&pTVar2->field_0x98,&DAT_0081eca4);
    if (bVar1) {
      FUN_00820030(*(undefined4 *)&pTVar2->field_0x98,val);
    }
  }
  return;
}


// --- SetGameObjectUseIdentityMatrix  @00653734  body=32  c=0/3 ---
//   callees: FUN_004c9df0, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectUseIdentityMatrix(const gohnd: Integer; const val: Boolean) */

void __stdcall SetGameObjectUseIdentityMatrix(int gohnd,bool val)

{
  undefined *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle(root,gohnd);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_004c9df0(pTVar1,val);
  }
  return;
}


// --- SetGameObjectUseNoChildrenRecTransformationChanged  @00653778  body=32  c=0/3 ---
//   callees: FUN_004c9e38, GetDMScriptRoot, ValidateGameObjectHandle


/* DWS-native: procedure SetGameObjectUseNoChildrenRecTransformationChanged(const gohnd: Integer;
   const val: Boolean) */

void __stdcall SetGameObjectUseNoChildrenRecTransformationChanged(int gohnd,bool val)

{
  undefined *root;
  TGameObject *pTVar1;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle(root,gohnd);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_004c9e38(pTVar1,val);
  }
  return;
}


// --- SetGameObjectUseNoSPCullByHandle  @006525f4  body=63  c=0/4 ---
//   callees: FUN_0081ffe8, GetDMScriptRoot, ValidateGameObjectHandle, _System_IsClass


/* DWS-native: procedure SetGameObjectUseNoSPCullByHandle(const gohnd: Integer; val: Boolean) */

void __stdcall SetGameObjectUseNoSPCullByHandle(int gohnd,bool val)

{
  bool bVar1;
  undefined *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle(root,gohnd);
  if (pTVar2 != (TGameObject *)0x0) {
    bVar1 = _System_IsClass(*(undefined **)&pTVar2->field_0x98,&DAT_0081eca4);
    if (bVar1) {
      FUN_0081ffe8(*(undefined4 *)&pTVar2->field_0x98,val);
    }
  }
  return;
}


