// addr:     00406718
// name:     _System_Mul64
// signature: anonymous-named: Delphi RTL 64-bit multiplication helper (System unit). Takes (mul_low, mul_high, ?, a_low, a_high), returns 64-bit product in EDX:EAX.
// body_size: 35
// callers:   FUN_00406950, FUN_0041eb9c, FUN_004d1898, FUN_004d224c, FUN_004d24d8, FUN_007281bc, FUN_0072d2b8, FUN_0078ee24, FUN_00809634, FUN_0086df8c, FUN_0086dfd4, RandomExt
// callees:   (none)
// ----------------------------------------------------------------------


/* WARNING: Unknown calling convention -- yet parameter storage is locked */
/* anonymous-named: Delphi RTL 64-bit multiplication helper (System unit). Takes (mul_low, mul_high,
   ?, a_low, a_high), returns 64-bit product in EDX:EAX. */

longlong *
_System_Mul64(longlong *__return_storage_ptr__,int mul_lo,int mul_hi,int _unused_ecx,int a_lo,
             int a_hi)

{
  return (longlong *)((int)__return_storage_ptr__ * _unused_ecx);
}

