// addr:     0060f64c
// name:     RandomExt
// signature: DWS-native: function RandomExt(): Float
// body_size: 75
// callers:   (none)
// callees:   _System_Add64, _System_Mul64
// ----------------------------------------------------------------------


/* DWS-native: function RandomExt(): Float */

float __stdcall RandomExt(void)

{
  uint uVar1;
  undefined4 in_ECX;
  int extraout_EDX;
  undefined4 extraout_EDX_00;
  
  uVar1 = _System_Mul64(0xfc0d,0,in_ECX,DAT_009048d4,DAT_009048d8);
  DAT_009048d4 = (float)_System_Add64(uVar1 + 0x3c6ef35f,extraout_EDX + (uint)(0xc3910ca0 < uVar1));
  DAT_009048d8 = extraout_EDX_00;
  return DAT_009048d4;
}

