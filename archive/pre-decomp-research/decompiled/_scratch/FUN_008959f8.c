// addr:     008959f8
// name:     FUN_008959f8
// signature: (none)
// body_size: 326
// callers:   FUN_004ed970, FUN_004eed04, FUN_004eee8c, FUN_004f1a78, FUN_0050c7bc, FUN_005118e4, FUN_00543620, FUN_00546dbc, FUN_00562f24, FUN_0056aad4, FUN_00573fe4, FUN_00574e0c, FUN_00575c4c, FUN_00575d94, FUN_00576144, FUN_00576278, FUN_005770b0, FUN_0057e478, FUN_0057eb50, FUN_0058a8c8, FUN_0058dec4, FUN_00591c3c, FUN_0059b2b4, FUN_0059ead4, FUN_005a1470, FUN_005a2028, FUN_005a4270, FUN_005a65dc, FUN_005a6a00, FUN_005a91c4, FUN_005a9488, FUN_005d6200, FUN_005e02d0, FUN_005e04ac, FUN_005e0ccc, FUN_005e1b04, FUN_005e1db4, FUN_005e283c, FUN_005e2b68, FUN_005e37f8, FUN_005e3d34, FUN_005e4594, FUN_00614628, FUN_00616878, FUN_00619990, FUN_0062282c, FUN_006256f4, FUN_007053b8, FUN_0070816c, FUN_007089b8, FUN_007098a8, FUN_0070a708, FUN_00711518, FUN_0071a72c, FUN_0072959c, FUN_00729924, FUN_00729bf8, FUN_00729de0, FUN_00729f18, FUN_0072a154, FUN_0072a338, FUN_0072a468, FUN_0072a648, FUN_0072aa74, FUN_0072b110, FUN_0072da28, FUN_0072f9b8, FUN_0072fd34, FUN_00730498, FUN_00730bb4, FUN_00731184, FUN_007318ec, FUN_0073791c, FUN_0074a658, FUN_0074ac4c, FUN_0075d340, FUN_0075d4c0, FUN_0075d640, FUN_0075d81c, FUN_00761510, FUN_00767538, FUN_00768f48, FUN_00769228, FUN_00770834, FUN_007759d4, FUN_00775cb0, FUN_00799554, FUN_007aaf10, FUN_007ab704, FUN_007e7560, FUN_007e7a34, FUN_007e9058, FUN_007e9ec8, FUN_00806a38, FUN_00806e20, FUN_00807280, FUN_00807774, FUN_008079e0, FUN_0080b878, FUN_0082e6e0, FUN_00835544, FUN_0083675c, FUN_00852298, FUN_00853150, FUN_0085a2a0, FUN_0085b350, FUN_00860094, FUN_00861430, FUN_00862988, FUN_00862fd4, FUN_00865f30, FUN_0086e6e4, FUN_00870bdc, FUN_00872284, FUN_00883280, FUN_00893ed8, FUN_00895430, FUN_008959f8, FUN_00896024, FUN_008960f4, FUN_0089630c, FUN_00896550, FUN_0089667c, FUN_008967b4, FUN_00896844, FUN_008968d4, FUN_008969f8, FUN_00896a8c, FUN_00896b1c, FUN_00896bac, FUN_00896c48, FUN_00896cd4, FUN_00896e00, FUN_008974f4, FUN_008976e0, FUN_008977b8, FUN_008978c0, FUN_008979f4, FUN_00897db8, FUN_00897e44, FUN_00897ee8, FUN_00897f78, FUN_00898004, FUN_0089847c, FUN_008e815c, FUN_008e81b4, FUN_008e8254, FUN_008e82b8, FUN_008e89e4, FUN_008e913c, LanPublicServerUpdateStats, ParserCopyFromByKey, ParserCopyToByKey, ParserFree, ParserGetCountByKey, ParserSelectByHandleByKey, ParserSelectByKey
// callees:   FUN_00405498, FUN_004056c0, FUN_00405920, FUN_00405a04, FUN_0040c138, FUN_008959f8, FUN_0089df30, _System_LStrAddRef, _System_LStrArrayClr, _System_LStrClr, _System_LStrEqu
// ----------------------------------------------------------------------


void FUN_008959f8(int param_1,char *param_2)

{
  bool bVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_3c;
  undefined1 *puStack_38;
  undefined1 *puStack_34;
  char *local_24;
  undefined4 local_20;
  char *local_1c;
  char *local_18;
  int local_14;
  int local_10;
  char *local_c;
  int local_8;
  
  local_24 = (char *)0x0;
  local_20 = 0;
  local_18 = (char *)0x0;
  local_1c = (char *)0x0;
  puStack_34 = (undefined1 *)0x895a1d;
  local_c = param_2;
  local_8 = param_1;
  _System_LStrAddRef(param_2);
  puStack_38 = &LAB_00895b3e;
  uStack_3c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_3c;
  puStack_34 = &stack0xfffffffc;
  FUN_00405498(&local_1c,local_c);
  local_14 = FUN_004056c0(local_1c);
  if ((1 < local_14) &&
     ((((*local_1c == '\t' || (*local_1c == ' ')) || (local_1c[local_14 + -1] == '\t')) ||
      (local_1c[local_14 + -1] == ' ')))) {
    FUN_0040c138(local_1c,&local_20);
    FUN_00405498(&local_1c,local_20);
    local_14 = FUN_004056c0(local_1c);
  }
  local_10 = FUN_00405a04(&DAT_00895b58,local_1c);
  if (local_10 < 1) {
    FUN_00405498(&local_18,local_1c);
  }
  else {
    FUN_00405920(local_1c,1,local_10 + -1,&local_18);
  }
  iVar3 = *(int *)(*(int *)(local_8 + 0xc) + 0xc);
  if (-1 < iVar3 + -1) {
    iVar4 = 0;
    do {
      iVar2 = FUN_0089df30(*(undefined4 *)(local_8 + 0xc),iVar4);
      bVar1 = _System_LStrEqu(*(char **)(iVar2 + 0x14),local_18);
      if (bVar1) {
        if (local_10 != 0) {
          FUN_00405920(local_1c,local_10 + 1,local_14,&local_24);
          FUN_008959f8(iVar2,local_24);
        }
        break;
      }
      iVar4 = iVar4 + 1;
      iVar3 = iVar3 + -1;
    } while (iVar3 != 0);
  }
  *in_FS_OFFSET = uStack_3c;
  puStack_34 = &LAB_00895b45;
  puStack_38 = (undefined1 *)0x895b35;
  _System_LStrArrayClr(&local_24,4);
  puStack_38 = (undefined1 *)0x895b3d;
  _System_LStrClr(&local_c);
  return;
}

