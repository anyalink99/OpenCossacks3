// addr:     0064ac3c
// name:     GetGameObjectValueByHandle
// signature: DWS-native: function GetGameObjectValueByHandle(gohandle: Integer; const key: String): String
// body_size: 68
// callers:   (none)
// callees:   FUN_007c32ec, FUN_007c330c, FUN_00863fb4, GetDMScriptRoot, ValidateGameObjectHandle, _System_LStrClr
// ----------------------------------------------------------------------


/* DWS-native: function GetGameObjectValueByHandle(gohandle: Integer; const key: String): String */

char * __stdcall GetGameObjectValueByHandle(int gohandle,char *key)

{
  undefined *root;
  int iVar1;
  char *pcVar2;
  undefined4 uVar3;
  undefined4 in_stack_0000000c;
  
  root = GetDMScriptRoot();
  iVar1 = ValidateGameObjectHandle(root,(int)key);
  pcVar2 = _System_LStrClr((char **)gohandle);
  if (iVar1 != 0) {
    pcVar2 = (char *)FUN_007c330c(iVar1);
    if ((char)pcVar2 != '\0') {
      uVar3 = FUN_007c32ec(iVar1);
      pcVar2 = (char *)FUN_00863fb4(uVar3,in_stack_0000000c,gohandle);
    }
  }
  return pcVar2;
}

