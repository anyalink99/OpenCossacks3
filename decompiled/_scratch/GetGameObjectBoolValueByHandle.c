// addr:     0064ce68
// name:     GetGameObjectBoolValueByHandle
// signature: DWS-native: function GetGameObjectBoolValueByHandle(gohandle: Integer; const key: String): Boolean
// body_size: 47
// callers:   (none)
// callees:   FUN_007c32ec, FUN_0086414c, GetDMScriptRoot, ValidateGameObjectHandle
// ----------------------------------------------------------------------


/* DWS-native: function GetGameObjectBoolValueByHandle(gohandle: Integer; const key: String):
   Boolean */

bool __stdcall GetGameObjectBoolValueByHandle(int gohandle,char *key)

{
  undefined1 uVar1;
  undefined *root;
  int iVar2;
  undefined4 uVar3;
  
  root = GetDMScriptRoot();
  iVar2 = ValidateGameObjectHandle(root,gohandle);
  if (iVar2 == 0) {
    uVar1 = 0;
  }
  else {
    uVar3 = FUN_007c32ec(iVar2);
    uVar1 = FUN_0086414c(uVar3,key);
  }
  return (bool)uVar1;
}

