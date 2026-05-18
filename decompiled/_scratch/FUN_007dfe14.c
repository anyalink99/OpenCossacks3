// addr:     007dfe14
// name:     FUN_007dfe14
// signature: (none)
// body_size: 1049
// callers:   FUN_007db9c8, TopologyGetPathAroundCollision
// callees:   FUN_00406d50, FUN_00439fec, FUN_004a2144, FUN_004a3910, FUN_004a6b30, FUN_0050fba0, FUN_007d93cc, FUN_007df0f4, FUN_007df278, FUN_007df3fc, FUN_007df9d0, FUN_0084a7d8
// ----------------------------------------------------------------------


undefined1 FUN_007dfe14(int param_1,undefined4 param_2)

{
  undefined4 uVar1;
  char cVar2;
  int iVar3;
  int iVar4;
  uint uVar5;
  int iVar6;
  int iVar7;
  float10 in_ST0;
  float10 in_ST1;
  undefined2 uVar8;
  undefined2 uStack_8a;
  undefined4 local_74;
  undefined4 local_70;
  undefined4 local_6c;
  int local_68;
  int local_64;
  undefined1 local_5d;
  undefined1 local_5c [12];
  undefined1 local_50 [20];
  undefined1 local_3c [4];
  undefined1 local_38 [8];
  int local_30;
  int local_2c [2];
  int local_24;
  int local_20;
  undefined1 local_1c [12];
  int local_10;
  undefined4 local_8;
  
  local_10 = param_1;
  local_8 = param_2;
  FUN_00406d50(param_2,&DAT_007d9d04,1,0);
  local_5d = 0;
  FUN_004a2144(local_1c);
  FUN_004a2144(local_5c);
  iVar7 = *(int *)(local_10 + 0x14);
  cVar2 = FUN_004a6b30();
  if ((((cVar2 != '\0') && (cVar2 = FUN_004a6b30(), cVar2 != '\0')) &&
      (cVar2 = FUN_004a6b30(), cVar2 != '\0')) && (cVar2 = FUN_004a6b30(), cVar2 != '\0')) {
    local_2c[0] = FUN_00439fec();
    iVar4 = (int)*(uint *)(iVar7 + 4) >> 1;
    if (iVar4 < 0) {
      iVar4 = iVar4 + (uint)((*(uint *)(iVar7 + 4) & 1) != 0);
    }
    local_2c[0] = local_2c[0] + iVar4;
    local_30 = FUN_00439fec();
    iVar4 = (int)*(uint *)(iVar7 + 8) >> 1;
    if (iVar4 < 0) {
      iVar4 = iVar4 + (uint)((*(uint *)(iVar7 + 8) & 1) != 0);
    }
    local_30 = local_30 + iVar4;
    local_20 = FUN_00439fec();
    iVar4 = (int)*(uint *)(iVar7 + 4) >> 1;
    if (iVar4 < 0) {
      iVar4 = iVar4 + (uint)((*(uint *)(iVar7 + 4) & 1) != 0);
    }
    local_20 = local_20 + iVar4;
    local_24 = FUN_00439fec();
    iVar4 = (int)*(uint *)(iVar7 + 8) >> 1;
    if (iVar4 < 0) {
      iVar4 = iVar4 + (uint)((*(uint *)(iVar7 + 8) & 1) != 0);
    }
    local_24 = local_24 + iVar4;
    local_64 = -1;
    local_68 = -1;
    iVar4 = -1;
    do {
      iVar6 = -1;
      do {
        if (((iVar4 != 0) || (iVar6 != 0)) &&
           ((cVar2 = FUN_0050fba0(local_2c[0] + iVar4,0,*(int *)(local_10 + 4) + -1), cVar2 != '\0'
            && ((cVar2 = FUN_0050fba0(local_30 + iVar6,0,*(int *)(local_10 + 8) + -1), cVar2 != '\0'
                && (cVar2 = FUN_0084a7d8(*(undefined4 *)(iVar7 + 0x54),local_2c[0] + iVar4,
                                         local_30 + iVar6), cVar2 == '\0')))))) {
          local_64 = local_2c[0] + iVar4;
          local_68 = local_30 + iVar6;
        }
        iVar6 = iVar6 + 1;
      } while (iVar6 != 2);
      iVar4 = iVar4 + 1;
    } while (iVar4 != 2);
    if ((-1 < local_64) && (-1 < local_68)) {
      local_74 = 0xffffffff;
      iVar4 = FUN_007df278(local_2c,&local_30,&local_74,(short)&stack0xfffffffc);
      iVar6 = FUN_007df278(&local_20,&local_24,&local_74,(short)&stack0xfffffffc);
      if ((iVar4 < 0) || (iVar6 < 0)) {
        *(int *)(local_10 + 0x34) = *(int *)(local_10 + 0x34) + 1;
        uVar1 = *(undefined4 *)(local_10 + 0x34);
        cVar2 = FUN_007df9d0(local_2c[0],local_30,uVar1,&local_70,&local_6c);
        if (cVar2 == '\0') {
          FUN_007df9d0(local_6c,local_70,uVar1,local_3c,local_38);
        }
      }
      local_74 = 0xffffffff;
      iVar4 = FUN_007df278(local_2c,&local_30,&local_74,(short)&stack0xfffffffc);
      uVar8 = SUB42(&stack0xfffffffc,0);
      uStack_8a = (undefined2)((uint)&stack0xfffffffc >> 0x10);
      iVar6 = FUN_007df278(&local_20,&local_24,&local_74);
      if ((iVar4 < 0) || (iVar6 < 0)) {
        FUN_007df0f4();
        FUN_007df0f4();
      }
      else {
        uVar5 = local_2c[0] - local_20 >> 0x1f;
        if (((int)((local_2c[0] - local_20 ^ uVar5) - uVar5) < 2) &&
           (uVar5 = local_30 - local_24 >> 0x1f, (int)((local_30 - local_24 ^ uVar5) - uVar5) < 2))
        {
          FUN_007df0f4();
          FUN_007d93cc(iVar7,local_30,local_2c[0],(short)local_50);
          FUN_004a3910(local_1c,local_50);
          if ((float10)0.0 < in_ST0) {
            FUN_007df0f4();
          }
          FUN_007d93cc(iVar7,local_24,local_20,(short)local_50);
          FUN_004a3910(local_5c,local_50);
          if ((float10)0.0 < in_ST1) {
            FUN_007df0f4();
          }
          FUN_007df0f4();
          return 1;
        }
        if (iVar4 < iVar6) {
          iVar7 = -1;
        }
        else {
          iVar7 = 1;
        }
        iVar3 = FUN_007df3fc(iVar7,local_74,CONCAT22(uStack_8a,uVar8),(short)&stack0xfffffffc);
        if ((iVar3 == 0) ||
           (uVar5 = iVar6 - iVar4 >> 0x1f, (int)((iVar6 - iVar4 ^ uVar5) - uVar5) < iVar3)) {
          iVar3 = FUN_007df3fc(-iVar7,local_74,iVar3,(short)&stack0xfffffffc);
        }
        local_5d = 0 < iVar3;
      }
    }
  }
  return local_5d;
}

