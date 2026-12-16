// =============================================================== //
// Bucket: parser/set
// Functions: 15
// =============================================================== //
//
// Table of contents:
//   ParserSetBoolValueByIndex                                    @ 006ea870  body=67, c=0/4
//   ParserSetBoolValueByKey                                      @ 006ea718  body=37, c=0/2
//   ParserSetBoolValueByKeyByHandle                              @ 006ea97c  body=41, c=0/3
//   ParserSetFloatValueByIndex                                   @ 006ea82c  body=67, c=0/4
//   ParserSetFloatValueByKey                                     @ 006ea6f0  body=37, c=0/2
//   ParserSetFloatValueByKeyByHandle                             @ 006ea950  body=41, c=0/3
//   ParserSetIntValueByIndex                                     @ 006ea7e8  body=67, c=0/4
//   ParserSetIntValueByKey                                       @ 006ea6c8  body=37, c=0/2
//   ParserSetIntValueByKeyByHandle                               @ 006ea924  body=41, c=0/3
//   ParserSetValueByIndex                                        @ 006ea740  body=70, c=0/4
//   ParserSetValueByKey                                          @ 006ea660  body=37, c=0/2
//   ParserSetValueByKeyByHandle                                  @ 006ea8b4  body=41, c=0/3
//   ParserSetWideValueByIndex                                    @ 006ea788  body=94, c=0/5
//   ParserSetWideValueByKey                                      @ 006ea688  body=64, c=0/3
//   ParserSetWideValueByKeyByHandle                              @ 006ea8e0  body=67, c=0/4
//
// =============================================================== //

// --- ParserSetBoolValueByIndex  @006ea870  body=67  c=0/4 ---
//   callees: FUN_00895774, GetDMScriptRoot, _ParserCollection_Count, _ParserCollection_GetItem


/* DWS-native: procedure ParserSetBoolValueByIndex(index: Integer; const avalue: Boolean) */

void __stdcall ParserSetBoolValueByIndex(int index,bool avalue)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 uVar3;
  
  pDVar1 = GetDMScriptRoot();
  if ((*(int *)&pDVar1->field_0x74 != 0) && (-1 < index)) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = _ParserCollection_Count(*(undefined4 *)&pDVar1->field_0x74);
    if (index < iVar2) {
      pDVar1 = GetDMScriptRoot();
      uVar3 = _ParserCollection_GetItem(*(undefined4 *)&pDVar1->field_0x74,index);
      FUN_00895774(uVar3,avalue);
    }
  }
  return;
}


// --- ParserSetBoolValueByKey  @006ea718  body=37  c=0/2 ---
//   callees: FUN_00896e90, GetDMScriptRoot


/* DWS-native: procedure ParserSetBoolValueByKey(const akey: String; const avalue: Boolean) */

void __stdcall ParserSetBoolValueByKey(char *akey,bool avalue)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)&pDVar1->field_0x74 != 0) {
    pDVar1 = GetDMScriptRoot();
    FUN_00896e90(*(undefined4 *)&pDVar1->field_0x74,akey,avalue);
  }
  return;
}


// --- ParserSetBoolValueByKeyByHandle  @006ea97c  body=41  c=0/3 ---
//   callees: FUN_0070643c, FUN_00896e90, GetDMScriptRoot


/* DWS-native: procedure ParserSetBoolValueByKeyByHandle(aparser: Integer; const akey: String; const
   avalue: Boolean) */

void __stdcall ParserSetBoolValueByKeyByHandle(int aparser,char *akey,bool avalue)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(pDVar1,aparser);
  if (iVar2 != 0) {
    FUN_00896e90(aparser,akey,avalue);
  }
  return;
}


// --- ParserSetFloatValueByIndex  @006ea82c  body=67  c=0/4 ---
//   callees: FUN_0089580c, GetDMScriptRoot, _ParserCollection_Count, _ParserCollection_GetItem


/* DWS-native: procedure ParserSetFloatValueByIndex(index: Integer; const avalue: Float) */

void __stdcall ParserSetFloatValueByIndex(int index,float avalue)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 extraout_ECX;
  
  pDVar1 = GetDMScriptRoot();
  if ((*(int *)&pDVar1->field_0x74 != 0) && (-1 < index)) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = _ParserCollection_Count(*(undefined4 *)&pDVar1->field_0x74);
    if (index < iVar2) {
      pDVar1 = GetDMScriptRoot();
      _ParserCollection_GetItem(*(undefined4 *)&pDVar1->field_0x74,index,extraout_ECX,avalue);
      FUN_0089580c();
    }
  }
  return;
}


// --- ParserSetFloatValueByKey  @006ea6f0  body=37  c=0/2 ---
//   callees: FUN_0089713c, GetDMScriptRoot


/* DWS-native: procedure ParserSetFloatValueByKey(const akey: String; const avalue: Float) */

void __stdcall ParserSetFloatValueByKey(char *akey,float avalue)

{
  DMScriptRoot *pDVar1;
  undefined4 extraout_ECX;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)&pDVar1->field_0x74 != 0) {
    pDVar1 = GetDMScriptRoot();
    FUN_0089713c(*(undefined4 *)&pDVar1->field_0x74,akey,extraout_ECX,avalue);
  }
  return;
}


// --- ParserSetFloatValueByKeyByHandle  @006ea950  body=41  c=0/3 ---
//   callees: FUN_0070643c, FUN_0089713c, GetDMScriptRoot


/* DWS-native: procedure ParserSetFloatValueByKeyByHandle(aparser: Integer; const akey: String;
   const avalue: Float) */

void __stdcall ParserSetFloatValueByKeyByHandle(int aparser,char *akey,float avalue)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 extraout_ECX;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(pDVar1,aparser);
  if (iVar2 != 0) {
    FUN_0089713c(aparser,akey,extraout_ECX,avalue);
  }
  return;
}


// --- ParserSetIntValueByIndex  @006ea7e8  body=67  c=0/4 ---
//   callees: FUN_008957bc, GetDMScriptRoot, _ParserCollection_Count, _ParserCollection_GetItem


/* DWS-native: procedure ParserSetIntValueByIndex(index: Integer; const avalue: Integer) */

void __stdcall ParserSetIntValueByIndex(int index,int avalue)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined4 uVar3;
  
  pDVar1 = GetDMScriptRoot();
  if ((*(int *)&pDVar1->field_0x74 != 0) && (-1 < index)) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = _ParserCollection_Count(*(undefined4 *)&pDVar1->field_0x74);
    if (index < iVar2) {
      pDVar1 = GetDMScriptRoot();
      uVar3 = _ParserCollection_GetItem(*(undefined4 *)&pDVar1->field_0x74,index);
      FUN_008957bc(uVar3,avalue);
    }
  }
  return;
}


// --- ParserSetIntValueByKey  @006ea6c8  body=37  c=0/2 ---
//   callees: FUN_008970b0, GetDMScriptRoot


/* DWS-native: procedure ParserSetIntValueByKey(const akey: String; const avalue: Integer) */

void __stdcall ParserSetIntValueByKey(char *akey,int avalue)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)&pDVar1->field_0x74 != 0) {
    pDVar1 = GetDMScriptRoot();
    FUN_008970b0(*(undefined4 *)&pDVar1->field_0x74,akey,avalue);
  }
  return;
}


// --- ParserSetIntValueByKeyByHandle  @006ea924  body=41  c=0/3 ---
//   callees: FUN_0070643c, FUN_008970b0, GetDMScriptRoot


/* DWS-native: procedure ParserSetIntValueByKeyByHandle(aparser: Integer; const akey: String; const
   avalue: Integer) */

void __stdcall ParserSetIntValueByKeyByHandle(int aparser,char *akey,int avalue)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(pDVar1,aparser);
  if (iVar2 != 0) {
    FUN_008970b0(aparser,akey,avalue);
  }
  return;
}


// --- ParserSetValueByIndex  @006ea740  body=70  c=0/4 ---
//   callees: GetDMScriptRoot, _ParserCollection_Count, _ParserCollection_GetItem, _System_LStrAsg


/* DWS-native: procedure ParserSetValueByIndex(index: Integer; const avalue: String) */

void __stdcall ParserSetValueByIndex(int index,char *avalue)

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
      _System_LStrAsg((char **)(iVar2 + 0x10),avalue);
    }
  }
  return;
}


// --- ParserSetValueByKey  @006ea660  body=37  c=0/2 ---
//   callees: FUN_008971c4, GetDMScriptRoot


/* DWS-native: procedure ParserSetValueByKey(const akey: String; const avalue: String) */

void __stdcall ParserSetValueByKey(char *akey,char *avalue)

{
  DMScriptRoot *pDVar1;
  
  pDVar1 = GetDMScriptRoot();
  if (*(int *)&pDVar1->field_0x74 != 0) {
    pDVar1 = GetDMScriptRoot();
    FUN_008971c4(*(undefined4 *)&pDVar1->field_0x74,akey,avalue);
  }
  return;
}


// --- ParserSetValueByKeyByHandle  @006ea8b4  body=41  c=0/3 ---
//   callees: FUN_0070643c, FUN_008971c4, GetDMScriptRoot


/* DWS-native: procedure ParserSetValueByKeyByHandle(aparser: Integer; const akey: String; const
   avalue: String) */

void __stdcall ParserSetValueByKeyByHandle(int aparser,char *akey,char *avalue)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(pDVar1,aparser);
  if (iVar2 != 0) {
    FUN_008971c4(aparser,akey,avalue);
  }
  return;
}


// --- ParserSetWideValueByIndex  @006ea788  body=94  c=0/5 ---
//   callees: FUN_004a6e54, FUN_008956f0, GetDMScriptRoot, _ParserCollection_Count, _ParserCollection_GetItem


/* DWS-native: procedure ParserSetWideValueByIndex(index: Integer; avaluearg: Integer) */

void __stdcall ParserSetWideValueByIndex(int index,int avaluearg)

{
  int iVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  undefined4 uVar4;
  
  iVar1 = FUN_004a6e54(avaluearg,0,0xff);
  pDVar2 = GetDMScriptRoot();
  if ((*(int *)&pDVar2->field_0x74 != 0) && (-1 < index)) {
    pDVar2 = GetDMScriptRoot();
    iVar3 = _ParserCollection_Count(*(undefined4 *)&pDVar2->field_0x74);
    if (index < iVar3) {
      pDVar2 = GetDMScriptRoot();
      uVar4 = _ParserCollection_GetItem(*(undefined4 *)&pDVar2->field_0x74,index);
      FUN_008956f0(uVar4,*(undefined4 *)(PTR_DAT_008fc6d8 + iVar1 * 4));
    }
  }
  return;
}


// --- ParserSetWideValueByKey  @006ea688  body=64  c=0/3 ---
//   callees: FUN_004a6e54, FUN_00897250, GetDMScriptRoot


/* DWS-native: procedure ParserSetWideValueByKey(const akey: String; avaluearg: Integer) */

void __stdcall ParserSetWideValueByKey(char *akey,int avaluearg)

{
  int iVar1;
  DMScriptRoot *pDVar2;
  
  iVar1 = FUN_004a6e54(avaluearg,0,0xff);
  pDVar2 = GetDMScriptRoot();
  if (*(int *)&pDVar2->field_0x74 != 0) {
    pDVar2 = GetDMScriptRoot();
    FUN_00897250(*(undefined4 *)&pDVar2->field_0x74,akey,
                 *(undefined4 *)(PTR_DAT_008fc6d8 + iVar1 * 4));
  }
  return;
}


// --- ParserSetWideValueByKeyByHandle  @006ea8e0  body=67  c=0/4 ---
//   callees: FUN_004a6e54, FUN_0070643c, FUN_00897250, GetDMScriptRoot


/* DWS-native: procedure ParserSetWideValueByKeyByHandle(aparser: Integer; const akey: String;
   avaluearg: Integer) */

void __stdcall ParserSetWideValueByKeyByHandle(int aparser,char *akey,int avaluearg)

{
  int iVar1;
  DMScriptRoot *pDVar2;
  int iVar3;
  
  iVar1 = FUN_004a6e54(avaluearg,0,0xff);
  pDVar2 = GetDMScriptRoot();
  iVar3 = FUN_0070643c(pDVar2,aparser);
  if (iVar3 != 0) {
    FUN_00897250(aparser,akey,*(undefined4 *)(PTR_DAT_008fc6d8 + iVar1 * 4));
  }
  return;
}


