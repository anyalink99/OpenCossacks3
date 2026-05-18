// addr:     00694270
// name:     GetPlayerIntValueByHandle
// signature: DWS-native: function GetPlayerIntValueByHandle(plhandle: Integer; const key: String): Integer
// body_size: 39
// callers:   (none)
// callees:   FUN_0086409c, GetDMScriptRoot, ValidatePlayerHandle
// ----------------------------------------------------------------------


/* DWS-native: function GetPlayerIntValueByHandle(plhandle: Integer; const key: String): Integer */

int __stdcall GetPlayerIntValueByHandle(int plhandle,char *key)

{
  undefined *root;
  int iVar1;
  
  root = GetDMScriptRoot();
  iVar1 = ValidatePlayerHandle(root,plhandle);
  if (iVar1 == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = FUN_0086409c(*(undefined4 *)(iVar1 + 0x24),key);
  }
  return iVar1;
}

