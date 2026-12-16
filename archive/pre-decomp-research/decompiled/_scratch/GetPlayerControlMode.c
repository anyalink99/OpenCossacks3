// addr:     006944fc
// name:     GetPlayerControlMode
// signature: DWS-native: function GetPlayerControlMode(const playername: String): String
// body_size: 77
// callers:   (none)
// callees:   FUN_0078f90c, FUN_00846dc4, GetDMScriptRoot, GetPlayersCollection
// ----------------------------------------------------------------------


/* DWS-native: function GetPlayerControlMode(const playername: String): String */

char * __stdcall GetPlayerControlMode(char *playername)

{
  undefined *puVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    iVar2 = FUN_0078f90c(puVar1,in_stack_00000008);
  }
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00846dc4(0,playername);
  }
  else {
    pcVar3 = (char *)FUN_00846dc4(*(undefined1 *)(iVar2 + 0x1c),playername);
  }
  return pcVar3;
}

