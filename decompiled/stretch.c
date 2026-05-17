// =============================================================== //
// Bucket: stretch
// Functions: 25
// =============================================================== //
//
// Table of contents:
//   GetStretchBrushAngleByDir                                    @ 006ab12c  body=87, c=0/3
//   GetStretchBrushCollisionPriority                             @ 006ab1e0  body=47, c=0/1
//   GetStretchBrushDirByAngle                                    @ 006ab184  body=90, c=0/2
//   GetStretchBrushDirection                                     @ 006ab0e8  body=68, c=0/1
//   GetStretchBrushFadeIn                                        @ 006aaff8  body=23, c=0/2
//   GetStretchBrushFadeInTime                                    @ 006ab070  body=31, c=0/2
//   GetStretchBrushFadeTime                                      @ 006ab030  body=31, c=0/2
//   GetStretchBrushLocked                                        @ 006ab4cc  body=18, c=0/1
//   GetStretchBrushTestPriorityOption                            @ 006ab248  body=86, c=0/3
//   GetStretchBrushUseGrid                                       @ 006ab0b0  body=23, c=0/2
//   GetStretchCoord                                              @ 006aafac  body=73, c=0/1
//   GetStretchGameObject                                         @ 006aaf80  body=41, c=0/1
//   GetStretchGridValueByGroupHandle                             @ 006ab320  body=217, c=0/5
//   SetStretchBrushCollisionPriority                             @ 006ab210  body=53, c=0/1
//   SetStretchBrushFadeIn                                        @ 006ab010  body=32, c=0/2
//   SetStretchBrushFadeInTime                                    @ 006ab090  body=31, c=0/3
//   SetStretchBrushFadeTime                                      @ 006ab050  body=31, c=0/3
//   SetStretchBrushLocked                                        @ 006ab4e0  body=27, c=0/1
//   SetStretchBrushLockedEnd                                     @ 006ab540  body=67, c=0/2
//   SetStretchBrushLockedOffset                                  @ 006ab584  body=27, c=0/1
//   SetStretchBrushLockedOffsetDir                               @ 006ab5a0  body=67, c=0/2
//   SetStretchBrushLockedStart                                   @ 006ab4fc  body=67, c=0/2
//   SetStretchBrushTestPriorityOption                            @ 006ab2a0  body=115, c=0/4
//   SetStretchBrushUseGrid                                       @ 006ab0c8  body=32, c=0/2
//   SetStretchGridValueByGroupHandle                             @ 006ab3fc  body=207, c=0/5
//
// =============================================================== //

// --- GetStretchBrushAngleByDir  @006ab12c  body=87  c=0/3 ---
//   callees: FUN_004a2144, FUN_00792458, GetDMScriptRoot


/* DWS-native: function GetStretchBrushAngleByDir(dirx, diry: Float): Float */

float __stdcall GetStretchBrushAngleByDir(float dirx,float diry)

{
  int iVar1;
  float fVar2;
  undefined1 local_14 [16];
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x120) == 0) {
    fVar2 = 0.0;
  }
  else {
    FUN_004a2144(local_14);
    iVar1 = GetDMScriptRoot();
    fVar2 = (float)FUN_00792458(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x120),
                                local_14);
  }
  return fVar2;
}


// --- GetStretchBrushCollisionPriority  @006ab1e0  body=47  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetStretchBrushCollisionPriority: Integer */

int __stdcall GetStretchBrushCollisionPriority(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x120) != 0) {
    iVar1 = GetDMScriptRoot();
    return *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x120) + 0x38) +
                   0x14);
  }
  return 0;
}


// --- GetStretchBrushDirByAngle  @006ab184  body=90  c=0/2 ---
//   callees: FUN_007924e0, GetDMScriptRoot


/* DWS-native: procedure GetStretchBrushDirByAngle(angle: Float; var dirx: Float; var diry: Float)
    */

void __stdcall GetStretchBrushDirByAngle(float angle,float *dirx,float *diry)

{
  int iVar1;
  undefined4 extraout_ECX;
  float local_10 [2];
  float local_8;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x120) == 0) {
    *dirx = 0.0;
    *diry = 0.0;
  }
  else {
    iVar1 = GetDMScriptRoot();
    FUN_007924e0(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x120),local_10,
                 extraout_ECX,angle);
    *dirx = local_10[0];
    *diry = local_8;
  }
  return;
}


// --- GetStretchBrushDirection  @006ab0e8  body=68  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure GetStretchBrushDirection(var dirx: Float; var diry: Float; var dirz: Float)
    */

void __stdcall GetStretchBrushDirection(float *dirx,float *diry,float *dirz)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x120) != 0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = *(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x120);
    *dirx = *(float *)(iVar1 + 0x10);
    *diry = *(float *)(iVar1 + 0x14);
    *dirz = *(float *)(iVar1 + 0x18);
  }
  return;
}


// --- GetStretchBrushFadeIn  @006aaff8  body=23  c=0/2 ---
//   callees: FUN_00742070, GetDMScriptRoot


/* DWS-native: function GetStretchBrushFadeIn(): Boolean */

bool __stdcall GetStretchBrushFadeIn(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00742070(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x68));
  return (bool)*(undefined1 *)(iVar1 + 0xf6);
}


// --- GetStretchBrushFadeInTime  @006ab070  body=31  c=0/2 ---
//   callees: FUN_00742070, GetDMScriptRoot


/* DWS-native: function GetStretchBrushFadeInTime(): Float */

float __stdcall GetStretchBrushFadeInTime(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00742070(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x68));
  return *(float *)(iVar1 + 0xe8);
}


// --- GetStretchBrushFadeTime  @006ab030  body=31  c=0/2 ---
//   callees: FUN_00742070, GetDMScriptRoot


/* DWS-native: function GetStretchBrushFadeTime(): Float */

float __stdcall GetStretchBrushFadeTime(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00742070(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x68));
  return *(float *)(iVar1 + 0xe4);
}


// --- GetStretchBrushLocked  @006ab4cc  body=18  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetStretchBrushLocked(): boolean */

bool __stdcall GetStretchBrushLocked(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return (bool)*(undefined1 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x160);
}


// --- GetStretchBrushTestPriorityOption  @006ab248  body=86  c=0/3 ---
//   callees: FUN_00405400, FUN_00405454, GetDMScriptRoot


/* DWS-native: function GetStretchBrushTestPriorityOption: String */

char * __stdcall GetStretchBrushTestPriorityOption(void)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000004;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x120) == 0) {
    pcVar2 = (char *)FUN_00405400(in_stack_00000004);
  }
  else {
    iVar1 = GetDMScriptRoot();
    pcVar2 = (char *)FUN_00405454(in_stack_00000004,
                                  *(undefined4 *)
                                   (PTR_PTR_008fbde0 +
                                   (uint)*(byte *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c)
                                                                             + 0x68) + 0x120) + 0x38
                                                           ) + 0x28) * 4));
  }
  return pcVar2;
}


// --- GetStretchBrushUseGrid  @006ab0b0  body=23  c=0/2 ---
//   callees: FUN_00742070, GetDMScriptRoot


/* DWS-native: function GetStretchBrushUseGrid(): Boolean */

bool __stdcall GetStretchBrushUseGrid(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00742070(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x68));
  return (bool)*(undefined1 *)(iVar1 + 0x10d);
}


// --- GetStretchCoord  @006aafac  body=73  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure GetStretchCoord(var x: Float; var y: Float; var z: Float) */

void __stdcall GetStretchCoord(float *x,float *y,float *z)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *x = *(float *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x154);
  iVar1 = GetDMScriptRoot();
  *y = *(float *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x158);
  iVar1 = GetDMScriptRoot();
  *z = *(float *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x15c);
  return;
}


// --- GetStretchGameObject  @006aaf80  body=41  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function GetStretchGameObject: Integer */

int __stdcall GetStretchGameObject(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x150) != 0) {
    iVar1 = GetDMScriptRoot();
    return *(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x150);
  }
  return 0;
}


// --- GetStretchGridValueByGroupHandle  @006ab320  body=217  c=0/5 ---
//   callees: FUN_00406b7c, FUN_007060d8, FUN_00742070, FUN_0079ac88, GetDMScriptRoot


/* DWS-native: function GetStretchGridValueByGroupHandle(grhandle, row, col: Integer): Boolean */

bool __stdcall GetStretchGridValueByGroupHandle(int grhandle,int row,int col)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    iVar3 = GetDMScriptRoot();
    iVar4 = FUN_00742070(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x68));
    iVar3 = *(int *)(*(int *)(iVar4 + 0xa0) + 0xc);
    if (-1 < iVar3) {
      iVar3 = iVar3 + 1;
      iVar6 = 0;
      do {
        iVar5 = FUN_0079ac88(*(undefined4 *)(iVar4 + 0xa0),iVar6);
        if (*(int *)(iVar5 + 4) == iVar2) {
          if (row < 0) {
            return false;
          }
          iVar2 = FUN_0079ac88(*(undefined4 *)(iVar4 + 0xa0),iVar6);
          iVar2 = FUN_00406b7c(*(undefined4 *)(iVar2 + 0x6c));
          if (iVar2 < row) {
            return false;
          }
          if (col < 0) {
            return false;
          }
          iVar2 = FUN_0079ac88(*(undefined4 *)(iVar4 + 0xa0),iVar6);
          iVar2 = FUN_00406b7c(*(undefined4 *)(*(int *)(iVar2 + 0x6c) + row * 4));
          if (iVar2 < col) {
            return false;
          }
          iVar2 = FUN_0079ac88(*(undefined4 *)(iVar4 + 0xa0),iVar6);
          return (bool)*(undefined1 *)(*(int *)(*(int *)(iVar2 + 0x6c) + row * 4) + col);
        }
        iVar6 = iVar6 + 1;
        iVar3 = iVar3 + -1;
      } while (iVar3 != 0);
    }
  }
  return false;
}


// --- SetStretchBrushCollisionPriority  @006ab210  body=53  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure SetStretchBrushCollisionPriority(val: Integer) */

void __stdcall SetStretchBrushCollisionPriority(int val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x120) != 0) {
    iVar1 = GetDMScriptRoot();
    *(int *)(*(int *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x120) + 0x38) + 0x14) =
         val;
  }
  return;
}


// --- SetStretchBrushFadeIn  @006ab010  body=32  c=0/2 ---
//   callees: FUN_00742070, GetDMScriptRoot


/* DWS-native: procedure SetStretchBrushFadeIn(value: Boolean) */

void __stdcall SetStretchBrushFadeIn(bool value)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00742070(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x68));
  *(bool *)(iVar1 + 0xf6) = value;
  return;
}


// --- SetStretchBrushFadeInTime  @006ab090  body=31  c=0/3 ---
//   callees: FUN_00742070, FUN_00795dc0, GetDMScriptRoot


/* DWS-native: procedure SetStretchBrushFadeInTime(value: Float) */

void __stdcall SetStretchBrushFadeInTime(float value)

{
  int iVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  iVar1 = GetDMScriptRoot();
  FUN_00742070(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x68),extraout_EDX,extraout_ECX,value);
  FUN_00795dc0();
  return;
}


// --- SetStretchBrushFadeTime  @006ab050  body=31  c=0/3 ---
//   callees: FUN_00742070, FUN_00795d64, GetDMScriptRoot


/* DWS-native: procedure SetStretchBrushFadeTime(value: Float) */

void __stdcall SetStretchBrushFadeTime(float value)

{
  int iVar1;
  undefined4 extraout_ECX;
  undefined4 extraout_EDX;
  
  iVar1 = GetDMScriptRoot();
  FUN_00742070(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x68),extraout_EDX,extraout_ECX,value);
  FUN_00795d64();
  return;
}


// --- SetStretchBrushLocked  @006ab4e0  body=27  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure SetStretchBrushLocked(value: boolean) */

void __stdcall SetStretchBrushLocked(bool value)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x160) = value;
  return;
}


// --- SetStretchBrushLockedEnd  @006ab540  body=67  c=0/2 ---
//   callees: FUN_004a2144, GetDMScriptRoot


/* DWS-native: procedure SetStretchBrushLockedEnd(endx, endy, endz: Float) */

void __stdcall SetStretchBrushLockedEnd(float endx,float endy,float endz)

{
  int iVar1;
  undefined4 in_ECX;
  undefined4 in_EDX;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  FUN_004a2144(&local_10,in_EDX,in_ECX,endz,endy,endx);
  iVar1 = GetDMScriptRoot();
  iVar1 = *(int *)(*(int *)(iVar1 + 0x4c) + 0x68);
  *(undefined4 *)(iVar1 + 0x170) = local_10;
  *(undefined4 *)(iVar1 + 0x174) = local_c;
  *(undefined4 *)(iVar1 + 0x178) = local_8;
  return;
}


// --- SetStretchBrushLockedOffset  @006ab584  body=27  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure SetStretchBrushLockedOffset(value: Float) */

void __stdcall SetStretchBrushLockedOffset(float value)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(float *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0x17c) = value;
  return;
}


// --- SetStretchBrushLockedOffsetDir  @006ab5a0  body=67  c=0/2 ---
//   callees: FUN_004a2144, GetDMScriptRoot


/* DWS-native: procedure SetStretchBrushLockedOffsetDir(dirx, diry, dirz: Float) */

void __stdcall SetStretchBrushLockedOffsetDir(float dirx,float diry,float dirz)

{
  int iVar1;
  undefined4 in_ECX;
  undefined4 in_EDX;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  FUN_004a2144(&local_10,in_EDX,in_ECX,dirz,diry,dirx);
  iVar1 = GetDMScriptRoot();
  iVar1 = *(int *)(*(int *)(iVar1 + 0x4c) + 0x68);
  *(undefined4 *)(iVar1 + 0x180) = local_10;
  *(undefined4 *)(iVar1 + 0x184) = local_c;
  *(undefined4 *)(iVar1 + 0x188) = local_8;
  return;
}


// --- SetStretchBrushLockedStart  @006ab4fc  body=67  c=0/2 ---
//   callees: FUN_004a2144, GetDMScriptRoot


/* DWS-native: procedure SetStretchBrushLockedStart(startx, starty, startz: Float) */

void __stdcall SetStretchBrushLockedStart(float startx,float starty,float startz)

{
  int iVar1;
  undefined4 in_ECX;
  undefined4 in_EDX;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  FUN_004a2144(&local_10,in_EDX,in_ECX,startz,starty,startx);
  iVar1 = GetDMScriptRoot();
  iVar1 = *(int *)(*(int *)(iVar1 + 0x4c) + 0x68);
  *(undefined4 *)(iVar1 + 0x164) = local_10;
  *(undefined4 *)(iVar1 + 0x168) = local_c;
  *(undefined4 *)(iVar1 + 0x16c) = local_8;
  return;
}


// --- SetStretchBrushTestPriorityOption  @006ab2a0  body=115  c=0/4 ---
//   callees: FUN_00405400, FUN_004058b0, FUN_00895358, GetDMScriptRoot


/* DWS-native: procedure SetStretchBrushTestPriorityOption(val: String) */

void __stdcall SetStretchBrushTestPriorityOption(char *val)

{
  undefined1 *puVar1;
  undefined1 uVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x6ab2ac;
  FUN_004058b0(val);
  puStack_10 = &LAB_006ab313;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  iVar3 = GetDMScriptRoot();
  if (*(int *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x68) + 0x120) != 0) {
    iVar3 = GetDMScriptRoot();
    iVar3 = *(int *)(*(int *)(*(int *)(*(int *)(iVar3 + 0x4c) + 0x68) + 0x120) + 0x38);
    uVar2 = FUN_00895358(PTR_PTR_008fbde0,7,val,*(undefined1 *)(iVar3 + 0x28));
    *(undefined1 *)(iVar3 + 0x28) = uVar2;
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006ab31a;
  puStack_10 = (undefined1 *)0x6ab312;
  FUN_00405400(&val,uStack_14,puVar1);
  return;
}


// --- SetStretchBrushUseGrid  @006ab0c8  body=32  c=0/2 ---
//   callees: FUN_00742070, GetDMScriptRoot


/* DWS-native: procedure SetStretchBrushUseGrid(value: Boolean) */

void __stdcall SetStretchBrushUseGrid(bool value)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00742070(*(undefined4 *)(*(int *)(iVar1 + 0x4c) + 0x68));
  *(bool *)(iVar1 + 0x10d) = value;
  return;
}


// --- SetStretchGridValueByGroupHandle  @006ab3fc  body=207  c=0/5 ---
//   callees: FUN_00406b7c, FUN_007060d8, FUN_00742070, FUN_0079ac88, GetDMScriptRoot


/* DWS-native: procedure SetStretchGridValueByGroupHandle(grhandle, row, col: Integer; val: Boolean)
    */

void __stdcall SetStretchGridValueByGroupHandle(int grhandle,int row,int col,bool val)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_007060d8(uVar1,grhandle);
  if (iVar2 != 0) {
    iVar3 = GetDMScriptRoot();
    iVar4 = FUN_00742070(*(undefined4 *)(*(int *)(iVar3 + 0x4c) + 0x68));
    iVar3 = *(int *)(*(int *)(iVar4 + 0xa0) + 0xc);
    if (-1 < iVar3) {
      iVar3 = iVar3 + 1;
      iVar6 = 0;
      do {
        iVar5 = FUN_0079ac88(*(undefined4 *)(iVar4 + 0xa0),iVar6);
        if (*(int *)(iVar5 + 4) == iVar2) {
          if (row < 0) {
            return;
          }
          iVar2 = FUN_0079ac88(*(undefined4 *)(iVar4 + 0xa0),iVar6);
          iVar2 = FUN_00406b7c(*(undefined4 *)(iVar2 + 0x6c));
          if (iVar2 < row) {
            return;
          }
          if (col < 0) {
            return;
          }
          iVar2 = FUN_0079ac88(*(undefined4 *)(iVar4 + 0xa0),iVar6);
          iVar2 = FUN_00406b7c(*(undefined4 *)(*(int *)(iVar2 + 0x6c) + row * 4));
          if (iVar2 < col) {
            return;
          }
          iVar2 = FUN_0079ac88(*(undefined4 *)(iVar4 + 0xa0),iVar6);
          *(bool *)(*(int *)(*(int *)(iVar2 + 0x6c) + row * 4) + col) = val;
          return;
        }
        iVar6 = iVar6 + 1;
        iVar3 = iVar3 + -1;
      } while (iVar3 != 0);
    }
  }
  return;
}


