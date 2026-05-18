// addr:     006de7bc
// name:     GetBehaviourIntProperty
// signature: DWS-native: function GetBehaviourIntProperty(behaviour: Integer; const name: String): Integer
// body_size: 31
// callers:   (none)
// callees:   FUN_006d87ec
// ----------------------------------------------------------------------


/* DWS-native: function GetBehaviourIntProperty(behaviour: Integer; const name: String): Integer */

int __stdcall GetBehaviourIntProperty(int behaviour,char *name)

{
  int *piVar1;
  int iVar2;
  
  piVar1 = (int *)FUN_006d87ec(behaviour);
  if (piVar1 == (int *)0x0) {
    iVar2 = 0;
  }
  else {
    iVar2 = (**(code **)(*piVar1 + 0x54))(piVar1,name);
  }
  return iVar2;
}

