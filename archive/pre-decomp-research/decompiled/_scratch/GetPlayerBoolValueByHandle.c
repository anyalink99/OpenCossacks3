// addr:     006942f4
// name:     GetPlayerBoolValueByHandle
// signature: DWS-native: function GetPlayerBoolValueByHandle(plhandle: Integer; const key: String): Boolean
// body_size: 39
// callers:   (none)
// callees:   FUN_0086414c, GetDMScriptRoot, ValidatePlayerHandle
// ----------------------------------------------------------------------


/* DWS-native: function GetPlayerBoolValueByHandle(plhandle: Integer; const key: String): Boolean */

bool __stdcall GetPlayerBoolValueByHandle(int plhandle,char *key)

{
  undefined1 uVar1;
  undefined *root;
  int iVar2;
  
  root = GetDMScriptRoot();
  iVar2 = ValidatePlayerHandle(root,plhandle);
  if (iVar2 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_0086414c(*(undefined4 *)(iVar2 + 0x24),key);
  }
  return (bool)uVar1;
}

