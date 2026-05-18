// addr:     00694178
// name:     GetPlayerStatic
// signature: DWS-native: function GetPlayerStatic(const playername: String): Boolean
// body_size: 54
// callers:   (none)
// callees:   FUN_0078f90c, GetDMScriptRoot, GetPlayersCollection
// ----------------------------------------------------------------------


/* DWS-native: function GetPlayerStatic(const playername: String): Boolean */

bool __stdcall GetPlayerStatic(char *playername)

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
    uVar1 = *(undefined1 *)(iVar3 + 0x7c);
  }
  return (bool)uVar1;
}

