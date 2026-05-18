// =============================================================== //
// Bucket: bitmap
// Functions: 12
// =============================================================== //
//
// Table of contents:
//   CreateBitmap                                                 @ 004084d4  body=6, c=3/0
//   CreateBitmap                                                 @ 004084d4  body=6, c=3/0
//   CreateBitmapTGA                                              @ 006103b4  body=13, c=0/1
//   FreeBitmap                                                   @ 006103c4  body=49, c=0/1
//   GetBitmapFormat                                              @ 006105f0  body=64, c=0/2
//   GetBitmapPixel                                               @ 00610750  body=369, c=0/9
//   GetBitmapSize                                                @ 006104cc  body=70, c=0/0
//   LoadBitmap                                                   @ 00610400  body=52, c=0/0
//   SaveBitmap                                                   @ 00610440  body=52, c=0/0
//   SetBitmapFormat                                              @ 0061051c  body=73, c=0/0
//   SetBitmapPixel                                               @ 0061063c  body=259, c=0/6
//   SetBitmapSize                                                @ 00610480  body=66, c=0/0
//
// =============================================================== //

// --- CreateBitmap  @004084d4  body=6  c=3/0 ---
//   callers: FUN_0043305c, FUN_0043675c, FUN_00436e24


int __stdcall CreateBitmap(void)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004084d4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = CreateBitmap();
  return iVar1;
}


// --- CreateBitmap  @004084d4  body=6  c=3/0 ---
//   callers: FUN_0043305c, FUN_0043675c, FUN_00436e24


int __stdcall CreateBitmap(void)

{
  int iVar1;
  
                    /* WARNING: Could not recover jumptable at 0x004084d4. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  iVar1 = CreateBitmap();
  return iVar1;
}


// --- CreateBitmapTGA  @006103b4  body=13  c=0/1 ---
//   callees: FUN_00542ccc


/* DWS-native: function CreateBitmapTGA: Integer */

int __stdcall CreateBitmapTGA(void)

{
  int iVar1;
  
  iVar1 = FUN_00542ccc(&PTR_FUN_00542aac,1);
  return iVar1;
}


// --- FreeBitmap  @006103c4  body=49  c=0/1 ---
//   callees: _TObject_Free


/* DWS-native: procedure FreeBitmap(const bitmap: Integer) */

void __stdcall FreeBitmap(int bitmap)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006103ee;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  if (bitmap != 0) {
    _TObject_Free((undefined *)bitmap);
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// --- GetBitmapFormat  @006105f0  body=64  c=0/2 ---
//   callees: FUN_004376ec, FUN_008915bc


/* DWS-native: function GetBitmapFormat(const bitmap: Integer): Integer */

int __stdcall GetBitmapFormat(int bitmap)

{
  int in_ECX;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  int local_8;
  
  puStack_18 = &stack0xfffffffc;
  puStack_1c = &LAB_00610625;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  local_8 = in_ECX;
  if (bitmap != 0) {
    FUN_004376ec(bitmap);
    local_8 = FUN_008915bc();
  }
  *in_FS_OFFSET = uStack_20;
  return local_8;
}


// --- GetBitmapPixel  @00610750  body=369  c=0/9 ---
//   callees: FUN_00431368, FUN_00432bbc, FUN_00437600, FUN_004376ec, FUN_00437770, FUN_00891324, FUN_00891328, FUN_0089132c, ... +1 more


/* DWS-native: procedure GetBitmapPixel(const bitmap, x, y: Integer; var r, g, b, a: Float) */

void __stdcall GetBitmapPixel(int bitmap,int x,int y,float *r,float g,float b,float a)

{
  char cVar1;
  byte bVar2;
  int iVar3;
  undefined4 uVar4;
  int iVar5;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  
  puStack_18 = &stack0xfffffffc;
  puStack_1c = &LAB_006108b9;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  if ((bitmap != 0) && (-1 < x)) {
    iVar3 = (**(code **)(*(int *)bitmap + 0x2c))();
    if ((x < iVar3) && (-1 < y)) {
      iVar3 = (**(code **)(*(int *)bitmap + 0x20))();
      if (y < iVar3) {
        cVar1 = FUN_004376ec(bitmap);
        if (cVar1 == '\a') {
          iVar3 = FUN_00437770(bitmap,y);
          iVar5 = x * 4;
          *(float *)b = (float)*(byte *)(iVar3 + iVar5) / 255.0;
          *(float *)g = (float)*(byte *)(iVar3 + 1 + iVar5) / 255.0;
          *r = (float)*(byte *)(iVar3 + 2 + iVar5) / 255.0;
          *(float *)a = (float)*(byte *)(iVar3 + 3 + iVar5) / 255.0;
        }
        else {
          uVar4 = FUN_00437600(bitmap);
          FUN_00432bbc(uVar4,x,y);
          uVar4 = FUN_00431368();
          bVar2 = FUN_00891324(uVar4);
          *r = (float)bVar2 / 255.0;
          bVar2 = FUN_00891328(uVar4);
          *(float *)g = (float)bVar2 / 255.0;
          bVar2 = FUN_0089132c(uVar4);
          *(float *)b = (float)bVar2 / 255.0;
          bVar2 = FUN_00891330(uVar4);
          *(float *)a = (float)bVar2 / 255.0;
        }
      }
    }
  }
  *in_FS_OFFSET = uStack_20;
  return;
}


// --- GetBitmapSize  @006104cc  body=70  c=0/0 ---


/* DWS-native: procedure GetBitmapSize(const bitmap: Integer; var width, height: Integer) */

void __stdcall GetBitmapSize(int bitmap,int *width,int height)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_0061050b;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  if (bitmap != 0) {
    iVar1 = (**(code **)(*(int *)bitmap + 0x2c))();
    *width = iVar1;
    uVar2 = (**(code **)(*(int *)bitmap + 0x20))();
    *(undefined4 *)height = uVar2;
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// --- LoadBitmap  @00610400  body=52  c=0/0 ---


/* DWS-native: procedure LoadBitmap(const bitmap: Integer; const filename: String) */

void __stdcall LoadBitmap(int bitmap,char *filename)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_0061042d;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  if (bitmap != 0) {
    (**(code **)(*(int *)bitmap + 0x4c))(bitmap,filename);
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// --- SaveBitmap  @00610440  body=52  c=0/0 ---


/* DWS-native: procedure SaveBitmap(const bitmap: Integer; const filename: String) */

void __stdcall SaveBitmap(int bitmap,char *filename)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_0061046d;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  if (bitmap != 0) {
    (**(code **)(*(int *)bitmap + 0x50))(bitmap,filename);
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// --- SetBitmapFormat  @0061051c  body=73  c=0/0 ---


/* DWS-native: procedure SetBitmapFormat(const bitmap, numbit: Integer) */

void __stdcall SetBitmapFormat(int bitmap,int numbit)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006105dc;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  if (bitmap != 0) {
    switch(numbit) {
    case 1:
      puStack_14 = &stack0xfffffffc;
      FUN_004386f4(bitmap,1);
      break;
    case 4:
      puStack_14 = &stack0xfffffffc;
      FUN_004386f4(bitmap,2);
      break;
    case 8:
      puStack_14 = &stack0xfffffffc;
      FUN_004386f4(bitmap,3);
      break;
    case 0xf:
      puStack_14 = &stack0xfffffffc;
      FUN_004386f4(bitmap,4);
      break;
    case 0x10:
      puStack_14 = &stack0xfffffffc;
      FUN_004386f4(bitmap,5);
      break;
    case 0x18:
      puStack_14 = &stack0xfffffffc;
      FUN_004386f4(bitmap,6);
      break;
    case 0x20:
      FUN_004386f4(bitmap,7);
    }
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// --- SetBitmapPixel  @0061063c  body=259  c=0/6 ---
//   callees: FUN_00432be8, FUN_00437600, FUN_004376ec, FUN_00437770, FUN_008912cc, _System_RoundFloatToInt


/* DWS-native: procedure SetBitmapPixel(const bitmap, x, y: Integer; const r, g, b, a: Float) */

void __stdcall SetBitmapPixel(int bitmap,int x,int y,float r,float g,float b,float a)

{
  char cVar1;
  undefined1 uVar2;
  int iVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  int iVar6;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_00610738;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  if ((bitmap != 0) && (-1 < x)) {
    iVar3 = (**(code **)(*(int *)bitmap + 0x2c))();
    if ((x < iVar3) && (-1 < y)) {
      iVar3 = (**(code **)(*(int *)bitmap + 0x20))();
      if (y < iVar3) {
        cVar1 = FUN_004376ec(bitmap);
        if (cVar1 == '\a') {
          iVar3 = FUN_00437770(bitmap,y);
          uVar2 = _System_RoundFloatToInt();
          iVar6 = x * 4;
          *(undefined1 *)(iVar3 + iVar6) = uVar2;
          uVar2 = _System_RoundFloatToInt();
          *(undefined1 *)(iVar3 + 1 + iVar6) = uVar2;
          uVar2 = _System_RoundFloatToInt();
          *(undefined1 *)(iVar3 + 2 + iVar6) = uVar2;
          uVar2 = _System_RoundFloatToInt();
          *(undefined1 *)(iVar3 + 3 + iVar6) = uVar2;
        }
        else {
          uVar4 = FUN_008912cc();
          uVar5 = FUN_00437600(bitmap);
          FUN_00432be8(uVar5,x,y,uVar4);
        }
      }
    }
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


// --- SetBitmapSize  @00610480  body=66  c=0/0 ---


/* DWS-native: procedure SetBitmapSize(const bitmap, width, height: Integer) */

void __stdcall SetBitmapSize(int bitmap,int width,int height)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  
  puStack_14 = &stack0xfffffffc;
  puStack_18 = &LAB_006104bb;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  if (bitmap != 0) {
    (**(code **)(*(int *)bitmap + 0x40))(bitmap,width);
    (**(code **)(*(int *)bitmap + 0x34))(bitmap,height);
  }
  *in_FS_OFFSET = uStack_1c;
  return;
}


