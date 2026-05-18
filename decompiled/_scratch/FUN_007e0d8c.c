// addr:     007e0d8c
// name:     FUN_007e0d8c
// signature: (none)
// body_size: 10044
// callers:   FUN_007e0d7c, TopologyGetPathExt
// callees:   FUN_00406b7c, FUN_00406d50, FUN_00439fec, FUN_004a2144, FUN_004a2338, FUN_004a3910, FUN_004a6a5c, FUN_004a6ad4, FUN_005103e0, FUN_007ca574, FUN_007ca6c4, FUN_007d1d34, FUN_007d1e20, FUN_007d5a2c, FUN_007d5a40, FUN_007d5a50, FUN_007d5a8c, FUN_007d5ac0, FUN_007d9374, FUN_007d9bf4, FUN_007dafb8, FUN_007db0c0, FUN_007db414, FUN_007db468, FUN_007db4dc, FUN_007db5e4, FUN_007db9c8, FUN_007de030, FUN_007e028c, FUN_007e0854, FUN_007e38c4, FUN_0084a5a4, FUN_0084a7d8, FUN_0089dec0, FUN_0089df30, _System_Random
// ----------------------------------------------------------------------


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_007e0d8c(int param_1,undefined4 param_2,undefined4 param_3,undefined1 param_4)

{
  int *piVar1;
  float10 fVar2;
  char cVar3;
  int iVar4;
  undefined4 uVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  float10 in_ST0;
  float10 fVar9;
  float10 in_ST1;
  float10 in_ST2;
  float10 in_ST3;
  float10 in_ST4;
  float10 in_ST5;
  float10 in_ST6;
  float10 fVar10;
  undefined2 uVar11;
  undefined2 uStack_132;
  undefined1 local_124 [12];
  undefined1 local_118 [12];
  uint local_10c;
  float local_108;
  undefined4 local_104;
  float local_100;
  undefined1 local_fc [8];
  undefined1 local_f4 [4];
  undefined1 local_f0 [8];
  undefined1 local_e8 [4];
  undefined4 local_e4;
  undefined4 local_e0;
  undefined4 local_dc;
  undefined4 local_d8;
  undefined4 local_d4;
  undefined4 local_d0;
  undefined4 local_cc;
  undefined4 local_c8;
  undefined4 local_c4;
  float local_c0;
  undefined4 local_bc;
  float local_b8;
  int local_b4;
  int local_b0;
  int local_ac;
  int local_a8;
  int local_a4;
  int local_a0;
  int local_9c;
  int local_98;
  int local_94;
  int local_90;
  int local_8c;
  int local_88;
  char local_83;
  undefined1 local_82;
  undefined4 local_81;
  undefined4 local_7d;
  char local_79;
  char local_78;
  undefined1 local_77;
  undefined1 local_76;
  char local_75;
  undefined4 local_70;
  undefined4 local_6c;
  undefined4 local_68;
  undefined4 local_64;
  int local_60;
  int local_5c;
  int local_58;
  int local_54;
  int local_50;
  int local_4c;
  undefined4 local_48;
  int local_44;
  int local_40;
  int local_3c;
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
  undefined4 local_c;
  undefined4 local_8;
  
  if (0 < *(int *)(*(int *)(param_1 + 0x38) + 0xc)) {
    local_c = param_3;
    local_8 = param_2;
    iVar4 = FUN_007db0c0(param_1);
    local_48 = *(undefined4 *)(iVar4 + 0x14);
    iVar4 = FUN_007db0c0(param_1);
    local_82 = *(undefined1 *)(iVar4 + 0x28);
    iVar4 = FUN_007db0c0(param_1);
    *(undefined4 *)(iVar4 + 0x14) = local_c;
    iVar4 = FUN_007db0c0(param_1);
    *(undefined1 *)(iVar4 + 0x28) = param_4;
    iVar4 = *(int *)(*(int *)(param_1 + 0x38) + 0xc);
    if (-1 < iVar4 + -1) {
      iVar8 = 0;
      local_88 = iVar4;
      do {
        iVar4 = FUN_0089df30(*(undefined4 *)(param_1 + 0x38),iVar8);
        *(undefined4 *)(iVar4 + 0xc) = 0;
        iVar8 = iVar8 + 1;
        local_88 = local_88 + -1;
      } while (local_88 != 0);
    }
    local_75 = '\0';
    iVar4 = *(int *)(*(int *)(param_1 + 0x38) + 0xc);
    if (-1 < iVar4 + -1) {
      iVar8 = 0;
      local_88 = iVar4;
      do {
        iVar4 = FUN_0089df30(*(undefined4 *)(param_1 + 0x38),iVar8);
        local_108 = *(float *)(iVar4 + 0xb8);
        local_104 = *(undefined4 *)(iVar4 + 0xbc);
        local_100 = *(float *)(iVar4 + 0xc0);
        local_8c = *(int *)(param_1 + 0x14);
        FUN_007d9374(local_8c,&local_108,&local_81);
        cVar3 = FUN_0084a7d8(*(undefined4 *)(local_8c + 0x54),local_81,local_7d);
        if (cVar3 == '\0') {
          uVar11 = (undefined2)*(undefined4 *)(param_1 + 0x28);
          iVar4 = FUN_0089df30(*(undefined4 *)(param_1 + 0x38),iVar8);
          cVar3 = FUN_0084a5a4(*(undefined4 *)(local_8c + 0x54),iVar4 + 0xb8,&local_108,uVar11);
          if (cVar3 == '\0') {
            iVar4 = FUN_0089df30(*(undefined4 *)(param_1 + 0x38),iVar8);
            *(undefined4 *)(iVar4 + 0xc) = 0xffffffff;
          }
          else {
            uVar5 = FUN_0089df30(*(undefined4 *)(param_1 + 0x38),iVar8);
            FUN_007ca574(uVar5,&local_108);
            local_75 = '\x01';
          }
        }
        else {
          local_75 = '\x01';
        }
        iVar8 = iVar8 + 1;
        local_88 = local_88 + -1;
      } while (local_88 != 0);
    }
    if (local_75 == '\0') {
      uVar11 = 0xffff;
      iVar4 = FUN_0089df30(*(undefined4 *)(param_1 + 0x38),0);
      cVar3 = FUN_0084a5a4(*(undefined4 *)(*(int *)(param_1 + 0x14) + 0x54),iVar4 + 0xb8,&local_108,
                           uVar11);
      if (cVar3 != '\0') {
        local_10c = (uint)*(byte *)(*(int *)(*(int *)PTR_DAT_008fc414 + 0x5c) + 0x14);
        local_60 = FUN_004a6a5c();
        local_10c = FUN_00439fec();
        local_108 = (float)(int)local_10c / (float)local_60;
        local_10c = FUN_00439fec();
        local_100 = (float)(int)local_10c / (float)local_60;
        iVar4 = *(int *)(*(int *)(param_1 + 0x38) + 0xc);
        in_ST6 = in_ST5;
        if (-1 < iVar4 + -1) {
          iVar8 = 0;
          fVar9 = in_ST2;
          fVar10 = in_ST3;
          fVar2 = in_ST4;
          local_88 = iVar4;
          do {
            in_ST4 = in_ST6;
            in_ST3 = in_ST5;
            in_ST2 = fVar2;
            in_ST1 = fVar10;
            in_ST0 = fVar9;
            local_90 = FUN_0089df30(*(undefined4 *)(param_1 + 0x38),iVar8);
            _System_Random();
            in_ST5 = in_ST4;
            _System_Random();
            in_ST6 = in_ST5;
            FUN_004a2144(local_124);
            FUN_004a2338(&local_108,local_124,local_118);
            FUN_007ca574(local_90,local_118);
            *(undefined4 *)(local_90 + 0xc) = 0;
            iVar8 = iVar8 + 1;
            local_88 = local_88 + -1;
            fVar9 = in_ST2;
            fVar10 = in_ST3;
            fVar2 = in_ST4;
          } while (local_88 != 0);
        }
      }
    }
    local_1c = -1;
    local_5c = *(int *)(*(int *)(param_1 + 0x38) + 0xc);
    if (-1 < local_5c + -1) {
      iVar4 = 0;
      local_88 = local_5c;
      do {
        local_94 = FUN_0089df30(*(undefined4 *)(param_1 + 0x38),iVar4);
        if (*(int *)(local_94 + 0xc) == -1) {
          iVar8 = local_1c + 1;
          if (iVar8 <= local_1c + local_5c) {
            local_98 = ((local_1c + local_5c) - iVar8) + 1;
            do {
              local_83 = FUN_007ca6c4(local_94);
              if (local_83 == '\0') {
LAB_007e10ca:
                iVar6 = FUN_0089df30(*(undefined4 *)(param_1 + 0x38),iVar8 % local_5c);
                if (*(int *)(iVar6 + 0xc) == 0) {
                  iVar6 = FUN_0089df30(*(undefined4 *)(param_1 + 0x38),iVar8 % local_5c);
                  uVar11 = (undefined2)(iVar6 + 0xb8);
                  uStack_132 = (undefined2)((uint)(iVar6 + 0xb8) >> 0x10);
                  uVar5 = FUN_0089df30(*(undefined4 *)(param_1 + 0x38),iVar4);
                  FUN_007ca574(uVar5,CONCAT22(uStack_132,uVar11));
                  local_1c = iVar8 % local_5c;
                  break;
                }
              }
              else {
                FUN_0089df30(*(undefined4 *)(param_1 + 0x38),iVar8 % local_5c);
                cVar3 = FUN_007ca6c4();
                if (cVar3 == local_83) goto LAB_007e10ca;
              }
              iVar8 = iVar8 + 1;
              local_98 = local_98 + -1;
            } while (local_98 != 0);
          }
        }
        iVar4 = iVar4 + 1;
        local_88 = local_88 + -1;
      } while (local_88 != 0);
    }
    FUN_007de030(param_1,local_8);
    local_9c = *(int *)(param_1 + 0x14);
    if (*(char *)(local_9c + 100) != '\0') {
      FUN_007d9bf4(local_9c);
    }
    iVar4 = FUN_00406b7c(*(undefined4 *)(param_1 + 0x4c));
    if (-1 < iVar4) {
      local_88 = iVar4 + 1;
      iVar4 = 0;
      do {
        iVar8 = *(int *)(*(int *)(param_1 + 0x4c) + iVar4 * 4);
        *(undefined1 *)(iVar8 + 0x2c) = 0;
        *(undefined1 *)(iVar8 + 0x2d) = 0;
        *(undefined4 *)(iVar8 + 0x20) = 0;
        *(undefined4 *)(iVar8 + 0x1c) = 0;
        iVar4 = iVar4 + 1;
        local_88 = local_88 + -1;
      } while (local_88 != 0);
    }
    local_1c = 0;
    do {
      local_a0 = FUN_0089df30(*(undefined4 *)(param_1 + 0x38),local_1c);
      local_64 = *(undefined4 *)(local_a0 + 0xb8);
      local_68 = *(undefined4 *)(local_a0 + 0xc0);
      local_14 = FUN_004a6ad4();
      iVar4 = (int)*(uint *)(param_1 + 4) >> 1;
      if (iVar4 < 0) {
        iVar4 = iVar4 + (uint)((*(uint *)(param_1 + 4) & 1) != 0);
      }
      local_14 = local_14 + iVar4;
      local_18 = FUN_004a6ad4();
      iVar4 = (int)*(uint *)(param_1 + 8) >> 1;
      if (iVar4 < 0) {
        iVar4 = iVar4 + (uint)((*(uint *)(param_1 + 8) & 1) != 0);
      }
      local_18 = local_18 + iVar4;
      local_30 = FUN_007dafb8(param_1,local_14,local_18);
      if (local_30 < 0) {
        local_20 = local_1c + 1;
      }
      else {
        *(undefined4 *)(*(int *)(*(int *)(param_1 + 0x4c) + local_30 * 4) + 0x1c) = 1;
        *(int *)(*(int *)(*(int *)(param_1 + 0x4c) + local_30 * 4) + 0x20) = local_1c;
        local_20 = local_1c + 1;
        iVar8 = local_1c + 1;
        iVar4 = *(int *)(*(int *)(param_1 + 0x38) + 0xc) + -1;
        if (iVar8 <= iVar4) {
          local_88 = (iVar4 - iVar8) + 1;
          do {
            iVar4 = FUN_0089df30(*(undefined4 *)(param_1 + 0x38),iVar8);
            local_64 = *(undefined4 *)(iVar4 + 0xb8);
            local_68 = *(undefined4 *)(iVar4 + 0xc0);
            local_14 = FUN_004a6ad4();
            iVar4 = (int)*(uint *)(param_1 + 4) >> 1;
            if (iVar4 < 0) {
              iVar4 = iVar4 + (uint)((*(uint *)(param_1 + 4) & 1) != 0);
            }
            local_14 = local_14 + iVar4;
            local_18 = FUN_004a6ad4();
            iVar4 = (int)*(uint *)(param_1 + 8) >> 1;
            if (iVar4 < 0) {
              iVar4 = iVar4 + (uint)((*(uint *)(param_1 + 8) & 1) != 0);
            }
            local_18 = local_18 + iVar4;
            local_34 = FUN_007dafb8(param_1,local_14,local_18);
            if (local_34 == local_30) {
              if (iVar8 != local_20) {
                FUN_0089dec0(*(undefined4 *)(param_1 + 0x38),local_20,iVar8);
              }
              local_20 = local_20 + 1;
              piVar1 = (int *)(*(int *)(*(int *)(param_1 + 0x4c) + local_30 * 4) + 0x1c);
              *piVar1 = *piVar1 + 1;
            }
            iVar8 = iVar8 + 1;
            local_88 = local_88 + -1;
          } while (local_88 != 0);
          local_88 = 0;
        }
      }
      local_1c = local_20;
    } while (local_20 <= *(int *)(*(int *)(param_1 + 0x38) + 0xc) + -1);
    local_1c = 0;
    do {
      local_a4 = FUN_0089df30(*(undefined4 *)(param_1 + 0x38),local_1c);
      local_64 = *(undefined4 *)(local_a4 + 0xb8);
      local_68 = *(undefined4 *)(local_a4 + 0xc0);
      local_14 = FUN_004a6ad4();
      iVar4 = (int)*(uint *)(param_1 + 4) >> 1;
      if (iVar4 < 0) {
        iVar4 = iVar4 + (uint)((*(uint *)(param_1 + 4) & 1) != 0);
      }
      local_14 = local_14 + iVar4;
      local_18 = FUN_004a6ad4();
      iVar4 = (int)*(uint *)(param_1 + 8) >> 1;
      if (iVar4 < 0) {
        iVar4 = iVar4 + (uint)((*(uint *)(param_1 + 8) & 1) != 0);
      }
      local_18 = local_18 + iVar4;
      local_20 = FUN_007dafb8(param_1,local_14,local_18);
      if (local_20 < 0) {
        local_1c = local_1c + 1;
      }
      else {
        iVar4 = *(int *)(*(int *)(*(int *)(param_1 + 0x4c) + local_20 * 4) + 0x1c);
        if (-1 < iVar4 + -1) {
          iVar8 = 0;
          local_88 = iVar4;
          do {
            iVar4 = FUN_0089df30(*(undefined4 *)(param_1 + 0x38),local_1c + iVar8);
            local_64 = *(undefined4 *)(*(int *)(iVar4 + 0x44) + 0x1c);
            local_68 = *(undefined4 *)(*(int *)(iVar4 + 0x44) + 0x24);
            local_14 = FUN_004a6ad4();
            iVar4 = (int)*(uint *)(param_1 + 4) >> 1;
            if (iVar4 < 0) {
              iVar4 = iVar4 + (uint)((*(uint *)(param_1 + 4) & 1) != 0);
            }
            local_14 = local_14 + iVar4;
            local_18 = FUN_004a6ad4();
            iVar4 = (int)*(uint *)(param_1 + 8) >> 1;
            if (iVar4 < 0) {
              iVar4 = iVar4 + (uint)((*(uint *)(param_1 + 8) & 1) != 0);
            }
            local_18 = local_18 + iVar4;
            local_30 = FUN_007dafb8(param_1,local_14,local_18);
            iVar4 = iVar8 + 1;
            iVar6 = *(int *)(*(int *)(*(int *)(param_1 + 0x4c) + local_20 * 4) + 0x1c) + -1;
            if (iVar4 <= iVar6) {
              local_98 = (iVar6 - iVar4) + 1;
              do {
                iVar6 = FUN_0089df30(*(undefined4 *)(param_1 + 0x38),local_1c + iVar4);
                local_64 = *(undefined4 *)(*(int *)(iVar6 + 0x44) + 0x1c);
                local_68 = *(undefined4 *)(*(int *)(iVar6 + 0x44) + 0x24);
                local_14 = FUN_004a6ad4();
                iVar6 = (int)*(uint *)(param_1 + 4) >> 1;
                if (iVar6 < 0) {
                  iVar6 = iVar6 + (uint)((*(uint *)(param_1 + 4) & 1) != 0);
                }
                local_14 = local_14 + iVar6;
                local_18 = FUN_004a6ad4();
                iVar6 = (int)*(uint *)(param_1 + 8) >> 1;
                if (iVar6 < 0) {
                  iVar6 = iVar6 + (uint)((*(uint *)(param_1 + 8) & 1) != 0);
                }
                local_18 = local_18 + iVar6;
                local_34 = FUN_007dafb8(param_1,local_14,local_18);
                if (local_34 < local_30) {
                  FUN_0089dec0(*(undefined4 *)(param_1 + 0x38),local_1c + iVar8,local_1c + iVar4);
                  local_30 = local_34;
                }
                iVar4 = iVar4 + 1;
                local_98 = local_98 + -1;
              } while (local_98 != 0);
            }
            iVar8 = iVar8 + 1;
            local_88 = local_88 + -1;
          } while (local_88 != 0);
        }
        local_1c = local_1c + *(int *)(*(int *)(*(int *)(param_1 + 0x4c) + local_20 * 4) + 0x1c);
      }
    } while (local_1c <= *(int *)(*(int *)(param_1 + 0x38) + 0xc) + -1);
    iVar4 = *(int *)(*(int *)(param_1 + 0x38) + 0xc);
    if (-1 < iVar4 + -1) {
      iVar8 = 0;
      local_88 = iVar4;
      do {
        local_a8 = FUN_0089df30(*(undefined4 *)(param_1 + 0x38),iVar8);
        FUN_007d5ac0(*(undefined4 *)(local_a8 + 0xcc));
        local_64 = *(undefined4 *)(local_a8 + 0xb8);
        local_68 = *(undefined4 *)(local_a8 + 0xc0);
        local_14 = FUN_00439fec();
        iVar4 = (int)*(uint *)(param_1 + 4) >> 1;
        if (iVar4 < 0) {
          iVar4 = iVar4 + (uint)((*(uint *)(param_1 + 4) & 1) != 0);
        }
        local_14 = local_14 + iVar4;
        local_18 = FUN_00439fec();
        iVar4 = (int)*(uint *)(param_1 + 8) >> 1;
        if (iVar4 < 0) {
          iVar4 = iVar4 + (uint)((*(uint *)(param_1 + 8) & 1) != 0);
        }
        local_18 = local_18 + iVar4;
        local_30 = FUN_007dafb8(param_1,local_14,local_18);
        if (-1 < local_30) {
          *(undefined1 *)(*(int *)(*(int *)(param_1 + 0x4c) + local_30 * 4) + 0x2c) = 1;
        }
        iVar8 = iVar8 + 1;
        local_88 = local_88 + -1;
      } while (local_88 != 0);
    }
    iVar4 = FUN_007db0c0(param_1);
    *(undefined1 *)(iVar4 + 0x28) = local_82;
    iVar4 = FUN_00406b7c(*(undefined4 *)(param_1 + 0x4c));
    if (-1 < iVar4) {
      local_88 = iVar4 + 1;
      local_30 = 0;
      do {
        if (*(char *)(*(int *)(*(int *)(param_1 + 0x4c) + local_30 * 4) + 0x2c) != '\0') {
          local_40 = -1;
          local_44 = -1;
          iVar8 = -1;
          iVar4 = FUN_00406b7c(*(undefined4 *)(param_1 + 0x4c));
          if (-1 < iVar4) {
            local_98 = iVar4 + 1;
            iVar4 = 0;
            do {
              iVar6 = *(int *)(*(int *)(param_1 + 0x4c) + iVar4 * 4);
              *(undefined1 *)(iVar6 + 0x2d) = 0;
              *(undefined1 *)(iVar6 + 0x30) = 0;
              iVar4 = iVar4 + 1;
              local_98 = local_98 + -1;
            } while (local_98 != 0);
          }
          iVar4 = *(int *)(*(int *)(*(int *)(param_1 + 0x4c) + local_30 * 4) + 0x20);
          iVar6 = *(int *)(*(int *)(*(int *)(param_1 + 0x4c) + local_30 * 4) + 0x20) +
                  *(int *)(*(int *)(*(int *)(param_1 + 0x4c) + local_30 * 4) + 0x1c) + -1;
          if (iVar4 <= iVar6) {
            local_98 = (iVar6 - iVar4) + 1;
            do {
              iVar6 = FUN_0089df30(*(undefined4 *)(param_1 + 0x38),iVar4);
              if (*(char *)(*(int *)(iVar6 + 0xcc) + 0x1c) == '\0') {
                local_64 = *(undefined4 *)(*(int *)(iVar6 + 0x44) + 0x1c);
                local_68 = *(undefined4 *)(*(int *)(iVar6 + 0x44) + 0x24);
              }
              else {
                local_64 = *(undefined4 *)(*(int *)(iVar6 + 0xcc) + 0x10);
                local_68 = *(undefined4 *)(*(int *)(iVar6 + 0xcc) + 0x18);
              }
              local_14 = FUN_004a6ad4();
              iVar6 = (int)*(uint *)(param_1 + 4) >> 1;
              if (iVar6 < 0) {
                iVar6 = iVar6 + (uint)((*(uint *)(param_1 + 4) & 1) != 0);
              }
              local_14 = local_14 + iVar6;
              local_18 = FUN_004a6ad4();
              iVar6 = (int)*(uint *)(param_1 + 8) >> 1;
              if (iVar6 < 0) {
                iVar6 = iVar6 + (uint)((*(uint *)(param_1 + 8) & 1) != 0);
              }
              local_18 = local_18 + iVar6;
              local_1c = FUN_007dafb8(param_1,local_14,local_18);
              if (-1 < local_1c) {
                *(undefined1 *)(*(int *)(*(int *)(param_1 + 0x4c) + local_1c * 4) + 0x2d) = 1;
              }
              iVar4 = iVar4 + 1;
              local_98 = local_98 + -1;
            } while (local_98 != 0);
          }
          FUN_007e0854(param_1,local_30,1);
          iVar4 = FUN_00406b7c(*(undefined4 *)(param_1 + 0x4c));
          if (-1 < iVar4) {
            local_98 = iVar4 + 1;
            iVar4 = 0;
            do {
              iVar6 = *(int *)(*(int *)(param_1 + 0x4c) + iVar4 * 4);
              if (*(char *)(iVar6 + 0x2d) != '\0') {
                FUN_007db4dc(param_1,iVar6 + 0x5c);
              }
              iVar4 = iVar4 + 1;
              local_98 = local_98 + -1;
            } while (local_98 != 0);
          }
          iVar4 = *(int *)(*(int *)(*(int *)(param_1 + 0x4c) + local_30 * 4) + 0x20);
          iVar6 = *(int *)(*(int *)(*(int *)(param_1 + 0x4c) + local_30 * 4) + 0x20) +
                  *(int *)(*(int *)(*(int *)(param_1 + 0x4c) + local_30 * 4) + 0x1c) + -1;
          if (iVar4 <= iVar6) {
            local_98 = (iVar6 - iVar4) + 1;
            do {
              local_ac = FUN_0089df30(*(undefined4 *)(param_1 + 0x38),iVar4);
              if (*(char *)(*(int *)(local_ac + 0xcc) + 0x1c) == '\0') {
                FUN_004a2144(&local_e4);
                fVar9 = in_ST0;
              }
              else {
                iVar6 = *(int *)(local_ac + 0xcc);
                local_e4 = *(undefined4 *)(iVar6 + 0x10);
                local_e0 = *(undefined4 *)(iVar6 + 0x14);
                local_dc = *(undefined4 *)(iVar6 + 0x18);
                fVar9 = in_ST0;
              }
              local_108 = *(float *)(local_ac + 0xb8);
              local_104 = *(undefined4 *)(local_ac + 0xbc);
              local_100 = *(float *)(local_ac + 0xc0);
              local_64 = local_e4;
              local_68 = local_dc;
              local_14 = FUN_00439fec();
              iVar6 = (int)*(uint *)(param_1 + 4) >> 1;
              if (iVar6 < 0) {
                iVar6 = iVar6 + (uint)((*(uint *)(param_1 + 4) & 1) != 0);
              }
              local_14 = local_14 + iVar6;
              fVar10 = in_ST6;
              local_18 = FUN_00439fec();
              iVar6 = (int)*(uint *)(param_1 + 8) >> 1;
              if (iVar6 < 0) {
                iVar6 = iVar6 + (uint)((*(uint *)(param_1 + 8) & 1) != 0);
              }
              local_18 = local_18 + iVar6;
              local_3c = FUN_007dafb8(param_1,local_14,local_18);
              in_ST0 = fVar9;
              if ((-1 < local_3c) &&
                 (iVar6 = FUN_00406b7c(*(undefined4 *)
                                        (*(int *)(*(int *)(param_1 + 0x4c) + local_3c * 4) + 0x5c)),
                 in_ST0 = fVar9, -1 < iVar6)) {
                if ((-1 < iVar8) && (iVar8 != local_3c)) {
                  local_40 = -1;
                  local_44 = -1;
                }
                if ((((local_40 == -1) && (local_44 == -1)) || (local_44 == 0)) &&
                   (cVar3 = FUN_007db414(param_1,local_8), in_ST0 = fVar9, cVar3 != '\0')) {
                  FUN_007d5a40(*(undefined4 *)(local_ac + 0xcc),&local_e4);
                  in_ST0 = in_ST1;
                  in_ST1 = in_ST2;
                  in_ST2 = in_ST3;
                  in_ST3 = in_ST4;
                  in_ST4 = in_ST5;
                  in_ST5 = in_ST6;
                  FUN_005103e0(&local_e4,&local_108);
                  in_ST6 = in_ST5;
                  if (_DAT_007e34cc < fVar9) {
                    FUN_007d5a40(*(undefined4 *)(local_ac + 0xcc),&local_108);
                  }
                  if ((local_40 == -1) && (local_44 == -1)) {
                    local_40 = 0;
                    local_44 = 0;
                  }
                }
                else {
                  local_b0 = *(int *)(*(int *)(param_1 + 0x4c) + local_3c * 4);
                  if (*(char *)(local_b0 + 0x30) == '\0') {
                    FUN_007db5e4(param_1,local_b0 + 0x5c,*(undefined4 *)(param_1 + 0x20),0);
                    FUN_007db9c8(param_1,local_b0 + 0x5c,local_8);
                    *(undefined1 *)(local_b0 + 0x30) = 1;
                  }
                  FUN_007d5a40(*(undefined4 *)(local_ac + 0xcc),&local_e4);
                  iVar8 = FUN_00406b7c(*(undefined4 *)
                                        (*(int *)(*(int *)(param_1 + 0x4c) + local_3c * 4) + 0x5c));
                  if (-1 < iVar8) {
                    local_b4 = iVar8 + 1;
                    iVar8 = 0;
                    do {
                      if (*(char *)(*(int *)(*(int *)(*(int *)(param_1 + 0x4c) + local_3c * 4) +
                                            0x5c) + 0xc + iVar8 * 0x10) != '\0') {
                        FUN_004a2144(&local_c0);
                        FUN_007d5a40(*(undefined4 *)(local_ac + 0xcc),&local_c0);
                      }
                      iVar8 = iVar8 + 1;
                      local_b4 = local_b4 + -1;
                    } while (local_b4 != 0);
                  }
                  FUN_007d5a40(*(undefined4 *)(local_ac + 0xcc),&local_108);
                  local_77 = 1;
                  local_78 = '\x01';
                  local_79 = '\x01';
                  if (local_44 < 1) {
                    iVar6 = FUN_007d1e20(*(undefined4 *)(local_ac + 0xcc));
                    iVar8 = iVar6 + -2;
                    if (-1 < iVar6 + -2) {
                      do {
                        local_1c = iVar8;
                        iVar8 = FUN_007d5a2c(*(undefined4 *)(local_ac + 0xcc),local_1c);
                        local_c0 = *(float *)(iVar8 + 4);
                        local_bc = *(undefined4 *)(iVar8 + 8);
                        local_b8 = *(float *)(iVar8 + 0xc);
                        cVar3 = FUN_007db414(param_1,local_8);
                        if (cVar3 == '\0') {
                          local_76 = 0;
                          break;
                        }
                        local_1c = local_1c + -1;
                        iVar8 = local_1c;
                      } while (local_1c != -1);
                    }
                    iVar8 = local_1c + 1;
                    if (local_44 < 0) {
                      local_44 = iVar8;
                    }
                  }
                  else {
                    local_1c = FUN_007d1e20(*(undefined4 *)(local_ac + 0xcc));
                    local_1c = local_1c + -1;
                    iVar6 = FUN_007d1e20(*(undefined4 *)(local_ac + 0xcc));
                    iVar8 = local_1c;
                    if (local_44 < iVar6) {
                      iVar8 = FUN_007d5a2c(*(undefined4 *)(local_ac + 0xcc),local_44);
                      local_c0 = *(float *)(iVar8 + 4);
                      local_bc = *(undefined4 *)(iVar8 + 8);
                      local_b8 = *(float *)(iVar8 + 0xc);
                      cVar3 = FUN_007db414(param_1,local_8);
                      if (cVar3 == '\0') {
                        local_1c = FUN_007d1e20(*(undefined4 *)(local_ac + 0xcc));
                        local_1c = local_1c + -1;
                        iVar7 = local_44 + 1;
                        iVar6 = FUN_007d1e20(*(undefined4 *)(local_ac + 0xcc));
                        iVar8 = local_1c;
                        if (iVar7 <= iVar6 + -2) {
                          local_b4 = ((iVar6 + -2) - iVar7) + 1;
                          do {
                            iVar8 = FUN_007d5a2c(*(undefined4 *)(local_ac + 0xcc),iVar7);
                            local_c0 = *(float *)(iVar8 + 4);
                            local_bc = *(undefined4 *)(iVar8 + 8);
                            local_b8 = *(float *)(iVar8 + 0xc);
                            cVar3 = FUN_007db414(param_1,local_8);
                            iVar8 = iVar7;
                            if (cVar3 != '\0') break;
                            iVar7 = iVar7 + 1;
                            local_b4 = local_b4 + -1;
                            iVar8 = local_1c;
                          } while (local_b4 != 0);
                        }
                      }
                      else {
                        local_1c = 1;
                        iVar6 = local_44 + -1;
                        iVar8 = local_1c;
                        if (0 < iVar6) {
                          do {
                            iVar8 = FUN_007d5a2c(*(undefined4 *)(local_ac + 0xcc),iVar6);
                            local_c0 = *(float *)(iVar8 + 4);
                            local_bc = *(undefined4 *)(iVar8 + 8);
                            local_b8 = *(float *)(iVar8 + 0xc);
                            cVar3 = FUN_007db414(param_1,local_8);
                            if (cVar3 == '\0') {
                              iVar8 = iVar6 + 1;
                              break;
                            }
                            iVar6 = iVar6 + -1;
                            iVar8 = local_1c;
                          } while (iVar6 != 0);
                        }
                      }
                    }
                  }
                  local_1c = iVar8;
                  iVar8 = FUN_007d1e20(*(undefined4 *)(local_ac + 0xcc));
                  if (local_1c < iVar8 + -1) {
                    iVar8 = FUN_007d1e20(*(undefined4 *)(local_ac + 0xcc));
                    iVar8 = iVar8 + -2;
                    iVar6 = (local_1c + 1) - iVar8;
                    if (iVar6 == 0 || local_1c + 1 < iVar8) {
                      local_b4 = iVar6 + -1;
                      do {
                        FUN_007d5a8c(*(undefined4 *)(local_ac + 0xcc),iVar8);
                        iVar8 = iVar8 + -1;
                        local_b4 = local_b4 + 1;
                      } while (local_b4 != 0);
                      local_b4 = 0;
                    }
                  }
                  else if (local_79 != '\0') {
                    local_4c = FUN_00406b7c(*(undefined4 *)
                                             (*(int *)(*(int *)(param_1 + 0x4c) + local_3c * 4) +
                                             0x5c));
                    local_54 = FUN_007d1e20(*(undefined4 *)(local_ac + 0xcc));
                    local_1c = -1;
                    local_58 = -1;
                    iVar8 = local_50;
                    if (2 < local_54) {
                      iVar8 = FUN_007d5a2c(*(undefined4 *)(local_ac + 0xcc),local_54 + -3);
                      local_c0 = *(float *)(iVar8 + 4);
                      local_bc = *(undefined4 *)(iVar8 + 8);
                      local_b8 = *(float *)(iVar8 + 0xc);
                      local_28 = FUN_004a6ad4();
                      iVar8 = (int)*(uint *)(param_1 + 4) >> 1;
                      if (iVar8 < 0) {
                        iVar8 = iVar8 + (uint)((*(uint *)(param_1 + 4) & 1) != 0);
                      }
                      local_28 = local_28 + iVar8;
                      fVar10 = in_ST6;
                      local_2c = FUN_004a6ad4();
                      iVar8 = (int)*(uint *)(param_1 + 8) >> 1;
                      if (iVar8 < 0) {
                        iVar8 = iVar8 + (uint)((*(uint *)(param_1 + 8) & 1) != 0);
                      }
                      local_2c = local_2c + iVar8;
                      iVar8 = FUN_007dafb8(param_1,local_28,local_2c);
                      if (iVar8 == local_30) {
                        local_50 = -1;
                        local_58 = local_54 + -2;
                        iVar6 = FUN_00406b7c(*(undefined4 *)
                                              (*(int *)(*(int *)(param_1 + 0x4c) + local_3c * 4) +
                                              0x5c));
                        iVar6 = iVar6 + -1;
                        iVar8 = local_50;
                        if (-1 < iVar6) {
                          do {
                            if (*(char *)(*(int *)(*(int *)(*(int *)(param_1 + 0x4c) + local_3c * 4)
                                                  + 0x5c) + 0xc + iVar6 * 0x10) != '\0') {
                              local_58 = local_58 + -1;
                              local_28 = FUN_004a6ad4();
                              iVar8 = (int)*(uint *)(param_1 + 4) >> 1;
                              if (iVar8 < 0) {
                                iVar8 = iVar8 + (uint)((*(uint *)(param_1 + 4) & 1) != 0);
                              }
                              local_28 = local_28 + iVar8;
                              fVar10 = in_ST6;
                              local_2c = FUN_004a6ad4();
                              iVar8 = (int)*(uint *)(param_1 + 8) >> 1;
                              if (iVar8 < 0) {
                                iVar8 = iVar8 + (uint)((*(uint *)(param_1 + 8) & 1) != 0);
                              }
                              local_2c = local_2c + iVar8;
                              iVar7 = FUN_007dafb8(param_1,local_28,local_2c);
                              iVar8 = iVar6;
                              if (iVar7 != local_30) break;
                            }
                            iVar6 = iVar6 + -1;
                            iVar8 = local_50;
                          } while (iVar6 != -1);
                        }
                      }
                      else {
                        local_58 = local_54 + -3;
                        iVar6 = FUN_00406b7c(*(undefined4 *)
                                              (*(int *)(*(int *)(param_1 + 0x4c) + local_3c * 4) +
                                              0x5c));
                        iVar6 = iVar6 + -1;
                        iVar8 = local_1c;
                        if (-1 < iVar6) {
                          do {
                            if (((*(char *)(*(int *)(*(int *)(*(int *)(param_1 + 0x4c) +
                                                             local_3c * 4) + 0x5c) + 0xc +
                                           iVar6 * 0x10) != '\0') &&
                                (fVar10 = in_ST6,
                                *(float *)(*(int *)(*(int *)(*(int *)(param_1 + 0x4c) + local_3c * 4
                                                            ) + 0x5c) + iVar6 * 0x10) == local_c0))
                               && (iVar8 = iVar6,
                                  *(float *)(*(int *)(*(int *)(*(int *)(param_1 + 0x4c) +
                                                              local_3c * 4) + 0x5c) + 4 +
                                            iVar6 * 0x10) == local_b8)) break;
                            iVar6 = iVar6 + -1;
                            iVar8 = local_1c;
                          } while (iVar6 != -1);
                        }
                        local_1c = iVar8;
                        local_50 = -1;
                        iVar6 = local_4c + -2;
                        iVar8 = local_50;
                        if (local_1c - iVar6 == 0 || local_1c < iVar6) {
                          local_b4 = (local_1c - iVar6) + -1;
                          do {
                            FUN_004a2144(&local_c0);
                            cVar3 = FUN_007db414(param_1,local_8);
                            iVar8 = iVar6;
                            if (cVar3 != '\0') break;
                            iVar6 = iVar6 + -1;
                            local_b4 = local_b4 + 1;
                            iVar8 = local_50;
                          } while (local_b4 != 0);
                        }
                      }
                    }
                    local_50 = iVar8;
                    if ((local_50 < 0) || (cVar3 = FUN_007db414(param_1,local_8), cVar3 == '\0')) {
                      local_64 = *(undefined4 *)(local_ac + 0xb8);
                      local_68 = *(undefined4 *)(local_ac + 0xc0);
                      iVar8 = FUN_007d5a2c(*(undefined4 *)(local_ac + 0xcc),local_54 + -2);
                      local_6c = *(undefined4 *)(iVar8 + 4);
                      iVar8 = FUN_007d5a2c(*(undefined4 *)(local_ac + 0xcc),local_54 + -2);
                      local_70 = *(undefined4 *)(iVar8 + 0xc);
                      cVar3 = FUN_007db414(param_1,*(undefined4 *)(param_1 + 0x20));
                      if (cVar3 == '\0') {
                        local_28 = FUN_004a6ad4();
                        iVar8 = (int)*(uint *)(param_1 + 4) >> 1;
                        if (iVar8 < 0) {
                          iVar8 = iVar8 + (uint)((*(uint *)(param_1 + 4) & 1) != 0);
                        }
                        local_28 = local_28 + iVar8;
                        fVar10 = in_ST6;
                        local_2c = FUN_004a6ad4();
                        iVar8 = (int)*(uint *)(param_1 + 8) >> 1;
                        if (iVar8 < 0) {
                          iVar8 = iVar8 + (uint)((*(uint *)(param_1 + 8) & 1) != 0);
                        }
                        local_2c = local_2c + iVar8;
                        FUN_007e028c(param_1,local_28,local_2c,
                                     *(int *)(*(int *)(param_1 + 0x4c) + local_30 * 4) + 0x60,
                                     (short)local_30);
                        local_4c = FUN_007d1e20(*(undefined4 *)(local_ac + 0xcc));
                        local_20 = local_4c + -2;
                        if (2 < local_4c) {
                          iVar8 = FUN_007d5a2c(*(undefined4 *)(local_ac + 0xcc),local_4c + -3);
                          local_c0 = *(float *)(iVar8 + 4);
                          local_bc = *(undefined4 *)(iVar8 + 8);
                          local_b8 = *(float *)(iVar8 + 0xc);
                          iVar8 = FUN_00406b7c(*(undefined4 *)
                                                (*(int *)(*(int *)(param_1 + 0x4c) + local_30 * 4) +
                                                0x60));
                          if (-1 < iVar8) {
                            local_b4 = iVar8 + 1;
                            do {
                              FUN_004a2144(&local_cc);
                              FUN_007d5a50(*(undefined4 *)(local_ac + 0xcc),local_4c + -1,&local_cc)
                              ;
                              cVar3 = FUN_007db414(param_1,local_8);
                              if (cVar3 != '\0') {
                                FUN_007d5a8c(*(undefined4 *)(local_ac + 0xcc),local_4c + -2);
                                break;
                              }
                              local_b4 = local_b4 + -1;
                            } while (local_b4 != 0);
                          }
                        }
                        local_24 = FUN_007d1e20(*(undefined4 *)(local_ac + 0xcc));
                      }
                      else {
                        local_20 = FUN_007d1e20(*(undefined4 *)(local_ac + 0xcc));
                        local_20 = local_20 + -2;
                        local_24 = FUN_007d1e20(*(undefined4 *)(local_ac + 0xcc));
                      }
                      local_24 = local_24 + -1;
                      iVar8 = FUN_007d5a2c(*(undefined4 *)(local_ac + 0xcc),local_20);
                      FUN_007d9374(*(undefined4 *)(param_1 + 0x14),iVar8 + 4,&local_81);
                      while ((0 < local_20 &&
                             (cVar3 = FUN_0084a7d8(*(undefined4 *)(*(int *)(param_1 + 0x14) + 0x54),
                                                   local_81,local_7d), cVar3 == '\0'))) {
                        local_20 = local_20 + -1;
                        iVar8 = FUN_007d5a2c(*(undefined4 *)(local_ac + 0xcc),local_20);
                        FUN_007d9374(*(undefined4 *)(param_1 + 0x14),iVar8 + 4,&local_81);
                      }
                      FUN_00406d50(*(int *)(*(int *)(param_1 + 0x4c) + local_30 * 4) + 0x60,
                                   &DAT_007d9d04,1,(short)((local_24 - local_20) + 1));
                      if (local_20 <= local_24) {
                        local_b4 = (local_24 - local_20) + 1;
                        iVar8 = local_20;
                        do {
                          iVar6 = FUN_007d5a2c(*(undefined4 *)(local_ac + 0xcc),local_20);
                          *(undefined4 *)
                           (*(int *)(*(int *)(*(int *)(param_1 + 0x4c) + local_30 * 4) + 0x60) +
                           (iVar8 - local_20) * 0x10) = *(undefined4 *)(iVar6 + 4);
                          iVar6 = FUN_007d5a2c(*(undefined4 *)(local_ac + 0xcc),local_20);
                          *(undefined4 *)
                           (*(int *)(*(int *)(*(int *)(param_1 + 0x4c) + local_30 * 4) + 0x60) + 4 +
                           (iVar8 - local_20) * 0x10) = *(undefined4 *)(iVar6 + 0xc);
                          *(undefined1 *)
                           (*(int *)(*(int *)(*(int *)(param_1 + 0x4c) + local_30 * 4) + 0x60) + 0xc
                           + (iVar8 - local_20) * 0x10) = 1;
                          FUN_007d5a8c(*(undefined4 *)(local_ac + 0xcc),local_20);
                          iVar8 = iVar8 + 1;
                          local_b4 = local_b4 + -1;
                        } while (local_b4 != 0);
                      }
                      FUN_007db9c8(param_1,*(int *)(*(int *)(param_1 + 0x4c) + local_30 * 4) + 0x60,
                                   local_8);
                      iVar8 = FUN_00406b7c(*(undefined4 *)
                                            (*(int *)(*(int *)(param_1 + 0x4c) + local_30 * 4) +
                                            0x60));
                      if (-1 < iVar8) {
                        local_b4 = iVar8 + 1;
                        iVar8 = 0;
                        do {
                          FUN_004a2144(&local_c0);
                          FUN_007d5a50(*(undefined4 *)(local_ac + 0xcc),local_20 + iVar8,&local_c0);
                          iVar8 = iVar8 + 1;
                          local_b4 = local_b4 + -1;
                        } while (local_b4 != 0);
                      }
                    }
                    else {
                      local_20 = local_50;
                      iVar8 = local_50;
                      if (-1 < local_50) {
                        while( true ) {
                          iVar6 = iVar8;
                          iVar8 = FUN_007d5a2c(*(undefined4 *)(local_ac + 0xcc),local_58);
                          if ((*(float *)(iVar8 + 4) ==
                               *(float *)(*(int *)(*(int *)(*(int *)(param_1 + 0x4c) + local_3c * 4)
                                                  + 0x5c) + iVar6 * 0x10)) &&
                             (iVar8 = FUN_007d5a2c(*(undefined4 *)(local_ac + 0xcc),local_58),
                             *(float *)(iVar8 + 0xc) ==
                             *(float *)(*(int *)(*(int *)(*(int *)(param_1 + 0x4c) + local_3c * 4) +
                                                0x5c) + 4 + iVar6 * 0x10))) {
                            local_58 = local_58 + -1;
                          }
                          fVar10 = in_ST6;
                          cVar3 = FUN_007db414(param_1,local_8);
                          if (cVar3 == '\0') break;
                          FUN_007d5a2c(*(undefined4 *)(local_ac + 0xcc),local_58);
                          FUN_007d5a2c(*(undefined4 *)(local_ac + 0xcc),local_58);
                          cVar3 = FUN_007db414(param_1,local_8);
                          if ((cVar3 == '\0') ||
                             (iVar8 = iVar6 + -1, local_20 = iVar6, iVar6 + -1 == -1)) break;
                        }
                      }
                      iVar8 = local_4c + -1;
                      if (local_20 - iVar8 == 0 || local_20 < iVar8) {
                        local_b4 = (local_20 - iVar8) + -1;
                        do {
                          iVar6 = FUN_007d5a2c(*(undefined4 *)(local_ac + 0xcc),local_54 + -3);
                          fVar10 = in_ST6;
                          if ((*(float *)(iVar6 + 4) ==
                               *(float *)(*(int *)(*(int *)(*(int *)(param_1 + 0x4c) + local_3c * 4)
                                                  + 0x5c) + iVar8 * 0x10)) &&
                             (iVar6 = FUN_007d5a2c(*(undefined4 *)(local_ac + 0xcc),local_54 + -3),
                             fVar10 = in_ST6,
                             *(float *)(iVar6 + 0xc) ==
                             *(float *)(*(int *)(*(int *)(*(int *)(param_1 + 0x4c) + local_3c * 4) +
                                                0x5c) + 4 + iVar8 * 0x10))) {
                            FUN_007d5a8c(*(undefined4 *)(local_ac + 0xcc),local_54 + -3);
                            local_54 = FUN_007d1e20(*(undefined4 *)(local_ac + 0xcc));
                          }
                          iVar8 = iVar8 + -1;
                          local_b4 = local_b4 + 1;
                        } while (local_b4 != 0);
                      }
                      local_c0 = *(float *)(*(int *)(*(int *)(*(int *)(param_1 + 0x4c) +
                                                             local_3c * 4) + 0x5c) + local_20 * 0x10
                                           );
                      local_b8 = *(float *)(*(int *)(*(int *)(*(int *)(param_1 + 0x4c) +
                                                             local_3c * 4) + 0x5c) + 4 +
                                           local_20 * 0x10);
                      iVar8 = FUN_007d5a2c(*(undefined4 *)(local_ac + 0xcc),local_54 + -2);
                      *(float *)(iVar8 + 4) = local_c0;
                      *(undefined4 *)(iVar8 + 8) = local_bc;
                      *(float *)(iVar8 + 0xc) = local_b8;
                    }
                  }
                  if (local_40 < 0) {
                    iVar8 = FUN_007d1e20(*(undefined4 *)(local_ac + 0xcc));
                    if (0 < iVar8 + -1) {
                      local_1c = 1;
                      local_b4 = iVar8 + -1;
                      do {
                        iVar8 = FUN_007d5a2c(*(undefined4 *)(local_ac + 0xcc),local_1c);
                        local_c0 = *(float *)(iVar8 + 4);
                        local_bc = *(undefined4 *)(iVar8 + 8);
                        local_b8 = *(float *)(iVar8 + 0xc);
                        cVar3 = FUN_007db414(param_1,local_8);
                        if (cVar3 == '\0') break;
                        local_1c = local_1c + 1;
                        local_b4 = local_b4 + -1;
                      } while (local_b4 != 0);
                    }
                    local_40 = local_1c + -1;
                    iVar8 = local_40;
                  }
                  else {
                    local_1c = 0;
                    iVar8 = FUN_007d1e20(*(undefined4 *)(local_ac + 0xcc));
                    if (local_40 < iVar8) {
                      iVar8 = FUN_007d5a2c(*(undefined4 *)(local_ac + 0xcc),local_40);
                      local_c0 = *(float *)(iVar8 + 4);
                      local_bc = *(undefined4 *)(iVar8 + 8);
                      local_b8 = *(float *)(iVar8 + 0xc);
                    }
                    else {
                      iVar8 = FUN_007d1e20(*(undefined4 *)(local_ac + 0xcc));
                      iVar8 = FUN_007d5a2c(*(undefined4 *)(local_ac + 0xcc),iVar8 + -1);
                      local_c0 = *(float *)(iVar8 + 4);
                      local_bc = *(undefined4 *)(iVar8 + 8);
                      local_b8 = *(float *)(iVar8 + 0xc);
                    }
                    cVar3 = FUN_007db414(param_1,local_8);
                    if (cVar3 == '\0') {
                      iVar6 = local_40 + -1;
                      iVar8 = local_1c;
                      if (0 < iVar6) {
                        do {
                          iVar8 = FUN_007d1e20(*(undefined4 *)(local_ac + 0xcc));
                          if (iVar6 < iVar8) {
                            iVar8 = FUN_007d5a2c(*(undefined4 *)(local_ac + 0xcc),iVar6);
                            local_c0 = *(float *)(iVar8 + 4);
                            local_bc = *(undefined4 *)(iVar8 + 8);
                            local_b8 = *(float *)(iVar8 + 0xc);
                            cVar3 = FUN_007db414(param_1,local_8);
                            iVar8 = iVar6;
                            if (cVar3 != '\0') break;
                          }
                          iVar6 = iVar6 + -1;
                          iVar8 = local_1c;
                        } while (iVar6 != 0);
                      }
                    }
                    else {
                      iVar8 = FUN_007d1e20(*(undefined4 *)(local_ac + 0xcc));
                      if (local_40 < iVar8) {
                        local_1c = local_40;
                      }
                      else {
                        local_1c = FUN_007d1e20(*(undefined4 *)(local_ac + 0xcc));
                        local_1c = local_1c + -1;
                      }
                      iVar7 = local_40 + 1;
                      iVar6 = FUN_007d1e20(*(undefined4 *)(local_ac + 0xcc));
                      iVar8 = local_1c;
                      if (iVar7 <= iVar6 + -1) {
                        local_b4 = ((iVar6 + -1) - iVar7) + 1;
                        do {
                          iVar8 = FUN_007d5a2c(*(undefined4 *)(local_ac + 0xcc),iVar7);
                          local_c0 = *(float *)(iVar8 + 4);
                          local_bc = *(undefined4 *)(iVar8 + 8);
                          local_b8 = *(float *)(iVar8 + 0xc);
                          cVar3 = FUN_007db414(param_1,local_8);
                          if (cVar3 == '\0') {
                            iVar8 = iVar7 + -1;
                            break;
                          }
                          iVar7 = iVar7 + 1;
                          local_b4 = local_b4 + -1;
                          iVar8 = local_1c;
                        } while (local_b4 != 0);
                      }
                    }
                  }
                  local_1c = iVar8;
                  if (local_1c < 1) {
                    if (local_78 != '\0') {
                      local_1c = -1;
                      local_58 = -1;
                      local_50 = -1;
                      iVar6 = FUN_007d1e20(*(undefined4 *)(local_ac + 0xcc));
                      iVar8 = local_50;
                      if (2 < iVar6) {
                        iVar8 = FUN_007d5a2c(*(undefined4 *)(local_ac + 0xcc),2);
                        local_c0 = *(float *)(iVar8 + 4);
                        local_bc = *(undefined4 *)(iVar8 + 8);
                        local_b8 = *(float *)(iVar8 + 0xc);
                        local_28 = FUN_004a6ad4();
                        iVar8 = (int)*(uint *)(param_1 + 4) >> 1;
                        if (iVar8 < 0) {
                          iVar8 = iVar8 + (uint)((*(uint *)(param_1 + 4) & 1) != 0);
                        }
                        local_28 = local_28 + iVar8;
                        fVar10 = in_ST6;
                        local_2c = FUN_004a6ad4();
                        iVar8 = (int)*(uint *)(param_1 + 8) >> 1;
                        if (iVar8 < 0) {
                          iVar8 = iVar8 + (uint)((*(uint *)(param_1 + 8) & 1) != 0);
                        }
                        local_2c = local_2c + iVar8;
                        iVar8 = FUN_007dafb8(param_1,local_28,local_2c);
                        if (iVar8 == local_3c) {
                          local_58 = 1;
                          iVar6 = FUN_00406b7c(*(undefined4 *)
                                                (*(int *)(*(int *)(param_1 + 0x4c) + local_3c * 4) +
                                                0x5c));
                          iVar8 = local_50;
                          if (0 < iVar6) {
                            iVar7 = 1;
                            local_b4 = iVar6;
                            do {
                              if (*(char *)(*(int *)(*(int *)(*(int *)(param_1 + 0x4c) +
                                                             local_3c * 4) + 0x5c) + 0xc +
                                           iVar7 * 0x10) != '\0') {
                                local_58 = local_58 + 1;
                                local_28 = FUN_004a6ad4();
                                iVar8 = (int)*(uint *)(param_1 + 4) >> 1;
                                if (iVar8 < 0) {
                                  iVar8 = iVar8 + (uint)((*(uint *)(param_1 + 4) & 1) != 0);
                                }
                                local_28 = local_28 + iVar8;
                                fVar10 = in_ST6;
                                local_2c = FUN_004a6ad4();
                                iVar8 = (int)*(uint *)(param_1 + 8) >> 1;
                                if (iVar8 < 0) {
                                  iVar8 = iVar8 + (uint)((*(uint *)(param_1 + 8) & 1) != 0);
                                }
                                local_2c = local_2c + iVar8;
                                iVar6 = FUN_007dafb8(param_1,local_28,local_2c);
                                iVar8 = iVar7;
                                if (iVar6 != local_3c) break;
                              }
                              iVar7 = iVar7 + 1;
                              local_b4 = local_b4 + -1;
                              iVar8 = local_50;
                            } while (local_b4 != 0);
                          }
                        }
                        else {
                          local_58 = 2;
                          iVar6 = FUN_00406b7c(*(undefined4 *)
                                                (*(int *)(*(int *)(param_1 + 0x4c) + local_3c * 4) +
                                                0x5c));
                          iVar8 = local_1c;
                          if (0 < iVar6) {
                            iVar7 = 1;
                            local_b4 = iVar6;
                            do {
                              if (((*(char *)(*(int *)(*(int *)(*(int *)(param_1 + 0x4c) +
                                                               local_3c * 4) + 0x5c) + 0xc +
                                             iVar7 * 0x10) != '\0') &&
                                  (fVar10 = in_ST6,
                                  *(float *)(*(int *)(*(int *)(*(int *)(param_1 + 0x4c) +
                                                              local_3c * 4) + 0x5c) + iVar7 * 0x10)
                                  == local_c0)) &&
                                 (iVar8 = iVar7,
                                 *(float *)(*(int *)(*(int *)(*(int *)(param_1 + 0x4c) +
                                                             local_3c * 4) + 0x5c) + 4 +
                                           iVar7 * 0x10) == local_b8)) break;
                              iVar7 = iVar7 + 1;
                              local_b4 = local_b4 + -1;
                              iVar8 = local_1c;
                            } while (local_b4 != 0);
                          }
                          local_1c = iVar8;
                          iVar8 = local_50;
                          if (0 < local_1c) {
                            local_b4 = local_1c;
                            iVar6 = 1;
                            do {
                              FUN_004a2144(&local_c0);
                              cVar3 = FUN_007db414(param_1,local_8);
                              iVar8 = iVar6;
                              if (cVar3 != '\0') break;
                              iVar6 = iVar6 + 1;
                              local_b4 = local_b4 + -1;
                              iVar8 = local_50;
                            } while (local_b4 != 0);
                          }
                        }
                      }
                      local_50 = iVar8;
                      if ((local_50 < 0) ||
                         (cVar3 = FUN_007db414(param_1,local_8), iVar8 = local_50, cVar3 == '\0')) {
                        local_64 = local_e4;
                        local_68 = local_dc;
                        iVar8 = FUN_007d5a2c(*(undefined4 *)(local_ac + 0xcc),1);
                        local_6c = *(undefined4 *)(iVar8 + 4);
                        iVar8 = FUN_007d5a2c(*(undefined4 *)(local_ac + 0xcc),1);
                        local_70 = *(undefined4 *)(iVar8 + 0xc);
                        cVar3 = FUN_007db414(param_1,*(undefined4 *)(param_1 + 0x20));
                        if (cVar3 == '\0') {
                          local_28 = FUN_004a6ad4();
                          iVar8 = (int)*(uint *)(param_1 + 4) >> 1;
                          if (iVar8 < 0) {
                            iVar8 = iVar8 + (uint)((*(uint *)(param_1 + 4) & 1) != 0);
                          }
                          local_28 = local_28 + iVar8;
                          fVar10 = in_ST6;
                          local_2c = FUN_004a6ad4();
                          iVar8 = (int)*(uint *)(param_1 + 8) >> 1;
                          if (iVar8 < 0) {
                            iVar8 = iVar8 + (uint)((*(uint *)(param_1 + 8) & 1) != 0);
                          }
                          local_2c = local_2c + iVar8;
                          FUN_007e028c(param_1,local_28,local_2c,
                                       *(int *)(*(int *)(param_1 + 0x4c) + local_3c * 4) + 0x60,
                                       (short)local_3c);
                          local_4c = FUN_007d1e20(*(undefined4 *)(local_ac + 0xcc));
                          local_20 = 0;
                          if (2 < local_4c) {
                            iVar8 = FUN_007d5a2c(*(undefined4 *)(local_ac + 0xcc),2);
                            local_c0 = *(float *)(iVar8 + 4);
                            local_bc = *(undefined4 *)(iVar8 + 8);
                            local_b8 = *(float *)(iVar8 + 0xc);
                            iVar8 = FUN_00406b7c(*(undefined4 *)
                                                  (*(int *)(*(int *)(param_1 + 0x4c) + local_3c * 4)
                                                  + 0x60));
                            if (-1 < iVar8) {
                              local_b4 = iVar8 + 1;
                              iVar8 = 0;
                              do {
                                FUN_004a2144(&local_cc);
                                FUN_007d5a50(*(undefined4 *)(local_ac + 0xcc),iVar8 + 1,&local_cc);
                                cVar3 = FUN_007db414(param_1,local_8);
                                if (cVar3 != '\0') {
                                  FUN_007d5a8c(*(undefined4 *)(local_ac + 0xcc),iVar8 + 2);
                                  break;
                                }
                                iVar8 = iVar8 + 1;
                                local_b4 = local_b4 + -1;
                              } while (local_b4 != 0);
                            }
                          }
                          iVar8 = FUN_007d1e20(*(undefined4 *)(local_ac + 0xcc));
                          local_24 = (iVar8 + 1) - local_4c;
                        }
                        else {
                          local_20 = 0;
                          local_24 = 1;
                        }
                        iVar8 = FUN_007d5a2c(*(undefined4 *)(local_ac + 0xcc),local_24);
                        FUN_007d9374(*(undefined4 *)(param_1 + 0x14),iVar8 + 4,&local_81);
                        while ((iVar8 = FUN_007d1e20(*(undefined4 *)(local_ac + 0xcc)),
                               local_24 < iVar8 + -1 &&
                               (cVar3 = FUN_0084a7d8(*(undefined4 *)
                                                      (*(int *)(param_1 + 0x14) + 0x54),local_81,
                                                     local_7d), cVar3 == '\0'))) {
                          local_24 = local_24 + 1;
                          iVar8 = FUN_007d5a2c(*(undefined4 *)(local_ac + 0xcc),local_24);
                          FUN_007d9374(*(undefined4 *)(param_1 + 0x14),iVar8 + 4,&local_81);
                        }
                        FUN_00406d50(*(int *)(*(int *)(param_1 + 0x4c) + local_30 * 4) + 0x60,
                                     &DAT_007d9d04,1,(short)((local_24 - local_20) + 1));
                        if (local_20 <= local_24) {
                          local_b4 = (local_24 - local_20) + 1;
                          iVar8 = local_20;
                          do {
                            iVar6 = FUN_007d5a2c(*(undefined4 *)(local_ac + 0xcc),local_20);
                            *(undefined4 *)
                             (*(int *)(*(int *)(*(int *)(param_1 + 0x4c) + local_30 * 4) + 0x60) +
                             (iVar8 - local_20) * 0x10) = *(undefined4 *)(iVar6 + 4);
                            iVar6 = FUN_007d5a2c(*(undefined4 *)(local_ac + 0xcc),local_20);
                            *(undefined4 *)
                             (*(int *)(*(int *)(*(int *)(param_1 + 0x4c) + local_30 * 4) + 0x60) + 4
                             + (iVar8 - local_20) * 0x10) = *(undefined4 *)(iVar6 + 0xc);
                            *(undefined1 *)
                             (*(int *)(*(int *)(*(int *)(param_1 + 0x4c) + local_30 * 4) + 0x60) +
                              0xc + (iVar8 - local_20) * 0x10) = 1;
                            FUN_007d5a8c(*(undefined4 *)(local_ac + 0xcc),local_20);
                            iVar8 = iVar8 + 1;
                            local_b4 = local_b4 + -1;
                          } while (local_b4 != 0);
                        }
                        FUN_007db9c8(param_1,*(int *)(*(int *)(param_1 + 0x4c) + local_30 * 4) +
                                             0x60,local_8);
                        iVar8 = FUN_00406b7c(*(undefined4 *)
                                              (*(int *)(*(int *)(param_1 + 0x4c) + local_30 * 4) +
                                              0x60));
                        if (-1 < iVar8) {
                          local_b4 = iVar8 + 1;
                          iVar8 = 0;
                          do {
                            FUN_004a2144(&local_e4);
                            FUN_007d5a50(*(undefined4 *)(local_ac + 0xcc),local_20 + iVar8,&local_e4
                                        );
                            iVar8 = iVar8 + 1;
                            local_b4 = local_b4 + -1;
                          } while (local_b4 != 0);
                        }
                        iVar8 = FUN_007d5a2c(*(undefined4 *)(local_ac + 0xcc),0);
                        FUN_007d9374(*(undefined4 *)(param_1 + 0x14),iVar8 + 4,&local_81);
                        uVar5 = FUN_007db0c0(param_1);
                        local_75 = FUN_0084a7d8(uVar5,local_81,local_7d);
                        local_10 = 0;
                        fVar9 = in_ST0;
                        while ((in_ST0 = fVar9, local_75 == '\0' &&
                               (iVar8 = FUN_007d1e20(*(undefined4 *)(local_ac + 0xcc)),
                               in_ST0 = fVar9, local_20 < iVar8 + -1))) {
                          iVar8 = FUN_007d5a2c(*(undefined4 *)(local_ac + 0xcc),local_10);
                          local_cc = *(undefined4 *)(iVar8 + 4);
                          local_c8 = *(undefined4 *)(iVar8 + 8);
                          local_c4 = *(undefined4 *)(iVar8 + 0xc);
                          iVar8 = FUN_007d5a2c(*(undefined4 *)(local_ac + 0xcc),local_10 + 1);
                          local_d8 = *(undefined4 *)(iVar8 + 4);
                          local_d4 = *(undefined4 *)(iVar8 + 8);
                          local_d0 = *(undefined4 *)(iVar8 + 0xc);
                          local_75 = FUN_007db468(param_1,local_8,local_f0,local_f4,local_fc,
                                                  local_e8,local_d0,local_d8,local_c4,
                                                  (short)local_cc);
                          in_ST0 = in_ST1;
                          in_ST1 = in_ST2;
                          in_ST2 = in_ST3;
                          in_ST3 = in_ST4;
                          in_ST4 = in_ST5;
                          in_ST5 = in_ST6;
                          in_ST6 = fVar10;
                          FUN_004a3910(local_fc,&local_cc);
                          if ((float10)0.0 < fVar9) break;
                          local_10 = local_10 + 1;
                          fVar9 = in_ST0;
                          fVar10 = in_ST6;
                        }
                        if (0 < local_10) {
                          iVar8 = local_10;
                          if (0 < local_10) {
                            do {
                              FUN_007d5a8c(*(undefined4 *)(local_ac + 0xcc),iVar8);
                              iVar8 = iVar8 + -1;
                            } while (iVar8 != 0);
                          }
                          FUN_007d5a50(*(undefined4 *)(local_ac + 0xcc),1,local_fc);
                        }
                      }
                      else {
                        local_20 = local_50;
                        iVar6 = FUN_00406b7c(*(undefined4 *)
                                              (*(int *)(*(int *)(param_1 + 0x4c) + local_3c * 4) +
                                              0x5c));
                        if (iVar8 <= iVar6) {
                          local_b4 = (iVar6 - iVar8) + 1;
                          do {
                            iVar6 = iVar8;
                            iVar8 = FUN_007d5a2c(*(undefined4 *)(local_ac + 0xcc),local_58);
                            if ((*(float *)(iVar8 + 4) ==
                                 *(float *)(*(int *)(*(int *)(*(int *)(param_1 + 0x4c) +
                                                             local_3c * 4) + 0x5c) + iVar6 * 0x10))
                               && (iVar8 = FUN_007d5a2c(*(undefined4 *)(local_ac + 0xcc),local_58),
                                  *(float *)(iVar8 + 0xc) ==
                                  *(float *)(*(int *)(*(int *)(*(int *)(param_1 + 0x4c) +
                                                              local_3c * 4) + 0x5c) + 4 +
                                            iVar6 * 0x10))) {
                              local_58 = local_58 + 1;
                            }
                            cVar3 = FUN_007db414(param_1,local_8);
                            if (cVar3 == '\0') break;
                            FUN_007d5a2c(*(undefined4 *)(local_ac + 0xcc),local_58);
                            FUN_007d5a2c(*(undefined4 *)(local_ac + 0xcc),local_58);
                            cVar3 = FUN_007db414(param_1,local_8);
                            if (cVar3 == '\0') break;
                            local_b4 = local_b4 + -1;
                            iVar8 = iVar6 + 1;
                            local_20 = iVar6;
                          } while (local_b4 != 0);
                        }
                        if (0 < local_20) {
                          local_b4 = local_20;
                          iVar8 = 1;
                          do {
                            iVar6 = FUN_007d5a2c(*(undefined4 *)(local_ac + 0xcc),2);
                            if ((*(float *)(iVar6 + 4) ==
                                 *(float *)(*(int *)(*(int *)(*(int *)(param_1 + 0x4c) +
                                                             local_3c * 4) + 0x5c) + iVar8 * 0x10))
                               && (iVar6 = FUN_007d5a2c(*(undefined4 *)(local_ac + 0xcc),2),
                                  *(float *)(iVar6 + 0xc) ==
                                  *(float *)(*(int *)(*(int *)(*(int *)(param_1 + 0x4c) +
                                                              local_3c * 4) + 0x5c) + 4 +
                                            iVar8 * 0x10))) {
                              FUN_007d5a8c(*(undefined4 *)(local_ac + 0xcc),2);
                            }
                            iVar8 = iVar8 + 1;
                            local_b4 = local_b4 + -1;
                          } while (local_b4 != 0);
                        }
                        local_c0 = *(float *)(*(int *)(*(int *)(*(int *)(param_1 + 0x4c) +
                                                               local_3c * 4) + 0x5c) +
                                             local_20 * 0x10);
                        local_b8 = *(float *)(*(int *)(*(int *)(*(int *)(param_1 + 0x4c) +
                                                               local_3c * 4) + 0x5c) + 4 +
                                             local_20 * 0x10);
                        iVar8 = FUN_007d5a2c(*(undefined4 *)(local_ac + 0xcc),1);
                        *(float *)(iVar8 + 4) = local_c0;
                        *(undefined4 *)(iVar8 + 8) = local_bc;
                        *(float *)(iVar8 + 0xc) = local_b8;
                      }
                      if (local_40 == 0) {
                        local_40 = -1;
                      }
                    }
                  }
                  else {
                    iVar8 = local_1c + -1;
                    if (0 < iVar8) {
                      do {
                        FUN_007d5a8c(*(undefined4 *)(local_ac + 0xcc),iVar8);
                        iVar8 = iVar8 + -1;
                      } while (iVar8 != 0);
                    }
                  }
                }
                iVar8 = FUN_007dafb8(param_1,local_14,local_18);
              }
              iVar6 = FUN_0089df30(*(undefined4 *)(param_1 + 0x38),iVar4);
              FUN_007d1d34(*(undefined4 *)(iVar6 + 0xcc),0xffffffff);
              iVar4 = iVar4 + 1;
              local_98 = local_98 + -1;
            } while (local_98 != 0);
          }
        }
        local_30 = local_30 + 1;
        local_88 = local_88 + -1;
      } while (local_88 != 0);
    }
    iVar4 = FUN_007db0c0(param_1);
    *(undefined4 *)(iVar4 + 0x14) = local_48;
    FUN_007e38c4(param_1);
  }
  return;
}

