// addr:     0060f6a4
// name:     SetRandomKey
// signature: DWS-native: procedure SetRandomKey(key: Integer)
// body_size: 23
// callers:   (none)
// callees:   (none)
// ----------------------------------------------------------------------


/* DWS-native: procedure SetRandomKey(key: Integer) */

void __stdcall SetRandomKey(int key)

{
  DAT_009048d4 = key;
  DAT_009048d8 = key >> 0x1f;
  return;
}

