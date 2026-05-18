// addr:     00694108
// name:     GetPlayerEnabled
// signature: DWS-native: function GetPlayerEnabled(const playername: String): Boolean
// body_size: 56
// callers:   (none)
// callees:   FUN_0078e2f8, FUN_0078f90c, GetDMScriptRoot, GetPlayersCollection
// ----------------------------------------------------------------------


/* DWS-native: function GetPlayerEnabled(const playername: String): Boolean */

bool __stdcall GetPlayerEnabled(char *playername)

{
  undefined1 uVar1;
  undefined *puVar2;
  int iVar3;
  
  puVar2 = GetDMScriptRoot();
  puVar2 = GetPlayersCollection(puVar2);
  if (puVar2 == (undefined *)0x0) {
    iVar3 = 0;
  }
  else {
    puVar2 = GetDMScriptRoot();
    puVar2 = GetPlayersCollection(puVar2);
    iVar3 = FUN_0078f90c(puVar2,playername);
  }
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_0078e2f8();
  }
  return (bool)uVar1;
}

