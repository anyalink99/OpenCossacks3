// addr:     006477dc
// name:     GetGameObjectPositionXByHandle
// signature: DWS-native: function GetGameObjectPositionXByHandle(gohandle: Integer): Float
// body_size: 45
// callers:   (none)
// callees:   GetDMScriptRoot, ValidateGameObjectHandle
// ----------------------------------------------------------------------


/* DWS-native: function GetGameObjectPositionXByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectPositionXByHandle(int gohandle)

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
    fVar2 = pTVar1->transform->position_x;
  }
  return fVar2;
}

