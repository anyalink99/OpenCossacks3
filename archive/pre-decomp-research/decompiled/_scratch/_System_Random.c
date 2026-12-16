// addr:     00403a28
// name:     _System_Random
// signature: anonymous-named: Delphi RTL System._Random â the 32-bit LCG that mutates the global RandSeed (DAT_009048d4/d8) and returns a Float in [0, 1). Wrapped by DWS-native `Random`.
// body_size: 39
// callers:   FUN_0050b918, FUN_00580c40, FUN_00581080, FUN_00582914, FUN_0058b6ac, FUN_00591534, FUN_0059c000, FUN_0072d2b8, FUN_0073eb8c, FUN_00755f30, FUN_0078e4c0, FUN_007c5594, FUN_007c57c4, FUN_007d496c, FUN_007e0d8c, FUN_007e594c, FUN_008300d4, FUN_00858d84, FUN_0087a45c, FUN_0087a4d4, FUN_0087e8bc, FUN_00881b10, FUN_00883de4, FUN_00883fa4, FUN_008844cc, FUN_00885958, FUN_00885ae4, FUN_00885cb0, FUN_00888bdc, FUN_0088a3f4, FUN_0088a56c, FUN_0088a694, FUN_0088a82c, Random
// callees:   (none)
// ----------------------------------------------------------------------


/* WARNING: Unknown calling convention -- yet parameter storage is locked */
/* anonymous-named: Delphi RTL System._Random â the 32-bit LCG that mutates the global RandSeed
   (DAT_009048d4/d8) and returns a Float in [0, 1). Wrapped by DWS-native `Random`. */

uint _System_Random(void)

{
  uint in_EAX;
  
  DAT_008f2008 = DAT_008f2008 * 0x8088405 + 1;
  return in_EAX;
}

