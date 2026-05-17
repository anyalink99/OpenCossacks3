// =============================================================== //
// Bucket: ptr
// Functions: 10
// =============================================================== //
//
// Table of contents:
//   GetPtrBoolean                                                @ 006c44b8  body=10, callers=0
//   GetPtrByte                                                   @ 006c44d0  body=10, callers=0
//   GetPtrChar                                                   @ 006c44dc  body=10, callers=0
//   GetPtrFloat                                                  @ 006c44a0  body=10, callers=0
//   GetPtrFunction                                               @ 006c4450  body=43, callers=0
//   GetPtrGlobal                                                 @ 006c447c  body=23, callers=0
//   GetPtrInteger                                                @ 006c4494  body=10, callers=0
//   GetPtrPointer                                                @ 006c44c4  body=10, callers=0
//   GetPtrString                                                 @ 006c44ac  body=10, callers=0
//   GetPtrWord                                                   @ 006c44e8  body=10, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006c44b8
// name:      GetPtrBoolean
// signature: DWS-native: function GetPtrBoolean(var v: Boolean): Pointer
// body_size: 10
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetPtrBoolean(var v: Boolean): Pointer */

undefined * __stdcall GetPtrBoolean(bool *v)

{
  return v;
}


// ====================================================================== //
// addr:      006c44d0
// name:      GetPtrByte
// signature: DWS-native: function GetPtrByte(var v: Byte): Pointer
// body_size: 10
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetPtrByte(var v: Byte): Pointer */

undefined * __stdcall GetPtrByte(byte *v)

{
  return v;
}


// ====================================================================== //
// addr:      006c44dc
// name:      GetPtrChar
// signature: DWS-native: function GetPtrChar(var v: Char): Pointer
// body_size: 10
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetPtrChar(var v: Char): Pointer */

undefined * __stdcall GetPtrChar(int *v)

{
  return (undefined *)v;
}


// ====================================================================== //
// addr:      006c44a0
// name:      GetPtrFloat
// signature: DWS-native: function GetPtrFloat(var v: Float): Pointer
// body_size: 10
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetPtrFloat(var v: Float): Pointer */

undefined * __stdcall GetPtrFloat(float *v)

{
  return (undefined *)v;
}


// ====================================================================== //
// addr:      006c4450
// name:      GetPtrFunction
// signature: DWS-native: function GetPtrFunction(const func: String): Pointer
// body_size: 43
// callers (0): (none)
// callees (2): FUN_0070e9fc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPtrFunction(const func: String): Pointer */

undefined * __stdcall GetPtrFunction(char *func)

{
  undefined4 uVar1;
  int iVar2;
  undefined *puVar3;
  
  if (func == (char *)0x0) {
    puVar3 = (undefined *)0x0;
  }
  else {
    uVar1 = GetDMScriptRoot();
    iVar2 = FUN_0070e9fc(uVar1,func);
    if (iVar2 == 0) {
      puVar3 = (undefined *)0x0;
    }
    else {
      puVar3 = *(undefined **)(iVar2 + 0x14);
    }
  }
  return puVar3;
}


// ====================================================================== //
// addr:      006c447c
// name:      GetPtrGlobal
// signature: DWS-native: function GetPtrGlobal(const keyclass, keyvar: String): Pointer
// body_size: 23
// callers (0): (none)
// callees (2): FUN_0070ab9c, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetPtrGlobal(const keyclass, keyvar: String): Pointer */

undefined * __stdcall GetPtrGlobal(char *keyclass,char *keyvar)

{
  undefined4 uVar1;
  undefined *puVar2;
  
  uVar1 = GetDMScriptRoot();
  puVar2 = (undefined *)FUN_0070ab9c(uVar1,keyclass,keyvar);
  return puVar2;
}


// ====================================================================== //
// addr:      006c4494
// name:      GetPtrInteger
// signature: DWS-native: function GetPtrInteger(var v: Integer): Pointer
// body_size: 10
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetPtrInteger(var v: Integer): Pointer */

undefined * __stdcall GetPtrInteger(int *v)

{
  return (undefined *)v;
}


// ====================================================================== //
// addr:      006c44c4
// name:      GetPtrPointer
// signature: DWS-native: function GetPtrPointer(var v: Pointer): Pointer
// body_size: 10
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetPtrPointer(var v: Pointer): Pointer */

undefined * __stdcall GetPtrPointer(undefined **v)

{
  return (undefined *)v;
}


// ====================================================================== //
// addr:      006c44ac
// name:      GetPtrString
// signature: DWS-native: function GetPtrString(var v: String): Pointer
// body_size: 10
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetPtrString(var v: String): Pointer */

undefined * __stdcall GetPtrString(char **v)

{
  return (undefined *)v;
}


// ====================================================================== //
// addr:      006c44e8
// name:      GetPtrWord
// signature: DWS-native: function GetPtrWord(var v: Word): Pointer
// body_size: 10
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetPtrWord(var v: Word): Pointer */

undefined * __stdcall GetPtrWord(ushort *v)

{
  return (undefined *)v;
}


