// addr:     006962c8
// name:     GetPlayerNameByHandle
// signature: DWS-native: function GetPlayerNameByHandle(plhandle: Integer): String
// body_size: 50
// callers:   (none)
// callees:   GetDMScriptRoot, ValidatePlayerHandle, _System_LStrAsg, _System_LStrClr
// ----------------------------------------------------------------------


/* DWS-native: function GetPlayerNameByHandle(plhandle: Integer): String */

char * __stdcall GetPlayerNameByHandle(int plhandle)

{
  undefined *root;
  int iVar1;
  char *pcVar2;
  int in_stack_00000008;
  
  _System_LStrClr((char **)plhandle);
  root = GetDMScriptRoot();
  iVar1 = ValidatePlayerHandle(root,in_stack_00000008);
  pcVar2 = (char *)0x0;
  if (iVar1 != 0) {
    _System_LStrAsg((char **)plhandle,*(char **)(iVar1 + 0xc));
    pcVar2 = (char *)plhandle;
  }
  return pcVar2;
}

