// addr:     0064d664
// name:     GetGameObjectStateCollisionObjectByHandle
// signature: DWS-native: function GetGameObjectStateCollisionObjectByHandle(gohandle: Integer): Integer
// body_size: 34
// callers:   (none)
// callees:   GetDMScriptRoot, ValidateGameObjectHandle
// ----------------------------------------------------------------------


/* DWS-native: function GetGameObjectStateCollisionObjectByHandle(gohandle: Integer): Integer */

int __stdcall GetGameObjectStateCollisionObjectByHandle(int gohandle)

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
    iVar2 = *(int *)&pTVar1->field_0xb4;
  }
  return iVar2;
}

