// =============================================================== //
// Bucket: getg
// Functions: 19
// =============================================================== //
//
// Table of contents:
//   GetgDbgBool0                                                 @ 0060f2a8  body=8, c=0/0
//   GetgDbgBool1                                                 @ 0060f364  body=8, c=0/0
//   GetgDbgBool2                                                 @ 0060f420  body=8, c=0/0
//   GetgDbgBool3                                                 @ 0060f4dc  body=8, c=0/0
//   GetgDbgBool4                                                 @ 0060f598  body=8, c=0/0
//   GetgDbgFloat0                                                @ 0060f284  body=16, c=0/0
//   GetgDbgFloat1                                                @ 0060f340  body=16, c=0/0
//   GetgDbgFloat2                                                @ 0060f3fc  body=16, c=0/0
//   GetgDbgFloat3                                                @ 0060f4b8  body=16, c=0/0
//   GetgDbgFloat4                                                @ 0060f574  body=16, c=0/0
//   GetgDbgInt0                                                  @ 0060f268  body=8, c=0/0
//   GetgDbgInt1                                                  @ 0060f324  body=8, c=0/0
//   GetgDbgInt2                                                  @ 0060f3e0  body=8, c=0/0
//   GetgDbgInt3                                                  @ 0060f49c  body=8, c=0/0
//   GetgDbgInt4                                                  @ 0060f558  body=8, c=0/0
//   GetgDbgString1                                               @ 0060f3b4  body=23, c=0/1
//   GetgDbgString2                                               @ 0060f470  body=23, c=0/1
//   GetgDbgString3                                               @ 0060f52c  body=23, c=0/1
//   GetgDbgString4                                               @ 0060f5e8  body=23, c=0/1
//
// =============================================================== //

// --- GetgDbgBool0  @0060f2a8  body=8  c=0/0 ---


/* DWS-native: function GetgDbgBool0: Boolean */

bool __stdcall GetgDbgBool0(void)

{
  return (bool)*PTR_DAT_008fcd88;
}


// --- GetgDbgBool1  @0060f364  body=8  c=0/0 ---


/* DWS-native: function GetgDbgBool1: Boolean */

bool __stdcall GetgDbgBool1(void)

{
  return (bool)*PTR_DAT_008fc714;
}


// --- GetgDbgBool2  @0060f420  body=8  c=0/0 ---


/* DWS-native: function GetgDbgBool2: Boolean */

bool __stdcall GetgDbgBool2(void)

{
  return (bool)*PTR_DAT_008fc7cc;
}


// --- GetgDbgBool3  @0060f4dc  body=8  c=0/0 ---


/* DWS-native: function GetgDbgBool3: Boolean */

bool __stdcall GetgDbgBool3(void)

{
  return (bool)*PTR_DAT_008fc0d8;
}


// --- GetgDbgBool4  @0060f598  body=8  c=0/0 ---


/* DWS-native: function GetgDbgBool4: Boolean */

bool __stdcall GetgDbgBool4(void)

{
  return (bool)*PTR_DAT_008fbc18;
}


// --- GetgDbgFloat0  @0060f284  body=16  c=0/0 ---


/* DWS-native: function GetgDbgFloat0: Float */

float __stdcall GetgDbgFloat0(void)

{
  return *(float *)PTR_DAT_008fc258;
}


// --- GetgDbgFloat1  @0060f340  body=16  c=0/0 ---


/* DWS-native: function GetgDbgFloat1: Float */

float __stdcall GetgDbgFloat1(void)

{
  return *(float *)PTR_DAT_008fbc44;
}


// --- GetgDbgFloat2  @0060f3fc  body=16  c=0/0 ---


/* DWS-native: function GetgDbgFloat2: Float */

float __stdcall GetgDbgFloat2(void)

{
  return *(float *)PTR_DAT_008fbce8;
}


// --- GetgDbgFloat3  @0060f4b8  body=16  c=0/0 ---


/* DWS-native: function GetgDbgFloat3: Float */

float __stdcall GetgDbgFloat3(void)

{
  return *(float *)PTR_DAT_008fca48;
}


// --- GetgDbgFloat4  @0060f574  body=16  c=0/0 ---


/* DWS-native: function GetgDbgFloat4: Float */

float __stdcall GetgDbgFloat4(void)

{
  return *(float *)PTR_DAT_008fc548;
}


// --- GetgDbgInt0  @0060f268  body=8  c=0/0 ---


/* DWS-native: function GetgDbgInt0: Integer */

int __stdcall GetgDbgInt0(void)

{
  return *(int *)PTR_DAT_008fc8b0;
}


// --- GetgDbgInt1  @0060f324  body=8  c=0/0 ---


/* DWS-native: function GetgDbgInt1: Integer */

int __stdcall GetgDbgInt1(void)

{
  return *(int *)PTR_DAT_008fc200;
}


// --- GetgDbgInt2  @0060f3e0  body=8  c=0/0 ---


/* DWS-native: function GetgDbgInt2: Integer */

int __stdcall GetgDbgInt2(void)

{
  return *(int *)PTR_DAT_008fc2a8;
}


// --- GetgDbgInt3  @0060f49c  body=8  c=0/0 ---


/* DWS-native: function GetgDbgInt3: Integer */

int __stdcall GetgDbgInt3(void)

{
  return *(int *)PTR_DAT_008fbc60;
}


// --- GetgDbgInt4  @0060f558  body=8  c=0/0 ---


/* DWS-native: function GetgDbgInt4: Integer */

int __stdcall GetgDbgInt4(void)

{
  return *(int *)PTR_DAT_008fcb54;
}


// --- GetgDbgString1  @0060f3b4  body=23  c=0/1 ---
//   callees: _System_LStrAsg


/* DWS-native: function GetgDbgString1: String */

char * __stdcall GetgDbgString1(void)

{
  char *pcVar1;
  undefined4 in_stack_00000004;
  
  pcVar1 = (char *)_System_LStrAsg(in_stack_00000004,*(undefined4 *)PTR_DAT_008fbb48);
  return pcVar1;
}


// --- GetgDbgString2  @0060f470  body=23  c=0/1 ---
//   callees: _System_LStrAsg


/* DWS-native: function GetgDbgString2: String */

char * __stdcall GetgDbgString2(void)

{
  char *pcVar1;
  undefined4 in_stack_00000004;
  
  pcVar1 = (char *)_System_LStrAsg(in_stack_00000004,*(undefined4 *)PTR_DAT_008fbc30);
  return pcVar1;
}


// --- GetgDbgString3  @0060f52c  body=23  c=0/1 ---
//   callees: _System_LStrAsg


/* DWS-native: function GetgDbgString3: String */

char * __stdcall GetgDbgString3(void)

{
  char *pcVar1;
  undefined4 in_stack_00000004;
  
  pcVar1 = (char *)_System_LStrAsg(in_stack_00000004,*(undefined4 *)PTR_DAT_008fc960);
  return pcVar1;
}


// --- GetgDbgString4  @0060f5e8  body=23  c=0/1 ---
//   callees: _System_LStrAsg


/* DWS-native: function GetgDbgString4: String */

char * __stdcall GetgDbgString4(void)

{
  char *pcVar1;
  undefined4 in_stack_00000004;
  
  pcVar1 = (char *)_System_LStrAsg(in_stack_00000004,*(undefined4 *)PTR_DAT_008fc460);
  return pcVar1;
}


