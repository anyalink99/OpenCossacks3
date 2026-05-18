// addr:     00694758
// name:     GetPlayerCountOfGameObjects
// signature: DWS-native: function GetPlayerCountOfGameObjects(const playername: String): Integer
// body_size: 56
// callers:   (none)
// callees:   FUN_0078edec, FUN_0078f90c, GetDMScriptRoot, GetPlayersCollection
// ----------------------------------------------------------------------


/* DWS-native: function GetPlayerCountOfGameObjects(const playername: String): Integer */

int __stdcall GetPlayerCountOfGameObjects(char *playername)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 == (undefined *)0x0) {
    iVar2 = 0;
  }
  else {
    puVar1 = GetDMScriptRoot();
    puVar1 = GetPlayersCollection(puVar1);
    iVar2 = FUN_0078f90c(puVar1,playername);
  }
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_0078edec();
  }
  return iVar2;
}

