// addr:     0060f6dc
// name:     SetRandomExtKey64
// signature: DWS-native: procedure SetRandomExtKey64(const key0, key1: Integer)
// body_size: 30
// callers:   (none)
// callees:   _System_PackInt64
// ----------------------------------------------------------------------


/* DWS-native: procedure SetRandomExtKey64(const key0, key1: Integer) */

void __stdcall SetRandomExtKey64(int key0,int key1)

{
  undefined4 extraout_EDX;
  
  DAT_009048d4 = _System_PackInt64(key0,key1);
  DAT_009048d8 = extraout_EDX;
  return;
}

