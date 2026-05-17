// =============================================================== //
// Bucket: debug
// Functions: 13
// =============================================================== //
//
// Table of contents:
//   DebugDrawAxis                                                @ 006ec668  body=155, callers=0
//   DebugDrawBox                                                 @ 006ebe80  body=1251, callers=1
//   DebugDrawClean                                               @ 006ebd30  body=112, callers=0
//   DebugDrawLine                                                @ 006ebda0  body=174, callers=2
//   DebugDrawSphere                                              @ 006ec364  body=769, callers=0
//   DebugOGLInfo                                                 @ 006ecb74  body=40, callers=0
//   DebugTextClean                                               @ 006ec824  body=96, callers=0
//   DebugTextCount                                               @ 006ec884  body=23, callers=0
//   DebugTextDelete                                              @ 006ec89c  body=58, callers=0
//   DebugTextIndexByID                                           @ 006ecb20  body=84, callers=0
//   DebugTextReadByIndex                                         @ 006eca04  body=282, callers=0
//   DebugTextWrite                                               @ 006ec710  body=270, callers=0
//   DebugTextWriteByIndex                                        @ 006ec8d8  body=287, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006ec668
// name:      DebugDrawAxis
// signature: DWS-native: procedure DebugDrawAxis(const name: string; x, y, z, nx, ny, nz: Float; r, g, b: Float)
// body_size: 155
// callers (0): (none)
// callees (5): DebugDrawBox, DebugDrawLine, FUN_004a2144, FUN_004a31fc, FUN_004a328c
// ====================================================================== //


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* DWS-native: procedure DebugDrawAxis(const name: string; x, y, z, nx, ny, nz: Float; r, g, b:
   Float) */

void __stdcall
DebugDrawAxis(char *name,float x,float y,float z,float nx,float ny,float nz,float r,float g,float b)

{
  undefined4 in_ECX;
  undefined4 in_EDX;
  float10 in_ST0;
  float local_10;
  float local_c;
  float local_8;
  
  FUN_004a2144(&local_10,in_EDX,in_ECX,nz,ny,nx);
  FUN_004a31fc(&local_10);
  if (_DAT_006ec704 < in_ST0) {
    FUN_004a328c(&local_10);
    DebugDrawBox(name,x,y,z,0.005,r,g,b);
    DebugDrawLine(name,x,y,z,x + local_10,y + local_c,z + local_8,r,g,b);
  }
  return;
}


// ====================================================================== //
// addr:      006ebe80
// name:      DebugDrawBox
// signature: DWS-native: procedure DebugDrawBox(const name: string; x, y, z, size, r, g, b: Float)
// body_size: 1251
// callers (1): DebugDrawAxis
// callees (3): FUN_004a2144, FUN_004a27a4, FUN_006ebe50
// ====================================================================== //


/* DWS-native: procedure DebugDrawBox(const name: string; x, y, z, size, r, g, b: Float) */

void __stdcall DebugDrawBox(char *name,float x,float y,float z,float size,float r,float g,float b)

{
  undefined4 in_ECX;
  undefined4 in_EDX;
  float fVar1;
  undefined1 local_34 [12];
  undefined1 local_28 [12];
  undefined1 local_1c [12];
  float local_10;
  float local_c;
  float local_8;
  
  local_10 = x;
  local_c = y;
  local_8 = z;
  fVar1 = size;
  FUN_004a2144(local_28,in_EDX,in_ECX,0xbf800000,0xbf800000,0x3f800000);
  FUN_004a27a4(&local_10,local_28,local_1c,fVar1);
  fVar1 = size;
  FUN_004a2144(local_34);
  FUN_004a27a4(&local_10,local_34,local_28,fVar1);
  FUN_006ebe50();
  fVar1 = size;
  FUN_004a2144(local_28);
  FUN_004a27a4(&local_10,local_28,local_1c,fVar1);
  fVar1 = size;
  FUN_004a2144(local_34);
  FUN_004a27a4(&local_10,local_34,local_28,fVar1);
  FUN_006ebe50();
  fVar1 = size;
  FUN_004a2144(local_28);
  FUN_004a27a4(&local_10,local_28,local_1c,fVar1);
  fVar1 = size;
  FUN_004a2144(local_34);
  FUN_004a27a4(&local_10,local_34,local_28,fVar1);
  FUN_006ebe50();
  fVar1 = size;
  FUN_004a2144(local_28);
  FUN_004a27a4(&local_10,local_28,local_1c,fVar1);
  fVar1 = size;
  FUN_004a2144(local_34);
  FUN_004a27a4(&local_10,local_34,local_28,fVar1);
  FUN_006ebe50();
  fVar1 = size;
  FUN_004a2144(local_28);
  FUN_004a27a4(&local_10,local_28,local_1c,fVar1);
  fVar1 = size;
  FUN_004a2144(local_34);
  FUN_004a27a4(&local_10,local_34,local_28,fVar1);
  FUN_006ebe50();
  fVar1 = size;
  FUN_004a2144(local_28);
  FUN_004a27a4(&local_10,local_28,local_1c,fVar1);
  fVar1 = size;
  FUN_004a2144(local_34);
  FUN_004a27a4(&local_10,local_34,local_28,fVar1);
  FUN_006ebe50();
  fVar1 = size;
  FUN_004a2144(local_28);
  FUN_004a27a4(&local_10,local_28,local_1c,fVar1);
  fVar1 = size;
  FUN_004a2144(local_34);
  FUN_004a27a4(&local_10,local_34,local_28,fVar1);
  FUN_006ebe50();
  fVar1 = size;
  FUN_004a2144(local_28);
  FUN_004a27a4(&local_10,local_28,local_1c,fVar1);
  fVar1 = size;
  FUN_004a2144(local_34);
  FUN_004a27a4(&local_10,local_34,local_28,fVar1);
  FUN_006ebe50();
  fVar1 = size;
  FUN_004a2144(local_28);
  FUN_004a27a4(&local_10,local_28,local_1c,fVar1);
  fVar1 = size;
  FUN_004a2144(local_34);
  FUN_004a27a4(&local_10,local_34,local_28,fVar1);
  FUN_006ebe50();
  fVar1 = size;
  FUN_004a2144(local_28);
  FUN_004a27a4(&local_10,local_28,local_1c,fVar1);
  fVar1 = size;
  FUN_004a2144(local_34);
  FUN_004a27a4(&local_10,local_34,local_28,fVar1);
  FUN_006ebe50();
  fVar1 = size;
  FUN_004a2144(local_28);
  FUN_004a27a4(&local_10,local_28,local_1c,fVar1);
  fVar1 = size;
  FUN_004a2144(local_34);
  FUN_004a27a4(&local_10,local_34,local_28,fVar1);
  FUN_006ebe50();
  fVar1 = size;
  FUN_004a2144(local_28);
  FUN_004a27a4(&local_10,local_28,local_1c,fVar1);
  FUN_004a2144(local_34);
  FUN_004a27a4(&local_10,local_34,local_28,size);
  FUN_006ebe50();
  return;
}


// ====================================================================== //
// addr:      006ebd30
// name:      DebugDrawClean
// signature: DWS-native: procedure DebugDrawClean(const name: string)
// body_size: 112
// callers (0): (none)
// callees (3): FUN_0040be30, FUN_0089df30, FUN_0089e128
// ====================================================================== //


/* DWS-native: procedure DebugDrawClean(const name: string) */

void __stdcall DebugDrawClean(char *name)

{
  char cVar1;
  int iVar2;
  int iVar3;
  
  if ((DAT_008fa4dc != 0) &&
     (iVar3 = *(int *)(*(int *)(*(int *)(DAT_008fa4dc + 0xf8) + 0x48) + 0xc) + -1, -1 < iVar3)) {
    do {
      if (name == (char *)0x0) {
LAB_006ebd7f:
        FUN_0089e128(*(undefined4 *)(*(int *)(DAT_008fa4dc + 0xf8) + 0x48),iVar3);
      }
      else {
        iVar2 = FUN_0089df30(*(undefined4 *)(*(int *)(DAT_008fa4dc + 0xf8) + 0x48),iVar3);
        cVar1 = FUN_0040be30(*(undefined4 *)(iVar2 + 0x2c),name);
        if (cVar1 != '\0') goto LAB_006ebd7f;
      }
      iVar3 = iVar3 + -1;
    } while (iVar3 != -1);
  }
  return;
}


// ====================================================================== //
// addr:      006ebda0
// name:      DebugDrawLine
// signature: DWS-native: procedure DebugDrawLine(const name: string; x1, y1, z1, x2, y2, z2: Float; r, g, b: Float)
// body_size: 174
// callers (2): DebugDrawAxis, FUN_006ebe50
// callees (6): FUN_00404544, FUN_00405454, FUN_006ebbe0, FUN_00883154, FUN_0089dd90, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure DebugDrawLine(const name: string; x1, y1, z1, x2, y2, z2: Float; r, g, b:
   Float) */

void __stdcall
DebugDrawLine(char *name,float x1,float y1,float z1,float x2,float y2,float z2,float r,float g,
             float b)

{
  int iVar1;
  
  if (DAT_008fa4dc == 0) {
    DAT_008fa4dc = FUN_006ebbe0(&PTR_FUN_006eb5a4,1,0);
    iVar1 = GetDMScriptRoot();
    FUN_00883154(DAT_008fa4dc,
                 *(undefined4 *)(*(int *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x50) + 0x88) + 0x28));
  }
  iVar1 = FUN_00404544(&DAT_006eb4d4,1);
  FUN_00405454(iVar1 + 0x2c,name);
  *(float *)(iVar1 + 4) = x1;
  *(float *)(iVar1 + 8) = y1;
  *(float *)(iVar1 + 0xc) = z1;
  *(float *)(iVar1 + 0x10) = x2;
  *(float *)(iVar1 + 0x14) = y2;
  *(float *)(iVar1 + 0x18) = z2;
  *(float *)(iVar1 + 0x1c) = r;
  *(float *)(iVar1 + 0x20) = g;
  *(float *)(iVar1 + 0x24) = b;
  *(undefined4 *)(iVar1 + 0x28) = 0x3f800000;
  FUN_0089dd90(*(undefined4 *)(*(int *)(DAT_008fa4dc + 0xf8) + 0x48),iVar1);
  return;
}


// ====================================================================== //
// addr:      006ec364
// name:      DebugDrawSphere
// signature: DWS-native: procedure DebugDrawSphere(const name: string; x, y, z, radius: Float; slices, stacks: Integer; r, g, b: Float)
// body_size: 769
// callers (0): (none)
// callees (3): FUN_00439f20, FUN_00439fa8, FUN_006ebe50
// ====================================================================== //


/* DWS-native: procedure DebugDrawSphere(const name: string; x, y, z, radius: Float; slices, stacks:
   Integer; r, g, b: Float) */

void __stdcall
DebugDrawSphere(char *name,float x,float y,float z,float radius,int slices,int stacks,float r,
               float g,float b)

{
  float10 fVar1;
  undefined2 extraout_var;
  undefined2 extraout_var_00;
  undefined4 extraout_ECX;
  undefined4 extraout_ECX_00;
  undefined4 extraout_ECX_01;
  undefined4 extraout_ECX_02;
  undefined4 extraout_ECX_03;
  undefined4 uVar2;
  int iVar3;
  float10 in_ST0;
  float10 fVar4;
  float10 in_ST1;
  float10 in_ST2;
  float10 in_ST3;
  int local_f8;
  undefined1 local_f4 [8];
  undefined2 uStack_ec;
  undefined1 local_e4 [8];
  undefined2 uStack_dc;
  undefined4 local_d4;
  undefined4 uStack_d0;
  undefined2 uStack_cc;
  float10 local_c4;
  undefined1 local_b4 [16];
  float10 local_a4;
  undefined1 local_94 [16];
  float10 local_84;
  undefined1 local_74 [16];
  float10 local_64;
  float10 local_54;
  float10 local_34;
  float10 local_24;
  undefined1 local_14 [8];
  undefined2 uStack_c;
  
  FUN_00439f20();
  _local_14 = in_ST0;
  FUN_00439f20();
  local_24 = in_ST1;
  FUN_00439f20();
  local_34 = in_ST2;
  FUN_00439f20();
  local_64 = (in_ST3 - local_34) / (float10)slices;
  local_54 = (_local_14 - local_24) / (float10)stacks;
  local_d4 = local_14._0_4_;
  uStack_d0 = local_14._4_4_;
  uStack_cc = uStack_c;
  _local_e4 = _local_14 - local_54;
  if (-1 < stacks + -1) {
    local_f8 = stacks;
    uVar2 = extraout_ECX;
    do {
      fVar1 = local_34;
      _local_f4 = local_34;
      FUN_00439fa8(local_74,&local_84,uVar2,local_d4,uStack_d0,uStack_cc);
      FUN_00439fa8(local_94,&local_a4,extraout_ECX_00,local_e4._0_4_,local_e4._4_4_,
                   CONCAT22(extraout_var,uStack_dc));
      uStack_ec = (undefined2)((unkuint10)fVar1 >> 0x40);
      local_f4._4_4_ = (undefined4)((unkuint10)fVar1 >> 0x20);
      local_f4._0_4_ = SUB104(fVar1,0);
      FUN_00439fa8(local_b4,&local_c4,extraout_ECX_01,local_f4._0_4_,local_f4._4_4_,
                   CONCAT22(extraout_var_00,uStack_ec));
      fVar4 = local_c4 * local_84 * (float10)radius + (float10)z;
      uVar2 = extraout_ECX_02;
      if (-1 < slices) {
        iVar3 = slices + 1;
        _local_f4 = fVar1;
        do {
          FUN_00439fa8(local_b4,&local_c4,uVar2,local_f4._0_4_,local_f4._4_4_,
                       CONCAT22((short)((uint)(float)fVar4 >> 0x10),uStack_ec));
          fVar4 = local_c4 * local_a4 * (float10)radius + (float10)z;
          _local_f4 = local_64 + _local_f4;
          FUN_006ebe50();
          FUN_006ebe50();
          iVar3 = iVar3 + -1;
          uVar2 = extraout_ECX_03;
        } while (iVar3 != 0);
      }
      local_d4 = local_e4._0_4_;
      uStack_d0 = local_e4._4_4_;
      uStack_cc = uStack_dc;
      _local_e4 = _local_e4 - local_54;
      local_f8 = local_f8 + -1;
    } while (local_f8 != 0);
  }
  return;
}


// ====================================================================== //
// addr:      006ecb74
// name:      DebugOGLInfo
// signature: DWS-native: procedure DebugOGLInfo(var iglvendor: Integer; var iglversion: Integer; var iglrenderer: Integer)
// body_size: 40
// callers (0): (none)
// callees (3): FUN_004b004c, FUN_004b016c, FUN_004b0234
// ====================================================================== //


/* DWS-native: procedure DebugOGLInfo(var iglvendor: Integer; var iglversion: Integer; var
   iglrenderer: Integer) */

void __stdcall DebugOGLInfo(int *iglvendor,int *iglversion,int *iglrenderer)

{
  uint uVar1;
  int iVar2;
  
  uVar1 = FUN_004b004c();
  *iglvendor = uVar1 & 0x7f;
  iVar2 = FUN_004b016c();
  *iglversion = iVar2;
  iVar2 = FUN_004b0234();
  *iglrenderer = iVar2;
  return;
}


// ====================================================================== //
// addr:      006ec824
// name:      DebugTextClean
// signature: DWS-native: procedure DebugTextClean(const id: string)
// body_size: 96
// callers (0): (none)
// callees (3): FUN_0040be30, FUN_004c9d70, FUN_004c9d90
// ====================================================================== //


/* DWS-native: procedure DebugTextClean(const id: string) */

void __stdcall DebugTextClean(char *id)

{
  char cVar1;
  int iVar2;
  int iVar3;
  int *piVar4;
  
  if (DAT_008fa4e0 != 0) {
    iVar2 = FUN_004c9d90(DAT_008fa4e0);
    iVar2 = iVar2 + -1;
    if (-1 < iVar2) {
      do {
        if (id == (char *)0x0) {
LAB_006ec865:
          piVar4 = (int *)FUN_004c9d70(DAT_008fa4e0,iVar2);
          (**(code **)(*piVar4 + -4))(piVar4,1);
        }
        else {
          iVar3 = FUN_004c9d70(DAT_008fa4e0,iVar2);
          cVar1 = FUN_0040be30(*(undefined4 *)(iVar3 + 8),id);
          if (cVar1 != '\0') goto LAB_006ec865;
        }
        iVar2 = iVar2 + -1;
      } while (iVar2 != -1);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006ec884
// name:      DebugTextCount
// signature: DWS-native: function DebugTextCount: Integer
// body_size: 23
// callers (0): (none)
// callees (1): FUN_004c9d90
// ====================================================================== //


/* DWS-native: function DebugTextCount: Integer */

int __stdcall DebugTextCount(void)

{
  int iVar1;
  
  if (DAT_008fa4e0 != 0) {
    iVar1 = FUN_004c9d90(DAT_008fa4e0);
    return iVar1;
  }
  return 0;
}


// ====================================================================== //
// addr:      006ec89c
// name:      DebugTextDelete
// signature: DWS-native: procedure DebugTextDelete(const index: Integer)
// body_size: 58
// callers (0): (none)
// callees (2): FUN_004c9d70, FUN_004c9d90
// ====================================================================== //


/* DWS-native: procedure DebugTextDelete(const index: Integer) */

void __stdcall DebugTextDelete(int index)

{
  int iVar1;
  int *piVar2;
  
  if ((DAT_008fa4e0 != 0) && (-1 < index)) {
    iVar1 = FUN_004c9d90(DAT_008fa4e0);
    if (index < iVar1) {
      piVar2 = (int *)FUN_004c9d70(DAT_008fa4e0,index);
      (**(code **)(*piVar2 + -4))(piVar2,1);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006ecb20
// name:      DebugTextIndexByID
// signature: DWS-native: function DebugTextIndexByID(const id: String): Integer
// body_size: 84
// callers (0): (none)
// callees (3): FUN_0040be30, FUN_004c9d70, FUN_004c9d90
// ====================================================================== //


/* DWS-native: function DebugTextIndexByID(const id: String): Integer */

int __stdcall DebugTextIndexByID(char *id)

{
  char cVar1;
  int iVar2;
  int iVar3;
  
  if (DAT_008fa4e0 != 0) {
    iVar2 = FUN_004c9d90(DAT_008fa4e0);
    iVar2 = iVar2 + -1;
    if (-1 < iVar2) {
      do {
        iVar3 = FUN_004c9d70(DAT_008fa4e0,iVar2);
        cVar1 = FUN_0040be30(*(undefined4 *)(iVar3 + 8),id);
        if (cVar1 != '\0') {
          return iVar2;
        }
        iVar2 = iVar2 + -1;
      } while (iVar2 != -1);
    }
  }
  return -1;
}


// ====================================================================== //
// addr:      006eca04
// name:      DebugTextReadByIndex
// signature: DWS-native: procedure DebugTextReadByIndex(const index: Integer; var id, font, text: string; var x, y, z, scale, r, g, b, a: Float; var align, layout: Integer)
// body_size: 282
// callers (0): (none)
// callees (8): FUN_0040470c, FUN_00405400, FUN_00405454, FUN_004c9d70, FUN_004c9d90, FUN_005a4818, FUN_00710248, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure DebugTextReadByIndex(const index: Integer; var id, font, text: string; var
   x, y, z, scale, r, g, b, a: Float; var align, layout: Integer) */

void __stdcall
DebugTextReadByIndex
          (int index,char **id,char *font,char *text,float *x,float y,float z,float scale,float r,
          float g,float b,float a,int *align,int layout)

{
  char cVar1;
  int iVar2;
  undefined4 uVar3;
  int iVar4;
  
  if ((DAT_008fa4e0 != 0) && (-1 < index)) {
    iVar2 = FUN_004c9d90(DAT_008fa4e0);
    if (index < iVar2) {
      uVar3 = FUN_004c9d70(DAT_008fa4e0,index);
      cVar1 = FUN_0040470c(uVar3,&PTR_FUN_0053b0f0);
      if (cVar1 != '\0') {
        iVar2 = FUN_004c9d70(DAT_008fa4e0,index);
        FUN_00405454(id,*(undefined4 *)(iVar2 + 8));
        iVar4 = GetDMScriptRoot();
        iVar4 = FUN_00710248(*(undefined4 *)(iVar4 + 0x4c));
        iVar4 = FUN_005a4818(*(undefined4 *)(iVar4 + 0x26c),*(undefined4 *)(iVar2 + 0xa8));
        if (iVar4 == 0) {
          FUN_00405400(font);
        }
        else {
          FUN_00405454(font,*(undefined4 *)(iVar4 + 0x10));
        }
        FUN_00405454(text,*(undefined4 *)(iVar2 + 0xac));
        iVar4 = *(int *)(iVar2 + 0x44);
        *x = *(float *)(iVar4 + 0x1c);
        *(undefined4 *)y = *(undefined4 *)(iVar4 + 0x20);
        *(undefined4 *)z = *(undefined4 *)(iVar4 + 0x24);
        *(undefined4 *)scale = *(undefined4 *)(*(int *)(iVar2 + 0x50) + 0x1c);
        iVar4 = *(int *)(iVar2 + 0xb4);
        *(undefined4 *)r = *(undefined4 *)(iVar4 + 0x18);
        *(undefined4 *)g = *(undefined4 *)(iVar4 + 0x1c);
        *(undefined4 *)b = *(undefined4 *)(iVar4 + 0x20);
        *(undefined4 *)a = *(undefined4 *)(iVar4 + 0x24);
        *align = (uint)*(byte *)(iVar2 + 0xb0);
        *(uint *)layout = (uint)*(byte *)(iVar2 + 0xb1);
      }
    }
  }
  return;
}


// ====================================================================== //
// addr:      006ec710
// name:      DebugTextWrite
// signature: DWS-native: procedure DebugTextWrite(const id, font, text: string; x, y, z, scale, r, g, b, a: Float; align, layout: Integer)
// body_size: 270
// callers (0): (none)
// callees (13): FUN_004cc3b4, FUN_004cc3c0, FUN_004e9bf0, FUN_0053da24, FUN_0053da6c, FUN_0053da8c, FUN_0053da9c, FUN_005a47c0, ... +5 more
// ====================================================================== //


/* DWS-native: procedure DebugTextWrite(const id, font, text: string; x, y, z, scale, r, g, b, a:
   Float; align, layout: Integer) */

void __stdcall
DebugTextWrite(char *id,char *font,char *text,float x,float y,float z,float scale,float r,float g,
              float b,float a,int align,int layout)

{
  int iVar1;
  int *piVar2;
  
  if (DAT_008fa4e0 == (int *)0x0) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_007101f0(*(undefined4 *)(iVar1 + 0x4c));
    DAT_008fa4e0 = (int *)(**(code **)(**(int **)(iVar1 + 0x158) + 0x6c))
                                    (*(int **)(iVar1 + 0x158),&PTR_FUN_004c659c);
    FUN_004cc3b4(DAT_008fa4e0,1);
    FUN_004cc3c0(DAT_008fa4e0,2);
    *(byte *)(DAT_008fa4e0 + 0xf) = *(byte *)(DAT_008fa4e0 + 0xf) | 8;
  }
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00710248(*(undefined4 *)(iVar1 + 0x4c));
  iVar1 = FUN_005a47c0(*(undefined4 *)(iVar1 + 0x26c),font);
  if (iVar1 != 0) {
    piVar2 = (int *)(**(code **)(*DAT_008fa4e0 + 0x6c))(DAT_008fa4e0,&PTR_FUN_0053b0f0);
    *(byte *)(piVar2 + 0xf) = *(byte *)(piVar2 + 0xf) & 0xf7;
    (**(code **)(*piVar2 + 0x18))(piVar2,id);
    FUN_0053da6c(piVar2,text);
    FUN_0053da24(piVar2,iVar1);
    FUN_00890ca4(piVar2[0x11]);
    FUN_00890bbc(piVar2[0x14]);
    FUN_004e9bf0(piVar2[0x2d]);
    FUN_0053da8c(piVar2,align & 0xff);
    FUN_0053da9c(piVar2,layout & 0xff);
  }
  return;
}


// ====================================================================== //
// addr:      006ec8d8
// name:      DebugTextWriteByIndex
// signature: DWS-native: procedure DebugTextWriteByIndex(const index: Integer; id, font, text: string; x, y, z, scale, r, g, b, a: Float; align, layout: Integer)
// body_size: 287
// callers (0): (none)
// callees (15): FUN_0040470c, FUN_00405424, FUN_004058b0, FUN_004c9d70, FUN_004c9d90, FUN_004e9bf0, FUN_0053da24, FUN_0053da6c, ... +7 more
// ====================================================================== //


/* DWS-native: procedure DebugTextWriteByIndex(const index: Integer; id, font, text: string; x, y,
   z, scale, r, g, b, a: Float; align, layout: Integer) */

void __stdcall
DebugTextWriteByIndex
          (int index,char *id,char *font,char *text,float x,float y,float z,float scale,float r,
          float g,float b,float a,int align,int layout)

{
  undefined1 *puVar1;
  char cVar2;
  int iVar3;
  undefined4 uVar4;
  int *piVar5;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_14;
  undefined1 *puStack_10;
  undefined1 *puStack_c;
  
  puStack_c = (undefined1 *)0x6ec8e7;
  FUN_004058b0(id);
  puStack_c = (undefined1 *)0x6ec8ef;
  FUN_004058b0(font);
  puStack_c = (undefined1 *)0x6ec8f7;
  FUN_004058b0(text);
  puStack_10 = &LAB_006ec9f7;
  uStack_14 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_14;
  puStack_c = &stack0xfffffffc;
  if ((DAT_008fa4e0 != 0) && (puStack_c = &stack0xfffffffc, -1 < index)) {
    puStack_c = &stack0xfffffffc;
    iVar3 = FUN_004c9d90(DAT_008fa4e0);
    if (index < iVar3) {
      uVar4 = FUN_004c9d70(DAT_008fa4e0,index);
      cVar2 = FUN_0040470c(uVar4,&PTR_FUN_0053b0f0);
      if (cVar2 != '\0') {
        piVar5 = (int *)FUN_004c9d70(DAT_008fa4e0,index);
        (**(code **)(*piVar5 + 0x18))(piVar5,id);
        iVar3 = GetDMScriptRoot();
        iVar3 = FUN_00710248(*(undefined4 *)(iVar3 + 0x4c));
        iVar3 = FUN_005a47c0(*(undefined4 *)(iVar3 + 0x26c),font);
        if (iVar3 != 0) {
          FUN_0053da24(piVar5,iVar3);
        }
        FUN_0053da6c(piVar5,text);
        FUN_00890ca4(piVar5[0x11]);
        FUN_00890bbc(piVar5[0x14]);
        FUN_004e9bf0(piVar5[0x2d]);
        FUN_0053da8c(piVar5,align & 0xff);
        FUN_0053da9c(piVar5,layout & 0xff);
      }
    }
  }
  puVar1 = puStack_c;
  *in_FS_OFFSET = uStack_14;
  puStack_c = &LAB_006ec9fe;
  puStack_10 = (undefined1 *)0x6ec9f6;
  FUN_00405424(&id,3,puVar1);
  return;
}


