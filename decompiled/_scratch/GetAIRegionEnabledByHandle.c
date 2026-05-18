// addr:     006af064
// name:     GetAIRegionEnabledByHandle
// signature: DWS-native: function GetAIRegionEnabledByHandle(const reghnd: Integer): Boolean
// body_size: 31
// callers:   (none)
// callees:   GetDMScriptRoot, ValidateAIRegionHandle
// ----------------------------------------------------------------------


/* DWS-native: function GetAIRegionEnabledByHandle(const reghnd: Integer): Boolean */

bool __stdcall GetAIRegionEnabledByHandle(int reghnd)

{
  undefined1 uVar1;
  undefined *root;
  int iVar2;
  
  root = GetDMScriptRoot();
  iVar2 = ValidateAIRegionHandle(root,reghnd);
  if (iVar2 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = *(undefined1 *)(iVar2 + 0x10);
  }
  return (bool)uVar1;
}

