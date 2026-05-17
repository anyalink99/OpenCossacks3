// addr:     0060f6dc
// name:     SetRandomExtKey64
// signature: DWS-native: procedure SetRandomExtKey64(const key0, key1: Integer)
// body_size: 30
// callers:   (none)
// callees:   FUN_008484ac
// ----------------------------------------------------------------------


/* DWS-native: procedure SetRandomExtKey64(const key0, key1: Integer) */

void SetRandomExtKey64(void)

{
  undefined4 extraout_EDX;
  undefined4 in_stack_00000004;
  undefined4 in_stack_00000008;
  
  DAT_009048d4 = FUN_008484ac(in_stack_00000004,in_stack_00000008);
  DAT_009048d8 = extraout_EDX;
  return;
}

