// addr:     00656e58
// name:     GetGameObjectAbsolutePositionByHandle
// signature: DWS-native: procedure GetGameObjectAbsolutePositionByHandle(const gohnd: Integer; var x: Float; var y: Float; var z: Float)
// body_size: 87
// callers:   (none)
// callees:   FUN_004ca428, GetDMScriptRoot, ValidateGameObjectHandle
// ----------------------------------------------------------------------


/* DWS-native: procedure GetGameObjectAbsolutePositionByHandle(const gohnd: Integer; var x: Float;
   var y: Float; var z: Float) */

void __stdcall GetGameObjectAbsolutePositionByHandle(int gohnd,float *x,float *y,float *z)

{
  undefined *root;
  TGameObject *pTVar1;
  float local_14;
  float local_10;
  float local_c;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle(root,gohnd);
  if (pTVar1 != (TGameObject *)0x0) {
    FUN_004ca428(pTVar1,&local_14);
    *x = local_14;
    FUN_004ca428(pTVar1,&local_14);
    *y = local_10;
    FUN_004ca428(pTVar1,&local_14);
    *z = local_c;
  }
  return;
}

