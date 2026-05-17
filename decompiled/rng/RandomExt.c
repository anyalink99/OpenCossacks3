// addr:     0060f64c
// name:     RandomExt
// signature: DWS-native: function RandomExt(): Float
// body_size: 75
// callers:   (none)
// callees:   FUN_00406718, FUN_004067b8
// ----------------------------------------------------------------------


/* DWS-native: function RandomExt(): Float */

void RandomExt(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  uint uVar1;
  int extraout_EDX;
  undefined4 extraout_EDX_00;
  
  uVar1 = FUN_00406718(0xfc0d,0,param_3,DAT_009048d4,DAT_009048d8);
  DAT_009048d4 = FUN_004067b8(uVar1 + 0x3c6ef35f,extraout_EDX + (uint)(0xc3910ca0 < uVar1));
  DAT_009048d8 = extraout_EDX_00;
  return;
}

