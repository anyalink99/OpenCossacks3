// addr:     006b6a04
// name:     TopologyGetPosSearchRadius
// signature: DWS-native: function TopologyGetPosSearchRadius: Integer
// body_size: 45
// callers:   (none)
// callees:   GetDMScriptRoot
// ----------------------------------------------------------------------


/* DWS-native: function TopologyGetPosSearchRadius: Integer */

int __stdcall TopologyGetPosSearchRadius(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    puVar1 = GetDMScriptRoot();
    return *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4) + 0x60) + 0x28);
  }
  return -1;
}

