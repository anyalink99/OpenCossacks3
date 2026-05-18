// addr:     00694920
// name:     GetCountOfPlayers
// signature: DWS-native: function GetCountOfPlayers(): Integer
// body_size: 33
// callers:   (none)
// callees:   FUN_0078fff4, GetDMScriptRoot, GetPlayersCollection
// ----------------------------------------------------------------------


/* DWS-native: function GetCountOfPlayers(): Integer */

int __stdcall GetCountOfPlayers(void)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  puVar1 = GetPlayersCollection(puVar1);
  if (puVar1 != (undefined *)0x0) {
    puVar1 = GetDMScriptRoot();
    GetPlayersCollection(puVar1);
    iVar2 = FUN_0078fff4();
    return iVar2;
  }
  return 0;
}

