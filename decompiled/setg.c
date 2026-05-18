// =============================================================== //
// Bucket: setg
// Functions: 19
// =============================================================== //
//
// Table of contents:
//   SetgDbgBool0                                                 @ 0060f294  body=17, c=0/0
//   SetgDbgBool1                                                 @ 0060f350  body=17, c=0/0
//   SetgDbgBool2                                                 @ 0060f40c  body=17, c=0/0
//   SetgDbgBool3                                                 @ 0060f4c8  body=17, c=0/0
//   SetgDbgBool4                                                 @ 0060f584  body=17, c=0/0
//   SetgDbgFloat0                                                @ 0060f270  body=17, c=0/0
//   SetgDbgFloat1                                                @ 0060f32c  body=17, c=0/0
//   SetgDbgFloat2                                                @ 0060f3e8  body=17, c=0/0
//   SetgDbgFloat3                                                @ 0060f4a4  body=17, c=0/0
//   SetgDbgFloat4                                                @ 0060f560  body=17, c=0/0
//   SetgDbgInt0                                                  @ 0060f254  body=17, c=0/0
//   SetgDbgInt1                                                  @ 0060f310  body=17, c=0/0
//   SetgDbgInt2                                                  @ 0060f3cc  body=17, c=0/0
//   SetgDbgInt3                                                  @ 0060f488  body=17, c=0/0
//   SetgDbgInt4                                                  @ 0060f544  body=17, c=0/0
//   SetgDbgString1                                               @ 0060f36c  body=60, c=0/3
//   SetgDbgString2                                               @ 0060f428  body=60, c=0/3
//   SetgDbgString3                                               @ 0060f4e4  body=60, c=0/3
//   SetgDbgString4                                               @ 0060f5a0  body=60, c=0/3
//
// =============================================================== //

// --- SetgDbgBool0  @0060f294  body=17  c=0/0 ---


/* DWS-native: procedure SetgDbgBool0(arg: Boolean) */

void __stdcall SetgDbgBool0(bool arg)

{
  *PTR_DAT_008fcd88 = arg;
  return;
}


// --- SetgDbgBool1  @0060f350  body=17  c=0/0 ---


/* DWS-native: procedure SetgDbgBool1(arg: Boolean) */

void __stdcall SetgDbgBool1(bool arg)

{
  *PTR_DAT_008fc714 = arg;
  return;
}


// --- SetgDbgBool2  @0060f40c  body=17  c=0/0 ---


/* DWS-native: procedure SetgDbgBool2(arg: Boolean) */

void __stdcall SetgDbgBool2(bool arg)

{
  *PTR_DAT_008fc7cc = arg;
  return;
}


// --- SetgDbgBool3  @0060f4c8  body=17  c=0/0 ---


/* DWS-native: procedure SetgDbgBool3(arg: Boolean) */

void __stdcall SetgDbgBool3(bool arg)

{
  *PTR_DAT_008fc0d8 = arg;
  return;
}


// --- SetgDbgBool4  @0060f584  body=17  c=0/0 ---


/* DWS-native: procedure SetgDbgBool4(arg: Boolean) */

void __stdcall SetgDbgBool4(bool arg)

{
  *PTR_DAT_008fbc18 = arg;
  return;
}


// --- SetgDbgFloat0  @0060f270  body=17  c=0/0 ---


/* DWS-native: procedure SetgDbgFloat0(arg: Float) */

void __stdcall SetgDbgFloat0(float arg)

{
  *(float *)PTR_DAT_008fc258 = arg;
  return;
}


// --- SetgDbgFloat1  @0060f32c  body=17  c=0/0 ---


/* DWS-native: procedure SetgDbgFloat1(arg: Float) */

void __stdcall SetgDbgFloat1(float arg)

{
  *(float *)PTR_DAT_008fbc44 = arg;
  return;
}


// --- SetgDbgFloat2  @0060f3e8  body=17  c=0/0 ---


/* DWS-native: procedure SetgDbgFloat2(arg: Float) */

void __stdcall SetgDbgFloat2(float arg)

{
  *(float *)PTR_DAT_008fbce8 = arg;
  return;
}


// --- SetgDbgFloat3  @0060f4a4  body=17  c=0/0 ---


/* DWS-native: procedure SetgDbgFloat3(arg: Float) */

void __stdcall SetgDbgFloat3(float arg)

{
  *(float *)PTR_DAT_008fca48 = arg;
  return;
}


// --- SetgDbgFloat4  @0060f560  body=17  c=0/0 ---


/* DWS-native: procedure SetgDbgFloat4(arg: Float) */

void __stdcall SetgDbgFloat4(float arg)

{
  *(float *)PTR_DAT_008fc548 = arg;
  return;
}


// --- SetgDbgInt0  @0060f254  body=17  c=0/0 ---


/* DWS-native: procedure SetgDbgInt0(arg: Integer) */

void __stdcall SetgDbgInt0(int arg)

{
  *(int *)PTR_DAT_008fc8b0 = arg;
  return;
}


// --- SetgDbgInt1  @0060f310  body=17  c=0/0 ---


/* DWS-native: procedure SetgDbgInt1(arg: Integer) */

void __stdcall SetgDbgInt1(int arg)

{
  *(int *)PTR_DAT_008fc200 = arg;
  return;
}


// --- SetgDbgInt2  @0060f3cc  body=17  c=0/0 ---


/* DWS-native: procedure SetgDbgInt2(arg: Integer) */

void __stdcall SetgDbgInt2(int arg)

{
  *(int *)PTR_DAT_008fc2a8 = arg;
  return;
}


// --- SetgDbgInt3  @0060f488  body=17  c=0/0 ---


/* DWS-native: procedure SetgDbgInt3(arg: Integer) */

void __stdcall SetgDbgInt3(int arg)

{
  *(int *)PTR_DAT_008fbc60 = arg;
  return;
}


// --- SetgDbgInt4  @0060f544  body=17  c=0/0 ---


/* DWS-native: procedure SetgDbgInt4(arg: Integer) */

void __stdcall SetgDbgInt4(int arg)

{
  *(int *)PTR_DAT_008fcb54 = arg;
  return;
}


// --- SetgDbgString1  @0060f36c  body=60  c=0/3 ---
//   callees: FUN_004058b0, _System_LStrAsg, _System_LStrClr


/* DWS-native: procedure SetgDbgString1(arg: String) */

void __stdcall SetgDbgString1(char *arg)

{
  undefined1 *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = (undefined1 *)0x60f377;
  FUN_004058b0(arg);
  puStack_c = &LAB_0060f3a8;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  puStack_8 = &stack0xfffffffc;
  _System_LStrAsg(PTR_DAT_008fbb48,arg);
  puVar1 = puStack_8;
  *in_FS_OFFSET = uStack_10;
  puStack_8 = &LAB_0060f3af;
  puStack_c = (undefined1 *)0x60f3a7;
  _System_LStrClr(&arg,uStack_10,puVar1);
  return;
}


// --- SetgDbgString2  @0060f428  body=60  c=0/3 ---
//   callees: FUN_004058b0, _System_LStrAsg, _System_LStrClr


/* DWS-native: procedure SetgDbgString2(arg: String) */

void __stdcall SetgDbgString2(char *arg)

{
  undefined1 *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = (undefined1 *)0x60f433;
  FUN_004058b0(arg);
  puStack_c = &LAB_0060f464;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  puStack_8 = &stack0xfffffffc;
  _System_LStrAsg(PTR_DAT_008fbc30,arg);
  puVar1 = puStack_8;
  *in_FS_OFFSET = uStack_10;
  puStack_8 = &LAB_0060f46b;
  puStack_c = (undefined1 *)0x60f463;
  _System_LStrClr(&arg,uStack_10,puVar1);
  return;
}


// --- SetgDbgString3  @0060f4e4  body=60  c=0/3 ---
//   callees: FUN_004058b0, _System_LStrAsg, _System_LStrClr


/* DWS-native: procedure SetgDbgString3(arg: String) */

void __stdcall SetgDbgString3(char *arg)

{
  undefined1 *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = (undefined1 *)0x60f4ef;
  FUN_004058b0(arg);
  puStack_c = &LAB_0060f520;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  puStack_8 = &stack0xfffffffc;
  _System_LStrAsg(PTR_DAT_008fc960,arg);
  puVar1 = puStack_8;
  *in_FS_OFFSET = uStack_10;
  puStack_8 = &LAB_0060f527;
  puStack_c = (undefined1 *)0x60f51f;
  _System_LStrClr(&arg,uStack_10,puVar1);
  return;
}


// --- SetgDbgString4  @0060f5a0  body=60  c=0/3 ---
//   callees: FUN_004058b0, _System_LStrAsg, _System_LStrClr


/* DWS-native: procedure SetgDbgString4(arg: String) */

void __stdcall SetgDbgString4(char *arg)

{
  undefined1 *puVar1;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = (undefined1 *)0x60f5ab;
  FUN_004058b0(arg);
  puStack_c = &LAB_0060f5dc;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  puStack_8 = &stack0xfffffffc;
  _System_LStrAsg(PTR_DAT_008fc460,arg);
  puVar1 = puStack_8;
  *in_FS_OFFSET = uStack_10;
  puStack_8 = &LAB_0060f5e3;
  puStack_c = (undefined1 *)0x60f5db;
  _System_LStrClr(&arg,uStack_10,puVar1);
  return;
}


