// =============================================================== //
// Bucket: str
// Functions: 11
// =============================================================== //
//
// Table of contents:
//   StrExists                                                    @ 0060df88  body=89, callers=0
//   StrLength                                                    @ 0060e034  body=15, callers=0
//   StrPos                                                       @ 0060deb4  body=86, callers=0
//   StrPosEx                                                     @ 0060df1c  body=89, callers=0
//   StrReplace                                                   @ 0060e010  body=31, callers=0
//   StrToBool                                                    @ 0060e198  body=17, callers=0
//   StrToFloat                                                   @ 0060e1ac  body=30, callers=0
//   StrToInt                                                     @ 0060e184  body=17, callers=0
//   StrToLowerCase                                               @ 0060e058  body=18, callers=0
//   StrToUpperCase                                               @ 0060e044  body=18, callers=0
//   StrTrim                                                      @ 0060e06c  body=18, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      0060df88
// name:      StrExists
// signature: DWS-native: function StrExists(const source: String; const substr: String): Boolean
// body_size: 89
// callers (0): (none)
// callees (3): FUN_00405424, FUN_00405a04, FUN_0040bd3c
// ====================================================================== //


/* DWS-native: function StrExists(const source: String; const substr: String): Boolean */

bool __stdcall StrExists(char *source,char *substr)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  undefined1 uVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  puStack_18 = &LAB_0060dfe1;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  FUN_0040bd3c(source,&local_8);
  uVar2 = local_8;
  FUN_0040bd3c(substr,&local_c);
  FUN_00405a04(local_c,uVar2);
  puVar1 = puStack_14;
  *in_FS_OFFSET = uStack_1c;
  puStack_14 = &LAB_0060dfe8;
  puStack_18 = (undefined1 *)0x60dfe0;
  uVar3 = FUN_00405424(&local_c,2,puVar1);
  return (bool)uVar3;
}


// ====================================================================== //
// addr:      0060e034
// name:      StrLength
// signature: DWS-native: function StrLength(const str: String): Integer
// body_size: 15
// callers (0): (none)
// callees (1): FUN_004056c0
// ====================================================================== //


/* DWS-native: function StrLength(const str: String): Integer */

int __stdcall StrLength(char *str)

{
  int iVar1;
  
  iVar1 = FUN_004056c0(str);
  return iVar1;
}


// ====================================================================== //
// addr:      0060deb4
// name:      StrPos
// signature: DWS-native: function StrPos(const substr: String; const source: String): Integer
// body_size: 86
// callers (0): (none)
// callees (3): FUN_00405424, FUN_00405a04, FUN_0040bd3c
// ====================================================================== //


/* DWS-native: function StrPos(const substr: String; const source: String): Integer */

int __stdcall StrPos(char *substr,char *source)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  puStack_18 = &LAB_0060df0a;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  FUN_0040bd3c(source,&local_8);
  uVar2 = local_8;
  FUN_0040bd3c(substr,&local_c);
  FUN_00405a04(local_c,uVar2);
  puVar1 = puStack_14;
  *in_FS_OFFSET = uStack_1c;
  puStack_14 = &LAB_0060df11;
  puStack_18 = (undefined1 *)0x60df09;
  iVar3 = FUN_00405424(&local_c,2,puVar1);
  return iVar3;
}


// ====================================================================== //
// addr:      0060df1c
// name:      StrPosEx
// signature: DWS-native: function StrPosEx(const substr: String; const source: String; posfrom: Integer): Integer
// body_size: 89
// callers (0): (none)
// callees (3): FUN_00405424, FUN_0040bd3c, FUN_00414a6c
// ====================================================================== //


/* DWS-native: function StrPosEx(const substr: String; const source: String; posfrom: Integer):
   Integer */

int __stdcall StrPosEx(char *substr,char *source,int posfrom)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  int iVar3;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  local_c = 0;
  puStack_18 = &LAB_0060df75;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  FUN_0040bd3c(source,&local_8);
  uVar2 = local_8;
  FUN_0040bd3c(substr,&local_c);
  FUN_00414a6c(local_c,uVar2,posfrom);
  puVar1 = puStack_14;
  *in_FS_OFFSET = uStack_1c;
  puStack_14 = &LAB_0060df7c;
  puStack_18 = (undefined1 *)0x60df74;
  iVar3 = FUN_00405424(&local_c,2,puVar1);
  return iVar3;
}


// ====================================================================== //
// addr:      0060e010
// name:      StrReplace
// signature: DWS-native: function StrReplace(const instr, whatstr, tostr: String): String
// body_size: 31
// callers (0): (none)
// callees (1): FUN_00412404
// ====================================================================== //


/* DWS-native: function StrReplace(const instr, whatstr, tostr: String): String */

char * __stdcall StrReplace(char *instr,char *whatstr,char *tostr)

{
  char *pcVar1;
  undefined4 in_stack_00000010;
  
  pcVar1 = (char *)FUN_00412404(whatstr,tostr,in_stack_00000010,instr,3);
  return pcVar1;
}


// ====================================================================== //
// addr:      0060e198
// name:      StrToBool
// signature: DWS-native: function StrToBool(const val: String): Boolean
// body_size: 17
// callers (0): (none)
// callees (1): FUN_0040cb04
// ====================================================================== //


/* DWS-native: function StrToBool(const val: String): Boolean */

bool __stdcall StrToBool(char *val)

{
  undefined1 uVar1;
  
  uVar1 = FUN_0040cb04(val,0);
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      0060e1ac
// name:      StrToFloat
// signature: DWS-native: function StrToFloat(const val: String): Float
// body_size: 30
// callers (0): (none)
// callees (1): FUN_0089a5d4
// ====================================================================== //


/* DWS-native: function StrToFloat(const val: String): Float */

float __stdcall StrToFloat(char *val)

{
  float fVar1;
  undefined4 in_ECX;
  undefined4 in_EDX;
  
  fVar1 = (float)FUN_0089a5d4(val,in_EDX,in_ECX,0,0,0);
  return fVar1;
}


// ====================================================================== //
// addr:      0060e184
// name:      StrToInt
// signature: DWS-native: function StrToInt(const val: String): Integer
// body_size: 17
// callers (0): (none)
// callees (1): FUN_0040c9b4
// ====================================================================== //


/* DWS-native: function StrToInt(const val: String): Integer */

int __stdcall StrToInt(char *val)

{
  int iVar1;
  
  iVar1 = FUN_0040c9b4(val,0);
  return iVar1;
}


// ====================================================================== //
// addr:      0060e058
// name:      StrToLowerCase
// signature: DWS-native: function StrToLowerCase(const str: String): String
// body_size: 18
// callers (0): (none)
// callees (1): FUN_0040bd3c
// ====================================================================== //


/* DWS-native: function StrToLowerCase(const str: String): String */

char * __stdcall StrToLowerCase(char *str)

{
  char *pcVar1;
  undefined4 in_stack_00000008;
  
  pcVar1 = (char *)FUN_0040bd3c(in_stack_00000008,str);
  return pcVar1;
}


// ====================================================================== //
// addr:      0060e044
// name:      StrToUpperCase
// signature: DWS-native: function StrToUpperCase(const str: String): String
// body_size: 18
// callers (0): (none)
// callees (1): FUN_0040bcec
// ====================================================================== //


/* DWS-native: function StrToUpperCase(const str: String): String */

char * __stdcall StrToUpperCase(char *str)

{
  char *pcVar1;
  undefined4 in_stack_00000008;
  
  pcVar1 = (char *)FUN_0040bcec(in_stack_00000008,str);
  return pcVar1;
}


// ====================================================================== //
// addr:      0060e06c
// name:      StrTrim
// signature: DWS-native: function StrTrim(const str: String): String
// body_size: 18
// callers (0): (none)
// callees (1): FUN_0040c138
// ====================================================================== //


/* DWS-native: function StrTrim(const str: String): String */

char * __stdcall StrTrim(char *str)

{
  char *pcVar1;
  undefined4 in_stack_00000008;
  
  pcVar1 = (char *)FUN_0040c138(in_stack_00000008,str);
  return pcVar1;
}


