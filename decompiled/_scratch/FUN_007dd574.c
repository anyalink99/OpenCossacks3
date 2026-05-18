// addr:     007dd574
// name:     FUN_007dd574
// signature: (none)
// body_size: 1465
// callers:   FUN_007dcbc0, FUN_007de2c0
// callees:   FUN_00406b7c, FUN_00439fbc, FUN_00439fec, FUN_004a6e54, FUN_007dafb8, FUN_007db03c, FUN_007db07c, FUN_007db18c, FUN_007db1c4, FUN_007dd50c
// ----------------------------------------------------------------------


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_007dd574(int param_1,undefined4 param_2,undefined4 param_3,float param_4,float param_5,
                 float param_6,float param_7)

{
  char cVar1;
  byte bVar2;
  byte bVar3;
  byte bVar4;
  byte bVar5;
  byte bVar6;
  byte bVar7;
  byte bVar8;
  byte bVar9;
  undefined4 uVar10;
  int iVar11;
  int iVar12;
  int iVar13;
  int iVar14;
  int iVar15;
  undefined4 uVar16;
  byte bVar17;
  int iVar18;
  undefined4 local_30;
  undefined4 local_2c;
  undefined4 local_28;
  undefined4 local_10;
  undefined4 local_c;
  
  uVar10 = FUN_00439fec();
  iVar11 = FUN_004a6e54(uVar10,0,*(int *)(param_1 + 4) + -1);
  uVar10 = FUN_00439fbc();
  iVar12 = FUN_004a6e54(uVar10,0,*(int *)(param_1 + 4) + -1);
  uVar10 = FUN_00439fec();
  iVar13 = FUN_004a6e54(uVar10,0,*(int *)(param_1 + 8) + -1);
  uVar10 = FUN_00439fbc();
  iVar14 = FUN_004a6e54(uVar10,0,*(int *)(param_1 + 8) + -1);
  local_28 = FUN_00406b7c(*(undefined4 *)(param_1 + 0x4c));
  if (-1 < local_28) {
    local_28 = local_28 + 1;
    local_c = 0;
    do {
      *(undefined1 *)(*(int *)(*(int *)(param_1 + 0x4c) + local_c * 4) + 0x2f) = 0;
      local_c = local_c + 1;
      local_28 = local_28 + -1;
    } while (local_28 != 0);
  }
  local_28 = FUN_00406b7c(*(undefined4 *)(param_1 + 0x4c));
  if (-1 < local_28) {
    local_28 = local_28 + 1;
    local_c = 0;
    do {
      iVar18 = *(int *)(*(int *)(param_1 + 0x4c) + local_c * 4);
      if ((((param_7 <= *(float *)(iVar18 + 0xc)) && (*(float *)(iVar18 + 0xc) <= param_5)) &&
          (param_6 <= *(float *)(iVar18 + 0x10))) && (*(float *)(iVar18 + 0x10) <= param_4)) {
        *(undefined4 *)(iVar18 + 8) = 0;
        *(undefined4 *)(iVar18 + 0x14) = 0;
        *(undefined4 *)(iVar18 + 0x18) = 0;
        *(undefined1 *)(iVar18 + 0x2f) = 1;
      }
      local_c = local_c + 1;
      local_28 = local_28 + -1;
    } while (local_28 != 0);
  }
  if (iVar11 <= iVar12) {
    local_28 = (iVar12 - iVar11) + 1;
    local_c = iVar11;
    do {
      if (iVar13 <= iVar14) {
        local_2c = (iVar14 - iVar13) + 1;
        iVar18 = iVar13;
        do {
          iVar15 = FUN_007dafb8(param_1,local_c,iVar18);
          if ((-1 < iVar15) &&
             (*(char *)(*(int *)(*(int *)(param_1 + 0x4c) + iVar15 * 4) + 0x2f) != '\0')) {
            iVar15 = *(int *)(*(int *)(param_1 + 0x4c) + iVar15 * 4);
            *(float *)(iVar15 + 0x14) = (float)local_c + *(float *)(iVar15 + 0x14);
            *(float *)(iVar15 + 0x18) = (float)iVar18 + *(float *)(iVar15 + 0x18);
            *(int *)(iVar15 + 8) = *(int *)(iVar15 + 8) + 1;
          }
          iVar18 = iVar18 + 1;
          local_2c = local_2c + -1;
        } while (local_2c != 0);
      }
      local_c = local_c + 1;
      local_28 = local_28 + -1;
    } while (local_28 != 0);
  }
  local_28 = FUN_00406b7c(*(undefined4 *)(param_1 + 0x4c));
  if (-1 < local_28) {
    local_28 = local_28 + 1;
    local_c = 0;
    do {
      iVar18 = *(int *)(*(int *)(param_1 + 0x4c) + local_c * 4);
      if ((*(char *)(iVar18 + 0x2f) != '\0') && (0 < *(int *)(iVar18 + 8))) {
        *(float *)(iVar18 + 0x14) = *(float *)(iVar18 + 0x14) / (float)*(int *)(iVar18 + 8);
        *(float *)(iVar18 + 0x18) = *(float *)(iVar18 + 0x18) / (float)*(int *)(iVar18 + 8);
        *(float *)(iVar18 + 0x14) =
             (*(float *)(iVar18 + 0x14) - (float)*(int *)(param_1 + 4) / 2.0) / 2.0;
        *(float *)(iVar18 + 0x18) =
             (*(float *)(iVar18 + 0x18) - (float)*(int *)(param_1 + 8) / 2.0) / 2.0;
        iVar15 = FUN_00439fec();
        if (ABS((float10)2.0 * (float10)*(float *)(iVar18 + 0x14) - (float10)iVar15) < _DAT_007ddb34
           ) {
          *(float *)(iVar18 + 0x14) = *(float *)(iVar18 + 0x14) + 0.25;
        }
        iVar15 = FUN_00439fec();
        if (ABS((float10)2.0 * (float10)*(float *)(iVar18 + 0x18) - (float10)iVar15) < _DAT_007ddb34
           ) {
          *(float *)(iVar18 + 0x18) = *(float *)(iVar18 + 0x18) + 0.25;
        }
        uVar10 = FUN_00439fec();
        uVar16 = FUN_00439fec();
        cVar1 = FUN_007db1c4(param_1,uVar10,uVar16);
        if (cVar1 != '\0') {
          *(undefined4 *)(iVar18 + 0x14) = *(undefined4 *)(iVar18 + 0xc);
          *(undefined4 *)(iVar18 + 0x18) = *(undefined4 *)(iVar18 + 0x10);
        }
      }
      local_c = local_c + 1;
      local_28 = local_28 + -1;
    } while (local_28 != 0);
  }
  if (iVar11 <= iVar12) {
    local_28 = (iVar12 - iVar11) + 1;
    local_c = iVar11;
    do {
      if (iVar13 <= iVar14) {
        local_2c = (iVar14 - iVar13) + 1;
        iVar11 = iVar13;
        do {
          iVar12 = FUN_007dafb8(param_1,local_c,iVar11);
          if ((-1 < iVar12) &&
             (*(char *)(*(int *)(*(int *)(param_1 + 0x4c) + iVar12 * 4) + 0x2f) != '\0')) {
            FUN_007db07c(param_1,local_c,iVar11,0xffff);
          }
          iVar11 = iVar11 + 1;
          local_2c = local_2c + -1;
        } while (local_2c != 0);
      }
      local_c = local_c + 1;
      local_28 = local_28 + -1;
    } while (local_28 != 0);
  }
  local_28 = FUN_00406b7c(*(undefined4 *)(param_1 + 0x4c));
  if (-1 < local_28) {
    local_28 = local_28 + 1;
    local_c = 0;
    do {
      iVar11 = *(int *)(*(int *)(param_1 + 0x4c) + local_c * 4);
      if ((*(char *)(iVar11 + 0x2f) != '\0') && (0 < *(int *)(iVar11 + 8))) {
        iVar11 = FUN_00439fec();
        iVar12 = FUN_00439fec();
        FUN_007db07c(param_1,iVar11,iVar12,0);
        local_10 = 0;
        do {
          bVar17 = 0;
          iVar13 = iVar11 - local_10;
          if (iVar13 <= iVar11 + local_10) {
            local_2c = ((iVar11 + local_10) - iVar13) + 1;
            do {
              iVar14 = iVar12 - local_10;
              if (iVar14 <= iVar12 + local_10) {
                local_30 = ((iVar12 + local_10) - iVar14) + 1;
                do {
                  cVar1 = FUN_007db18c(param_1,iVar13,iVar14);
                  if (cVar1 != '\0') {
                    iVar18 = FUN_007db03c(param_1,iVar13,iVar14);
                    if (iVar18 == local_10) {
                      iVar18 = FUN_007dafb8(param_1,iVar13,iVar14);
                      if (iVar18 == local_c) {
                        bVar2 = FUN_007dd50c(iVar13,iVar14 + -1,local_c,local_10 + 1);
                        bVar3 = FUN_007dd50c(iVar13,iVar14 + 1,local_c,local_10 + 1);
                        bVar4 = FUN_007dd50c(iVar13 + -1,iVar14,local_c,local_10 + 1);
                        bVar5 = FUN_007dd50c(iVar13 + 1,iVar14,local_c,local_10 + 1);
                        bVar6 = FUN_007dd50c(iVar13 + -1,iVar14 + -1,local_c,local_10 + 1);
                        bVar7 = FUN_007dd50c(iVar13 + -1,iVar14 + 1,local_c,local_10 + 1);
                        bVar8 = FUN_007dd50c(iVar13 + 1,iVar14 + -1,local_c,local_10 + 1);
                        bVar9 = FUN_007dd50c(iVar13 + 1,iVar14 + 1,local_c,local_10 + 1);
                        bVar17 = bVar17 | bVar2 | bVar3 | bVar4 | bVar5 | bVar6 | bVar7 | bVar8 |
                                 bVar9;
                      }
                    }
                  }
                  iVar14 = iVar14 + 1;
                  local_30 = local_30 + -1;
                } while (local_30 != 0);
              }
              iVar13 = iVar13 + 1;
              local_2c = local_2c + -1;
            } while (local_2c != 0);
          }
          local_10 = local_10 + 1;
        } while (bVar17 != 0);
      }
      local_c = local_c + 1;
      local_28 = local_28 + -1;
    } while (local_28 != 0);
  }
  return;
}

