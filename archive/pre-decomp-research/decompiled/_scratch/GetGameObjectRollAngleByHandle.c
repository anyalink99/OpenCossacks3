// addr:     006474cc
// name:     GetGameObjectRollAngleByHandle
// signature: DWS-native: function GetGameObjectRollAngleByHandle(gohandle: Integer): Float
// body_size: 45
// callers:   (none)
// callees:   FUN_004cb604, GetDMScriptRoot, ValidateGameObjectHandle
// ----------------------------------------------------------------------


/* DWS-native: function GetGameObjectRollAngleByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectRollAngleByHandle(int gohandle)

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
    fVar2 = (float)FUN_004cb604();
  }
  return fVar2;
}

