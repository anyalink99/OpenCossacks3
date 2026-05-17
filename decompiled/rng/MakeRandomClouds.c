// addr:     0060398c
// name:     MakeRandomClouds
// signature: DWS-native: procedure MakeRandomClouds
// body_size: 22
// callers:   (none)
// callees:   FUN_00591534, FUN_00705e08, GetGameManager
// ----------------------------------------------------------------------


/* DWS-native: procedure MakeRandomClouds */

void __stdcall MakeRandomClouds(void)

{
  int iVar1;
  
  GetGameManager();
  iVar1 = FUN_00705e08();
  FUN_00591534(*(undefined4 *)(iVar1 + 0xb4));
  return;
}

