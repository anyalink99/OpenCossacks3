// addr:     0060398c
// name:     MakeRandomClouds
// signature: DWS-native: procedure MakeRandomClouds
// body_size: 22
// callers:   (none)
// callees:   FUN_00591534, FUN_00705944, FUN_00705e08
// ----------------------------------------------------------------------


/* DWS-native: procedure MakeRandomClouds */

void MakeRandomClouds(void)

{
  int iVar1;
  
  FUN_00705944();
  iVar1 = FUN_00705e08();
  FUN_00591534(*(undefined4 *)(iVar1 + 0xb4));
  return;
}

