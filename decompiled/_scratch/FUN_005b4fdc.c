// addr:     005b4fdc
// name:     FUN_005b4fdc
// signature: (none)
// body_size: 400
// callers:   FUN_00736a88
// callees:   FUN_004048ec, FUN_005a3d98, FUN_005a3da0, FUN_005ad394, FUN_005ad70c, FUN_005ad72c, FUN_005b2650, FUN_005b2bb8, FUN_005b7278, FUN_005b7298, FUN_005bb228, FUN_008958c4, FUN_0089dd0c, _System_LStrAsg, _System_LStrClr
// ----------------------------------------------------------------------


void FUN_005b4fdc(int *param_1,char param_2,int param_3)

{
  int iVar1;
  undefined4 uVar2;
  int extraout_ECX;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_2c;
  undefined1 *puStack_28;
  undefined1 *puStack_24;
  char *local_8;
  
  local_8 = (char *)0x0;
  if (param_2 != '\0') {
    puStack_24 = (undefined1 *)0x5b4fef;
    param_1 = (int *)FUN_004048ec();
    param_3 = extraout_ECX;
  }
  puStack_28 = &LAB_005b516c;
  uStack_2c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_2c;
  param_1[0x1c] = param_3;
  puStack_24 = &stack0xfffffffc;
  iVar1 = (**(code **)(*param_1 + 0x2c))();
  param_1[8] = iVar1;
  iVar1 = (**(code **)(*param_1 + 0x30))();
  param_1[9] = iVar1;
  *(undefined1 *)(param_1 + 7) = 0;
  iVar1 = FUN_0089dd0c(&PTR_FUN_0089d228,1);
  param_1[5] = iVar1;
  iVar1 = FUN_0089dd0c(&PTR_FUN_0089d228,1);
  param_1[6] = iVar1;
  iVar1 = FUN_005b2bb8(&PTR_FUN_005b29e4,1,0);
  param_1[3] = iVar1;
  iVar1 = FUN_005b2650(&PTR_FUN_005b30c4,1,0);
  param_1[4] = iVar1;
  iVar1 = FUN_005ad72c(&PTR_FUN_005aaabc,1,0);
  param_1[1] = iVar1;
  iVar1 = FUN_005ad394(&PTR_FUN_005aa76c,1,0);
  param_1[2] = iVar1;
  FUN_005b7278(param_1,0x7b23);
  FUN_005b7298(param_1,0x7b24);
  iVar1 = param_1[3];
  *(int **)(iVar1 + 0x9c) = param_1;
  *(undefined1 **)(iVar1 + 0x98) = &LAB_005ba80c;
  iVar1 = param_1[2];
  *(int **)(iVar1 + 0x8c) = param_1;
  *(code **)(iVar1 + 0x88) = FUN_005b72ec;
  FUN_005ad70c(param_1[1]);
  uVar2 = FUN_005a3d98();
  *(undefined4 *)(param_1[8] + 0x10) = uVar2;
  uVar2 = FUN_005a3d98();
  *(undefined4 *)(param_1[9] + 0x1c) = uVar2;
  FUN_005a3da0(&local_8);
  _System_LStrAsg((char **)(param_1[9] + 0x10),local_8);
  iVar1 = FUN_008958c4(&PTR_FUN_00894e08,1,0);
  param_1[0x1d] = iVar1;
  iVar1 = FUN_005bb228(&LAB_005b4c94,1);
  param_1[0x31] = iVar1;
  *(undefined1 *)(param_1 + 0x32) = 1;
  *(undefined1 *)((int)param_1 + 0xc9) = 0;
  param_1[0x33] = 0;
  param_1[0x34] = 0;
  *(undefined1 *)(param_1 + 0x35) = 0;
  param_1[0x36] = 0;
  param_1[0x37] = 0;
  param_1[0x38] = 0;
  *in_FS_OFFSET = uStack_2c;
  puStack_24 = &LAB_005b5173;
  puStack_28 = (undefined1 *)0x5b516b;
  _System_LStrClr(&local_8);
  return;
}

