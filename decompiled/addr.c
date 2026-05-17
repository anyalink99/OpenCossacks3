// =============================================================== //
// Bucket: addr
// Functions: 11
// =============================================================== //
//
// Table of contents:
//   AddrToPointer                                                @ 006c44f4  body=10, callers=0
//   GetAddrBoolean                                               @ 006c4414  body=10, callers=0
//   GetAddrByte                                                  @ 006c442c  body=10, callers=0
//   GetAddrChar                                                  @ 006c4438  body=10, callers=0
//   GetAddrFloat                                                 @ 006c43fc  body=10, callers=0
//   GetAddrFunction                                              @ 006c43ac  body=43, callers=0
//   GetAddrGlobal                                                @ 006c43d8  body=23, callers=0
//   GetAddrInteger                                               @ 006c43f0  body=10, callers=0
//   GetAddrPointer                                               @ 006c4420  body=10, callers=0
//   GetAddrString                                                @ 006c4408  body=10, callers=0
//   GetAddrWord                                                  @ 006c4444  body=10, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006c44f4
// name:      AddrToPointer
// signature: DWS-native: function AddrToPointer(const addr: Integer): Pointer
// body_size: 10
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function AddrToPointer(const addr: Integer): Pointer */

undefined * __stdcall AddrToPointer(int addr)

{
  return (undefined *)addr;
}


// ====================================================================== //
// addr:      006c4414
// name:      GetAddrBoolean
// signature: DWS-native: function GetAddrBoolean(var v: Boolean): Integer
// body_size: 10
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetAddrBoolean(var v: Boolean): Integer */

int __stdcall GetAddrBoolean(bool *v)

{
  return (int)v;
}


// ====================================================================== //
// addr:      006c442c
// name:      GetAddrByte
// signature: DWS-native: function GetAddrByte(var v: Byte): Integer
// body_size: 10
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetAddrByte(var v: Byte): Integer */

int __stdcall GetAddrByte(byte *v)

{
  return (int)v;
}


// ====================================================================== //
// addr:      006c4438
// name:      GetAddrChar
// signature: DWS-native: function GetAddrChar(var v: Char): Integer
// body_size: 10
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetAddrChar(var v: Char): Integer */

int __stdcall GetAddrChar(int *v)

{
  return (int)v;
}


// ====================================================================== //
// addr:      006c43fc
// name:      GetAddrFloat
// signature: DWS-native: function GetAddrFloat(var v: Float): Integer
// body_size: 10
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetAddrFloat(var v: Float): Integer */

int __stdcall GetAddrFloat(float *v)

{
  return (int)v;
}


// ====================================================================== //
// addr:      006c43ac
// name:      GetAddrFunction
// signature: DWS-native: function GetAddrFunction(const func: String): Integer
// body_size: 43
// callers (0): (none)
// callees (2): FUN_0070e9fc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetAddrFunction(const func: String): Integer */

int __stdcall GetAddrFunction(char *func)

{
  undefined4 uVar1;
  int iVar2;
  
  if (func == (char *)0x0) {
    iVar2 = 0;
  }
  else {
    uVar1 = GetDMScriptRoot();
    iVar2 = FUN_0070e9fc(uVar1,func);
    if (iVar2 == 0) {
      iVar2 = 0;
    }
    else {
      iVar2 = *(int *)(iVar2 + 0x14);
    }
  }
  return iVar2;
}


// ====================================================================== //
// addr:      006c43d8
// name:      GetAddrGlobal
// signature: DWS-native: function GetAddrGlobal(const keyclass, keyvar: String): Integer
// body_size: 23
// callers (0): (none)
// callees (2): FUN_0070aaf0, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetAddrGlobal(const keyclass, keyvar: String): Integer */

int __stdcall GetAddrGlobal(char *keyclass,char *keyvar)

{
  undefined4 uVar1;
  int iVar2;
  
  uVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070aaf0(uVar1,keyclass,keyvar);
  return iVar2;
}


// ====================================================================== //
// addr:      006c43f0
// name:      GetAddrInteger
// signature: DWS-native: function GetAddrInteger(var v: Integer): Integer
// body_size: 10
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetAddrInteger(var v: Integer): Integer */

int __stdcall GetAddrInteger(int *v)

{
  return (int)v;
}


// ====================================================================== //
// addr:      006c4420
// name:      GetAddrPointer
// signature: DWS-native: function GetAddrPointer(var v: Pointer): Integer
// body_size: 10
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetAddrPointer(var v: Pointer): Integer */

int __stdcall GetAddrPointer(undefined **v)

{
  return (int)v;
}


// ====================================================================== //
// addr:      006c4408
// name:      GetAddrString
// signature: DWS-native: function GetAddrString(var v: String): Integer
// body_size: 10
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetAddrString(var v: String): Integer */

int __stdcall GetAddrString(char **v)

{
  return (int)v;
}


// ====================================================================== //
// addr:      006c4444
// name:      GetAddrWord
// signature: DWS-native: function GetAddrWord(var v: Word): Integer
// body_size: 10
// callers (0): (none)
// callees (0): (none)
// ====================================================================== //


/* DWS-native: function GetAddrWord(var v: Word): Integer */

int __stdcall GetAddrWord(ushort *v)

{
  return (int)v;
}


