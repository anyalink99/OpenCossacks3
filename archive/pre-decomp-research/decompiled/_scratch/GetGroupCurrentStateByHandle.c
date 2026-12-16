// addr:     00660c30
// name:     GetGroupCurrentStateByHandle
// signature: DWS-native: function GetGroupCurrentStateByHandle(grhandle: Integer): String
// body_size: 52
// callers:   (none)
// callees:   FUN_00863b2c, GetDMScriptRoot, ResolveTaggedHandle, _System_LStrClr
// ----------------------------------------------------------------------


/* DWS-native: function GetGroupCurrentStateByHandle(grhandle: Integer): String */

char * __stdcall GetGroupCurrentStateByHandle(int grhandle)

{
  undefined *puVar1;
  char *pcVar2;
  int in_stack_00000008;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,in_stack_00000008);
  if (puVar1 == (undefined *)0x0) {
    pcVar2 = _System_LStrClr((char **)grhandle);
  }
  else {
    pcVar2 = (char *)FUN_00863b2c(*(undefined4 *)(puVar1 + 0x18),grhandle);
  }
  return pcVar2;
}

