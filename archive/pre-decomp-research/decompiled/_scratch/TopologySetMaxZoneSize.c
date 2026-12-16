// addr:     006b6844
// name:     TopologySetMaxZoneSize
// signature: DWS-native: procedure TopologySetMaxZoneSize(val: Integer)
// body_size: 50
// callers:   (none)
// callees:   GetDMScriptRoot
// ----------------------------------------------------------------------


/* DWS-native: procedure TopologySetMaxZoneSize(val: Integer) */

void __stdcall TopologySetMaxZoneSize(int val)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    puVar1 = GetDMScriptRoot();
    *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4) + 0x60) + 0x10) = val;
  }
  return;
}

