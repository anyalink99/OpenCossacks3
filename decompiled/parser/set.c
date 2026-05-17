// =============================================================== //
// Bucket: parser/set
// Functions: 15
// =============================================================== //
//
// Table of contents:
//   ParserSetBoolValueByIndex                                    @ 006ea870  body=67, callers=0
//   ParserSetBoolValueByKey                                      @ 006ea718  body=37, callers=0
//   ParserSetBoolValueByKeyByHandle                              @ 006ea97c  body=41, callers=0
//   ParserSetFloatValueByIndex                                   @ 006ea82c  body=67, callers=0
//   ParserSetFloatValueByKey                                     @ 006ea6f0  body=37, callers=0
//   ParserSetFloatValueByKeyByHandle                             @ 006ea950  body=41, callers=0
//   ParserSetIntValueByIndex                                     @ 006ea7e8  body=67, callers=0
//   ParserSetIntValueByKey                                       @ 006ea6c8  body=37, callers=0
//   ParserSetIntValueByKeyByHandle                               @ 006ea924  body=41, callers=0
//   ParserSetValueByIndex                                        @ 006ea740  body=70, callers=0
//   ParserSetValueByKey                                          @ 006ea660  body=37, callers=0
//   ParserSetValueByKeyByHandle                                  @ 006ea8b4  body=41, callers=0
//   ParserSetWideValueByIndex                                    @ 006ea788  body=94, callers=0
//   ParserSetWideValueByKey                                      @ 006ea688  body=64, callers=0
//   ParserSetWideValueByKeyByHandle                              @ 006ea8e0  body=67, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006ea870
// name:      ParserSetBoolValueByIndex
// signature: DWS-native: procedure ParserSetBoolValueByIndex(index: Integer; const avalue: Boolean)
// body_size: 67
// callers (0): (none)
// callees (4): FUN_00895774, FUN_008959b0, FUN_00895d5c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ParserSetBoolValueByIndex(index: Integer; const avalue: Boolean) */

void __stdcall ParserSetBoolValueByIndex(int index,bool avalue)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  if ((*(int *)(iVar1 + 0x74) != 0) && (-1 < index)) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_008959b0(*(undefined4 *)(iVar1 + 0x74));
    if (index < iVar1) {
      iVar1 = GetDMScriptRoot();
      uVar2 = FUN_00895d5c(*(undefined4 *)(iVar1 + 0x74),index);
      FUN_00895774(uVar2,avalue);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006ea718
// name:      ParserSetBoolValueByKey
// signature: DWS-native: procedure ParserSetBoolValueByKey(const akey: String; const avalue: Boolean)
// body_size: 37
// callers (0): (none)
// callees (2): FUN_00896e90, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ParserSetBoolValueByKey(const akey: String; const avalue: Boolean) */

void __stdcall ParserSetBoolValueByKey(char *akey,bool avalue)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x74) != 0) {
    iVar1 = GetDMScriptRoot();
    FUN_00896e90(*(undefined4 *)(iVar1 + 0x74),akey,avalue);
  }
  return;
}


// ====================================================================== //
// addr:      006ea97c
// name:      ParserSetBoolValueByKeyByHandle
// signature: DWS-native: procedure ParserSetBoolValueByKeyByHandle(aparser: Integer; const akey: String; const avalue: Boolean)
// body_size: 41
// callers (0): (none)
// callees (3): FUN_0070643c, FUN_00896e90, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ParserSetBoolValueByKeyByHandle(aparser: Integer; const akey: String; const
   avalue: Boolean) */

void __stdcall ParserSetBoolValueByKeyByHandle(int aparser,char *akey,bool avalue)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(uVar1,aparser);
  if (iVar2 != 0) {
    FUN_00896e90(aparser,akey,avalue);
  }
  return;
}


// ====================================================================== //
// addr:      006ea82c
// name:      ParserSetFloatValueByIndex
// signature: DWS-native: procedure ParserSetFloatValueByIndex(index: Integer; const avalue: Float)
// body_size: 67
// callers (0): (none)
// callees (4): FUN_0089580c, FUN_008959b0, FUN_00895d5c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ParserSetFloatValueByIndex(index: Integer; const avalue: Float) */

void __stdcall ParserSetFloatValueByIndex(int index,float avalue)

{
  int iVar1;
  undefined4 extraout_ECX;
  
  iVar1 = GetDMScriptRoot();
  if ((*(int *)(iVar1 + 0x74) != 0) && (-1 < index)) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_008959b0(*(undefined4 *)(iVar1 + 0x74));
    if (index < iVar1) {
      iVar1 = GetDMScriptRoot();
      FUN_00895d5c(*(undefined4 *)(iVar1 + 0x74),index,extraout_ECX,avalue);
      FUN_0089580c();
    }
  }
  return;
}


// ====================================================================== //
// addr:      006ea6f0
// name:      ParserSetFloatValueByKey
// signature: DWS-native: procedure ParserSetFloatValueByKey(const akey: String; const avalue: Float)
// body_size: 37
// callers (0): (none)
// callees (2): FUN_0089713c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ParserSetFloatValueByKey(const akey: String; const avalue: Float) */

void __stdcall ParserSetFloatValueByKey(char *akey,float avalue)

{
  int iVar1;
  undefined4 extraout_ECX;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x74) != 0) {
    iVar1 = GetDMScriptRoot();
    FUN_0089713c(*(undefined4 *)(iVar1 + 0x74),akey,extraout_ECX,avalue);
  }
  return;
}


// ====================================================================== //
// addr:      006ea950
// name:      ParserSetFloatValueByKeyByHandle
// signature: DWS-native: procedure ParserSetFloatValueByKeyByHandle(aparser: Integer; const akey: String; const avalue: Float)
// body_size: 41
// callers (0): (none)
// callees (3): FUN_0070643c, FUN_0089713c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ParserSetFloatValueByKeyByHandle(aparser: Integer; const akey: String;
   const avalue: Float) */

void __stdcall ParserSetFloatValueByKeyByHandle(int aparser,char *akey,float avalue)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 extraout_ECX;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(uVar1,aparser);
  if (iVar2 != 0) {
    FUN_0089713c(aparser,akey,extraout_ECX,avalue);
  }
  return;
}


// ====================================================================== //
// addr:      006ea7e8
// name:      ParserSetIntValueByIndex
// signature: DWS-native: procedure ParserSetIntValueByIndex(index: Integer; const avalue: Integer)
// body_size: 67
// callers (0): (none)
// callees (4): FUN_008957bc, FUN_008959b0, FUN_00895d5c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ParserSetIntValueByIndex(index: Integer; const avalue: Integer) */

void __stdcall ParserSetIntValueByIndex(int index,int avalue)

{
  int iVar1;
  undefined4 uVar2;
  
  iVar1 = GetDMScriptRoot();
  if ((*(int *)(iVar1 + 0x74) != 0) && (-1 < index)) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_008959b0(*(undefined4 *)(iVar1 + 0x74));
    if (index < iVar1) {
      iVar1 = GetDMScriptRoot();
      uVar2 = FUN_00895d5c(*(undefined4 *)(iVar1 + 0x74),index);
      FUN_008957bc(uVar2,avalue);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006ea6c8
// name:      ParserSetIntValueByKey
// signature: DWS-native: procedure ParserSetIntValueByKey(const akey: String; const avalue: Integer)
// body_size: 37
// callers (0): (none)
// callees (2): FUN_008970b0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ParserSetIntValueByKey(const akey: String; const avalue: Integer) */

void __stdcall ParserSetIntValueByKey(char *akey,int avalue)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x74) != 0) {
    iVar1 = GetDMScriptRoot();
    FUN_008970b0(*(undefined4 *)(iVar1 + 0x74),akey,avalue);
  }
  return;
}


// ====================================================================== //
// addr:      006ea924
// name:      ParserSetIntValueByKeyByHandle
// signature: DWS-native: procedure ParserSetIntValueByKeyByHandle(aparser: Integer; const akey: String; const avalue: Integer)
// body_size: 41
// callers (0): (none)
// callees (3): FUN_0070643c, FUN_008970b0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ParserSetIntValueByKeyByHandle(aparser: Integer; const akey: String; const
   avalue: Integer) */

void __stdcall ParserSetIntValueByKeyByHandle(int aparser,char *akey,int avalue)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(uVar1,aparser);
  if (iVar2 != 0) {
    FUN_008970b0(aparser,akey,avalue);
  }
  return;
}


// ====================================================================== //
// addr:      006ea740
// name:      ParserSetValueByIndex
// signature: DWS-native: procedure ParserSetValueByIndex(index: Integer; const avalue: String)
// body_size: 70
// callers (0): (none)
// callees (4): FUN_00405454, FUN_008959b0, FUN_00895d5c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ParserSetValueByIndex(index: Integer; const avalue: String) */

void __stdcall ParserSetValueByIndex(int index,char *avalue)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if ((*(int *)(iVar1 + 0x74) != 0) && (-1 < index)) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_008959b0(*(undefined4 *)(iVar1 + 0x74));
    if (index < iVar1) {
      iVar1 = GetDMScriptRoot();
      iVar1 = FUN_00895d5c(*(undefined4 *)(iVar1 + 0x74),index);
      FUN_00405454(iVar1 + 0x10,avalue);
    }
  }
  return;
}


// ====================================================================== //
// addr:      006ea660
// name:      ParserSetValueByKey
// signature: DWS-native: procedure ParserSetValueByKey(const akey: String; const avalue: String)
// body_size: 37
// callers (0): (none)
// callees (2): FUN_008971c4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ParserSetValueByKey(const akey: String; const avalue: String) */

void __stdcall ParserSetValueByKey(char *akey,char *avalue)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  if (*(int *)(iVar1 + 0x74) != 0) {
    iVar1 = GetDMScriptRoot();
    FUN_008971c4(*(undefined4 *)(iVar1 + 0x74),akey,avalue);
  }
  return;
}


// ====================================================================== //
// addr:      006ea8b4
// name:      ParserSetValueByKeyByHandle
// signature: DWS-native: procedure ParserSetValueByKeyByHandle(aparser: Integer; const akey: String; const avalue: String)
// body_size: 41
// callers (0): (none)
// callees (3): FUN_0070643c, FUN_008971c4, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ParserSetValueByKeyByHandle(aparser: Integer; const akey: String; const
   avalue: String) */

void __stdcall ParserSetValueByKeyByHandle(int aparser,char *akey,char *avalue)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070643c(uVar1,aparser);
  if (iVar2 != 0) {
    FUN_008971c4(aparser,akey,avalue);
  }
  return;
}


// ====================================================================== //
// addr:      006ea788
// name:      ParserSetWideValueByIndex
// signature: DWS-native: procedure ParserSetWideValueByIndex(index: Integer; avaluearg: Integer)
// body_size: 94
// callers (0): (none)
// callees (5): FUN_004a6e54, FUN_008956f0, FUN_008959b0, FUN_00895d5c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ParserSetWideValueByIndex(index: Integer; avaluearg: Integer) */

void __stdcall ParserSetWideValueByIndex(int index,int avaluearg)

{
  int iVar1;
  int iVar2;
  undefined4 uVar3;
  
  iVar1 = FUN_004a6e54(avaluearg,0,0xff);
  iVar2 = GetDMScriptRoot();
  if ((*(int *)(iVar2 + 0x74) != 0) && (-1 < index)) {
    iVar2 = GetDMScriptRoot();
    iVar2 = FUN_008959b0(*(undefined4 *)(iVar2 + 0x74));
    if (index < iVar2) {
      iVar2 = GetDMScriptRoot();
      uVar3 = FUN_00895d5c(*(undefined4 *)(iVar2 + 0x74),index);
      FUN_008956f0(uVar3,*(undefined4 *)(PTR_DAT_008fc6d8 + iVar1 * 4));
    }
  }
  return;
}


// ====================================================================== //
// addr:      006ea688
// name:      ParserSetWideValueByKey
// signature: DWS-native: procedure ParserSetWideValueByKey(const akey: String; avaluearg: Integer)
// body_size: 64
// callers (0): (none)
// callees (3): FUN_004a6e54, FUN_00897250, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ParserSetWideValueByKey(const akey: String; avaluearg: Integer) */

void __stdcall ParserSetWideValueByKey(char *akey,int avaluearg)

{
  int iVar1;
  int iVar2;
  
  iVar1 = FUN_004a6e54(avaluearg,0,0xff);
  iVar2 = GetDMScriptRoot();
  if (*(int *)(iVar2 + 0x74) != 0) {
    iVar2 = GetDMScriptRoot();
    FUN_00897250(*(undefined4 *)(iVar2 + 0x74),akey,*(undefined4 *)(PTR_DAT_008fc6d8 + iVar1 * 4));
  }
  return;
}


// ====================================================================== //
// addr:      006ea8e0
// name:      ParserSetWideValueByKeyByHandle
// signature: DWS-native: procedure ParserSetWideValueByKeyByHandle(aparser: Integer; const akey: String; avaluearg: Integer)
// body_size: 67
// callers (0): (none)
// callees (4): FUN_004a6e54, FUN_0070643c, FUN_00897250, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure ParserSetWideValueByKeyByHandle(aparser: Integer; const akey: String;
   avaluearg: Integer) */

void __stdcall ParserSetWideValueByKeyByHandle(int aparser,char *akey,int avaluearg)

{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  
  iVar1 = FUN_004a6e54(avaluearg,0,0xff);
  uVar2 = GetDMScriptRoot();
  iVar3 = FUN_0070643c(uVar2,aparser);
  if (iVar3 != 0) {
    FUN_00897250(aparser,akey,*(undefined4 *)(PTR_DAT_008fc6d8 + iVar1 * 4));
  }
  return;
}


