// addr:     005d85c0
// name:     FUN_005d85c0
// signature: (none)
// body_size: 777
// callers:   (none)
// callees:   FUN_004260dc, FUN_004a357c, FUN_004a405c, FUN_004a7d00, FUN_005d7064, FUN_005d70ec, FUN_005d7114, FUN_005d715c, FUN_005d71a0, FUN_005d7aa8, FUN_005d8a10, FUN_005d948c, FUN_0081eaa8, FUN_0081eba4, FUN_0088f0f0, FUN_0088f148, FUN_0088f7bc, _Collection_Count, _Collection_GetItem, glGetFloatv
// ----------------------------------------------------------------------


/* WARNING: Type propagation algorithm not settling */

void FUN_005d85c0(int param_1,int param_2)

{
  int iVar1;
  int iVar2;
  int *piVar3;
  undefined4 uVar4;
  undefined *puVar5;
  int iVar6;
  undefined4 *puVar7;
  undefined4 *puVar8;
  byte bVar9;
  undefined4 auStackY_1928 [1520];
  undefined4 local_14c;
  undefined1 local_13c [64];
  undefined4 local_fc [24];
  undefined1 local_9c [64];
  undefined1 local_5c [64];
  int local_1c;
  undefined1 local_16;
  undefined1 local_15;
  undefined4 local_14;
  undefined1 local_e;
  undefined1 local_d;
  int local_c;
  int local_8;
  
  bVar9 = 0;
  if ((*(char *)(param_2 + 0x102) == '\0') && (*(char *)(param_2 + 0x60) != '\x02')) {
    iVar6 = 0;
    local_8 = param_2;
    while (iVar2 = _Collection_Count(*(TCollection_Internal **)(param_1 + 0xa8)), iVar6 < iVar2) {
      iVar2 = FUN_005d70ec(*(undefined4 *)(param_1 + 0xa8),iVar6);
      iVar1 = FUN_005d715c(*(undefined4 *)(param_1 + 0xa4),*(undefined4 *)(iVar2 + 0xc));
      if (iVar1 < 0) {
        if ((((*(char *)(iVar2 + 0x14) != '\0') &&
             ((float)*(int *)(iVar2 + 0x18) < *(float *)(iVar2 + 0x30) * *(float *)(iVar2 + 0x1c)))
            || ((*(char *)(iVar2 + 0x21) != '\0' &&
                ((float)*(int *)(iVar2 + 0x24) < *(float *)(iVar2 + 0x30) * *(float *)(iVar2 + 0x28)
                )))) || ((*(char *)(iVar2 + 0x14) == '\0' && (*(char *)(iVar2 + 0x21) == '\0')))) {
          FUN_004260dc(*(undefined4 *)(param_1 + 0xa8),iVar6);
        }
        else {
          iVar6 = iVar6 + 1;
        }
      }
      else {
        iVar6 = iVar6 + 1;
      }
    }
    iVar6 = _Collection_Count(*(TCollection_Internal **)(param_1 + 0xa4));
    if (-1 < iVar6 + -1) {
      iVar2 = 0;
      local_1c = iVar6;
      do {
        local_c = FUN_005d70ec(*(undefined4 *)(param_1 + 0xa4),iVar2);
        piVar3 = (int *)FUN_005d7114(*(undefined4 *)(param_1 + 0xa8),*(undefined4 *)(local_c + 0xc))
        ;
        if (piVar3 == (int *)0x0) {
          uVar4 = FUN_005d70ec(*(undefined4 *)(param_1 + 0xa4),iVar2);
          piVar3 = (int *)FUN_005d7064(*(undefined4 *)(param_1 + 0xa8));
          (**(code **)(*piVar3 + 8))(piVar3,uVar4);
        }
        else if ((*(char *)(local_c + 0x21) != *(char *)((int)piVar3 + 0x21)) ||
                (*(char *)(local_c + 0x14) != (char)piVar3[5])) {
          (**(code **)(*piVar3 + 8))(piVar3,local_c);
        }
        iVar2 = iVar2 + 1;
        local_1c = local_1c + -1;
      } while (local_1c != 0);
    }
    iVar6 = _Collection_Count(*(TCollection_Internal **)(param_1 + 0xb8));
    if ((((0 < iVar6) ||
         (iVar6 = _Collection_Count(*(TCollection_Internal **)(param_1 + 0xb4)), 0 < iVar6)) ||
        (iVar6 = _Collection_Count(*(TCollection_Internal **)(param_1 + 0xa8)), 0 < iVar6)) ||
       ((iVar6 = _Collection_Count(*(TCollection_Internal **)(param_1 + 0xac)), 0 < iVar6 ||
        (0 < *(int *)(*(int *)(param_1 + 0xa0) + 0xc))))) {
      if (*(char *)(local_8 + 0x60) == '\x03') {
        glGetFloatv();
        glGetFloatv();
        FUN_004a405c(local_9c,local_5c,local_13c);
        FUN_004a7d00(local_13c,local_fc);
        puVar7 = local_fc;
        puVar8 = (undefined4 *)(param_1 + 0xfc);
        for (iVar6 = 0x18; iVar6 != 0; iVar6 = iVar6 + -1) {
          *puVar8 = *puVar7;
          puVar7 = puVar7 + (uint)bVar9 * -2 + 1;
          puVar8 = puVar8 + (uint)bVar9 * -2 + 1;
        }
        FUN_004a357c(local_8 + 0xe0,&stack0xfffffeb4);
        puVar7 = (undefined4 *)(param_1 + 0x140 + (uint)bVar9 * -8);
        *(undefined4 *)(param_1 + 0x13c) = local_14c;
        puVar8 = puVar7 + (uint)bVar9 * -2 + 1;
        *puVar7 = *(undefined4 *)((int)&stack0xfffffeb8 + (uint)bVar9 * 0xfffffffe * 4);
        *puVar8 = *(undefined4 *)(local_13c + (uint)bVar9 * -8 + (uint)bVar9 * -8 + -8);
        puVar8[(uint)bVar9 * -2 + 1] =
             *(undefined4 *)
              ((int)(local_13c + (uint)bVar9 * -8 + (uint)bVar9 * -8 + -8) +
              ((uint)bVar9 * -2 + 1) * 4);
        *(float *)(param_1 + 0x148) = -*(float *)(param_1 + 0x148);
      }
      else {
        puVar7 = (undefined4 *)(local_8 + 0x90);
        puVar8 = (undefined4 *)(param_1 + 0xfc);
        for (iVar6 = 0x18; iVar6 != 0; iVar6 = iVar6 + -1) {
          *puVar8 = *puVar7;
          puVar7 = puVar7 + (uint)bVar9 * -2 + 1;
          puVar8 = puVar8 + (uint)bVar9 * -2 + 1;
        }
      }
      FUN_0081eaa8(*(undefined4 *)(param_1 + 0x58),local_8,&local_d,&local_16,&local_15,&local_14,
                   &local_e);
      if ((*(byte *)(param_1 + 0x3c) & 4) != 0) {
        FUN_0088f148(*(undefined4 *)(local_8 + 100),5);
      }
      iVar6 = *(int *)(*(int *)(param_1 + 0xa0) + 0xc) + -1;
      if (-1 < iVar6) {
        do {
          puVar5 = _Collection_GetItem(*(TCollection_Internal **)(param_1 + 0xa0),iVar6);
          FUN_005d8a10(puVar5,local_8);
          iVar6 = iVar6 + -1;
        } while (iVar6 != -1);
      }
      FUN_005d948c(*(undefined4 *)(param_1 + 0xb8),local_8);
      FUN_005d7aa8(*(undefined4 *)(param_1 + 0xb4),local_8);
      FUN_005d71a0(*(undefined4 *)(param_1 + 0xa8),local_8);
      FUN_005d71a0(*(undefined4 *)(param_1 + 0xac),local_8);
      if ((*(byte *)(param_1 + 0x3c) & 4) != 0) {
        FUN_0088f0f0(*(undefined4 *)(local_8 + 100),5);
      }
      FUN_0088f7bc(*(undefined4 *)(local_8 + 100));
      FUN_0081eba4(*(undefined4 *)(param_1 + 0x58),local_8,local_d,local_16,local_15,local_14,
                   local_e);
    }
  }
  return;
}

