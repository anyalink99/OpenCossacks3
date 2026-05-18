// addr:     006c52dc
// name:     GetGameObjectStateMachineHandle
// signature: DWS-native: function GetGameObjectStateMachineHandle(const gohnd: Integer): Integer
// body_size: 39
// callers:   (none)
// callees:   GetDMScriptRoot, ValidateGameObjectHandle, _TGameObject_GetSyncContext
// ----------------------------------------------------------------------


/* DWS-native: function GetGameObjectStateMachineHandle(const gohnd: Integer): Integer */

int __stdcall GetGameObjectStateMachineHandle(int gohnd)

{
  undefined *root;
  TGameObject *pTVar1;
  int iVar2;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle(root,gohnd);
  if (pTVar1 == (TGameObject *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = _TGameObject_GetSyncContext(pTVar1);
  }
  return iVar2;
}

