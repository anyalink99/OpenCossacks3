// =============================================================== //
// Anonymous bucket: 0x006dxxxx  (48 functions)
// =============================================================== //
//
// Table of contents:
//   FUN_006d17f0             @ 006d17f0  body=100, c=2/3
//   FUN_006d1854             @ 006d1854  body=3414, c=0/75
//   FUN_006d26b0             @ 006d26b0  body=1033, c=0/37
//   FUN_006d2acc             @ 006d2acc  body=33, c=0/2
//   FUN_006d2af0             @ 006d2af0  body=36, c=1/1
//   FUN_006d2b14             @ 006d2b14  body=33, c=2/2
//   FUN_006d2b38             @ 006d2b38  body=21, c=0/1
//   FUN_006d2b50             @ 006d2b50  body=9, c=1/0
//   FUN_006d2b5c             @ 006d2b5c  body=7, c=8/0
//   FUN_006d2b64             @ 006d2b64  body=50, c=1/3
//   FUN_006d2b98             @ 006d2b98  body=78, c=1/4
//   FUN_006d2be8             @ 006d2be8  body=54, c=0/3
//   FUN_006d2eec             @ 006d2eec  body=457, c=0/5
//   FUN_006d3360             @ 006d3360  body=414, c=0/2
//   FUN_006d4c78             @ 006d4c78  body=2045, c=0/26
//   FUN_006d549c             @ 006d549c  body=916, c=0/22
//   FUN_006d5830             @ 006d5830  body=18, c=2/0
//   FUN_006d5844             @ 006d5844  body=18, c=2/0
//   FUN_006d58b8             @ 006d58b8  body=68, c=0/4
//   FUN_006d5968             @ 006d5968  body=141, c=0/8
//   FUN_006d5c0c             @ 006d5c0c  body=253, c=1/10
//   FUN_006d5e54             @ 006d5e54  body=455, c=1/8
//   FUN_006d6030             @ 006d6030  body=6, c=0/0
//   FUN_006d6038             @ 006d6038  body=7, c=1/0
//   FUN_006d6040             @ 006d6040  body=86, c=4/4
//   FUN_006d6098             @ 006d6098  body=595, c=2/30
//   FUN_006d62ec             @ 006d62ec  body=309, c=2/13
//   FUN_006d6424             @ 006d6424  body=210, c=2/5
//   FUN_006d64f8             @ 006d64f8  body=25, c=1/1
//   FUN_006d6514             @ 006d6514  body=289, c=0/10
//   FUN_006d6638             @ 006d6638  body=131, c=1/4
//   FUN_006d66bc             @ 006d66bc  body=179, c=1/8
//   FUN_006d6770             @ 006d6770  body=108, c=2/5
//   FUN_006d67dc             @ 006d67dc  body=7, c=0/0
//   FUN_006d6984             @ 006d6984  body=214, c=0/4
//   FUN_006d6acc             @ 006d6acc  body=167, c=0/2
//   FUN_006d7fbc             @ 006d7fbc  body=148, c=0/4
//   FUN_006d8050             @ 006d8050  body=31, c=1/1
//   FUN_006d81d4             @ 006d81d4  body=32, c=0/1
//   FUN_006d8620             @ 006d8620  body=140, c=0/2
//   FUN_006d8714             @ 006d8714  body=58, c=4/1
//   FUN_006d875c             @ 006d875c  body=58, c=3/1
//   FUN_006d87a4             @ 006d87a4  body=58, c=5/1
//   FUN_006d8834             @ 006d8834  body=58, c=1/1
//   FUN_006d887c             @ 006d887c  body=58, c=1/1
//   FUN_006d88c4             @ 006d88c4  body=58, c=4/1
//   FUN_006d890c             @ 006d890c  body=58, c=18/1
//   FUN_006d8954             @ 006d8954  body=2984, c=1/0
//
// =============================================================== //

// --- FUN_006d17f0  @006d17f0  body=100  c=2/3 ---
//   callees: FUN_007cfd08, _Behaviour_GetBaseObject, _System_IsClass
//   callers: FUN_006d1854, FUN_006d26b0


undefined4 FUN_006d17f0(void)

{
  bool bVar1;
  undefined *obj;
  int iVar2;
  undefined4 uVar3;
  
  uVar3 = 0;
  obj = (undefined *)_Behaviour_GetBaseObject();
  if (obj != (undefined *)0x0) {
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_007c31ac);
    if (!bVar1) {
      obj = (undefined *)0x0;
    }
    if (obj == (undefined *)0x0) {
      iVar2 = 0;
    }
    else {
      iVar2 = FUN_007cfd08();
    }
    if ((iVar2 == 0) ||
       (bVar1 = _System_IsClass(*(undefined **)(iVar2 + 0x58),(undefined *)&PTR_FUN_0081ee2c),
       !bVar1)) {
      iVar2 = 0;
    }
    else {
      iVar2 = *(int *)(iVar2 + 0x58);
    }
    if (iVar2 != 0) {
      uVar3 = *(undefined4 *)(*(int *)(iVar2 + 0x58) + 400);
    }
  }
  return uVar3;
}


// --- FUN_006d1854  @006d1854  body=3414  c=0/75 ---
//   callees: FUN_004a21c8, FUN_004a2b6c, FUN_004a2c00, FUN_004a2db0, FUN_004a3858, FUN_004a3e0c, FUN_004a3e30, FUN_004a6e64, ... +67 more


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_006d1854(int param_1,int param_2,undefined4 param_3)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  int iVar4;
  undefined4 uVar5;
  undefined4 *puVar6;
  undefined4 *puVar7;
  bool bVar8;
  byte bVar9;
  float10 in_ST1;
  float10 in_ST2;
  float10 in_ST3;
  float afStackY_1944 [1499];
  float fVar10;
  float local_1d4;
  float local_1c0;
  undefined1 local_1b8 [64];
  undefined1 local_178 [16];
  undefined4 local_168;
  undefined4 auStack_164 [7];
  undefined1 local_148 [16];
  undefined4 local_138;
  undefined4 auStack_134 [6];
  float local_11c;
  undefined1 local_118 [16];
  undefined4 local_108;
  undefined4 auStack_104 [7];
  undefined1 local_e8 [16];
  undefined4 local_d8;
  undefined4 auStack_d4 [7];
  undefined1 local_b8 [12];
  undefined4 local_ac;
  undefined4 local_a8;
  undefined4 local_a4;
  undefined4 local_a0;
  undefined4 local_9c;
  undefined4 local_98;
  undefined1 local_94 [12];
  undefined4 local_88;
  undefined4 local_84;
  undefined4 local_80;
  undefined4 local_7c;
  undefined4 local_78;
  undefined4 local_74;
  undefined1 local_70 [16];
  undefined4 local_60;
  undefined4 auStack_5c [6];
  float local_44;
  undefined4 local_40;
  undefined1 local_3c [12];
  undefined4 local_30;
  undefined4 auStack_2c [3];
  undefined1 local_20 [16];
  
  bVar9 = 0;
  *(undefined1 *)(param_1 + 0xa0) = 0;
  if ((*(char *)(param_1 + 0x2c) == '\0') || (*(char *)(param_2 + 0x102) != '\0')) {
    if (*(char *)(param_1 + 0x140) != '\0') {
      FUN_004ccb84(param_1,param_2,param_3,0x3f800000);
    }
  }
  else {
    cVar1 = FUN_006cd448(param_1);
    if ((((cVar1 != '\0') && (iVar2 = FUN_006d17f0(param_1), iVar2 != 0)) &&
        (*(char *)(iVar2 + 0x30) != '\0')) && (cVar1 = FUN_0085aae4(iVar2), cVar1 != '\0')) {
      uVar3 = FUN_0085abf8(iVar2);
      *(undefined4 *)(param_1 + 300) = uVar3;
      *(undefined4 *)(param_1 + 0x134) = *(undefined4 *)(iVar2 + 0x84);
      *(undefined1 *)(param_1 + 0x130) = *(undefined1 *)(iVar2 + 0x81);
      if (*(int *)(param_1 + 300) != 0) {
        FUN_0088f244(*(undefined4 *)(param_2 + 100),iVar2,param_2);
      }
      FUN_0085b184(iVar2,*(undefined4 *)(param_1 + 0x20));
      FUN_0088f1b8(*(undefined4 *)(param_2 + 100),iVar2,param_2,param_1);
      *(undefined1 *)(param_1 + 0xa0) = 1;
    }
    cVar1 = FUN_006cd540(param_1);
    if (cVar1 != '\0') {
      *(bool *)(param_1 + 0x6d) = (*(byte *)(*(int *)(param_2 + 100) + 0x8c) & 0x10) != 0;
      iVar2 = *(int *)(param_2 + 100);
      if ((*(byte *)(iVar2 + 0x8c) & 0x10) == 0) {
        if (*(char *)(param_1 + 0x25) == '\0') {
          if (*(char *)(param_2 + 0x100) != '\0') {
            FUN_0088f0f0(iVar2,4);
          }
        }
        else if (*(char *)(param_1 + 0x25) == '\x01') {
          FUN_0088f0f0(iVar2,4);
        }
      }
      else if (*(char *)(param_1 + 0x25) == '\0') {
        if (*(char *)(param_2 + 0x100) == '\0') {
          FUN_0088f148(iVar2,4);
        }
      }
      else if (*(char *)(param_1 + 0x25) == '\x02') {
        FUN_0088f148(iVar2,4);
      }
      *(undefined1 *)(param_1 + 0xa0) = 1;
    }
    *(char *)(param_1 + 0x68) = -(*(char *)(*(int *)(param_2 + 100) + 0x114) != '\0');
    iVar2 = -(uint)((*(byte *)(*(int *)(param_2 + 100) + 0x8c) & 0x20) != 0);
    *(char *)(param_1 + 0x69) = (char)iVar2;
    if ((char)('\x01' - (*(char *)(param_1 + 0x68) == '\0')) != *(char *)(param_1 + 0x30)) {
      FUN_0088faf8(*(undefined4 *)(param_2 + 100),
                   CONCAT31((int3)((uint)iVar2 >> 8),*(char *)(param_1 + 0x30)));
      *(undefined1 *)(param_1 + 0xa0) = 1;
    }
    if ((*(char *)(param_1 + 0x69) != '\0') != (bool)*(char *)(param_1 + 0x31)) {
      FUN_0088f0e0(*(undefined4 *)(param_2 + 100),5,*(char *)(param_1 + 0x31));
      *(undefined1 *)(param_1 + 0xa0) = 1;
    }
    cVar1 = FUN_006cd468(param_1);
    if ((cVar1 != '\0') && (*(char *)(param_2 + 0x103) == '\0')) {
      *(bool *)(param_1 + 0x6c) = (*(byte *)(*(int *)(param_2 + 100) + 0x8c) & 4) != 0;
      *(bool *)(param_1 + 0x6e) = (*(byte *)(*(int *)(param_2 + 100) + 0x8c) & 1) != 0;
      *(undefined1 *)(param_1 + 0x6f) = *(undefined1 *)(*(int *)(param_2 + 100) + 0x131);
      *(undefined1 *)(param_1 + 0x70) = *(undefined1 *)(*(int *)(param_2 + 100) + 0x133);
      *(undefined1 *)(param_1 + 0x71) = *(undefined1 *)(*(int *)(param_2 + 100) + 0x128);
      *(undefined4 *)(param_1 + 0x74) = *(undefined4 *)(*(int *)(param_2 + 100) + 300);
      switch(*(undefined1 *)(param_1 + 0x24)) {
      case 0:
        FUN_0088f148(*(undefined4 *)(param_2 + 100),2);
        FUN_0088f148(*(undefined4 *)(param_2 + 100),0);
        break;
      case 1:
        FUN_0088f0f0(*(undefined4 *)(param_2 + 100),2);
        FUN_0088f0f0(*(undefined4 *)(param_2 + 100),0);
        FUN_0088fb78(*(undefined4 *)(param_2 + 100),6,7);
        break;
      case 2:
        FUN_0088f0f0(*(undefined4 *)(param_2 + 100),2);
        FUN_0088f0f0(*(undefined4 *)(param_2 + 100),0);
        FUN_0088fb78(*(undefined4 *)(param_2 + 100),6,1);
        break;
      case 3:
        FUN_0088f148(*(undefined4 *)(param_2 + 100),2);
        FUN_0088f148(*(undefined4 *)(param_2 + 100),0);
        FUN_0088f0f0(*(undefined4 *)(param_2 + 100),0);
        FUN_0088fb34(*(undefined4 *)(param_2 + 100),7);
        break;
      case 4:
        FUN_0088f148(*(undefined4 *)(param_2 + 100),2);
        FUN_0088f148(*(undefined4 *)(param_2 + 100),0);
        FUN_0088f0f0(*(undefined4 *)(param_2 + 100),0);
        FUN_0088fb34(*(undefined4 *)(param_2 + 100),7);
        break;
      case 5:
        FUN_0088f0f0(*(undefined4 *)(param_2 + 100),2);
        FUN_0088f0f0(*(undefined4 *)(param_2 + 100),0);
        FUN_0088fb78(*(undefined4 *)(param_2 + 100),4,0);
      }
      *(undefined1 *)(param_1 + 0xa0) = 1;
    }
    cVar1 = FUN_006cd500(param_1);
    if ((cVar1 != '\0') &&
       (bVar8 = (*(byte *)(*(int *)(param_2 + 100) + 0x8c) & 0x80) != 0,
       *(bool *)(param_1 + 0x6b) = bVar8, bVar8)) {
      FUN_0088f148(*(undefined4 *)(param_2 + 100),7);
      *(int *)(param_2 + 0x54) = *(int *)(param_2 + 0x54) + 1;
      *(undefined1 *)(param_1 + 0xa0) = 1;
    }
    iVar2 = FUN_006d2b5c(param_1);
    if (iVar2 < 1) {
      if (*(char *)(param_1 + 0x140) != '\0') {
        FUN_004ccb84(param_1);
      }
    }
    else {
      iVar2 = FUN_006cd708(param_1);
      iVar4 = FUN_006cd744(param_1);
      FUN_006cd7f4(param_1,local_178);
      FUN_006cd834(param_1,&local_168);
      FUN_006cd874(param_1,local_148);
      FUN_006cd8b4(param_1,&local_138);
      FUN_006cd8f4(param_1,local_118);
      FUN_006cd934(param_1,&local_108);
      FUN_006cd974(param_1,local_e8);
      FUN_006cd9b4(param_1,&local_d8);
      FUN_006cd9f4(param_1);
      FUN_006cda30(param_1);
      FUN_006cda6c(param_1);
      uVar3 = FUN_006cda98(param_1);
      FUN_006cdac4(param_1,local_b8);
      FUN_006cdb24(param_1,&local_ac);
      FUN_006cdb84(param_1,local_94);
      FUN_006cdbe4(param_1,&local_88);
      FUN_006cd774(param_1,local_70);
      FUN_006cd7b4(param_1,&local_60);
      FUN_004a6e64();
      local_1d4 = (float)in_ST2;
      if ((((float)in_ST2 == 1.0) || (iVar2 == iVar4)) ||
         (iVar2 = FUN_006d2b5c(param_1), iVar2 == 1)) {
        auStack_164[3] = local_168;
        auStack_164[(uint)bVar9 * -2 + 4] = auStack_164[(uint)bVar9 * -2];
        auStack_164[(uint)bVar9 * -2 + (uint)bVar9 * -2 + 5] =
             auStack_164[(uint)bVar9 * -2 + (uint)bVar9 * -2 + 1];
        (auStack_164 + (uint)bVar9 * -2 + (uint)bVar9 * -2 + 5)[(uint)bVar9 * -2 + 1] =
             (auStack_164 + (uint)bVar9 * -2 + (uint)bVar9 * -2 + 1)[(uint)bVar9 * -2 + 1];
        auStack_134[3] = local_138;
        auStack_134[(uint)bVar9 * -2 + 4] = auStack_134[(uint)bVar9 * -2];
        auStack_134[(uint)bVar9 * -2 + (uint)bVar9 * -2 + 5] =
             auStack_134[(uint)bVar9 * -2 + (uint)bVar9 * -2 + 1];
        (auStack_134 + (uint)bVar9 * -2 + (uint)bVar9 * -2 + 5)[(uint)bVar9 * -2 + 1] =
             (auStack_134 + (uint)bVar9 * -2 + (uint)bVar9 * -2 + 1)[(uint)bVar9 * -2 + 1];
        auStack_104[3] = local_108;
        auStack_104[(uint)bVar9 * -2 + 4] = auStack_104[(uint)bVar9 * -2];
        auStack_104[(uint)bVar9 * -2 + (uint)bVar9 * -2 + 5] =
             auStack_104[(uint)bVar9 * -2 + (uint)bVar9 * -2 + 1];
        (auStack_104 + (uint)bVar9 * -2 + (uint)bVar9 * -2 + 5)[(uint)bVar9 * -2 + 1] =
             (auStack_104 + (uint)bVar9 * -2 + (uint)bVar9 * -2 + 1)[(uint)bVar9 * -2 + 1];
        auStack_d4[3] = local_d8;
        auStack_d4[(uint)bVar9 * -2 + 4] = auStack_d4[(uint)bVar9 * -2];
        auStack_d4[(uint)bVar9 * -2 + (uint)bVar9 * -2 + 5] =
             auStack_d4[(uint)bVar9 * -2 + (uint)bVar9 * -2 + 1];
        (auStack_d4 + (uint)bVar9 * -2 + (uint)bVar9 * -2 + 5)[(uint)bVar9 * -2 + 1] =
             (auStack_d4 + (uint)bVar9 * -2 + (uint)bVar9 * -2 + 1)[(uint)bVar9 * -2 + 1];
        local_a0 = local_ac;
        local_9c = local_a8;
        local_98 = local_a4;
        local_7c = local_88;
        local_78 = local_84;
        local_74 = local_80;
        auStack_5c[3] = local_60;
        auStack_5c[(uint)bVar9 * -2 + 4] = auStack_5c[(uint)bVar9 * -2];
        auStack_5c[(uint)bVar9 * -2 + (uint)bVar9 * -2 + 5] =
             auStack_5c[(uint)bVar9 * -2 + (uint)bVar9 * -2 + 1];
        (auStack_5c + (uint)bVar9 * -2 + (uint)bVar9 * -2 + 5)[(uint)bVar9 * -2 + 1] =
             (auStack_5c + (uint)bVar9 * -2 + (uint)bVar9 * -2 + 1)[(uint)bVar9 * -2 + 1];
        in_ST3 = in_ST1;
      }
      else {
        FUN_004a2db0(local_178,&local_168,auStack_164 + 3,local_1d4);
        FUN_004a2db0(local_148,&local_138,auStack_134 + 3,local_1d4);
        FUN_004a2db0(local_118,&local_108,auStack_104 + 3,local_1d4);
        FUN_004a2db0(local_e8,&local_d8,auStack_d4 + 3,local_1d4);
        FUN_004a2b6c();
        local_40 = uVar3;
        FUN_004a2b6c();
        uVar3 = _System_RoundFloatToInt();
        FUN_004a2c00(local_b8,&local_ac,&local_a0,local_1d4);
        fVar10 = local_1d4;
        FUN_006cdb84(param_1,local_3c);
        FUN_004a2c00(local_3c,&local_88,&local_7c,fVar10);
        FUN_004a2db0(local_70,&local_60,auStack_5c + 3,local_1d4);
      }
      local_1c0 = (float)in_ST3;
      FUN_0088f750(*(undefined4 *)(param_2 + 100),0x404,&local_30);
      puVar6 = (undefined4 *)(param_1 + 0xa8 + (uint)bVar9 * -8);
      *(undefined4 *)(param_1 + 0xa4) = local_30;
      puVar7 = puVar6 + (uint)bVar9 * -2 + 1;
      *puVar6 = auStack_2c[(uint)bVar9 * -2];
      *puVar7 = auStack_2c[(uint)bVar9 * -2 + (uint)bVar9 * -2 + 1];
      puVar7[(uint)bVar9 * -2 + 1] =
           (auStack_2c + (uint)bVar9 * -2 + (uint)bVar9 * -2 + 1)[(uint)bVar9 * -2 + 1];
      FUN_0088f764(*(undefined4 *)(param_2 + 100),0x404,&local_30);
      puVar6 = (undefined4 *)(param_1 + 0xb8 + (uint)bVar9 * -8);
      *(undefined4 *)(param_1 + 0xb4) = local_30;
      puVar7 = puVar6 + (uint)bVar9 * -2 + 1;
      *puVar6 = auStack_2c[(uint)bVar9 * -2];
      *puVar7 = auStack_2c[(uint)bVar9 * -2 + (uint)bVar9 * -2 + 1];
      puVar7[(uint)bVar9 * -2 + 1] =
           (auStack_2c + (uint)bVar9 * -2 + (uint)bVar9 * -2 + 1)[(uint)bVar9 * -2 + 1];
      FUN_0088f778(*(undefined4 *)(param_2 + 100),0x404,&local_30);
      puVar6 = (undefined4 *)(param_1 + 200 + (uint)bVar9 * -8);
      *(undefined4 *)(param_1 + 0xc4) = local_30;
      puVar7 = puVar6 + (uint)bVar9 * -2 + 1;
      *puVar6 = auStack_2c[(uint)bVar9 * -2];
      *puVar7 = auStack_2c[(uint)bVar9 * -2 + (uint)bVar9 * -2 + 1];
      puVar7[(uint)bVar9 * -2 + 1] =
           (auStack_2c + (uint)bVar9 * -2 + (uint)bVar9 * -2 + 1)[(uint)bVar9 * -2 + 1];
      FUN_0088f78c(*(undefined4 *)(param_2 + 100),0x404,&local_30);
      puVar6 = (undefined4 *)(param_1 + 0xd8 + (uint)bVar9 * -8);
      *(undefined4 *)(param_1 + 0xd4) = local_30;
      puVar7 = puVar6 + (uint)bVar9 * -2 + 1;
      *puVar6 = auStack_2c[(uint)bVar9 * -2];
      *puVar7 = auStack_2c[(uint)bVar9 * -2 + (uint)bVar9 * -2 + 1];
      puVar7[(uint)bVar9 * -2 + 1] =
           (auStack_2c + (uint)bVar9 * -2 + (uint)bVar9 * -2 + 1)[(uint)bVar9 * -2 + 1];
      FUN_0088f750(*(undefined4 *)(param_2 + 100),0x405,&local_30);
      puVar6 = (undefined4 *)(param_1 + 0xe8 + (uint)bVar9 * -8);
      *(undefined4 *)(param_1 + 0xe4) = local_30;
      puVar7 = puVar6 + (uint)bVar9 * -2 + 1;
      *puVar6 = auStack_2c[(uint)bVar9 * -2];
      *puVar7 = auStack_2c[(uint)bVar9 * -2 + (uint)bVar9 * -2 + 1];
      puVar7[(uint)bVar9 * -2 + 1] =
           (auStack_2c + (uint)bVar9 * -2 + (uint)bVar9 * -2 + 1)[(uint)bVar9 * -2 + 1];
      FUN_0088f764(*(undefined4 *)(param_2 + 100),0x405,&local_30);
      puVar6 = (undefined4 *)(param_1 + 0xf8 + (uint)bVar9 * -8);
      *(undefined4 *)(param_1 + 0xf4) = local_30;
      puVar7 = puVar6 + (uint)bVar9 * -2 + 1;
      *puVar6 = auStack_2c[(uint)bVar9 * -2];
      *puVar7 = auStack_2c[(uint)bVar9 * -2 + (uint)bVar9 * -2 + 1];
      puVar7[(uint)bVar9 * -2 + 1] =
           (auStack_2c + (uint)bVar9 * -2 + (uint)bVar9 * -2 + 1)[(uint)bVar9 * -2 + 1];
      FUN_0088f778(*(undefined4 *)(param_2 + 100),0x405,&local_30);
      puVar6 = (undefined4 *)(param_1 + 0x108 + (uint)bVar9 * -8);
      *(undefined4 *)(param_1 + 0x104) = local_30;
      puVar7 = puVar6 + (uint)bVar9 * -2 + 1;
      *puVar6 = auStack_2c[(uint)bVar9 * -2];
      *puVar7 = auStack_2c[(uint)bVar9 * -2 + (uint)bVar9 * -2 + 1];
      puVar7[(uint)bVar9 * -2 + 1] =
           (auStack_2c + (uint)bVar9 * -2 + (uint)bVar9 * -2 + 1)[(uint)bVar9 * -2 + 1];
      FUN_0088f78c(*(undefined4 *)(param_2 + 100),0x405,&local_30);
      puVar6 = (undefined4 *)(param_1 + 0x118 + (uint)bVar9 * -8);
      *(undefined4 *)(param_1 + 0x114) = local_30;
      puVar7 = puVar6 + (uint)bVar9 * -2 + 1;
      *puVar6 = auStack_2c[(uint)bVar9 * -2];
      *puVar7 = auStack_2c[(uint)bVar9 * -2 + (uint)bVar9 * -2 + 1];
      puVar7[(uint)bVar9 * -2 + 1] =
           (auStack_2c + (uint)bVar9 * -2 + (uint)bVar9 * -2 + 1)[(uint)bVar9 * -2 + 1];
      uVar5 = FUN_0088f7b4(*(undefined4 *)(param_2 + 100),0x404);
      *(undefined4 *)(param_1 + 0x124) = uVar5;
      uVar5 = FUN_0088f7b4(*(undefined4 *)(param_2 + 100),0x405);
      *(undefined4 *)(param_1 + 0x128) = uVar5;
      cVar1 = FUN_006cd4a8(param_1);
      if (((cVar1 == '\0') || ((*(byte *)(*(int *)(param_2 + 100) + 0x8d) & 1) != 0)) &&
         (cVar1 = FUN_006cd520(param_1), cVar1 == '\0')) {
        cVar1 = FUN_006cd348(param_1);
        if (cVar1 != '\0') {
          cVar1 = FUN_006cd4c8(param_1);
          if (cVar1 != '\0') {
            FUN_0088f608(*(undefined4 *)(param_2 + 100),0x404,auStack_164 + 3);
          }
          cVar1 = FUN_006cd4e4(param_1);
          if (cVar1 != '\0') {
            FUN_0088f608(*(undefined4 *)(param_2 + 100),0x405,auStack_164 + 3);
          }
          *(undefined1 *)(param_1 + 0xa0) = 1;
        }
        cVar1 = FUN_006cd368(param_1);
        if (cVar1 != '\0') {
          cVar1 = FUN_006cd4c8(param_1);
          if (cVar1 != '\0') {
            FUN_0088f650(*(undefined4 *)(param_2 + 100),0x404,auStack_134 + 3);
          }
          cVar1 = FUN_006cd4e4(param_1);
          if (cVar1 != '\0') {
            FUN_0088f650(*(undefined4 *)(param_2 + 100),0x405,auStack_134 + 3);
          }
          *(undefined4 *)(param_1 + 0x98) = *(undefined4 *)(*(int *)(param_2 + 100) + 300);
          *(undefined1 *)(param_1 + 0x79) = *(undefined1 *)(*(int *)(param_2 + 100) + 0x128);
          iVar2 = *(int *)(param_2 + 100);
          if ((((*(byte *)(iVar2 + 0x8c) & 4) != 0) &&
              ((*(byte *)(*(int *)(param_2 + 100) + 0x8c) & 1) != 0)) &&
             ((*(char *)(param_2 + 0x103) == '\0' &&
              ((float10)local_11c < _DAT_006d26a4 + (float10)*(float *)(param_1 + 0x98))))) {
            FUN_0088fb34(iVar2,CONCAT31((int3)((uint)iVar2 >> 8),*(undefined1 *)(param_1 + 0x79)));
          }
          if (*(char *)(param_1 + 0x140) != '\0') {
            FUN_004ccb84(param_1);
          }
          *(undefined1 *)(param_1 + 0xa0) = 1;
        }
        cVar1 = FUN_006cd388(param_1);
        if (cVar1 != '\0') {
          cVar1 = FUN_006cd4c8(param_1);
          if (cVar1 != '\0') {
            FUN_0088f5c0(*(undefined4 *)(param_2 + 100),0x404,auStack_104 + 3);
          }
          cVar1 = FUN_006cd4e4(param_1);
          if (cVar1 != '\0') {
            FUN_0088f5c0(*(undefined4 *)(param_2 + 100),0x405,auStack_104 + 3);
          }
          *(undefined1 *)(param_1 + 0xa0) = 1;
        }
        cVar1 = FUN_006cd3a8(param_1);
        if (cVar1 != '\0') {
          cVar1 = FUN_006cd4c8(param_1);
          if (cVar1 != '\0') {
            FUN_0088f698(*(undefined4 *)(param_2 + 100),0x404,auStack_d4 + 3);
          }
          cVar1 = FUN_006cd4e4(param_1);
          if (cVar1 != '\0') {
            FUN_0088f698(*(undefined4 *)(param_2 + 100),0x405,auStack_d4 + 3);
          }
          *(undefined1 *)(param_1 + 0xa0) = 1;
        }
        cVar1 = FUN_006cd3c8(param_1);
        if (cVar1 != '\0') {
          cVar1 = FUN_006cd4c8(param_1);
          if (cVar1 != '\0') {
            FUN_0088f6e0(*(undefined4 *)(param_2 + 100),0x404);
          }
          cVar1 = FUN_006cd4e4(param_1);
          if (cVar1 != '\0') {
            FUN_0088f6e0(*(undefined4 *)(param_2 + 100),0x405);
          }
          *(undefined4 *)(param_1 + 0x9c) = *(undefined4 *)(*(int *)(param_2 + 100) + 300);
          *(undefined1 *)(param_1 + 0x7a) = *(undefined1 *)(*(int *)(param_2 + 100) + 0x128);
          iVar2 = *(int *)(param_2 + 100);
          if (((((*(byte *)(iVar2 + 0x8c) & 4) != 0) &&
               ((*(byte *)(*(int *)(param_2 + 100) + 0x8c) & 1) != 0)) &&
              (*(char *)(param_2 + 0x103) == '\0')) &&
             ((float10)local_1c0 < _DAT_006d26a4 + (float10)*(float *)(param_1 + 0x9c))) {
            FUN_0088fb34(iVar2,CONCAT31((int3)((uint)iVar2 >> 8),*(undefined1 *)(param_1 + 0x7a)));
          }
          if (*(char *)(param_1 + 0x140) != '\0') {
            FUN_004ccb84(param_1);
          }
          *(undefined1 *)(param_1 + 0xa0) = 1;
        }
        cVar1 = FUN_006cd3e8(param_1);
        if (cVar1 != '\0') {
          cVar1 = FUN_006cd4c8(param_1);
          if (cVar1 != '\0') {
            FUN_0088f720(*(undefined4 *)(param_2 + 100),0x404,uVar3);
          }
          cVar1 = FUN_006cd4e4(param_1);
          if (cVar1 != '\0') {
            FUN_0088f720(*(undefined4 *)(param_2 + 100),0x405,uVar3);
          }
          *(undefined1 *)(param_1 + 0xa0) = 1;
        }
        cVar1 = FUN_006cd488(param_1);
        if (cVar1 != '\0') {
          *(bool *)(param_1 + 0x6a) = (*(byte *)(*(int *)(param_2 + 100) + 0x8c) & 8) != 0;
          *(undefined4 *)(param_1 + 0x80) = *(undefined4 *)(*(int *)(param_2 + 100) + 0x150);
          *(undefined4 *)(param_1 + 0x7c) = *(undefined4 *)(*(int *)(param_2 + 100) + 0x154);
          glGetFloatv();
          FUN_0088f0f0(*(undefined4 *)(param_2 + 100),3);
          FUN_0088fc8c(*(undefined4 *)(param_2 + 100),0x408,0x1602);
          glColor4fv();
          *(undefined4 *)(param_1 + 0x94) = *(undefined4 *)(*(int *)(param_2 + 100) + 300);
          *(undefined1 *)(param_1 + 0x78) = *(undefined1 *)(*(int *)(param_2 + 100) + 0x128);
          iVar2 = *(int *)(param_2 + 100);
          if ((((*(byte *)(iVar2 + 0x8c) & 4) != 0) &&
              ((*(byte *)(*(int *)(param_2 + 100) + 0x8c) & 1) != 0)) &&
             ((*(char *)(param_2 + 0x103) == '\0' &&
              ((float10)local_44 < _DAT_006d26a4 + (float10)*(float *)(param_1 + 0x94))))) {
            FUN_0088fb34(iVar2,CONCAT31((int3)((uint)iVar2 >> 8),*(undefined1 *)(param_1 + 0x78)));
          }
          if (*(char *)(param_1 + 0x140) != '\0') {
            FUN_004ccb84(param_1);
          }
          *(undefined1 *)(param_1 + 0xa0) = 1;
        }
      }
      else {
        *(bool *)(param_1 + 0x6a) = (*(byte *)(*(int *)(param_2 + 100) + 0x8c) & 8) != 0;
        *(undefined4 *)(param_1 + 0x80) = *(undefined4 *)(*(int *)(param_2 + 100) + 0x150);
        *(undefined4 *)(param_1 + 0x7c) = *(undefined4 *)(*(int *)(param_2 + 100) + 0x154);
        glGetFloatv();
        FUN_0088f0f0(*(undefined4 *)(param_2 + 100),3);
        FUN_0088fc8c(*(undefined4 *)(param_2 + 100),0x408,0x1602);
        glColor4fv();
        *(undefined4 *)(param_1 + 0x94) = *(undefined4 *)(*(int *)(param_2 + 100) + 300);
        *(undefined1 *)(param_1 + 0x78) = *(undefined1 *)(*(int *)(param_2 + 100) + 0x128);
        iVar2 = *(int *)(param_2 + 100);
        if ((((*(byte *)(iVar2 + 0x8c) & 4) != 0) &&
            ((*(byte *)(*(int *)(param_2 + 100) + 0x8c) & 1) != 0)) &&
           ((*(char *)(param_2 + 0x103) == '\0' &&
            ((float10)local_44 < _DAT_006d26a4 + (float10)*(float *)(param_1 + 0x94))))) {
          FUN_0088fb34(iVar2,CONCAT31((int3)((uint)iVar2 >> 8),*(undefined1 *)(param_1 + 0x78)));
        }
        if (*(char *)(param_1 + 0x140) != '\0') {
          FUN_004ccb84(param_1);
        }
        *(undefined1 *)(param_1 + 0xa0) = 1;
      }
      cVar1 = FUN_006cd408(param_1);
      if ((cVar1 != '\0') || (cVar1 = FUN_006cd428(param_1), cVar1 != '\0')) {
        cVar1 = FUN_006cd408(param_1);
        if (cVar1 == '\0') {
          local_a0 = *(undefined4 *)PTR_DAT_008fc308;
          local_9c = *(undefined4 *)(PTR_DAT_008fc308 + 4);
          local_98 = *(undefined4 *)(PTR_DAT_008fc308 + 8);
        }
        cVar1 = FUN_006cd428(param_1);
        if (cVar1 == '\0') {
          local_7c = *(undefined4 *)PTR_DAT_008fba84;
          local_78 = *(undefined4 *)(PTR_DAT_008fba84 + 4);
          local_74 = *(undefined4 *)(PTR_DAT_008fba84 + 8);
        }
        cVar1 = FUN_004a3858(PTR_DAT_008fc308,&local_a0);
        if ((cVar1 == '\0') || (cVar1 = FUN_004a3858(PTR_DAT_008fba84,&local_7c), cVar1 == '\0')) {
          bVar8 = false;
          FUN_004a21c8(&local_a0,&local_30);
          puVar6 = &local_30;
          FUN_004a21c8(&local_7c,local_20);
          FUN_004a3e30(local_20,puVar6,local_1b8);
        }
        else {
          bVar8 = true;
        }
        if (!bVar8) {
          *(undefined1 *)(param_1 + 0xa0) = 1;
          FUN_0088f8f0(*(undefined4 *)(param_2 + 100),local_1b8);
        }
      }
    }
    cVar1 = FUN_004a3858(PTR_DAT_008fc308,param_1 + 0x40);
    if (cVar1 == '\0') {
      FUN_004a3e0c(param_1 + 0x40,local_1b8);
      FUN_0088f918(*(undefined4 *)(param_2 + 100),local_1b8);
      *(undefined1 *)(param_1 + 0xa0) = 1;
    }
  }
  return;
}


// --- FUN_006d26b0  @006d26b0  body=1033  c=0/37 ---
//   callees: FUN_004a3858, FUN_006cd348, FUN_006cd368, FUN_006cd388, FUN_006cd3a8, FUN_006cd3c8, FUN_006cd3e8, FUN_006cd408, ... +29 more


void FUN_006d26b0(int param_1,int param_2)

{
  char cVar1;
  int iVar2;
  bool bVar3;
  
  if (*(char *)(param_1 + 0xa0) == '\0') goto LAB_006d2aae;
  cVar1 = FUN_004a3858(PTR_DAT_008fc308,param_1 + 0x40);
  if (cVar1 == '\0') {
    FUN_0088f940(*(undefined4 *)(param_2 + 100));
  }
  iVar2 = FUN_006d2b5c(param_1);
  if (0 < iVar2) {
    cVar1 = FUN_006cd408(param_1);
    if (cVar1 == '\0') {
      cVar1 = FUN_006cd428(param_1);
      if (cVar1 != '\0') goto LAB_006d2702;
    }
    else {
LAB_006d2702:
      FUN_0088f940(*(undefined4 *)(param_2 + 100));
    }
    cVar1 = FUN_006cd4a8(param_1);
    if ((cVar1 == '\0') || ((*(byte *)(*(int *)(param_2 + 100) + 0x8d) & 1) != 0)) {
      cVar1 = FUN_006cd520(param_1);
      if (cVar1 == '\0') {
        cVar1 = FUN_006cd348(param_1);
        if (cVar1 != '\0') {
          cVar1 = FUN_006cd4c8(param_1);
          if (cVar1 != '\0') {
            FUN_0088f608(*(undefined4 *)(param_2 + 100),0x404,param_1 + 0xb4);
          }
          cVar1 = FUN_006cd4e4(param_1);
          if (cVar1 != '\0') {
            FUN_0088f608(*(undefined4 *)(param_2 + 100),0x405,param_1 + 0xf4);
          }
        }
        cVar1 = FUN_006cd368(param_1);
        if (cVar1 != '\0') {
          cVar1 = FUN_006cd4c8(param_1);
          if (cVar1 != '\0') {
            FUN_0088f650(*(undefined4 *)(param_2 + 100),0x404,param_1 + 0xc4);
          }
          cVar1 = FUN_006cd4e4(param_1);
          if (cVar1 != '\0') {
            FUN_0088f650(*(undefined4 *)(param_2 + 100),0x405,param_1 + 0x104);
          }
          FUN_0088fb34(*(undefined4 *)(param_2 + 100),*(undefined1 *)(param_1 + 0x79));
        }
        cVar1 = FUN_006cd388(param_1);
        if (cVar1 != '\0') {
          cVar1 = FUN_006cd4c8(param_1);
          if (cVar1 != '\0') {
            FUN_0088f5c0(*(undefined4 *)(param_2 + 100),0x404,param_1 + 0xa4);
          }
          cVar1 = FUN_006cd4e4(param_1);
          if (cVar1 != '\0') {
            FUN_0088f5c0(*(undefined4 *)(param_2 + 100),0x405,param_1 + 0xe4);
          }
        }
        cVar1 = FUN_006cd3a8(param_1);
        if (cVar1 != '\0') {
          cVar1 = FUN_006cd4c8(param_1);
          if (cVar1 != '\0') {
            FUN_0088f698(*(undefined4 *)(param_2 + 100),0x404,param_1 + 0xd4);
          }
          cVar1 = FUN_006cd4e4(param_1);
          if (cVar1 != '\0') {
            FUN_0088f698(*(undefined4 *)(param_2 + 100),0x405,param_1 + 0x114);
          }
        }
        cVar1 = FUN_006cd3c8(param_1);
        if (cVar1 != '\0') {
          cVar1 = FUN_006cd4c8(param_1);
          if (cVar1 != '\0') {
            FUN_0088f650(*(undefined4 *)(param_2 + 100),0x404,param_1 + 0xc4);
          }
          cVar1 = FUN_006cd4e4(param_1);
          if (cVar1 != '\0') {
            FUN_0088f650(*(undefined4 *)(param_2 + 100),0x405,param_1 + 0x104);
          }
          FUN_0088fb34(*(undefined4 *)(param_2 + 100),*(undefined1 *)(param_1 + 0x7a));
        }
        cVar1 = FUN_006cd3e8(param_1);
        if (cVar1 != '\0') {
          cVar1 = FUN_006cd4c8(param_1);
          if (cVar1 != '\0') {
            FUN_0088f720(*(undefined4 *)(param_2 + 100),0x404,*(undefined4 *)(param_1 + 0x124));
          }
          cVar1 = FUN_006cd4e4(param_1);
          if (cVar1 != '\0') {
            FUN_0088f720(*(undefined4 *)(param_2 + 100),0x405,*(undefined4 *)(param_1 + 0x128));
          }
        }
        cVar1 = FUN_006cd488(param_1);
        if (cVar1 != '\0') {
          glColor4fv();
          FUN_0088fc8c(*(undefined4 *)(param_2 + 100),*(undefined4 *)(param_1 + 0x80),
                       *(undefined4 *)(param_1 + 0x7c));
          FUN_0088f0e0(*(undefined4 *)(param_2 + 100),3,*(undefined1 *)(param_1 + 0x6a));
          FUN_0088fb34(*(undefined4 *)(param_2 + 100),*(undefined1 *)(param_1 + 0x78));
        }
        goto LAB_006d297e;
      }
    }
    glColor4fv();
    FUN_0088fc8c(*(undefined4 *)(param_2 + 100),*(undefined4 *)(param_1 + 0x80),
                 *(undefined4 *)(param_1 + 0x7c));
    FUN_0088f0e0(*(undefined4 *)(param_2 + 100),3,*(undefined1 *)(param_1 + 0x6a));
    FUN_0088fb34(*(undefined4 *)(param_2 + 100),*(undefined1 *)(param_1 + 0x78));
  }
LAB_006d297e:
  cVar1 = FUN_006cd500(param_1);
  if ((cVar1 != '\0') && (*(char *)(param_1 + 0x6b) != '\0')) {
    if (0 < *(int *)(param_2 + 0x54)) {
      *(int *)(param_2 + 0x54) = *(int *)(param_2 + 0x54) + -1;
    }
    if (*(int *)(param_2 + 0x54) == 0) {
      FUN_0088f0f0(*(undefined4 *)(param_2 + 100),7);
    }
  }
  cVar1 = FUN_006cd468(param_1);
  if ((cVar1 != '\0') && (*(char *)(param_2 + 0x103) == '\0')) {
    FUN_0088f0e0(*(undefined4 *)(param_2 + 100),2,*(undefined1 *)(param_1 + 0x6c));
    FUN_0088f0e0(*(undefined4 *)(param_2 + 100),0,*(undefined1 *)(param_1 + 0x6e));
    FUN_0088fb78(*(undefined4 *)(param_2 + 100),*(undefined1 *)(param_1 + 0x6f),
                 *(undefined1 *)(param_1 + 0x70));
    FUN_0088fb34(*(undefined4 *)(param_2 + 100),*(undefined1 *)(param_1 + 0x71));
  }
  bVar3 = *(char *)(param_1 + 0x69) != '\0';
  if (bVar3 != (bool)*(char *)(param_1 + 0x31)) {
    FUN_0088f0e0(*(undefined4 *)(param_2 + 100),5,bVar3);
  }
  bVar3 = *(char *)(param_1 + 0x68) != '\0';
  if (bVar3 != (bool)*(char *)(param_1 + 0x30)) {
    FUN_0088faf8(*(undefined4 *)(param_2 + 100),bVar3);
  }
  cVar1 = FUN_006cd540(param_1);
  if ((cVar1 != '\0') &&
     (((*(byte *)(*(int *)(param_2 + 100) + 0x8c) & 0x10) != 0) != (bool)*(char *)(param_1 + 0x6d)))
  {
    FUN_0088f0e0(*(undefined4 *)(param_2 + 100),4,*(undefined1 *)(param_1 + 0x6d));
  }
  cVar1 = FUN_006cd448(param_1);
  if (cVar1 != '\0') {
    iVar2 = FUN_006d17f0(param_1);
    if ((iVar2 != 0) && (*(char *)(iVar2 + 0x30) != '\0')) {
      cVar1 = FUN_0085aae4(iVar2);
      if (cVar1 != '\0') {
        FUN_0088f244(*(undefined4 *)(param_2 + 100),iVar2,param_2);
        if (*(int *)(param_1 + 300) != 0) {
          *(undefined4 *)(iVar2 + 0x84) = *(undefined4 *)(param_1 + 0x134);
          FUN_0085ab7c(iVar2,*(undefined1 *)(param_1 + 0x130));
          FUN_0088f1b8(*(undefined4 *)(param_2 + 100),iVar2,param_2,param_1);
        }
      }
    }
  }
LAB_006d2aae:
  *(undefined1 *)(param_1 + 0xa0) = 0;
  return;
}


// --- FUN_006d2acc  @006d2acc  body=33  c=0/2 ---
//   callees: FUN_004ccb84, FUN_006cdd50


void FUN_006d2acc(int param_1,undefined4 param_2,undefined4 param_3)

{
  if (*(char *)(param_1 + 0x140) != '\0') {
    FUN_004ccb84(param_1,param_2,param_3,0x3f800000);
  }
  FUN_006cdd50(param_1);
  return;
}


// --- FUN_006d2af0  @006d2af0  body=36  c=1/1 ---
//   callees: _Collection_GetItem
//   callers: FUN_006d62ec


undefined * FUN_006d2af0(int param_1,int param_2)

{
  undefined *puVar1;
  
  if ((-1 < param_2) && (param_2 < *(int *)(*(int *)(param_1 + 0x18) + 0xc))) {
    puVar1 = _Collection_GetItem(*(TCollection_Internal **)(param_1 + 0x18),param_2);
    return puVar1;
  }
  return (undefined *)0x0;
}


// --- FUN_006d2b14  @006d2b14  body=33  c=2/2 ---
//   callees: FUN_006ccc24, _Collection_Add
//   callers: FUN_006d6098, FUN_006d62ec


undefined * FUN_006d2b14(int param_1)

{
  undefined *value;
  
  value = (undefined *)FUN_006ccc24(&DAT_006c88fc,1);
  _Collection_Add(*(TCollection_Internal **)(param_1 + 0x18),value);
  return value;
}


// --- FUN_006d2b38  @006d2b38  body=21  c=0/1 ---
//   callees: FUN_0089e128


void FUN_006d2b38(int param_1,int param_2)

{
  if ((-1 < param_2) && (param_2 < *(int *)(*(int *)(param_1 + 0x18) + 0xc))) {
    FUN_0089e128(*(undefined4 *)(param_1 + 0x18));
  }
  return;
}


// --- FUN_006d2b50  @006d2b50  body=9  c=1/0 ---
//   callers: FUN_006d6098


void FUN_006d2b50(int param_1)

{
  (**(code **)(**(int **)(param_1 + 0x18) + 0x4c))();
  return;
}


// --- FUN_006d2b5c  @006d2b5c  body=7  c=8/0 ---
//   callers: FUN_006cd560, FUN_006cd6bc, FUN_006cd708, FUN_006cd744, FUN_006cdfc0, FUN_006d1854, FUN_006d26b0, FUN_006d62ec


undefined4 FUN_006d2b5c(int param_1)

{
  return *(undefined4 *)(*(int *)(param_1 + 0x18) + 0xc);
}


// --- FUN_006d2b64  @006d2b64  body=50  c=1/3 ---
//   callees: FUN_004a2b6c, FUN_006cd9f4, FUN_006cda30
//   callers: FUN_006d66bc


void FUN_006d2b64(undefined4 param_1,undefined4 param_2,undefined4 param_3)

{
  FUN_006cd9f4(param_1,param_2,param_3,param_3);
  FUN_006cda30(param_1);
  FUN_004a2b6c();
  return;
}


// --- FUN_006d2b98  @006d2b98  body=78  c=1/4 ---
//   callees: FUN_00568c70, _Behaviour_GetBaseObject, _System_IsClass, thunk_FUN_004047b0
//   callers: FUN_006d2be8


undefined4 FUN_006d2b98(void)

{
  bool bVar1;
  char cVar2;
  undefined4 *obj;
  undefined4 uVar3;
  
  uVar3 = 0;
  obj = (undefined4 *)_Behaviour_GetBaseObject();
  if (obj != (undefined4 *)0x0) {
    bVar1 = _System_IsClass((undefined *)obj,(undefined *)&PTR_FUN_007c31ac);
    if (bVar1) {
      uVar3 = FUN_00568c70(obj[0x29]);
    }
    else {
      cVar2 = thunk_FUN_004047b0(*obj,&PTR_FUN_004c6df8);
      if (cVar2 != '\0') {
        uVar3 = *(undefined4 *)(obj[0x28] + 0x38);
      }
    }
  }
  return uVar3;
}


// --- FUN_006d2be8  @006d2be8  body=54  c=0/3 ---
//   callees: FUN_004f0d48, FUN_006d2b98, _System_LStrAsg


void FUN_006d2be8(int param_1,char *param_2)

{
  int iVar1;
  undefined4 uVar2;
  
  _System_LStrAsg((char **)(param_1 + 0x14),param_2);
  iVar1 = FUN_006d2b98(param_1);
  if (iVar1 != 0) {
    uVar2 = FUN_004f0d48(*(undefined4 *)(iVar1 + 0x34),*(undefined4 *)(param_1 + 0x14));
    *(undefined4 *)(param_1 + 0x18) = uVar2;
    return;
  }
  *(undefined4 *)(param_1 + 0x18) = 0;
  return;
}


// --- FUN_006d2eec  @006d2eec  body=457  c=0/5 ---
//   callees: FUN_004cc9a4, _System_FillMem, _System_FinalizeRecord, _System_LStrClr, _TObject_AfterConstructionFrame


undefined * FUN_006d2eec(undefined *param_1,char param_2,undefined4 param_3)

{
  undefined4 extraout_ECX;
  char extraout_DL;
  char cVar1;
  undefined4 *puVar2;
  undefined4 *puVar3;
  undefined4 *in_FS_OFFSET;
  byte bVar4;
  undefined4 uStack_1c;
  
  bVar4 = 0;
  cVar1 = '\0';
  if (param_2 != '\0') {
    param_1 = (undefined *)_TObject_AfterConstructionFrame();
    param_3 = extraout_ECX;
    cVar1 = extraout_DL;
  }
  param_1[0x10] = 1;
  param_1[0x11] = 3;
  _System_LStrClr((char **)(param_1 + 0x14));
  *(undefined4 *)(param_1 + 0x18) = 0;
  puVar3 = (undefined4 *)(param_1 + (uint)bVar4 * -8 + 0x20);
  puVar2 = (undefined4 *)(PTR_DAT_008fcac0 + (uint)bVar4 * -8 + 4);
  *(undefined4 *)(param_1 + 0x1c) = *(undefined4 *)PTR_DAT_008fcac0;
  *puVar3 = *puVar2;
  puVar3[(uint)bVar4 * -2 + 1] = puVar2[(uint)bVar4 * -2 + 1];
  (puVar3 + (uint)bVar4 * -2 + 1)[(uint)bVar4 * -2 + 1] =
       (puVar2 + (uint)bVar4 * -2 + 1)[(uint)bVar4 * -2 + 1];
  puVar3 = (undefined4 *)(param_1 + (uint)bVar4 * -8 + 0x30);
  puVar2 = (undefined4 *)(PTR_DAT_008fbd2c + (uint)bVar4 * -8 + 4);
  *(undefined4 *)(param_1 + 0x2c) = *(undefined4 *)PTR_DAT_008fbd2c;
  *puVar3 = *puVar2;
  puVar3[(uint)bVar4 * -2 + 1] = puVar2[(uint)bVar4 * -2 + 1];
  (puVar3 + (uint)bVar4 * -2 + 1)[(uint)bVar4 * -2 + 1] =
       (puVar2 + (uint)bVar4 * -2 + 1)[(uint)bVar4 * -2 + 1];
  puVar3 = (undefined4 *)(param_1 + (uint)bVar4 * -8 + 0x40);
  puVar2 = (undefined4 *)(PTR_DAT_008fc9dc + (uint)bVar4 * -8 + 4);
  *(undefined4 *)(param_1 + 0x3c) = *(undefined4 *)PTR_DAT_008fc9dc;
  *puVar3 = *puVar2;
  puVar3[(uint)bVar4 * -2 + 1] = puVar2[(uint)bVar4 * -2 + 1];
  (puVar3 + (uint)bVar4 * -2 + 1)[(uint)bVar4 * -2 + 1] =
       (puVar2 + (uint)bVar4 * -2 + 1)[(uint)bVar4 * -2 + 1];
  puVar3 = (undefined4 *)(param_1 + (uint)bVar4 * -8 + 0x50);
  puVar2 = (undefined4 *)(PTR_DAT_008fc9dc + (uint)bVar4 * -8 + 4);
  *(undefined4 *)(param_1 + 0x4c) = *(undefined4 *)PTR_DAT_008fc9dc;
  *puVar3 = *puVar2;
  puVar3[(uint)bVar4 * -2 + 1] = puVar2[(uint)bVar4 * -2 + 1];
  (puVar3 + (uint)bVar4 * -2 + 1)[(uint)bVar4 * -2 + 1] =
       (puVar2 + (uint)bVar4 * -2 + 1)[(uint)bVar4 * -2 + 1];
  *(undefined4 *)(param_1 + 0x5c) = 0x3f800000;
  *(undefined4 *)(param_1 + 0x60) = 1;
  puVar3 = (undefined4 *)(param_1 + (uint)bVar4 * -8 + 0x68);
  puVar2 = (undefined4 *)(PTR_DAT_008fce14 + (uint)bVar4 * -8 + 4);
  *(undefined4 *)(param_1 + 100) = *(undefined4 *)PTR_DAT_008fce14;
  *puVar3 = *puVar2;
  puVar3[(uint)bVar4 * -2 + 1] = puVar2[(uint)bVar4 * -2 + 1];
  (puVar3 + (uint)bVar4 * -2 + 1)[(uint)bVar4 * -2 + 1] =
       (puVar2 + (uint)bVar4 * -2 + 1)[(uint)bVar4 * -2 + 1];
  param_1[0x74] = 1;
  param_1[0x75] = 1;
  param_1[0x76] = 0;
  param_1[0x77] = 1;
  param_1[0x78] = 1;
  param_1[0x79] = 0;
  param_1[0x7a] = 0;
  param_1[0x7b] = 0;
  param_1[0x7c] = 0;
  param_1[0x7d] = 0;
  param_1[0x7e] = 1;
  param_1[0x7f] = 1;
  param_1[0x80] = 1;
  param_1[0x81] = 0;
  param_1[0x82] = 0;
  param_1[0x83] = 0;
  param_1[0x84] = 0;
  param_1[0x85] = 0;
  param_1[0x86] = 0;
  param_1[0x87] = 0;
  param_1[0x88] = 1;
  param_1[0x89] = 0;
  param_1[0x8a] = 1;
  param_1[0x8b] = 1;
  param_1[0x8c] = 1;
  param_1[0x8d] = 1;
  *(undefined4 *)(param_1 + 0x90) = 0;
  *(undefined4 *)(param_1 + 0x94) = 0;
  *(undefined4 *)(param_1 + 0x98) = 0;
  *(undefined4 *)(param_1 + 0x9c) = 0;
  param_1[0xa0] = 0;
  _System_FillMem(param_1 + 0xa4,0x80,0);
  _System_FillMem(param_1 + 0x124,8,0);
  param_1[300] = 0;
  *(undefined4 *)(param_1 + 0x130) = 0;
  *(undefined4 *)(param_1 + 0x134) = 0;
  puVar3 = (undefined4 *)(param_1 + (uint)bVar4 * -8 + 0x13c);
  puVar2 = (undefined4 *)(PTR_DAT_008fce14 + (uint)bVar4 * -8 + 4);
  *(undefined4 *)(param_1 + 0x138) = *(undefined4 *)PTR_DAT_008fce14;
  *puVar3 = *puVar2;
  puVar3[(uint)bVar4 * -2 + 1] = puVar2[(uint)bVar4 * -2 + 1];
  (puVar3 + (uint)bVar4 * -2 + 1)[(uint)bVar4 * -2 + 1] =
       (puVar2 + (uint)bVar4 * -2 + 1)[(uint)bVar4 * -2 + 1];
  *(undefined4 *)(param_1 + 0x148) = 0;
  FUN_004cc9a4(param_1,0,param_3);
  if (cVar1 != '\0') {
    _System_FinalizeRecord(param_1);
    *in_FS_OFFSET = uStack_1c;
  }
  return param_1;
}


// --- FUN_006d3360  @006d3360  body=414  c=0/2 ---
//   callees: FUN_004cc92c, _System_LStrEqu


void FUN_006d3360(int param_1,char *param_2,undefined4 param_3)

{
  bool bVar1;
  undefined1 uVar2;
  
  bVar1 = _System_LStrEqu(param_2,"Multitexture");
  uVar2 = (undefined1)param_3;
  if (bVar1) {
    *(undefined1 *)(param_1 + 0x10) = uVar2;
  }
  else {
    bVar1 = _System_LStrEqu(param_2,"UseAmbient");
    if (bVar1) {
      *(undefined1 *)(param_1 + 0x76) = uVar2;
    }
    else {
      bVar1 = _System_LStrEqu(param_2,"UseDiffuse");
      if (bVar1) {
        *(undefined1 *)(param_1 + 0x77) = uVar2;
      }
      else {
        bVar1 = _System_LStrEqu(param_2,"UseEmission");
        if (bVar1) {
          *(undefined1 *)(param_1 + 0x78) = uVar2;
        }
        else {
          bVar1 = _System_LStrEqu(param_2,"UseSpecular");
          if (bVar1) {
            *(undefined1 *)(param_1 + 0x79) = uVar2;
          }
          else {
            bVar1 = _System_LStrEqu(param_2,"UseAlphaChannel");
            if (bVar1) {
              *(undefined1 *)(param_1 + 0x7a) = uVar2;
            }
            else {
              bVar1 = _System_LStrEqu(param_2,"UseShininess");
              if (bVar1) {
                *(undefined1 *)(param_1 + 0x7b) = uVar2;
              }
              else {
                bVar1 = _System_LStrEqu(param_2,"UseBlendMode");
                if (bVar1) {
                  *(undefined1 *)(param_1 + 0x7c) = uVar2;
                }
                else {
                  bVar1 = _System_LStrEqu(param_2,"UseColor");
                  if (bVar1) {
                    *(undefined1 *)(param_1 + 0x7d) = uVar2;
                  }
                  else {
                    bVar1 = _System_LStrEqu(param_2,"UseJustColorIfNoLight");
                    if (bVar1) {
                      *(undefined1 *)(param_1 + 0x7e) = uVar2;
                    }
                    else {
                      bVar1 = _System_LStrEqu(param_2,"UseFrontFace");
                      if (bVar1) {
                        *(undefined1 *)(param_1 + 0x7f) = uVar2;
                      }
                      else {
                        bVar1 = _System_LStrEqu(param_2,"UseBackFace");
                        if (bVar1) {
                          *(undefined1 *)(param_1 + 0x80) = uVar2;
                        }
                        else {
                          bVar1 = _System_LStrEqu(param_2,"UseIgnoreFog");
                          if (bVar1) {
                            *(undefined1 *)(param_1 + 0x81) = uVar2;
                          }
                          else {
                            bVar1 = _System_LStrEqu(param_2,"UseNoLighting");
                            if (bVar1) {
                              *(undefined1 *)(param_1 + 0x82) = uVar2;
                            }
                            else {
                              bVar1 = _System_LStrEqu(param_2,"UseCullFace");
                              if (bVar1) {
                                *(undefined1 *)(param_1 + 0x83) = uVar2;
                              }
                              else {
                                bVar1 = _System_LStrEqu(param_2,"RenderDeferred");
                                if ((!bVar1) &&
                                   (bVar1 = _System_LStrEqu(param_2,"Deferred"), !bVar1)) {
                                  return;
                                }
                                FUN_004cc92c(param_1,param_3);
                              }
                            }
                          }
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
  }
  return;
}


// --- FUN_006d4c78  @006d4c78  body=2045  c=0/26 ---
//   callees: FUN_004be924, FUN_004be9f8, FUN_004ecbb8, FUN_004ef158, FUN_004f00dc, FUN_006d5830, FUN_006d5844, FUN_0088f0f0, ... +18 more


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_006d4c78(int param_1,int param_2)

{
  int iVar1;
  char cVar2;
  undefined4 uVar3;
  undefined4 *puVar4;
  undefined4 *puVar5;
  bool bVar6;
  byte bVar7;
  undefined4 auStack_17f8 [1531];
  
  bVar7 = 0;
  *(undefined1 *)(param_1 + 0x84) = 0;
  if (*(char *)(param_2 + 0x102) == '\0') {
    cVar2 = FUN_006d5830(param_1);
    if (cVar2 != '\0') {
      *(uint *)(param_1 + 0x148) = (uint)*(byte *)(*(int *)(param_2 + 100) + 0x115);
      FUN_0088fb14(*(undefined4 *)(param_2 + 100),3);
      FUN_004f00dc(*(undefined4 *)(param_1 + 0x18),param_2);
    }
    if (*(char *)(param_1 + 0x83) != '\0') {
      *(bool *)(param_1 + 0x85) = (*(byte *)(*(int *)(param_2 + 100) + 0x8c) & 0x10) != 0;
      iVar1 = *(int *)(param_2 + 100);
      if ((*(byte *)(iVar1 + 0x8c) & 0x10) == 0) {
        if (*(char *)(param_1 + 0x75) == '\0') {
          if (*(char *)(param_2 + 0x100) != '\0') {
            FUN_0088f0f0(iVar1,4);
          }
        }
        else if (*(char *)(param_1 + 0x75) == '\x01') {
          FUN_0088f0f0(iVar1,4);
        }
      }
      else if (*(char *)(param_1 + 0x75) == '\0') {
        if (*(char *)(param_2 + 0x100) == '\0') {
          FUN_0088f148(iVar1,4);
        }
      }
      else if (*(char *)(param_1 + 0x75) == '\x02') {
        FUN_0088f148(iVar1,4);
      }
      *(undefined1 *)(param_1 + 0x84) = 1;
    }
    if ((*(char *)(param_1 + 0x7c) != '\0') && (*(char *)(param_2 + 0x103) == '\0')) {
      *(bool *)(param_1 + 0x86) = (*(byte *)(*(int *)(param_2 + 100) + 0x8c) & 4) != 0;
      *(bool *)(param_1 + 0x87) = (*(byte *)(*(int *)(param_2 + 100) + 0x8c) & 1) != 0;
      *(undefined1 *)(param_1 + 0x88) = *(undefined1 *)(*(int *)(param_2 + 100) + 0x131);
      *(undefined1 *)(param_1 + 0x89) = *(undefined1 *)(*(int *)(param_2 + 100) + 0x133);
      *(undefined1 *)(param_1 + 0x8a) = *(undefined1 *)(*(int *)(param_2 + 100) + 0x128);
      *(undefined4 *)(param_1 + 0x90) = *(undefined4 *)(*(int *)(param_2 + 100) + 300);
      switch(*(undefined1 *)(param_1 + 0x74)) {
      case 0:
        FUN_0088f148(*(undefined4 *)(param_2 + 100),2);
        FUN_0088f148(*(undefined4 *)(param_2 + 100),0);
        break;
      case 1:
        FUN_0088f0f0(*(undefined4 *)(param_2 + 100),2);
        FUN_0088f0f0(*(undefined4 *)(param_2 + 100),0);
        FUN_0088fb78(*(undefined4 *)(param_2 + 100),6,7);
        break;
      case 2:
        FUN_0088f0f0(*(undefined4 *)(param_2 + 100),2);
        FUN_0088f0f0(*(undefined4 *)(param_2 + 100),0);
        FUN_0088fb78(*(undefined4 *)(param_2 + 100),6,1);
        break;
      case 3:
        FUN_0088f148(*(undefined4 *)(param_2 + 100),2);
        FUN_0088f148(*(undefined4 *)(param_2 + 100),0);
        FUN_0088f0f0(*(undefined4 *)(param_2 + 100),0);
        FUN_0088fb34(*(undefined4 *)(param_2 + 100),7);
        break;
      case 4:
        FUN_0088f148(*(undefined4 *)(param_2 + 100),2);
        FUN_0088f148(*(undefined4 *)(param_2 + 100),0);
        FUN_0088f0f0(*(undefined4 *)(param_2 + 100),0);
        FUN_0088fb34(*(undefined4 *)(param_2 + 100),7);
        break;
      case 5:
        FUN_0088f0f0(*(undefined4 *)(param_2 + 100),2);
        FUN_0088f0f0(*(undefined4 *)(param_2 + 100),0);
        FUN_0088fb78(*(undefined4 *)(param_2 + 100),4,0);
      }
      *(undefined1 *)(param_1 + 0x84) = 1;
    }
    if ((*(char *)(param_1 + 0x81) != '\0') &&
       (bVar6 = (*(byte *)(*(int *)(param_2 + 100) + 0x8c) & 0x80) != 0,
       *(bool *)(param_1 + 0xa0) = bVar6, bVar6)) {
      FUN_0088f148(*(undefined4 *)(param_2 + 100),7);
      *(int *)(param_2 + 0x54) = *(int *)(param_2 + 0x54) + 1;
      *(undefined1 *)(param_1 + 0x84) = 1;
    }
    FUN_0088f750(*(undefined4 *)(param_2 + 100),0x404,auStack_17f8 + 0x5f7);
    puVar4 = (undefined4 *)(param_1 + 0xa8 + (uint)bVar7 * -8);
    *(undefined4 *)(param_1 + 0xa4) = auStack_17f8[0x5f7];
    puVar5 = puVar4 + (uint)bVar7 * -2 + 1;
    *puVar4 = auStack_17f8[(uint)bVar7 * -2 + 0x5f8];
    *puVar5 = auStack_17f8[(uint)bVar7 * -2 + (uint)bVar7 * -2 + 0x5f9];
    puVar5[(uint)bVar7 * -2 + 1] =
         (auStack_17f8 + (uint)bVar7 * -2 + (uint)bVar7 * -2 + 0x5f9)[(uint)bVar7 * -2 + 1];
    FUN_0088f764(*(undefined4 *)(param_2 + 100),0x404,auStack_17f8 + 0x5f7);
    puVar4 = (undefined4 *)(param_1 + 0xb8 + (uint)bVar7 * -8);
    *(undefined4 *)(param_1 + 0xb4) = auStack_17f8[0x5f7];
    puVar5 = puVar4 + (uint)bVar7 * -2 + 1;
    *puVar4 = auStack_17f8[(uint)bVar7 * -2 + 0x5f8];
    *puVar5 = auStack_17f8[(uint)bVar7 * -2 + (uint)bVar7 * -2 + 0x5f9];
    puVar5[(uint)bVar7 * -2 + 1] =
         (auStack_17f8 + (uint)bVar7 * -2 + (uint)bVar7 * -2 + 0x5f9)[(uint)bVar7 * -2 + 1];
    FUN_0088f778(*(undefined4 *)(param_2 + 100),0x404,auStack_17f8 + 0x5f7);
    puVar4 = (undefined4 *)(param_1 + 200 + (uint)bVar7 * -8);
    *(undefined4 *)(param_1 + 0xc4) = auStack_17f8[0x5f7];
    puVar5 = puVar4 + (uint)bVar7 * -2 + 1;
    *puVar4 = auStack_17f8[(uint)bVar7 * -2 + 0x5f8];
    *puVar5 = auStack_17f8[(uint)bVar7 * -2 + (uint)bVar7 * -2 + 0x5f9];
    puVar5[(uint)bVar7 * -2 + 1] =
         (auStack_17f8 + (uint)bVar7 * -2 + (uint)bVar7 * -2 + 0x5f9)[(uint)bVar7 * -2 + 1];
    FUN_0088f78c(*(undefined4 *)(param_2 + 100),0x404,auStack_17f8 + 0x5f7);
    puVar4 = (undefined4 *)(param_1 + 0xd8 + (uint)bVar7 * -8);
    *(undefined4 *)(param_1 + 0xd4) = auStack_17f8[0x5f7];
    puVar5 = puVar4 + (uint)bVar7 * -2 + 1;
    *puVar4 = auStack_17f8[(uint)bVar7 * -2 + 0x5f8];
    *puVar5 = auStack_17f8[(uint)bVar7 * -2 + (uint)bVar7 * -2 + 0x5f9];
    puVar5[(uint)bVar7 * -2 + 1] =
         (auStack_17f8 + (uint)bVar7 * -2 + (uint)bVar7 * -2 + 0x5f9)[(uint)bVar7 * -2 + 1];
    FUN_0088f750(*(undefined4 *)(param_2 + 100),0x405,auStack_17f8 + 0x5f7);
    puVar4 = (undefined4 *)(param_1 + 0xe8 + (uint)bVar7 * -8);
    *(undefined4 *)(param_1 + 0xe4) = auStack_17f8[0x5f7];
    puVar5 = puVar4 + (uint)bVar7 * -2 + 1;
    *puVar4 = auStack_17f8[(uint)bVar7 * -2 + 0x5f8];
    *puVar5 = auStack_17f8[(uint)bVar7 * -2 + (uint)bVar7 * -2 + 0x5f9];
    puVar5[(uint)bVar7 * -2 + 1] =
         (auStack_17f8 + (uint)bVar7 * -2 + (uint)bVar7 * -2 + 0x5f9)[(uint)bVar7 * -2 + 1];
    FUN_0088f764(*(undefined4 *)(param_2 + 100),0x405,auStack_17f8 + 0x5f7);
    puVar4 = (undefined4 *)(param_1 + 0xf8 + (uint)bVar7 * -8);
    *(undefined4 *)(param_1 + 0xf4) = auStack_17f8[0x5f7];
    puVar5 = puVar4 + (uint)bVar7 * -2 + 1;
    *puVar4 = auStack_17f8[(uint)bVar7 * -2 + 0x5f8];
    *puVar5 = auStack_17f8[(uint)bVar7 * -2 + (uint)bVar7 * -2 + 0x5f9];
    puVar5[(uint)bVar7 * -2 + 1] =
         (auStack_17f8 + (uint)bVar7 * -2 + (uint)bVar7 * -2 + 0x5f9)[(uint)bVar7 * -2 + 1];
    FUN_0088f778(*(undefined4 *)(param_2 + 100),0x405,auStack_17f8 + 0x5f7);
    puVar4 = (undefined4 *)(param_1 + 0x108 + (uint)bVar7 * -8);
    *(undefined4 *)(param_1 + 0x104) = auStack_17f8[0x5f7];
    puVar5 = puVar4 + (uint)bVar7 * -2 + 1;
    *puVar4 = auStack_17f8[(uint)bVar7 * -2 + 0x5f8];
    *puVar5 = auStack_17f8[(uint)bVar7 * -2 + (uint)bVar7 * -2 + 0x5f9];
    puVar5[(uint)bVar7 * -2 + 1] =
         (auStack_17f8 + (uint)bVar7 * -2 + (uint)bVar7 * -2 + 0x5f9)[(uint)bVar7 * -2 + 1];
    FUN_0088f78c(*(undefined4 *)(param_2 + 100),0x405,auStack_17f8 + 0x5f7);
    puVar4 = (undefined4 *)(param_1 + 0x118 + (uint)bVar7 * -8);
    *(undefined4 *)(param_1 + 0x114) = auStack_17f8[0x5f7];
    puVar5 = puVar4 + (uint)bVar7 * -2 + 1;
    *puVar4 = auStack_17f8[(uint)bVar7 * -2 + 0x5f8];
    *puVar5 = auStack_17f8[(uint)bVar7 * -2 + (uint)bVar7 * -2 + 0x5f9];
    puVar5[(uint)bVar7 * -2 + 1] =
         (auStack_17f8 + (uint)bVar7 * -2 + (uint)bVar7 * -2 + 0x5f9)[(uint)bVar7 * -2 + 1];
    uVar3 = FUN_0088f7b4(*(undefined4 *)(param_2 + 100),0x404);
    *(undefined4 *)(param_1 + 0x124) = uVar3;
    uVar3 = FUN_0088f7b4(*(undefined4 *)(param_2 + 100),0x405);
    *(undefined4 *)(param_1 + 0x128) = uVar3;
    if (((*(char *)(param_1 + 0x7e) == '\0') ||
        ((*(byte *)(*(int *)(param_2 + 100) + 0x8d) & 1) != 0)) &&
       (*(char *)(param_1 + 0x82) == '\0')) {
      if (*(char *)(param_1 + 0x76) != '\0') {
        if (*(char *)(param_1 + 0x7f) != '\0') {
          FUN_0088f608(*(undefined4 *)(param_2 + 100),0x404,param_1 + 0x1c);
        }
        if (*(char *)(param_1 + 0x80) != '\0') {
          FUN_0088f608(*(undefined4 *)(param_2 + 100),0x405,param_1 + 0x1c);
        }
        *(undefined1 *)(param_1 + 0x84) = 1;
      }
      if (*(char *)(param_1 + 0x77) != '\0') {
        if (*(char *)(param_1 + 0x7f) != '\0') {
          FUN_0088f650(*(undefined4 *)(param_2 + 100),0x404,param_1 + 0x2c);
        }
        if (*(char *)(param_1 + 0x80) != '\0') {
          FUN_0088f650(*(undefined4 *)(param_2 + 100),0x405,param_1 + 0x2c);
        }
        *(undefined4 *)(param_1 + 0x98) = *(undefined4 *)(*(int *)(param_2 + 100) + 300);
        *(undefined1 *)(param_1 + 0x8c) = *(undefined1 *)(*(int *)(param_2 + 100) + 0x128);
        iVar1 = *(int *)(param_2 + 100);
        if ((((*(byte *)(iVar1 + 0x8c) & 4) != 0) &&
            ((*(byte *)(*(int *)(param_2 + 100) + 0x8c) & 1) != 0)) &&
           ((*(char *)(param_2 + 0x103) == '\0' &&
            ((float10)*(float *)(param_1 + 0x38) <
             _DAT_006d5490 + (float10)*(float *)(param_1 + 0x98))))) {
          FUN_0088fb34(iVar1,CONCAT31((int3)((uint)iVar1 >> 8),*(undefined1 *)(param_1 + 0x8c)));
        }
        *(undefined1 *)(param_1 + 0x84) = 1;
      }
      if (*(char *)(param_1 + 0x78) != '\0') {
        if (*(char *)(param_1 + 0x7f) != '\0') {
          FUN_0088f5c0(*(undefined4 *)(param_2 + 100),0x404,param_1 + 0x3c);
        }
        if (*(char *)(param_1 + 0x80) != '\0') {
          FUN_0088f5c0(*(undefined4 *)(param_2 + 100),0x405,param_1 + 0x3c);
        }
        *(undefined1 *)(param_1 + 0x84) = 1;
      }
      if (*(char *)(param_1 + 0x79) != '\0') {
        if (*(char *)(param_1 + 0x7f) != '\0') {
          FUN_0088f698(*(undefined4 *)(param_2 + 100),0x404,param_1 + 0x4c);
        }
        if (*(char *)(param_1 + 0x80) != '\0') {
          FUN_0088f698(*(undefined4 *)(param_2 + 100),0x405,param_1 + 0x4c);
        }
        *(undefined1 *)(param_1 + 0x84) = 1;
      }
      if (*(char *)(param_1 + 0x7a) != '\0') {
        if (*(char *)(param_1 + 0x7f) != '\0') {
          FUN_0088f6e0(*(undefined4 *)(param_2 + 100),0x404);
        }
        if (*(char *)(param_1 + 0x80) != '\0') {
          FUN_0088f6e0(*(undefined4 *)(param_2 + 100),0x405);
        }
        *(undefined4 *)(param_1 + 0x9c) = *(undefined4 *)(*(int *)(param_2 + 100) + 300);
        *(undefined1 *)(param_1 + 0x8d) = *(undefined1 *)(*(int *)(param_2 + 100) + 0x128);
        iVar1 = *(int *)(param_2 + 100);
        if (((((*(byte *)(iVar1 + 0x8c) & 4) != 0) &&
             ((*(byte *)(*(int *)(param_2 + 100) + 0x8c) & 1) != 0)) &&
            (*(char *)(param_2 + 0x103) == '\0')) &&
           ((float10)*(float *)(param_1 + 0x5c) <
            _DAT_006d5490 + (float10)*(float *)(param_1 + 0x9c))) {
          FUN_0088fb34(iVar1,CONCAT31((int3)((uint)iVar1 >> 8),*(undefined1 *)(param_1 + 0x8d)));
        }
        *(undefined1 *)(param_1 + 0x84) = 1;
      }
      if (*(char *)(param_1 + 0x7b) != '\0') {
        if (*(char *)(param_1 + 0x7f) != '\0') {
          FUN_0088f720(*(undefined4 *)(param_2 + 100),0x404,*(undefined4 *)(param_1 + 0x60));
        }
        if (*(char *)(param_1 + 0x80) != '\0') {
          FUN_0088f720(*(undefined4 *)(param_2 + 100),0x405,*(undefined4 *)(param_1 + 0x60));
        }
        *(undefined1 *)(param_1 + 0x84) = 1;
      }
      if (*(char *)(param_1 + 0x7d) != '\0') {
        *(bool *)(param_1 + 300) = (*(byte *)(*(int *)(param_2 + 100) + 0x8c) & 8) != 0;
        *(undefined4 *)(param_1 + 0x134) = *(undefined4 *)(*(int *)(param_2 + 100) + 0x150);
        *(undefined4 *)(param_1 + 0x130) = *(undefined4 *)(*(int *)(param_2 + 100) + 0x154);
        glGetFloatv();
        FUN_0088f0f0(*(undefined4 *)(param_2 + 100),3);
        FUN_0088fc8c(*(undefined4 *)(param_2 + 100),0x408,0x1602);
        glColor4fv();
        *(undefined4 *)(param_1 + 0x94) = *(undefined4 *)(*(int *)(param_2 + 100) + 300);
        *(undefined1 *)(param_1 + 0x8b) = *(undefined1 *)(*(int *)(param_2 + 100) + 0x128);
        iVar1 = *(int *)(param_2 + 100);
        if ((((*(byte *)(iVar1 + 0x8c) & 4) != 0) &&
            ((*(byte *)(*(int *)(param_2 + 100) + 0x8c) & 1) != 0)) &&
           ((*(char *)(param_2 + 0x103) == '\0' &&
            ((float10)*(float *)(param_1 + 0x70) <
             _DAT_006d5490 + (float10)*(float *)(param_1 + 0x94))))) {
          FUN_0088fb34(iVar1,CONCAT31((int3)((uint)iVar1 >> 8),*(undefined1 *)(param_1 + 0x8b)));
        }
        *(undefined1 *)(param_1 + 0x84) = 1;
      }
    }
    else {
      *(bool *)(param_1 + 300) = (*(byte *)(*(int *)(param_2 + 100) + 0x8c) & 8) != 0;
      *(undefined4 *)(param_1 + 0x134) = *(undefined4 *)(*(int *)(param_2 + 100) + 0x150);
      *(undefined4 *)(param_1 + 0x130) = *(undefined4 *)(*(int *)(param_2 + 100) + 0x154);
      glGetFloatv();
      FUN_0088f0f0(*(undefined4 *)(param_2 + 100),3);
      FUN_0088fc8c(*(undefined4 *)(param_2 + 100),0x408,0x1602);
      glColor4fv();
      *(undefined4 *)(param_1 + 0x94) = *(undefined4 *)(*(int *)(param_2 + 100) + 300);
      *(undefined1 *)(param_1 + 0x8b) = *(undefined1 *)(*(int *)(param_2 + 100) + 0x128);
      iVar1 = *(int *)(param_2 + 100);
      if ((((*(byte *)(iVar1 + 0x8c) & 4) != 0) &&
          ((*(byte *)(*(int *)(param_2 + 100) + 0x8c) & 1) != 0)) &&
         ((*(char *)(param_2 + 0x103) == '\0' &&
          ((float10)*(float *)(param_1 + 0x70) < _DAT_006d5490 + (float10)*(float *)(param_1 + 0x94)
          )))) {
        FUN_0088fb34(iVar1,CONCAT31((int3)((uint)iVar1 >> 8),*(undefined1 *)(param_1 + 0x8b)));
      }
      *(undefined1 *)(param_1 + 0x84) = 1;
    }
    cVar2 = FUN_006d5844(param_1);
    if (cVar2 != '\0') {
      uVar3 = FUN_004ef158(*(undefined4 *)(*(int *)(param_1 + 0x18) + 0x18));
      FUN_004ecbb8(uVar3,param_2,*(undefined4 *)(param_1 + 0x18));
      FUN_004be924();
      FUN_004be9f8(*(undefined1 *)(param_1 + 0x11));
    }
  }
  return;
}


// --- FUN_006d549c  @006d549c  body=916  c=0/22 ---
//   callees: FUN_004be960, FUN_004ecbc8, FUN_004ef158, FUN_004ef810, FUN_004f00dc, FUN_004f025c, FUN_006d5830, FUN_006d5844, ... +14 more


void FUN_006d549c(int param_1,int param_2)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *puVar4;
  
  if (*(char *)(param_1 + 0x84) != '\0') {
    cVar1 = FUN_006d5844(param_1);
    if (cVar1 != '\0') {
      FUN_004be960();
      uVar2 = FUN_004ef158(*(undefined4 *)(*(int *)(param_1 + 0x18) + 0x18));
      FUN_004ecbc8(uVar2,param_2,*(undefined4 *)(param_1 + 0x18));
    }
    if (((*(char *)(param_1 + 0x7e) == '\0') ||
        ((*(byte *)(*(int *)(param_2 + 100) + 0x8d) & 1) != 0)) &&
       (*(char *)(param_1 + 0x82) == '\0')) {
      if (*(char *)(param_1 + 0x76) != '\0') {
        if (*(char *)(param_1 + 0x7f) != '\0') {
          FUN_0088f608(*(undefined4 *)(param_2 + 100),0x404,param_1 + 0xb4);
        }
        if (*(char *)(param_1 + 0x80) != '\0') {
          FUN_0088f608(*(undefined4 *)(param_2 + 100),0x405,param_1 + 0xf4);
        }
      }
      if (*(char *)(param_1 + 0x77) != '\0') {
        if (*(char *)(param_1 + 0x7f) != '\0') {
          FUN_0088f650(*(undefined4 *)(param_2 + 100),0x404,param_1 + 0xc4);
        }
        if (*(char *)(param_1 + 0x80) != '\0') {
          FUN_0088f650(*(undefined4 *)(param_2 + 100),0x405,param_1 + 0x104);
        }
        FUN_0088fb34(*(undefined4 *)(param_2 + 100),*(undefined1 *)(param_1 + 0x8c));
      }
      if (*(char *)(param_1 + 0x78) != '\0') {
        if (*(char *)(param_1 + 0x7f) != '\0') {
          FUN_0088f5c0(*(undefined4 *)(param_2 + 100),0x404,param_1 + 0xa4);
        }
        if (*(char *)(param_1 + 0x80) != '\0') {
          FUN_0088f5c0(*(undefined4 *)(param_2 + 100),0x405,param_1 + 0xe4);
        }
      }
      if (*(char *)(param_1 + 0x79) != '\0') {
        if (*(char *)(param_1 + 0x7f) != '\0') {
          FUN_0088f698(*(undefined4 *)(param_2 + 100),0x404,param_1 + 0xd4);
        }
        if (*(char *)(param_1 + 0x80) != '\0') {
          FUN_0088f698(*(undefined4 *)(param_2 + 100),0x405,param_1 + 0x114);
        }
      }
      if (*(char *)(param_1 + 0x7a) != '\0') {
        if (*(char *)(param_1 + 0x7f) != '\0') {
          FUN_0088f650(*(undefined4 *)(param_2 + 100),0x404,param_1 + 0xc4);
        }
        if (*(char *)(param_1 + 0x80) != '\0') {
          FUN_0088f650(*(undefined4 *)(param_2 + 100),0x405,param_1 + 0x104);
        }
        FUN_0088fb34(*(undefined4 *)(param_2 + 100),*(undefined1 *)(param_1 + 0x8d));
      }
      if (*(char *)(param_1 + 0x7b) != '\0') {
        if (*(char *)(param_1 + 0x7f) != '\0') {
          FUN_0088f720(*(undefined4 *)(param_2 + 100),0x404,*(undefined4 *)(param_1 + 0x124));
        }
        if (*(char *)(param_1 + 0x80) != '\0') {
          FUN_0088f720(*(undefined4 *)(param_2 + 100),0x405,*(undefined4 *)(param_1 + 0x128));
        }
      }
      if (*(char *)(param_1 + 0x7d) != '\0') {
        glColor4fv();
        FUN_0088fc8c(*(undefined4 *)(param_2 + 100),*(undefined4 *)(param_1 + 0x134),
                     *(undefined4 *)(param_1 + 0x130));
        FUN_0088f0e0(*(undefined4 *)(param_2 + 100),3,*(undefined1 *)(param_1 + 300));
        FUN_0088fb34(*(undefined4 *)(param_2 + 100),*(undefined1 *)(param_1 + 0x8b));
      }
    }
    else {
      glColor4fv();
      FUN_0088fc8c(*(undefined4 *)(param_2 + 100),*(undefined4 *)(param_1 + 0x134),
                   *(undefined4 *)(param_1 + 0x130));
      FUN_0088f0e0(*(undefined4 *)(param_2 + 100),3,*(undefined1 *)(param_1 + 300));
      FUN_0088fb34(*(undefined4 *)(param_2 + 100),*(undefined1 *)(param_1 + 0x8b));
    }
    if ((*(char *)(param_1 + 0x81) != '\0') && (*(char *)(param_1 + 0xa0) != '\0')) {
      if (0 < *(int *)(param_2 + 0x54)) {
        *(int *)(param_2 + 0x54) = *(int *)(param_2 + 0x54) + -1;
      }
      if (*(int *)(param_2 + 0x54) == 0) {
        FUN_0088f0f0(*(undefined4 *)(param_2 + 100),7);
      }
    }
    if ((*(char *)(param_1 + 0x7c) != '\0') && (*(char *)(param_2 + 0x103) == '\0')) {
      FUN_0088f0e0(*(undefined4 *)(param_2 + 100),2,*(undefined1 *)(param_1 + 0x86));
      FUN_0088f0e0(*(undefined4 *)(param_2 + 100),0,*(undefined1 *)(param_1 + 0x87));
      FUN_0088fb78(*(undefined4 *)(param_2 + 100),*(undefined1 *)(param_1 + 0x88),
                   *(undefined1 *)(param_1 + 0x89));
      FUN_0088fb34(*(undefined4 *)(param_2 + 100),*(undefined1 *)(param_1 + 0x8a));
    }
    if ((*(char *)(param_1 + 0x83) != '\0') &&
       (((*(byte *)(*(int *)(param_2 + 100) + 0x8c) & 0x10) != 0) != (bool)*(char *)(param_1 + 0x85)
       )) {
      FUN_0088f0e0(*(undefined4 *)(param_2 + 100),4,*(undefined1 *)(param_1 + 0x85));
    }
    cVar1 = FUN_006d5830(param_1);
    if (cVar1 != '\0') {
      FUN_004f025c(*(undefined4 *)(param_1 + 0x18),param_2);
      FUN_0088fb14(*(undefined4 *)(param_2 + 100),*(undefined1 *)(param_1 + 0x148));
      if (*(int *)(param_2 + 0x48) == 0) {
        iVar3 = _Behaviour_GetBaseObject(param_1);
        if (iVar3 != 0) {
          puVar4 = (undefined4 *)_Behaviour_GetBaseObject(param_1);
          cVar1 = thunk_FUN_004047b0(*puVar4,&PTR_FUN_004c6df8);
          if (cVar1 != '\0') {
            iVar3 = _Behaviour_GetBaseObject(param_1);
            FUN_004ef810(*(undefined4 *)(iVar3 + 0xa0),param_2);
          }
        }
      }
      else {
        FUN_004f00dc(*(int *)(param_2 + 0x48),param_2);
      }
    }
  }
  *(undefined1 *)(param_1 + 0x84) = 0;
  return;
}


// --- FUN_006d5830  @006d5830  body=18  c=2/0 ---
//   callers: FUN_006d4c78, FUN_006d549c


undefined4 FUN_006d5830(int param_1)

{
  if ((*(char *)(param_1 + 0x10) == '\0') && (*(int *)(param_1 + 0x18) != 0)) {
    return 1;
  }
  return 0;
}


// --- FUN_006d5844  @006d5844  body=18  c=2/0 ---
//   callers: FUN_006d4c78, FUN_006d549c


undefined4 FUN_006d5844(int param_1)

{
  if ((*(char *)(param_1 + 0x10) != '\0') && (*(int *)(param_1 + 0x18) != 0)) {
    return 1;
  }
  return 0;
}


// --- FUN_006d58b8  @006d58b8  body=68  c=0/4 ---
//   callees: FUN_004cc92c, FUN_004cc9a4, _System_FinalizeRecord, _TObject_AfterConstructionFrame


undefined * FUN_006d58b8(undefined *param_1,char param_2,undefined4 param_3)

{
  undefined4 extraout_ECX;
  char extraout_DL;
  char cVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  
  cVar1 = '\0';
  if (param_2 != '\0') {
    param_1 = (undefined *)_TObject_AfterConstructionFrame();
    param_3 = extraout_ECX;
    cVar1 = extraout_DL;
  }
  FUN_004cc92c(param_1,1);
  FUN_004cc9a4(param_1,0,param_3);
  if (cVar1 != '\0') {
    _System_FinalizeRecord(param_1);
    *in_FS_OFFSET = uStack_1c;
  }
  return param_1;
}


// --- FUN_006d5968  @006d5968  body=141  c=0/8 ---
//   callees: FUN_004c9df0, FUN_004cc9a4, FUN_007cfd08, FUN_007cfde0, _Behaviour_GetBaseObject, _System_FinalizeRecord, _System_IsClass, _TObject_AfterConstructionFrame


undefined * FUN_006d5968(undefined *param_1,char param_2,undefined4 param_3)

{
  bool bVar1;
  int iVar2;
  undefined4 uVar3;
  undefined *obj;
  undefined4 extraout_ECX;
  char extraout_DL;
  char cVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_24;
  undefined4 local_8;
  
  cVar4 = '\0';
  local_8 = param_3;
  if (param_2 != '\0') {
    param_1 = (undefined *)_TObject_AfterConstructionFrame();
    param_3 = extraout_ECX;
    cVar4 = extraout_DL;
  }
  param_1[0x10] = 1;
  iVar2 = _Behaviour_GetBaseObject(param_1);
  if (iVar2 != 0) {
    uVar3 = _Behaviour_GetBaseObject(param_1);
    FUN_004c9df0(uVar3,0);
    obj = (undefined *)_Behaviour_GetBaseObject(param_1);
    bVar1 = _System_IsClass(obj,(undefined *)&PTR_FUN_007c31ac);
    if (bVar1) {
      local_8 = 0;
      _Behaviour_GetBaseObject(param_1);
      uVar3 = FUN_007cfd08();
      FUN_007cfde0(uVar3,&local_8);
    }
  }
  FUN_004cc9a4(param_1,0,param_3);
  if (cVar4 != '\0') {
    _System_FinalizeRecord(param_1);
    *in_FS_OFFSET = uStack_24;
  }
  return param_1;
}


// --- FUN_006d5c0c  @006d5c0c  body=253  c=1/10 ---
//   callees: FUN_004a229c, FUN_004a36f8, FUN_004a405c, FUN_004c9df0, FUN_004ca110, FUN_004ca574, FUN_004cc268, FUN_006d5c0c, ... +2 more
//   callers: FUN_006d5c0c


void FUN_006d5c0c(undefined4 param_1,undefined4 param_2,undefined4 param_3,int param_4)

{
  int iVar1;
  int iVar2;
  int iVar3;
  undefined1 local_d8 [64];
  undefined1 local_98 [64];
  undefined1 local_58 [16];
  undefined1 local_48 [16];
  undefined1 local_38 [16];
  undefined1 local_28 [16];
  undefined1 local_18 [16];
  undefined4 local_8;
  
  local_8 = param_1;
  iVar1 = _TGameObject_GetChildCount(param_1);
  iVar1 = iVar1 + -1;
  if (0 < iVar1) {
    iVar3 = 1;
    do {
      iVar2 = _TGameObject_GetChildByIndex(local_8,iVar3);
      FUN_004ca574(iVar2,local_58);
      FUN_004a36f8(local_58,local_48);
      FUN_004a36f8(*(int *)(iVar2 + 0x4c) + 0x1c,local_38);
      FUN_004a36f8(*(int *)(iVar2 + 0x48) + 0x1c,local_28);
      FUN_004a229c(local_18,*(int *)(iVar2 + 0x44) + 0x1c);
      FUN_004c9df0(iVar2,0);
      FUN_004cc268(*(undefined4 *)(param_4 + -4),local_98);
      FUN_004a405c(local_98,param_4 + -0x44,local_d8);
      FUN_004a405c(local_d8,local_48,local_98);
      FUN_004ca110(iVar2,local_98);
      if (*(char *)(*(int *)(param_4 + -0x48) + 0x10) != '\0') {
        FUN_006d5c0c(iVar2);
      }
      iVar3 = iVar3 + 1;
      iVar1 = iVar1 + -1;
    } while (iVar1 != 0);
  }
  return;
}


// --- FUN_006d5e54  @006d5e54  body=455  c=1/8 ---
//   callees: FUN_004aa714, FUN_004ca7dc, FUN_007c73fc, FUN_007c7e58, _Behaviour_GetBaseObject, _System_IsClass, _System_LStrArrayClr, _TGameObject_GetBaseName
//   callers: FUN_006d6514


void FUN_006d5e54(int param_1,undefined *param_2)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  undefined4 uVar4;
  undefined4 *in_FS_OFFSET;
  float10 in_ST0;
  float10 fVar5;
  float10 in_ST1;
  undefined4 uStack_2c;
  undefined1 *puStack_28;
  undefined1 *puStack_24;
  char *local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_24 = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  local_10 = 0;
  local_14 = (char *)0x0;
  puStack_28 = &LAB_006d601b;
  uStack_2c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_2c;
  if ((param_2 == (undefined *)0x0) ||
     (puVar2 = (undefined *)_Behaviour_GetBaseObject(param_1), param_2 == puVar2))
  goto LAB_006d6000;
  bVar1 = _System_IsClass(param_2,(undefined *)&PTR_FUN_007c31ac);
  if (!bVar1) {
    if ((((*(char *)(param_1 + 0x41) == '\0') || (param_2[100] != '\0')) &&
        ((*(float *)(param_1 + 0x60) == 0.0 ||
         (FUN_004ca7dc(param_2), (float10)*(float *)(param_1 + 0x60) < in_ST0)))) &&
       (*(float *)(param_1 + 100) != 0.0)) {
      FUN_004ca7dc(param_2);
    }
    goto LAB_006d6000;
  }
  iVar3 = FUN_007c73fc(param_2);
  if (iVar3 == 0) {
    uVar4 = 0;
  }
  else {
    iVar3 = FUN_007c73fc(param_2);
    uVar4 = *(undefined4 *)(iVar3 + 0xc);
  }
  if ((((*(char *)(param_1 + 0x41) != '\0') && (param_2[100] == '\0')) ||
      (((fVar5 = in_ST0, *(float *)(param_1 + 0x60) != 0.0 &&
        (fVar5 = in_ST1, FUN_004ca7dc(param_2), in_ST0 <= (float10)*(float *)(param_1 + 0x60))) ||
       ((*(float *)(param_1 + 100) != 0.0 &&
        (FUN_004ca7dc(param_2), (float10)*(float *)(param_1 + 100) <= fVar5)))))) ||
     (((*(char *)(param_1 + 0x48) != '\x01' ||
       (iVar3 = FUN_004aa714(*(undefined4 *)(param_1 + 0x44),uVar4), iVar3 != -1)) &&
      ((*(char *)(param_1 + 0x48) != '\0' ||
       (iVar3 = FUN_004aa714(*(undefined4 *)(param_1 + 0x44),uVar4), iVar3 == -1))))))
  goto LAB_006d6000;
  if (*(char *)(param_1 + 0x50) == '\x01') {
    FUN_007c7e58(param_2,&local_8);
    iVar3 = (**(code **)(**(int **)(param_1 + 0x4c) + 0x54))(*(int **)(param_1 + 0x4c),local_8);
    if (iVar3 != -1) goto LAB_006d5f52;
  }
  else {
LAB_006d5f52:
    if (*(char *)(param_1 + 0x50) != '\0') goto LAB_006d6000;
    FUN_007c7e58(param_2,&local_c);
    iVar3 = (**(code **)(**(int **)(param_1 + 0x4c) + 0x54))(*(int **)(param_1 + 0x4c),local_c);
    if (iVar3 == -1) goto LAB_006d6000;
  }
  if (*(char *)(param_1 + 0x58) == '\x01') {
    _TGameObject_GetBaseName(param_2,&local_10);
    iVar3 = (**(code **)(**(int **)(param_1 + 0x54) + 0x54))(*(int **)(param_1 + 0x54),local_10);
    if (iVar3 == -1) goto LAB_006d6000;
  }
  if (*(char *)(param_1 + 0x58) == '\0') {
    _TGameObject_GetBaseName(param_2,&local_14);
    (**(code **)(**(int **)(param_1 + 0x54) + 0x54))(*(int **)(param_1 + 0x54),local_14);
  }
LAB_006d6000:
  *in_FS_OFFSET = uStack_2c;
  puStack_24 = &LAB_006d6022;
  puStack_28 = (undefined1 *)0x6d601a;
  _System_LStrArrayClr(&local_14,4);
  return;
}


// --- FUN_006d6030  @006d6030  body=6  c=0/0 ---


uint FUN_006d6030(int param_1)

{
  return CONCAT31((int3)((uint)param_1 >> 8),*(undefined1 *)(param_1 + 0x15)) ^ 1;
}


// --- FUN_006d6038  @006d6038  body=7  c=1/0 ---
//   callers: FUN_006d6acc


void FUN_006d6038(int param_1,byte param_2)

{
  *(byte *)(param_1 + 0x15) = param_2 ^ 1;
  return;
}


// --- FUN_006d6040  @006d6040  body=86  c=4/4 ---
//   callees: FUN_004c4c38, FUN_004cc430, FUN_004cc458, FUN_004ccca0
//   callers: FUN_006d6098, FUN_006d62ec, FUN_006d66bc, FUN_006d6770


undefined4 FUN_006d6040(int param_1,int param_2)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  
  if ((param_2 == 0) || (cVar1 = FUN_004cc458(param_2), cVar1 == '\0')) {
    return 0;
  }
  uVar2 = FUN_004cc430(param_2);
  iVar3 = FUN_004c4c38(uVar2,*(undefined4 *)(param_1 + 0x10),&PTR_FUN_006c897c);
  if (iVar3 < 0) {
    return 0;
  }
  iVar4 = FUN_004cc430(param_2);
  if (iVar3 < *(int *)(iVar4 + 0xc)) {
    uVar2 = FUN_004cc430(param_2);
    uVar2 = FUN_004ccca0(uVar2,iVar3);
    return uVar2;
  }
  return 0;
}


// --- FUN_006d6098  @006d6098  body=595  c=2/30 ---
//   callees: FUN_004a2b6c, FUN_004c4a74, FUN_004cc430, FUN_004cc92c, FUN_006cd350, FUN_006cd370, FUN_006cd390, FUN_006cd3b0, ... +22 more
//   callers: FUN_006d6098, FUN_006d66bc


int * FUN_006d6098(int param_1,undefined *param_2,undefined4 param_3,float param_4)

{
  char cVar1;
  bool bVar2;
  int *piVar3;
  int *piVar4;
  undefined4 uVar5;
  int iVar6;
  float10 in_ST0;
  float10 in_ST3;
  int local_10;
  int local_8;
  
  piVar3 = (int *)FUN_006d6040(param_1,param_2);
  if (piVar3 == (int *)0x0) {
    piVar4 = (int *)FUN_004cc430(param_2);
    cVar1 = (**(code **)(*piVar4 + 0x18))(piVar4,&PTR_FUN_006c897c);
    if (cVar1 != '\0') {
      uVar5 = FUN_004cc430(param_2);
      piVar3 = (int *)FUN_004c4a74(uVar5,&PTR_FUN_006c897c);
      (**(code **)(*piVar3 + 0xc))(piVar3,*(undefined4 *)(param_1 + 0x10));
      FUN_006cd350(piVar3,0);
      FUN_006cd370(piVar3,0);
      FUN_006cd390(piVar3,0);
      FUN_006cd3b0(piVar3,0);
      FUN_006cd3f0(piVar3,0);
      FUN_006cd410(piVar3,0);
      FUN_006cd430(piVar3,0);
      FUN_006cd450(piVar3,0);
      FUN_006cd490(piVar3,0);
      FUN_006cd4b0(piVar3,0);
      FUN_006cd508(piVar3,0);
      FUN_006cd528(piVar3,0);
      FUN_006cd548(piVar3,0);
      FUN_006cd3d0(piVar3,1);
      FUN_006cd470(piVar3,1);
      FUN_006cd4d0(piVar3,1);
      FUN_006cd4ec(piVar3,1);
      *(undefined1 *)(piVar3 + 9) = 1;
      FUN_004cc92c(piVar3,1);
      *(undefined1 *)((int)piVar3 + 0x2d) = 0;
      *(undefined1 *)((int)piVar3 + 0x2e) = 0;
      *(undefined1 *)((int)piVar3 + 0x5d) = 0;
      *(undefined1 *)(piVar3 + 0xb) = 1;
      piVar3[4] = 0;
      iVar6 = FUN_006d2b14(piVar3);
      *(undefined4 *)(iVar6 + 0x44) = *(undefined4 *)(param_1 + 0x28);
      *(undefined4 *)(iVar6 + 0x74) = *(undefined4 *)(param_1 + 0x24);
      iVar6 = FUN_006d2b14(piVar3);
      *(float *)(iVar6 + 0x44) = param_4;
      *(undefined4 *)(iVar6 + 0x74) = 0;
      piVar3[10] = 0;
    }
  }
  else {
    FUN_006cda30(piVar3);
    if ((in_ST0 != (float10)param_4) || (*(char *)((int)piVar3 + 0x5d) != '\0')) {
      FUN_006cd9f4(piVar3);
      FUN_006cda30(piVar3);
      FUN_004a2b6c();
      FUN_006d2b50(piVar3);
      iVar6 = FUN_006d2b14(piVar3);
      *(float *)(iVar6 + 0x44) = (float)in_ST3;
      *(undefined4 *)(iVar6 + 0x74) = *(undefined4 *)(param_1 + 0x24);
      iVar6 = FUN_006d2b14(piVar3);
      *(float *)(iVar6 + 0x44) = param_4;
      *(undefined4 *)(iVar6 + 0x74) = 0;
      piVar3[10] = 0;
      piVar3[4] = 0;
      *(undefined1 *)((int)piVar3 + 0x5d) = 0;
    }
  }
  if (((*(char *)(param_1 + 0x40) != '\0') && (param_2 != (undefined *)0x0)) &&
     (piVar3 != (int *)0x0)) {
    bVar2 = _System_IsClass(param_2,(undefined *)&PTR_FUN_007c31ac);
    if (bVar2) {
      local_10 = _TGameObject_GetChildCount(param_2);
      local_10 = local_10 + -1;
      if (0 < local_10) {
        local_8 = 1;
        do {
          uVar5 = _TGameObject_GetChildByIndex(param_2,local_8);
          FUN_006d6098(param_1,uVar5);
          local_8 = local_8 + 1;
          local_10 = local_10 + -1;
        } while (local_10 != 0);
      }
    }
    else {
      local_10 = _TGameObject_GetChildCount(param_2);
      if (-1 < local_10 + -1) {
        local_8 = 0;
        do {
          uVar5 = _TGameObject_GetChildByIndex(param_2,local_8);
          FUN_006d6098(param_1,uVar5);
          local_8 = local_8 + 1;
          local_10 = local_10 + -1;
        } while (local_10 != 0);
      }
    }
  }
  return piVar3;
}


// --- FUN_006d62ec  @006d62ec  body=309  c=2/13 ---
//   callees: FUN_004a2b6c, FUN_006cd708, FUN_006cd744, FUN_006cd9f4, FUN_006cda30, FUN_006d2af0, FUN_006d2b14, FUN_006d2b5c, ... +5 more
//   callers: FUN_006d62ec, FUN_006d6770


int FUN_006d62ec(int param_1,undefined *param_2)

{
  bool bVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  float10 in_ST2;
  int local_18;
  
  iVar2 = FUN_006d6040(param_1,param_2);
  if ((iVar2 != 0) && (*(char *)(iVar2 + 0x5d) == '\0')) {
    FUN_006cd9f4(iVar2);
    FUN_006cda30(iVar2);
    FUN_004a2b6c();
    iVar3 = FUN_006cd708(iVar2);
    if (iVar3 != 0) {
      iVar3 = FUN_006cd708(iVar2);
      *(undefined4 *)(iVar3 + 0x74) = 0;
    }
    iVar3 = FUN_006cd744(iVar2);
    if (iVar3 != 0) {
      iVar3 = FUN_006cd744(iVar2);
      *(float *)(iVar3 + 0x44) = (float)in_ST2;
    }
    iVar3 = FUN_006d2b5c(iVar2);
    iVar3 = FUN_006d2af0(iVar2,iVar3 + -1);
    if (iVar3 != 0) {
      *(undefined4 *)(iVar3 + 0x74) = *(undefined4 *)(param_1 + 0x24);
    }
    iVar3 = FUN_006d2b14(iVar2);
    *(undefined4 *)(iVar3 + 0x44) = *(undefined4 *)(param_1 + 0x28);
    *(undefined4 *)(iVar3 + 0x74) = 0;
    *(undefined1 *)(iVar2 + 0x5d) = 1;
  }
  if ((*(char *)(param_1 + 0x40) != '\0') && (param_2 != (undefined *)0x0)) {
    bVar1 = _System_IsClass(param_2,(undefined *)&PTR_FUN_007c31ac);
    if (bVar1) {
      iVar3 = _TGameObject_GetChildCount(param_2);
      iVar3 = iVar3 + -1;
      if (0 < iVar3) {
        local_18 = 1;
        do {
          uVar4 = _TGameObject_GetChildByIndex(param_2,local_18);
          FUN_006d62ec(param_1,uVar4);
          local_18 = local_18 + 1;
          iVar3 = iVar3 + -1;
        } while (iVar3 != 0);
      }
    }
    else {
      iVar3 = _TGameObject_GetChildCount(param_2);
      if (-1 < iVar3 + -1) {
        local_18 = 0;
        do {
          uVar4 = _TGameObject_GetChildByIndex(param_2,local_18);
          FUN_006d62ec(param_1,uVar4);
          local_18 = local_18 + 1;
          iVar3 = iVar3 + -1;
        } while (iVar3 != 0);
      }
    }
  }
  return iVar2;
}


// --- FUN_006d6424  @006d6424  body=210  c=2/5 ---
//   callees: FUN_004a3930, FUN_004a39b0, FUN_004ca428, FUN_004ca7dc, _Behaviour_GetBaseObject
//   callers: FUN_006d6514, FUN_006d6638


void FUN_006d6424(int param_1,int param_2)

{
  int iVar1;
  undefined1 local_2c [16];
  undefined1 local_1c [16];
  
  iVar1 = _Behaviour_GetBaseObject(param_1);
  if ((iVar1 != 0) && (param_2 != 0)) {
    if (*(char *)(param_1 + 0x15) == '\0') {
      FUN_004ca428(param_2,local_2c);
      FUN_004ca428(iVar1,local_1c);
      FUN_004a3930(local_1c,local_2c);
    }
    else {
      FUN_004ca428(param_2,local_2c);
      FUN_004ca428(iVar1,local_1c);
      FUN_004a39b0(local_1c,local_2c);
    }
    if (*(char *)(param_1 + 0x16) != '\0') {
      FUN_004ca7dc(param_2);
    }
    if (*(char *)(param_1 + 0x1c) != '\0') {
      FUN_004ca7dc(iVar1);
    }
  }
  return;
}


// --- FUN_006d64f8  @006d64f8  body=25  c=1/1 ---
//   callees: FUN_006d6770
//   callers: FUN_006d6984


void FUN_006d64f8(int param_1)

{
  while (0 < *(int *)(*(int *)(param_1 + 0x5c) + 0xc)) {
    FUN_006d6770(param_1,0);
  }
  return;
}


// --- FUN_006d6514  @006d6514  body=289  c=0/10 ---
//   callees: FUN_004ca428, FUN_006d5e54, FUN_006d6424, FUN_006d66bc, FUN_006d6770, FUN_00823584, GetSoundManager, _Behaviour_GetBaseObject, ... +2 more


void FUN_006d6514(int param_1)

{
  float10 fVar1;
  float10 fVar2;
  float10 fVar3;
  float10 fVar4;
  float10 fVar5;
  float10 fVar6;
  char cVar7;
  undefined *obj;
  undefined *puVar8;
  int iVar9;
  int iVar10;
  float10 in_ST0;
  float10 fVar11;
  float10 in_ST1;
  float10 in_ST2;
  float10 in_ST3;
  float10 in_ST4;
  float10 in_ST5;
  float10 in_ST6;
  float10 in_ST7;
  undefined4 uVar12;
  undefined4 uVar13;
  undefined4 uVar14;
  undefined4 uVar15;
  undefined4 uVar16;
  undefined4 uVar17;
  undefined4 uVar18;
  undefined4 uVar19;
  undefined4 uVar20;
  undefined4 uVar21;
  undefined4 uVar22;
  undefined4 local_30 [4];
  undefined1 local_20 [8];
  undefined4 local_18;
  
  iVar9 = *(int *)(*(int *)(param_1 + 0x5c) + 0xc) + -1;
  fVar11 = in_ST0;
  fVar1 = in_ST1;
  fVar2 = in_ST2;
  fVar3 = in_ST3;
  fVar4 = in_ST4;
  fVar5 = in_ST5;
  fVar6 = in_ST6;
  if (-1 < iVar9) {
    do {
      in_ST6 = in_ST7;
      in_ST5 = fVar6;
      in_ST4 = fVar5;
      in_ST3 = fVar4;
      in_ST2 = fVar3;
      in_ST1 = fVar2;
      in_ST0 = fVar1;
      uVar22 = *(undefined4 *)(*(int *)(*(int *)(param_1 + 0x5c) + 8) + iVar9 * 4);
      FUN_006d6424(param_1,uVar22);
      in_ST7 = in_ST6;
      if (*(float *)(param_1 + 0x38) < (float)fVar11) {
LAB_006d6557:
        FUN_006d6770(param_1,iVar9);
      }
      else {
        cVar7 = FUN_006d5e54(param_1,uVar22);
        if (cVar7 == '\0') goto LAB_006d6557;
      }
      iVar9 = iVar9 + -1;
      fVar11 = in_ST0;
      fVar1 = in_ST1;
      fVar2 = in_ST2;
      fVar3 = in_ST3;
      fVar4 = in_ST4;
      fVar5 = in_ST5;
      fVar6 = in_ST6;
    } while (iVar9 != -1);
  }
  iVar9 = _Behaviour_GetBaseObject(param_1);
  obj = (undefined *)_Collection_Create(&PTR_FUN_0089d228,1);
  if ((*(int *)PTR_DAT_008fc414 != 0) && (iVar9 != 0)) {
    FUN_004ca428(iVar9,local_30);
    FUN_004ca428(iVar9,local_20);
    uVar22 = *(undefined4 *)(param_1 + 0x3c);
    uVar21 = 0;
    uVar20 = 0;
    uVar19 = 0xffffffff;
    uVar18 = 0;
    uVar17 = 0;
    uVar16 = 0;
    uVar15 = 0;
    uVar14 = 0;
    uVar13 = 0;
    uVar12 = 0;
    puVar8 = GetSoundManager(*(undefined **)PTR_DAT_008fc414);
    FUN_00823584(puVar8,obj,0,uVar12,uVar13,uVar14,uVar15,uVar16,uVar17,uVar18,uVar19,uVar20,uVar21,
                 uVar22,local_18,local_30[0]);
  }
  iVar9 = *(int *)(obj + 0xc);
  if (-1 < iVar9 + -1) {
    iVar10 = 0;
    do {
      uVar22 = *(undefined4 *)(*(int *)(obj + 8) + iVar10 * 4);
      FUN_006d6424(param_1,uVar22);
      fVar11 = in_ST7;
      if ((float)in_ST0 <= *(float *)(param_1 + 0x38)) {
        cVar7 = FUN_006d5e54(param_1,uVar22);
        if (cVar7 != '\0') {
          FUN_006d66bc(param_1,uVar22);
        }
      }
      iVar10 = iVar10 + 1;
      iVar9 = iVar9 + -1;
      in_ST0 = in_ST1;
      in_ST1 = in_ST2;
      in_ST2 = in_ST3;
      in_ST3 = in_ST4;
      in_ST4 = in_ST5;
      in_ST5 = in_ST6;
      in_ST6 = in_ST7;
      in_ST7 = fVar11;
    } while (iVar9 != 0);
  }
  _TObject_Free(obj);
  return;
}


// --- FUN_006d6638  @006d6638  body=131  c=1/4 ---
//   callees: FUN_004a2b6c, FUN_004a6e64, FUN_006d6424, _Behaviour_GetBaseObject
//   callers: FUN_006d66bc


void FUN_006d6638(undefined4 param_1,int param_2)

{
  int iVar1;
  
  iVar1 = _Behaviour_GetBaseObject(param_1);
  if ((iVar1 != 0) && (param_2 != 0)) {
    FUN_006d6424(param_1,param_2);
    FUN_004a2b6c();
    FUN_004a6e64();
  }
  return;
}


// --- FUN_006d66bc  @006d66bc  body=179  c=1/8 ---
//   callees: FUN_006cdc44, FUN_006d2b64, FUN_006d6040, FUN_006d6098, FUN_006d6638, _Behaviour_GetBaseObject, _Collection_Add, _Collection_IndexOf
//   callers: FUN_006d6514


undefined1 FUN_006d66bc(int param_1,undefined *param_2)

{
  int iVar1;
  int iVar2;
  float10 in_ST0;
  float10 in_ST1;
  undefined1 local_18;
  
  iVar1 = _Behaviour_GetBaseObject(param_1);
  if (iVar1 == 0) {
    return local_18;
  }
  if (param_2 != (undefined *)0x0) {
    FUN_006d6638(param_1,param_2);
    iVar2 = FUN_006d6040(param_1,param_2);
    if (((((iVar2 == 0) || (*(int *)(iVar2 + 0x13c) == 0)) || (*(char *)(iVar2 + 0x5d) != '\0')) ||
        ((iVar1 == *(int *)(iVar2 + 0x13c) || (FUN_006d2b64(iVar2), (float10)(float)in_ST0 < in_ST1)
         ))) && (iVar2 = FUN_006d6098(param_1,param_2), iVar2 != 0)) {
      *(int *)(iVar2 + 0x13c) = iVar1;
    }
    if ((iVar2 != 0) &&
       (iVar1 = _Collection_IndexOf(*(TCollection_Internal **)(param_1 + 0x5c),param_2), iVar1 == -1
       )) {
      _Collection_Add(*(TCollection_Internal **)(param_1 + 0x5c),param_2);
      FUN_006cdc44(iVar2);
    }
    return local_18;
  }
  return local_18;
}


// --- FUN_006d6770  @006d6770  body=108  c=2/5 ---
//   callees: FUN_006cdc90, FUN_006d6040, FUN_006d62ec, FUN_0089de54, _Behaviour_GetBaseObject
//   callers: FUN_006d64f8, FUN_006d6514


void FUN_006d6770(int param_1,int param_2)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  
  if ((-1 < param_2) && (param_2 < *(int *)(*(int *)(param_1 + 0x5c) + 0xc))) {
    uVar1 = *(undefined4 *)(*(int *)(*(int *)(param_1 + 0x5c) + 8) + param_2 * 4);
    iVar2 = FUN_006d6040(param_1,uVar1);
    if (iVar2 != 0) {
      iVar3 = _Behaviour_GetBaseObject(param_1);
      if (iVar3 == *(int *)(iVar2 + 0x13c)) {
        FUN_006d62ec(param_1,uVar1);
        *(undefined4 *)(iVar2 + 0x13c) = 0;
      }
    }
    if (iVar2 != 0) {
      FUN_006cdc90(iVar2);
    }
    FUN_0089de54(*(undefined4 *)(param_1 + 0x5c),param_2);
  }
  return;
}


// --- FUN_006d67dc  @006d67dc  body=7  c=0/0 ---


undefined4 FUN_006d67dc(int param_1)

{
  return *(undefined4 *)(*(int *)(param_1 + 0x5c) + 0xc);
}


// --- FUN_006d6984  @006d6984  body=214  c=0/4 ---
//   callees: FUN_004cca10, FUN_006d64f8, _System_IsClass, _System_LStrAsg


void FUN_006d6984(int param_1,undefined *param_2)

{
  bool bVar1;
  
  bVar1 = _System_IsClass(param_2,(undefined *)&PTR_FUN_006c8ea4);
  if (bVar1) {
    _System_LStrAsg((char **)(param_1 + 0x10),*(char **)(param_2 + 0x10));
    *(undefined *)(param_1 + 0x14) = param_2[0x14];
    *(undefined *)(param_1 + 0x15) = param_2[0x15];
    *(undefined *)(param_1 + 0x16) = param_2[0x16];
    *(undefined4 *)(param_1 + 0x18) = *(undefined4 *)(param_2 + 0x18);
    *(undefined *)(param_1 + 0x1c) = param_2[0x1c];
    *(undefined4 *)(param_1 + 0x20) = *(undefined4 *)(param_2 + 0x20);
    *(undefined4 *)(param_1 + 0x24) = *(undefined4 *)(param_2 + 0x24);
    *(undefined4 *)(param_1 + 0x28) = *(undefined4 *)(param_2 + 0x28);
    *(undefined4 *)(param_1 + 0x2c) = *(undefined4 *)(param_2 + 0x2c);
    *(undefined4 *)(param_1 + 0x30) = *(undefined4 *)(param_2 + 0x30);
    *(undefined4 *)(param_1 + 0x34) = *(undefined4 *)(param_2 + 0x34);
    *(undefined4 *)(param_1 + 0x38) = *(undefined4 *)(param_2 + 0x38);
    *(undefined4 *)(param_1 + 0x3c) = *(undefined4 *)(param_2 + 0x3c);
    *(undefined *)(param_1 + 0x40) = param_2[0x40];
    *(undefined *)(param_1 + 0x41) = param_2[0x41];
    (**(code **)(**(int **)(param_1 + 0x44) + 8))
              (*(int **)(param_1 + 0x44),*(undefined4 *)(param_2 + 0x44));
    *(undefined *)(param_1 + 0x48) = param_2[0x48];
    (**(code **)(**(int **)(param_1 + 0x4c) + 8))
              (*(int **)(param_1 + 0x4c),*(undefined4 *)(param_2 + 0x4c));
    *(undefined *)(param_1 + 0x50) = param_2[0x50];
    (**(code **)(**(int **)(param_1 + 0x54) + 8))
              (*(int **)(param_1 + 0x54),*(undefined4 *)(param_2 + 0x54));
    *(undefined *)(param_1 + 0x58) = param_2[0x58];
    FUN_006d64f8(param_1);
    *(undefined4 *)(param_1 + 0x60) = *(undefined4 *)(param_2 + 0x60);
    *(undefined4 *)(param_1 + 100) = *(undefined4 *)(param_2 + 100);
  }
  FUN_004cca10(param_1,param_2);
  return;
}


// --- FUN_006d6acc  @006d6acc  body=167  c=0/2 ---
//   callees: FUN_006d6038, _System_LStrEqu


void FUN_006d6acc(int param_1,char *param_2,undefined4 param_3)

{
  bool bVar1;
  undefined1 uVar2;
  
  bVar1 = _System_LStrEqu(param_2,"Enable");
  uVar2 = (undefined1)param_3;
  if (bVar1) {
    *(undefined1 *)(param_1 + 0x14) = uVar2;
  }
  else {
    bVar1 = _System_LStrEqu(param_2,"FadeChildren");
    if (bVar1) {
      *(undefined1 *)(param_1 + 0x40) = uVar2;
    }
    else {
      bVar1 = _System_LStrEqu(param_2,"FilterVisible");
      if (bVar1) {
        *(undefined1 *)(param_1 + 0x41) = uVar2;
      }
      else {
        bVar1 = _System_LStrEqu(param_2,"DistXZ");
        if (bVar1) {
          *(undefined1 *)(param_1 + 0x15) = uVar2;
        }
        else {
          bVar1 = _System_LStrEqu(param_2,"DistXYZ");
          if (bVar1) {
            FUN_006d6038(param_1,param_3);
          }
          else {
            bVar1 = _System_LStrEqu(param_2,"DistBoundingObj");
            if (bVar1) {
              *(undefined1 *)(param_1 + 0x16) = uVar2;
            }
            else {
              bVar1 = _System_LStrEqu(param_2,"DistBoundingOwn");
              if (bVar1) {
                *(undefined1 *)(param_1 + 0x1c) = uVar2;
              }
            }
          }
        }
      }
    }
  }
  return;
}


// --- FUN_006d7fbc  @006d7fbc  body=148  c=0/4 ---
//   callees: FUN_004f0be4, _Collection_Count, _System_LStrAsg, _System_LStrClr


void FUN_006d7fbc(int param_1,char **param_2)

{
  int iVar1;
  int iVar2;
  
  iVar2 = *(int *)(param_1 + 0x14);
  if ((-1 < iVar2) &&
     (iVar1 = _Collection_Count(*(TCollection_Internal **)
                                 (*(int *)(*(int *)(param_1 + 0x10) + 0xbc) + 0x34)), iVar2 < iVar1)
     ) {
    iVar2 = FUN_004f0be4(*(undefined4 *)(*(int *)(*(int *)(param_1 + 0x10) + 0xbc) + 0x34),
                         *(undefined4 *)(param_1 + 0x14));
    if (*(int *)(*(int *)(iVar2 + 0x18) + 0x44) == 0) {
      iVar2 = FUN_004f0be4(*(undefined4 *)(*(int *)(*(int *)(param_1 + 0x10) + 0xbc) + 0x34),
                           *(undefined4 *)(param_1 + 0x14));
      _System_LStrAsg(param_2,*(char **)(iVar2 + 0x10));
      return;
    }
    iVar2 = FUN_004f0be4(*(undefined4 *)(*(int *)(*(int *)(param_1 + 0x10) + 0xbc) + 0x34),
                         *(undefined4 *)(param_1 + 0x14));
    _System_LStrAsg(param_2,*(char **)(*(int *)(*(int *)(*(int *)(iVar2 + 0x18) + 0x44) + 0x18) +
                                      0x3c));
    return;
  }
  _System_LStrClr(param_2);
  return;
}


// --- FUN_006d8050  @006d8050  body=31  c=1/1 ---
//   callees: FUN_004f0db4
//   callers: EffectHighlightGetOrCreate


void FUN_006d8050(int param_1,undefined4 param_2)

{
  undefined4 uVar1;
  
  uVar1 = FUN_004f0db4(*(undefined4 *)(*(int *)(*(int *)(param_1 + 0x10) + 0xbc) + 0x34),param_2);
  *(undefined4 *)(param_1 + 0x14) = uVar1;
  return;
}


// --- FUN_006d81d4  @006d81d4  body=32  c=0/1 ---
//   callees: _System_LStrEqu


void FUN_006d81d4(int param_1,char *param_2,undefined1 param_3)

{
  bool bVar1;
  
  bVar1 = _System_LStrEqu(param_2,"Visible");
  if (bVar1) {
    *(undefined1 *)(param_1 + 0x18) = param_3;
  }
  return;
}


// --- FUN_006d8620  @006d8620  body=140  c=0/2 ---
//   callees: FUN_00406270, FUN_004c4228


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_006d8620(void)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = &stack0xfffffffc;
  puStack_c = &LAB_006d86ac;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  _DAT_00904920 = _DAT_00904920 + 1;
  if (_DAT_00904920 == 0) {
    FUN_004c4228(&PTR_FUN_006c8650);
    FUN_004c4228(&PTR_FUN_006c87cc);
    FUN_004c4228(&PTR_FUN_006c897c);
    FUN_004c4228(&PTR_FUN_006c8adc);
    FUN_004c4228(&PTR_FUN_006c8c28);
    FUN_004c4228(&PTR_FUN_006c8d68);
    FUN_004c4228(&PTR_FUN_006c8ea4);
    FUN_004c4228(&PTR_FUN_006c8ff8);
    FUN_00406270(&PTR_s_cfInclude_008fa4d4,&DAT_0040111c,2);
  }
  *in_FS_OFFSET = uStack_10;
  return;
}


// --- FUN_006d8714  @006d8714  body=58  c=4/1 ---
//   callees: _System_IsClass
//   callers: EffectSourcePFXBurst, EffectSourcePFXIsotropicExplosion, EffectSourcePFXRingExplosion, EffectSourcePFXRingExplosionXY


undefined * FUN_006d8714(undefined *param_1)

{
  bool bVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006d8747;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  bVar1 = _System_IsClass(param_1,(undefined *)&PTR_FUN_00887d60);
  if (!bVar1) {
    param_1 = (undefined *)0x0;
  }
  *in_FS_OFFSET = uStack_1c;
  return param_1;
}


// --- FUN_006d875c  @006d875c  body=58  c=3/1 ---
//   callees: _System_IsClass
//   callers: EffectFireFXInit, EffectFireFXIsotropicExplosion, EffectFireFXRingExplosion


undefined * FUN_006d875c(undefined *param_1)

{
  bool bVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006d878f;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  bVar1 = _System_IsClass(param_1,(undefined *)&PTR_FUN_00885150);
  if (!bVar1) {
    param_1 = (undefined *)0x0;
  }
  *in_FS_OFFSET = uStack_1c;
  return param_1;
}


// --- FUN_006d87a4  @006d87a4  body=58  c=5/1 ---
//   callees: _System_IsClass
//   callers: BehaviourInertiaApplyForce, BehaviourInertiaApplyTorque, BehaviourInertiaApplyTranslationAcceleration, BehaviourInertiaMirrorTranslation, BehaviourInertiaSurfaceBounce


undefined * FUN_006d87a4(undefined *param_1)

{
  bool bVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006d87d7;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  bVar1 = _System_IsClass(param_1,(undefined *)&PTR_FUN_005f1428);
  if (!bVar1) {
    param_1 = (undefined *)0x0;
  }
  *in_FS_OFFSET = uStack_1c;
  return param_1;
}


// --- FUN_006d8834  @006d8834  body=58  c=1/1 ---
//   callees: _System_IsClass
//   callers: IsEffect


undefined * FUN_006d8834(undefined *param_1)

{
  bool bVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006d8867;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  bVar1 = _System_IsClass(param_1,(undefined *)&PTR_FUN_004c69a4);
  if (!bVar1) {
    param_1 = (undefined *)0x0;
  }
  *in_FS_OFFSET = uStack_1c;
  return param_1;
}


// --- FUN_006d887c  @006d887c  body=58  c=1/1 ---
//   callees: _System_IsClass
//   callers: IsBehaviour


undefined * FUN_006d887c(undefined *param_1)

{
  bool bVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006d88af;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  bVar1 = _System_IsClass(param_1,(undefined *)&PTR_FUN_004c67fc);
  if (!bVar1) {
    param_1 = (undefined *)0x0;
  }
  *in_FS_OFFSET = uStack_1c;
  return param_1;
}


// --- FUN_006d88c4  @006d88c4  body=58  c=4/1 ---
//   callees: _System_IsClass
//   callers: GetBehaviourPropertiesToParserByHandle, LoadPFXManagerFromParser, SavePFXManagerToParser, SetBehaviourPropertiesFromParserByHandle


undefined * FUN_006d88c4(undefined *param_1)

{
  bool bVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006d88f7;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  bVar1 = _System_IsClass(param_1,(undefined *)&PTR_FUN_00894e08);
  if (!bVar1) {
    param_1 = (undefined *)0x0;
  }
  *in_FS_OFFSET = uStack_1c;
  return param_1;
}


// --- FUN_006d890c  @006d890c  body=58  c=18/1 ---
//   callees: _System_IsClass
//   callers: BaseObjectBehaviourClear, BaseObjectBehaviourCreate, BaseObjectBehaviourCreateWithKey, BaseObjectBehavioursAssign, BaseObjectEffectClear, BaseObjectEffectCreate, BaseObjectEffectCreateWithKey, BaseObjectEffectsAssign, ... +10 more


undefined * FUN_006d890c(undefined *param_1)

{
  bool bVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006d893f;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  bVar1 = _System_IsClass(param_1,(undefined *)&PTR_FUN_004c659c);
  if (!bVar1) {
    param_1 = (undefined *)0x0;
  }
  *in_FS_OFFSET = uStack_1c;
  return param_1;
}


// --- FUN_006d8954  @006d8954  body=2984  c=1/0 ---
//   callers: FUN_00706880


undefined4 FUN_006d8954(int *param_1)

{
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetBehavioursCanAdd(objhnd: Integer; const classname: String): Boolean",
             GetBehavioursCanAdd);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetEffectsCanAdd(objhnd: Integer; const classname: String): Boolean"
             ,GetEffectsCanAdd);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetBehaviourUniqueItem(const classname: String): Boolean",
             GetBehaviourUniqueItem);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure BehaviourDestroy(behaviour: Integer)",BehaviourDestroy);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function BehaviourCreate(gohnd: Integer; const classname: String; uniq: Boolean; usecurrentparser: Boolean): Integer"
             ,BehaviourCreate);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function BehaviourCreateWithKey(gohnd: Integer; const classname, key: String; usecurrentparser: Boolean): Integer"
             ,BehaviourCreateWithKey);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure BehaviourClear(gohnd: Integer)",BehaviourClear);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure BehaviourClearRequested(gohnd: Integer)",BehaviourClearRequested);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetBehaviourByClassName(gohnd: Integer; const classname: String): Integer",
             GetBehaviourByClassName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetBehaviourByKey(gohnd: Integer; const key: String): Integer",
             GetBehaviourByKey);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetBehaviourByIndex(gohnd: Integer; const index: Integer): Integer",
             GetBehaviourByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetBehaviourCount(gohnd: Integer): Integer",GetBehaviourCount);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function BaseObjectBehaviourCreate(const objhnd: Integer; const classname: String; uniq: Boolean; usecurrentparser: Boolean): Integer"
             ,BaseObjectBehaviourCreate);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function BaseObjectBehaviourCreateWithKey(const objhnd: Integer; const classname, key: String; usecurrentparser: Boolean): Integer"
             ,BaseObjectBehaviourCreateWithKey);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure BaseObjectBehaviourClear(const objhnd: Integer)",
             BaseObjectBehaviourClear);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure BaseObjectBehavioursAssign(const srchnd, dsthnd: Integer)",
             BaseObjectBehavioursAssign);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure BaseObjectEffectsAssign(const srchnd, dsthnd: Integer)",
             BaseObjectEffectsAssign);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetBaseObjectBehaviourByClassName(const objhnd: Integer; const classname: String): Integer"
             ,GetBaseObjectBehaviourByClassName);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetBaseObjectBehaviourByKey(const objhnd: Integer; const key: String): Integer"
             ,GetBaseObjectBehaviourByKey);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetBaseObjectBehaviourByIndex(const objhnd: Integer; const index: Integer): Integer"
             ,GetBaseObjectBehaviourByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetBaseObjectBehaviourCount(const objhnd: Integer): Integer",
             GetBaseObjectBehaviourCount);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function EffectCreate(gohnd: Integer; const classname: String; uniq: Boolean; usecurrentparser: Boolean): Integer"
             ,EffectCreate);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function EffectCreateWithKey(gohnd: Integer; const classname, key: String; usecurrentparser: Boolean): Integer"
             ,EffectCreateWithKey);
  (**(code **)(*param_1 + 0x30))(param_1,"procedure EffectClear(gohnd: Integer)",EffectClear);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure EffectClearRequested(gohnd: Integer)",EffectClearRequested);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetEffectByClassName(gohnd: Integer; const classname: String): Integer",
             GetEffectByClassName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetEffectByKey(gohnd: Integer; const key: String): Integer",
             GetEffectByKey);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetEffectByIndex(gohnd: Integer; const index: Integer): Integer",
             GetEffectByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetEffectCount(gohnd: Integer): Integer",GetEffectCount);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function BaseObjectEffectCreate(objhnd: Integer; const classname: String; uniq: Boolean; usecurrentparser: Boolean): Integer"
             ,BaseObjectEffectCreate);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function BaseObjectEffectCreateWithKey(objhnd: Integer; const classname, key: String; usecurrentparser: Boolean): Integer"
             ,BaseObjectEffectCreateWithKey);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure BaseObjectEffectClear(objhnd: Integer)",BaseObjectEffectClear);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetBaseObjectEffectByClassName(objhnd: Integer; const classname: String): Integer"
             ,GetBaseObjectEffectByClassName);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetBaseObjectEffectByKey(objhnd: Integer; const key: String): Integer",
             GetBaseObjectEffectByKey);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetBaseObjectEffectByIndex(objhnd: Integer; const index: Integer): Integer",
             GetBaseObjectEffectByIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetBaseObjectEffectCount(objhnd: Integer): Integer",
             GetBaseObjectEffectCount);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetBehaviourIndex(behaviour: Integer): Integer",GetBehaviourIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetBehaviourIndex(behaviour, index: Integer)",SetBehaviourIndex);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetBehaviourClassName(behaviour: Integer): String",
             GetBehaviourClassName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetBehaviourKey(behaviour: Integer): String",GetBehaviourKey);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetBehaviourKey(behaviour: Integer; key: String)",SetBehaviourKey);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetBehaviourBaseObject(behaviour: Integer): Integer",
             GetBehaviourBaseObject);
  (**(code **)(*param_1 + 0x30))(param_1," function IsEffect(handle: Integer): Boolean",IsEffect);
  (**(code **)(*param_1 + 0x30))
            (param_1," function IsBehaviour(handle: Integer): Boolean",IsBehaviour);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetBehaviourPropertiesToParser(behaviour: Integer): Boolean",
             GetBehaviourPropertiesToParser);
  (**(code **)(*param_1 + 0x30))
            (param_1," function SetBehaviourPropertiesFromParser(behaviour: Integer): Boolean",
             SetBehaviourPropertiesFromParser);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetBehaviourPropertiesToParserByHandle(behaviour, parser: Integer): Boolean"
             ,GetBehaviourPropertiesToParserByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function SetBehaviourPropertiesFromParserByHandle(behaviour, parser: Integer): Boolean"
             ,SetBehaviourPropertiesFromParserByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function BehaviourPropertiesSaveToParserByHandle(behaviour, parser: Integer): Boolean"
             ,GetBehaviourPropertiesToParserByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function BehaviourPropertiesLoadFromParserByHandle(behaviour, parser: Integer): Boolean"
             ,SetBehaviourPropertiesFromParserByHandle);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetBehaviourBoolProperty(behaviour: Integer; const name: String; value: Boolean)"
             ,SetBehaviourBoolProperty);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetBehaviourIntProperty(behaviour: Integer; const name: String; value: Integer)"
             ,SetBehaviourIntProperty);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetBehaviourFloatProperty(behaviour: Integer; const name: String; value: Float)"
             ,SetBehaviourFloatProperty);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetBehaviourStringProperty(behaviour: Integer; const name: String; value: String)"
             ,SetBehaviourStringProperty);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetBehaviourVectorProperty(behaviour: Integer; const name: String; x, y, z, w: Float)"
             ,SetBehaviourVectorProperty);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetBehaviourAffineVectorProperty(behaviour: Integer; const name: String; x, y, z: Float)"
             ,SetBehaviourAffineVectorProperty);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetBehaviourBoolProperty(behaviour: Integer; const name: String): Boolean",
             GetBehaviourBoolProperty);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetBehaviourIntProperty(behaviour: Integer; const name: String): Integer",
             GetBehaviourIntProperty);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetBehaviourFloatProperty(behaviour: Integer; const name: String): Float",
             GetBehaviourFloatProperty);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetBehaviourStringProperty(behaviour: Integer; const name: String): String",
             GetBehaviourStringProperty);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetBehaviourVectorProperty(behaviour: Integer; const name: String; var x, y, z, w: Float)"
             ,GetBehaviourVectorProperty);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetBehaviourAffineVectorProperty(behaviour: Integer; const name: String; var x, y, z: Float)"
             ,GetBehaviourAffineVectorProperty);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure CalcThrowBehaviourDirection(behaviour: Integer; var x, y, z: Float)"
             ,CalcThrowBehaviourDirection);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetupThrowBehaviourSpeed(behaviour: Integer)",
             SetupThrowBehaviourSpeed);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetOrCreateBehaviourInertia(gohnd: Integer): Integer",
             GetOrCreateBehaviourInertia);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure BehaviourInertiaApplyTranslationAcceleration(behaviour: Integer; accelx, accely, accelz, accelw: Float)"
             ,BehaviourInertiaApplyTranslationAcceleration);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure BehaviourInertiaApplyForce(behaviour: Integer; forcex, forcey, forcez, forcew: Float)"
             ,BehaviourInertiaApplyForce);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure BehaviourInertiaApplyTorque(behaviour: Integer; turntorque, rolltorque, pitchtorque: Float)"
             ,BehaviourInertiaApplyTorque);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure BehaviourInertiaMirrorTranslation(behaviour: Integer)",
             BehaviourInertiaMirrorTranslation);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure BehaviourInertiaSurfaceBounce(behaviour: Integer; surfacenormalx, surfacenormaly, surfacenormalz, surfacenormalw, restitution: Float)"
             ,BehaviourInertiaSurfaceBounce);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPFXManagerExisted(const managername: String): Boolean",
             GetPFXManagerExisted);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetOrCreatePFXManager(const managername: String): Integer",
             GetOrCreatePFXManager);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPFXManagerType(const managername: String): String",
             GetPFXManagerType);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetPFXManagerType(const managername, pfxtype: String)",
             SetPFXManagerType);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure DestroyPFXManager(const managername: String)",DestroyPFXManager);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SavePFXManagerToParser(const managername: String; const parser: Integer)",
             SavePFXManagerToParser);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure LoadPFXManagerFromParser(const managername: String; const parser: Integer)",
             LoadPFXManagerFromParser);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPFXPerlinPFXManagerExisted(const managername: String): Boolean",
             GetPFXPerlinPFXManagerExisted);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPFXPerlinPFXManagerParticleCount(const managername: String): Integer",
             GetPFXPerlinPFXManagerParticleCount);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPFXPerlinPFXManagerZSort(const managername: String): Boolean",
             GetPFXPerlinPFXManagerZSort);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPFXPerlinPFXManagerZSort(const managername: String; const val: Boolean)",
             SetPFXPerlinPFXManagerZSort);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPFXPerlinPFXManagerZTest(const managername: String): Boolean",
             GetPFXPerlinPFXManagerZTest);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPFXPerlinPFXManagerZTest(const managername: String; const val: Boolean)",
             SetPFXPerlinPFXManagerZTest);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetPFXPerlinPFXManagerAcceleration(const managername: String; var x: Float; var y: Float; var z: Float)"
             ,GetPFXPerlinPFXManagerAcceleration);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPFXPerlinPFXManagerAcceleration(const managername: String; const x, y, z: Float)"
             ,SetPFXPerlinPFXManagerAcceleration);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPFXPerlinPFXManagerFriction(const managername: String): Float",
             GetPFXPerlinPFXManagerFriction);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPFXPerlinPFXManagerFriction(const managername: String; const val: Float)"
             ,SetPFXPerlinPFXManagerFriction);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPFXPerlinPFXManagerBlendingMode(const managername: String): String",
             GetPFXPerlinPFXManagerBlendingMode);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPFXPerlinPFXManagerBlendingMode(const managername: String; const val: String)"
             ,SetPFXPerlinPFXManagerBlendingMode);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPFXPerlinPFXManagerMixLSDiff0Factor(const managername: String): Float",
             GetPFXPerlinPFXManagerMixLSDiff0Factor);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPFXPerlinPFXManagerMixLSDiff0Factor(const managername: String; const val: Float)"
             ,SetPFXPerlinPFXManagerMixLSDiff0Factor);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPFXPerlinPFXManagerMixLSDiff0(const managername: String): Boolean",
             GetPFXPerlinPFXManagerMixLSDiff0);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPFXPerlinPFXManagerMixLSDiff0(const managername: String; const val: Boolean)"
             ,SetPFXPerlinPFXManagerMixLSDiff0);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPFXPerlinPFXManagerParticleSize(const managername: String): Float",
             GetPFXPerlinPFXManagerParticleSize);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPFXPerlinPFXManagerParticleSize(const managername: String; const val: Float)"
             ,SetPFXPerlinPFXManagerParticleSize);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPFXPerlinPFXManagerShareLibMaterialName(const managername: String): String"
             ,GetPFXPerlinPFXManagerShareLibMaterialName);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPFXPerlinPFXManagerShareLibMaterialName(const managername: String; const val: String)"
             ,SetPFXPerlinPFXManagerShareLibMaterialName);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPFXPerlinPFXManagerRotation(const managername: String): Float",
             GetPFXPerlinPFXManagerRotation);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPFXPerlinPFXManagerRotation(const managername: String; const val: Float)"
             ,SetPFXPerlinPFXManagerRotation);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPFXPerlinPFXManagerAspectRatio(const managername: String): Float"
             ,GetPFXPerlinPFXManagerAspectRatio);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPFXPerlinPFXManagerAspectRatio(const managername: String; const val: Float)"
             ,SetPFXPerlinPFXManagerAspectRatio);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPFXPerlinPFXManagerColorMode(const managername: String): String",
             GetPFXPerlinPFXManagerColorMode);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPFXPerlinPFXManagerColorMode(const managername: String; const val: String)"
             ,SetPFXPerlinPFXManagerColorMode);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPFXPerlinPFXManagerTexMapSize(const managername: String): Integer",
             GetPFXPerlinPFXManagerTexMapSize);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPFXPerlinPFXManagerTexMapSize(const managername: String; const val: Integer)"
             ,SetPFXPerlinPFXManagerTexMapSize);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPFXPerlinPFXManagerSmoothness(const managername: String): Float",
             GetPFXPerlinPFXManagerSmoothness);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPFXPerlinPFXManagerSmoothness(const managername: String; const val: Float)"
             ,SetPFXPerlinPFXManagerSmoothness);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPFXPerlinPFXManagerBrightness(const managername: String): Float",
             GetPFXPerlinPFXManagerBrightness);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPFXPerlinPFXManagerBrightness(const managername: String; const val: Float)"
             ,SetPFXPerlinPFXManagerBrightness);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPFXPerlinPFXManagerGamma(const managername: String): Float",
             GetPFXPerlinPFXManagerGamma);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPFXPerlinPFXManagerGamma(const managername: String; const val: Float)",
             SetPFXPerlinPFXManagerGamma);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPFXPerlinPFXManagerNoiseSeed(const managername: String): Integer"
             ,GetPFXPerlinPFXManagerNoiseSeed);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPFXPerlinPFXManagerNoiseSeed(const managername: String; const val: Integer)"
             ,SetPFXPerlinPFXManagerNoiseSeed);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPFXPerlinPFXManagerNoiseScale(const managername: String): Integer",
             GetPFXPerlinPFXManagerNoiseScale);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPFXPerlinPFXManagerNoiseScale(const managername: String; const val: Integer)"
             ,SetPFXPerlinPFXManagerNoiseScale);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPFXPerlinPFXManagerNoiseAmplitude(const managername: String): Integer",
             GetPFXPerlinPFXManagerNoiseAmplitude);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPFXPerlinPFXManagerNoiseAmplitude(const managername: String; const val: Integer)"
             ,SetPFXPerlinPFXManagerNoiseAmplitude);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPFXPerlinPFXManagerSpritesPerTexture(const managername: String): String",
             GetPFXPerlinPFXManagerSpritesPerTexture);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPFXPerlinPFXManagerSpritesPerTexture(const managername: String; const val: String)"
             ,SetPFXPerlinPFXManagerSpritesPerTexture);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPFXTracerFXManagerExisted(const managername: String): Boolean",
             GetPFXTracerFXManagerExisted);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPFXFountainFXManagerExisted(const managername: String): Boolean",
             GetPFXFountainFXManagerExisted);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPFXTrailFXManagerExisted(const managername: String): Boolean",
             GetPFXTrailFXManagerExisted);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPFXAtmosphereFXManagerExisted(const managername: String): Boolean",
             GetPFXAtmosphereFXManagerExisted);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPFXSpriteFXManagerExisted(const managername: String): Boolean",
             GetPFXSpriteFXManagerExisted);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPFXAnimatedSpriteFXManagerExisted(const managername: String): Boolean",
             GetPFXAnimatedSpriteFXManagerExisted);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPFXThorFXManagerExisted(const managername: String): Boolean",
             GetPFXThorFXManagerExisted);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPFXThorFXManagerMaxPoints(const managername: String): Integer",
             GetPFXThorFXManagerMaxPoints);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPFXThorFXManagerMaxPoints(const managername: String; const val: Integer)"
             ,SetPFXThorFXManagerMaxPoints);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPFXFireFXManagerExisted(const managername: String): Boolean",
             GetPFXFireFXManagerExisted);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPFXFireFXManagerParticleCount(const managername: String): Integer",
             GetPFXFireFXManagerParticleCount);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetPFXFireFXManagerFireDir(const managername: String; var x: Float; var y: Float; var z: Float; var w: Float)"
             ,GetPFXFireFXManagerFireDir);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPFXFireFXManagerFireDir(const managername: String; x, y, z, w: Float)",
             SetPFXFireFXManagerFireDir);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetPFXFireFXManagerInitialDir(const managername: String; var x: Float; var y: Float; var z: Float; var w: Float)"
             ,GetPFXFireFXManagerInitialDir);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPFXFireFXManagerInitialDir(const managername: String; x, y, z, w: Float)"
             ,SetPFXFireFXManagerInitialDir);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPFXFireFXManagerMaxParticles(const managername: String): Integer"
             ,GetPFXFireFXManagerMaxParticles);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPFXFireFXManagerMaxParticles(const managername: String; const val: Integer)"
             ,SetPFXFireFXManagerMaxParticles);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPFXFireFXManagerParticleSize(const managername: String): Float",
             GetPFXFireFXManagerParticleSize);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPFXFireFXManagerParticleSize(const managername: String; const val: Float)"
             ,SetPFXFireFXManagerParticleSize);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetPFXFireFXManagerInnerColor(const managername: String; var r: Float; var g: Float; var b: Float; var a: Float)"
             ,GetPFXFireFXManagerInnerColor);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPFXFireFXManagerInnerColor(const managername: String; r, g, b, a: Float)"
             ,SetPFXFireFXManagerInnerColor);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetPFXFireFXManagerOuterColor(const managername: String; var r: Float; var g: Float; var b: Float; var a: Float)"
             ,GetPFXFireFXManagerOuterColor);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPFXFireFXManagerOuterColor(const managername: String; r, g, b, a: Float)"
             ,SetPFXFireFXManagerOuterColor);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPFXFireFXManagerFireDensity(const managername: String): Float",
             GetPFXFireFXManagerFireDensity);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPFXFireFXManagerFireDensity(const managername: String; const val: Float)"
             ,SetPFXFireFXManagerFireDensity);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPFXFireFXManagerFireEvaporation(const managername: String): Float",
             GetPFXFireFXManagerFireEvaporation);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPFXFireFXManagerFireEvaporation(const managername: String; const val: Float)"
             ,SetPFXFireFXManagerFireEvaporation);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPFXFireFXManagerFireCrown(const managername: String): Float",
             GetPFXFireFXManagerFireCrown);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPFXFireFXManagerFireCrown(const managername: String; const val: Float)",
             SetPFXFireFXManagerFireCrown);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPFXFireFXManagerParticleLife(const managername: String): Integer"
             ,GetPFXFireFXManagerParticleLife);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPFXFireFXManagerParticleLife(const managername: String; const val: Integer)"
             ,SetPFXFireFXManagerParticleLife);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPFXFireFXManagerFireBurst(const managername: String): Float",
             GetPFXFireFXManagerFireBurst);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPFXFireFXManagerFireBurst(const managername: String; const val: Float)",
             SetPFXFireFXManagerFireBurst);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPFXFireFXManagerFireRadius(const managername: String): Float",
             GetPFXFireFXManagerFireRadius);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPFXFireFXManagerFireRadius(const managername: String; const val: Float)",
             SetPFXFireFXManagerFireRadius);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPFXFireFXManagerDisabled(const managername: String): Boolean",
             GetPFXFireFXManagerDisabled);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPFXFireFXManagerDisabled(const managername: String; const val: Boolean)",
             SetPFXFireFXManagerDisabled);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPFXFireFXManagerPaused(const managername: String): Boolean",
             GetPFXFireFXManagerPaused);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPFXFireFXManagerPaused(const managername: String; const val: Boolean)",
             SetPFXFireFXManagerPaused);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function GetPFXFireFXManagerParticleInterval(const managername: String): Float",
             GetPFXFireFXManagerParticleInterval);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPFXFireFXManagerParticleInterval(const managername: String; const val: Float)"
             ,SetPFXFireFXManagerParticleInterval);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPFXFireFXManagerUseInterval(const managername: String): Boolean",
             GetPFXFireFXManagerUseInterval);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPFXFireFXManagerUseInterval(const managername: String; const val: Boolean)"
             ,SetPFXFireFXManagerUseInterval);
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetPFXFireFXManagerNoZWrite(const managername: String): Boolean",
             GetPFXFireFXManagerNoZWrite);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetPFXFireFXManagerNoZWrite(const managername: String; const val: Boolean)",
             SetPFXFireFXManagerNoZWrite);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure EffectSourcePFXBurst(const effect: Integer; time: Float; nb: Integer)",
             EffectSourcePFXBurst);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure EffectSourcePFXIsotropicExplosion(const effect: Integer; time: Float; mininitialspeed, maxinitialspeed: Float; nbparticles: Integer)"
             ,EffectSourcePFXIsotropicExplosion);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure EffectSourcePFXRingExplosion(const effect: Integer; time: Float; mininitialspeed, maxinitialspeed: Float; nbparticles: Integer)"
             ,EffectSourcePFXRingExplosion);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure EffectSourcePFXRingExplosionXY(const effect: Integer; time: Float; mininitialspeed, maxinitialspeed: Float; ringxvectorx, ringxvectory, ringxvectorz, ringyvectorx, ringyvectory, ringyvectorz: Float; nbparticles: Integer)"
             ,EffectSourcePFXRingExplosionXY);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure EffectFireFXInit(const effect: Integer)",EffectFireFXInit);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure EffectFireFXIsotropicExplosion(const effect: Integer; mininitialspeed, maxinitialspeed, lifeboostfactor: Float; nbparticles: Integer)"
             ,EffectFireFXIsotropicExplosion);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure EffectFireFXRingExplosion(const effect: Integer; mininitialspeed, maxinitialspeed, lifeboostfactor: Float; ringxvectorx, ringxvectory, ringxvectorz, ringyvectorx, ringyvectory, ringyvectorz: Float; nbparticles: Integer)"
             ,EffectFireFXRingExplosion);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure GetHighlightRenderSettings(var size, dirx, diry, dirz: Float; var texs: Integer; var scaling, visible: Boolean)"
             ,GetHighlightRenderSettings);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure SetHighlightRenderSettings(const size, dirx, diry, dirz: Float; texs: Integer; scaling, visible: Boolean)"
             ,SetHighlightRenderSettings);
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function EffectHighlightGetOrCreate(hnd: Integer; key: String; visible: Boolean; mat: String): Integer"
             ,EffectHighlightGetOrCreate);
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure EffectHighlightRemove(hnd: Integer; key: String)",
             EffectHighlightRemove);
  return 1;
}


