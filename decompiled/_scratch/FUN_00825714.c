// addr:     00825714
// name:     FUN_00825714
// signature: (none)
// body_size: 1815
// callers:   (none)
// callees:   FUN_004a2a60, FUN_004a582c, FUN_004a6bec, FUN_0081eaa8, FUN_0081eba4, FUN_008206c0, FUN_0082075c, FUN_008207f8, FUN_008208a4, FUN_00820d38, FUN_00820e9c, FUN_00820f74, FUN_00822048, FUN_008220c4, FUN_00825418, FUN_00825fe0, FUN_00826288, FUN_008263a0, FUN_00826ad8, FUN_00826f88, FUN_00826fa0, FUN_008272e0, FUN_00827688, FUN_00828e3c, FUN_00828fc0, FUN_00829120, FUN_0089e0f0, _Vector_Subtract3
// ----------------------------------------------------------------------


void FUN_00825714(int param_1,int param_2)

{
  float fVar1;
  undefined1 uVar2;
  undefined1 uVar3;
  undefined1 uVar4;
  int iVar5;
  bool bVar6;
  float10 fVar7;
  float10 fVar8;
  char cVar9;
  undefined4 uVar10;
  int iVar11;
  int iVar12;
  float10 in_ST0;
  float10 fVar13;
  float10 in_ST1;
  float10 in_ST2;
  float10 in_ST3;
  float10 in_ST4;
  float10 in_ST5;
  float10 fVar14;
  float10 in_ST6;
  float10 in_ST7;
  float10 fVar15;
  undefined1 *puVar16;
  undefined4 local_c8;
  undefined1 local_bc;
  undefined1 uStack_bb;
  undefined1 auStack_ba [2];
  undefined4 uStack_b8;
  undefined1 uStack_b4;
  undefined1 auStack_b3 [3];
  int local_b0;
  int local_ac;
  undefined1 local_a8 [12];
  undefined1 local_9c [12];
  undefined1 local_90 [16];
  undefined1 local_80 [12];
  undefined1 local_74 [12];
  undefined4 local_68;
  undefined4 local_64;
  undefined4 local_60;
  float local_5c [3];
  undefined1 local_50 [4];
  float local_4c;
  undefined1 local_44 [4];
  float local_40;
  undefined1 local_38 [12];
  undefined4 local_2c;
  undefined4 local_28;
  undefined1 local_1c [12];
  
  if (((*(int *)(param_1 + 0xbc) != 0) && (*(char *)(param_1 + 0x160) == '\0')) &&
     (*(char *)(param_2 + 0x102) == '\0')) {
    *(undefined4 *)(param_1 + 0x1c4) = 0;
    *(undefined4 *)(param_1 + 0x1c8) = 0;
    *(undefined4 *)(param_1 + 0x1cc) = 0;
    *(undefined4 *)(param_1 + 0x1d0) = 0;
    FUN_00828e3c(param_1 + 0xe8,local_a8,local_9c);
    uVar10 = FUN_00822048(param_1);
    *(undefined4 *)(param_1 + 200) = uVar10;
    uVar10 = FUN_008220c4(param_1);
    *(undefined4 *)(param_1 + 0xcc) = uVar10;
    uVar10 = FUN_00822048(param_1);
    *(undefined4 *)(param_1 + 0xd0) = uVar10;
    uVar10 = FUN_008220c4(param_1);
    *(undefined4 *)(param_1 + 0xd4) = uVar10;
    uVar2 = *(undefined1 *)(param_2 + 0x62);
    if (*(char *)(param_1 + 0x149) == '\0') {
      *(undefined1 *)(param_2 + 0x62) = 1;
    }
    else {
      *(undefined1 *)(param_2 + 0x62) = 2;
    }
    uVar3 = *(undefined1 *)(param_2 + 0x61);
    *(undefined1 *)(param_2 + 0x61) = 1;
    *(int *)(param_1 + 0x150) = *(int *)(param_1 + 0x150) + 1;
    uVar4 = *(undefined1 *)(param_2 + 0x60);
    *(undefined1 *)(param_2 + 0x60) = 2;
    FUN_00828e3c(param_1 + 0x118,local_80,local_74);
    uVar10 = FUN_00822048(param_1);
    *(undefined4 *)(param_1 + 0xd8) = uVar10;
    uVar10 = FUN_008220c4(param_1);
    *(undefined4 *)(param_1 + 0xdc) = uVar10;
    uVar10 = FUN_00822048(param_1);
    *(undefined4 *)(param_1 + 0xe0) = uVar10;
    uVar10 = FUN_008220c4(param_1);
    *(undefined4 *)(param_1 + 0xe4) = uVar10;
    FUN_004a6bec();
    fVar1 = (float)SQRT(in_ST0 * in_ST0 * (float10)0.5);
    fVar14 = in_ST7;
    _Vector_Subtract3(param_1 + 0x10c,param_1 + 0xf4,local_44);
    puVar16 = local_44;
    _Vector_Subtract3(param_1 + 0x100,param_1 + 0xf4,local_38);
    FUN_004a2a60(local_38,puVar16,local_50);
    if (*(char *)(param_1 + 100) == '\0') {
      iVar11 = *(int *)(param_1 + 0xdc);
      if (iVar11 <= *(int *)(param_1 + 0xe4)) {
        local_b0 = (*(int *)(param_1 + 0xe4) - iVar11) + 1;
        do {
          iVar12 = *(int *)(param_1 + 0xd8);
          if (iVar12 <= *(int *)(param_1 + 0xe0)) {
            local_ac = (*(int *)(param_1 + 0xe0) - iVar12) + 1;
            fVar13 = in_ST3;
            do {
              iVar5 = *(int *)(*(int *)(*(int *)(param_1 + 0xbc) + iVar12 * 4) + iVar11 * 4);
              in_ST3 = fVar13;
              if ((0 < *(int *)(iVar5 + 0xc)) &&
                 (*(int *)(iVar5 + 0x34) != *(int *)(param_1 + 0x150))) {
                *(undefined1 *)(iVar5 + 0x29) = 0;
                *(undefined4 *)(iVar5 + 0x34) = *(undefined4 *)(param_1 + 0x150);
                in_ST3 = in_ST5;
                in_ST5 = in_ST7;
                FUN_008206c0(iVar5);
                local_5c[0] = (float)in_ST1;
                local_5c[1] = 0.0;
                in_ST7 = fVar14;
                FUN_0082075c(iVar5);
                local_5c[2] = (float)in_ST2;
                fVar15 = in_ST7;
                FUN_008207f8(iVar5,&local_2c);
                local_68 = local_2c;
                local_64 = 0;
                FUN_008207f8(iVar5,&local_2c);
                local_60 = local_28;
                in_ST1 = fVar13;
                in_ST2 = in_ST4;
                fVar7 = in_ST6;
                fVar8 = fVar14;
                if (((*(int *)(param_1 + 200) <= iVar12) &&
                    ((iVar12 <= *(int *)(param_1 + 0xd0) && (*(int *)(param_1 + 0xcc) <= iVar11))))
                   && (iVar11 <= *(int *)(param_1 + 0xd4))) {
                  in_ST1 = in_ST4;
                  in_ST2 = in_ST3;
                  in_ST3 = in_ST6;
                  in_ST4 = in_ST5;
                  in_ST5 = fVar14;
                  in_ST6 = in_ST7;
                  in_ST7 = fVar15;
                  FUN_004a582c(param_2 + 0xe0,local_5c);
                  fVar7 = in_ST4;
                  fVar8 = in_ST6;
                  fVar14 = in_ST7;
                  if ((float10)fVar1 < fVar13) goto LAB_00825ab4;
                }
                in_ST6 = fVar8;
                in_ST4 = fVar7;
                _Vector_Subtract3(param_1 + 0x10c,&local_68,local_38);
                puVar16 = local_38;
                _Vector_Subtract3(param_1 + 0x100,&local_68,local_1c);
                FUN_004a2a60(local_1c,puVar16,local_44);
                fVar14 = in_ST7;
                if (0.0 < local_40 * local_4c) {
                  cVar9 = FUN_00828fc0(param_1 + 0x118,param_1 + 0x124,param_1 + 0x130,local_5c[2],
                                       local_5c[0],param_1 + 0x13c);
                  if (cVar9 != '\0') {
                    *(undefined1 *)(iVar5 + 0x29) = 1;
                    *(undefined1 *)(iVar5 + 0x28) = 1;
                    FUN_00820f74(iVar5,param_2);
                  }
                }
              }
LAB_00825ab4:
              iVar12 = iVar12 + 1;
              local_ac = local_ac + -1;
              fVar13 = in_ST3;
            } while (local_ac != 0);
          }
          iVar11 = iVar11 + 1;
          local_b0 = local_b0 + -1;
        } while (local_b0 != 0);
        local_b0 = 0;
      }
    }
    else {
      iVar11 = *(int *)(param_1 + 0xdc);
      if (iVar11 <= *(int *)(param_1 + 0xe4)) {
        local_b0 = (*(int *)(param_1 + 0xe4) - iVar11) + 1;
        do {
          iVar12 = *(int *)(param_1 + 0xd8);
          if (iVar12 <= *(int *)(param_1 + 0xe0)) {
            local_ac = (*(int *)(param_1 + 0xe0) - iVar12) + 1;
            fVar13 = in_ST3;
            do {
              iVar5 = *(int *)(*(int *)(*(int *)(param_1 + 0xbc) + iVar12 * 4) + iVar11 * 4);
              in_ST3 = fVar13;
              if ((0 < *(int *)(iVar5 + 0xc)) &&
                 (*(int *)(iVar5 + 0x34) != *(int *)(param_1 + 0x150))) {
                *(undefined1 *)(iVar5 + 0x29) = 0;
                *(undefined4 *)(iVar5 + 0x34) = *(undefined4 *)(param_1 + 0x150);
                if (((iVar12 == 0) || ((iVar12 == *(int *)(param_1 + 0xa4) + -1 || (iVar11 == 0))))
                   || (iVar11 == *(int *)(param_1 + 0xa8) + -1)) {
                  bVar6 = true;
                }
                else {
                  bVar6 = false;
                }
                if (bVar6) {
                  FUN_008208a4(iVar5,local_90);
                  cVar9 = FUN_00829120(param_1 + 0x118,&local_bc);
                  in_ST3 = fVar13;
                  if (cVar9 != '\0') {
                    *(undefined1 *)(iVar5 + 0x29) = 1;
                    *(undefined1 *)(iVar5 + 0x28) = 1;
                    FUN_00820d38(iVar5,param_2);
                    in_ST3 = fVar13;
                  }
                }
                else {
                  in_ST3 = in_ST5;
                  in_ST5 = in_ST7;
                  FUN_008206c0(iVar5);
                  local_5c[0] = (float)in_ST1;
                  local_5c[1] = 0.0;
                  in_ST7 = fVar14;
                  FUN_0082075c(iVar5);
                  local_5c[2] = (float)in_ST2;
                  fVar15 = in_ST7;
                  FUN_008207f8(iVar5,&local_2c);
                  local_68 = local_2c;
                  local_64 = 0;
                  FUN_008207f8(iVar5,&local_2c);
                  local_60 = local_28;
                  in_ST1 = fVar13;
                  in_ST2 = in_ST4;
                  fVar7 = in_ST6;
                  fVar8 = fVar14;
                  if ((((*(int *)(param_1 + 200) <= iVar12) && (iVar12 <= *(int *)(param_1 + 0xd0)))
                      && (*(int *)(param_1 + 0xcc) <= iVar11)) &&
                     (iVar11 <= *(int *)(param_1 + 0xd4))) {
                    in_ST1 = in_ST4;
                    in_ST2 = in_ST3;
                    in_ST3 = in_ST6;
                    in_ST4 = in_ST5;
                    in_ST5 = fVar14;
                    in_ST6 = in_ST7;
                    in_ST7 = fVar15;
                    FUN_004a582c(param_2 + 0xe0,local_5c);
                    fVar7 = in_ST4;
                    fVar8 = in_ST6;
                    fVar14 = in_ST7;
                    if ((float10)fVar1 < fVar13) goto LAB_00825cd8;
                  }
                  in_ST6 = fVar8;
                  in_ST4 = fVar7;
                  _Vector_Subtract3(param_1 + 0x10c,&local_68,local_38);
                  puVar16 = local_38;
                  _Vector_Subtract3(param_1 + 0x100,&local_68,local_1c);
                  FUN_004a2a60(local_1c,puVar16,local_44);
                  fVar14 = in_ST7;
                  if (0.0 < local_40 * local_4c) {
                    cVar9 = FUN_00828fc0(param_1 + 0x118,param_1 + 0x124,param_1 + 0x130,local_5c[2]
                                         ,local_5c[0],param_1 + 0x13c);
                    if (cVar9 != '\0') {
                      *(undefined1 *)(iVar5 + 0x29) = 1;
                      *(undefined1 *)(iVar5 + 0x28) = 1;
                      FUN_00820e9c(iVar5,param_2);
                    }
                  }
                }
              }
LAB_00825cd8:
              iVar12 = iVar12 + 1;
              local_ac = local_ac + -1;
              fVar13 = in_ST3;
            } while (local_ac != 0);
          }
          iVar11 = iVar11 + 1;
          local_b0 = local_b0 + -1;
        } while (local_b0 != 0);
      }
      FUN_00825418(param_1,param_2);
    }
    FUN_008263a0(param_1,param_2,0);
    FUN_00826fa0(param_1,param_2);
    FUN_008272e0(param_1,param_2,0);
    FUN_00827688(param_1,param_2);
    FUN_00825fe0(param_1,param_2);
    iVar11 = *(int *)(param_1 + 0x1c4);
    if (iVar11 != 0) {
      local_c8 = *(undefined4 *)(param_1 + 0x150);
      (**(code **)(iVar11 + 0x28))(*(undefined4 *)(iVar11 + 0x2c),param_2,iVar11);
      FUN_0089e0f0(*(undefined4 *)(*(int *)(param_1 + 0x1c4) + 4),0);
    }
    if (*(int *)(param_1 + 0x1cc) != 0) {
      FUN_00826288(param_1,param_2,*(undefined4 *)(param_1 + 0x1d0),0,*(int *)(param_1 + 0x1cc));
    }
    if (*(int *)(param_1 + 0x1c8) != 0) {
      FUN_00826f88(param_1,param_2,*(int *)(param_1 + 0x1c8));
    }
    if (0 < *(int *)PTR_DAT_008fcbe4) {
      FUN_0081eaa8(*(undefined4 *)(param_1 + 0x58),param_2,&uStack_bb,auStack_b3,&uStack_b4,
                   &uStack_b8,auStack_ba);
      FUN_00826ad8(param_1,param_2);
      FUN_0081eba4(*(undefined4 *)(param_1 + 0x58),param_2,uStack_bb,auStack_b3[0],uStack_b4,
                   uStack_b8,auStack_ba[0]);
    }
    if (*(int *)(param_1 + 0x1c4) != 0) {
      *(undefined4 *)(param_1 + 0x150) = local_c8;
    }
    *(undefined1 *)(param_2 + 0x60) = uVar4;
    *(undefined1 *)(param_2 + 0x61) = uVar3;
    *(undefined1 *)(param_2 + 0x62) = uVar2;
  }
  return;
}

