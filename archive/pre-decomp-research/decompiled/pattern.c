// =============================================================== //
// Bucket: pattern
// Functions: 11
// =============================================================== //
//
// Table of contents:
//   GetPatternInvMaskStand                                       @ 006b2f24  body=61, c=0/2
//   GetPatternMapValue                                           @ 006b2f64  body=53, c=0/2
//   GetPatternMaskHeight                                         @ 006b2dd4  body=58, c=0/2
//   GetPatternMaskStand                                          @ 006b2ee4  body=61, c=0/2
//   GetPatternMaskValue                                          @ 006b2e10  body=66, c=0/3
//   GetPatternMaskWidth                                          @ 006b2d98  body=58, c=0/2
//   GetPatternOffsetX                                            @ 006b2e54  body=72, c=0/2
//   GetPatternOffsetZ                                            @ 006b2e9c  body=72, c=0/2
//   GetPatternPlayerName                                         @ 006b80dc  body=50, c=0/3
//   ResetPatternMap                                              @ 006b2f9c  body=113, c=0/2
//   SetPatternPlayerName                                         @ 006b8110  body=77, c=0/4
//
// =============================================================== //

// --- GetPatternInvMaskStand  @006b2f24  body=61  c=0/2 ---
//   callees: FUN_0075d11c, GetDMScriptRoot


/* DWS-native: function GetPatternInvMaskStand(const patternname: String): Boolean */

bool __stdcall GetPatternInvMaskStand(char *patternname)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  if (pDVar2->submanager == (TGameSubManager *)0x0) {
    uVar1 = 0;
  }
  else {
    pDVar2 = GetDMScriptRoot();
    iVar3 = FUN_0075d11c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x168),
                         patternname);
    if (iVar3 == 0) {
      uVar1 = 0;
    }
    else {
      uVar1 = *(undefined1 *)(iVar3 + 0x81);
    }
  }
  return (bool)uVar1;
}


// --- GetPatternMapValue  @006b2f64  body=53  c=0/2 ---
//   callees: FUN_00764dd4, GetDMScriptRoot


/* DWS-native: function GetPatternMapValue(const i, j: Integer): Boolean */

bool __stdcall GetPatternMapValue(int i,int j)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  if (pDVar2->submanager == (TGameSubManager *)0x0) {
    uVar1 = 0;
  }
  else {
    pDVar2 = GetDMScriptRoot();
    uVar1 = FUN_00764dd4(*(undefined4 *)
                          (*(int *)(*(int *)&pDVar2->submanager->field_0x50 + 0x168) + 8),i,j);
  }
  return (bool)uVar1;
}


// --- GetPatternMaskHeight  @006b2dd4  body=58  c=0/2 ---
//   callees: FUN_0075d11c, GetDMScriptRoot


/* DWS-native: function GetPatternMaskHeight(const patternname: String): Integer */

int __stdcall GetPatternMaskHeight(char *patternname)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager == (TGameSubManager *)0x0) {
    iVar2 = 0;
  }
  else {
    pDVar1 = GetDMScriptRoot();
    iVar2 = FUN_0075d11c(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x168),
                         patternname);
    if (iVar2 == 0) {
      iVar2 = 0;
    }
    else {
      iVar2 = *(int *)(iVar2 + 0x20);
    }
  }
  return iVar2;
}


// --- GetPatternMaskStand  @006b2ee4  body=61  c=0/2 ---
//   callees: FUN_0075d11c, GetDMScriptRoot


/* DWS-native: function GetPatternMaskStand(const patternname: String): Boolean */

bool __stdcall GetPatternMaskStand(char *patternname)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  if (pDVar2->submanager == (TGameSubManager *)0x0) {
    uVar1 = 0;
  }
  else {
    pDVar2 = GetDMScriptRoot();
    iVar3 = FUN_0075d11c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x168),
                         patternname);
    if (iVar3 == 0) {
      uVar1 = 0;
    }
    else {
      uVar1 = *(undefined1 *)(iVar3 + 0x80);
    }
  }
  return (bool)uVar1;
}


// --- GetPatternMaskValue  @006b2e10  body=66  c=0/3 ---
//   callees: FUN_00755b88, FUN_0075d11c, GetDMScriptRoot


/* DWS-native: function GetPatternMaskValue(const patternname: String; i, j: Integer): Boolean */

bool __stdcall GetPatternMaskValue(char *patternname,int i,int j)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  if (pDVar2->submanager == (TGameSubManager *)0x0) {
    uVar1 = 0;
  }
  else {
    pDVar2 = GetDMScriptRoot();
    iVar3 = FUN_0075d11c(*(undefined4 *)(*(int *)&pDVar2->submanager->field_0x50 + 0x168),
                         patternname);
    if (iVar3 == 0) {
      uVar1 = 0;
    }
    else {
      uVar1 = FUN_00755b88(iVar3,i,j);
    }
  }
  return (bool)uVar1;
}


// --- GetPatternMaskWidth  @006b2d98  body=58  c=0/2 ---
//   callees: FUN_0075d11c, GetDMScriptRoot


/* DWS-native: function GetPatternMaskWidth(const patternname: String): Integer */

int __stdcall GetPatternMaskWidth(char *patternname)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager == (TGameSubManager *)0x0) {
    iVar2 = 0;
  }
  else {
    pDVar1 = GetDMScriptRoot();
    iVar2 = FUN_0075d11c(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x168),
                         patternname);
    if (iVar2 == 0) {
      iVar2 = 0;
    }
    else {
      iVar2 = *(int *)(iVar2 + 0x1c);
    }
  }
  return iVar2;
}


// --- GetPatternOffsetX  @006b2e54  body=72  c=0/2 ---
//   callees: FUN_0075d11c, GetDMScriptRoot


/* DWS-native: function GetPatternOffsetX(const patternname: String): Float */

float __stdcall GetPatternOffsetX(char *patternname)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  float fVar3;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager == (TGameSubManager *)0x0) {
    fVar3 = 0.0;
  }
  else {
    pDVar1 = GetDMScriptRoot();
    iVar2 = FUN_0075d11c(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x168),
                         patternname);
    if (iVar2 == 0) {
      fVar3 = 0.0;
    }
    else {
      fVar3 = *(float *)(iVar2 + 0x74);
    }
  }
  return fVar3;
}


// --- GetPatternOffsetZ  @006b2e9c  body=72  c=0/2 ---
//   callees: FUN_0075d11c, GetDMScriptRoot


/* DWS-native: function GetPatternOffsetZ(const patternname: String): Float */

float __stdcall GetPatternOffsetZ(char *patternname)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  float fVar3;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager == (TGameSubManager *)0x0) {
    fVar3 = 0.0;
  }
  else {
    pDVar1 = GetDMScriptRoot();
    iVar2 = FUN_0075d11c(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x50 + 0x168),
                         patternname);
    if (iVar2 == 0) {
      fVar3 = 0.0;
    }
    else {
      fVar3 = *(float *)(iVar2 + 0x78);
    }
  }
  return fVar3;
}


// --- GetPatternPlayerName  @006b80dc  body=50  c=0/3 ---
//   callees: GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetPatternPlayerName: String */

char * __stdcall GetPatternPlayerName(void)

{
  DMScriptRoot *pDVar1;
  char **in_stack_00000004;
  
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager == (TGameSubManager *)0x0) {
    in_stack_00000004 = (char **)_System_LStrClr(in_stack_00000004);
  }
  else {
    pDVar1 = GetDMScriptRoot();
    _System_LStrAsg(in_stack_00000004,*(char **)&pDVar1->submanager->field_0x48);
  }
  return (char *)in_stack_00000004;
}


// --- ResetPatternMap  @006b2f9c  body=113  c=0/2 ---
//   callees: FUN_00764e04, GetDMScriptRoot


/* DWS-native: procedure ResetPatternMap(const val: Boolean) */

void __stdcall ResetPatternMap(bool val)

{
  int iVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  int iVar4;
  int local_c;
  int local_8;
  
  pDVar2 = GetDMScriptRoot();
  if (pDVar2->submanager != (TGameSubManager *)0x0) {
    pDVar2 = GetDMScriptRoot();
    iVar1 = *(int *)(*(int *)(*(int *)&pDVar2->submanager->field_0x50 + 0x168) + 8);
    local_c = *(int *)(iVar1 + 0xa4);
    if (-1 < local_c + -1) {
      local_8 = 0;
      do {
        iVar3 = *(int *)(iVar1 + 0xa0);
        if (-1 < iVar3 + -1) {
          iVar4 = 0;
          do {
            FUN_00764e04(iVar1,local_8,iVar4,val);
            iVar4 = iVar4 + 1;
            iVar3 = iVar3 + -1;
          } while (iVar3 != 0);
        }
        local_8 = local_8 + 1;
        local_c = local_c + -1;
      } while (local_c != 0);
    }
  }
  return;
}


// --- SetPatternPlayerName  @006b8110  body=77  c=0/4 ---
//   callees: GetDMScriptRoot, _System_LStrAddRef, _System_LStrAsg, _System_LStrClr


/* DWS-native: procedure SetPatternPlayerName(name: String) */

void __stdcall SetPatternPlayerName(char *name)

{
  DMScriptRoot *pDVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = (undefined1 *)0x6b811b;
  _System_LStrAddRef(name);
  puStack_c = &LAB_006b815d;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  puStack_8 = &stack0xfffffffc;
  pDVar1 = GetDMScriptRoot();
  if (pDVar1->submanager != (TGameSubManager *)0x0) {
    pDVar1 = GetDMScriptRoot();
    _System_LStrAsg((char **)&pDVar1->submanager->field_0x48,name);
  }
  *in_FS_OFFSET = uStack_10;
  puStack_8 = &LAB_006b8164;
  puStack_c = (undefined1 *)0x6b815c;
  _System_LStrClr(&name);
  return;
}


