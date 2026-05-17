// =============================================================== //
// Bucket: game/object/use
// Functions: 12
// =============================================================== //
//
// Table of contents:
//   GetGameObjectUseCameraCollisionByHandle                      @ 00652534  body=64, callers=0
//   GetGameObjectUseCustAABBinSPByHandle                         @ 006524b4  body=64, callers=0
//   GetGameObjectUseCustTransformedByHandle                      @ 00652634  body=64, callers=0
//   GetGameObjectUseIdentityMatrix                               @ 00653754  body=33, callers=0
//   GetGameObjectUseNoChildrenRecTransformationChanged           @ 00653798  body=33, callers=0
//   GetGameObjectUseNoSPCullByHandle                             @ 006525b4  body=64, callers=0
//   SetGameObjectUseCameraCollisionByHandle                      @ 00652574  body=63, callers=0
//   SetGameObjectUseCustAABBinSPByHandle                         @ 006524f4  body=63, callers=0
//   SetGameObjectUseCustTransformedByHandle                      @ 00652674  body=63, callers=0
//   SetGameObjectUseIdentityMatrix                               @ 00653734  body=32, callers=0
//   SetGameObjectUseNoChildrenRecTransformationChanged           @ 00653778  body=32, callers=0
//   SetGameObjectUseNoSPCullByHandle                             @ 006525f4  body=63, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      00652534
// name:      GetGameObjectUseCameraCollisionByHandle
// signature: DWS-native: function GetGameObjectUseCameraCollisionByHandle(const gohnd: Integer): Boolean
// body_size: 64
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_00706090, FUN_0081ffe0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectUseCameraCollisionByHandle(const gohnd: Integer): Boolean */

bool __stdcall GetGameObjectUseCameraCollisionByHandle(int gohnd)

{
  char cVar1;
  undefined1 uVar2;
  undefined4 uVar3;
  int iVar4;
  
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_00706090(uVar3,gohnd);
  if ((iVar4 != 0) &&
     (cVar1 = FUN_0040470c(*(undefined4 *)(iVar4 + 0x98),&DAT_0081eca4), cVar1 != '\0')) {
    uVar2 = FUN_0081ffe0(*(undefined4 *)(iVar4 + 0x98));
    return (bool)uVar2;
  }
  return false;
}


// ====================================================================== //
// addr:      006524b4
// name:      GetGameObjectUseCustAABBinSPByHandle
// signature: DWS-native: function GetGameObjectUseCustAABBinSPByHandle(const gohnd: Integer): Boolean
// body_size: 64
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_00706090, FUN_0081ffc4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectUseCustAABBinSPByHandle(const gohnd: Integer): Boolean */

bool __stdcall GetGameObjectUseCustAABBinSPByHandle(int gohnd)

{
  char cVar1;
  undefined1 uVar2;
  undefined4 uVar3;
  int iVar4;
  
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_00706090(uVar3,gohnd);
  if ((iVar4 != 0) &&
     (cVar1 = FUN_0040470c(*(undefined4 *)(iVar4 + 0x98),&DAT_0081eca4), cVar1 != '\0')) {
    uVar2 = FUN_0081ffc4(*(undefined4 *)(iVar4 + 0x98));
    return (bool)uVar2;
  }
  return false;
}


// ====================================================================== //
// addr:      00652634
// name:      GetGameObjectUseCustTransformedByHandle
// signature: DWS-native: function GetGameObjectUseCustTransformedByHandle(const gohnd: Integer): Boolean
// body_size: 64
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_00706090, FUN_00820050, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectUseCustTransformedByHandle(const gohnd: Integer): Boolean */

bool __stdcall GetGameObjectUseCustTransformedByHandle(int gohnd)

{
  char cVar1;
  undefined1 uVar2;
  undefined4 uVar3;
  int iVar4;
  
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_00706090(uVar3,gohnd);
  if ((iVar4 != 0) &&
     (cVar1 = FUN_0040470c(*(undefined4 *)(iVar4 + 0x98),&DAT_0081eca4), cVar1 != '\0')) {
    uVar2 = FUN_00820050(*(undefined4 *)(iVar4 + 0x98));
    return (bool)uVar2;
  }
  return false;
}


// ====================================================================== //
// addr:      00653754
// name:      GetGameObjectUseIdentityMatrix
// signature: DWS-native: function GetGameObjectUseIdentityMatrix(const gohnd: Integer): Boolean
// body_size: 33
// callers (0): (none)
// callees (3): FUN_004c9de8, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectUseIdentityMatrix(const gohnd: Integer): Boolean */

bool __stdcall GetGameObjectUseIdentityMatrix(int gohnd)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohnd);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_004c9de8();
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      00653798
// name:      GetGameObjectUseNoChildrenRecTransformationChanged
// signature: DWS-native: function GetGameObjectUseNoChildrenRecTransformationChanged(const gohnd: Integer): Boolean
// body_size: 33
// callers (0): (none)
// callees (3): FUN_004c9e30, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectUseNoChildrenRecTransformationChanged(const gohnd: Integer):
   Boolean */

bool __stdcall GetGameObjectUseNoChildrenRecTransformationChanged(int gohnd)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohnd);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_004c9e30();
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006525b4
// name:      GetGameObjectUseNoSPCullByHandle
// signature: DWS-native: function GetGameObjectUseNoSPCullByHandle(const gohnd: Integer): Boolean
// body_size: 64
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_00706090, FUN_00820028, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGameObjectUseNoSPCullByHandle(const gohnd: Integer): Boolean */

bool __stdcall GetGameObjectUseNoSPCullByHandle(int gohnd)

{
  char cVar1;
  undefined1 uVar2;
  undefined4 uVar3;
  int iVar4;
  
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_00706090(uVar3,gohnd);
  if ((iVar4 != 0) &&
     (cVar1 = FUN_0040470c(*(undefined4 *)(iVar4 + 0x98),&DAT_0081eca4), cVar1 != '\0')) {
    uVar2 = FUN_00820028(*(undefined4 *)(iVar4 + 0x98));
    return (bool)uVar2;
  }
  return false;
}


// ====================================================================== //
// addr:      00652574
// name:      SetGameObjectUseCameraCollisionByHandle
// signature: DWS-native: procedure SetGameObjectUseCameraCollisionByHandle(const gohnd: Integer; val: Boolean)
// body_size: 63
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_00706090, FUN_0081ffcc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectUseCameraCollisionByHandle(const gohnd: Integer; val: Boolean)
    */

void __stdcall SetGameObjectUseCameraCollisionByHandle(int gohnd,bool val)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohnd);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(*(undefined4 *)(iVar3 + 0x98),&DAT_0081eca4);
    if (cVar1 != '\0') {
      FUN_0081ffcc(*(undefined4 *)(iVar3 + 0x98),val);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006524f4
// name:      SetGameObjectUseCustAABBinSPByHandle
// signature: DWS-native: procedure SetGameObjectUseCustAABBinSPByHandle(const gohnd: Integer; val: Boolean)
// body_size: 63
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_00706090, FUN_0081ff94, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectUseCustAABBinSPByHandle(const gohnd: Integer; val: Boolean) */

void __stdcall SetGameObjectUseCustAABBinSPByHandle(int gohnd,bool val)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohnd);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(*(undefined4 *)(iVar3 + 0x98),&DAT_0081eca4);
    if (cVar1 != '\0') {
      FUN_0081ff94(*(undefined4 *)(iVar3 + 0x98),val);
    }
  }
  return;
}


// ====================================================================== //
// addr:      00652674
// name:      SetGameObjectUseCustTransformedByHandle
// signature: DWS-native: procedure SetGameObjectUseCustTransformedByHandle(const gohnd: Integer; val: Boolean)
// body_size: 63
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_00706090, FUN_00820030, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectUseCustTransformedByHandle(const gohnd: Integer; val: Boolean)
    */

void __stdcall SetGameObjectUseCustTransformedByHandle(int gohnd,bool val)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohnd);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(*(undefined4 *)(iVar3 + 0x98),&DAT_0081eca4);
    if (cVar1 != '\0') {
      FUN_00820030(*(undefined4 *)(iVar3 + 0x98),val);
    }
  }
  return;
}


// ====================================================================== //
// addr:      00653734
// name:      SetGameObjectUseIdentityMatrix
// signature: DWS-native: procedure SetGameObjectUseIdentityMatrix(const gohnd: Integer; const val: Boolean)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_004c9df0, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectUseIdentityMatrix(const gohnd: Integer; const val: Boolean) */

void __stdcall SetGameObjectUseIdentityMatrix(int gohnd,bool val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 != 0) {
    FUN_004c9df0(iVar2,val);
  }
  return;
}


// ====================================================================== //
// addr:      00653778
// name:      SetGameObjectUseNoChildrenRecTransformationChanged
// signature: DWS-native: procedure SetGameObjectUseNoChildrenRecTransformationChanged(const gohnd: Integer; const val: Boolean)
// body_size: 32
// callers (0): (none)
// callees (3): FUN_004c9e38, FUN_00706090, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectUseNoChildrenRecTransformationChanged(const gohnd: Integer;
   const val: Boolean) */

void __stdcall SetGameObjectUseNoChildrenRecTransformationChanged(int gohnd,bool val)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_00706090(uVar1,gohnd);
  if (iVar2 != 0) {
    FUN_004c9e38(iVar2,val);
  }
  return;
}


// ====================================================================== //
// addr:      006525f4
// name:      SetGameObjectUseNoSPCullByHandle
// signature: DWS-native: procedure SetGameObjectUseNoSPCullByHandle(const gohnd: Integer; val: Boolean)
// body_size: 63
// callers (0): (none)
// callees (4): FUN_0040470c, FUN_00706090, FUN_0081ffe8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGameObjectUseNoSPCullByHandle(const gohnd: Integer; val: Boolean) */

void __stdcall SetGameObjectUseNoSPCullByHandle(int gohnd,bool val)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_00706090(uVar2,gohnd);
  if (iVar3 != 0) {
    cVar1 = FUN_0040470c(*(undefined4 *)(iVar3 + 0x98),&DAT_0081eca4);
    if (cVar1 != '\0') {
      FUN_0081ffe8(*(undefined4 *)(iVar3 + 0x98),val);
    }
  }
  return;
}


