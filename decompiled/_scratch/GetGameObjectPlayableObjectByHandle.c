// addr:     0064ac80
// name:     GetGameObjectPlayableObjectByHandle
// signature: DWS-native: function GetGameObjectPlayableObjectByHandle(gohandle: Integer): Boolean
// body_size: 33
// callers:   (none)
// callees:   FUN_007c7eac, GetDMScriptRoot, ValidateGameObjectHandle
// ----------------------------------------------------------------------


/* DWS-native: function GetGameObjectPlayableObjectByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectPlayableObjectByHandle(int gohandle)

{
  undefined1 uVar1;
  DMScriptRoot *root;
  TGameObject *pTVar2;
  
  root = GetDMScriptRoot();
  pTVar2 = ValidateGameObjectHandle((undefined *)root,gohandle);
  if (pTVar2 == (TGameObject *)0x0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_007c7eac();
  }
  return (bool)uVar1;
}

