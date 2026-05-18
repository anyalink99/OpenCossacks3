// =============================================================== //
// Bucket: ptr
// Functions: 10
// =============================================================== //
//
// Table of contents:
//   GetPtrBoolean                                                @ 006c44b8  body=10, c=0/0
//   GetPtrByte                                                   @ 006c44d0  body=10, c=0/0
//   GetPtrChar                                                   @ 006c44dc  body=10, c=0/0
//   GetPtrFloat                                                  @ 006c44a0  body=10, c=0/0
//   GetPtrFunction                                               @ 006c4450  body=43, c=0/2
//   GetPtrGlobal                                                 @ 006c447c  body=23, c=0/2
//   GetPtrInteger                                                @ 006c4494  body=10, c=0/0
//   GetPtrPointer                                                @ 006c44c4  body=10, c=0/0
//   GetPtrString                                                 @ 006c44ac  body=10, c=0/0
//   GetPtrWord                                                   @ 006c44e8  body=10, c=0/0
//
// =============================================================== //

// --- GetPtrBoolean  @006c44b8  body=10  c=0/0 ---


/* DWS-native: function GetPtrBoolean(var v: Boolean): Pointer */

undefined * __stdcall GetPtrBoolean(bool *v)

{
  return v;
}


// --- GetPtrByte  @006c44d0  body=10  c=0/0 ---


/* DWS-native: function GetPtrByte(var v: Byte): Pointer */

undefined * __stdcall GetPtrByte(byte *v)

{
  return v;
}


// --- GetPtrChar  @006c44dc  body=10  c=0/0 ---


/* DWS-native: function GetPtrChar(var v: Char): Pointer */

undefined * __stdcall GetPtrChar(int *v)

{
  return (undefined *)v;
}


// --- GetPtrFloat  @006c44a0  body=10  c=0/0 ---


/* DWS-native: function GetPtrFloat(var v: Float): Pointer */

undefined * __stdcall GetPtrFloat(float *v)

{
  return (undefined *)v;
}


// --- GetPtrFunction  @006c4450  body=43  c=0/2 ---
//   callees: FUN_0070e9fc, GetDMScriptRoot


/* DWS-native: function GetPtrFunction(const func: String): Pointer */

undefined * __stdcall GetPtrFunction(char *func)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined *puVar3;
  
  if (func == (char *)0x0) {
    puVar3 = (undefined *)0x0;
  }
  else {
    pDVar1 = GetDMScriptRoot();
    iVar2 = FUN_0070e9fc(pDVar1,func);
    if (iVar2 == 0) {
      puVar3 = (undefined *)0x0;
    }
    else {
      puVar3 = *(undefined **)(iVar2 + 0x14);
    }
  }
  return puVar3;
}


// --- GetPtrGlobal  @006c447c  body=23  c=0/2 ---
//   callees: FUN_0070ab9c, GetDMScriptRoot


/* DWS-native: function GetPtrGlobal(const keyclass, keyvar: String): Pointer */

undefined * __stdcall GetPtrGlobal(char *keyclass,char *keyvar)

{
  DMScriptRoot *pDVar1;
  undefined *puVar2;
  
  pDVar1 = GetDMScriptRoot();
  puVar2 = (undefined *)FUN_0070ab9c(pDVar1,keyclass,keyvar);
  return puVar2;
}


// --- GetPtrInteger  @006c4494  body=10  c=0/0 ---


/* DWS-native: function GetPtrInteger(var v: Integer): Pointer */

undefined * __stdcall GetPtrInteger(int *v)

{
  return (undefined *)v;
}


// --- GetPtrPointer  @006c44c4  body=10  c=0/0 ---


/* DWS-native: function GetPtrPointer(var v: Pointer): Pointer */

undefined * __stdcall GetPtrPointer(undefined **v)

{
  return (undefined *)v;
}


// --- GetPtrString  @006c44ac  body=10  c=0/0 ---


/* DWS-native: function GetPtrString(var v: String): Pointer */

undefined * __stdcall GetPtrString(char **v)

{
  return (undefined *)v;
}


// --- GetPtrWord  @006c44e8  body=10  c=0/0 ---


/* DWS-native: function GetPtrWord(var v: Word): Pointer */

undefined * __stdcall GetPtrWord(ushort *v)

{
  return (undefined *)v;
}


