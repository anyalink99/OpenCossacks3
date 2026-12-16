// addr:     007dcdf0
// name:     FUN_007dcdf0
// signature: (none)
// body_size: 928
// callers:   FUN_007dcbc0, FUN_007de2c0
// callees:   FUN_00406b7c, FUN_00439fec, FUN_007dafb8, FUN_007daff8, FUN_007db07c, FUN_007db1c4, FUN_007dc5ac, FUN_007dcd68
// ----------------------------------------------------------------------


/* WARNING: Removing unreachable block (ram,0x007dd139) */
/* WARNING: Removing unreachable block (ram,0x007dd178) */

void FUN_007dcdf0(int param_1,int param_2,int param_3,int param_4,int param_5)

{
  uint uVar1;
  undefined4 uVar2;
  char cVar3;
  undefined2 uVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  int iVar12;
  int iVar13;
  undefined2 uStack_6a;
  int local_54;
  
  uVar1 = *(uint *)(param_1 + 0xc);
  iVar5 = (int)uVar1 >> 1;
  if (iVar5 < 0) {
    iVar5 = iVar5 + (uint)((uVar1 & 1) != 0);
  }
  iVar6 = (int)*(uint *)(param_1 + 0xc) >> 1;
  if (iVar6 < 0) {
    iVar6 = iVar6 + (uint)((*(uint *)(param_1 + 0xc) & 1) != 0);
  }
  iVar7 = *(int *)(param_1 + 4) / (int)uVar1;
  iVar8 = *(int *)(param_1 + 8) / (int)uVar1;
  local_54 = FUN_00406b7c(*(undefined4 *)(param_1 + 0x4c),*(int *)(param_1 + 8) % (int)uVar1);
  if (-1 < local_54) {
    local_54 = local_54 + 1;
    iVar12 = 0;
    do {
      iVar13 = *(int *)(*(int *)(param_1 + 0x4c) + iVar12 * 4);
      if (*(char *)(iVar13 + 0x32) != '\0') {
        iVar9 = FUN_00439fec();
        iVar10 = FUN_00439fec();
        if ((((param_2 <= iVar9) && (iVar9 <= param_5)) && (param_3 <= iVar10)) &&
           (((iVar10 <= param_4 && (cVar3 = FUN_007db1c4(param_1,iVar9,iVar10), cVar3 == '\0')) &&
            (iVar11 = FUN_007dafb8(param_1,iVar9,iVar10), iVar11 < 0)))) {
          FUN_007daff8(param_1,iVar9,iVar10,(short)iVar12);
          FUN_007db07c(param_1,iVar9,iVar10,0);
          *(undefined4 *)(iVar13 + 0x14) = *(undefined4 *)(iVar13 + 0xc);
          *(undefined4 *)(iVar13 + 0x18) = *(undefined4 *)(iVar13 + 0x10);
        }
      }
      iVar12 = iVar12 + 1;
      local_54 = local_54 + -1;
    } while (local_54 != 0);
  }
  if (-1 < iVar8) {
    local_54 = iVar8 + 1;
    iVar8 = 0;
    do {
      if (-1 < iVar7) {
        iVar13 = iVar7 + 1;
        iVar12 = 0;
        do {
          iVar10 = *(int *)(param_1 + 0xc) * iVar12 + iVar5;
          iVar9 = *(int *)(param_1 + 0xc) * iVar8 + iVar6;
          if (((param_2 <= iVar10) && (iVar10 <= param_5)) &&
             ((param_3 <= iVar9 &&
              (((iVar9 <= param_4 && (cVar3 = FUN_007db1c4(param_1,iVar10,iVar9), cVar3 == '\0')) &&
               (iVar11 = FUN_007dafb8(param_1,iVar10,iVar9), iVar11 < 0)))))) {
            iVar11 = FUN_007dc5ac(param_1,(int)((ulonglong)
                                                ((longlong)*(int *)(param_1 + 0xc) * (longlong)iVar8
                                                ) >> 0x20));
            *(undefined1 *)(iVar11 + 0x32) = 1;
            uVar4 = FUN_00406b7c(*(undefined4 *)(param_1 + 0x4c));
            FUN_007daff8(param_1,iVar10,iVar9,uVar4);
            FUN_007db07c(param_1,iVar10,iVar9,0);
          }
          iVar12 = iVar12 + 1;
          iVar13 = iVar13 + -1;
        } while (iVar13 != 0);
      }
      iVar8 = iVar8 + 1;
      local_54 = local_54 + -1;
    } while (local_54 != 0);
  }
  if (param_2 <= param_5) {
    local_54 = (param_5 - param_2) + 1;
    do {
      if (param_3 <= param_4) {
        iVar6 = (param_4 - param_3) + 1;
        iVar5 = param_3;
        do {
          iVar7 = FUN_007dafb8(param_1,param_2,iVar5);
          if ((iVar7 < 0) && (cVar3 = FUN_007db1c4(param_1,param_2,iVar5), cVar3 == '\0')) {
            uVar4 = SUB42(&stack0xfffffffc,0);
            uStack_6a = (undefined2)((uint)&stack0xfffffffc >> 0x10);
            FUN_007dcd68(param_2 + -1,iVar5);
            uVar2 = CONCAT22(uStack_6a,uVar4);
            uVar4 = SUB42(&stack0xfffffffc,0);
            uStack_6a = (undefined2)((uint)&stack0xfffffffc >> 0x10);
            FUN_007dcd68(param_2 + 1,iVar5,uVar2);
            uVar2 = CONCAT22(uStack_6a,uVar4);
            uVar4 = SUB42(&stack0xfffffffc,0);
            uStack_6a = (undefined2)((uint)&stack0xfffffffc >> 0x10);
            FUN_007dcd68(param_2,iVar5 + -1,uVar2);
            uVar2 = CONCAT22(uStack_6a,uVar4);
            uVar4 = SUB42(&stack0xfffffffc,0);
            uStack_6a = (undefined2)((uint)&stack0xfffffffc >> 0x10);
            FUN_007dcd68(param_2,iVar5 + 1,uVar2);
            uVar2 = CONCAT22(uStack_6a,uVar4);
            uVar4 = SUB42(&stack0xfffffffc,0);
            uStack_6a = (undefined2)((uint)&stack0xfffffffc >> 0x10);
            FUN_007dcd68(param_2 + -1,iVar5 + -1,uVar2);
            uVar2 = CONCAT22(uStack_6a,uVar4);
            uVar4 = SUB42(&stack0xfffffffc,0);
            uStack_6a = (undefined2)((uint)&stack0xfffffffc >> 0x10);
            FUN_007dcd68(param_2 + -1,iVar5 + 1,uVar2);
            uVar2 = CONCAT22(uStack_6a,uVar4);
            uVar4 = SUB42(&stack0xfffffffc,0);
            uStack_6a = (undefined2)((uint)&stack0xfffffffc >> 0x10);
            FUN_007dcd68(param_2 + 1,iVar5 + -1,uVar2);
            FUN_007dcd68(param_2 + 1,iVar5 + 1,CONCAT22(uStack_6a,uVar4),(short)&stack0xfffffffc);
          }
          iVar5 = iVar5 + 1;
          iVar6 = iVar6 + -1;
        } while (iVar6 != 0);
      }
      param_2 = param_2 + 1;
      local_54 = local_54 + -1;
    } while (local_54 != 0);
  }
  return;
}

