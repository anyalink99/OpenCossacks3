// addr:     006b6b94
// name:     TopologyGetConnectionRadius
// signature: DWS-native: function TopologyGetConnectionRadius: Integer
// body_size: 44
// callers:   (none)
// callees:   GetDMScriptRoot
// ----------------------------------------------------------------------


/* DWS-native: function TopologyGetConnectionRadius: Integer */

int __stdcall TopologyGetConnectionRadius(void)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4) + 0x60) != 0) {
    puVar1 = GetDMScriptRoot();
    return *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 4) + 0x60) + 0x30);
  }
  return 0;
}

