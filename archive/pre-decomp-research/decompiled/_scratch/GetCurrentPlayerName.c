// addr:     00694e68
// name:     GetCurrentPlayerName
// signature: DWS-native: function GetCurrentPlayerName(): String
// body_size: 55
// callers:   (none)
// callees:   FUN_00705d90, GetCurrentExecutionTarget, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr
// ----------------------------------------------------------------------


/* DWS-native: function GetCurrentPlayerName(): String */

char * __stdcall GetCurrentPlayerName(void)

{
  char cVar1;
  undefined *puVar2;
  char **in_stack_00000004;
  
  GetDMScriptRoot();
  cVar1 = FUN_00705d90();
  if (cVar1 == '\0') {
    in_stack_00000004 = (char **)_System_LStrClr(in_stack_00000004);
  }
  else {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetCurrentExecutionTarget(puVar2);
    _System_LStrAsg(in_stack_00000004,*(char **)(puVar2 + 0xc));
  }
  return (char *)in_stack_00000004;
}

