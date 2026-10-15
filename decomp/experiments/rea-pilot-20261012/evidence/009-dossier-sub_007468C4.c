
void FUN_007468c4(int param_1,int param_2,undefined4 param_3)

{
  int local_18;
  int local_14;
  
  if (*(char *)(param_2 + 0x30) == '\0') {
    local_18 = param_2;
    FUN_0074a444(*(undefined4 *)(param_1 + 0x2c),*(undefined4 *)(param_2 + 0xc));
    FUN_007456e4(param_1,&local_18,param_3);
    local_18 = *(int *)(param_2 + 0x40);
    local_14 = *(int *)(param_2 + 0x44);
    while (((local_18 != 0 && (*(char *)(local_18 + 0x30) == '\0')) ||
           ((local_14 != 0 && (*(char *)(local_14 + 0x30) == '\0'))))) {
      if ((local_18 != 0) && (*(char *)(local_18 + 0x30) == '\0')) {
        FUN_0074a444(*(undefined4 *)(param_1 + 0x2c),*(undefined4 *)(local_18 + 0xc));
        FUN_007456e4(param_1,&local_18,param_3);
        local_18 = *(int *)(local_18 + 0x40);
      }
      if ((local_14 != 0) && (*(char *)(local_14 + 0x30) == '\0')) {
        FUN_0074a444(*(undefined4 *)(param_1 + 0x2c),*(undefined4 *)(local_14 + 0xc));
        FUN_007456e4(param_1,&local_14,param_3);
        local_14 = *(int *)(local_14 + 0x44);
      }
    }
  }
  return;
}

