// =============================================================== //
// Bucket: addr
// Functions: 11
// =============================================================== //
//
// Table of contents:
//   AddrToPointer                                                @ 006c44f4  body=10, c=0/0
//   GetAddrBoolean                                               @ 006c4414  body=10, c=0/0
//   GetAddrByte                                                  @ 006c442c  body=10, c=0/0
//   GetAddrChar                                                  @ 006c4438  body=10, c=0/0
//   GetAddrFloat                                                 @ 006c43fc  body=10, c=0/0
//   GetAddrFunction                                              @ 006c43ac  body=43, c=0/2
//   GetAddrGlobal                                                @ 006c43d8  body=23, c=0/2
//   GetAddrInteger                                               @ 006c43f0  body=10, c=0/0
//   GetAddrPointer                                               @ 006c4420  body=10, c=0/0
//   GetAddrString                                                @ 006c4408  body=10, c=0/0
//   GetAddrWord                                                  @ 006c4444  body=10, c=0/0
//
// =============================================================== //

// --- AddrToPointer  @006c44f4  body=10  c=0/0 ---


/* DWS-native: function AddrToPointer(const addr: Integer): Pointer */

undefined * __stdcall AddrToPointer(int addr)

{
  return (undefined *)addr;
}


// --- GetAddrBoolean  @006c4414  body=10  c=0/0 ---


/* DWS-native: function GetAddrBoolean(var v: Boolean): Integer */

int __stdcall GetAddrBoolean(bool *v)

{
  return (int)v;
}


// --- GetAddrByte  @006c442c  body=10  c=0/0 ---


/* DWS-native: function GetAddrByte(var v: Byte): Integer */

int __stdcall GetAddrByte(byte *v)

{
  return (int)v;
}


// --- GetAddrChar  @006c4438  body=10  c=0/0 ---


/* DWS-native: function GetAddrChar(var v: Char): Integer */

int __stdcall GetAddrChar(int *v)

{
  return (int)v;
}


// --- GetAddrFloat  @006c43fc  body=10  c=0/0 ---


/* DWS-native: function GetAddrFloat(var v: Float): Integer */

int __stdcall GetAddrFloat(float *v)

{
  return (int)v;
}


// --- GetAddrFunction  @006c43ac  body=43  c=0/2 ---
//   callees: FUN_0070e9fc, GetDMScriptRoot


/* DWS-native: function GetAddrFunction(const func: String): Integer */

int __stdcall GetAddrFunction(char *func)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  if (func == (char *)0x0) {
    iVar2 = 0;
  }
  else {
    pDVar1 = GetDMScriptRoot();
    iVar2 = FUN_0070e9fc(pDVar1,func);
    if (iVar2 == 0) {
      iVar2 = 0;
    }
    else {
      iVar2 = *(int *)(iVar2 + 0x14);
    }
  }
  return iVar2;
}


// --- GetAddrGlobal  @006c43d8  body=23  c=0/2 ---
//   callees: FUN_0070aaf0, GetDMScriptRoot


/* DWS-native: function GetAddrGlobal(const keyclass, keyvar: String): Integer */

int __stdcall GetAddrGlobal(char *keyclass,char *keyvar)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_0070aaf0(pDVar1,keyclass,keyvar);
  return iVar2;
}


// --- GetAddrInteger  @006c43f0  body=10  c=0/0 ---


/* DWS-native: function GetAddrInteger(var v: Integer): Integer */

int __stdcall GetAddrInteger(int *v)

{
  return (int)v;
}


// --- GetAddrPointer  @006c4420  body=10  c=0/0 ---


/* DWS-native: function GetAddrPointer(var v: Pointer): Integer */

int __stdcall GetAddrPointer(undefined **v)

{
  return (int)v;
}


// --- GetAddrString  @006c4408  body=10  c=0/0 ---


/* DWS-native: function GetAddrString(var v: String): Integer */

int __stdcall GetAddrString(char **v)

{
  return (int)v;
}


// --- GetAddrWord  @006c4444  body=10  c=0/0 ---


/* DWS-native: function GetAddrWord(var v: Word): Integer */

int __stdcall GetAddrWord(ushort *v)

{
  return (int)v;
}


