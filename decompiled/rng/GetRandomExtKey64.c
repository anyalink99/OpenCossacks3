// addr:     0060f6bc
// name:     GetRandomExtKey64
// signature: DWS-native: procedure GetRandomExtKey64(var key0: Integer; var key1: Integer)
// body_size: 30
// callers:   (none)
// callees:   _System_UnpackInt64
// ----------------------------------------------------------------------


/* DWS-native: procedure GetRandomExtKey64(var key0: Integer; var key1: Integer) */

void __stdcall GetRandomExtKey64(int *key0,int *key1)

{
  undefined4 in_ECX;
  
  _System_UnpackInt64(key0,key1,in_ECX,DAT_009048d4,DAT_009048d8);
  return;
}

