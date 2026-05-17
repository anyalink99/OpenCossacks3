// addr:     00696258
// name:     GetPlayerCubeRandomValue
// signature: DWS-native: function GetPlayerCubeRandomValue(playerhandle: Integer): Float
// body_size: 57
// callers:   (none)
// callees:   FUN_00705944, FUN_00705dbc, FUN_00706180, FUN_0078e2bc
// ----------------------------------------------------------------------


/* DWS-native: function GetPlayerCubeRandomValue(playerhandle: Integer): Float */

void GetPlayerCubeRandomValue(void)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 in_stack_00000004;
  
  FUN_00705944();
  iVar1 = FUN_00705dbc();
  if (iVar1 != 0) {
    uVar2 = FUN_00705944();
    iVar1 = FUN_00706180(uVar2,in_stack_00000004);
    if (iVar1 != 0) {
      FUN_0078e2bc();
    }
  }
  return;
}

