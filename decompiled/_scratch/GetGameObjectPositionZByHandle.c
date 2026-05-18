// addr:     00646aec
// name:     GetGameObjectPositionZByHandle
// signature: DWS-native: function GetGameObjectPositionZByHandle(gohandle: Integer): Float
// body_size: 45
// callers:   (none)
// callees:   GetDMScriptRoot, ValidateGameObjectHandle
// ----------------------------------------------------------------------


/* DWS-native: function GetGameObjectPositionZByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectPositionZByHandle(int gohandle)

{
  undefined *root;
  TGameObject *pTVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle(root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = pTVar1->transform->position_z;
  }
  return fVar2;
}

