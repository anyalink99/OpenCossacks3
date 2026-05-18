// addr:     007df3fc
// name:     FUN_007df3fc
// signature: (none)
// body_size: 1492
// callers:   FUN_007dfe14
// callees:   FUN_00406d50, FUN_004a6d10, FUN_004a6d18, FUN_0050fba0, FUN_007d93cc, FUN_007df0f4
// ----------------------------------------------------------------------


int FUN_007df3fc(int param_1,int param_2,undefined4 param_3,int param_4)

{
  char cVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  uint uVar5;
  int iVar6;
  uint uVar7;
  undefined4 local_2c;
  undefined4 local_28;
  undefined4 local_24;
  int local_20;
  int local_1c;
  int local_18;
  int local_14;
  int local_10;
  int local_c;
  int local_8;
  
  local_10 = 0;
  local_c = param_2;
  local_8 = param_1;
  FUN_00406d50(*(undefined4 *)(param_4 + -4),&DAT_007d9d04,1,0);
  FUN_007df0f4();
  if (-1 < local_c) {
    *(undefined4 *)(param_4 + -0x24) =
         *(undefined4 *)
          (*(int *)(*(int *)(*(int *)(param_4 + -0xc) + 0x50) + *(int *)(param_4 + -0x1c) * 4) + 4 +
          *(int *)(param_4 + -0x20) * 8);
    *(undefined4 *)(param_4 + -0x30) =
         *(undefined4 *)
          (*(int *)(*(int *)(*(int *)(param_4 + -0xc) + 0x50) + *(int *)(param_4 + -0x28) * 4) + 4 +
          *(int *)(param_4 + -0x2c) * 8);
    *(undefined4 *)(param_4 + -0x34) = *(undefined4 *)(param_4 + -0x28);
    *(undefined4 *)(param_4 + -0x38) = *(undefined4 *)(param_4 + -0x2c);
    local_1c = 0;
    local_20 = 0;
    while( true ) {
      uVar5 = *(int *)(param_4 + -0x34) - *(int *)(param_4 + -0x1c);
      uVar7 = (int)uVar5 >> 0x1f;
      uVar5 = uVar5 ^ uVar7;
      if ((uVar5 == uVar7 || (int)(uVar5 - uVar7) < 0) &&
         (uVar5 = *(int *)(param_4 + -0x38) - *(int *)(param_4 + -0x20), uVar7 = (int)uVar5 >> 0x1f,
         uVar5 = uVar5 ^ uVar7, uVar5 == uVar7 || (int)(uVar5 - uVar7) < 0)) goto LAB_007df8d6;
      *(undefined4 *)(param_4 + -0x3c) = 0xffffffff;
      *(undefined4 *)(param_4 + -0x40) = 0xffffffff;
      if (-1 < *(int *)(param_4 + -0x30) + local_8) {
        cVar1 = FUN_0050fba0(*(int *)(param_4 + -0x34) + local_1c,0,
                             *(int *)(*(int *)(param_4 + -0xc) + 4) + -1);
        if (cVar1 != '\0') {
          cVar1 = FUN_0050fba0(*(int *)(param_4 + -0x38) + local_20,0,
                               *(int *)(*(int *)(param_4 + -0xc) + 8) + -1);
          if (((cVar1 != '\0') &&
              (*(int *)(*(int *)(*(int *)(*(int *)(param_4 + -0xc) + 0x50) +
                                (*(int *)(param_4 + -0x34) + local_1c) * 4) +
                       (*(int *)(param_4 + -0x38) + local_20) * 8) == local_c)) &&
             (*(int *)(*(int *)(*(int *)(*(int *)(param_4 + -0xc) + 0x50) +
                               (*(int *)(param_4 + -0x34) + local_1c) * 4) + 4 +
                      (*(int *)(param_4 + -0x38) + local_20) * 8) ==
              *(int *)(param_4 + -0x30) + local_8)) {
            *(int *)(param_4 + -0x3c) = *(int *)(param_4 + -0x34) + local_1c;
            *(int *)(param_4 + -0x40) = *(int *)(param_4 + -0x38) + local_20;
          }
        }
        if (*(int *)(param_4 + -0x3c) < 0) {
          iVar2 = FUN_004a6d18(*(int *)(param_4 + -0x34) + -1,0);
          iVar3 = FUN_004a6d10(*(int *)(param_4 + -0x34) + 1,
                               *(int *)(*(int *)(param_4 + -0xc) + 4) + -1);
          local_14 = FUN_004a6d18(*(int *)(param_4 + -0x38) + -1,0);
          local_18 = FUN_004a6d10(*(int *)(param_4 + -0x38) + 1,
                                  *(int *)(*(int *)(param_4 + -0xc) + 8) + -1);
          if (iVar2 <= iVar3) {
            iVar3 = (iVar3 - iVar2) + 1;
            do {
              if (local_14 <= local_18) {
                iVar6 = (local_18 - local_14) + 1;
                iVar4 = local_14;
                do {
                  if ((*(int *)(*(int *)(*(int *)(*(int *)(param_4 + -0xc) + 0x50) + iVar2 * 4) +
                               iVar4 * 8) == local_c) &&
                     (*(int *)(*(int *)(*(int *)(*(int *)(param_4 + -0xc) + 0x50) + iVar2 * 4) + 4 +
                              iVar4 * 8) == *(int *)(param_4 + -0x30) + local_8)) {
                    *(int *)(param_4 + -0x3c) = iVar2;
                    *(int *)(param_4 + -0x40) = iVar4;
                  }
                  iVar4 = iVar4 + 1;
                  iVar6 = iVar6 + -1;
                } while (iVar6 != 0);
              }
              iVar2 = iVar2 + 1;
              iVar3 = iVar3 + -1;
            } while (iVar3 != 0);
          }
        }
      }
      if (*(int *)(param_4 + -0x3c) < 0) {
        iVar2 = FUN_004a6d18(*(int *)(param_4 + -0x34) + -1,0);
        iVar3 = FUN_004a6d10(*(int *)(param_4 + -0x34) + 1,
                             *(int *)(*(int *)(param_4 + -0xc) + 4) + -1);
        local_14 = FUN_004a6d18(*(int *)(param_4 + -0x38) + -1,0);
        local_18 = FUN_004a6d10(*(int *)(param_4 + -0x38) + 1,
                                *(int *)(*(int *)(param_4 + -0xc) + 8) + -1);
        if (iVar2 <= iVar3) {
          iVar3 = (iVar3 - iVar2) + 1;
          do {
            if (local_14 <= local_18) {
              iVar6 = (local_18 - local_14) + 1;
              iVar4 = local_14;
              do {
                if ((((iVar2 != *(int *)(param_4 + -0x34)) || (iVar4 != *(int *)(param_4 + -0x38)))
                    && (*(int *)(*(int *)(*(int *)(*(int *)(param_4 + -0xc) + 0x50) + iVar2 * 4) +
                                iVar4 * 8) == local_c)) &&
                   (((*(int *)(param_4 + -0x30) + local_8 < 1 &&
                     (*(int *)(*(int *)(*(int *)(*(int *)(param_4 + -0xc) + 0x50) +
                                       *(int *)(param_4 + -0x28) * 4) + 4 +
                              *(int *)(param_4 + -0x2c) * 8) <=
                      *(int *)(*(int *)(*(int *)(*(int *)(param_4 + -0xc) + 0x50) + iVar2 * 4) + 4 +
                              iVar4 * 8))) ||
                    ((0 < local_8 &&
                     ((0 < *(int *)(param_4 + -0x30) + local_8 &&
                      (*(int *)(*(int *)(*(int *)(*(int *)(param_4 + -0xc) + 0x50) + iVar2 * 4) + 4
                               + iVar4 * 8) == 0)))))))) {
                  *(int *)(param_4 + -0x3c) = iVar2;
                  *(int *)(param_4 + -0x40) = iVar4;
                }
                iVar4 = iVar4 + 1;
                iVar6 = iVar6 + -1;
              } while (iVar6 != 0);
            }
            iVar2 = iVar2 + 1;
            iVar3 = iVar3 + -1;
          } while (iVar3 != 0);
        }
      }
      if ((*(int *)(param_4 + -0x3c) < 0) || (*(int *)(param_4 + -0x40) < 0)) {
        local_10 = 0;
        FUN_00406d50(*(undefined4 *)(param_4 + -4),&DAT_007d9d04,1,1);
        goto LAB_007df8d6;
      }
      if ((*(int *)(param_4 + -0x3c) - *(int *)(param_4 + -0x34) != local_1c) ||
         (*(int *)(param_4 + -0x40) - *(int *)(param_4 + -0x38) != local_20)) {
        FUN_007d93cc(*(undefined4 *)(*(int *)(param_4 + -0xc) + 0x14),
                     *(undefined4 *)(param_4 + -0x38),*(undefined4 *)(param_4 + -0x34),&local_2c);
        *(undefined4 *)(param_4 + -0x4c) = local_2c;
        *(undefined4 *)(param_4 + -0x48) = local_28;
        *(undefined4 *)(param_4 + -0x44) = local_24;
        FUN_007df0f4();
        local_1c = *(int *)(param_4 + -0x3c) - *(int *)(param_4 + -0x34);
        local_20 = *(int *)(param_4 + -0x40) - *(int *)(param_4 + -0x38);
      }
      *(undefined4 *)(param_4 + -0x34) = *(undefined4 *)(param_4 + -0x3c);
      *(undefined4 *)(param_4 + -0x38) = *(undefined4 *)(param_4 + -0x40);
      *(undefined4 *)(param_4 + -0x30) =
           *(undefined4 *)
            (*(int *)(*(int *)(*(int *)(param_4 + -0xc) + 0x50) + *(int *)(param_4 + -0x3c) * 4) + 4
            + *(int *)(param_4 + -0x40) * 8);
      if ((*(int *)(param_4 + -0x34) == *(int *)(param_4 + -0x28)) &&
         (*(int *)(param_4 + -0x38) == *(int *)(param_4 + -0x2c))) break;
      local_10 = local_10 + 1;
    }
    local_10 = 0;
    FUN_00406d50(*(undefined4 *)(param_4 + -4),&DAT_007d9d04,1,1);
LAB_007df8d6:
    if (0 < local_10) {
      if (((*(int *)(param_4 + -0x1c) - *(int *)(param_4 + -0x34) != local_1c) ||
          (*(int *)(param_4 + -0x20) - *(int *)(param_4 + -0x38) != local_20)) &&
         ((*(int *)(param_4 + -0x1c) != *(int *)(param_4 + -0x34) ||
          (*(int *)(param_4 + -0x20) != *(int *)(param_4 + -0x38))))) {
        FUN_007d93cc(*(undefined4 *)(*(int *)(param_4 + -0xc) + 0x14),
                     *(undefined4 *)(param_4 + -0x38),*(undefined4 *)(param_4 + -0x34),&local_2c);
        *(undefined4 *)(param_4 + -0x4c) = local_2c;
        *(undefined4 *)(param_4 + -0x48) = local_28;
        *(undefined4 *)(param_4 + -0x44) = local_24;
        FUN_007df0f4();
      }
      FUN_007d93cc(*(undefined4 *)(*(int *)(param_4 + -0xc) + 0x14),*(undefined4 *)(param_4 + -0x20)
                   ,*(undefined4 *)(param_4 + -0x1c),&local_2c);
      *(undefined4 *)(param_4 + -0x4c) = local_2c;
      *(undefined4 *)(param_4 + -0x48) = local_28;
      *(undefined4 *)(param_4 + -0x44) = local_24;
      FUN_007df0f4();
    }
  }
  FUN_007df0f4();
  return local_10;
}

