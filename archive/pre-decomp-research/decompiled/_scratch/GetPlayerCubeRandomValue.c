// addr:     00696258
// name:     GetPlayerCubeRandomValue
// signature: DWS-native: function GetPlayerCubeRandomValue(playerhandle: Integer): Float
// body_size: 57
// callers:   (none)
// callees:   FUN_00706180, FUN_0078e2bc, GetDMScriptRoot, GetPlayersCollection
// ----------------------------------------------------------------------


/* DWS-native: function GetPlayerCubeRandomValue(playerhandle: Integer): Float */

float __stdcall GetPlayerCubeRandomValue(int playerhandle)

{
  int iVar1;
  undefined4 uVar2;
  float fVar3;
  
  GetDMScriptRoot();
  iVar1 = GetPlayersCollection();
  fVar3 = 0.0;
  if (iVar1 != 0) {
    uVar2 = GetDMScriptRoot();
    iVar1 = FUN_00706180(uVar2,playerhandle);
    fVar3 = 0.0;
    if (iVar1 != 0) {
      fVar3 = (float)FUN_0078e2bc();
    }
  }
  return fVar3;
}

