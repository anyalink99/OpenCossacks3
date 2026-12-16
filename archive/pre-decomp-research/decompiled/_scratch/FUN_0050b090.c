// addr:     0050b090
// name:     FUN_0050b090
// signature: (none)
// body_size: 1435
// callers:   ApplicationInvalidate, CadencerProgress
// callees:   FUN_00424dac, FUN_0047c6c8, FUN_004d06d4, FUN_0050b6a8, Sleep
// ----------------------------------------------------------------------


void FUN_0050b090(int param_1)

{
  uint uVar1;
  int *piVar2;
  int iVar3;
  int extraout_ECX;
  int iVar4;
  undefined4 *in_FS_OFFSET;
  float10 in_ST0;
  undefined4 uStack_50;
  undefined1 *puStack_4c;
  undefined1 *puStack_48;
  undefined4 uStack_44;
  undefined1 *puStack_40;
  undefined4 local_2c;
  undefined4 local_28;
  undefined4 local_24;
  undefined4 local_20;
  int local_18;
  double local_14;
  int local_8;
  
  if ((-1 < *(int *)(param_1 + 0x90)) && (*(char *)(param_1 + 0x40) != '\0')) {
    local_8 = param_1;
    if (-1 < (int)*(DWORD *)(param_1 + 0x44)) {
      puStack_40 = (undefined1 *)0x50b0c8;
      Sleep(*(DWORD *)(param_1 + 0x44));
    }
    if (*(char *)(local_8 + 0x48) != '\x01') {
LAB_0050b0ff:
      *(int *)(local_8 + 0x90) = *(int *)(local_8 + 0x90) + 1;
      puStack_40 = &LAB_0050b62c;
      uStack_44 = *in_FS_OFFSET;
      *in_FS_OFFSET = &uStack_44;
      uVar1 = *(uint *)(local_8 + 0xa0);
      *(uint *)(local_8 + 0xa0) = uVar1 + 1;
      *(uint *)(local_8 + 0xa4) = *(int *)(local_8 + 0xa4) + (uint)(0xfffffffe < uVar1);
      if (*(char *)(local_8 + 0x98) == '\0') {
        if (*(int *)(local_8 + 0xd0) < 1) {
          puStack_48 = (undefined1 *)0x50b266;
          FUN_0050b6a8(local_8);
          *(double *)(local_8 + 200) = (double)in_ST0;
          *(double *)(local_8 + 0xc0) = *(double *)(local_8 + 200) - *(double *)(local_8 + 0xa8);
          iVar3 = extraout_ECX;
        }
        else {
          *(double *)(local_8 + 0xc0) =
               (double)((1.0 / (float)*(int *)(local_8 + 0xd0)) * (float)*(double *)(local_8 + 0x38)
                       );
          *(double *)(local_8 + 200) = *(double *)(local_8 + 200) + *(double *)(local_8 + 0xc0);
          iVar3 = local_8;
        }
      }
      else {
        if (*(int *)(local_8 + 0xd0) < 1) {
          puStack_48 = (undefined1 *)0x50b17d;
          FUN_0050b6a8(local_8);
          *(double *)(local_8 + 0xc0) = (double)(in_ST0 - (float10)*(double *)(local_8 + 200));
        }
        else {
          *(double *)(local_8 + 0xc0) =
               (double)((1.0 / (float)*(int *)(local_8 + 0xd0)) * (float)*(double *)(local_8 + 0x38)
                       );
        }
        *(undefined4 *)(local_8 + 0x50) = *(undefined4 *)(local_8 + 200);
        iVar3 = *(int *)(local_8 + 0xcc);
        *(int *)(local_8 + 0x54) = iVar3;
        *(double *)(local_8 + 0x58) =
             *(double *)(local_8 + 0xc0) / *(double *)(local_8 + 0x38) + *(double *)(local_8 + 0x58)
        ;
        if (*(double *)(local_8 + 200) < *(double *)(local_8 + 0xc0)) {
          *(undefined4 *)(local_8 + 0xc0) = *(undefined4 *)(local_8 + 200);
          iVar3 = *(int *)(local_8 + 0xcc);
          *(int *)(local_8 + 0xc4) = iVar3;
        }
        *(double *)(local_8 + 0xa8) = *(double *)(local_8 + 200) - *(double *)(local_8 + 0xc0);
      }
      if ((*(double *)(local_8 + 0x68) <= *(double *)(local_8 + 0xc0)) &&
         (*(double *)(local_8 + 0x70) <= *(double *)(local_8 + 0xc0))) {
        if ((0.0 < *(double *)(local_8 + 0x60)) &&
           (*(double *)(local_8 + 0x60) < *(double *)(local_8 + 0xc0))) {
          if (*(char *)(local_8 + 0x98) == '\0') {
            *(double *)(local_8 + 0x58) =
                 (*(double *)(local_8 + 0xc0) - *(double *)(local_8 + 0x60)) /
                 *(double *)(local_8 + 0x38) + *(double *)(local_8 + 0x58);
            *(undefined4 *)(local_8 + 0xc0) = *(undefined4 *)(local_8 + 0x60);
            *(undefined4 *)(local_8 + 0xc4) = *(undefined4 *)(local_8 + 100);
            *(double *)(local_8 + 200) = *(double *)(local_8 + 0xa8) + *(double *)(local_8 + 0xc0);
          }
          else {
            *(undefined4 *)(local_8 + 0xc0) = *(undefined4 *)(local_8 + 0x60);
            *(undefined4 *)(local_8 + 0xc4) = *(undefined4 *)(local_8 + 100);
            *(double *)(local_8 + 0xa8) = *(double *)(local_8 + 200) - *(double *)(local_8 + 0xc0);
          }
          *(undefined4 *)(local_8 + 0x50) = *(undefined4 *)(local_8 + 200);
          iVar3 = *(int *)(local_8 + 0xcc);
          *(int *)(local_8 + 0x54) = iVar3;
        }
        local_14 = *(double *)(local_8 + 0xc0);
        if (0.0 < *(double *)(local_8 + 0x70)) {
          *(undefined4 *)(local_8 + 0xc0) = *(undefined4 *)(local_8 + 0x70);
          iVar3 = *(int *)(local_8 + 0x74);
          *(int *)(local_8 + 0xc4) = iVar3;
        }
        local_18 = 0;
        if (((*(double *)(local_8 + 0xc0) <= local_14) && (*(short *)(local_8 + 0x82) != 0)) &&
           ((*(byte *)(local_8 + 0x1c) & 0x10) == 0)) {
          puStack_48 = *(undefined1 **)(local_8 + 0xc4);
          puStack_4c = *(undefined1 **)(local_8 + 0xc0);
          uStack_50 = *(undefined4 *)(local_8 + 0xcc);
          (**(code **)(local_8 + 0x80))
                    (*(undefined4 *)(local_8 + 0x84),local_8,iVar3,*(undefined4 *)(local_8 + 200));
          local_18 = 1;
        }
        for (; *(double *)(local_8 + 0xc0) <= local_14;
            local_14 = local_14 - *(double *)(local_8 + 0xc0)) {
          local_18 = local_18 + 1;
          *(double *)(local_8 + 0xa8) = *(double *)(local_8 + 0xa8) + *(double *)(local_8 + 0xc0);
          if ((*(int *)(local_8 + 0x34) != 0) && (*(double *)(local_8 + 0xc0) != 0.0)) {
            *(int *)(local_8 + 0x90) = -*(int *)(local_8 + 0x90);
            puStack_4c = &LAB_0050b4de;
            uStack_50 = *in_FS_OFFSET;
            *in_FS_OFFSET = &uStack_50;
            puStack_48 = &stack0xfffffffc;
            FUN_004d06d4(*(undefined4 *)(local_8 + 0x34));
            *in_FS_OFFSET = uStack_50;
            *(int *)(local_8 + 0x90) = -*(int *)(local_8 + 0x90);
            return;
          }
          local_2c = *(undefined4 *)(local_8 + 0xc0);
          local_28 = *(undefined4 *)(local_8 + 0xc4);
          local_24 = *(undefined4 *)(local_8 + 0xa8);
          local_20 = *(undefined4 *)(local_8 + 0xac);
          if ((*(char *)(local_8 + 0x98) == '\0') &&
             ((*(int *)(local_8 + 0x30) != 0 &&
              (iVar3 = *(int *)(*(int *)(local_8 + 0x30) + 8), -1 < iVar3 + -1)))) {
            iVar4 = 0;
            do {
              if (*(int *)(*(int *)(*(int *)(local_8 + 0x30) + 4) + iVar4 * 4) != 0) {
                piVar2 = *(int **)(*(int *)(*(int *)(local_8 + 0x30) + 4) + iVar4 * 4);
                puStack_48 = (undefined1 *)0x50b558;
                (**(code **)(*piVar2 + 0x30))(piVar2,&local_2c);
              }
              iVar4 = iVar4 + 1;
              iVar3 = iVar3 + -1;
            } while (iVar3 != 0);
          }
          if ((*(short *)(local_8 + 0x7a) != 0) && ((*(byte *)(local_8 + 0x1c) & 0x10) == 0)) {
            puStack_48 = *(undefined1 **)(local_8 + 0xc4);
            puStack_4c = *(undefined1 **)(local_8 + 0xc0);
            uStack_50 = *(undefined4 *)(local_8 + 0xac);
            (**(code **)(local_8 + 0x78))(*(undefined4 *)(local_8 + 0x7c),local_8);
          }
          if (*(double *)(local_8 + 0xc0) <= 0.0) break;
        }
        if ((0 < local_18) && (*(short *)(local_8 + 0x8a) != 0)) {
          puStack_48 = *(undefined1 **)(local_8 + 0xc4);
          puStack_4c = *(undefined1 **)(local_8 + 0xc0);
          uStack_50 = *(undefined4 *)(local_8 + 0xcc);
          (**(code **)(local_8 + 0x88))(*(undefined4 *)(local_8 + 0x8c),local_8);
        }
      }
      *in_FS_OFFSET = uStack_44;
      *(int *)(local_8 + 0x90) = *(int *)(local_8 + 0x90) + -1;
      return;
    }
    FUN_0047c6c8(*(undefined4 *)PTR_DAT_008fc6ac);
    if (DAT_00902ef8 != 0) {
      iVar3 = FUN_00424dac(DAT_00902ef8,local_8);
      if (-1 < iVar3) goto LAB_0050b0ff;
    }
  }
  return;
}

