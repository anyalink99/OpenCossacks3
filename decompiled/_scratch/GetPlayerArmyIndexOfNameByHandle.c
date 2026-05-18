// addr:     00696540
// name:     GetPlayerArmyIndexOfNameByHandle
// signature: DWS-native: function GetPlayerArmyIndexOfNameByHandle(plhandle: Integer; const name: String; enemyarmy: Boolean): Integer
// body_size: 111
// callers:   (none)
// callees:   FUN_00405498, FUN_0078a37c, GetDMScriptRoot, ValidatePlayerHandle, _System_LStrClr
// ----------------------------------------------------------------------


/* DWS-native: function GetPlayerArmyIndexOfNameByHandle(plhandle: Integer; const name: String;
   enemyarmy: Boolean): Integer */

int __stdcall GetPlayerArmyIndexOfNameByHandle(int plhandle,char *name,bool enemyarmy)

{
  undefined *root;
  int iVar1;
  char *pcVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  char *local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = (char *)0x0;
  puStack_14 = &LAB_006965af;
  uStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_18;
  root = GetDMScriptRoot();
  iVar1 = ValidatePlayerHandle(root,plhandle);
  FUN_00405498(&local_8,name);
  if (iVar1 != 0) {
    if (enemyarmy) {
      FUN_0078a37c(*(undefined4 *)(iVar1 + 0x6c),local_8);
    }
    else {
      FUN_0078a37c(*(undefined4 *)(iVar1 + 0x68),local_8);
    }
  }
  *in_FS_OFFSET = uStack_18;
  puStack_10 = &LAB_006965b6;
  puStack_14 = (undefined1 *)0x6965ae;
  pcVar2 = _System_LStrClr(&local_8);
  return (int)pcVar2;
}

