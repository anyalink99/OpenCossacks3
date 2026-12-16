// =============================================================== //
// Anonymous bucket: 0x006axxxx  (6 functions)
// =============================================================== //
//
// Table of contents:
//   FUN_006a9360             @ 006a9360  body=264, c=1/7
//   FUN_006a946c             @ 006a946c  body=115, c=2/1
//   FUN_006a94e0             @ 006a94e0  body=58, c=1/0
//   FUN_006a951c             @ 006a951c  body=295, c=2/2
//   FUN_006a9644             @ 006a9644  body=117, c=1/2
//   FUN_006a96bc             @ 006a96bc  body=134, c=1/0
//
// =============================================================== //

// --- FUN_006a9360  @006a9360  body=264  c=1/7 ---
//   callees: FUN_005103e0, FUN_00768d30, GetAIRegionManager, GetDMScriptRoot, _Collection_Count, _System_LStrEqu, _Vector_Init3Reversed
//   callers: AutoScanAIRegionEvadePortal


int FUN_006a9360(undefined4 *param_1,undefined4 param_2,undefined4 param_3,int param_4)

{
  bool bVar1;
  undefined *puVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  float10 in_ST0;
  float10 in_ST1;
  float10 in_ST2;
  float10 in_ST3;
  float10 fVar6;
  float10 in_ST4;
  float10 in_ST5;
  float10 in_ST6;
  float10 in_ST7;
  float10 fVar7;
  undefined1 local_1c [12];
  undefined4 local_10;
  undefined4 uStack_c;
  undefined4 uStack_8;
  
  local_10 = *param_1;
  uStack_c = param_1[1];
  uStack_8 = param_1[2];
  GetDMScriptRoot();
  puVar2 = GetAIRegionManager();
  iVar3 = _Collection_Count(*(TCollection_Internal **)(puVar2 + 0x34));
  if (-1 < iVar3 + -1) {
    iVar5 = 0;
    do {
      GetDMScriptRoot();
      puVar2 = GetAIRegionManager();
      iVar4 = FUN_00768d30(*(undefined4 *)(puVar2 + 0x34),iVar5);
      bVar1 = _System_LStrEqu(*(char **)(iVar4 + 0x60),*(char **)(param_4 + 8));
      fVar6 = in_ST3;
      if (bVar1) {
        _Vector_Init3Reversed(local_1c);
        fVar6 = in_ST7;
        FUN_005103e0(&local_10,local_1c);
        if (in_ST0 < (float10)10.0) {
          return iVar4;
        }
        fVar7 = fVar6;
        _Vector_Init3Reversed(local_1c);
        in_ST0 = in_ST4;
        in_ST4 = fVar7;
        FUN_005103e0(&local_10,local_1c);
        if (in_ST1 < (float10)10.0) {
          return iVar4;
        }
        fVar7 = in_ST4;
        _Vector_Init3Reversed(local_1c);
        in_ST1 = in_ST5;
        in_ST5 = fVar7;
        FUN_005103e0(&local_10,local_1c);
        if (in_ST2 < (float10)10.0) {
          return iVar4;
        }
        fVar7 = in_ST5;
        _Vector_Init3Reversed(local_1c);
        in_ST2 = in_ST6;
        in_ST6 = fVar7;
        FUN_005103e0(&local_10,local_1c);
        in_ST7 = in_ST6;
        if (in_ST3 < (float10)10.0) {
          return iVar4;
        }
      }
      iVar5 = iVar5 + 1;
      iVar3 = iVar3 + -1;
      in_ST3 = fVar6;
    } while (iVar3 != 0);
  }
  return 0;
}


// --- FUN_006a946c  @006a946c  body=115  c=2/1 ---
//   callees: FUN_0084a958
//   callers: FUN_006a951c, FUN_006a9644


undefined4 FUN_006a946c(int param_1,int param_2,undefined4 param_3,int param_4)

{
  int iVar1;
  char cVar2;
  
  iVar1 = param_2 * 2;
  cVar2 = FUN_0084a958(*(undefined4 *)(param_4 + -4),iVar1,param_1 * 2);
  if ((((cVar2 != '\0') &&
       (cVar2 = FUN_0084a958(*(undefined4 *)(param_4 + -4),iVar1 + 1,param_1 * 2), cVar2 != '\0'))
      && (cVar2 = FUN_0084a958(*(undefined4 *)(param_4 + -4),param_2 * 2,param_1 * 2 + 1),
         cVar2 != '\0')) &&
     (cVar2 = FUN_0084a958(*(undefined4 *)(param_4 + -4),iVar1 + 1,param_1 * 2 + 1), cVar2 != '\0'))
  {
    return 1;
  }
  return 0;
}


// --- FUN_006a94e0  @006a94e0  body=58  c=1/0 ---
//   callers: AutoScanAIRegionEvadePortal


void FUN_006a94e0(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int in_stack_00000004;
  
  iVar4 = *(int *)(in_stack_00000004 + -8);
  if (-1 < iVar4 + -1) {
    iVar2 = 0;
    do {
      iVar1 = *(int *)(in_stack_00000004 + -0xc);
      if (-1 < iVar1 + -1) {
        iVar3 = 0;
        do {
          *(undefined1 *)(*(int *)(*(int *)(in_stack_00000004 + -0x10) + iVar2 * 4) + iVar3) = 0;
          iVar3 = iVar3 + 1;
          iVar1 = iVar1 + -1;
        } while (iVar1 != 0);
      }
      iVar2 = iVar2 + 1;
      iVar4 = iVar4 + -1;
    } while (iVar4 != 0);
  }
  return;
}


// --- FUN_006a951c  @006a951c  body=295  c=2/2 ---
//   callees: FUN_006a946c, FUN_006a951c
//   callers: FUN_006a951c, FUN_006a9644


void FUN_006a951c(int param_1,int param_2,int param_3,int param_4)

{
  char cVar1;
  int iVar2;
  undefined1 uVar3;
  int iVar4;
  int iVar5;
  
  uVar3 = (undefined1)param_3;
  *(undefined1 *)(*(int *)(*(int *)(param_4 + -0x10) + param_1 * 4) + param_2) = uVar3;
  iVar2 = param_3;
  iVar5 = param_1;
  while (((iVar4 = iVar5 + -1, -1 < iVar4 &&
          (*(char *)(*(int *)(*(int *)(param_4 + -0x10) + iVar4 * 4) + param_2) == '\0')) &&
         (cVar1 = FUN_006a946c(iVar4,param_2,iVar2), iVar2 = param_4, cVar1 != '\0'))) {
    *(undefined1 *)(*(int *)(*(int *)(param_4 + -0x10) + iVar4 * 4) + param_2) = uVar3;
    iVar5 = iVar4;
  }
  while (((iVar4 = param_1 + 1, iVar4 < *(int *)(param_4 + -8) &&
          (*(char *)(*(int *)(*(int *)(param_4 + -0x10) + iVar4 * 4) + param_2) == '\0')) &&
         (cVar1 = FUN_006a946c(iVar4,param_2,iVar2), iVar2 = param_4, cVar1 != '\0'))) {
    *(undefined1 *)(*(int *)(*(int *)(param_4 + -0x10) + iVar4 * 4) + param_2) = uVar3;
    param_1 = iVar4;
  }
  for (; iVar5 <= param_1; iVar5 = iVar5 + 1) {
    if (((0 < param_2) &&
        (*(char *)(*(int *)(*(int *)(param_4 + -0x10) + iVar5 * 4) + -1 + param_2) == '\0')) &&
       (cVar1 = FUN_006a946c(iVar5,param_2 + -1,iVar2), iVar2 = param_4, cVar1 != '\0')) {
      FUN_006a951c(iVar5,param_2 + -1,param_3);
    }
    if (((param_2 < *(int *)(param_4 + -0xc) + -1) &&
        (*(char *)(*(int *)(*(int *)(param_4 + -0x10) + iVar5 * 4) + 1 + param_2) == '\0')) &&
       (cVar1 = FUN_006a946c(iVar5,param_2 + 1,iVar2), iVar2 = param_4, cVar1 != '\0')) {
      FUN_006a951c(iVar5,param_2 + 1,param_3);
    }
  }
  return;
}


// --- FUN_006a9644  @006a9644  body=117  c=1/2 ---
//   callees: FUN_006a946c, FUN_006a951c
//   callers: AutoScanAIRegionEvadePortal


char FUN_006a9644(undefined4 param_1,undefined4 param_2,int param_3,int param_4)

{
  char cVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined4 local_c;
  undefined1 local_5;
  
  local_5 = '\0';
  local_c = *(int *)(param_4 + -8);
  if (-1 < local_c + -1) {
    iVar3 = 0;
    do {
      iVar4 = *(int *)(param_4 + -0xc);
      if (-1 < iVar4 + -1) {
        iVar2 = 0;
        do {
          if (*(char *)(*(int *)(*(int *)(param_4 + -0x10) + iVar3 * 4) + iVar2) == '\0') {
            cVar1 = FUN_006a946c(iVar3,iVar2,param_3);
            param_3 = param_4;
            if (cVar1 != '\0') {
              local_5 = local_5 + '\x01';
              FUN_006a951c(iVar3,iVar2,local_5);
            }
          }
          iVar2 = iVar2 + 1;
          iVar4 = iVar4 + -1;
        } while (iVar4 != 0);
      }
      iVar3 = iVar3 + 1;
      local_c = local_c + -1;
    } while (local_c != 0);
  }
  return local_5;
}


// --- FUN_006a96bc  @006a96bc  body=134  c=1/0 ---
//   callers: AutoScanAIRegionEvadePortal


undefined4 FUN_006a96bc(uint param_1,undefined4 param_2,undefined4 param_3,int param_4)

{
  int iVar1;
  int iVar2;
  int iVar3;
  uint uVar4;
  undefined4 local_18;
  undefined4 local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined1 local_5;
  
  local_5 = 0;
  local_10 = 0;
  local_14 = param_1 & 0xff;
  local_c = 0;
  if (local_14 != 0) {
    uVar4 = 1;
    do {
      local_c = 0;
      local_18 = *(int *)(param_4 + -8);
      if (-1 < local_18 + -1) {
        iVar2 = 0;
        do {
          iVar1 = *(int *)(param_4 + -0xc);
          if (-1 < iVar1 + -1) {
            iVar3 = 0;
            do {
              if (uVar4 == *(byte *)(*(int *)(*(int *)(param_4 + -0x10) + iVar2 * 4) + iVar3)) {
                local_c = local_c + 1;
              }
              iVar3 = iVar3 + 1;
              iVar1 = iVar1 + -1;
            } while (iVar1 != 0);
          }
          iVar2 = iVar2 + 1;
          local_18 = local_18 + -1;
        } while (local_18 != 0);
      }
      if ((int)local_10 <= (int)local_c) {
        local_10 = local_c;
        local_5 = (undefined1)uVar4;
        local_c = uVar4;
      }
      uVar4 = uVar4 + 1;
      local_14 = local_14 - 1;
    } while (local_14 != 0);
  }
  return CONCAT31((int3)(local_c >> 8),local_5);
}


