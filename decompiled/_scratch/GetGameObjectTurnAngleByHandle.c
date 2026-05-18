// addr:     00647574
// name:     GetGameObjectTurnAngleByHandle
// signature: DWS-native: function GetGameObjectTurnAngleByHandle(gohandle: Integer): Float
// body_size: 45
// callers:   (none)
// callees:   FUN_004cb5f4, GetDMScriptRoot, ValidateGameObjectHandle
// ----------------------------------------------------------------------


/* DWS-native: function GetGameObjectTurnAngleByHandle(gohandle: Integer): Float */

float __stdcall GetGameObjectTurnAngleByHandle(int gohandle)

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
    fVar2 = (float)FUN_004cb5f4();
  }
  return fVar2;
}

