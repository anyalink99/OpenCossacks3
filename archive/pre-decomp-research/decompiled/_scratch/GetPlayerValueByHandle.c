// addr:     00694210
// name:     GetPlayerValueByHandle
// signature: DWS-native: function GetPlayerValueByHandle(plhandle: Integer; const key: String): String
// body_size: 53
// callers:   (none)
// callees:   FUN_00863fb4, GetDMScriptRoot, ValidatePlayerHandle, _System_LStrClr
// ----------------------------------------------------------------------


/* DWS-native: function GetPlayerValueByHandle(plhandle: Integer; const key: String): String */

char * __stdcall GetPlayerValueByHandle(int plhandle,char *key)

{
  undefined *root;
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_0000000c;
  
  root = GetDMScriptRoot();
  iVar1 = ValidatePlayerHandle(root,(int)key);
  pcVar2 = _System_LStrClr((char **)plhandle);
  if (iVar1 != 0) {
    pcVar2 = (char *)FUN_00863fb4(*(undefined4 *)(iVar1 + 0x24),in_stack_0000000c,plhandle);
  }
  return pcVar2;
}

