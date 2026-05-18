// addr:     00647424
// name:     GetGameObjectPitchAngleByHandle
// signature: DWS-native: function GetGameObjectPitchAngleByHandle(gohandle: Integer): Float
// body_size: 45
// callers:   (none)
// callees:   FUN_004cb5e4, GetDMScriptRoot, ValidateGameObjectHandle
// ----------------------------------------------------------------------


/* DWS-native: function GetGameObjectPitchAngleByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectPitchAngleByHandle(int gohandle)

{
  undefined *root;
  int iVar1;
  float fVar2;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,gohandle);
  if (iVar1 == 0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = (float)FUN_004cb5e4();
  }
  return fVar2;
}

