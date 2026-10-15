
void FUN_0082ad50(int param_1)

{
  undefined4 *puVar1;
  int iVar2;
  undefined4 local_28;
  undefined4 local_24;
  undefined4 local_20;
  undefined1 local_1c [12];
  
  FUN_004a7890(param_1 + 0x34,param_1 + 0x54,param_1 + 0x14,param_1 + 100);
  FUN_004a7890(param_1 + 0x34,param_1 + 0x44,param_1 + 0x14,param_1 + 0x70);
  FUN_004a7890(param_1 + 0x34,param_1 + 0x44,param_1 + 4,param_1 + 0x7c);
  FUN_004a7890(param_1 + 0x34,param_1 + 0x54,param_1 + 4,param_1 + 0x88);
  FUN_004a7890(param_1 + 0x24,param_1 + 0x54,param_1 + 0x14,param_1 + 0x94);
  FUN_004a7890(param_1 + 0x24,param_1 + 0x44,param_1 + 0x14,param_1 + 0xa0);
  FUN_004a7890(param_1 + 0x24,param_1 + 0x44,param_1 + 4,param_1 + 0xac);
  FUN_004a7890(param_1 + 0x24,param_1 + 0x54,param_1 + 4,param_1 + 0xb8);
  puVar1 = (undefined4 *)(param_1 + 0xc4);
  *puVar1 = *(undefined4 *)(param_1 + 0x94);
  *(undefined4 *)(param_1 + 200) = *(undefined4 *)(param_1 + 0x98);
  *(undefined4 *)(param_1 + 0xcc) = *(undefined4 *)(param_1 + 0x9c);
  *(undefined4 *)(param_1 + 0xd0) = *(undefined4 *)(param_1 + 100);
  *(undefined4 *)(param_1 + 0xd4) = *(undefined4 *)(param_1 + 0x68);
  *(undefined4 *)(param_1 + 0xd8) = *(undefined4 *)(param_1 + 0x6c);
  *(undefined4 *)(param_1 + 0xdc) = *(undefined4 *)(param_1 + 0x88);
  *(undefined4 *)(param_1 + 0xe0) = *(undefined4 *)(param_1 + 0x8c);
  *(undefined4 *)(param_1 + 0xe4) = *(undefined4 *)(param_1 + 0x90);
  *(undefined4 *)(param_1 + 0xe8) = *(undefined4 *)(param_1 + 0xb8);
  *(undefined4 *)(param_1 + 0xec) = *(undefined4 *)(param_1 + 0xbc);
  *(undefined4 *)(param_1 + 0xf0) = *(undefined4 *)(param_1 + 0xc0);
  *(undefined4 *)(param_1 + 0xf4) = *(undefined4 *)(param_1 + 0xa0);
  *(undefined4 *)(param_1 + 0xf8) = *(undefined4 *)(param_1 + 0xa4);
  *(undefined4 *)(param_1 + 0xfc) = *(undefined4 *)(param_1 + 0xa8);
  *(undefined4 *)(param_1 + 0x100) = *(undefined4 *)(param_1 + 0x70);
  *(undefined4 *)(param_1 + 0x104) = *(undefined4 *)(param_1 + 0x74);
  *(undefined4 *)(param_1 + 0x108) = *(undefined4 *)(param_1 + 0x78);
  *(undefined4 *)(param_1 + 0x10c) = *(undefined4 *)(param_1 + 0x7c);
  *(undefined4 *)(param_1 + 0x110) = *(undefined4 *)(param_1 + 0x80);
  *(undefined4 *)(param_1 + 0x114) = *(undefined4 *)(param_1 + 0x84);
  *(undefined4 *)(param_1 + 0x118) = *(undefined4 *)(param_1 + 0xac);
  *(undefined4 *)(param_1 + 0x11c) = *(undefined4 *)(param_1 + 0xb0);
  *(undefined4 *)(param_1 + 0x120) = *(undefined4 *)(param_1 + 0xb4);
  iVar2 = 0;
  do {
    FUN_004a2504(param_1 + 0xf4 + iVar2 * 0xc,puVar1 + iVar2 * 3,&local_28,
                 *(undefined4 *)(param_1 + 0x130));
    FUN_004a368c(&local_28,local_1c);
    FUN_004a2338(puVar1 + iVar2 * 3,local_1c,&local_28);
    *(undefined4 *)(param_1 + 0xf4 + iVar2 * 0xc) = local_28;
    *(undefined4 *)(param_1 + 0xf8 + iVar2 * 0xc) = local_24;
    *(undefined4 *)(param_1 + 0xfc + iVar2 * 0xc) = local_20;
    iVar2 = iVar2 + 1;
  } while (iVar2 != 4);
  return;
}

