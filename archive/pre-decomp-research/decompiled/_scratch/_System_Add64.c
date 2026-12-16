// addr:     004067b8
// name:     _System_Add64
// signature: anonymous-named: Delphi RTL 64-bit addition helper. Takes (a_low, a_high), returns 64-bit sum in EDX:EAX with carry propagation.
// body_size: 122
// callers:   FUN_00406874, FUN_0041eb9c, FUN_007281bc, FUN_0072d2b8, FUN_0078ee24, FUN_00809634, FUN_0086df8c, FUN_0086dfd4, RandomExt
// callees:   (none)
// ----------------------------------------------------------------------


/* WARNING: Unknown calling convention -- yet parameter storage is locked */
/* anonymous-named: Delphi RTL 64-bit addition helper. Takes (a_low, a_high), returns 64-bit sum in
   EDX:EAX with carry propagation. */

longlong * _System_Add64(longlong *__return_storage_ptr__,uint a_lo,uint a_hi)

{
  int iVar1;
  longlong *plVar2;
  uint uVar3;
  bool bVar4;
  bool bVar5;
  bool bVar6;
  longlong *in_stack_00000004;
  uint in_stack_00000008;
  
  if ((in_stack_00000008 == 0) && ((a_lo == 0 || (in_stack_00000004 == (longlong *)0x0)))) {
    plVar2 = (longlong *)(CONCAT44(a_lo,__return_storage_ptr__) % ZEXT48(in_stack_00000004));
  }
  else {
    bVar6 = (int)a_lo < 0;
    if (bVar6) {
      bVar4 = __return_storage_ptr__ != (longlong *)0x0;
      __return_storage_ptr__ = (longlong *)-(int)__return_storage_ptr__;
      a_lo = -(uint)bVar4 - a_lo;
    }
    if ((int)in_stack_00000008 < 0) {
      bVar4 = in_stack_00000004 != (longlong *)0x0;
      in_stack_00000004 = (longlong *)-(int)in_stack_00000004;
      in_stack_00000008 = -(uint)bVar4 - in_stack_00000008;
    }
    iVar1 = 0x40;
    uVar3 = 0;
    plVar2 = (longlong *)0x0;
    do {
      bVar4 = (int)__return_storage_ptr__ < 0;
      __return_storage_ptr__ = (longlong *)((int)__return_storage_ptr__ * 2);
      bVar5 = (int)a_lo < 0;
      a_lo = a_lo << 1 | (uint)bVar4;
      bVar4 = (int)plVar2 < 0;
      plVar2 = (longlong *)((int)plVar2 << 1 | (uint)bVar5);
      uVar3 = uVar3 << 1 | (uint)bVar4;
      if ((in_stack_00000008 <= uVar3) &&
         ((uVar3 != in_stack_00000008 || (in_stack_00000004 <= plVar2)))) {
        bVar4 = plVar2 < in_stack_00000004;
        plVar2 = (longlong *)((int)plVar2 - (int)in_stack_00000004);
        uVar3 = (uVar3 - in_stack_00000008) - (uint)bVar4;
        __return_storage_ptr__ = (longlong *)((int)__return_storage_ptr__ + 1);
      }
      iVar1 = iVar1 + -1;
    } while (iVar1 != 0);
    if (bVar6) {
      plVar2 = (longlong *)-(int)plVar2;
    }
  }
  return plVar2;
}

