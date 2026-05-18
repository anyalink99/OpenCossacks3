// addr:     004c3618
// name:     FUN_004c3618
// signature: (none)
// body_size: 147
// callers:   CreateSnapShot, CreateSnapShotExt, FUN_004ea9b0, FUN_004eb070, FUN_004ed970, FUN_00543488, FUN_0054353c, FUN_00544924, FUN_00556ef8, FUN_00557918, FUN_0056119c, FUN_005617ec, FUN_00562ec0, FUN_00562f24, FUN_00567db0, FUN_005680b0, FUN_005683a8, FUN_00572f30, FUN_00573038, FUN_00573f78, FUN_00574e0c, FUN_005766a0, FUN_00587618, FUN_0058a85c, FUN_0058b820, FUN_0058de58, FUN_0058dec4, FUN_0058ed08, FUN_0059038c, FUN_00591bd0, FUN_00592bf8, FUN_005956c4, FUN_00596edc, FUN_0059e068, FUN_0059ea68, FUN_005a1404, FUN_005a4874, FUN_005a56c0, FUN_005a62f0, FUN_005a6994, FUN_005dcb14, FUN_005dd380, FUN_005dd5fc, FUN_005dda5c, FUN_005ddfd0, FUN_005de590, FUN_005de5e8, FUN_005ded1c, FUN_005df068, FUN_005df6d0, FUN_005e044c, FUN_005e2b68, FUN_005e3574, FUN_005e37f8, FUN_005e3d34, FUN_005e4594, FUN_00711178, FUN_007111e4, FUN_007130a0, FUN_00714270, FUN_00714660, FUN_0071a6cc, FUN_0071cdfc, FUN_00729d80, FUN_0072a2d8, FUN_0072a5e8, FUN_0072aa14, FUN_0072b0b0, FUN_0072d9c8, FUN_0072f958, FUN_00731854, FUN_00738544, FUN_0074a5c0, FUN_0074abb4, FUN_0074d5c4, FUN_0074d634, FUN_0074d828, FUN_0074da28, FUN_0074dcc4, FUN_0074ddfc, FUN_0074e384, FUN_00750c1c, FUN_00753890, FUN_00753914, FUN_00753c18, FUN_00753cbc, FUN_00753d60, FUN_00753e04, FUN_00753f2c, FUN_00753fec, FUN_0075ca34, FUN_0075d1d0, FUN_0075d340, FUN_0075d4c0, FUN_0075d640, FUN_0075d7c0, FUN_00760ce4, FUN_00761c34, FUN_007691d0, FUN_0076ebe8, FUN_00775974, FUN_00775cb0, FUN_00775d28, FUN_0078a21c, FUN_0078ef14, FUN_007aa9d0, FUN_007e3c94, FUN_007e79c8, FUN_007e9e5c, FUN_00806dc0, FUN_00807980, FUN_00834a90, FUN_008462bc, FUN_0084f4f8, FUN_00853448, FUN_0085a2a0, FUN_00861330, FUN_008613d8, FUN_00861970, FUN_008619d0, FUN_008620c0, FUN_00862854, FUN_00864da0, FUN_00867cdc, FUN_008708fc, FUN_008709e8, FUN_00870b7c, FUN_0087119c, FUN_008712c8, FUN_00871690, FUN_0087329c, FUN_008990cc, FUN_0089a764, FUN_008c83a0, FUN_008d2f14, FUN_008d34fc, FUN_008e998c, FUN_008ed914, ImportSnapShotToCurrentMap, IsFileExists, LoadMapSnapShotToMaterial, OpenFileRead, OpenFileStreamForRead, SavePresetStatsToBMP
// callees:   FUN_0040570c, FUN_004a1708, FUN_004c39a8, FUN_008cecb0, _System_LStrArrayClr
// ----------------------------------------------------------------------


void FUN_004c3618(int param_1)

{
  undefined1 *puVar1;
  char cVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  char *local_c;
  undefined4 local_8;
  
  puStack_18 = &stack0xfffffffc;
  local_8 = 0;
  local_c = (char *)0x0;
  puStack_1c = &LAB_004c36ab;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  cVar2 = '\0';
  if (param_1 != 0) {
    puVar1 = &stack0xfffffffc;
    if (DAT_008f4d40 != (code *)0x0) {
      cVar2 = (*DAT_008f4d40)(param_1);
      puVar1 = puStack_18;
    }
    puStack_18 = puVar1;
    if (cVar2 == '\0') {
      if (DAT_008f4d48 != 0) {
        cVar2 = FUN_004c39a8(DAT_008f4d48,param_1);
      }
      if (cVar2 == '\0') {
        cVar2 = FUN_004a1708(param_1);
      }
    }
    if (cVar2 == '\0') {
      FUN_0040570c(&local_c,"FileStreamExists: ",param_1);
      FUN_008cecb0(local_c,&local_8);
    }
  }
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_004c36b2;
  puStack_1c = (undefined1 *)0x4c36aa;
  _System_LStrArrayClr(&local_c,2);
  return;
}

