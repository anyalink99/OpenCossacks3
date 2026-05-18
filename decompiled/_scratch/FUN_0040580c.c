// addr:     0040580c
// name:     FUN_0040580c
// signature: (none)
// body_size: 162
// callers:   FUN_00426424, FUN_0042d9e0, FUN_0042e918, FUN_004347c0, FUN_00434858, FUN_004496d0, FUN_00454628, FUN_00454f9c, FUN_0046931c, FUN_004703b0, FUN_00470640, FUN_00470700, FUN_0047c3d4, FUN_0047d240, FUN_00481094, FUN_00481444, FUN_004819e4, FUN_00481c34, FUN_0048255c, FUN_00483054, FUN_00483268, FUN_00483e8c, FUN_00483fec, FUN_004844c4, FUN_0048a95c, FUN_0048aa04, FUN_0048ab48, FUN_0048b91c, FUN_0048bb64, FUN_0048da10, FUN_004ab9ec, FUN_004c322c, FUN_004c3a4c, FUN_004e9894, FUN_004eabfc, FUN_004eaf60, FUN_004ebf9c, FUN_004ed970, FUN_004ee87c, FUN_004f0798, FUN_004f0888, FUN_004f0cbc, FUN_004f0d48, FUN_004f7194, FUN_005137fc, FUN_00514928, FUN_0053becc, FUN_00540354, FUN_0054353c, FUN_00544030, FUN_0054416c, FUN_00544be8, FUN_00545148, FUN_00554edc, FUN_0055588c, FUN_00559928, FUN_0055b1a8, FUN_00576fd8, FUN_00577068, FUN_00577e14, FUN_0057e6a0, FUN_0057e844, FUN_00595078, FUN_005a91c4, FUN_005b0b30, FUN_005b0c18, FUN_005b784c, FUN_005e03fc, FUN_005e5aec, FUN_005e5f40, FUN_00616dd8, FUN_007111e4, FUN_00727504, FUN_00729a74, FUN_00729d30, FUN_0072a288, FUN_0072a598, FUN_0072a988, FUN_0072db2c, FUN_00738544, FUN_00746b04, FUN_00749118, FUN_007492ec, FUN_007496d0, FUN_00749d14, FUN_00749da0, FUN_00749e2c, FUN_0074a2e4, FUN_0074a444, FUN_0074a508, FUN_0074ac4c, FUN_0074f350, FUN_00775d28, FUN_007c81a4, FUN_007cdb2c, FUN_007cdf6c, FUN_007e4ca8, FUN_007e5e24, FUN_007ed714, FUN_0082dab4, FUN_0082e438, FUN_0082e650, FUN_0082e698, FUN_00846c40, FUN_0084ed70, FUN_008508ec, FUN_008591a8, FUN_00860d14, FUN_0086414c, FUN_008643a8, FUN_008709e8, FUN_0088e7e0, FUN_00892750, FUN_00892c68, FUN_00893180, FUN_00893914, FUN_00895430, FUN_0089554c, FUN_00896024, FUN_00896550, FUN_0089667c, FUN_008967b4, FUN_00896844, FUN_008968d4, FUN_008969f8, FUN_00896a8c, FUN_00896b1c, FUN_00896bac, FUN_00896c48, FUN_00896cd4, FUN_00896e00, FUN_00896e90, FUN_00896f1c, FUN_00897028, FUN_008970b0, FUN_0089713c, FUN_008971c4, FUN_00897250, FUN_008972dc, FUN_008974f4, FUN_00897600, FUN_008976e0, FUN_008977b8, FUN_00897b0c, FUN_00897cc8, FUN_00897db8, FUN_00897e44, FUN_00897ee8, FUN_00897f78, FUN_0089847c, FUN_00899740, FUN_0089bb80, FUN_0089bcbc, FUN_0089be88, FUN_0089c3f8, FUN_0089c950, FUN_0089da50, FUN_008a1914, FUN_008a1bec, FUN_008a5044, FUN_008cb914, FUN_008cbd1c, FUN_008d6624, FUN_008d67f0, FUN_008d6858, FUN_008d8864, FUN_008d899c, FUN_008e029c, FUN_008e055c, FUN_008e1188, FUN_008e1528, FUN_008e3ca4, FUN_008ed914, GetCastlePlayerBounds, GetCastlePlayerOuterBarbakanHandle
// callees:   (none)
// ----------------------------------------------------------------------


uint * FUN_0040580c(uint *param_1,uint *param_2)

{
  uint uVar1;
  uint *puVar2;
  uint uVar3;
  uint uVar4;
  
  if (param_1 != param_2) {
    if (param_1 == (uint *)0x0) {
      param_1 = (uint *)-param_2[-1];
    }
    else if (param_2 == (uint *)0x0) {
      param_1 = (uint *)param_1[-1];
    }
    else {
      uVar3 = param_2[-1];
      puVar2 = (uint *)(param_1[-1] - uVar3);
      if (param_1[-1] < uVar3 || puVar2 == (uint *)0x0) {
        uVar3 = uVar3 + (int)puVar2;
      }
      for (uVar4 = uVar3 >> 2; uVar4 != 0; uVar4 = uVar4 - 2) {
        if (*param_1 != *param_2) {
          return puVar2;
        }
        if (uVar4 == 1) {
          param_1 = param_1 + 1;
          param_2 = param_2 + 1;
          break;
        }
        if (param_1[1] != param_2[1]) {
          return puVar2;
        }
        param_1 = param_1 + 2;
        param_2 = param_2 + 2;
      }
      uVar3 = uVar3 & 3;
      if (uVar3 != 0) {
        uVar4 = *param_1;
        uVar1 = *param_2;
        if ((char)uVar4 != (char)uVar1) {
          return puVar2;
        }
        if (uVar3 != 1) {
          if ((char)(uVar4 >> 8) != (char)(uVar1 >> 8)) {
            return puVar2;
          }
          if ((uVar3 != 2) && ((uVar4 & 0xff0000) != (uVar1 & 0xff0000))) {
            return puVar2;
          }
        }
      }
      param_1 = (uint *)((int)puVar2 * 2);
    }
  }
  return param_1;
}

