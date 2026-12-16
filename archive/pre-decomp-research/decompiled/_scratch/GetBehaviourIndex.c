// addr:     006de438
// name:     GetBehaviourIndex
// signature: DWS-native: function GetBehaviourIndex(behaviour: Integer): Integer
// body_size: 28
// callers:   (none)
// callees:   FUN_004c45e8, FUN_006d87ec
// ----------------------------------------------------------------------


/* DWS-native: function GetBehaviourIndex(behaviour: Integer): Integer */

int __stdcall GetBehaviourIndex(int behaviour)

{
  int iVar1;
  
  iVar1 = FUN_006d87ec(behaviour);
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = FUN_004c45e8();
  }
  return iVar1;
}

