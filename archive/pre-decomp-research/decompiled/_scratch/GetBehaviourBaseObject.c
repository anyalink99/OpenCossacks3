// addr:     006de538
// name:     GetBehaviourBaseObject
// signature: DWS-native: function GetBehaviourBaseObject(behaviour: Integer): Integer
// body_size: 34
// callers:   (none)
// callees:   FUN_004cc5c8, FUN_006d87ec
// ----------------------------------------------------------------------


/* DWS-native: function GetBehaviourBaseObject(behaviour: Integer): Integer */

int __stdcall GetBehaviourBaseObject(int behaviour)

{
  int iVar1;
  
  iVar1 = FUN_006d87ec(behaviour);
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = FUN_004cc5c8(iVar1);
  }
  return iVar1;
}

