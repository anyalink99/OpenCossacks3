// addr:     0064c274
// name:     GetGameObjectIntValueByHandle
// signature: DWS-native: function GetGameObjectIntValueByHandle(gohandle: Integer; const key: String): Integer
// body_size: 58
// callers:   (none)
// callees:   FUN_007c32ec, FUN_007c330c, FUN_0086409c, GetDMScriptRoot, ValidateGameObjectHandle
// ----------------------------------------------------------------------


/* DWS-native: function GetGameObjectIntValueByHandle(gohandle: Integer; const key: String): Integer
    */

int __stdcall GetGameObjectIntValueByHandle(int gohandle,char *key)

{
  char cVar1;
  undefined *root;
  int iVar2;
  undefined4 uVar3;
  
  root = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(root,gohandle);
  if ((iVar2 != 0) && (cVar1 = FUN_007c330c(iVar2), cVar1 != '\0')) {
    uVar3 = FUN_007c32ec(iVar2);
    iVar2 = FUN_0086409c(uVar3,key);
    return iVar2;
  }
  return 0;
}

