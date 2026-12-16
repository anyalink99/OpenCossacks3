// addr:     007df9d0
// name:     FUN_007df9d0
// signature: (none)
// body_size: 1089
// callers:   FUN_007dfe14
// callees:   FUN_004a6d10, FUN_004a6d18, FUN_0050fba0, FUN_007db0c0, FUN_007df160, FUN_0084a7d8
// ----------------------------------------------------------------------


undefined1 FUN_007df9d0(int param_1,int param_2,int param_3,int *param_4,int *param_5,int param_6)

{
  bool bVar1;
  char cVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  undefined4 uVar7;
  uint uVar8;
  uint uVar9;
  int iVar10;
  int local_44;
  int local_34;
  int local_30;
  int local_2c;
  int local_28;
  int local_24;
  int local_20;
  int local_1c;
  int local_18;
  undefined1 local_11;
  
  cVar2 = FUN_0050fba0(param_1,0,*(int *)(*(int *)(param_6 + -0xc) + 4) + -1);
  if ((cVar2 == '\0') ||
     (cVar2 = FUN_0050fba0(param_2,0,*(int *)(*(int *)(param_6 + -0xc) + 8) + -1), cVar2 == '\0')) {
    local_11 = 0;
    *param_5 = local_20;
    *param_4 = local_24;
  }
  else {
    local_28 = -1;
    local_2c = -1;
    *param_5 = -1;
    *param_4 = -1;
    local_1c = 0;
    local_11 = 1;
    local_24 = param_2;
    local_20 = param_1;
    while (*(int *)(*(int *)(*(int *)(*(int *)(param_6 + -0xc) + 0x50) + local_20 * 4) + 4 +
                   local_24 * 8) < 0) {
      *(int *)(*(int *)(*(int *)(*(int *)(param_6 + -0xc) + 0x50) + local_20 * 4) + 4 + local_24 * 8
              ) = local_1c;
      *(int *)(*(int *)(*(int *)(*(int *)(param_6 + -0xc) + 0x50) + local_20 * 4) + local_24 * 8) =
           param_3;
      local_1c = local_1c + 1;
      bVar1 = false;
      local_30 = -1;
      local_34 = -1;
      local_18 = 0;
      iVar3 = FUN_004a6d18(local_20 + -1,0);
      iVar4 = FUN_004a6d10(local_20 + 1,*(int *)(*(int *)(param_6 + -0xc) + 4) + -1);
      iVar5 = FUN_004a6d18(local_24 + -1,0);
      iVar6 = FUN_004a6d10(local_24 + 1,*(int *)(*(int *)(param_6 + -0xc) + 8) + -1);
      if (iVar3 <= iVar4) {
        local_44 = (iVar4 - iVar3) + 1;
        do {
          if (iVar5 <= iVar6) {
            iVar10 = (iVar6 - iVar5) + 1;
            iVar4 = iVar5;
            do {
              if (((iVar3 != local_20) || (iVar4 != local_24)) &&
                 (uVar8 = iVar3 - local_28 >> 0x1f, uVar9 = iVar4 - local_2c >> 0x1f,
                 1 < (int)(((iVar3 - local_28 ^ uVar8) - uVar8) +
                          ((iVar4 - local_2c ^ uVar9) - uVar9)))) {
                uVar7 = FUN_007db0c0(*(undefined4 *)(param_6 + -0xc));
                cVar2 = FUN_0084a7d8(uVar7,iVar3,iVar4);
                if (((cVar2 != '\0') &&
                    (uVar8 = iVar3 - local_20 >> 0x1f, uVar9 = iVar4 - local_24 >> 0x1f,
                    local_18 <
                    (int)(((iVar3 - local_20 ^ uVar8) - uVar8) +
                         ((iVar4 - local_24 ^ uVar9) - uVar9)))) &&
                   (cVar2 = FUN_007df160(local_20,local_24,iVar3,iVar4), cVar2 != '\0')) {
                  uVar8 = iVar3 - local_20 >> 0x1f;
                  uVar9 = iVar4 - local_24 >> 0x1f;
                  local_18 = ((iVar3 - local_20 ^ uVar8) - uVar8) +
                             ((iVar4 - local_24 ^ uVar9) - uVar9);
                  bVar1 = true;
                  local_34 = iVar4;
                  local_30 = iVar3;
                }
              }
              iVar4 = iVar4 + 1;
              iVar10 = iVar10 + -1;
            } while (iVar10 != 0);
          }
          iVar3 = iVar3 + 1;
          local_44 = local_44 + -1;
        } while (local_44 != 0);
      }
      if (((!bVar1) ||
          (0 < *(int *)(*(int *)(*(int *)(*(int *)(param_6 + -0xc) + 0x50) + local_30 * 4) + 4 +
                       local_34 * 8))) ||
         ((iVar3 = *(int *)(*(int *)(*(int *)(*(int *)(param_6 + -0xc) + 0x50) + local_30 * 4) +
                           local_34 * 8), -1 < iVar3 && (iVar3 != param_3)))) {
        cVar2 = FUN_0050fba0(param_1,1,*(int *)(*(int *)(param_6 + -0xc) + 4) + -2);
        if ((cVar2 == '\0') ||
           (cVar2 = FUN_0050fba0(param_2,1,*(int *)(*(int *)(param_6 + -0xc) + 8) + -2),
           cVar2 == '\0')) {
          cVar2 = FUN_0050fba0(local_30,1,*(int *)(*(int *)(param_6 + -0xc) + 4) + -2);
          if (cVar2 == '\0') {
            return 1;
          }
          cVar2 = FUN_0050fba0(local_34,1,*(int *)(*(int *)(param_6 + -0xc) + 8) + -2);
          if (cVar2 == '\0') {
            return 1;
          }
        }
        *param_5 = local_20;
        *param_4 = local_24;
        local_1c = *(int *)(*(int *)(*(int *)(*(int *)(param_6 + -0xc) + 0x50) + *param_5 * 4) + 4 +
                           *param_4 * 8);
        *(undefined4 *)
         (*(int *)(*(int *)(*(int *)(param_6 + -0xc) + 0x50) + *param_5 * 4) + *param_4 * 8) =
             0xffffffff;
        *(undefined4 *)
         (*(int *)(*(int *)(*(int *)(param_6 + -0xc) + 0x50) + *param_5 * 4) + 4 + *param_4 * 8) =
             0xffffffff;
        local_20 = *param_5;
        local_24 = *param_4;
        local_1c = local_1c + -1;
        if (local_1c < 0) {
          return 0;
        }
        do {
          iVar3 = FUN_004a6d18(local_20 + -1,0);
          iVar4 = FUN_004a6d10(local_20 + 1,*(int *)(*(int *)(param_6 + -0xc) + 4) + -1);
          iVar5 = FUN_004a6d18(local_24 + -1,0);
          iVar6 = FUN_004a6d10(local_24 + 1,*(int *)(*(int *)(param_6 + -0xc) + 8) + -1);
          if (iVar3 <= iVar4) {
            local_44 = (iVar4 - iVar3) + 1;
            do {
              if (iVar5 <= iVar6) {
                iVar10 = (iVar6 - iVar5) + 1;
                iVar4 = iVar5;
                do {
                  if (*(int *)(*(int *)(*(int *)(*(int *)(param_6 + -0xc) + 0x50) + iVar3 * 4) + 4 +
                              iVar4 * 8) == local_1c) {
                    *(undefined4 *)
                     (*(int *)(*(int *)(*(int *)(param_6 + -0xc) + 0x50) + iVar3 * 4) + iVar4 * 8) =
                         0xffffffff;
                    *(undefined4 *)
                     (*(int *)(*(int *)(*(int *)(param_6 + -0xc) + 0x50) + iVar3 * 4) + 4 +
                     iVar4 * 8) = 0xffffffff;
                    local_24 = iVar4;
                    local_20 = iVar3;
                  }
                  iVar4 = iVar4 + 1;
                  iVar10 = iVar10 + -1;
                } while (iVar10 != 0);
              }
              iVar3 = iVar3 + 1;
              local_44 = local_44 + -1;
            } while (local_44 != 0);
          }
          local_1c = local_1c + -1;
        } while (local_1c != -1);
        return 0;
      }
      local_28 = local_20;
      local_2c = local_24;
      local_20 = local_30;
      local_24 = local_34;
    }
  }
  return local_11;
}

