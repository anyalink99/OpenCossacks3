// addr:     006982f0
// name:     GetPlayerRaceNameByHandle
// signature: DWS-native: function GetPlayerRaceNameByHandle(plhandle: Integer): String
// body_size: 55
// callers:   (none)
// callees:   GetDMScriptRoot, ValidatePlayerHandle, _System_LStrAsg, _System_LStrClr
// ----------------------------------------------------------------------


/* DWS-native: function GetPlayerRaceNameByHandle(plhandle: Integer): String */

char * __stdcall GetPlayerRaceNameByHandle(int plhandle)

{
  undefined *root;
  int iVar1;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  iVar1 = ValidatePlayerHandle(root,in_stack_00000008);
  if (iVar1 == 0) {
    plhandle = (int)_System_LStrClr((char **)plhandle);
  }
  else {
    _System_LStrAsg((char **)plhandle,*(char **)(*(int *)(iVar1 + 8) + 0x10));
  }
  return (char *)plhandle;
}

