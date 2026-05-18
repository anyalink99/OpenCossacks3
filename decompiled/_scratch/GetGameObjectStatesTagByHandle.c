// addr:     0064f044
// name:     GetGameObjectStatesTagByHandle
// signature: DWS-native: function GetGameObjectStatesTagByHandle(gohandle: Integer): Integer
// body_size: 34
// callers:   (none)
// callees:   GetDMScriptRoot, ValidateGameObjectHandle
// ----------------------------------------------------------------------


/* DWS-native: function GetGameObjectStatesTagByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectStatesTagByHandle(int gohandle)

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
    iVar2 = pTVar1->states_tag;
  }
  return iVar2;
}

