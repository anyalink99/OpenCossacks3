// addr:     00663724
// name:     GetGroupNameByHandle
// signature: DWS-native: function GetGroupNameByHandle(grhandle: Integer): String
// body_size: 52
// callers:   (none)
// callees:   GetDMScriptRoot, ResolveTaggedHandle, _System_LStrAsg, _System_LStrClr
// ----------------------------------------------------------------------


/* DWS-native: function GetGroupNameByHandle(grhandle: Integer): String */

char * __stdcall GetGroupNameByHandle(int grhandle)

{
  undefined *puVar1;
  int in_stack_00000008;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = ResolveTaggedHandle(puVar1,in_stack_00000008);
  if (puVar1 == (undefined *)0x0) {
    grhandle = (int)_System_LStrClr((char **)grhandle);
  }
  else {
    _System_LStrAsg((char **)grhandle,*(char **)(puVar1 + 0xc));
  }
  return (char *)grhandle;
}

