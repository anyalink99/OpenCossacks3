// addr:     005d71a0
// name:     FUN_005d71a0
// signature: (none)
// body_size: 1200
// callers:   FUN_005d85c0
// callees:   FUN_004a2b6c, FUN_004a3c30, FUN_004a69d8, FUN_004a7f04, FUN_004ef810, FUN_004efafc, FUN_004f0be4, FUN_005d70ec, FUN_007b1d58, FUN_007cc45c, FUN_008712a8, FUN_0088f0f0, FUN_0088fb78, FUN_0088fc8c, _Collection_Count, _Group_GetCount, _TTransform_CopyPositionTo, _Vector_Add3, _Vector_Scale3, _Vector_Subtract3, glBegin, glColor4fv, glEnd, glVertex3fv
// ----------------------------------------------------------------------


void FUN_005d71a0(TCollection_Internal *param_1,int param_2)

{
  bool bVar1;
  char cVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  undefined4 uVar7;
  float *pfVar8;
  float *pfVar9;
  int iVar10;
  byte bVar11;
  float10 in_ST0;
  float10 in_ST1;
  float10 in_ST2;
  float10 in_ST3;
  float10 in_ST4;
  float10 in_ST5;
  float10 in_ST6;
  float10 fVar12;
  float10 fVar13;
  float afStack_1814 [1496];
  int local_b4;
  int local_a8;
  undefined1 local_a4 [12];
  undefined1 local_98 [12];
  undefined1 local_8c [12];
  undefined1 local_80 [12];
  undefined1 local_74 [12];
  undefined1 local_68 [12];
  undefined1 local_5c [12];
  undefined1 local_50 [12];
  undefined1 local_44 [12];
  undefined4 local_38;
  float afStack_34 [3];
  float10 local_28;
  undefined1 local_1c [12];
  
  bVar11 = 0;
  local_a8 = _Collection_Count(param_1);
  if (-1 < local_a8 + -1) {
    local_b4 = 0;
    do {
      iVar3 = FUN_005d70ec(param_1,local_b4);
      if ((((*(int *)&param_1->init_flag != 0) && (*(int *)(iVar3 + 0xc) != 0)) &&
          (((*(char *)(iVar3 + 0x14) == '\0' && (*(char *)(iVar3 + 0x21) == '\0')) ||
           ((((*(char *)(iVar3 + 0x14) != '\0' &&
              (in_ST6 = in_ST5,
              *(float *)(iVar3 + 0x30) * *(float *)(iVar3 + 0x1c) < (float)*(int *)(iVar3 + 0x18)))
             && (fVar12 = in_ST5, FUN_004a69d8(), bVar1 = in_ST0 < (float10)0.5, in_ST0 = in_ST1,
                in_ST1 = in_ST2, in_ST2 = in_ST3, in_ST3 = in_ST4, in_ST4 = in_ST5, in_ST5 = fVar12,
                bVar1)) ||
            ((*(char *)(iVar3 + 0x21) != '\0' &&
             (in_ST6 = in_ST5,
             *(float *)(iVar3 + 0x30) * *(float *)(iVar3 + 0x28) < (float)*(int *)(iVar3 + 0x24)))))
           )))) && ((iVar4 = *(int *)(*(int *)&param_1->init_flag + 0xb0), iVar4 != 0 &&
                    ((-1 < *(int *)(iVar3 + 0x10) &&
                     (iVar4 = FUN_008712a8(iVar4), *(int *)(iVar3 + 0x10) < iVar4)))))) {
        iVar4 = FUN_004f0be4(*(undefined4 *)
                              (*(int *)(*(int *)(*(int *)&param_1->init_flag + 0xb0) + 0x38) + 0x34)
                             ,*(undefined4 *)(iVar3 + 0x10));
        iVar4 = *(int *)(iVar4 + 0x18);
        FUN_004ef810(iVar4,param_2);
        if (*(char *)(iVar3 + 0x21) != '\0') {
          FUN_0088f0f0(*(undefined4 *)(param_2 + 100),2);
          FUN_0088fb78(*(undefined4 *)(param_2 + 100),6,7);
          FUN_0088fc8c(*(undefined4 *)(param_2 + 100),0x408,0x1602);
          if (*(int *)(iVar4 + 0x44) == 0) {
            iVar5 = *(int *)(*(int *)(iVar4 + 0x18) + 0x1c);
            pfVar8 = (float *)(iVar5 + 0x1c + (uint)bVar11 * -8);
            local_38 = *(undefined4 *)(iVar5 + 0x18);
            pfVar9 = pfVar8 + (uint)bVar11 * -2 + 1;
            afStack_34[(uint)bVar11 * -2] = *pfVar8;
            afStack_34[(uint)bVar11 * -2 + (uint)bVar11 * -2 + 1] = *pfVar9;
            (afStack_34 + (uint)bVar11 * -2 + (uint)bVar11 * -2 + 1)[(uint)bVar11 * -2 + 1] =
                 pfVar9[(uint)bVar11 * -2 + 1];
          }
          else {
            iVar5 = *(int *)(*(int *)(*(int *)(*(int *)(iVar4 + 0x44) + 0x18) + 0x18) + 0x1c);
            pfVar8 = (float *)(iVar5 + 0x1c + (uint)bVar11 * -8);
            local_38 = *(undefined4 *)(iVar5 + 0x18);
            pfVar9 = pfVar8 + (uint)bVar11 * -2 + 1;
            afStack_34[(uint)bVar11 * -2] = *pfVar8;
            afStack_34[(uint)bVar11 * -2 + (uint)bVar11 * -2 + 1] = *pfVar9;
            (afStack_34 + (uint)bVar11 * -2 + (uint)bVar11 * -2 + 1)[(uint)bVar11 * -2 + 1] =
                 pfVar9[(uint)bVar11 * -2 + 1];
          }
          in_ST1 = in_ST4;
          in_ST4 = in_ST6;
          FUN_004a69d8();
          if ((float10)0.5 <= in_ST0) {
            in_ST0 = in_ST3;
            in_ST3 = in_ST6;
            fVar13 = in_ST4;
            FUN_004a69d8();
            in_ST6 = fVar13;
            FUN_004a2b6c();
            fVar12 = in_ST5;
            in_ST5 = fVar13;
            fVar13 = in_ST2;
          }
          else {
            in_ST0 = in_ST3;
            in_ST3 = in_ST6;
            fVar13 = in_ST4;
            FUN_004a69d8();
            in_ST6 = fVar13;
            FUN_004a2b6c();
            fVar12 = in_ST5;
            in_ST5 = fVar13;
            fVar13 = in_ST2;
          }
          in_ST2 = fVar12;
          afStack_34[2] = (float)fVar13;
          glColor4fv();
        }
        do {
          glBegin();
          iVar5 = _Group_GetCount(*(undefined4 *)(iVar3 + 0xc));
          if (-1 < iVar5 + -1) {
            iVar10 = 0;
            do {
              iVar6 = FUN_007b1d58(*(undefined4 *)(iVar3 + 0xc),iVar10);
              _TTransform_CopyPositionTo(*(undefined4 *)(iVar6 + 0x44),local_a4);
              cVar2 = FUN_004a7f04(local_a4,*(int *)&param_1->init_flag + 0xfc);
              if (cVar2 != '\0') {
                if ((*(float *)(iVar3 + 0x34) <= 0.0) &&
                   (iVar6 = FUN_007b1d58(*(undefined4 *)(iVar3 + 0xc),iVar10),
                   *(char *)(*(int *)(*(int *)(iVar6 + 200) + 0x54) + 8) != '\0')) {
                  iVar6 = FUN_007b1d58(*(undefined4 *)(iVar3 + 0xc),iVar10);
                  local_28 = (float10)*(float *)(*(int *)(*(int *)(iVar6 + 200) + 0x54) + 0x10) *
                             (float10)2.0;
                  FUN_007b1d58(*(undefined4 *)(iVar3 + 0xc),iVar10);
                  in_ST6 = in_ST5;
                }
                uVar7 = FUN_007b1d58(*(undefined4 *)(iVar3 + 0xc),iVar10);
                FUN_007cc45c(uVar7,local_98);
                _Vector_Scale3(local_98,local_8c);
                FUN_004a3c30(local_98,local_1c);
                _Vector_Scale3(local_1c,local_80);
                FUN_004a3c30(local_98,local_1c);
                _Vector_Scale3(local_1c,local_74);
                _Vector_Subtract3(local_a4,local_8c,local_1c);
                _Vector_Add3(local_1c,local_80,local_68);
                _Vector_Add3(local_a4,local_8c,local_1c);
                _Vector_Add3(local_1c,local_80,local_5c);
                _Vector_Add3(local_a4,local_8c,local_1c);
                _Vector_Add3(local_1c,local_74,local_50);
                _Vector_Subtract3(local_a4,local_8c,local_1c);
                _Vector_Add3(local_1c,local_74,local_44);
                (**(code **)PTR_DAT_008fbb5c)();
                glVertex3fv();
                (**(code **)PTR_DAT_008fbb5c)();
                glVertex3fv();
                (**(code **)PTR_DAT_008fbb5c)();
                glVertex3fv();
                (**(code **)PTR_DAT_008fbb5c)();
                glVertex3fv();
              }
              iVar10 = iVar10 + 1;
              iVar5 = iVar5 + -1;
            } while (iVar5 != 0);
          }
          glEnd();
          cVar2 = FUN_004efafc(iVar4,param_2);
        } while (cVar2 != '\0');
      }
      local_b4 = local_b4 + 1;
      local_a8 = local_a8 + -1;
    } while (local_a8 != 0);
  }
  return;
}

