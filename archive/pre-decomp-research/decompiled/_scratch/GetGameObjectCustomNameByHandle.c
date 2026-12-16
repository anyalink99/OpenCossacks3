// addr:     006484a8
// name:     GetGameObjectCustomNameByHandle
// signature: DWS-native: function GetGameObjectCustomNameByHandle(gohandle: Integer): String
// body_size: 51
// callers:   (none)
// callees:   GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrClr, _TGameObject_GetCustomName
// ----------------------------------------------------------------------


/* DWS-native: function GetGameObjectCustomNameByHandle(gohandle: Integer): String */

char * __stdcall GetGameObjectCustomNameByHandle(int gohandle)

{
  undefined *root;
  TGameObject *pTVar1;
  char *pcVar2;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  pTVar1 = ValidateGameObjectHandle(root,in_stack_00000008);
  if (pTVar1 == (TGameObject *)0x0) {
    pcVar2 = _System_LStrClr((char **)gohandle);
  }
  else {
    pcVar2 = (char *)_TGameObject_GetCustomName(pTVar1,gohandle);
  }
  return pcVar2;
}

