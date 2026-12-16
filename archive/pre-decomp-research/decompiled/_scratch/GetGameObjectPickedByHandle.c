// addr:     0064b004
// name:     GetGameObjectPickedByHandle
// signature: DWS-native: function GetGameObjectPickedByHandle(gohandle: Integer): Boolean
// body_size: 34
// callers:   (none)
// callees:   GetDMScriptRoot, ValidateGameObjectHandle
// ----------------------------------------------------------------------


/* DWS-native: function GetGameObjectPickedByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectPickedByHandle(int gohandle)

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
    uVar1 = (undefined1)pTVar2->picked_byte;
  }
  return (bool)uVar1;
}

