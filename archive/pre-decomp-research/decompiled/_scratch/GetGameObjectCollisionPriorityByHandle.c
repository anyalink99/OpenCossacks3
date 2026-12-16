// addr:     0065539c
// name:     GetGameObjectCollisionPriorityByHandle
// signature: DWS-native: function GetGameObjectCollisionPriorityByHandle(gohandle: Integer): Integer
// body_size: 33
// callers:   (none)
// callees:   FUN_007cfea4, GetDMScriptRoot, ValidateGameObjectHandle
// ----------------------------------------------------------------------


/* DWS-native: function GetGameObjectCollisionPriorityByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectCollisionPriorityByHandle(int gohandle)

{
  undefined *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle(root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_007cfea4();
  }
  return iVar2;
}

