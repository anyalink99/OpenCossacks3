// addr:     006aefa8
// name:     GetAIRegionNameByHandle
// signature: DWS-native: function GetAIRegionNameByHandle(const reghnd: Integer): String
// body_size: 52
// callers:   (none)
// callees:   GetDMScriptRoot, ValidateAIRegionHandle, _System_LStrAsg, _System_LStrClr
// ----------------------------------------------------------------------


/* DWS-native: function GetAIRegionNameByHandle(const reghnd: Integer): String */

char * __stdcall GetAIRegionNameByHandle(int reghnd)

{
  undefined *root;
  int iVar1;
  int in_stack_00000008;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateAIRegionHandle(root,in_stack_00000008);
  if (iVar1 == 0) {
    reghnd = (int)_System_LStrClr((char **)reghnd);
  }
  else {
    _System_LStrAsg((char **)reghnd,*(char **)(iVar1 + 0xc));
  }
  return (char *)reghnd;
}

