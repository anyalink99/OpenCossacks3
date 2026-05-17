// =============================================================== //
// Bucket: parser/get
// Functions: 31
// =============================================================== //
//
// Table of contents:
//   ParserGetActiveParserHandle                                  @ 006eb19c  body=9, callers=0
//   ParserGetBoolValueByIndex                                    @ 006eae04  body=68, callers=0
//   ParserGetBoolValueByIndexByHandle                            @ 006eafe4  body=66, callers=0
//   ParserGetBoolValueByKey                                      @ 006eaad4  body=40, callers=0
//   ParserGetBoolValueByKeyByHandle                              @ 006eac38  body=44, callers=0
//   ParserGetCountByHandle                                       @ 006eb028  body=39, callers=0
//   ParserGetCountByIndex                                        @ 006eb084  body=76, callers=0
//   ParserGetCountByKey                                          @ 006eb050  body=51, callers=0
//   ParserGetFilesInRoot                                         @ 006ea590  body=188, callers=0
//   ParserGetFloatValueByIndex                                   @ 006eadb4  body=80, callers=0
//   ParserGetFloatValueByIndexByHandle                           @ 006eaf94  body=78, callers=0
//   ParserGetFloatValueByKey                                     @ 006eaaa0  body=52, callers=0
//   ParserGetFloatValueByKeyByHandle                             @ 006eac00  body=56, callers=0
//   ParserGetFullKeyName                                         @ 006eb168  body=51, callers=0
//   ParserGetIndexOf                                             @ 006eb3cc  body=50, callers=0
//   ParserGetIntValueByIndex                                     @ 006ead70  body=68, callers=0
//   ParserGetIntValueByIndexByHandle                             @ 006eaf50  body=66, callers=0
//   ParserGetIntValueByKey                                       @ 006eaa78  body=40, callers=0
//   ParserGetIntValueByKeyByHandle                               @ 006eabd4  body=44, callers=0
//   ParserGetKeyIndex                                            @ 006eb104  body=99, callers=0
//   ParserGetKeyName                                             @ 006eb0d0  body=52, callers=0
//   ParserGetMaxIntNameOfKey                                     @ 006eb1a8  body=89, callers=0
//   ParserGetParent                                              @ 006eb400  body=35, callers=0
//   ParserGetValueByIndex                                        @ 006eac64  body=91, callers=0
//   ParserGetValueByIndexByHandle                                @ 006eae48  body=89, callers=0
//   ParserGetValueByKey                                          @ 006ea9a8  body=59, callers=0
//   ParserGetValueByKeyByHandle                                  @ 006eaafc  body=63, callers=0
//   ParserGetWideValueByIndex                                    @ 006eacc0  body=159, callers=0
//   ParserGetWideValueByIndexByHandle                            @ 006eaea4  body=156, callers=0
//   ParserGetWideValueByKey                                      @ 006ea9e4  body=133, callers=0
//   ParserGetWideValueByKeyByHandle                              @ 006eab3c  body=136, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006eb19c
// name:      ParserGetActiveParserHandle
// signature: DWS-native: function ParserGetActiveParserHandle: Integer
// body_size: 9
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ParserGetActiveParserHandle: Integer */

int __stdcall ParserGetActiveParserHandle(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  return *(int *)(iVar1 + 0x74);
}


// ====================================================================== //
// addr:      006eae04
// name:      ParserGetBoolValueByIndex
// signature: DWS-native: function ParserGetBoolValueByIndex(index: Integer): Boolean
// body_size: 68
// callers (0): (none)
// callees (4): FUN_0089554c, FUN_008959b0, FUN_00895d5c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ParserGetBoolValueByIndex(index: Integer): Boolean */

bool __stdcall ParserGetBoolValueByIndex(int index)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if ((*(int *)(iVar2 + 0x74) != 0) && (-1 < index)) {
    iVar2 = GetDMScriptRoot();
    iVar2 = FUN_008959b0(*(undefined4 *)(iVar2 + 0x74));
    if (index < iVar2) {
      iVar2 = GetDMScriptRoot();
      FUN_00895d5c(*(undefined4 *)(iVar2 + 0x74),index);
      uVar1 = FUN_0089554c();
      return (bool)uVar1;
    }
  }
  return false;
}


// ====================================================================== //
// addr:      006eafe4
// name:      ParserGetBoolValueByIndexByHandle
// signature: DWS-native: function ParserGetBoolValueByIndexByHandle(parser, index: Integer): Boolean
// body_size: 66
// callers (0): (none)
// callees (5): FUN_0070643c, FUN_0089554c, FUN_008959b0, FUN_00895d5c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ParserGetBoolValueByIndexByHandle(parser, index: Integer): Boolean */

bool __stdcall ParserGetBoolValueByIndexByHandle(int parser,int index)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_0070643c(uVar2,parser);
  if (((iVar3 != 0) && (-1 < index)) && (iVar3 = FUN_008959b0(parser), index < iVar3)) {
    FUN_00895d5c(parser,index);
    uVar1 = FUN_0089554c();
    return (bool)uVar1;
  }
  return false;
}


// ====================================================================== //
// addr:      006eaad4
// name:      ParserGetBoolValueByKey
// signature: DWS-native: function ParserGetBoolValueByKey(const akey: String): Boolean
// body_size: 40
// callers (0): (none)
// callees (2): FUN_008967b4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ParserGetBoolValueByKey(const akey: String): Boolean */

bool __stdcall ParserGetBoolValueByKey(char *akey)

{
  undefined1 uVar1;
  int iVar2;
  
  iVar2 = GetDMScriptRoot();
  if (*(int *)(iVar2 + 0x74) == 0) {
    uVar1 = 0;
  }
  else {
    iVar2 = GetDMScriptRoot();
    uVar1 = FUN_008967b4(*(undefined4 *)(iVar2 + 0x74),akey,0);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006eac38
// name:      ParserGetBoolValueByKeyByHandle
// signature: DWS-native: function ParserGetBoolValueByKeyByHandle(aparser: Integer; const akey: String): Boolean
// body_size: 44
// callers (0): (none)
// callees (3): FUN_0070643c, FUN_008967b4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ParserGetBoolValueByKeyByHandle(aparser: Integer; const akey: String):
   Boolean */

bool __stdcall ParserGetBoolValueByKeyByHandle(int aparser,char *akey)

{
  undefined1 uVar1;
  undefined4 uVar2;
  int iVar3;
  
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_0070643c(uVar2,aparser);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_008967b4(aparser,akey,0);
  }
  return (bool)uVar1;
}


// ====================================================================== //
// addr:      006eb028
// name:      ParserGetCountByHandle
// signature: DWS-native: function ParserGetCountByHandle(handle: Integer): Integer
// body_size: 39
// callers (0): (none)
// callees (3): FUN_0070643c, FUN_008959b0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ParserGetCountByHandle(handle: Integer): Integer */

int __stdcall ParserGetCountByHandle(int handle)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(uVar1,handle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_008959b0(handle);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006eb084
// name:      ParserGetCountByIndex
// signature: DWS-native: function ParserGetCountByIndex(index: Integer): Integer
// body_size: 76
// callers (0): (none)
// callees (3): FUN_008959b0, FUN_00895d5c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ParserGetCountByIndex(index: Integer): Integer */

int __stdcall ParserGetCountByIndex(int index)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if ((*(int *)(iVar1 + 0x74) != 0) && (-1 < index)) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_008959b0(*(undefined4 *)(iVar1 + 0x74));
    if (index < iVar1) {
      iVar1 = GetDMScriptRoot();
      iVar1 = FUN_00895d5c(*(undefined4 *)(iVar1 + 0x74),index);
      if (iVar1 == 0) {
        return 0;
      }
      iVar1 = FUN_008959b0();
      return iVar1;
    }
  }
  return 0;
}


// ====================================================================== //
// addr:      006eb050
// name:      ParserGetCountByKey
// signature: DWS-native: function ParserGetCountByKey(const akey: String): Integer
// body_size: 51
// callers (0): (none)
// callees (3): FUN_008959b0, FUN_008959f8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ParserGetCountByKey(const akey: String): Integer */

int __stdcall ParserGetCountByKey(char *akey)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x74) == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_008959f8(*(undefined4 *)(iVar1 + 0x74),akey);
    if (iVar1 == 0) {
      iVar1 = 0;
    }
    else {
      iVar1 = FUN_008959b0();
    }
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006ea590
// name:      ParserGetFilesInRoot
// signature: DWS-native: function ParserGetFilesInRoot(const aroot: String): Boolean
// body_size: 188
// callers (0): (none)
// callees (8): FUN_00404544, FUN_00404574, FUN_00405424, FUN_0040c758, FUN_0070adac, FUN_00895878, FUN_008971c4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ParserGetFilesInRoot(const aroot: String): Boolean */

bool __stdcall ParserGetFilesInRoot(char *aroot)

{
  undefined1 *puVar1;
  undefined4 uVar2;
  undefined1 uVar3;
  int iVar4;
  undefined4 uVar5;
  int iVar6;
  int iVar7;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_28;
  undefined1 *puStack_24;
  undefined1 *puStack_20;
  undefined4 local_10;
  undefined4 local_c;
  int *local_8;
  
  puStack_20 = &stack0xfffffffc;
  local_8 = (int *)0x0;
  local_c = 0;
  local_10 = 0;
  puStack_24 = &LAB_006ea64c;
  uStack_28 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_28;
  iVar4 = GetDMScriptRoot();
  if (*(int *)(iVar4 + 0x74) != 0) {
    iVar4 = GetDMScriptRoot();
    FUN_00895878(*(undefined4 *)(iVar4 + 0x74));
    local_8 = (int *)FUN_00404544(&PTR_FUN_00422a24,1);
    uVar5 = GetDMScriptRoot();
    FUN_0070adac(uVar5,aroot,local_8);
    iVar4 = (**(code **)(*local_8 + 0x14))();
    if (-1 < iVar4 + -1) {
      iVar7 = 0;
      do {
        (**(code **)(*local_8 + 0xc))(local_8,iVar7,&local_c);
        uVar2 = local_c;
        FUN_0040c758(iVar7,&local_10);
        uVar5 = local_10;
        iVar6 = GetDMScriptRoot();
        FUN_008971c4(*(undefined4 *)(iVar6 + 0x74),uVar5,uVar2);
        iVar7 = iVar7 + 1;
        iVar4 = iVar4 + -1;
      } while (iVar4 != 0);
    }
    FUN_00404574(local_8);
  }
  puVar1 = puStack_20;
  *in_FS_OFFSET = uStack_28;
  puStack_20 = &LAB_006ea653;
  puStack_24 = (undefined1 *)0x6ea64b;
  uVar3 = FUN_00405424(&local_10,2,puVar1);
  return (bool)uVar3;
}


// ====================================================================== //
// addr:      006eadb4
// name:      ParserGetFloatValueByIndex
// signature: DWS-native: function ParserGetFloatValueByIndex(index: Integer): Float
// body_size: 80
// callers (0): (none)
// callees (4): FUN_008955a0, FUN_008959b0, FUN_00895d5c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ParserGetFloatValueByIndex(index: Integer): Float */

float __stdcall ParserGetFloatValueByIndex(int index)

{
  int iVar1;
  float fVar2;
  
  iVar1 = GetDMScriptRoot();
  if ((*(int *)(iVar1 + 0x74) != 0) && (-1 < index)) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_008959b0(*(undefined4 *)(iVar1 + 0x74));
    if (index < iVar1) {
      iVar1 = GetDMScriptRoot();
      FUN_00895d5c(*(undefined4 *)(iVar1 + 0x74),index);
      fVar2 = (float)FUN_008955a0();
      return fVar2;
    }
  }
  return 0.0;
}


// ====================================================================== //
// addr:      006eaf94
// name:      ParserGetFloatValueByIndexByHandle
// signature: DWS-native: function ParserGetFloatValueByIndexByHandle(parser, index: Integer): Float
// body_size: 78
// callers (0): (none)
// callees (5): FUN_0070643c, FUN_008955a0, FUN_008959b0, FUN_00895d5c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ParserGetFloatValueByIndexByHandle(parser, index: Integer): Float */

float __stdcall ParserGetFloatValueByIndexByHandle(int parser,int index)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(uVar1,parser);
  if (((iVar2 != 0) && (-1 < index)) && (iVar2 = FUN_008959b0(parser), index < iVar2)) {
    FUN_00895d5c(parser,index);
    fVar3 = (float)FUN_008955a0();
    return fVar3;
  }
  return 0.0;
}


// ====================================================================== //
// addr:      006eaaa0
// name:      ParserGetFloatValueByKey
// signature: DWS-native: function ParserGetFloatValueByKey(const akey: String): Float
// body_size: 52
// callers (0): (none)
// callees (2): FUN_00896b1c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ParserGetFloatValueByKey(const akey: String): Float */

float __stdcall ParserGetFloatValueByKey(char *akey)

{
  int iVar1;
  float fVar2;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x74) == 0) {
    fVar2 = 0.0;
  }
  else {
    iVar1 = GetDMScriptRoot();
    fVar2 = (float)FUN_00896b1c(*(undefined4 *)(iVar1 + 0x74),akey);
  }
  return fVar2;
}


// ====================================================================== //
// addr:      006eac00
// name:      ParserGetFloatValueByKeyByHandle
// signature: DWS-native: function ParserGetFloatValueByKeyByHandle(aparser: Integer; const akey: String): Float
// body_size: 56
// callers (0): (none)
// callees (3): FUN_0070643c, FUN_00896b1c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ParserGetFloatValueByKeyByHandle(aparser: Integer; const akey: String):
   Float */

float __stdcall ParserGetFloatValueByKeyByHandle(int aparser,char *akey)

{
  undefined4 uVar1;
  int iVar2;
  float fVar3;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(uVar1,aparser);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = (float)FUN_00896b1c(aparser,akey);
  }
  return fVar3;
}


// ====================================================================== //
// addr:      006eb168
// name:      ParserGetFullKeyName
// signature: DWS-native: function ParserGetFullKeyName(aparser: Integer): String
// body_size: 51
// callers (0): (none)
// callees (4): FUN_00405400, FUN_0070643c, FUN_00895d70, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ParserGetFullKeyName(aparser: Integer): String */

char * __stdcall ParserGetFullKeyName(int aparser)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(aparser);
  }
  else {
    pcVar3 = (char *)FUN_00895d70(in_stack_00000008,aparser);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006eb3cc
// name:      ParserGetIndexOf
// signature: DWS-native: function ParserGetIndexOf(aparser: Integer): Integer
// body_size: 50
// callers (0): (none)
// callees (3): FUN_0070643c, FUN_00898470, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ParserGetIndexOf(aparser: Integer): Integer */

int __stdcall ParserGetIndexOf(int aparser)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(uVar1,aparser);
  if ((iVar2 == 0) || (*(int *)(aparser + 4) == 0)) {
    iVar2 = -1;
  }
  else {
    iVar2 = FUN_00898470(*(undefined4 *)(aparser + 4),aparser);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006ead70
// name:      ParserGetIntValueByIndex
// signature: DWS-native: function ParserGetIntValueByIndex(index: Integer): Integer
// body_size: 68
// callers (0): (none)
// callees (4): FUN_00895594, FUN_008959b0, FUN_00895d5c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ParserGetIntValueByIndex(index: Integer): Integer */

int __stdcall ParserGetIntValueByIndex(int index)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if ((*(int *)(iVar1 + 0x74) != 0) && (-1 < index)) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_008959b0(*(undefined4 *)(iVar1 + 0x74));
    if (index < iVar1) {
      iVar1 = GetDMScriptRoot();
      FUN_00895d5c(*(undefined4 *)(iVar1 + 0x74),index);
      iVar1 = FUN_00895594();
      return iVar1;
    }
  }
  return 0;
}


// ====================================================================== //
// addr:      006eaf50
// name:      ParserGetIntValueByIndexByHandle
// signature: DWS-native: function ParserGetIntValueByIndexByHandle(parser, index: Integer): Integer
// body_size: 66
// callers (0): (none)
// callees (5): FUN_0070643c, FUN_00895594, FUN_008959b0, FUN_00895d5c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ParserGetIntValueByIndexByHandle(parser, index: Integer): Integer */

int __stdcall ParserGetIntValueByIndexByHandle(int parser,int index)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(uVar1,parser);
  if (((iVar2 != 0) && (-1 < index)) && (iVar2 = FUN_008959b0(parser), index < iVar2)) {
    FUN_00895d5c(parser,index);
    iVar2 = FUN_00895594();
    return iVar2;
  }
  return 0;
}


// ====================================================================== //
// addr:      006eaa78
// name:      ParserGetIntValueByKey
// signature: DWS-native: function ParserGetIntValueByKey(const akey: String): Integer
// body_size: 40
// callers (0): (none)
// callees (2): FUN_00896a8c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ParserGetIntValueByKey(const akey: String): Integer */

int __stdcall ParserGetIntValueByKey(char *akey)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x74) == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_00896a8c(*(undefined4 *)(iVar1 + 0x74),akey,0);
  }
  return iVar1;
}


// ====================================================================== //
// addr:      006eabd4
// name:      ParserGetIntValueByKeyByHandle
// signature: DWS-native: function ParserGetIntValueByKeyByHandle(aparser: Integer; const akey: String): Integer
// body_size: 44
// callers (0): (none)
// callees (3): FUN_0070643c, FUN_00896a8c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ParserGetIntValueByKeyByHandle(aparser: Integer; const akey: String):
   Integer */

int __stdcall ParserGetIntValueByKeyByHandle(int aparser,char *akey)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(uVar1,aparser);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_00896a8c(aparser,akey,0);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006eb104
// name:      ParserGetKeyIndex
// signature: DWS-native: function ParserGetKeyIndex(aparser: Integer; aIndex: Integer): String
// body_size: 99
// callers (0): (none)
// callees (6): FUN_00405400, FUN_00405454, FUN_0070643c, FUN_008959b0, FUN_00895d5c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ParserGetKeyIndex(aparser: Integer; aIndex: Integer): String */

char * __stdcall ParserGetKeyIndex(int aparser,int aIndex)

{
  undefined4 uVar1;
  int iVar2;
  uint uVar3;
  char *pcVar4;
  uint in_stack_0000000c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(uVar1,aIndex);
  if (iVar2 == 0) {
LAB_006eb159:
    pcVar4 = (char *)FUN_00405400(aparser);
  }
  else {
    uVar3 = FUN_008959b0(aIndex);
    if ((int)uVar3 < 0) {
      if ((int)uVar3 >> 0x1f < 1) goto LAB_006eb159;
    }
    else if (uVar3 <= in_stack_0000000c) goto LAB_006eb159;
    iVar2 = FUN_00895d5c(aIndex,in_stack_0000000c);
    pcVar4 = (char *)FUN_00405454(aparser,*(undefined4 *)(iVar2 + 0x14));
  }
  return pcVar4;
}


// ====================================================================== //
// addr:      006eb0d0
// name:      ParserGetKeyName
// signature: DWS-native: function ParserGetKeyName(aparser: Integer): String
// body_size: 52
// callers (0): (none)
// callees (4): FUN_00405400, FUN_00405454, FUN_0070643c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ParserGetKeyName(aparser: Integer): String */

char * __stdcall ParserGetKeyName(int aparser)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  int in_stack_00000008;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(uVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405400(aparser);
  }
  else {
    pcVar3 = (char *)FUN_00405454(aparser,*(undefined4 *)(in_stack_00000008 + 0x14));
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006eb1a8
// name:      ParserGetMaxIntNameOfKey
// signature: DWS-native: function ParserGetMaxIntNameOfKey(aparser: Integer): Integer
// body_size: 89
// callers (0): (none)
// callees (6): FUN_0040c9b4, FUN_0043a1f4, FUN_0070643c, FUN_008959b0, FUN_00895d5c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ParserGetMaxIntNameOfKey(aparser: Integer): Integer */

int __stdcall ParserGetMaxIntNameOfKey(int aparser)

{
  undefined4 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  
  iVar4 = -1;
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(uVar1,aparser);
  if (iVar2 != 0) {
    iVar2 = FUN_008959b0(aparser);
    iVar2 = iVar2 + -1;
    if (-1 < iVar2) {
      do {
        iVar3 = FUN_00895d5c(aparser,iVar2);
        uVar1 = FUN_0040c9b4(*(undefined4 *)(iVar3 + 0x14),0xffffffff);
        iVar4 = FUN_0043a1f4(iVar4,uVar1);
        iVar2 = iVar2 + -1;
      } while (iVar2 != -1);
    }
  }
  return iVar4;
}


// ====================================================================== //
// addr:      006eb400
// name:      ParserGetParent
// signature: DWS-native: function ParserGetParent(aparser: Integer): Integer
// body_size: 35
// callers (0): (none)
// callees (2): FUN_0070643c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ParserGetParent(aparser: Integer): Integer */

int __stdcall ParserGetParent(int aparser)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(uVar1,aparser);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(aparser + 4);
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006eac64
// name:      ParserGetValueByIndex
// signature: DWS-native: function ParserGetValueByIndex(index: Integer): String
// body_size: 91
// callers (0): (none)
// callees (4): FUN_00405454, FUN_008959b0, FUN_00895d5c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ParserGetValueByIndex(index: Integer): String */

char * __stdcall ParserGetValueByIndex(int index)

{
  int iVar1;
  char *pcVar2;
  int in_stack_00000008;
  
  iVar1 = GetDMScriptRoot();
  if ((*(int *)(iVar1 + 0x74) != 0) && (-1 < in_stack_00000008)) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_008959b0(*(undefined4 *)(iVar1 + 0x74));
    if (in_stack_00000008 < iVar1) {
      iVar1 = GetDMScriptRoot();
      iVar1 = FUN_00895d5c(*(undefined4 *)(iVar1 + 0x74),in_stack_00000008);
      pcVar2 = (char *)FUN_00405454(index,*(undefined4 *)(iVar1 + 0x10));
      return pcVar2;
    }
  }
  pcVar2 = (char *)FUN_00405454(index,*(undefined4 *)PTR_DAT_008fc930);
  return pcVar2;
}


// ====================================================================== //
// addr:      006eae48
// name:      ParserGetValueByIndexByHandle
// signature: DWS-native: function ParserGetValueByIndexByHandle(parser, index: Integer): String
// body_size: 89
// callers (0): (none)
// callees (5): FUN_00405454, FUN_0070643c, FUN_008959b0, FUN_00895d5c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ParserGetValueByIndexByHandle(parser, index: Integer): String */

char * __stdcall ParserGetValueByIndexByHandle(int parser,int index)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  int in_stack_0000000c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(uVar1,index);
  if (((iVar2 != 0) && (-1 < in_stack_0000000c)) &&
     (iVar2 = FUN_008959b0(index), in_stack_0000000c < iVar2)) {
    iVar2 = FUN_00895d5c(index,in_stack_0000000c);
    pcVar3 = (char *)FUN_00405454(parser,*(undefined4 *)(iVar2 + 0x10));
    return pcVar3;
  }
  pcVar3 = (char *)FUN_00405454(parser,*(undefined4 *)PTR_DAT_008fc930);
  return pcVar3;
}


// ====================================================================== //
// addr:      006ea9a8
// name:      ParserGetValueByKey
// signature: DWS-native: function ParserGetValueByKey(const akey: String): String
// body_size: 59
// callers (0): (none)
// callees (3): FUN_00405454, FUN_00896bac, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ParserGetValueByKey(const akey: String): String */

char * __stdcall ParserGetValueByKey(char *akey)

{
  int iVar1;
  char *pcVar2;
  undefined4 in_stack_00000008;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x74) == 0) {
    pcVar2 = (char *)FUN_00405454(akey,*(undefined4 *)PTR_DAT_008fc930);
  }
  else {
    iVar1 = GetDMScriptRoot();
    pcVar2 = (char *)FUN_00896bac(*(undefined4 *)(iVar1 + 0x74),in_stack_00000008,0,akey);
  }
  return pcVar2;
}


// ====================================================================== //
// addr:      006eaafc
// name:      ParserGetValueByKeyByHandle
// signature: DWS-native: function ParserGetValueByKeyByHandle(aparser: Integer; const akey: String): String
// body_size: 63
// callers (0): (none)
// callees (4): FUN_00405454, FUN_0070643c, FUN_00896bac, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function ParserGetValueByKeyByHandle(aparser: Integer; const akey: String): String */

char * __stdcall ParserGetValueByKeyByHandle(int aparser,char *akey)

{
  undefined4 uVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_0000000c;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(uVar1,akey);
  if (iVar2 == 0) {
    pcVar3 = (char *)FUN_00405454(aparser,*(undefined4 *)PTR_DAT_008fc930);
  }
  else {
    pcVar3 = (char *)FUN_00896bac(akey,in_stack_0000000c,0,aparser);
  }
  return pcVar3;
}


// ====================================================================== //
// addr:      006eacc0
// name:      ParserGetWideValueByIndex
// signature: DWS-native: procedure ParserGetWideValueByIndex(index: Integer; avaluearg: Integer)
// body_size: 159
// callers (0): (none)
// callees (7): FUN_00405b48, FUN_00405b84, FUN_004a6e54, FUN_008955ec, FUN_008959b0, FUN_00895d5c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ParserGetWideValueByIndex(index: Integer; avaluearg: Integer) */

void __stdcall ParserGetWideValueByIndex(int index,int avaluearg)

{
  undefined1 *puVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  puStack_18 = &LAB_006ead5f;
  uStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_1c;
  iVar2 = FUN_004a6e54(avaluearg,0,0xff);
  iVar3 = GetDMScriptRoot();
  if ((*(int *)(iVar3 + 0x74) != 0) && (-1 < index)) {
    iVar3 = GetDMScriptRoot();
    iVar3 = FUN_008959b0(*(undefined4 *)(iVar3 + 0x74));
    if (index < iVar3) {
      iVar3 = GetDMScriptRoot();
      uVar4 = FUN_00895d5c(*(undefined4 *)(iVar3 + 0x74),index);
      FUN_008955ec(uVar4,&local_8);
      FUN_00405b84(PTR_DAT_008fc6d8 + iVar2 * 4,local_8);
      goto LAB_006ead49;
    }
  }
  FUN_00405b84(PTR_DAT_008fc6d8 + iVar2 * 4,*(undefined4 *)PTR_DAT_008fbee4);
LAB_006ead49:
  puVar1 = puStack_14;
  *in_FS_OFFSET = uStack_1c;
  puStack_14 = &LAB_006ead66;
  puStack_18 = (undefined1 *)0x6ead5e;
  FUN_00405b48(&local_8,uStack_1c,puVar1);
  return;
}


// ====================================================================== //
// addr:      006eaea4
// name:      ParserGetWideValueByIndexByHandle
// signature: DWS-native: procedure ParserGetWideValueByIndexByHandle(parser, index: Integer; ValueArg: Integer)
// body_size: 156
// callers (0): (none)
// callees (8): FUN_00405b48, FUN_00405b84, FUN_004a6e54, FUN_0070643c, FUN_008955ec, FUN_008959b0, FUN_00895d5c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ParserGetWideValueByIndexByHandle(parser, index: Integer; ValueArg:
   Integer) */

void __stdcall ParserGetWideValueByIndexByHandle(int parser,int index,int ValueArg)

{
  undefined1 *puVar1;
  int iVar2;
  undefined4 uVar3;
  int iVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_20;
  undefined1 *puStack_1c;
  undefined1 *puStack_18;
  undefined4 local_8;
  
  puStack_18 = &stack0xfffffffc;
  local_8 = 0;
  puStack_1c = &LAB_006eaf40;
  uStack_20 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_20;
  iVar2 = FUN_004a6e54(ValueArg,0,0xff);
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_0070643c(uVar3,parser);
  if ((iVar4 != 0) && (-1 < index)) {
    iVar4 = FUN_008959b0(parser);
    if (index < iVar4) {
      uVar3 = FUN_00895d5c(parser,index);
      FUN_008955ec(uVar3,&local_8);
      FUN_00405b84(PTR_DAT_008fc6d8 + iVar2 * 4,local_8);
      goto LAB_006eaf2a;
    }
  }
  FUN_00405b84(PTR_DAT_008fc6d8 + iVar2 * 4,*(undefined4 *)PTR_DAT_008fbee4);
LAB_006eaf2a:
  puVar1 = puStack_18;
  *in_FS_OFFSET = uStack_20;
  puStack_18 = &LAB_006eaf47;
  puStack_1c = (undefined1 *)0x6eaf3f;
  FUN_00405b48(&local_8,uStack_20,puVar1);
  return;
}


// ====================================================================== //
// addr:      006ea9e4
// name:      ParserGetWideValueByKey
// signature: DWS-native: procedure ParserGetWideValueByKey(const akey: String; avaluearg: Integer)
// body_size: 133
// callers (0): (none)
// callees (5): FUN_00405b48, FUN_00405b84, FUN_004a6e54, FUN_00896c48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ParserGetWideValueByKey(const akey: String; avaluearg: Integer) */

void __stdcall ParserGetWideValueByKey(char *akey,int avaluearg)

{
  undefined1 *puVar1;
  int iVar2;
  int iVar3;
  int *in_FS_OFFSET;
  undefined4 *puStack_1c;
  int iStack_18;
  undefined1 *puStack_14;
  undefined1 *puStack_10;
  undefined4 local_8;
  
  puStack_10 = &stack0xfffffffc;
  local_8 = 0;
  puStack_14 = &LAB_006eaa69;
  iStack_18 = *in_FS_OFFSET;
  *in_FS_OFFSET = (int)&iStack_18;
  iVar2 = FUN_004a6e54(avaluearg,0,0xff);
  iVar3 = GetDMScriptRoot();
  if (*(int *)(iVar3 + 0x74) == 0) {
    puStack_1c = (undefined4 *)0x6eaa53;
    FUN_00405b84(PTR_DAT_008fc6d8 + iVar2 * 4,*(undefined4 *)PTR_DAT_008fbee4);
  }
  else {
    puStack_1c = &local_8;
    iVar3 = GetDMScriptRoot();
    FUN_00896c48(*(undefined4 *)(iVar3 + 0x74),akey,0);
    FUN_00405b84(PTR_DAT_008fc6d8 + iVar2 * 4,local_8);
  }
  puVar1 = puStack_14;
  *in_FS_OFFSET = (int)puStack_1c;
  puStack_14 = &LAB_006eaa70;
  iStack_18 = 0x6eaa68;
  FUN_00405b48(&local_8,puStack_1c,puVar1);
  return;
}


// ====================================================================== //
// addr:      006eab3c
// name:      ParserGetWideValueByKeyByHandle
// signature: DWS-native: procedure ParserGetWideValueByKeyByHandle(aparser: Integer; const akey: String; avaluearg: Integer)
// body_size: 136
// callers (0): (none)
// callees (6): FUN_00405b48, FUN_00405b84, FUN_004a6e54, FUN_0070643c, FUN_00896c48, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ParserGetWideValueByKeyByHandle(aparser: Integer; const akey: String;
   avaluearg: Integer) */

void __stdcall ParserGetWideValueByKeyByHandle(int aparser,char *akey,int avaluearg)

{
  undefined1 *puVar1;
  int iVar2;
  undefined4 uVar3;
  int iVar4;
  int *in_FS_OFFSET;
  undefined4 *puStack_20;
  int iStack_1c;
  undefined1 *puStack_18;
  undefined1 *puStack_14;
  undefined4 local_8;
  
  puStack_14 = &stack0xfffffffc;
  local_8 = 0;
  puStack_18 = &LAB_006eabc4;
  iStack_1c = *in_FS_OFFSET;
  *in_FS_OFFSET = (int)&iStack_1c;
  iVar2 = FUN_004a6e54(avaluearg,0,0xff);
  uVar3 = GetDMScriptRoot();
  iVar4 = FUN_0070643c(uVar3,aparser);
  if (iVar4 == 0) {
    puStack_20 = (undefined4 *)0x6eabae;
    FUN_00405b84(PTR_DAT_008fc6d8 + iVar2 * 4,*(undefined4 *)PTR_DAT_008fbee4);
  }
  else {
    puStack_20 = &local_8;
    FUN_00896c48(aparser,akey,0);
    FUN_00405b84(PTR_DAT_008fc6d8 + iVar2 * 4,local_8);
  }
  puVar1 = puStack_18;
  *in_FS_OFFSET = (int)puStack_20;
  puStack_18 = &LAB_006eabcb;
  iStack_1c = 0x6eabc3;
  FUN_00405b48(&local_8,puStack_20,puVar1);
  return;
}


