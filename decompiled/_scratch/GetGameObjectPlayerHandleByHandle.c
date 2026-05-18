// addr:     0064d61c
// name:     GetGameObjectPlayerHandleByHandle
// signature: DWS-native: function GetGameObjectPlayerHandleByHandle(gohandle: Integer): Integer
// body_size: 34
// callers:   (none)
// callees:   GetDMScriptRoot, ValidateGameObjectHandle
// ----------------------------------------------------------------------


/* DWS-native: function GetGameObjectPlayerHandleByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectPlayerHandleByHandle(int gohandle)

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
    iVar2 = pTVar1->player_handle;
  }
  return iVar2;
}

