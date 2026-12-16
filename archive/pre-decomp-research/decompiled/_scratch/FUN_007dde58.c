// addr:     007dde58
// name:     FUN_007dde58
// signature: (none)
// body_size: 469
// callers:   FUN_007db17c, FUN_007dcbc0, FUN_007de2c0
// callees:   FUN_00406b7c, FUN_00406d50, FUN_007dddcc
// ----------------------------------------------------------------------


/* WARNING: Removing unreachable block (ram,0x007ddf2e) */
/* WARNING: Removing unreachable block (ram,0x007ddf31) */
/* WARNING: Removing unreachable block (ram,0x007ddf5e) */
/* WARNING: Removing unreachable block (ram,0x007ddf83) */
/* WARNING: Removing unreachable block (ram,0x007ddf92) */
/* WARNING: Removing unreachable block (ram,0x007ddf98) */

void FUN_007dde58(int param_1,char param_2)

{
  int iVar1;
  int local_20;
  int local_1c;
  int local_14;
  
  local_14 = FUN_00406b7c(*(undefined4 *)(param_1 + 0x4c));
  if (-1 < local_14) {
    do {
      *(undefined1 *)(*(int *)(*(int *)(param_1 + 0x4c) + local_14 * 4) + 0x2f) = 0;
      local_14 = local_14 + -1;
    } while (local_14 != -1);
  }
  local_1c = FUN_00406b7c(*(undefined4 *)(param_1 + 0x4c));
  if (-1 < local_1c) {
    do {
      if ((param_2 != '\0') ||
         (iVar1 = FUN_00406b7c(*(undefined4 *)
                                (*(int *)(*(int *)(param_1 + 0x4c) + local_1c * 4) + 0x58)),
         iVar1 < 0)) {
        iVar1 = *(int *)(param_1 + 0x30) * 2 + 1;
        FUN_00406d50(*(int *)(*(int *)(param_1 + 0x4c) + local_1c * 4) + 0x58,&DAT_007d9d7c,1,
                     iVar1 * iVar1);
        FUN_007dddcc(local_1c,local_1c,0,&stack0xfffffffc);
        local_20 = *(int *)(param_1 + 0x30);
        if (0 < local_20) {
          do {
            local_20 = local_20 + -1;
          } while (local_20 != 0);
        }
        FUN_00406d50(*(int *)(*(int *)(param_1 + 0x4c) + local_1c * 4) + 0x58,&DAT_007d9d7c,1,0);
        local_14 = FUN_00406b7c(*(undefined4 *)
                                 (*(int *)(*(int *)(param_1 + 0x4c) + local_1c * 4) + 0x58));
        if (-1 < local_14) {
          do {
            *(undefined1 *)
             (*(int *)(*(int *)(param_1 + 0x4c) +
                      *(int *)(*(int *)(*(int *)(*(int *)(param_1 + 0x4c) + local_1c * 4) + 0x58) +
                              local_14 * 8) * 4) + 0x2f) = 0;
            local_14 = local_14 + -1;
          } while (local_14 != -1);
        }
      }
      local_1c = local_1c + -1;
    } while (local_1c != -1);
  }
  return;
}

