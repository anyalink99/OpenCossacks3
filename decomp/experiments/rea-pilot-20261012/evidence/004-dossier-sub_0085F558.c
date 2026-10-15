
undefined4 FUN_0085f558(int param_1,int param_2,undefined4 param_3,int param_4)

{
  int iVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  undefined3 uVar6;
  int iVar5;
  
  iVar1 = *(int *)(*(int *)(*(int *)(param_4 + -4) + 0x20) + param_1 * 8);
  iVar5 = *(int *)(*(int *)(*(int *)(param_4 + -4) + 0x20) + 4 + param_1 * 8);
  iVar2 = *(int *)(*(int *)(*(int *)(param_4 + -4) + 0x20) + param_2 * 8);
  iVar3 = *(int *)(*(int *)(*(int *)(param_4 + -4) + 0x20) + 4 + param_2 * 8);
  if ((iVar2 == iVar1) && (iVar3 == iVar5 + -1)) {
    uVar4 = 0;
  }
  else {
    uVar6 = (undefined3)((uint)iVar5 >> 8);
    if ((iVar2 == iVar1 + 1) && (iVar3 == iVar5 + -1)) {
      uVar4 = CONCAT31(uVar6,1);
    }
    else if ((iVar2 == iVar1 + 1) && (iVar3 == iVar5)) {
      uVar4 = CONCAT31(uVar6,2);
    }
    else if ((iVar2 == iVar1 + 1) && (iVar3 == iVar5 + 1)) {
      uVar4 = CONCAT31(uVar6,3);
    }
    else if ((iVar2 == iVar1) && (iVar3 == iVar5 + 1)) {
      uVar4 = CONCAT31(uVar6,4);
    }
    else if ((iVar2 == iVar1 + -1) && (iVar3 == iVar5 + 1)) {
      uVar4 = CONCAT31(uVar6,5);
    }
    else if ((iVar2 == iVar1 + -1) && (iVar3 == iVar5)) {
      uVar4 = CONCAT31(uVar6,6);
    }
    else if ((iVar2 == iVar1 + -1) && (iVar5 = iVar5 + -1, iVar3 == iVar5)) {
      uVar4 = CONCAT31((int3)((uint)iVar5 >> 8),7);
    }
    else {
      uVar4 = CONCAT31((int3)((uint)iVar5 >> 8),8);
    }
  }
  return uVar4;
}

