// addr:     005b4874
// name:     FUN_005b4874
// signature: (none)
// body_size: 64
// callers:   FUN_007324dc, FUN_00732a2c, FUN_00732bdc, FUN_00732d8c, RecordCustomWriteBit
// callees:   FUN_005b4838
// ----------------------------------------------------------------------


undefined4 FUN_005b4874(int param_1,char param_2)

{
  undefined4 uVar1;
  
  uVar1 = 1;
  if (*(char *)(param_1 + 0x15) == '\0') {
    *(undefined1 *)(param_1 + 0x15) = 1;
  }
  if (param_2 == '\0') {
    *(byte *)(param_1 + 0x14) = *(byte *)(param_1 + 0x14) & ~*(byte *)(param_1 + 0x15);
  }
  else {
    *(byte *)(param_1 + 0x14) = *(byte *)(param_1 + 0x14) | *(byte *)(param_1 + 0x15);
  }
  *(char *)(param_1 + 0x15) = *(char *)(param_1 + 0x15) << 1;
  if (*(char *)(param_1 + 0x15) == '\0') {
    uVar1 = FUN_005b4838(param_1,*(undefined1 *)(param_1 + 0x14));
    *(undefined1 *)(param_1 + 0x14) = 0;
    *(undefined1 *)(param_1 + 0x15) = 0;
  }
  return uVar1;
}

