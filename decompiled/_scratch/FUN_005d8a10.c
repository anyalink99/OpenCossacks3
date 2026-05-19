// addr:     005d8a10
// name:     FUN_005d8a10
// signature: (none)
// body_size: 1250
// callers:   FUN_005d85c0
// callees:   FUN_004a215c, FUN_004a3910, FUN_004a3c30, FUN_004a7f04, FUN_004ef810, FUN_004efafc, FUN_004f0be4, FUN_007b1d58, FUN_007c00f0, FUN_007cc45c, FUN_008712a8, FUN_0088f0f0, FUN_0088fb78, FUN_0088fc8c, FUN_0089e038, _Collection_Count, _Collection_IndexOf, _Group_GetCount, _TTransform_CopyPositionTo, _Vector_Add3, _Vector_Scale3, _Vector_Subtract3, glBegin, glColor4fv, glEnd, glVertex3fv
// ----------------------------------------------------------------------


void FUN_005d8a10(int param_1,int param_2)

{
  float fVar1;
  bool bVar2;
  char cVar3;
  int iVar4;
  undefined *value;
  int iVar5;
  int iVar6;
  undefined4 uVar7;
  int iVar8;
  float *pfVar9;
  float *pfVar10;
  bool bVar11;
  byte bVar12;
  float10 in_ST0;
  float10 in_ST1;
  float10 fVar13;
  float10 in_ST2;
  float10 fVar14;
  float10 in_ST3;
  float10 fVar15;
  float10 in_ST4;
  float10 fVar16;
  float10 in_ST5;
  float10 fVar17;
  float10 in_ST6;
  float10 fVar18;
  float10 fVar19;
  float afStack_1824 [1495];
  int local_c8;
  undefined1 local_b4 [12];
  undefined1 local_a8 [12];
  undefined1 local_9c [12];
  undefined1 local_90 [12];
  undefined1 local_84 [12];
  undefined1 local_78 [12];
  undefined1 local_6c [12];
  undefined1 local_60 [12];
  undefined1 local_54 [12];
  undefined4 local_48;
  float afStack_44 [7];
  undefined1 local_28 [12];
  float10 local_1c;
  
  bVar12 = 0;
  if ((((*(char *)(param_1 + 0x10) != '\0') && (*(int *)(*(int *)(param_1 + 0xc) + 0xb0) != 0)) &&
      (-1 < *(int *)(param_1 + 0x14))) &&
     (iVar4 = FUN_008712a8(*(undefined4 *)(*(int *)(param_1 + 0xc) + 0xb0)),
     *(int *)(param_1 + 0x14) < iVar4)) {
    iVar4 = FUN_004f0be4(*(undefined4 *)
                          (*(int *)(*(int *)(*(int *)(param_1 + 0xc) + 0xb0) + 0x38) + 0x34),
                         *(undefined4 *)(param_1 + 0x14));
    iVar4 = *(int *)(iVar4 + 0x18);
    if (*(int *)(iVar4 + 0x44) == 0) {
      iVar5 = *(int *)(*(int *)(iVar4 + 0x18) + 0x1c);
      pfVar9 = (float *)(iVar5 + 0x1c + (uint)bVar12 * -8);
      afStack_44[3] = *(float *)(iVar5 + 0x18);
      pfVar10 = pfVar9 + (uint)bVar12 * -2 + 1;
      afStack_44[(uint)bVar12 * -2 + 4] = *pfVar9;
      afStack_44[(uint)bVar12 * -2 + (uint)bVar12 * -2 + 5] = *pfVar10;
      (afStack_44 + (uint)bVar12 * -2 + (uint)bVar12 * -2 + 5)[(uint)bVar12 * -2 + 1] =
           pfVar10[(uint)bVar12 * -2 + 1];
    }
    else {
      iVar5 = *(int *)(*(int *)(*(int *)(*(int *)(iVar4 + 0x44) + 0x18) + 0x18) + 0x1c);
      pfVar9 = (float *)(iVar5 + 0x1c + (uint)bVar12 * -8);
      afStack_44[3] = *(float *)(iVar5 + 0x18);
      pfVar10 = pfVar9 + (uint)bVar12 * -2 + 1;
      afStack_44[(uint)bVar12 * -2 + 4] = *pfVar9;
      afStack_44[(uint)bVar12 * -2 + (uint)bVar12 * -2 + 5] = *pfVar10;
      (afStack_44 + (uint)bVar12 * -2 + (uint)bVar12 * -2 + 5)[(uint)bVar12 * -2 + 1] =
           pfVar10[(uint)bVar12 * -2 + 1];
    }
    if (((*(float *)(param_1 + 0x1c) < 0.0) ||
        (*(float *)(param_1 + 0x20) < *(float *)(param_1 + 0x1c))) ||
       (*(float *)(param_1 + 0x24) < *(float *)(param_1 + 0x20))) {
      bVar2 = false;
    }
    else {
      bVar2 = true;
    }
    fVar18 = in_ST6;
    local_c8 = _Collection_Count(*(TCollection_Internal **)(*(int *)(param_1 + 8) + 0x30));
    local_c8 = local_c8 + -1;
    if (-1 < local_c8) {
      do {
        value = (undefined *)FUN_007c00f0(*(undefined4 *)(*(int *)(param_1 + 8) + 0x30),local_c8);
        iVar5 = _Collection_IndexOf(*(TCollection_Internal **)(param_1 + 4),value);
        bVar11 = -1 < iVar5;
        iVar5 = _Group_GetCount(value);
        fVar13 = in_ST1;
        fVar14 = in_ST2;
        fVar15 = in_ST3;
        fVar16 = in_ST4;
        fVar17 = in_ST5;
        fVar19 = in_ST6;
        if (((iVar5 == 0) || (value[0x30] == '\0')) || (value[0x194] == '\0')) {
          if ((bVar11) && (*(char *)(param_1 + 0x28) != '\0')) {
            FUN_0089e038(*(undefined4 *)(param_1 + 4),value);
            fVar13 = in_ST1;
            fVar14 = in_ST2;
            fVar15 = in_ST3;
            fVar16 = in_ST4;
            fVar17 = in_ST5;
            fVar19 = in_ST6;
          }
        }
        else {
          local_48 = afStack_44[3];
          afStack_44[(uint)bVar12 * -2] = afStack_44[(uint)bVar12 * -2 + 4];
          afStack_44[(uint)bVar12 * -2 + (uint)bVar12 * -2 + 1] =
               afStack_44[(uint)bVar12 * -2 + (uint)bVar12 * -2 + 5];
          (afStack_44 + (uint)bVar12 * -2 + (uint)bVar12 * -2 + 1)[(uint)bVar12 * -2 + 1] =
               (afStack_44 + (uint)bVar12 * -2 + (uint)bVar12 * -2 + 5)[(uint)bVar12 * -2 + 1];
          if ((!bVar2) || (bVar11)) {
            if (bVar11) {
              FUN_004ef810(iVar4,param_2);
              fVar13 = in_ST1;
              fVar14 = in_ST2;
              fVar15 = in_ST3;
              fVar16 = in_ST4;
              fVar17 = in_ST5;
              fVar19 = in_ST6;
              goto LAB_005d8c4c;
            }
          }
          else {
            FUN_004a215c(param_2 + 8,local_28);
            FUN_004a3910(local_28,value + 0x48);
            fVar1 = (float)in_ST0;
            in_ST0 = in_ST1;
            fVar13 = in_ST2;
            fVar14 = in_ST3;
            fVar15 = in_ST4;
            fVar16 = in_ST5;
            fVar17 = in_ST6;
            fVar19 = fVar18;
            if ((*(float *)(param_1 + 0x1c) <= fVar1) && (fVar1 <= *(float *)(param_1 + 0x24))) {
              FUN_004ef810(iVar4,param_2);
              in_ST0 = in_ST1;
              fVar13 = in_ST2;
              fVar14 = in_ST3;
              fVar15 = in_ST4;
              fVar16 = in_ST5;
              fVar17 = in_ST6;
              fVar19 = fVar18;
              if (fVar1 < *(float *)(param_1 + 0x20)) {
                FUN_0088f0f0(*(undefined4 *)(param_2 + 100),2);
                FUN_0088fb78(*(undefined4 *)(param_2 + 100),6,7);
                FUN_0088fc8c(*(undefined4 *)(param_2 + 100),0x408,0x1602);
                afStack_44[2] =
                     (1.0 - (*(float *)(param_1 + 0x20) - fVar1) /
                            (*(float *)(param_1 + 0x20) - *(float *)(param_1 + 0x1c))) *
                     afStack_44[2];
                in_ST0 = in_ST1;
                fVar13 = in_ST2;
                fVar14 = in_ST3;
                fVar15 = in_ST4;
                fVar16 = in_ST5;
                fVar17 = in_ST6;
                fVar19 = in_ST6;
                fVar18 = in_ST6;
              }
LAB_005d8c4c:
              glColor4fv();
              do {
                glBegin();
                iVar5 = _Group_GetCount(value);
                if (-1 < iVar5 + -1) {
                  iVar8 = 0;
                  do {
                    iVar6 = FUN_007b1d58(value,iVar8);
                    _TTransform_CopyPositionTo(*(undefined4 *)(iVar6 + 0x44),local_b4);
                    cVar3 = FUN_004a7f04(local_b4,*(int *)(param_1 + 0xc) + 0xfc);
                    if (cVar3 != '\0') {
                      if ((*(float *)(param_1 + 0x18) <= 0.0) &&
                         (iVar6 = FUN_007b1d58(value,iVar8),
                         *(char *)(*(int *)(*(int *)(iVar6 + 200) + 0x54) + 8) != '\0')) {
                        iVar6 = FUN_007b1d58(value,iVar8);
                        local_1c = (float10)*(float *)(*(int *)(*(int *)(iVar6 + 200) + 0x54) + 0x10
                                                      ) * (float10)2.0;
                        FUN_007b1d58(value,iVar8);
                        fVar19 = fVar17;
                      }
                      uVar7 = FUN_007b1d58(value,iVar8);
                      FUN_007cc45c(uVar7,local_a8);
                      _Vector_Scale3(local_a8,local_9c);
                      FUN_004a3c30(local_a8,local_28);
                      _Vector_Scale3(local_28,local_90);
                      fVar18 = fVar19;
                      FUN_004a3c30(local_a8,local_28);
                      _Vector_Scale3(local_28,local_84);
                      _Vector_Subtract3(local_b4,local_9c,local_28);
                      _Vector_Add3(local_28,local_90,local_78);
                      _Vector_Add3(local_b4,local_9c,local_28);
                      _Vector_Add3(local_28,local_90,local_6c);
                      _Vector_Add3(local_b4,local_9c,local_28);
                      _Vector_Add3(local_28,local_84,local_60);
                      _Vector_Subtract3(local_b4,local_9c,local_28);
                      _Vector_Add3(local_28,local_84,local_54);
                      (**(code **)PTR_DAT_008fbb5c)();
                      glVertex3fv();
                      (**(code **)PTR_DAT_008fbb5c)();
                      glVertex3fv();
                      (**(code **)PTR_DAT_008fbb5c)();
                      glVertex3fv();
                      (**(code **)PTR_DAT_008fbb5c)();
                      glVertex3fv();
                    }
                    iVar8 = iVar8 + 1;
                    iVar5 = iVar5 + -1;
                  } while (iVar5 != 0);
                }
                glEnd();
                cVar3 = FUN_004efafc(iVar4,param_2);
              } while (cVar3 != '\0');
            }
          }
        }
        local_c8 = local_c8 + -1;
        in_ST1 = fVar13;
        in_ST2 = fVar14;
        in_ST3 = fVar15;
        in_ST4 = fVar16;
        in_ST5 = fVar17;
        in_ST6 = fVar19;
      } while (local_c8 != -1);
    }
  }
  return;
}

