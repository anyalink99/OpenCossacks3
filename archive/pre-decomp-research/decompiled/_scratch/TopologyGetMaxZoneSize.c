// addr:     006b6818
// name:     TopologyGetMaxZoneSize
// signature: DWS-native: function TopologyGetMaxZoneSize: Integer
// body_size: 44
// callers:   (none)
// callees:   GetDMScriptRoot
// ----------------------------------------------------------------------


/* DWS-native: function TopologyGetMaxZoneSize: Integer */

int __stdcall TopologyGetMaxZoneSize(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    puVar1 = GetDMScriptRoot();
    return *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4) + 0x60) + 0x10);
  }
  return 0;
}

