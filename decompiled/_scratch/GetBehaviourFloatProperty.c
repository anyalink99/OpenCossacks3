// addr:     006de7dc
// name:     GetBehaviourFloatProperty
// signature: DWS-native: function GetBehaviourFloatProperty(behaviour: Integer; const name: String): Float
// body_size: 43
// callers:   (none)
// callees:   FUN_006d87ec
// ----------------------------------------------------------------------


/* DWS-native: function GetBehaviourFloatProperty(behaviour: Integer; const name: String): Float */

float __stdcall GetBehaviourFloatProperty(int behaviour,char *name)

{
  int *piVar1;
  float fVar2;
  
  piVar1 = (int *)FUN_006d87ec(behaviour);
  if (piVar1 == (int *)0x0) {
    fVar2 = 0.0;
  }
  else {
    fVar2 = (float)(**(code **)(*piVar1 + 0x58))(piVar1,name);
  }
  return fVar2;
}

