// addr:     0060f6a4
// name:     SetRandomKey
// signature: DWS-native: procedure SetRandomKey(key: Integer)
// body_size: 23
// callers:   (none)
// callees:   (none)
// ----------------------------------------------------------------------


/* DWS-native: procedure SetRandomKey(key: Integer) */

void SetRandomKey(void)

{
  int in_stack_00000004;
  
  DAT_009048d4 = in_stack_00000004;
  DAT_009048d8 = in_stack_00000004 >> 0x1f;
  return;
}

