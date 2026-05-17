// =============================================================== //
// Bucket: _rtl/system
// Functions: 5
// =============================================================== //
//
// Table of contents:
//   _System_Add64                                                @ 004067b8  body=122, callers=9
//   _System_Mul64                                                @ 00406718  body=35, callers=12
//   _System_PackInt64                                            @ 008484ac  body=34, callers=8
//   _System_Random                                               @ 00403a28  body=39, callers=34
//   _System_UnpackInt64                                          @ 008484d0  body=17, callers=5
//
// =============================================================== //

// ====================================================================== //
// addr:      004067b8
// name:      _System_Add64
// signature: anonymous-named: Delphi RTL 64-bit addition helper. Takes (a_low, a_high), returns 64-bit sum in EDX:EAX with carry propagation.
// body_size: 122
// callers (9): FUN_00406874, FUN_0041eb9c, FUN_007281bc, FUN_0072d2b8, FUN_0078ee24, FUN_00809634, FUN_0086df8c, FUN_0086dfd4, ... +1 more
// callees (0): (none)
// ====================================================================== //


/* anonymous-named: Delphi RTL 64-bit addition helper. Takes (a_low, a_high), returns 64-bit sum in
   EDX:EAX with carry propagation. */

uint _System_Add64(uint a_lo,uint a_hi)

{
  int iVar1;
  uint uVar2;
  uint uVar3;
  bool bVar4;
  bool bVar5;
  bool bVar6;
  uint in_stack_00000004;
  uint in_stack_00000008;
  
  if ((in_stack_00000008 == 0) && ((a_hi == 0 || (in_stack_00000004 == 0)))) {
    uVar2 = (uint)(CONCAT44(a_hi,a_lo) % (ulonglong)in_stack_00000004);
  }
  else {
    bVar6 = (int)a_hi < 0;
    if (bVar6) {
      bVar4 = a_lo != 0;
      a_lo = -a_lo;
      a_hi = -(uint)bVar4 - a_hi;
    }
    if ((int)in_stack_00000008 < 0) {
      bVar4 = in_stack_00000004 != 0;
      in_stack_00000004 = -in_stack_00000004;
      in_stack_00000008 = -(uint)bVar4 - in_stack_00000008;
    }
    iVar1 = 0x40;
    uVar3 = 0;
    uVar2 = 0;
    do {
      bVar4 = (int)a_lo < 0;
      a_lo = a_lo * 2;
      bVar5 = (int)a_hi < 0;
      a_hi = a_hi << 1 | (uint)bVar4;
      bVar4 = (int)uVar2 < 0;
      uVar2 = uVar2 << 1 | (uint)bVar5;
      uVar3 = uVar3 << 1 | (uint)bVar4;
      if ((in_stack_00000008 <= uVar3) &&
         ((uVar3 != in_stack_00000008 || (in_stack_00000004 <= uVar2)))) {
        bVar4 = uVar2 < in_stack_00000004;
        uVar2 = uVar2 - in_stack_00000004;
        uVar3 = (uVar3 - in_stack_00000008) - (uint)bVar4;
        a_lo = a_lo + 1;
      }
      iVar1 = iVar1 + -1;
    } while (iVar1 != 0);
    if (bVar6) {
      uVar2 = -uVar2;
    }
  }
  return uVar2;
}


// ====================================================================== //
// addr:      00406718
// name:      _System_Mul64
// signature: anonymous-named: Delphi RTL 64-bit multiplication helper (System unit). Takes (mul_low, mul_high, ?, a_low, a_high), returns 64-bit product in EDX:EAX.
// body_size: 35
// callers (12): FUN_00406950, FUN_0041eb9c, FUN_004d1898, FUN_004d224c, FUN_004d24d8, FUN_007281bc, FUN_0072d2b8, FUN_0078ee24, ... +4 more
// callees (0): (none)
// ====================================================================== //


/* anonymous-named: Delphi RTL 64-bit multiplication helper (System unit). Takes (mul_low, mul_high,
   ?, a_low, a_high), returns 64-bit product in EDX:EAX. */

int _System_Mul64(int mul_lo,int mul_hi,int _unused_ecx,int a_lo,int a_hi)

{
  return mul_lo * a_lo;
}


// ====================================================================== //
// addr:      008484ac
// name:      _System_PackInt64
// signature: anonymous-named: Delphi RTL helper for packing two 32-bit halves into an Int64 in EDX:EAX (low + high -> Int64).
// body_size: 34
// callers (8): DecalSetManagerBuildConnections64, GenerateMapNeeded, GenerateMapNeededExt, GenerateMapNeededExtBorder, SetGlobalMapGeneratorRandomKey, SetMapGeneratorRandomKey, SetMapNeeded, SetRandomExtKey64
// callees (0): (none)
// ====================================================================== //


/* anonymous-named: Delphi RTL helper for packing two 32-bit halves into an Int64 in EDX:EAX (low +
   high -> Int64). */

int _System_PackInt64(int lo,int hi)

{
  return hi;
}


// ====================================================================== //
// addr:      00403a28
// name:      _System_Random
// signature: anonymous-named: Delphi RTL System._Random â the 32-bit LCG that mutates the global RandSeed (DAT_009048d4/d8) and returns a Float in [0, 1). Wrapped by DWS-native `Random`.
// body_size: 39
// callers (34): FUN_0050b918, FUN_00580c40, FUN_00581080, FUN_00582914, FUN_0058b6ac, FUN_00591534, FUN_0059c000, FUN_0072d2b8, ... +26 more
// callees (0): (none)
// ====================================================================== //


/* anonymous-named: Delphi RTL System._Random â the 32-bit LCG that mutates the global RandSeed
   (DAT_009048d4/d8) and returns a Float in [0, 1). Wrapped by DWS-native `Random`. */

undefined4 _System_Random(void)

{
  undefined4 in_EAX;
  
  DAT_008f2008 = DAT_008f2008 * 0x8088405 + 1;
  return in_EAX;
}


// ====================================================================== //
// addr:      008484d0
// name:      _System_UnpackInt64
// signature: anonymous-named: Delphi RTL helper for unpacking an Int64 in EDX:EAX into two 32-bit halves stored via var-pointer arguments.
// body_size: 17
// callers (5): GenerateMapRandKey, GetGlobalMapGeneratorRandomKey, GetMapGeneratorRandomKey, GetMapNeeded, GetRandomExtKey64
// callees (0): (none)
// ====================================================================== //


/* anonymous-named: Delphi RTL helper for unpacking an Int64 in EDX:EAX into two 32-bit halves
   stored via var-pointer arguments. */

void _System_UnpackInt64(int *out_lo,int *out_hi,int _unused_ecx,int in_lo,int in_hi)

{
  *out_lo = in_hi;
  *out_hi = in_lo;
  return;
}


