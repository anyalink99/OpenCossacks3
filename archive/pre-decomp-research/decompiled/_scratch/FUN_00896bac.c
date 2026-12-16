// addr:     00896bac
// name:     FUN_00896bac
// signature: (none)
// body_size: 127
// callers:   FUN_004cc5fc, FUN_004eea74, FUN_004eee8c, FUN_004f258c, FUN_00546dbc, FUN_00562f24, FUN_0056aad4, FUN_00574e0c, FUN_005766f8, FUN_005776c0, FUN_0057dc6c, FUN_0057eb50, FUN_00584c14, FUN_0058dec4, FUN_0059b2b4, FUN_005a1cd0, FUN_005a2028, FUN_005a4270, FUN_005a5154, FUN_005a91c4, FUN_005a9488, FUN_005d3260, FUN_005d570c, FUN_005dca04, FUN_005de5e8, FUN_005df0c8, FUN_005df3fc, FUN_005e00a4, FUN_005e02d0, FUN_005e0ccc, FUN_005e1db4, FUN_005e2b68, FUN_005e37f8, FUN_005e3d34, FUN_005e4594, FUN_005f7584, FUN_00616878, FUN_00619990, FUN_00620d38, FUN_0062282c, FUN_006256f4, FUN_007053b8, FUN_00707ddc, FUN_0070816c, FUN_007089b8, FUN_007098a8, FUN_007111e4, FUN_00711518, FUN_0071a72c, FUN_0071ce94, FUN_00729328, FUN_0072959c, FUN_00729bf8, FUN_00729f18, FUN_0072a154, FUN_0072a468, FUN_0072a79c, FUN_0072b110, FUN_0072d858, FUN_0072f54c, FUN_0072facc, FUN_0072fd34, FUN_0072ff44, FUN_00730188, FUN_00730498, FUN_00730a30, FUN_00730bb4, FUN_00730f28, FUN_00731184, FUN_00750c70, FUN_0075463c, FUN_007547cc, FUN_00754bb0, FUN_0075c388, FUN_0075d298, FUN_0075d340, FUN_0075d4c0, FUN_0075d640, FUN_0075d81c, FUN_0075fee0, FUN_00761510, FUN_00767538, FUN_0076ec94, FUN_007759d4, FUN_00799554, FUN_007a27e0, FUN_007aaa2c, FUN_007c5fe8, FUN_007e7560, FUN_007e9058, FUN_007f00dc, FUN_007f9028, FUN_0080635c, FUN_00806a38, FUN_00807280, FUN_00807774, FUN_00807de4, FUN_0080b878, FUN_00834d30, FUN_00835544, FUN_0083675c, FUN_008509ec, FUN_00852298, FUN_00853150, FUN_00854398, FUN_00859640, FUN_0085a2a0, FUN_0085b350, FUN_00860094, FUN_0086066c, FUN_008619d0, FUN_00862988, FUN_00862fd4, FUN_00864da0, FUN_00865f30, FUN_00866878, FUN_008689d0, FUN_0086a2b4, FUN_0086b824, FUN_0086c244, FUN_0086e284, FUN_0086ecd4, FUN_008700b8, FUN_00870bdc, FUN_00871b70, FUN_00872284, FUN_00883280, FUN_00891ee0, FUN_00893ed8, FUN_0089489c, FUN_008d22f4, FUN_008d2f14, FUN_008e8580, FUN_008e86a4, FUN_008e89e4, FUN_008e998c, ParserFindChildIndexByEqualChildKey, ParserFindChildIndexByNotEqualChildKey, ParserGetValueByKey, ParserGetValueByKeyByHandle
// callees:   FUN_0040580c, FUN_008959f8, FUN_0089bb4c, _System_LStrAddRef, _System_LStrAsg, _System_LStrClr
// ----------------------------------------------------------------------


void FUN_00896bac(int param_1,char *param_2,char *param_3,char **param_4)

{
  char cVar1;
  char *pcVar2;
  undefined4 *in_FS_OFFSET;
  bool bVar3;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  char *local_8;
  
  puStack_18 = (undefined1 *)0x896bc5;
  local_8 = param_2;
  _System_LStrAddRef(param_2);
  bVar3 = true;
  puStack_1c = &LAB_00896c2b;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  puStack_18 = &stack0xfffffffc;
  FUN_0040580c(local_8,&DAT_00896c44);
  if (!bVar3) {
    param_1 = FUN_008959f8(param_1,local_8);
  }
  if (param_1 != 0) {
    pcVar2 = _System_LStrClr(param_4);
    cVar1 = FUN_0089bb4c(&PTR_FUN_0089b874,*(undefined4 *)(param_1 + 0x10),pcVar2);
    if (cVar1 != '\0') goto LAB_00896c15;
  }
  _System_LStrAsg(param_4,param_3);
LAB_00896c15:
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_00896c32;
  puStack_1c = (undefined1 *)0x896c2a;
  _System_LStrClr(&local_8);
  return;
}

