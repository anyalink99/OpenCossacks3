
void FUN_004e11a4(int param_1)

{
  FUN_004e0d48(param_1,0xee);
  FUN_004e0d68(param_1,0xe);
  FUN_004e0d18(param_1,0x41);
  FUN_004e0d18(param_1,100);
  FUN_004e0d18(param_1,0x6f);
  FUN_004e0d18(param_1,0x62);
  FUN_004e0d18(param_1,0x65);
  FUN_004e0d68(param_1,100);
  FUN_004e0d68(param_1,0);
  FUN_004e0d68(param_1,0);
  if (*(int *)(param_1 + 0x3c) == 3) {
    FUN_004e0d18(param_1,1);
    return;
  }
  if (*(int *)(param_1 + 0x3c) != 5) {
    FUN_004e0d18(param_1,0);
    return;
  }
  FUN_004e0d18(param_1,2);
  return;
}

