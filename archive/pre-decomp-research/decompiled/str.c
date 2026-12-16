// =============================================================== //
// Bucket: str
// Functions: 11
// =============================================================== //
//
// Table of contents:
//   StrExists                                                    @ 0060df88  body=89, c=0/3
//   StrLength                                                    @ 0060e034  body=15, c=0/1
//   StrPos                                                       @ 0060deb4  body=86, c=0/3
//   StrPosEx                                                     @ 0060df1c  body=89, c=0/3
//   StrReplace                                                   @ 0060e010  body=31, c=0/1
//   StrToBool                                                    @ 0060e198  body=17, c=0/1
//   StrToFloat                                                   @ 0060e1ac  body=30, c=0/1
//   StrToInt                                                     @ 0060e184  body=17, c=0/1
//   StrToLowerCase                                               @ 0060e058  body=18, c=0/1
//   StrToUpperCase                                               @ 0060e044  body=18, c=0/1
//   StrTrim                                                      @ 0060e06c  body=18, c=0/1
//
// =============================================================== //

// --- StrExists  @0060df88  body=89  c=0/3 ---
//   callees: FUN_00405a04, FUN_0040bd3c, _System_LStrArrayClr


/* DWS-native: function StrExists(const source: String; const substr: String): Boolean */

bool __stdcall StrExists(char *source,char *substr)

{
  undefined4 uVar1;
  char **array_ptr;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  char *local_c;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  local_c = (char *)0x0;
  puStack_18 = &LAB_0060dfe1;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  FUN_0040bd3c(source,&local_8);
  uVar1 = local_8;
  FUN_0040bd3c(substr,&local_c);
  FUN_00405a04(local_c,uVar1);
  *in_FS_OFFSET = uStack_1c;
  puStack_14 = &LAB_0060dfe8;
  array_ptr = &local_c;
  puStack_18 = (undefined1 *)0x60dfe0;
  _System_LStrArrayClr(array_ptr,2);
  return SUB41(array_ptr,0);
}


// --- StrLength  @0060e034  body=15  c=0/1 ---
//   callees: _System_LStrLen


/* DWS-native: function StrLength(const str: String): Integer */

int __stdcall StrLength(char *str)

{
  int iVar1;
  
  iVar1 = _System_LStrLen(str);
  return iVar1;
}


// --- StrPos  @0060deb4  body=86  c=0/3 ---
//   callees: FUN_00405a04, FUN_0040bd3c, _System_LStrArrayClr


/* DWS-native: function StrPos(const substr: String; const source: String): Integer */

int __stdcall StrPos(char *substr,char *source)

{
  undefined4 uVar1;
  char **array_ptr;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  char *local_c;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  local_c = (char *)0x0;
  puStack_18 = &LAB_0060df0a;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  FUN_0040bd3c(source,&local_8);
  uVar1 = local_8;
  FUN_0040bd3c(substr,&local_c);
  FUN_00405a04(local_c,uVar1);
  *in_FS_OFFSET = uStack_1c;
  puStack_14 = &LAB_0060df11;
  array_ptr = &local_c;
  puStack_18 = (undefined1 *)0x60df09;
  _System_LStrArrayClr(array_ptr,2);
  return (int)array_ptr;
}


// --- StrPosEx  @0060df1c  body=89  c=0/3 ---
//   callees: FUN_0040bd3c, FUN_00414a6c, _System_LStrArrayClr


/* DWS-native: function StrPosEx(const substr: String; const source: String; posfrom: Integer):
   Integer */

int __stdcall StrPosEx(char *substr,char *source,int posfrom)

{
  undefined4 uVar1;
  char **array_ptr;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  char *local_c;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  local_c = (char *)0x0;
  puStack_18 = &LAB_0060df75;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  FUN_0040bd3c(source,&local_8);
  uVar1 = local_8;
  FUN_0040bd3c(substr,&local_c);
  FUN_00414a6c(local_c,uVar1,posfrom);
  *in_FS_OFFSET = uStack_1c;
  puStack_14 = &LAB_0060df7c;
  array_ptr = &local_c;
  puStack_18 = (undefined1 *)0x60df74;
  _System_LStrArrayClr(array_ptr,2);
  return (int)array_ptr;
}


// --- StrReplace  @0060e010  body=31  c=0/1 ---
//   callees: FUN_00412404


/* DWS-native: function StrReplace(const instr, whatstr, tostr: String): String */

char * __stdcall StrReplace(char *instr,char *whatstr,char *tostr)

{
  char *pcVar1;
  undefined4 in_stack_00000010;
  
  pcVar1 = (char *)FUN_00412404(whatstr,tostr,in_stack_00000010,instr,3);
  return pcVar1;
}


// --- StrToBool  @0060e198  body=17  c=0/1 ---
//   callees: FUN_0040cb04


/* DWS-native: function StrToBool(const val: String): Boolean */

bool __stdcall StrToBool(char *val)

{
  undefined1 uVar1;
  
  uVar1 = FUN_0040cb04(val,0);
  return (bool)uVar1;
}


// --- StrToFloat  @0060e1ac  body=30  c=0/1 ---
//   callees: FUN_0089a5d4


/* DWS-native: function StrToFloat(const val: String): Float */

float __stdcall StrToFloat(char *val)

{
  float fVar1;
  undefined4 in_ECX;
  undefined4 in_EDX;
  
  fVar1 = (float)FUN_0089a5d4(val,in_EDX,in_ECX,0,0,0);
  return fVar1;
}


// --- StrToInt  @0060e184  body=17  c=0/1 ---
//   callees: FUN_0040c9b4


/* DWS-native: function StrToInt(const val: String): Integer */

int __stdcall StrToInt(char *val)

{
  int iVar1;
  
  iVar1 = FUN_0040c9b4(val,0);
  return iVar1;
}


// --- StrToLowerCase  @0060e058  body=18  c=0/1 ---
//   callees: FUN_0040bd3c


/* DWS-native: function StrToLowerCase(const str: String): String */

char * __stdcall StrToLowerCase(char *str)

{
  char *pcVar1;
  undefined4 in_stack_00000008;
  
  pcVar1 = (char *)FUN_0040bd3c(in_stack_00000008,str);
  return pcVar1;
}


// --- StrToUpperCase  @0060e044  body=18  c=0/1 ---
//   callees: FUN_0040bcec


/* DWS-native: function StrToUpperCase(const str: String): String */

char * __stdcall StrToUpperCase(char *str)

{
  char *pcVar1;
  undefined4 in_stack_00000008;
  
  pcVar1 = (char *)FUN_0040bcec(in_stack_00000008,str);
  return pcVar1;
}


// --- StrTrim  @0060e06c  body=18  c=0/1 ---
//   callees: FUN_0040c138


/* DWS-native: function StrTrim(const str: String): String */

char * __stdcall StrTrim(char *str)

{
  char *pcVar1;
  undefined4 in_stack_00000008;
  
  pcVar1 = (char *)FUN_0040c138(in_stack_00000008,str);
  return pcVar1;
}


