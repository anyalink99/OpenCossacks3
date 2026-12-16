// addr:     006de470
// name:     GetBehaviourClassName
// signature: DWS-native: function GetBehaviourClassName(behaviour: Integer): String
// body_size: 71
// callers:   (none)
// callees:   FUN_004044c4, FUN_00405664, FUN_006d87ec, _System_LStrClr
// ----------------------------------------------------------------------


/* DWS-native: function GetBehaviourClassName(behaviour: Integer): String */

char * __stdcall GetBehaviourClassName(int behaviour)

{
  undefined4 *puVar1;
  char *pcVar2;
  undefined4 in_stack_00000008;
  undefined1 local_104 [256];
  
  puVar1 = (undefined4 *)FUN_006d87ec(in_stack_00000008);
  if (puVar1 == (undefined4 *)0x0) {
    pcVar2 = _System_LStrClr((char **)behaviour);
  }
  else {
    FUN_004044c4(*puVar1,local_104);
    pcVar2 = (char *)FUN_00405664(behaviour,local_104);
  }
  return pcVar2;
}

