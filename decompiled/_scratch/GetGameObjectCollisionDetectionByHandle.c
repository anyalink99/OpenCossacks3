// addr:     0064d8a4
// name:     GetGameObjectCollisionDetectionByHandle
// signature: DWS-native: function GetGameObjectCollisionDetectionByHandle(gohandle: Integer): Boolean
// body_size: 37
// callers:   (none)
// callees:   GetDMScriptRoot, ValidateGameObjectHandle
// ----------------------------------------------------------------------


/* DWS-native: function GetGameObjectCollisionDetectionByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectCollisionDetectionByHandle(int gohandle)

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
    uVar1 = *(undefined1 *)(*(int *)&pTVar2->field_0x98 + 0x28);
  }
  return (bool)uVar1;
}

