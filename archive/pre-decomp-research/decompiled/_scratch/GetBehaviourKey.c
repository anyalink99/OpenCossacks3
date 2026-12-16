// addr:     006de4b8
// name:     GetBehaviourKey
// signature: DWS-native: function GetBehaviourKey(behaviour: Integer): String
// body_size: 47
// callers:   (none)
// callees:   FUN_006d87ec, _System_LStrAsg, _System_LStrClr
// ----------------------------------------------------------------------


/* DWS-native: function GetBehaviourKey(behaviour: Integer): String */

char * __stdcall GetBehaviourKey(int behaviour)

{
  int iVar1;
  undefined4 in_stack_00000008;
  
  iVar1 = FUN_006d87ec(in_stack_00000008);
  if (iVar1 == 0) {
    behaviour = (int)_System_LStrClr((char **)behaviour);
  }
  else {
    _System_LStrAsg((char **)behaviour,*(char **)(iVar1 + 8));
  }
  return (char *)behaviour;
}

