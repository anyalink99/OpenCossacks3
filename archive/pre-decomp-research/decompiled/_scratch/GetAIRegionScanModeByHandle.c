// addr:     006af57c
// name:     GetAIRegionScanModeByHandle
// signature: DWS-native: function GetAIRegionScanModeByHandle(const reghnd: Integer): Integer
// body_size: 32
// callers:   (none)
// callees:   GetDMScriptRoot, ValidateAIRegionHandle
// ----------------------------------------------------------------------


/* DWS-native: function GetAIRegionScanModeByHandle(const reghnd: Integer): Integer */

int __stdcall GetAIRegionScanModeByHandle(int reghnd)

{
  undefined *root;
  int iVar1;
  uint uVar2;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateAIRegionHandle(root,reghnd);
  if (iVar1 == 0) {
    uVar2 = 0;
  }
  else {
    uVar2 = (uint)*(byte *)(iVar1 + 0x6d);
  }
  return uVar2;
}

