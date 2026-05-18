// addr:     0089df38
// name:     FUN_0089df38
// signature: (none)
// body_size: 71
// callers:   AddFOWObjects, AddFOWPlayers, ArrayGetIndexByValue, FUN_004cb730, FUN_004cfd0c, FUN_004cfdcc, FUN_004cfe34, FUN_004d2958, FUN_00519418, FUN_00520080, FUN_005200bc, FUN_005200f8, FUN_005b35b8, FUN_005b7be0, FUN_005d89ac, FUN_005d8a10, FUN_005e19c4, FUN_005e26fc, FUN_00614ed8, FUN_006221c8, FUN_0062224c, FUN_00625080, FUN_00625104, FUN_006d66bc, FUN_007075f4, FUN_00725f28, FUN_0072d200, FUN_00731e5c, FUN_00747a50, FUN_0075d340, FUN_0075d4c0, FUN_0075d640, FUN_0075e0b8, FUN_00767ff8, FUN_007680d4, FUN_00768194, FUN_0076857c, FUN_0076867c, FUN_00769ba0, FUN_00770e8c, FUN_00770fd4, FUN_007745dc, FUN_00789e44, FUN_0078a580, FUN_0078ad9c, FUN_0078e054, FUN_0078e0a8, FUN_0078e108, FUN_0078eb78, FUN_0078ebd8, FUN_0078ebf8, FUN_0078fec0, FUN_007b0e38, FUN_007b1f14, FUN_007bfd2c, FUN_007efcec, FUN_007f852c, FUN_007fdf98, FUN_00801590, FUN_00805210, FUN_0080c7d0, FUN_0080c824, FUN_0080c9cc, FUN_00820ca0, FUN_0082176c, FUN_00821bb8, FUN_00822f50, FUN_008231c0, FUN_008233f4, FUN_00823584, FUN_00823a60, FUN_00824a18, FUN_00828728, FUN_0082e480, FUN_0082e6d8, FUN_0084d080, FUN_008534d8, FUN_0085ddf0, FUN_00870734, FUN_00872164, FUN_0087db6c, FUN_00881170, FUN_00887150, FUN_00893908, FUN_00898470, FUN_0089e038, FUN_0089e150, FUN_008c3a10, PlayerAddGroupToArmyByHandle
// callees:   (none)
// ----------------------------------------------------------------------


int FUN_0089df38(int param_1,int param_2)

{
  int iVar1;
  int iVar2;
  int *piVar3;
  bool bVar4;
  int local_14;
  
  iVar1 = *(int *)(param_1 + 0xc);
  bVar4 = iVar1 == 0;
  if (iVar1 < 1) {
    local_14 = -1;
  }
  else {
    iVar2 = iVar1;
    piVar3 = *(int **)(param_1 + 8);
    do {
      if (iVar2 == 0) break;
      iVar2 = iVar2 + -1;
      bVar4 = param_2 == *piVar3;
      piVar3 = piVar3 + 1;
    } while (!bVar4);
    if (bVar4) {
      local_14 = (iVar1 - iVar2) + -1;
    }
    else {
      local_14 = -1;
    }
  }
  return local_14;
}

