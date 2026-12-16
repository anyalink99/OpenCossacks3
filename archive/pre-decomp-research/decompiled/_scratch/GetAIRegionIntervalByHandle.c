// addr:     006af4e8
// name:     GetAIRegionIntervalByHandle
// signature: DWS-native: function GetAIRegionIntervalByHandle(const reghnd: Integer): Integer
// body_size: 31
// callers:   (none)
// callees:   GetDMScriptRoot, ValidateAIRegionHandle
// ----------------------------------------------------------------------


/* DWS-native: function GetAIRegionIntervalByHandle(const reghnd: Integer): Integer */

int __stdcall GetAIRegionIntervalByHandle(int reghnd)

{
  undefined *root;
  int iVar1;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateAIRegionHandle(root,reghnd);
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = *(int *)(iVar1 + 0x48);
  }
  return iVar1;
}

