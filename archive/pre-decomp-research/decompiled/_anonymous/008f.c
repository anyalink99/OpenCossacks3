// =============================================================== //
// Anonymous bucket: 0x008fxxxx  (13 functions)
// =============================================================== //
//
// Table of contents:
//   FUN_008f001c             @ 008f001c  body=73, c=0/2
//   FUN_008f0150             @ 008f0150  body=55, c=0/1
//   FUN_008f0188             @ 008f0188  body=55, c=0/1
//   FUN_008f01c0             @ 008f01c0  body=32, c=0/1
//   FUN_008f01e0             @ 008f01e0  body=32, c=0/1
//   FUN_008f0658             @ 008f0658  body=68, c=0/3
//   FUN_008f069c             @ 008f069c  body=68, c=0/3
//   FUN_008f07b0             @ 008f07b0  body=50, c=2/3
//   FUN_008f07e4             @ 008f07e4  body=35, c=2/2
//   FUN_008f0808             @ 008f0808  body=80, c=0/6
//   FUN_008f0884             @ 008f0884  body=148, c=0/5
//   FUN_008f0918             @ 008f0918  body=238, c=0/10
//   FUN_008f0b20             @ 008f0b20  body=31, c=0/0
//
// =============================================================== //

// --- FUN_008f001c  @008f001c  body=73  c=0/2 ---
//   callees: FUN_00710070, FUN_00716b80


void FUN_008f001c(int param_1,undefined4 param_2,undefined1 param_3,undefined4 param_4,
                 undefined4 param_5,undefined1 param_6)

{
  int iVar1;
  
  if (*(int *)(param_1 + 0x2fc) != 0) {
    iVar1 = FUN_00710070(*(int *)(param_1 + 0x2fc));
    if (*(int *)(iVar1 + 0x50) != 0) {
      FUN_00716b80(*(undefined4 *)(param_1 + 0x2fc),param_2,param_3,param_4,param_5,param_6);
    }
  }
  return;
}


// --- FUN_008f0150  @008f0150  body=55  c=0/1 ---
//   callees: FUN_00716e2c


void FUN_008f0150(int param_1,undefined4 param_2,undefined1 param_3,undefined4 param_4,
                 undefined4 *param_5)

{
  undefined4 local_d;
  undefined4 uStack_9;
  undefined1 local_5;
  
  local_d = *param_5;
  uStack_9 = param_5[1];
  if (*(int *)(param_1 + 0x2fc) != 0) {
    local_5 = param_3;
    FUN_00716e2c(*(int *)(param_1 + 0x2fc),param_2,param_3,param_4,&local_d);
  }
  return;
}


// --- FUN_008f0188  @008f0188  body=55  c=0/1 ---
//   callees: FUN_00716f68


void FUN_008f0188(int param_1,undefined4 param_2,undefined1 param_3,undefined4 param_4,
                 undefined4 *param_5)

{
  undefined4 local_d;
  undefined4 uStack_9;
  undefined1 local_5;
  
  local_d = *param_5;
  uStack_9 = param_5[1];
  if (*(int *)(param_1 + 0x2fc) != 0) {
    local_5 = param_3;
    FUN_00716f68(*(int *)(param_1 + 0x2fc),param_2,param_3,param_4,&local_d);
  }
  return;
}


// --- FUN_008f01c0  @008f01c0  body=32  c=0/1 ---
//   callees: FUN_007171e4


void FUN_008f01c0(int param_1,undefined4 param_2,undefined4 param_3,undefined1 param_4)

{
  if (*(int *)(param_1 + 0x2fc) != 0) {
    FUN_007171e4(*(int *)(param_1 + 0x2fc),param_2,param_3,param_4);
  }
  return;
}


// --- FUN_008f01e0  @008f01e0  body=32  c=0/1 ---
//   callees: FUN_007172b0


void FUN_008f01e0(int param_1,undefined4 param_2,undefined4 param_3,undefined1 param_4)

{
  if (*(int *)(param_1 + 0x2fc) != 0) {
    FUN_007172b0(*(int *)(param_1 + 0x2fc),param_2,param_3,param_4);
  }
  return;
}


// --- FUN_008f0658  @008f0658  body=68  c=0/3 ---
//   callees: FUN_00473790, FUN_00491afc, FUN_007171e4


void FUN_008f0658(int param_1,int param_2)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = *(int *)(param_1 + 0x2fc);
  if (((iVar1 == 0) || (*(char *)(iVar1 + 0x74) != '\x02')) ||
     (*(char *)(*(int *)(iVar1 + 0x70) + 0x40) == '\0')) {
    FUN_00491afc(param_1,param_2);
  }
  else {
    uVar2 = FUN_00473790(*(undefined4 *)(param_2 + 8));
    FUN_007171e4(iVar1,param_1,param_2 + 4,uVar2);
  }
  return;
}


// --- FUN_008f069c  @008f069c  body=68  c=0/3 ---
//   callees: FUN_00473790, FUN_00491be0, FUN_007172b0


void FUN_008f069c(int param_1,int param_2)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = *(int *)(param_1 + 0x2fc);
  if (((iVar1 == 0) || (*(char *)(iVar1 + 0x74) != '\x02')) ||
     (*(char *)(*(int *)(iVar1 + 0x70) + 0x40) == '\0')) {
    FUN_00491be0(param_1,param_2);
  }
  else {
    uVar2 = FUN_00473790(*(undefined4 *)(param_2 + 8));
    FUN_007172b0(iVar1,param_1,param_2 + 4,uVar2);
  }
  return;
}


// --- FUN_008f07b0  @008f07b0  body=50  c=2/3 ---
//   callees: FUN_00492324, FUN_008f07e4, RegisterHotKey
//   callers: FUN_008f0808, FUN_008f0884


void FUN_008f07b0(undefined4 param_1)

{
  HWND pHVar1;
  int iVar2;
  UINT UVar3;
  UINT UVar4;
  
  FUN_008f07e4(param_1);
  UVar4 = 0x2c;
  UVar3 = 0;
  iVar2 = 0x65;
  pHVar1 = (HWND)FUN_00492324(param_1);
  RegisterHotKey(pHVar1,iVar2,UVar3,UVar4);
  UVar4 = 0x2c;
  UVar3 = 1;
  iVar2 = 0x66;
  pHVar1 = (HWND)FUN_00492324(param_1);
  RegisterHotKey(pHVar1,iVar2,UVar3,UVar4);
  return;
}


// --- FUN_008f07e4  @008f07e4  body=35  c=2/2 ---
//   callees: FUN_00492324, UnregisterHotKey
//   callers: FUN_008f07b0, FUN_008f0918


void FUN_008f07e4(undefined4 param_1)

{
  HWND pHVar1;
  int iVar2;
  
  iVar2 = 0x65;
  pHVar1 = (HWND)FUN_00492324(param_1);
  UnregisterHotKey(pHVar1,iVar2);
  iVar2 = 0x66;
  pHVar1 = (HWND)FUN_00492324(param_1);
  UnregisterHotKey(pHVar1,iVar2);
  return;
}


// --- FUN_008f0808  @008f0808  body=80  c=0/6 ---
//   callees: FUN_00474e04, FUN_00607e30, FUN_00607e5c, FUN_008f07b0, _System_FinalizeRecord, _TObject_AfterConstructionFrame


undefined * FUN_008f0808(undefined *param_1,char param_2,undefined4 param_3)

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
  FUN_00607e30(1);
  FUN_00607e5c(1);
  FUN_00474e04(param_1,0,param_3);
  FUN_008f07b0(param_1);
  if (cVar1 != '\0') {
    _System_FinalizeRecord(param_1);
    *in_FS_OFFSET = uStack_1c;
  }
  return param_1;
}


// --- FUN_008f0884  @008f0884  body=148  c=0/5 ---
//   callees: FUN_0057b1c4, FUN_0057c964, FUN_0071777c, FUN_007179a4, FUN_008f07b0


void FUN_008f0884(int param_1)

{
  int iVar1;
  char cVar2;
  
  iVar1 = *(int *)(param_1 + 0x2fc);
  if ((((iVar1 != 0) && (*(int *)(iVar1 + 0x54) != 0)) && (*(char *)(iVar1 + 0x74) == '\x02')) &&
     ((*(int *)(param_1 + 0x30c) == 0 && (*(char *)(param_1 + 0x304) == '\0')))) {
    *(undefined1 *)(param_1 + 0x304) = 1;
    cVar2 = FUN_0057c964(*(undefined4 *)(*(int *)(param_1 + 0x2fc) + 0x54));
    if (cVar2 == '\x02') {
      FUN_0057b1c4(*(undefined4 *)(*(int *)(*(int *)(param_1 + 0x2fc) + 0x54) + 0x30),
                   *(undefined4 *)(param_1 + 0x300));
    }
    iVar1 = *(int *)(param_1 + 0x2fc);
    if (*(char *)(*(int *)(iVar1 + 0x70) + 0x40) != '\0') {
      FUN_007179a4(iVar1,CONCAT31((int3)((uint)*(int *)(iVar1 + 0x70) >> 8),
                                  *(undefined1 *)(iVar1 + 0x1d0)));
    }
    FUN_0071777c(*(undefined4 *)(param_1 + 0x2fc));
    *(undefined1 *)(param_1 + 0x304) = 0;
    FUN_008f07b0(param_1);
  }
  return;
}


// --- FUN_008f0918  @008f0918  body=238  c=0/10 ---
//   callees: FUN_0048b2c8, FUN_0048b2ec, FUN_00492324, FUN_0057b2cc, FUN_0057c964, FUN_005b72c0, FUN_00717840, FUN_007179a4, ... +2 more


void FUN_008f0918(int param_1)

{
  char cVar1;
  HWND hWnd;
  int iVar2;
  
  iVar2 = *(int *)(param_1 + 0x2fc);
  if (iVar2 == 0) {
    return;
  }
  if (*(int *)(iVar2 + 0x54) == 0) {
    return;
  }
  if (*(char *)(iVar2 + 0x74) != '\x02') {
    return;
  }
  if (*(int *)(param_1 + 0x30c) == 0) {
    if (*(char *)(param_1 + 0x304) == '\0') {
      *(undefined1 *)(param_1 + 0x304) = 1;
      iVar2 = *(int *)(*(int *)(param_1 + 0x2fc) + 0x6c);
      if ((*(char *)(iVar2 + 0x1c) == '\0') && (cVar1 = FUN_005b72c0(iVar2), cVar1 == '\0')) {
        FUN_00717840(*(undefined4 *)(param_1 + 0x2fc));
      }
      else {
        FUN_007179a4(*(undefined4 *)(param_1 + 0x2fc),0);
      }
      cVar1 = FUN_0057c964(*(undefined4 *)(*(int *)(param_1 + 0x2fc) + 0x54));
      if (cVar1 == '\x02') {
        *(undefined4 *)(param_1 + 0x300) =
             *(undefined4 *)(*(int *)(*(int *)(*(int *)(param_1 + 0x2fc) + 0x54) + 0x30) + 0xf8);
        if (*(char *)(*(int *)(*(int *)(*(int *)(param_1 + 0x2fc) + 0x54) + 0x30) + 0x66) != '\0') {
          FUN_0057b2cc();
        }
        iVar2 = 6;
        hWnd = (HWND)FUN_00492324(param_1);
        ShowWindow(hWnd,iVar2);
        FUN_0048b2c8(param_1,0);
        FUN_0048b2ec(param_1,0);
      }
      *(undefined1 *)(param_1 + 0x304) = 0;
      FUN_008f07e4(param_1);
      return;
    }
    return;
  }
  return;
}


// --- FUN_008f0b20  @008f0b20  body=31  c=0/0 ---


void FUN_008f0b20(void)

{
  undefined4 uVar1;
  undefined4 *in_FS_OFFSET;
  undefined1 auStack_10 [12];
  
  uVar1 = *in_FS_OFFSET;
  *in_FS_OFFSET = auStack_10;
  *in_FS_OFFSET = uVar1;
  return;
}


