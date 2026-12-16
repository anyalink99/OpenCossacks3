// addr:     006860ac
// name:     RecordCustomWritePackedFloat
// signature: DWS-native: function RecordCustomWritePackedFloat(const value, minfloat, maxfloat: Float): Boolean
// body_size: 62
// callers:   (none)
// callees:   FUN_005b46e0, GetDMScriptRoot
// ----------------------------------------------------------------------


/* DWS-native: function RecordCustomWritePackedFloat(const value, minfloat, maxfloat: Float):
   Boolean */

bool __stdcall RecordCustomWritePackedFloat(float value,float minfloat,float maxfloat)

{
  undefined1 uVar1;
  undefined *puVar2;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  puVar2 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x118) == 0) {
    uVar1 = 0;
  }
  else {
    puVar2 = GetDMScriptRoot();
    uVar1 = FUN_005b46e0(*(undefined4 *)(*(int *)(*(int *)(puVar2 + 0x4c) + 0x6c) + 0x118),
                         extraout_EDX,extraout_ECX,maxfloat,minfloat,value);
  }
  return (bool)uVar1;
}

