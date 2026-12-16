// addr:     007dd27c
// name:     FUN_007dd27c
// signature: (none)
// body_size: 648
// callers:   FUN_007dcbc0, FUN_007de2c0
// callees:   FUN_00406b7c, FUN_004a6b30, FUN_007dafb8, FUN_007daff8, FUN_007db03c, FUN_007db07c, FUN_007db18c, FUN_007db1c4, FUN_007dc5ac, FUN_007dd194, FUN_007dd22c
// ----------------------------------------------------------------------


/* WARNING: Removing unreachable block (ram,0x007dd4d9) */

void FUN_007dd27c(int param_1,int param_2,int param_3,int param_4,int param_5)

{
  char cVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined1 *puVar6;
  undefined1 *puVar7;
  int local_3c;
  int local_38;
  int local_30;
  int local_2c;
  int local_20;
  int local_1c;
  int local_c;
  
  local_20 = FUN_007dd22c(0xffffffff,param_2,param_3,&stack0xfffffffc);
  if (param_2 <= param_5) {
    local_2c = (param_5 - param_2) + 1;
    local_1c = param_2;
    do {
      if (param_3 <= param_4) {
        local_30 = (param_4 - param_3) + 1;
        iVar5 = param_3;
        do {
          cVar1 = FUN_007db1c4(param_1,local_1c,iVar5);
          if ((cVar1 == '\0') && (iVar2 = FUN_007dafb8(param_1,local_1c,iVar5), iVar2 < 0)) {
            FUN_00406b7c(*(undefined4 *)(param_1 + 0x4c));
            cVar1 = FUN_004a6b30();
            if (cVar1 == '\0') {
              FUN_007dc5ac(param_1);
              local_c = FUN_00406b7c(*(undefined4 *)(param_1 + 0x4c));
            }
            else {
              local_c = local_20;
              local_20 = FUN_007dd22c(local_20);
            }
            FUN_007daff8(param_1,local_1c,iVar5,local_c);
            FUN_007db07c(param_1,local_1c,iVar5,0);
            if (-1 < *(int *)(param_1 + 0x10) + -1) {
              iVar2 = 0;
              local_38 = 1;
              do {
                iVar4 = 0;
                local_3c = 1;
                do {
                  cVar1 = FUN_007db18c(param_1,local_1c + iVar2,iVar4 + iVar5);
                  if (((cVar1 != '\0') &&
                      (iVar3 = FUN_007dafb8(param_1,local_1c + iVar2,iVar4 + iVar5),
                      iVar3 == local_c)) &&
                     (iVar3 = FUN_007db03c(param_1,local_1c + iVar2,iVar4 + iVar5), iVar3 == 0)) {
                    puVar6 = &stack0xfffffffc;
                    FUN_007dd194(local_1c + iVar2 + 1,iVar4 + iVar5);
                    puVar7 = &stack0xfffffffc;
                    FUN_007dd194(local_1c + iVar2 + -1,iVar4 + iVar5,puVar6);
                    puVar6 = &stack0xfffffffc;
                    FUN_007dd194(local_1c + iVar2,iVar4 + iVar5 + 1,puVar7);
                    puVar7 = &stack0xfffffffc;
                    FUN_007dd194(local_1c + iVar2,iVar4 + iVar5 + -1,puVar6);
                    puVar6 = &stack0xfffffffc;
                    FUN_007dd194(local_1c + iVar2 + 1,iVar4 + 1 + iVar5,puVar7);
                    puVar7 = &stack0xfffffffc;
                    FUN_007dd194(local_1c + iVar2 + 1,iVar4 + iVar5 + -1,puVar6);
                    puVar6 = &stack0xfffffffc;
                    FUN_007dd194(local_1c + iVar2 + -1,iVar4 + 1 + iVar5,puVar7);
                    FUN_007dd194(local_1c + iVar2 + -1,iVar4 + iVar5 + -1,puVar6,&stack0xfffffffc);
                  }
                  iVar4 = iVar4 + 1;
                  local_3c = local_3c + -1;
                } while (local_3c != 0);
                iVar2 = iVar2 + 1;
                local_38 = local_38 + -1;
              } while (local_38 != 0);
            }
          }
          iVar5 = iVar5 + 1;
          local_30 = local_30 + -1;
        } while (local_30 != 0);
      }
      local_1c = local_1c + 1;
      local_2c = local_2c + -1;
    } while (local_2c != 0);
  }
  return;
}

