// addr:     005d90c8
// name:     FUN_005d90c8
// signature: (none)
// body_size: 964
// callers:   FUN_005d948c
// callees:   FUN_00439fbc, FUN_004a2c00, FUN_004a3308, FUN_004a3910, FUN_004a3c30, FUN_004a7f04, FUN_004a9d98, FUN_005d9008, _Vector_Add3, _Vector_Scale3, _Vector_Subtract3, glBegin, glColor4fv, glEnd, glVertex3f
// ----------------------------------------------------------------------


void FUN_005d90c8(int param_1,undefined4 param_2,undefined4 param_3)

{
  code *pcVar1;
  char cVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 uStack_b6;
  code *local_b4;
  int local_b0;
  int local_ac;
  int local_a8;
  float local_a4;
  float local_a0;
  int local_9c;
  int local_98;
  undefined1 local_94 [12];
  undefined1 local_88 [12];
  undefined1 local_7c [12];
  undefined1 local_70 [12];
  undefined1 local_64 [12];
  undefined1 local_58 [12];
  undefined1 local_4c [12];
  undefined1 local_40 [8];
  code *local_38;
  undefined1 local_34 [12];
  undefined1 local_28 [12];
  undefined1 local_1c [12];
  int local_10;
  
  local_b0 = *(int *)(param_1 + 0x18);
  if (*(short *)(local_b0 + 0xc2) == 0) {
    local_b4 = (code *)&LAB_005d8454;
  }
  else {
    local_b4 = *(code **)(local_b0 + 0xc0);
    local_b0 = *(int *)(local_b0 + 0xc4);
  }
  iVar3 = FUN_005d9008(param_1,param_3);
  local_9c = *(int *)(*(int *)(iVar3 + 0x30) + 8);
  if (-1 < local_9c + -2) {
    local_9c = local_9c + -1;
    local_ac = 0;
    do {
      FUN_004a9d98(*(undefined4 *)(iVar3 + 0x30),local_ac,local_28);
      uVar5 = SUB42(local_28,0);
      uStack_b6 = (undefined2)((uint)local_28 >> 0x10);
      iVar4 = local_ac + 1;
      FUN_004a9d98(*(undefined4 *)(iVar3 + 0x30),iVar4,local_1c);
      _Vector_Subtract3(local_1c,CONCAT22(uStack_b6,uVar5),local_94);
      FUN_004a3c30(local_94,local_28);
      FUN_004a3308(local_28,local_88);
      FUN_004a3c30(local_94,local_28);
      FUN_004a3308(local_28,local_7c);
      FUN_004a9d98(*(undefined4 *)(iVar3 + 0x30),local_ac,local_28);
      uVar5 = SUB42(local_28,0);
      uStack_b6 = (undefined2)((uint)local_28 >> 0x10);
      _Vector_Scale3(local_88,local_1c);
      _Vector_Add3(CONCAT22(uStack_b6,uVar5),local_1c,local_70);
      FUN_004a9d98(*(undefined4 *)(iVar3 + 0x30),iVar4,local_28);
      uVar5 = SUB42(local_28,0);
      uStack_b6 = (undefined2)((uint)local_28 >> 0x10);
      _Vector_Scale3(local_88,local_1c);
      _Vector_Add3(CONCAT22(uStack_b6,uVar5),local_1c,local_64);
      FUN_004a9d98(*(undefined4 *)(iVar3 + 0x30),local_ac,local_28);
      uVar5 = SUB42(local_28,0);
      uStack_b6 = (undefined2)((uint)local_28 >> 0x10);
      _Vector_Scale3(local_7c,local_1c);
      _Vector_Add3(CONCAT22(uStack_b6,uVar5),local_1c,local_58);
      FUN_004a9d98(*(undefined4 *)(iVar3 + 0x30),iVar4,local_28);
      uVar5 = SUB42(local_28,0);
      uStack_b6 = (undefined2)((uint)local_28 >> 0x10);
      _Vector_Scale3(local_7c,local_1c);
      _Vector_Add3(CONCAT22(uStack_b6,uVar5),local_1c,local_4c);
      cVar2 = FUN_004a7f04(local_70,*(int *)(param_1 + 0x18) + 0xfc);
      if (cVar2 == '\0') {
        cVar2 = FUN_004a7f04(local_4c,*(int *)(param_1 + 0x18) + 0xfc);
        if (cVar2 != '\0') goto LAB_005d9307;
      }
      else {
LAB_005d9307:
        glBegin();
        FUN_004a9d98(*(undefined4 *)(iVar3 + 0x30),local_ac,local_28);
        uVar5 = SUB42(local_28,0);
        uStack_b6 = (undefined2)((uint)local_28 >> 0x10);
        FUN_004a9d98(*(undefined4 *)(iVar3 + 0x30),local_ac + 1,local_1c);
        FUN_004a3910(local_1c,CONCAT22(uStack_b6,uVar5));
        local_a8 = FUN_00439fbc();
        if (-1 < local_a8) {
          local_98 = local_a8 + 1;
          iVar4 = 0;
          do {
            local_10 = iVar4;
            FUN_004a2c00(local_70,local_64,local_40,SUB42((float)iVar4 / (float)local_a8,0));
            local_10 = iVar4;
            FUN_004a2c00(local_58,local_4c,local_34,SUB42((float)iVar4 / (float)local_a8,0));
            pcVar1 = local_38;
            if (*(char *)(param_1 + 0x1c) == '\0') {
              local_a4 = *(float *)(param_1 + 0x24);
              local_a0 = *(float *)(param_1 + 0x24);
            }
            else {
              uVar5 = (undefined2)local_40._0_4_;
              (*local_b4)(local_b0,&local_a4);
              (*pcVar1)(uVar5,&local_a8);
              local_a4 = local_a4 + *(float *)(param_1 + 0x24);
              local_a0 = local_a0 + *(float *)(param_1 + 0x24);
            }
            glColor4fv();
            glVertex3f();
            glColor4fv();
            glVertex3f();
            iVar4 = iVar4 + 1;
            local_98 = local_98 + -1;
          } while (local_98 != 0);
        }
        glEnd();
      }
      local_ac = local_ac + 1;
      local_9c = local_9c + -1;
    } while (local_9c != 0);
  }
  return;
}

