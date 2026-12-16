// addr:     00651eec
// name:     GetGameObjectCollisionInertiaByHandle
// signature: DWS-native: function GetGameObjectCollisionInertiaByHandle(const gohandle: Integer): Boolean
// body_size: 34
// callers:   (none)
// callees:   GetDMScriptRoot, ValidateGameObjectHandle
// ----------------------------------------------------------------------


/* DWS-native: function GetGameObjectCollisionInertiaByHandle(const gohandle: Integer): Boolean */

bool __stdcall GetGameObjectCollisionInertiaByHandle(int gohandle)

{
  undefined1 uVar1;
  undefined *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle(root,gohandle);
  if (pTVar2 == (TGameObject *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = pTVar2->field_0x19c;
  }
  return (bool)uVar1;
}

