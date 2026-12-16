// addr:     004c32fc
// name:     FUN_004c32fc
// signature: (none)
// body_size: 287
// callers:   ExportCameras, FUN_004c3dc0, FUN_004e6624, FUN_00509408, FUN_00543a24, FUN_00544950, FUN_0054b0a8, FUN_00559d20, FUN_0056119c, FUN_00562ec0, FUN_005644b0, FUN_00564518, FUN_005680b0, FUN_005683a8, FUN_0056ad58, FUN_00571fc4, FUN_00572f30, FUN_00573f78, FUN_0057734c, FUN_0057e910, FUN_00587618, FUN_0058a85c, FUN_0058b820, FUN_0058de58, FUN_0058ed08, FUN_0059038c, FUN_00591bd0, FUN_00592bf8, FUN_005956c4, FUN_00596edc, FUN_0059e068, FUN_0059ea68, FUN_005a1404, FUN_005a4874, FUN_005a56c0, FUN_005a6994, FUN_005dcb14, FUN_005dd380, FUN_005dd5fc, FUN_005dda5c, FUN_005ddac8, FUN_005ddb20, FUN_005ddb8c, FUN_005ddc04, FUN_005dddb0, FUN_005ded1c, FUN_005df6d0, FUN_005e044c, FUN_00711178, FUN_0071228c, FUN_007145d4, FUN_00714660, FUN_0071a6cc, FUN_0071cdfc, FUN_00729d80, FUN_0072a2d8, FUN_0072a5e8, FUN_0072aa14, FUN_0072b0b0, FUN_0072d9c8, FUN_0072f958, FUN_00731854, FUN_0074a5c0, FUN_0074abb4, FUN_0074f8fc, FUN_00750c1c, FUN_0075ca34, FUN_0075d1d0, FUN_0075d340, FUN_0075d4c0, FUN_0075d640, FUN_0075d7c0, FUN_00760ce4, FUN_00761c34, FUN_0076ebe8, FUN_00775974, FUN_0078a1bc, FUN_0078a21c, FUN_0078eec4, FUN_0078ef14, FUN_007e3920, FUN_007e3c94, FUN_007e79c8, FUN_007e9e5c, FUN_00806dc0, FUN_00807980, FUN_0080c09c, FUN_0082e948, FUN_00834a90, FUN_008462bc, FUN_00851184, FUN_0085b2f0, FUN_008612d0, FUN_00861330, FUN_00861970, FUN_008620c0, FUN_008627f4, FUN_00862854, FUN_0086d598, FUN_00870b7c, FUN_00871690, FUN_0087329c, FUN_0088e78c, FUN_008990cc, FUN_0089940c, FUN_0089a704, FUN_0089a764, ImportCameras, LoadMapSnapShotToMaterial, OpenFileRead, OpenFileStreamForRead, OpenFileStreamForWrite, OpenFileWrite, SavePresetStatsToBMP
// callees:   FUN_0040570c, FUN_0040d0a4, FUN_0042817c, FUN_004a17e8, FUN_004a1b78, FUN_004c322c, FUN_004c398c, FUN_008cecb0, _System_LStrArrayClr
// ----------------------------------------------------------------------


void FUN_004c32fc(undefined4 param_1,uint param_2,undefined4 param_3)

{
  undefined1 *puVar1;
  undefined1 *puVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_44;
  undefined1 *puStack_40;
  undefined1 *puStack_3c;
  undefined4 uStack_38;
  undefined1 *puStack_34;
  undefined1 *puStack_30;
  char *local_20;
  undefined4 local_1c;
  undefined4 local_18;
  undefined4 local_14;
  undefined4 local_10;
  int local_c;
  undefined4 local_8;
  
  puStack_30 = &stack0xfffffffc;
  puStack_3c = &stack0xfffffffc;
  local_10 = 0;
  local_14 = 0;
  local_18 = 0;
  local_1c = 0;
  local_20 = (char *)0x0;
  puStack_34 = &LAB_004c3432;
  uStack_38 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_38;
  local_c = 0;
  puStack_40 = &LAB_004c33df;
  uStack_44 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_44;
  puVar1 = &stack0xfffffffc;
  puVar2 = &stack0xfffffffc;
  local_8 = param_1;
  if (DAT_008f4d3c != (code *)0x0) {
    local_c = (*DAT_008f4d3c)(param_1,param_2,param_3);
    puVar1 = puStack_3c;
    puVar2 = puStack_30;
  }
  puStack_30 = puVar2;
  puStack_3c = puVar1;
  if (local_c == 0) {
    if (DAT_008f4d48 != 0) {
      local_c = FUN_004c398c(DAT_008f4d48,local_8,param_2,param_3);
    }
    if (local_c == 0) {
      if ((param_2 & 1) != 0) {
        FUN_0040d0a4(local_8,&local_10);
        FUN_004c322c(local_10);
      }
      if ((char)param_3 == '\0') {
        FUN_004a17e8(local_8,&local_18);
        local_c = FUN_0042817c(&PTR_LAB_00422c58,1,local_18,param_2);
      }
      else {
        FUN_004a17e8(local_8,&local_14);
        local_c = FUN_004a1b78(&PTR_LAB_004a15a4,1,local_14,param_2);
      }
    }
  }
  *in_FS_OFFSET = uStack_44;
  if (local_c == 0) {
    puStack_3c = (undefined1 *)0x4c340c;
    FUN_0040570c(&local_20,"CreateFileStream: ",local_8);
    puStack_3c = (undefined1 *)0x4c3417;
    FUN_008cecb0(local_20,&local_1c);
  }
  *in_FS_OFFSET = uStack_38;
  puStack_30 = &LAB_004c3439;
  puStack_34 = (undefined1 *)0x4c3431;
  _System_LStrArrayClr(&local_20,5);
  return;
}

