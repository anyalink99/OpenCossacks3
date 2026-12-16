// addr:     004054c4
// name:     FUN_004054c4
// signature: (none)
// body_size: 43
// callers:   FUN_004054f0, FUN_0040572e, FUN_00405780, FUN_004058cc, FUN_00405a4c, FUN_00405ab0, _System_LStrAsg
// callees:   _System_AllocMem
// ----------------------------------------------------------------------


undefined4 * FUN_004054c4(int param_1)

{
  undefined4 *puVar1;
  
  if (0 < param_1) {
    puVar1 = (undefined4 *)_System_AllocMem();
    *(undefined2 *)(((param_1 + 10U & 0xfffffffe) - 2) + (int)puVar1) = 0;
    puVar1[1] = param_1;
    *puVar1 = 1;
    return puVar1 + 2;
  }
  return (undefined4 *)0x0;
}

