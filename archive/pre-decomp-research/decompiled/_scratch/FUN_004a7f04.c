// addr:     004a7f04
// name:     FUN_004a7f04
// signature: (none)
// body_size: 198
// callers:   FUN_005d71a0, FUN_005d8a10, FUN_005d90c8
// callees:   FUN_004a582c
// ----------------------------------------------------------------------


undefined4 FUN_004a7f04(undefined4 param_1,int param_2)

{
  float fVar1;
  undefined2 extraout_var;
  float10 in_ST0;
  float10 in_ST1;
  float10 in_ST2;
  float10 in_ST3;
  float10 in_ST4;
  float10 in_ST5;
  
  FUN_004a582c(param_2,param_1);
  FUN_004a582c(param_2 + 0x20,param_1);
  FUN_004a582c(param_2 + 0x10,param_1);
  FUN_004a582c(param_2 + 0x30,param_1);
  FUN_004a582c(param_2 + 0x40,param_1);
  FUN_004a582c(param_2 + 0x50,param_1);
  fVar1 = (float)in_ST5;
  if ((((0.0 < (float)in_ST0) && (0.0 < (float)in_ST1)) && (0.0 < (float)in_ST2)) &&
     (((0.0 < (float)in_ST3 && (0.0 < (float)in_ST4)) && (fVar1 >= 0.0 && (fVar1 == 0.0) == 0)))) {
    return CONCAT31((int3)(CONCAT22(extraout_var,
                                    (ushort)(fVar1 < 0.0) << 8 | (ushort)NAN(fVar1) << 10 |
                                    (ushort)(fVar1 == 0.0) << 0xe) >> 8),1);
  }
  return 0;
}

