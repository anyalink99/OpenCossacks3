// addr:     007de2c0
// name:     FUN_007de2c0
// signature: (none)
// body_size: 2237
// callers:   TopologyUpdate
// callees:   FUN_00406488, FUN_00406b7c, FUN_00406d50, FUN_004a6d10, FUN_004a6d18, FUN_004a6e54, FUN_007d9bf4, FUN_007da3b4, FUN_007dafb8, FUN_007daff8, FUN_007db07c, FUN_007db0c0, FUN_007dc66c, FUN_007dc710, FUN_007dcdf0, FUN_007dd27c, FUN_007dd574, FUN_007ddbf0, FUN_007dde58, FUN_007de200
// ----------------------------------------------------------------------


void FUN_007de2c0(int param_1,undefined4 param_2,undefined4 param_3,undefined4 param_4,
                 undefined4 param_5)

{
  undefined4 uVar1;
  undefined4 uVar2;
  bool bVar3;
  char cVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  int local_98;
  int local_74;
  int local_70;
  int local_6c;
  int local_68;
  undefined4 local_44;
  undefined4 local_40;
  int local_3c;
  int local_38;
  int local_34;
  int local_30;
  int local_2c;
  int local_28;
  int local_24;
  int local_20;
  int local_1c;
  int local_18;
  int local_14;
  int local_10;
  int local_c;
  int local_8;
  
  local_10 = param_3;
  local_c = param_2;
  local_8 = param_1;
  local_c = FUN_004a6e54(param_2,0,*(int *)(param_1 + 4) + -1);
  local_10 = FUN_004a6e54(local_10,0,*(int *)(local_8 + 8) + -1);
  iVar5 = FUN_004a6e54(param_5,0,*(int *)(local_8 + 4) + -1);
  iVar6 = FUN_004a6e54(param_4,0,*(int *)(local_8 + 8) + -1);
  if ((local_c <= iVar5) && (local_10 <= iVar6)) {
    iVar11 = *(int *)(*(int *)(local_8 + 0x14) + 0x54);
    uVar1 = *(undefined4 *)(iVar11 + 0x14);
    *(undefined4 *)(iVar11 + 0x14) = *(undefined4 *)(local_8 + 0x18);
    if (*(char *)(*(int *)(local_8 + 0x14) + 100) != '\0') {
      FUN_007d9bf4(*(int *)(local_8 + 0x14));
    }
    local_98 = FUN_00406b7c(*(undefined4 *)(local_8 + 0x4c));
    if (-1 < local_98) {
      local_98 = local_98 + 1;
      iVar11 = 0;
      do {
        iVar9 = *(int *)(*(int *)(local_8 + 0x4c) + iVar11 * 4);
        *(undefined1 *)(iVar9 + 0x31) = 0;
        *(bool *)(iVar9 + 0x2f) = *(int *)(iVar9 + 8) == 0;
        iVar11 = iVar11 + 1;
        local_98 = local_98 + -1;
      } while (local_98 != 0);
    }
    local_70 = FUN_00406b7c(*(undefined4 *)(local_8 + 0x4c));
    local_70 = local_70 + 1;
    local_74 = -1;
    if (local_c <= iVar5) {
      local_98 = (iVar5 - local_c) + 1;
      iVar11 = local_c;
      do {
        if (local_10 <= iVar6) {
          iVar10 = (iVar6 - local_10) + 1;
          iVar9 = local_10;
          do {
            iVar7 = FUN_007dafb8(local_8,iVar11,iVar9);
            if (-1 < iVar7) {
              iVar8 = *(int *)(*(int *)(local_8 + 0x4c) + iVar7 * 4);
              *(undefined1 *)(iVar8 + 0x31) = 1;
              *(undefined1 *)(iVar8 + 0x2f) = 1;
              if (iVar7 < local_70) {
                local_70 = iVar7;
              }
              if (local_74 < iVar7) {
                local_74 = iVar7;
              }
            }
            iVar9 = iVar9 + 1;
            iVar10 = iVar10 + -1;
          } while (iVar10 != 0);
        }
        iVar11 = iVar11 + 1;
        local_98 = local_98 + -1;
      } while (local_98 != 0);
    }
    local_28 = *(int *)(local_8 + 4) + -1;
    local_30 = 0;
    local_2c = *(int *)(local_8 + 8) + -1;
    local_34 = 0;
    local_98 = *(int *)(local_8 + 4);
    if (-1 < local_98 + -1) {
      iVar11 = 0;
      do {
        iVar9 = *(int *)(local_8 + 8);
        if (-1 < iVar9 + -1) {
          iVar10 = 0;
          do {
            iVar7 = FUN_007dafb8(local_8,iVar11,iVar10);
            iVar8 = FUN_00406b7c(*(undefined4 *)(local_8 + 0x4c));
            if ((iVar8 < iVar7) ||
               ((-1 < iVar7 &&
                (*(char *)(*(int *)(*(int *)(local_8 + 0x4c) + iVar7 * 4) + 0x31) != '\0')))) {
              FUN_007daff8(local_8,iVar11,iVar10,0xffffffff);
              FUN_007db07c(local_8,iVar11,iVar10,0xffffffff);
              if (iVar11 < local_28) {
                local_28 = iVar11;
              }
              if (local_30 < iVar11) {
                local_30 = iVar11;
              }
              if (iVar10 < local_2c) {
                local_2c = iVar10;
              }
              if (local_34 < iVar10) {
                local_34 = iVar10;
              }
            }
            iVar10 = iVar10 + 1;
            iVar9 = iVar9 + -1;
          } while (iVar9 != 0);
        }
        iVar11 = iVar11 + 1;
        local_98 = local_98 + -1;
      } while (local_98 != 0);
    }
    local_38 = *(int *)(local_8 + 4) + -1;
    local_40 = 0;
    local_3c = *(int *)(local_8 + 8) + -1;
    local_44 = 0;
    if (local_70 <= local_74) {
      local_98 = (local_74 - local_70) + 1;
      do {
        iVar11 = *(int *)(*(int *)(local_8 + 0x4c) + local_70 * 4);
        if (*(char *)(iVar11 + 0x31) != '\0') {
          FUN_007da3b4(iVar11,&local_38,&local_3c,&local_44,&local_40);
          iVar9 = FUN_00406b7c(*(undefined4 *)
                                (*(int *)(*(int *)(local_8 + 0x4c) + local_70 * 4) + 0x54));
          if (-1 < iVar9) {
            do {
              FUN_007da3b4(*(undefined4 *)
                            (*(int *)(local_8 + 0x4c) +
                            *(int *)(*(int *)(iVar11 + 0x54) + iVar9 * 0x1c) * 4),&local_38,
                           &local_3c,&local_44,&local_40);
              iVar9 = iVar9 + -1;
            } while (iVar9 != -1);
          }
        }
        local_70 = local_70 + 1;
        local_98 = local_98 + -1;
      } while (local_98 != 0);
    }
    FUN_007dcdf0(local_8,local_28,local_2c,local_34,local_30);
    FUN_007dd27c(local_8,local_28,local_2c,local_34,local_30);
    FUN_007dd574(local_8);
    local_98 = FUN_00406b7c(*(undefined4 *)(local_8 + 0x4c));
    if (-1 < local_98) {
      local_98 = local_98 + 1;
      iVar11 = 0;
      do {
        iVar9 = *(int *)(*(int *)(local_8 + 0x4c) + iVar11 * 4);
        *(undefined1 *)(iVar9 + 0x2c) = 0;
        bVar3 = false;
        if (*(char *)(iVar9 + 0x31) == '\0') {
          iVar10 = FUN_00406b7c(*(undefined4 *)(iVar9 + 0x54));
          if (-1 < iVar10) {
            iVar10 = iVar10 + 1;
            iVar7 = 0;
            do {
              if (*(char *)(*(int *)(*(int *)(local_8 + 0x4c) +
                                    *(int *)(*(int *)(iVar9 + 0x54) + iVar7 * 0x1c) * 4) + 0x31) !=
                  '\0') {
                *(undefined1 *)(iVar9 + 0x2c) = 1;
                break;
              }
              iVar7 = iVar7 + 1;
              iVar10 = iVar10 + -1;
            } while (iVar10 != 0);
          }
          iVar10 = FUN_00406b7c(*(undefined4 *)(iVar9 + 0x58));
          if (-1 < iVar10) {
            iVar10 = iVar10 + 1;
            iVar7 = 0;
            do {
              if (*(char *)(*(int *)(*(int *)(local_8 + 0x4c) +
                                    *(int *)(*(int *)(iVar9 + 0x58) + iVar7 * 8) * 4) + 0x31) !=
                  '\0') {
                bVar3 = true;
                break;
              }
              iVar7 = iVar7 + 1;
              iVar10 = iVar10 + -1;
            } while (iVar10 != 0);
          }
        }
        else {
          *(undefined1 *)(iVar9 + 0x2c) = 1;
          bVar3 = true;
        }
        if (*(char *)(iVar9 + 0x2c) != '\0') {
          FUN_00406d50(iVar9 + 0x54,&DAT_007d9d58,1,0);
        }
        if (bVar3) {
          FUN_00406d50(iVar9 + 0x58,&DAT_007d9d7c,1,0);
        }
        iVar11 = iVar11 + 1;
        local_98 = local_98 + -1;
      } while (local_98 != 0);
    }
    local_98 = FUN_00406b7c(*(undefined4 *)(local_8 + 0x4c));
    if (-1 < local_98) {
      local_98 = local_98 + 1;
      iVar11 = 0;
      do {
        iVar9 = *(int *)(*(int *)(local_8 + 0x4c) + iVar11 * 4);
        iVar10 = FUN_00406b7c(*(undefined4 *)(iVar9 + 0x54));
        if (-1 < iVar10) {
          do {
            if (*(char *)(*(int *)(*(int *)(local_8 + 0x4c) +
                                  *(int *)(*(int *)(iVar9 + 0x54) + iVar10 * 0x1c) * 4) + 0x2c) !=
                '\0') {
              iVar7 = FUN_00406b7c(*(undefined4 *)(iVar9 + 0x54));
              *(int *)(iVar9 + 8) = iVar7 + 1;
              if (iVar10 <= iVar7 + -1) {
                iVar7 = ((iVar7 + -1) - iVar10) + 1;
                local_14 = iVar10;
                do {
                  FUN_00406488(*(int *)(iVar9 + 0x54) + local_14 * 0x1c,
                               *(int *)(iVar9 + 0x54) + 0x1c + local_14 * 0x1c,&DAT_007d9d34);
                  local_14 = local_14 + 1;
                  iVar7 = iVar7 + -1;
                } while (iVar7 != 0);
              }
              FUN_00406d50(iVar9 + 0x54,&DAT_007d9d58,1,*(int *)(iVar9 + 8) + -1);
            }
            iVar10 = iVar10 + -1;
          } while (iVar10 != -1);
        }
        iVar11 = iVar11 + 1;
        local_98 = local_98 + -1;
      } while (local_98 != 0);
    }
    local_28 = *(int *)(local_8 + 4) + -1;
    local_30 = 0;
    local_2c = *(int *)(local_8 + 8) + -1;
    local_34 = 0;
    local_98 = *(int *)(local_8 + 4);
    if (-1 < local_98 + -1) {
      iVar11 = 0;
      do {
        iVar9 = *(int *)(local_8 + 8);
        if (-1 < iVar9 + -1) {
          iVar10 = 0;
          do {
            iVar7 = FUN_007dafb8(local_8,iVar11,iVar10);
            if ((-1 < iVar7) &&
               (*(char *)(*(int *)(*(int *)(local_8 + 0x4c) + iVar7 * 4) + 0x2c) != '\0')) {
              if (iVar11 < local_28) {
                local_28 = iVar11;
              }
              if (local_30 < iVar11) {
                local_30 = iVar11;
              }
              if (iVar10 < local_2c) {
                local_2c = iVar10;
              }
              if (local_34 < iVar10) {
                local_34 = iVar10;
              }
            }
            iVar10 = iVar10 + 1;
            iVar9 = iVar9 + -1;
          } while (iVar9 != 0);
        }
        iVar11 = iVar11 + 1;
        local_98 = local_98 + -1;
      } while (local_98 != 0);
    }
    FUN_007ddbf0(local_8,local_28,local_2c,local_34,local_30);
    FUN_007dde58(local_8,0);
    iVar11 = FUN_007db0c0(local_8);
    *(undefined4 *)(iVar11 + 0x14) = *(undefined4 *)(local_8 + 0x1c);
    iVar11 = FUN_004a6d18(local_c + -1,0);
    iVar5 = FUN_004a6d10(iVar5 + 1,*(int *)(local_8 + 4) + -1);
    iVar9 = FUN_004a6d18(local_10 + -1,0);
    iVar6 = FUN_004a6d10(iVar6 + 1,*(int *)(local_8 + 8) + -1);
    if (iVar11 <= iVar5) {
      local_98 = (iVar5 - iVar11) + 1;
      do {
        if (iVar9 <= iVar6) {
          iVar10 = (iVar6 - iVar9) + 1;
          iVar5 = iVar9;
          do {
            iVar7 = *(int *)(*(int *)(*(int *)(local_8 + 0x50) + iVar11 * 4) + 4 + iVar5 * 8);
            if (-1 < iVar7) {
              uVar2 = *(undefined4 *)(*(int *)(*(int *)(local_8 + 0x50) + iVar11 * 4) + iVar5 * 8);
              *(undefined4 *)(*(int *)(*(int *)(local_8 + 0x50) + iVar11 * 4) + iVar5 * 8) =
                   0xffffffff;
              *(undefined4 *)(*(int *)(*(int *)(local_8 + 0x50) + iVar11 * 4) + 4 + iVar5 * 8) =
                   0xffffffff;
              local_68 = iVar7 + 1;
              local_6c = 1;
              local_1c = iVar5;
              local_18 = iVar11;
              while (local_68 != iVar7) {
                local_20 = -1;
                local_24 = -1;
                cVar4 = FUN_007de200(local_18,local_1c,uVar2,&local_24,&local_20,local_68);
                if (cVar4 == '\0') {
                  if (iVar7 == 0) break;
                  cVar4 = FUN_007de200(local_18,local_1c,uVar2,&local_24,&local_20,0);
                  if (cVar4 == '\0') {
                    if ((iVar7 < 1) ||
                       (cVar4 = FUN_007de200(iVar11,iVar5,uVar2,&local_24,&local_20,iVar7 + -1),
                       cVar4 == '\0')) break;
                    local_68 = iVar7 + -1;
                    local_6c = -local_6c;
                  }
                  else {
                    local_68 = 0;
                  }
                }
                if ((-1 < local_20) && (-1 < local_24)) {
                  *(undefined4 *)(*(int *)(*(int *)(local_8 + 0x50) + local_20 * 4) + local_24 * 8)
                       = 0xffffffff;
                  *(undefined4 *)
                   (*(int *)(*(int *)(local_8 + 0x50) + local_20 * 4) + 4 + local_24 * 8) =
                       0xffffffff;
                  local_68 = local_68 + local_6c;
                  local_1c = local_24;
                  local_18 = local_20;
                }
              }
            }
            iVar5 = iVar5 + 1;
            iVar10 = iVar10 + -1;
          } while (iVar10 != 0);
        }
        iVar11 = iVar11 + 1;
        local_98 = local_98 + -1;
      } while (local_98 != 0);
    }
    FUN_007dc66c(local_8,local_38,local_3c,local_44,local_40);
    FUN_007dc710(local_8);
    *(undefined4 *)(*(int *)(*(int *)(local_8 + 0x14) + 0x54) + 0x14) = uVar1;
  }
  return;
}

