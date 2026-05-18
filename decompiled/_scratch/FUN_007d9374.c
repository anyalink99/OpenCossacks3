// addr:     007d9374
// name:     FUN_007d9374
// signature: (none)
// body_size: 83
// callers:   FUN_0073c330, FUN_007a13a0, FUN_007b5434, FUN_007b59f8, FUN_007b5d74, FUN_007b7d4c, FUN_007cbd3c, FUN_007cfafc, FUN_007d6460, FUN_007d6968, FUN_007db9c8, FUN_007dc8e0, FUN_007de030, FUN_007e0d8c, FUN_007e3680, FUN_007e5aa4, FUN_0084a5a4, FUN_0084a930, FUN_0084b10c, FUN_0084b714, FUN_0084bc8c, GameObjectMyAddPath, GameObjectMyCreatePath, GetMapCollisionTag, GetMapCollisionTagInRadius, GetSLogicTestLineDistance, MapDrawCollision, MapDrawCustomMaskCollision, MapDrawCustomMaskCollisionInGameObject, SLogicFrmPointGetPath
// callees:   FUN_004a6aa0
// ----------------------------------------------------------------------


void FUN_007d9374(int param_1,undefined4 param_2,int *param_3)

{
  int iVar1;
  int iVar2;
  
  iVar1 = FUN_004a6aa0();
  iVar2 = (int)*(uint *)(param_1 + 4) >> 1;
  if (iVar2 < 0) {
    iVar2 = iVar2 + (uint)((*(uint *)(param_1 + 4) & 1) != 0);
  }
  *param_3 = iVar1 + iVar2;
  iVar1 = FUN_004a6aa0();
  iVar2 = (int)*(uint *)(param_1 + 8) >> 1;
  if (iVar2 < 0) {
    iVar2 = iVar2 + (uint)((*(uint *)(param_1 + 8) & 1) != 0);
  }
  param_3[1] = iVar1 + iVar2;
  return;
}

