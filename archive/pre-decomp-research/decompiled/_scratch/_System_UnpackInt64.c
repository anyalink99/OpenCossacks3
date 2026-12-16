// addr:     008484d0
// name:     _System_UnpackInt64
// signature: anonymous-named: Delphi RTL helper for unpacking an Int64 in EDX:EAX into two 32-bit halves stored via var-pointer arguments.
// body_size: 17
// callers:   GenerateMapRandKey, GetGlobalMapGeneratorRandomKey, GetMapGeneratorRandomKey, GetMapNeeded, GetRandomExtKey64
// callees:   (none)
// ----------------------------------------------------------------------


/* WARNING: Unknown calling convention -- yet parameter storage is locked */
/* anonymous-named: Delphi RTL helper for unpacking an Int64 in EDX:EAX into two 32-bit halves
   stored via var-pointer arguments. */

void _System_UnpackInt64(int *out_lo,int *out_hi,int _unused_ecx,int in_lo,int in_hi)

{
  *out_lo = in_hi;
  *out_hi = in_lo;
  return;
}

