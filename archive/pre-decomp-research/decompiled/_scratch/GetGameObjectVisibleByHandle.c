// addr:     0064d718
// name:     GetGameObjectVisibleByHandle
// signature: DWS-native: function GetGameObjectVisibleByHandle(gohandle: Integer): Boolean
// body_size: 31
// callers:   (none)
// callees:   GetDMScriptRoot, ValidateGameObjectHandle
// ----------------------------------------------------------------------


/* DWS-native: function GetGameObjectVisibleByHandle(gohandle: Integer): Boolean */

bool __stdcall GetGameObjectVisibleByHandle(int gohandle)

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
    uVar1 = (undefined1)pTVar2->visible_byte;
  }
  return (bool)uVar1;
}

