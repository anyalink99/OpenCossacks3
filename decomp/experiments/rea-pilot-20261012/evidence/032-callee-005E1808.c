
void FUN_005e1808(undefined4 param_1,int param_2)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  int iVar4;
  
  if (param_2 != 0) {
    FUN_005e19b8(param_1);
    iVar1 = FUN_005e19b0(param_2);
    if (-1 < iVar1 + -1) {
      iVar4 = 0;
      do {
        uVar2 = FUN_005e1a18(param_2,iVar4);
        uVar3 = FUN_005e184c(param_1);
        FUN_005e0ba4(uVar3,uVar2);
        iVar4 = iVar4 + 1;
        iVar1 = iVar1 + -1;
      } while (iVar1 != 0);
    }
  }
  return;
}

