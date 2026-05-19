// addr:     0082ab74
// name:     FUN_0082ab74
// signature: (none)
// body_size: 78
// callers:   FUN_0073eff0
// callees:   FUN_004a582c, _Vector_Init3Reversed_Alt
// ----------------------------------------------------------------------


undefined4
FUN_0082ab74(int param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,undefined4 param_5
            ,undefined4 param_6)

{
  bool bVar1;
  bool bVar2;
  bool bVar3;
  float10 fVar4;
  undefined2 extraout_var;
  byte bVar5;
  float10 in_ST0;
  float10 in_ST1;
  float10 in_ST2;
  float10 in_ST3;
  float10 in_ST4;
  float10 in_ST5;
  float10 in_ST6;
  float10 in_ST7;
  undefined1 local_10 [12];
  
  _Vector_Init3Reversed_Alt(local_10,param_2,param_3,param_4,param_5,param_6);
  bVar5 = 0;
  do {
    FUN_004a582c(param_1 + 4 + (uint)bVar5 * 0x10,local_10);
    fVar4 = (float10)0.0;
    bVar1 = NAN(in_ST0);
    bVar2 = in_ST0 < fVar4;
    bVar3 = in_ST0 == fVar4;
    if (bVar2 || bVar3 != 0) {
      return 0;
    }
    bVar5 = bVar5 + 1;
    in_ST0 = in_ST1;
    in_ST1 = in_ST2;
    in_ST2 = in_ST3;
    in_ST3 = in_ST4;
    in_ST4 = in_ST5;
    in_ST5 = in_ST6;
    in_ST6 = in_ST7;
  } while (bVar5 != 6);
  return CONCAT31((int3)(CONCAT22(extraout_var,
                                  (ushort)bVar2 << 8 | (ushort)(bVar1 || NAN(fVar4)) << 10 |
                                  (ushort)bVar3 << 0xe) >> 8),1);
}

