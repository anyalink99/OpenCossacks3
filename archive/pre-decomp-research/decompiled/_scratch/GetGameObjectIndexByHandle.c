// addr:     0064e6e0
// name:     GetGameObjectIndexByHandle
// signature: DWS-native: function GetGameObjectIndexByHandle(gohandle: Integer): Integer
// body_size: 42
// callers:   (none)
// callees:   GetDMScriptRoot, ValidateGameObjectHandle, _PlayerCollection_IndexOfGameObject
// ----------------------------------------------------------------------


/* DWS-native: function GetGameObjectIndexByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectIndexByHandle(int gohandle)

{
  undefined *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle(root,gohandle);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = -1;
  }
  else {
    iVar2 = _PlayerCollection_IndexOfGameObject(pTVar1->player_handle,pTVar1);
  }
  return iVar2;
}

