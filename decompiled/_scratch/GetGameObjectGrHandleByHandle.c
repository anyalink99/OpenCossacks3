// addr:     0064c330
// name:     GetGameObjectGrHandleByHandle
// signature: DWS-native: function GetGameObjectGrHandleByHandle(gohandle: Integer): Integer
// body_size: 39
// callers:   (none)
// callees:   GetDMScriptRoot, ValidateGameObjectHandle, _GroupStruct_GetHandle
// ----------------------------------------------------------------------


/* DWS-native: function GetGameObjectGrHandleByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectGrHandleByHandle(int gohandle)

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
    iVar2 = _GroupStruct_GetHandle(pTVar1->group_struct);
  }
  return iVar2;
}

