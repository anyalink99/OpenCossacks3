// addr:     0064d6e8
// name:     GetGameObjectCollisionRadiusByHandle
// signature: DWS-native: function GetGameObjectCollisionRadiusByHandle(gohandle: Integer): Float
// body_size: 45
// callers:   (none)
// callees:   GetDMScriptRoot, ValidateGameObjectHandle, _TGameObject_GetCollisionRadius
// ----------------------------------------------------------------------


/* DWS-native: function GetGameObjectCollisionRadiusByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectCollisionRadiusByHandle(int gohandle)

{
  DMScriptRoot *root;
  TGameObject *pTVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = (float)_TGameObject_GetCollisionRadius();
  }
  return fVar2;
}

