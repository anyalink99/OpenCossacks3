// addr:     00591534
// name:     FUN_00591534
// signature: (none)
// body_size: 936
// callers:   MakeRandomClouds
// callees:   FUN_004033b8, FUN_00403a0c, FUN_00406b74, FUN_004a2188, FUN_004a21a0, FUN_004a2338, FUN_004a2b6c, FUN_004a328c, FUN_004a3308, FUN_004a35d4, FUN_004a3c30, FUN_004c9d70, FUN_004c9d90, FUN_004ef2c0, FUN_00590364, FUN_005909d4, FUN_005909dc, FUN_005909ec, FUN_00590a0c, FUN_00872dbc, FUN_00872ec8, FUN_00890c10, FUN_00890d00, _System_Random
// ----------------------------------------------------------------------


void FUN_00591534(int param_1)

{
  short sVar1;
  uint uVar2;
  int *piVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  float10 fVar7;
  float10 fVar8;
  float10 in_ST1;
  float10 in_ST2;
  float10 in_ST3;
  float10 in_ST4;
  float10 in_ST6;
  float10 in_ST7;
  int iStack_58;
  byte local_54;
  ushort local_52;
  int local_48;
  uint uStack_44;
  undefined1 local_40 [4];
  undefined4 local_3c;
  undefined1 auStack_34 [12];
  undefined1 auStack_28 [12];
  undefined1 auStack_1c [12];
  
  if (*(int *)(param_1 + 0xc0) == 0) {
    local_54 = 0;
  }
  else {
    sVar1 = FUN_00872ec8(*(int *)(param_1 + 0xc0));
    if (sVar1 == 0xc) {
      local_54 = 0;
      in_ST1 = in_ST2;
      in_ST3 = in_ST4;
      in_ST6 = in_ST7;
    }
    else {
      uVar2 = FUN_00872ec8(*(undefined4 *)(param_1 + 0xc0));
      local_54 = (byte)((ulonglong)(uVar2 & 0xffff) / 3);
      in_ST1 = in_ST2;
      in_ST3 = in_ST4;
      in_ST6 = in_ST7;
    }
    FUN_00872dbc(*(undefined4 *)(param_1 + 0xc0));
  }
  iVar5 = *(int *)(param_1 + 0xbc);
  if (iVar5 == 0) {
    local_52 = 0x28;
    FUN_004a2188(local_40);
  }
  else {
    local_52 = *(ushort *)(iVar5 + 0xc);
    FUN_004a21a0(local_40,iVar5 + 0x18);
    local_3c = 0;
    FUN_004a328c(local_40);
  }
  FUN_004a35d4(local_40);
  local_48 = FUN_004c9d90(param_1,(uint)local_52 % 10);
  if (-1 < local_48 + -1) {
    iVar5 = 0;
    do {
      piVar3 = (int *)FUN_004c9d70(param_1,iVar5);
      FUN_005909d4(piVar3,0);
      (**(code **)(*piVar3 + 0x38))(piVar3,0);
      iVar5 = iVar5 + 1;
      local_48 = local_48 + -1;
    } while (local_48 != 0);
  }
  local_48 = FUN_004c9d90(param_1);
  if (-1 < local_48 + -1) {
    do {
      uStack_44 = (uint)*(ushort *)(param_1 + 0x72c + (uint)(byte)((ulonglong)local_52 / 10) * 2);
      if (-1 < (int)(uStack_44 - 1)) {
        do {
          iVar5 = FUN_00406b74(*(undefined4 *)
                                (param_1 + (uint)local_54 * 400 + 0xec + (uint)local_52 * 4));
          if (iVar5 == 0) {
            iStack_58 = 0;
            fVar7 = in_ST6;
          }
          else {
            FUN_00406b74(*(undefined4 *)(param_1 + (uint)local_54 * 400 + 0xec + (uint)local_52 * 4)
                        );
            iVar5 = FUN_00403a0c();
            iStack_58 = FUN_00590364(*(undefined4 *)(param_1 + 0xb8),
                                     *(undefined2 *)
                                      (*(int *)(param_1 + (uint)local_54 * 400 + 0xec +
                                               (uint)local_52 * 4) + iVar5 * 2));
            fVar7 = in_ST6;
          }
          in_ST6 = fVar7;
          if (iStack_58 != 0) {
            piVar3 = (int *)0x0;
            iVar5 = FUN_004c9d90(param_1);
            if (-1 < iVar5 + -1) {
              iVar6 = 0;
              do {
                iVar4 = FUN_004c9d70(param_1,iVar6);
                if ((*(char *)(iVar4 + 0xa8) == '\0') &&
                   (iVar4 = FUN_004c9d70(param_1,iVar6), *(char *)(iVar4 + 100) == '\0')) {
                  piVar3 = (int *)FUN_004c9d70(param_1,iVar6);
                  break;
                }
                iVar6 = iVar6 + 1;
                iVar5 = iVar5 + -1;
              } while (iVar5 != 0);
            }
            if (piVar3 == (int *)0x0) {
              return;
            }
            FUN_004033b8();
            (**(code **)(*piVar3 + 0x38))(piVar3,1);
            FUN_005909d4(piVar3,1);
            _System_Random();
            fVar8 = fVar7;
            FUN_004a2b6c();
            piVar3[0x30] = (int)(float)in_ST1;
            in_ST1 = fVar8;
            _System_Random();
            FUN_004a2b6c();
            piVar3[0x2f] = (int)(float)in_ST3;
            in_ST3 = in_ST1;
            FUN_004ef2c0(piVar3[0x28],*(undefined4 *)(iStack_58 + 0x10));
            _System_Random();
            FUN_004a2b6c();
            in_ST6 = in_ST3;
            FUN_005909dc(piVar3);
            FUN_005909ec(piVar3);
            FUN_00590a0c(piVar3);
            FUN_004a3308(local_40,auStack_1c);
            FUN_004a3c30(auStack_1c,auStack_34);
            _System_Random();
            FUN_004a35d4(auStack_34);
            FUN_004a2338(local_40,auStack_34,auStack_28);
            FUN_00890d00(piVar3[0x11],auStack_28);
            _System_Random();
            iVar5 = piVar3[0x11];
            *(float *)(iVar5 + 0x1c) =
                 (float)((fVar7 - (float10)0.5) *
                         (float10)*(float *)(*(int *)(param_1 + 0xbc) + 0x18) *
                         (float10)*(float *)(param_1 + 0xa4) * (float10)2.0 +
                        (float10)*(float *)(piVar3[0x11] + 0x1c));
            _System_Random();
            iVar6 = piVar3[0x11];
            *(float *)(iVar6 + 0x24) =
                 (float)((fVar8 - (float10)0.5) *
                         (float10)*(float *)(*(int *)(param_1 + 0xbc) + 0x20) *
                         (float10)*(float *)(param_1 + 0xa4) * (float10)2.0 +
                        (float10)*(float *)(iVar5 + 0x24));
            *(int *)(iVar6 + 0x20) = piVar3[0x2b];
            FUN_00890c10(piVar3[0x12]);
          }
          uStack_44 = uStack_44 - 1;
        } while (uStack_44 != 0);
      }
      local_48 = local_48 + -1;
    } while (local_48 != 0);
  }
  return;
}

