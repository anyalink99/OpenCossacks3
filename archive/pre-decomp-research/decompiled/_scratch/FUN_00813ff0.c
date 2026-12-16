// addr:     00813ff0
// name:     FUN_00813ff0
// signature: (none)
// body_size: 1520
// callers:   (none)
// callees:   FUN_004a582c, FUN_004ef810, FUN_004efafc, FUN_0081805c, FUN_008181f4, FUN_00818238, FUN_0081827c, FUN_008182cc, FUN_00818920, FUN_00819e58, FUN_0081a85c, FUN_0081adf8, FUN_0081ae94, FUN_0081aeac, FUN_00828e3c, FUN_0088ef90, FUN_0088efe8, FUN_0088f0e0, FUN_0088f35c, FUN_0088f7bc, FUN_0088fc8c, _Collection_Add, _Collection_GetItem, glCallList
// ----------------------------------------------------------------------


void FUN_00813ff0(int param_1,int param_2)

{
  uint uVar1;
  float fVar2;
  float10 fVar3;
  float10 fVar4;
  float10 fVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  int iVar12;
  int iVar13;
  undefined *puVar14;
  int iVar15;
  bool bVar16;
  float10 in_ST0;
  float10 fVar17;
  float10 fVar18;
  float10 in_ST1;
  float10 in_ST2;
  float10 in_ST3;
  float10 in_ST4;
  float10 in_ST5;
  float10 in_ST6;
  float10 fVar19;
  undefined1 local_74;
  undefined1 local_73;
  int local_70;
  int local_6c;
  undefined4 local_68;
  undefined4 local_64;
  int local_5c;
  int local_58;
  undefined1 local_54 [12];
  undefined1 local_48 [12];
  undefined1 local_3c [12];
  undefined1 local_30 [12];
  float local_24 [3];
  int local_18;
  int local_14;
  
  iVar6 = *(int *)(param_1 + 0xa0);
  if ((((iVar6 != 0) && (*(int *)(iVar6 + 4) != 0)) && (*(int *)(iVar6 + 8) != 0)) &&
     (*(int *)(param_1 + 0xac) != 0)) {
    if (*(short *)(param_1 + 0xba) == 0) {
      if (*(short *)(param_1 + 0xc2) == 0) {
        iVar6 = *(int *)(param_1 + 300);
        *(int *)(iVar6 + 0x4c) = param_1;
        *(undefined1 **)(iVar6 + 0x48) = &LAB_00818554;
      }
      else {
        iVar6 = *(int *)(param_1 + 300);
        *(int *)(iVar6 + 0x4c) = param_1;
        *(undefined1 **)(iVar6 + 0x48) = &LAB_008185c0;
      }
    }
    else {
      iVar6 = *(int *)(param_1 + 300);
      *(undefined4 *)(iVar6 + 0x48) = *(undefined4 *)(param_1 + 0xb8);
      *(undefined4 *)(iVar6 + 0x4c) = *(undefined4 *)(param_1 + 0xbc);
    }
    if (*(short *)(param_1 + 0xb2) == 0) {
      iVar6 = *(int *)(param_1 + 300);
      *(int *)(iVar6 + 0x44) = param_1;
      *(undefined1 **)(iVar6 + 0x40) = &LAB_00812e34;
    }
    else {
      iVar6 = *(int *)(param_1 + 300);
      *(undefined4 *)(iVar6 + 0x40) = *(undefined4 *)(param_1 + 0xb0);
      *(undefined4 *)(iVar6 + 0x44) = *(undefined4 *)(param_1 + 0xb4);
    }
    if ((*(byte *)(param_1 + 0x148) & 1) != 0) {
      FUN_0081805c(param_1);
    }
    FUN_00828e3c(param_1 + 0xfc,local_54,local_48);
    iVar6 = FUN_0081827c(param_1);
    iVar7 = FUN_008182cc(param_1);
    iVar8 = FUN_0081827c(param_1);
    iVar9 = FUN_008182cc(param_1);
    FUN_00828e3c(param_1 + 0xcc,local_3c,local_30);
    iVar10 = FUN_0081827c(param_1);
    iVar11 = FUN_008182cc(param_1);
    iVar12 = FUN_0081827c(param_1);
    iVar13 = FUN_008182cc(param_1);
    FUN_0081adf8(*(undefined4 *)(param_1 + 300),*(undefined4 *)(param_1 + 0x13c));
    if (iVar6 <= iVar8) {
      local_5c = (iVar8 - iVar6) + 1;
      do {
        uVar1 = *(uint *)(*(int *)(param_1 + 0xa0) + 4);
        local_14 = (int)uVar1 >> 1;
        if (local_14 < 0) {
          local_14 = local_14 + (uint)((uVar1 & 1) != 0);
        }
        local_18 = iVar6 * *(int *)(param_1 + 0x13c) - local_14;
        local_14 = (iVar6 + 1) * *(int *)(param_1 + 0x13c) - local_14;
        fVar19 = in_ST6;
        FUN_0081ae94(*(undefined4 *)(param_1 + 300),iVar6,*(int *)(param_1 + 0xa0),(float)local_14,
                     (float)local_18);
        if (iVar7 <= iVar9) {
          local_58 = (iVar9 - iVar7) + 1;
          iVar8 = iVar7;
          fVar17 = in_ST1;
          fVar18 = in_ST2;
          fVar3 = in_ST3;
          fVar4 = in_ST4;
          fVar5 = in_ST5;
          do {
            in_ST5 = fVar19;
            in_ST4 = in_ST6;
            in_ST3 = fVar5;
            in_ST2 = fVar4;
            in_ST1 = fVar3;
            FUN_008181f4(param_1,iVar6);
            local_24[0] = (float)in_ST0;
            local_24[1] = 0.0;
            in_ST6 = in_ST5;
            FUN_00818238(param_1,iVar8);
            local_24[2] = (float)fVar17;
            local_18 = *(int *)(param_1 + 0x13c) * *(int *)(param_1 + 0x13c);
            fVar2 = (float)local_18;
            in_ST0 = fVar18;
            if (((iVar6 < iVar10) || (iVar12 < iVar6)) || ((iVar8 < iVar11 || (iVar13 < iVar8)))) {
LAB_0081427e:
              puVar14 = *(undefined **)(*(int *)(*(int *)(param_1 + 0x130) + iVar6 * 4) + iVar8 * 4)
              ;
              fVar19 = in_ST6;
              if (puVar14[0x24] == '\0') {
                iVar15 = FUN_0081a85c(puVar14);
                if (iVar15 == 0) {
                  uVar1 = *(uint *)(*(int *)(param_1 + 0xa0) + 8);
                  iVar15 = (int)uVar1 >> 1;
                  if (iVar15 < 0) {
                    iVar15 = iVar15 + (uint)((uVar1 & 1) != 0);
                  }
                  local_18 = -(iVar8 + 1) * *(int *)(param_1 + 0x13c) + iVar15;
                  uVar1 = *(uint *)(*(int *)(param_1 + 0xa0) + 8);
                  local_14 = (int)uVar1 >> 1;
                  if (local_14 < 0) {
                    local_14 = local_14 + (uint)((uVar1 & 1) != 0);
                  }
                  local_14 = -iVar8 * *(int *)(param_1 + 0x13c) + local_14;
                  fVar19 = in_ST6;
                  FUN_0081aeac(*(undefined4 *)(param_1 + 300),iVar8,iVar15,(float)local_14,
                               (float)local_18);
                  FUN_00819e58(puVar14,*(undefined4 *)(param_1 + 300));
                }
              }
              else {
                uVar1 = *(uint *)(*(int *)(param_1 + 0xa0) + 8);
                iVar15 = (int)uVar1 >> 1;
                if (iVar15 < 0) {
                  iVar15 = iVar15 + (uint)((uVar1 & 1) != 0);
                }
                local_18 = -(iVar8 + 1) * *(int *)(param_1 + 0x13c) + iVar15;
                uVar1 = *(uint *)(*(int *)(param_1 + 0xa0) + 8);
                local_14 = (int)uVar1 >> 1;
                if (local_14 < 0) {
                  local_14 = local_14 + (uint)((uVar1 & 1) != 0);
                }
                local_14 = -iVar8 * *(int *)(param_1 + 0x13c) + local_14;
                FUN_0081aeac(*(undefined4 *)(param_1 + 300),iVar8,iVar15,(float)local_14,
                             (float)local_18);
                FUN_00818920(puVar14,*(undefined4 *)(param_1 + 300),*(undefined1 *)(param_1 + 0x168)
                            );
              }
              _Collection_Add(*(TCollection_Internal **)(*(int *)(param_1 + 300) + 0x38),puVar14);
              *(int *)(param_1 + 0x14c) = *(int *)(param_1 + 0x14c) + *(int *)(puVar14 + 0x2c);
            }
            else {
              in_ST0 = in_ST1;
              in_ST1 = in_ST2;
              in_ST2 = in_ST3;
              in_ST3 = in_ST4;
              in_ST4 = in_ST5;
              in_ST5 = in_ST6;
              FUN_004a582c(param_2 + 0xe0,local_24);
              fVar19 = in_ST6;
              if (fVar18 <= (float10)SQRT(fVar2 / 2.0)) goto LAB_0081427e;
            }
            iVar8 = iVar8 + 1;
            local_58 = local_58 + -1;
            fVar17 = in_ST1;
            fVar18 = in_ST2;
            fVar3 = in_ST3;
            fVar4 = in_ST4;
            fVar5 = in_ST5;
          } while (local_58 != 0);
        }
        iVar6 = iVar6 + 1;
        local_5c = local_5c + -1;
      } while (local_5c != 0);
    }
    bVar16 = (*(byte *)(param_1 + 0x149) & 2) != 0;
    if ((bVar16) || (*(char *)(param_1 + 0x150) != '\0')) {
      if (bVar16) {
        iVar6 = *(int *)(param_2 + 100);
        local_73 = (*(byte *)(iVar6 + 0x8c) & 0x10) != 0;
        local_70 = *(int *)(iVar6 + 0xb0);
        local_6c = *(int *)(iVar6 + 0xb4);
        FUN_0088efe8(iVar6,4);
        FUN_0088f35c(*(undefined4 *)(param_2 + 100),0x408,0x1b02);
      }
      if (*(char *)(param_1 + 0x150) != '\0') {
        iVar6 = *(int *)(param_2 + 100);
        local_74 = (*(byte *)(iVar6 + 0x8c) & 8) != 0;
        local_68 = *(undefined4 *)(iVar6 + 0x150);
        local_64 = *(undefined4 *)(iVar6 + 0x154);
        FUN_0088ef90(iVar6,3);
        FUN_0088fc8c(*(undefined4 *)(param_2 + 100),0x408,
                     *(undefined4 *)(&DAT_008fa690 + (uint)*(byte *)(param_1 + 0x150) * 4));
        FUN_0088f7bc(*(undefined4 *)(param_2 + 100));
      }
    }
    if ((*(char *)(param_1 + 0xc9) != '\x02') &&
       (0 < *(int *)(*(int *)(*(int *)(param_1 + 300) + 0x38) + 0xc))) {
      FUN_004ef810(*(undefined4 *)(param_1 + 0x16c),param_2);
      local_5c = *(int *)(*(int *)(*(int *)(param_1 + 300) + 0x38) + 0xc);
      if (-1 < local_5c + -1) {
        iVar6 = 0;
        do {
          puVar14 = _Collection_GetItem(*(TCollection_Internal **)(*(int *)(param_1 + 300) + 0x38),
                                        iVar6);
          FUN_0081a85c(puVar14);
          glCallList();
          *(int *)PTR_DAT_008fc1e8 = *(int *)PTR_DAT_008fc1e8 + 1;
          *(int *)PTR_DAT_008fbb2c = *(int *)PTR_DAT_008fbb2c + *(int *)(puVar14 + 0x2c);
          iVar6 = iVar6 + 1;
          local_5c = local_5c + -1;
        } while (local_5c != 0);
      }
      FUN_004efafc(*(undefined4 *)(param_1 + 0x16c),param_2);
    }
    bVar16 = (*(byte *)(param_1 + 0x149) & 2) != 0;
    if ((bVar16) || (*(char *)(param_1 + 0x150) != '\0')) {
      if (bVar16) {
        FUN_0088f0e0(*(undefined4 *)(param_2 + 100),4,local_73);
        if (local_70 != 0) {
          FUN_0088f35c(*(undefined4 *)(param_2 + 100),0x404,local_70);
        }
        if (local_6c != 0) {
          FUN_0088f35c(*(undefined4 *)(param_2 + 100),0x405,local_6c);
        }
      }
      if (*(char *)(param_1 + 0x150) != '\0') {
        FUN_0088f0e0(*(undefined4 *)(param_2 + 100),3,local_74);
        FUN_0088fc8c(*(undefined4 *)(param_2 + 100),local_68,local_64);
      }
    }
  }
  return;
}

