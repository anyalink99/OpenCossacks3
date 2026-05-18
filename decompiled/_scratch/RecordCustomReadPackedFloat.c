// addr:     0068639c
// name:     RecordCustomReadPackedFloat
// signature: DWS-native: function RecordCustomReadPackedFloat(const minfloat, maxfloat: Float): Float
// body_size: 71
// callers:   (none)
// callees:   FUN_005b40f4, GetDMScriptRoot
// ----------------------------------------------------------------------


/* DWS-native: function RecordCustomReadPackedFloat(const minfloat, maxfloat: Float): Float */

float __stdcall RecordCustomReadPackedFloat(float minfloat,float maxfloat)

{
  undefined *puVar1;
  float fVar2;
  
  puVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x6c) + 0x128) == 0) {
    fVar2 = 0.0;
  }
  else {
    puVar1 = GetDMScriptRoot();
    fVar2 = (float)FUN_005b40f4(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x6c) + 0x128));
  }
  return fVar2;
}

