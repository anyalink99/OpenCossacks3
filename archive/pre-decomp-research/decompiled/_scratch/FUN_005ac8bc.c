// addr:     005ac8bc
// name:     FUN_005ac8bc
// signature: (none)
// body_size: 75
// callers:   (none)
// callees:   FUN_005ab864, FUN_005acc04
// ----------------------------------------------------------------------


void FUN_005ac8bc(int param_1,undefined4 *param_2,undefined4 *param_3,undefined4 param_4,
                 undefined2 param_5,undefined4 *param_6)

{
  undefined4 uVar1;
  
  FUN_005ab864(param_1,*param_2,*param_3,*(char *)(param_1 + 0x58) == '\x01',param_4,
               CONCAT22((short)((uint)*param_6 >> 0x10),param_5),*param_6);
  if ((*(char *)(param_1 + 8) != '\0') && (*(char *)(param_1 + 0x58) == '\x01')) {
    uVar1 = FUN_005acc04(&PTR_FUN_005aa4b4,1,0,param_1);
    *(undefined4 *)(param_1 + 0x6c) = uVar1;
  }
  return;
}

