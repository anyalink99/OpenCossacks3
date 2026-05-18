// =============================================================== //
// Bucket: parser/get
// Functions: 31
// =============================================================== //
//
// Table of contents:
//   ParserGetActiveParserHandle                                  @ 006eb19c  body=9, c=0/1
//   ParserGetBoolValueByIndex                                    @ 006eae04  body=68, c=0/4
//   ParserGetBoolValueByIndexByHandle                            @ 006eafe4  body=66, c=0/5
//   ParserGetBoolValueByKey                                      @ 006eaad4  body=40, c=0/2
//   ParserGetBoolValueByKeyByHandle                              @ 006eac38  body=44, c=0/3
//   ParserGetCountByHandle                                       @ 006eb028  body=39, c=0/3
//   ParserGetCountByIndex                                        @ 006eb084  body=76, c=0/3
//   ParserGetCountByKey                                          @ 006eb050  body=51, c=0/3
//   ParserGetFilesInRoot                                         @ 006ea590  body=188, c=0/8
//   ParserGetFloatValueByIndex                                   @ 006eadb4  body=80, c=0/4
//   ParserGetFloatValueByIndexByHandle                           @ 006eaf94  body=78, c=0/5
//   ParserGetFloatValueByKey                                     @ 006eaaa0  body=52, c=0/2
//   ParserGetFloatValueByKeyByHandle                             @ 006eac00  body=56, c=0/3
//   ParserGetFullKeyName                                         @ 006eb168  body=51, c=0/4
//   ParserGetIndexOf                                             @ 006eb3cc  body=50, c=0/3
//   ParserGetIntValueByIndex                                     @ 006ead70  body=68, c=0/4
//   ParserGetIntValueByIndexByHandle                             @ 006eaf50  body=66, c=0/5
//   ParserGetIntValueByKey                                       @ 006eaa78  body=40, c=0/2
//   ParserGetIntValueByKeyByHandle                               @ 006eabd4  body=44, c=0/3
//   ParserGetKeyIndex                                            @ 006eb104  body=99, c=0/6
//   ParserGetKeyName                                             @ 006eb0d0  body=52, c=0/4
//   ParserGetMaxIntNameOfKey                                     @ 006eb1a8  body=89, c=0/6
//   ParserGetParent                                              @ 006eb400  body=35, c=0/2
//   ParserGetValueByIndex                                        @ 006eac64  body=91, c=0/4
//   ParserGetValueByIndexByHandle                                @ 006eae48  body=89, c=0/5
//   ParserGetValueByKey                                          @ 006ea9a8  body=59, c=0/3
//   ParserGetValueByKeyByHandle                                  @ 006eaafc  body=63, c=0/4
//   ParserGetWideValueByIndex                                    @ 006eacc0  body=159, c=0/7
//   ParserGetWideValueByIndexByHandle                            @ 006eaea4  body=156, c=0/8
//   ParserGetWideValueByKey                                      @ 006ea9e4  body=133, c=0/5
//   ParserGetWideValueByKeyByHandle                              @ 006eab3c  body=136, c=0/6
//
// =============================================================== //

// --- ParserGetActiveParserHandle  @006eb19c  body=9  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: function ParserGetActiveParserHandle: Integer */

int __stdcall ParserGetActiveParserHandle(void)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  return *(int *)&pDVar1->field_0x74;
}


// --- ParserGetBoolValueByIndex  @006eae04  body=68  c=0/4 ---
//   callees: FUN_0089554c, GetDMScriptRoot, _ParserCollection_Count, _ParserCollection_GetItem


/* DWS-native: function ParserGetBoolValueByIndex(index: Integer): Boolean */

bool __stdcall ParserGetBoolValueByIndex(int index)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  if ((*(int *)&pDVar2->field_0x74 != 0) && (-1 < index)) {
    pDVar2 = GetDMScriptRoot();
    iVar3 = _ParserCollection_Count(*(undefined4 *)&pDVar2->field_0x74);
    if (index < iVar3) {
      pDVar2 = GetDMScriptRoot();
      _ParserCollection_GetItem(*(undefined4 *)&pDVar2->field_0x74,index);
      uVar1 = FUN_0089554c();
      return (bool)uVar1;
    }
  }
  return false;
}


// --- ParserGetBoolValueByIndexByHandle  @006eafe4  body=66  c=0/5 ---
//   callees: FUN_0070643c, FUN_0089554c, GetDMScriptRoot, _ParserCollection_Count, _ParserCollection_GetItem


/* DWS-native: function ParserGetBoolValueByIndexByHandle(parser, index: Integer): Boolean */

bool __stdcall ParserGetBoolValueByIndexByHandle(int parser,int index)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0070643c(pDVar2,parser);
  if (((iVar3 != 0) && (-1 < index)) && (iVar3 = _ParserCollection_Count(parser), index < iVar3)) {
    _ParserCollection_GetItem(parser,index);
    uVar1 = FUN_0089554c();
    return (bool)uVar1;
  }
  return false;
}


// --- ParserGetBoolValueByKey  @006eaad4  body=40  c=0/2 ---
//   callees: FUN_008967b4, GetDMScriptRoot


/* DWS-native: function ParserGetBoolValueByKey(const akey: String): Boolean */

bool __stdcall ParserGetBoolValueByKey(char *akey)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  
  pDVar2 = GetDMScriptRoot();
  if (*(int *)&pDVar2->field_0x74 == 0) {
    uVar1 = 0;
  }
  else {
    pDVar2 = GetDMScriptRoot();
    uVar1 = FUN_008967b4(*(undefined4 *)&pDVar2->field_0x74,akey,0);
  }
  return (bool)uVar1;
}


// --- ParserGetBoolValueByKeyByHandle  @006eac38  body=44  c=0/3 ---
//   callees: FUN_0070643c, FUN_008967b4, GetDMScriptRoot


/* DWS-native: function ParserGetBoolValueByKeyByHandle(aparser: Integer; const akey: String):
   Boolean */

bool __stdcall ParserGetBoolValueByKeyByHandle(int aparser,char *akey)

{
  undefined1 uVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0070643c(pDVar2,aparser);
  if (iVar3 == 0) {
    uVar1 = 0;
  }
  else {
    uVar1 = FUN_008967b4(aparser,akey,0);
  }
  return (bool)uVar1;
}


// --- ParserGetCountByHandle  @006eb028  body=39  c=0/3 ---
//   callees: FUN_0070643c, GetDMScriptRoot, _ParserCollection_Count


/* DWS-native: function ParserGetCountByHandle(handle: Integer): Integer */

int __stdcall ParserGetCountByHandle(int handle)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(pDVar1,handle);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = _ParserCollection_Count(handle);
  }
  return iVar2;
}


// --- ParserGetCountByIndex  @006eb084  body=76  c=0/3 ---
//   callees: GetDMScriptRoot, _ParserCollection_Count, _ParserCollection_GetItem


/* DWS-native: function ParserGetCountByIndex(index: Integer): Integer */

int __stdcall ParserGetCountByIndex(int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  if ((*(int *)&pDVar1->field_0x74 != 0) && (-1 < index)) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = _ParserCollection_Count(*(undefined4 *)&pDVar1->field_0x74);
    if (index < iVar2) {
      pDVar1 = GetDMScriptRoot();
      iVar2 = _ParserCollection_GetItem(*(undefined4 *)&pDVar1->field_0x74,index);
      if (iVar2 == 0) {
        return 0;
      }
      iVar2 = _ParserCollection_Count();
      return iVar2;
    }
  }
  return 0;
}


// --- ParserGetCountByKey  @006eb050  body=51  c=0/3 ---
//   callees: FUN_008959f8, GetDMScriptRoot, _ParserCollection_Count


/* DWS-native: function ParserGetCountByKey(const akey: String): Integer */

int __stdcall ParserGetCountByKey(char *akey)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)&pDVar1->field_0x74 == 0) {
    iVar2 = 0;
  }
  else {
    pDVar1 = GetDMScriptRoot();
    iVar2 = FUN_008959f8(*(undefined4 *)&pDVar1->field_0x74,akey);
    if (iVar2 == 0) {
      iVar2 = 0;
    }
    else {
      iVar2 = _ParserCollection_Count();
    }
  }
  return iVar2;
}


// --- ParserGetFilesInRoot  @006ea590  body=188  c=0/8 ---
//   callees: FUN_0040c758, FUN_0070adac, FUN_00895878, FUN_008971c4, GetDMScriptRoot, _System_FinallyHandler, _System_LStrArrayClr, _TObject_Free


/* DWS-native: function ParserGetFilesInRoot(const aroot: String): Boolean */

bool __stdcall ParserGetFilesInRoot(char *aroot)

{
  char *pcVar1;
  undefined4 uVar2;
  DMScriptRoot *pDVar3;
  int iVar4;
  char **array_ptr;
  int iVar5;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_28;
  undefined1 *puStack_24;
  undefined1 *puStack_20;
  char *local_10;
  undefined4 local_c;
  int *local_8;
  
  puStack_20 = &stack0xfffffffc;
  local_8 = (int *)0x0;
  local_c = 0;
  local_10 = (char *)0x0;
  puStack_24 = &LAB_006ea64c;
  uStack_28 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_28;
  pDVar3 = GetDMScriptRoot();
  if (*(int *)&pDVar3->field_0x74 != 0) {
    pDVar3 = GetDMScriptRoot();
    FUN_00895878(*(undefined4 *)&pDVar3->field_0x74);
    local_8 = (int *)_System_FinallyHandler(&PTR_FUN_00422a24,1);
    pDVar3 = GetDMScriptRoot();
    FUN_0070adac(pDVar3,aroot,local_8);
    iVar4 = (**(code **)(*local_8 + 0x14))();
    if (-1 < iVar4 + -1) {
      iVar5 = 0;
      do {
        (**(code **)(*local_8 + 0xc))(local_8,iVar5,&local_c);
        uVar2 = local_c;
        FUN_0040c758(iVar5,&local_10);
        pcVar1 = local_10;
        pDVar3 = GetDMScriptRoot();
        FUN_008971c4(*(undefined4 *)&pDVar3->field_0x74,pcVar1,uVar2);
        iVar5 = iVar5 + 1;
        iVar4 = iVar4 + -1;
      } while (iVar4 != 0);
    }
    _TObject_Free((undefined *)local_8);
  }
  *in_FS_OFFSET = uStack_28;
  puStack_20 = &LAB_006ea653;
  array_ptr = &local_10;
  puStack_24 = (undefined1 *)0x6ea64b;
  _System_LStrArrayClr(array_ptr,2);
  return SUB41(array_ptr,0);
}


// --- ParserGetFloatValueByIndex  @006eadb4  body=80  c=0/4 ---
//   callees: FUN_008955a0, GetDMScriptRoot, _ParserCollection_Count, _ParserCollection_GetItem


/* DWS-native: function ParserGetFloatValueByIndex(index: Integer): Float */

float __stdcall ParserGetFloatValueByIndex(int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  float fVar3;
  
  pDVar1 = GetDMScriptRoot();
  if ((*(int *)&pDVar1->field_0x74 != 0) && (-1 < index)) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = _ParserCollection_Count(*(undefined4 *)&pDVar1->field_0x74);
    if (index < iVar2) {
      pDVar1 = GetDMScriptRoot();
      _ParserCollection_GetItem(*(undefined4 *)&pDVar1->field_0x74,index);
      fVar3 = (float)FUN_008955a0();
      return fVar3;
    }
  }
  return 0.0;
}


// --- ParserGetFloatValueByIndexByHandle  @006eaf94  body=78  c=0/5 ---
//   callees: FUN_0070643c, FUN_008955a0, GetDMScriptRoot, _ParserCollection_Count, _ParserCollection_GetItem


/* DWS-native: function ParserGetFloatValueByIndexByHandle(parser, index: Integer): Float */

float __stdcall ParserGetFloatValueByIndexByHandle(int parser,int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  float fVar3;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(pDVar1,parser);
  if (((iVar2 != 0) && (-1 < index)) && (iVar2 = _ParserCollection_Count(parser), index < iVar2)) {
    _ParserCollection_GetItem(parser,index);
    fVar3 = (float)FUN_008955a0();
    return fVar3;
  }
  return 0.0;
}


// --- ParserGetFloatValueByKey  @006eaaa0  body=52  c=0/2 ---
//   callees: FUN_00896b1c, GetDMScriptRoot


/* DWS-native: function ParserGetFloatValueByKey(const akey: String): Float */

float __stdcall ParserGetFloatValueByKey(char *akey)

{
  DMScriptRoot *pDVar1;
  float fVar2;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)&pDVar1->field_0x74 == 0) {
    fVar2 = 0.0;
  }
  else {
    pDVar1 = GetDMScriptRoot();
    fVar2 = (float)FUN_00896b1c(*(undefined4 *)&pDVar1->field_0x74,akey);
  }
  return fVar2;
}


// --- ParserGetFloatValueByKeyByHandle  @006eac00  body=56  c=0/3 ---
//   callees: FUN_0070643c, FUN_00896b1c, GetDMScriptRoot


/* DWS-native: function ParserGetFloatValueByKeyByHandle(aparser: Integer; const akey: String):
   Float */

float __stdcall ParserGetFloatValueByKeyByHandle(int aparser,char *akey)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  float fVar3;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(pDVar1,aparser);
  if (iVar2 == 0) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = (float)FUN_00896b1c(aparser,akey);
  }
  return fVar3;
}


// --- ParserGetFullKeyName  @006eb168  body=51  c=0/4 ---
//   callees: FUN_0070643c, FUN_00895d70, GetDMScriptRoot, _System_LStrClr


/* DWS-native: function ParserGetFullKeyName(aparser: Integer): String */

char * __stdcall ParserGetFullKeyName(int aparser)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  char *pcVar3;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(pDVar1,in_stack_00000008);
  if (iVar2 == 0) {
    pcVar3 = _System_LStrClr((char **)aparser);
  }
  else {
    pcVar3 = (char *)FUN_00895d70(in_stack_00000008,aparser);
  }
  return pcVar3;
}


// --- ParserGetIndexOf  @006eb3cc  body=50  c=0/3 ---
//   callees: FUN_0070643c, FUN_00898470, GetDMScriptRoot


/* DWS-native: function ParserGetIndexOf(aparser: Integer): Integer */

int __stdcall ParserGetIndexOf(int aparser)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(pDVar1,aparser);
  if ((iVar2 == 0) || (*(int *)(aparser + 4) == 0)) {
    iVar2 = -1;
  }
  else {
    iVar2 = FUN_00898470(*(undefined4 *)(aparser + 4),aparser);
  }
  return iVar2;
}


// --- ParserGetIntValueByIndex  @006ead70  body=68  c=0/4 ---
//   callees: FUN_00895594, GetDMScriptRoot, _ParserCollection_Count, _ParserCollection_GetItem


/* DWS-native: function ParserGetIntValueByIndex(index: Integer): Integer */

int __stdcall ParserGetIntValueByIndex(int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  if ((*(int *)&pDVar1->field_0x74 != 0) && (-1 < index)) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = _ParserCollection_Count(*(undefined4 *)&pDVar1->field_0x74);
    if (index < iVar2) {
      pDVar1 = GetDMScriptRoot();
      _ParserCollection_GetItem(*(undefined4 *)&pDVar1->field_0x74,index);
      iVar2 = FUN_00895594();
      return iVar2;
    }
  }
  return 0;
}


// --- ParserGetIntValueByIndexByHandle  @006eaf50  body=66  c=0/5 ---
//   callees: FUN_0070643c, FUN_00895594, GetDMScriptRoot, _ParserCollection_Count, _ParserCollection_GetItem


/* DWS-native: function ParserGetIntValueByIndexByHandle(parser, index: Integer): Integer */

int __stdcall ParserGetIntValueByIndexByHandle(int parser,int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(pDVar1,parser);
  if (((iVar2 != 0) && (-1 < index)) && (iVar2 = _ParserCollection_Count(parser), index < iVar2)) {
    _ParserCollection_GetItem(parser,index);
    iVar2 = FUN_00895594();
    return iVar2;
  }
  return 0;
}


// --- ParserGetIntValueByKey  @006eaa78  body=40  c=0/2 ---
//   callees: FUN_00896a8c, GetDMScriptRoot


/* DWS-native: function ParserGetIntValueByKey(const akey: String): Integer */

int __stdcall ParserGetIntValueByKey(char *akey)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)&pDVar1->field_0x74 == 0) {
    iVar2 = 0;
  }
  else {
    pDVar1 = GetDMScriptRoot();
    iVar2 = FUN_00896a8c(*(undefined4 *)&pDVar1->field_0x74,akey,0);
  }
  return iVar2;
}


// --- ParserGetIntValueByKeyByHandle  @006eabd4  body=44  c=0/3 ---
//   callees: FUN_0070643c, FUN_00896a8c, GetDMScriptRoot


/* DWS-native: function ParserGetIntValueByKeyByHandle(aparser: Integer; const akey: String):
   Integer */

int __stdcall ParserGetIntValueByKeyByHandle(int aparser,char *akey)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(pDVar1,aparser);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = FUN_00896a8c(aparser,akey,0);
  }
  return iVar2;
}


// --- ParserGetKeyIndex  @006eb104  body=99  c=0/6 ---
//   callees: FUN_0070643c, GetDMScriptRoot, _ParserCollection_Count, _ParserCollection_GetItem, _System_LStrAsg, _System_LStrClr


/* DWS-native: function ParserGetKeyIndex(aparser: Integer; aIndex: Integer): String */

char * __stdcall ParserGetKeyIndex(int aparser,int aIndex)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  uint uVar3;
  uint in_stack_0000000c;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(pDVar1,aIndex);
  if (iVar2 == 0) {
LAB_006eb159:
    aparser = (int)_System_LStrClr((char **)aparser);
  }
  else {
    uVar3 = _ParserCollection_Count(aIndex);
    if ((int)uVar3 < 0) {
      if ((int)uVar3 >> 0x1f < 1) goto LAB_006eb159;
    }
    else if (uVar3 <= in_stack_0000000c) goto LAB_006eb159;
    iVar2 = _ParserCollection_GetItem(aIndex,in_stack_0000000c);
    _System_LStrAsg((char **)aparser,*(char **)(iVar2 + 0x14));
  }
  return (char *)aparser;
}


// --- ParserGetKeyName  @006eb0d0  body=52  c=0/4 ---
//   callees: FUN_0070643c, GetDMScriptRoot, _System_LStrAsg, _System_LStrClr


/* DWS-native: function ParserGetKeyName(aparser: Integer): String */

char * __stdcall ParserGetKeyName(int aparser)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  int in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(pDVar1,in_stack_00000008);
  if (iVar2 == 0) {
    aparser = (int)_System_LStrClr((char **)aparser);
  }
  else {
    _System_LStrAsg((char **)aparser,*(char **)(in_stack_00000008 + 0x14));
  }
  return (char *)aparser;
}


// --- ParserGetMaxIntNameOfKey  @006eb1a8  body=89  c=0/6 ---
//   callees: FUN_0040c9b4, FUN_0043a1f4, FUN_0070643c, GetDMScriptRoot, _ParserCollection_Count, _ParserCollection_GetItem


/* DWS-native: function ParserGetMaxIntNameOfKey(aparser: Integer): Integer */

int __stdcall ParserGetMaxIntNameOfKey(int aparser)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  int iVar5;
  
  iVar5 = -1;
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(pDVar1,aparser);
  if (iVar2 != 0) {
    iVar2 = _ParserCollection_Count(aparser);
    iVar2 = iVar2 + -1;
    if (-1 < iVar2) {
      do {
        iVar3 = _ParserCollection_GetItem(aparser,iVar2);
        uVar4 = FUN_0040c9b4(*(undefined4 *)(iVar3 + 0x14),0xffffffff);
        iVar5 = FUN_0043a1f4(iVar5,uVar4);
        iVar2 = iVar2 + -1;
      } while (iVar2 != -1);
    }
  }
  return iVar5;
}


// --- ParserGetParent  @006eb400  body=35  c=0/2 ---
//   callees: FUN_0070643c, GetDMScriptRoot


/* DWS-native: function ParserGetParent(aparser: Integer): Integer */

int __stdcall ParserGetParent(int aparser)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(pDVar1,aparser);
  if (iVar2 == 0) {
    iVar2 = 0;
  }
  else {
    iVar2 = *(int *)(aparser + 4);
  }
  return iVar2;
}


// --- ParserGetValueByIndex  @006eac64  body=91  c=0/4 ---
//   callees: GetDMScriptRoot, _ParserCollection_Count, _ParserCollection_GetItem, _System_LStrAsg


/* DWS-native: function ParserGetValueByIndex(index: Integer): String */

char * __stdcall ParserGetValueByIndex(int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  int in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  if ((*(int *)&pDVar1->field_0x74 != 0) && (-1 < in_stack_00000008)) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = _ParserCollection_Count(*(undefined4 *)&pDVar1->field_0x74);
    if (in_stack_00000008 < iVar2) {
      pDVar1 = GetDMScriptRoot();
      iVar2 = _ParserCollection_GetItem(*(undefined4 *)&pDVar1->field_0x74,in_stack_00000008);
      _System_LStrAsg((char **)index,*(char **)(iVar2 + 0x10));
      return (char *)index;
    }
  }
  _System_LStrAsg((char **)index,*(char **)PTR_DAT_008fc930);
  return (char *)index;
}


// --- ParserGetValueByIndexByHandle  @006eae48  body=89  c=0/5 ---
//   callees: FUN_0070643c, GetDMScriptRoot, _ParserCollection_Count, _ParserCollection_GetItem, _System_LStrAsg


/* DWS-native: function ParserGetValueByIndexByHandle(parser, index: Integer): String */

char * __stdcall ParserGetValueByIndexByHandle(int parser,int index)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  int in_stack_0000000c;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(pDVar1,index);
  if (((iVar2 != 0) && (-1 < in_stack_0000000c)) &&
     (iVar2 = _ParserCollection_Count(index), in_stack_0000000c < iVar2)) {
    iVar2 = _ParserCollection_GetItem(index,in_stack_0000000c);
    _System_LStrAsg((char **)parser,*(char **)(iVar2 + 0x10));
    return (char *)parser;
  }
  _System_LStrAsg((char **)parser,*(char **)PTR_DAT_008fc930);
  return (char *)parser;
}


// --- ParserGetValueByKey  @006ea9a8  body=59  c=0/3 ---
//   callees: FUN_00896bac, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function ParserGetValueByKey(const akey: String): String */

char * __stdcall ParserGetValueByKey(char *akey)

{
  DMScriptRoot *pDVar1;
  undefined4 in_stack_00000008;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)&pDVar1->field_0x74 == 0) {
    _System_LStrAsg((char **)akey,*(char **)PTR_DAT_008fc930);
  }
  else {
    pDVar1 = GetDMScriptRoot();
    akey = (char *)FUN_00896bac(*(undefined4 *)&pDVar1->field_0x74,in_stack_00000008,0,akey);
  }
  return akey;
}


// --- ParserGetValueByKeyByHandle  @006eaafc  body=63  c=0/4 ---
//   callees: FUN_0070643c, FUN_00896bac, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function ParserGetValueByKeyByHandle(aparser: Integer; const akey: String): String */

char * __stdcall ParserGetValueByKeyByHandle(int aparser,char *akey)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 in_stack_0000000c;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(pDVar1,akey);
  if (iVar2 == 0) {
    _System_LStrAsg((char **)aparser,*(char **)PTR_DAT_008fc930);
  }
  else {
    aparser = FUN_00896bac(akey,in_stack_0000000c,0,aparser);
  }
  return (char *)aparser;
}


// --- ParserGetWideValueByIndex  @006eacc0  body=159  c=0/7 ---
//   callees: FUN_00405b84, FUN_004a6e54, FUN_008955ec, GetDMScriptRoot, _ParserCollection_Count, _ParserCollection_GetItem, _System_WStrClr


/* DWS-native: procedure ParserGetWideValueByIndex(index: Integer; avaluearg: Integer) */

void __stdcall ParserGetWideValueByIndex(int index,int avaluearg)

{
  undefined1 *puVar1;
  int iVar2;
  DMScriptRoot *pDVar3;
  int iVar4;
  undefined4 uVar5;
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
  pDVar3 = GetDMScriptRoot();
  if ((*(int *)&pDVar3->field_0x74 != 0) && (-1 < index)) {
    pDVar3 = GetDMScriptRoot();
    iVar4 = _ParserCollection_Count(*(undefined4 *)&pDVar3->field_0x74);
    if (index < iVar4) {
      pDVar3 = GetDMScriptRoot();
      uVar5 = _ParserCollection_GetItem(*(undefined4 *)&pDVar3->field_0x74,index);
      FUN_008955ec(uVar5,&local_8);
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
  _System_WStrClr(&local_8,uStack_1c,puVar1);
  return;
}


// --- ParserGetWideValueByIndexByHandle  @006eaea4  body=156  c=0/8 ---
//   callees: FUN_00405b84, FUN_004a6e54, FUN_0070643c, FUN_008955ec, GetDMScriptRoot, _ParserCollection_Count, _ParserCollection_GetItem, _System_WStrClr


/* DWS-native: procedure ParserGetWideValueByIndexByHandle(parser, index: Integer; ValueArg:
   Integer) */

void __stdcall ParserGetWideValueByIndexByHandle(int parser,int index,int ValueArg)

{
  undefined1 *puVar1;
  int iVar2;
  DMScriptRoot *pDVar3;
  int iVar4;
  undefined4 uVar5;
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
  pDVar3 = GetDMScriptRoot();
  iVar4 = FUN_0070643c(pDVar3,parser);
  if ((iVar4 != 0) && (-1 < index)) {
    iVar4 = _ParserCollection_Count(parser);
    if (index < iVar4) {
      uVar5 = _ParserCollection_GetItem(parser,index);
      FUN_008955ec(uVar5,&local_8);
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
  _System_WStrClr(&local_8,uStack_20,puVar1);
  return;
}


// --- ParserGetWideValueByKey  @006ea9e4  body=133  c=0/5 ---
//   callees: FUN_00405b84, FUN_004a6e54, FUN_00896c48, GetDMScriptRoot, _System_WStrClr


/* DWS-native: procedure ParserGetWideValueByKey(const akey: String; avaluearg: Integer) */

void __stdcall ParserGetWideValueByKey(char *akey,int avaluearg)

{
  undefined1 *puVar1;
  int iVar2;
  DMScriptRoot *pDVar3;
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
  pDVar3 = GetDMScriptRoot();
  if (*(int *)&pDVar3->field_0x74 == 0) {
    puStack_1c = (undefined4 *)0x6eaa53;
    FUN_00405b84(PTR_DAT_008fc6d8 + iVar2 * 4,*(undefined4 *)PTR_DAT_008fbee4);
  }
  else {
    puStack_1c = &local_8;
    pDVar3 = GetDMScriptRoot();
    FUN_00896c48(*(undefined4 *)&pDVar3->field_0x74,akey,0);
    FUN_00405b84(PTR_DAT_008fc6d8 + iVar2 * 4,local_8);
  }
  puVar1 = puStack_14;
  *in_FS_OFFSET = (int)puStack_1c;
  puStack_14 = &LAB_006eaa70;
  iStack_18 = 0x6eaa68;
  _System_WStrClr(&local_8,puStack_1c,puVar1);
  return;
}


// --- ParserGetWideValueByKeyByHandle  @006eab3c  body=136  c=0/6 ---
//   callees: FUN_00405b84, FUN_004a6e54, FUN_0070643c, FUN_00896c48, GetDMScriptRoot, _System_WStrClr


/* DWS-native: procedure ParserGetWideValueByKeyByHandle(aparser: Integer; const akey: String;
   avaluearg: Integer) */

void __stdcall ParserGetWideValueByKeyByHandle(int aparser,char *akey,int avaluearg)

{
  undefined1 *puVar1;
  int iVar2;
  DMScriptRoot *pDVar3;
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
  pDVar3 = GetDMScriptRoot();
  iVar4 = FUN_0070643c(pDVar3,aparser);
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
  _System_WStrClr(&local_8,puStack_20,puVar1);
  return;
}


