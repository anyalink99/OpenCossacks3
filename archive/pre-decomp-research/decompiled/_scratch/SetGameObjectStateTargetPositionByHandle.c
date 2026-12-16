// addr:     00647fa0
// name:     SetGameObjectStateTargetPositionByHandle
// signature: DWS-native: procedure SetGameObjectStateTargetPositionByHandle(gohandle: Integer; x: Float; y: Float; z: Float)
// body_size: 60
// callers:   (none)
// callees:   FUN_004a2144, FUN_007ca574, GetDMScriptRoot, ValidateGameObjectHandle
// ----------------------------------------------------------------------


/* DWS-native: procedure SetGameObjectStateTargetPositionByHandle(gohandle: Integer; x: Float; y:
   Float; z: Float) */

void __stdcall SetGameObjectStateTargetPositionByHandle(int gohandle,float x,float y,float z)

{
  undefined *root;
  TGameObject *pTVar1;
  undefined1 local_10 [12];
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle(root,gohandle);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_004a2144(local_10);
    FUN_007ca574(pTVar1,local_10);
  }
  return;
}

