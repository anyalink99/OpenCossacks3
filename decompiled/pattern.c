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
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(iVar2 + 0x4c) == 0) {
    uVar1 = 0;
  }
  else {
    iVar2 = GetDMScriptRoot();
    iVar2 = FUN_0075d11c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x168),
                         patternname);
    if (iVar2 == 0) {
      uVar1 = 0;
    }
    else {
      uVar1 = *(undefined1 *)(iVar2 + 0x81);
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
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(iVar2 + 0x4c) == 0) {
    uVar1 = 0;
  }
  else {
    iVar2 = GetDMScriptRoot();
    uVar1 = FUN_00764dd4(*(undefined4 *)
                          (*(int *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x168) + 8),i,j);
  }
  return (bool)uVar1;
}


// --- GetPatternMaskHeight  @006b2dd4  body=58  c=0/2 ---
//   callees: FUN_0075d11c, GetDMScriptRoot


/* DWS-native: function GetPatternMaskHeight(const patternname: String): Integer */

int __stdcall GetPatternMaskHeight(char *patternname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_0075d11c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x168),
                         patternname);
    if (iVar1 == 0) {
      iVar1 = 0;
    }
    else {
      iVar1 = *(int *)(iVar1 + 0x20);
    }
  }
  return iVar1;
}


// --- GetPatternMaskStand  @006b2ee4  body=61  c=0/2 ---
//   callees: FUN_0075d11c, GetDMScriptRoot


/* DWS-native: function GetPatternMaskStand(const patternname: String): Boolean */

bool __stdcall GetPatternMaskStand(char *patternname)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(iVar2 + 0x4c) == 0) {
    uVar1 = 0;
  }
  else {
    iVar2 = GetDMScriptRoot();
    iVar2 = FUN_0075d11c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x168),
                         patternname);
    if (iVar2 == 0) {
      uVar1 = 0;
    }
    else {
      uVar1 = *(undefined1 *)(iVar2 + 0x80);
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
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(iVar2 + 0x4c) == 0) {
    uVar1 = 0;
  }
  else {
    iVar2 = GetDMScriptRoot();
    iVar2 = FUN_0075d11c(*(undefined4 *)(*(int *)(*(int *)(iVar2 + 0x4c) + 0x50) + 0x168),
                         patternname);
    if (iVar2 == 0) {
      uVar1 = 0;
    }
    else {
      uVar1 = FUN_00755b88(iVar2,i,j);
    }
  }
  return (bool)uVar1;
}


// --- GetPatternMaskWidth  @006b2d98  body=58  c=0/2 ---
//   callees: FUN_0075d11c, GetDMScriptRoot


/* DWS-native: function GetPatternMaskWidth(const patternname: String): Integer */

int __stdcall GetPatternMaskWidth(char *patternname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_0075d11c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x168),
                         patternname);
    if (iVar1 == 0) {
      iVar1 = 0;
    }
    else {
      iVar1 = *(int *)(iVar1 + 0x1c);
    }
  }
  return iVar1;
}


// --- GetPatternOffsetX  @006b2e54  body=72  c=0/2 ---
//   callees: FUN_0075d11c, GetDMScriptRoot


/* DWS-native: function GetPatternOffsetX(const patternname: String): Float */

float __stdcall GetPatternOffsetX(char *patternname)

{
  int iVar1;
  float fVar2;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) == 0) {
    fVar2 = 0.0;
  }
  else {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_0075d11c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x168),
                         patternname);
    if (iVar1 == 0) {
      fVar2 = 0.0;
    }
    else {
      fVar2 = *(float *)(iVar1 + 0x74);
    }
  }
  return fVar2;
}


// --- GetPatternOffsetZ  @006b2e9c  body=72  c=0/2 ---
//   callees: FUN_0075d11c, GetDMScriptRoot


/* DWS-native: function GetPatternOffsetZ(const patternname: String): Float */

float __stdcall GetPatternOffsetZ(char *patternname)

{
  int iVar1;
  float fVar2;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) == 0) {
    fVar2 = 0.0;
  }
  else {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_0075d11c(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x168),
                         patternname);
    if (iVar1 == 0) {
      fVar2 = 0.0;
    }
    else {
      fVar2 = *(float *)(iVar1 + 0x78);
    }
  }
  return fVar2;
}


// --- GetPatternPlayerName  @006b80dc  body=50  c=0/3 ---
//   callees: GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function GetPatternPlayerName: String */

char * __stdcall GetPatternPlayerName(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) == 0) {
    pcVar2 = (char *)_System_LStrClr(in_stack_00000004);
  }
  else {
    iVar1 = GetDMScriptRoot();
    pcVar2 = (char *)_System_LStrAsg(in_stack_00000004,
                                     *(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x48));
  }
  return pcVar2;
}


// --- ResetPatternMap  @006b2f9c  body=113  c=0/2 ---
//   callees: FUN_00764e04, GetDMScriptRoot


/* DWS-native: procedure ResetPatternMap(const val: Boolean) */

void __stdcall ResetPatternMap(bool val)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int local_c;
  int local_8;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x4c) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = *(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x168) + 8);
    local_c = *(int *)(iVar1 + 0xa4);
    if (-1 < local_c + -1) {
      local_8 = 0;
      do {
        iVar2 = *(int *)(iVar1 + 0xa0);
        if (-1 < iVar2 + -1) {
          iVar3 = 0;
          do {
            FUN_00764e04(iVar1,local_8,iVar3,val);
            iVar3 = iVar3 + 1;
            iVar2 = iVar2 + -1;
          } while (iVar2 != 0);
        }
        local_8 = local_8 + 1;
        local_c = local_c + -1;
      } while (local_c != 0);
    }
  }
  return;
}


// --- SetPatternPlayerName  @006b8110  body=77  c=0/4 ---
//   callees: FUN_004058b0, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: procedure SetPatternPlayerName(name: String) */

void __stdcall SetPatternPlayerName(char *name)

{
  undefined1 *puVar1;
  int iVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = (undefined1 *)0x6b811b;
  FUN_004058b0(name);
  puStack_c = &LAB_006b815d;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  puStack_8 = &stack0xfffffffc;
  iVar2 = GetDMScriptRoot();
  if (*(int *)(iVar2 + 0x4c) != 0) {
    iVar2 = GetDMScriptRoot();
    _System_LStrAsg(*(int *)(iVar2 + 0x4c) + 0x48,name);
  }
  puVar1 = puStack_8;
  *in_FS_OFFSET = uStack_10;
  puStack_8 = &LAB_006b8164;
  puStack_c = (undefined1 *)0x6b815c;
  _System_LStrClr(&name,uStack_10,puVar1);
  return;
}


