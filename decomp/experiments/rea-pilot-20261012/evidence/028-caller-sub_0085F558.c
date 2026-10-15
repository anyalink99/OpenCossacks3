
void FUN_0085f618(int param_1)

{
  undefined4 uVar1;
  char cVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined1 *puVar6;
  undefined1 local_24 [12];
  undefined1 local_18 [14];
  char local_a;
  char local_9;
  int local_8;
  
  uVar1 = *(undefined4 *)(*(int *)(*(int *)(param_1 + 8) + 0x10) + 0xcc);
  local_8 = param_1;
  FUN_007d9440(*(undefined4 *)(param_1 + 4),param_1 + 0x10,local_24);
  FUN_007d5a40(uVar1,local_24);
  if (2 < *(int *)(local_8 + 0xc)) {
    local_a = FUN_0085f558(0,1);
    if (1 < *(int *)(local_8 + 0xc) + -1) {
      iVar4 = *(int *)(local_8 + 0xc) + -2;
      iVar5 = 2;
      do {
        local_9 = FUN_0085f558(iVar5 + -1,iVar5);
        if (local_9 != local_a) {
          FUN_007d9440(*(undefined4 *)(local_8 + 4),*(int *)(local_8 + 0x20) + -8 + iVar5 * 8,
                       local_24);
          FUN_007d5a40(uVar1,local_24);
          local_a = local_9;
        }
        iVar5 = iVar5 + 1;
        iVar4 = iVar4 + -1;
      } while (iVar4 != 0);
    }
  }
  FUN_007d9440(*(undefined4 *)(local_8 + 4),local_8 + 0x18,local_24);
  FUN_007d5a40(uVar1,local_24);
  iVar4 = 0;
  do {
    iVar5 = FUN_007d1e20(uVar1);
    if (iVar5 + -1 <= iVar4) {
      return;
    }
    while( true ) {
      iVar5 = FUN_007d1e20(uVar1);
      if (iVar5 <= iVar4 + 2) break;
      puVar6 = local_18;
      iVar5 = FUN_007d5a2c(uVar1,iVar4 + 2);
      iVar3 = FUN_007d5a2c(uVar1,iVar4);
      cVar2 = FUN_0084bc8c(*(undefined4 *)(local_8 + 8),iVar3 + 4,iVar5 + 4,puVar6);
      if (cVar2 != '\0') break;
      FUN_007d5a8c(uVar1,iVar4 + 1);
    }
    iVar4 = iVar4 + 1;
  } while( true );
}

