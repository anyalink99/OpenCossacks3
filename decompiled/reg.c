// =============================================================== //
// Bucket: reg
// Functions: 10
// =============================================================== //
//
// Table of contents:
//   RegExprCreate                                                @ 0060fb84  body=35, c=0/2
//   RegExprExec                                                  @ 0060fbfc  body=47, c=0/2
//   RegExprExecNext                                              @ 0060fc6c  body=44, c=0/2
//   RegExprExecPos                                               @ 0060fc2c  body=61, c=0/3
//   RegExprExpression                                            @ 0060fbd0  body=43, c=0/2
//   RegExprFree                                                  @ 0060fba8  body=40, c=0/2
//   RegExprMatch                                                 @ 0060fd24  body=59, c=0/3
//   RegExprMatchCount                                            @ 0060fc98  body=44, c=0/2
//   RegExprMatchLen                                              @ 0060fcf4  body=47, c=0/2
//   RegExprMatchPos                                              @ 0060fcc4  body=47, c=0/2
//
// =============================================================== //

// --- RegExprCreate  @0060fb84  body=35  c=0/2 ---
//   callees: FUN_004ab874, FUN_004ab9ec


/* DWS-native: function RegExprCreate(const expression: String): Integer */

int __stdcall RegExprCreate(char *expression)

{
  int iVar1;
  
  iVar1 = FUN_004ab874(&PTR_FUN_004aace4,1);
  FUN_004ab9ec(iVar1,expression);
  return iVar1;
}


// --- RegExprExec  @0060fbfc  body=47  c=0/2 ---
//   callees: FUN_004aebfc, _System_IsClass


/* DWS-native: function RegExprExec(const reghnd: Integer; const input: String): Boolean */

bool __stdcall RegExprExec(int reghnd,char *input)

{
  bool bVar1;
  undefined1 uVar2;
  
  if ((reghnd != 0) &&
     (bVar1 = _System_IsClass((undefined *)reghnd,(undefined *)&PTR_FUN_004aace4), bVar1)) {
    uVar2 = FUN_004aebfc(reghnd,input);
    return (bool)uVar2;
  }
  return false;
}


// --- RegExprExecNext  @0060fc6c  body=44  c=0/2 ---
//   callees: FUN_004aeda0, _System_IsClass


/* DWS-native: function RegExprExecNext(const reghnd: Integer): Boolean */

bool __stdcall RegExprExecNext(int reghnd)

{
  bool bVar1;
  undefined1 uVar2;
  
  if ((reghnd != 0) &&
     (bVar1 = _System_IsClass((undefined *)reghnd,(undefined *)&PTR_FUN_004aace4), bVar1)) {
    uVar2 = FUN_004aeda0(reghnd);
    return (bool)uVar2;
  }
  return false;
}


// --- RegExprExecPos  @0060fc2c  body=61  c=0/3 ---
//   callees: FUN_004aede0, FUN_004aede8, _System_IsClass


/* DWS-native: function RegExprExecPos(const reghnd: Integer; const input: String; offset: Integer):
   Boolean */

bool __stdcall RegExprExecPos(int reghnd,char *input,int offset)

{
  bool bVar1;
  undefined1 uVar2;
  
  if ((reghnd != 0) &&
     (bVar1 = _System_IsClass((undefined *)reghnd,(undefined *)&PTR_FUN_004aace4), bVar1)) {
    FUN_004aede8(reghnd,input);
    uVar2 = FUN_004aede0(reghnd,offset);
    return (bool)uVar2;
  }
  return false;
}


// --- RegExprExpression  @0060fbd0  body=43  c=0/2 ---
//   callees: FUN_004ab9ec, _System_IsClass


/* DWS-native: procedure RegExprExpression(const reghnd: Integer; const expression: String) */

void __stdcall RegExprExpression(int reghnd,char *expression)

{
  bool bVar1;
  
  if (reghnd != 0) {
    bVar1 = _System_IsClass((undefined *)reghnd,(undefined *)&PTR_FUN_004aace4);
    if (bVar1) {
      FUN_004ab9ec(reghnd,expression);
    }
  }
  return;
}


// --- RegExprFree  @0060fba8  body=40  c=0/2 ---
//   callees: _System_IsClass, _TObject_Free


/* DWS-native: procedure RegExprFree(const reghnd: Integer) */

void __stdcall RegExprFree(int reghnd)

{
  bool bVar1;
  
  if (reghnd != 0) {
    bVar1 = _System_IsClass((undefined *)reghnd,(undefined *)&PTR_FUN_004aace4);
    if (bVar1) {
      _TObject_Free((undefined *)reghnd);
    }
  }
  return;
}


// --- RegExprMatch  @0060fd24  body=59  c=0/3 ---
//   callees: FUN_004abb24, _System_IsClass, _System_LStrClr


/* DWS-native: function RegExprMatch(const reghnd, idx: Integer): String */

char * __stdcall RegExprMatch(int reghnd,int idx)

{
  bool bVar1;
  char *pcVar2;
  undefined4 in_stack_0000000c;
  
  if ((idx != 0) &&
     (bVar1 = _System_IsClass((undefined *)idx,(undefined *)&PTR_FUN_004aace4), bVar1)) {
    pcVar2 = (char *)FUN_004abb24(idx,in_stack_0000000c,reghnd);
    return pcVar2;
  }
  pcVar2 = _System_LStrClr((char **)reghnd);
  return pcVar2;
}


// --- RegExprMatchCount  @0060fc98  body=44  c=0/2 ---
//   callees: FUN_004aba94, _System_IsClass


/* DWS-native: function RegExprMatchCount(const reghnd: Integer): Integer */

int __stdcall RegExprMatchCount(int reghnd)

{
  bool bVar1;
  int iVar2;
  
  if ((reghnd != 0) &&
     (bVar1 = _System_IsClass((undefined *)reghnd,(undefined *)&PTR_FUN_004aace4), bVar1)) {
    iVar2 = FUN_004aba94(reghnd);
    return iVar2;
  }
  return 0;
}


// --- RegExprMatchLen  @0060fcf4  body=47  c=0/2 ---
//   callees: FUN_004abaf4, _System_IsClass


/* DWS-native: function RegExprMatchLen(const reghnd, idx: Integer): Integer */

int __stdcall RegExprMatchLen(int reghnd,int idx)

{
  bool bVar1;
  int iVar2;
  
  if ((reghnd != 0) &&
     (bVar1 = _System_IsClass((undefined *)reghnd,(undefined *)&PTR_FUN_004aace4), bVar1)) {
    iVar2 = FUN_004abaf4(reghnd,idx);
    return iVar2;
  }
  return 0;
}


// --- RegExprMatchPos  @0060fcc4  body=47  c=0/2 ---
//   callees: FUN_004abac0, _System_IsClass


/* DWS-native: function RegExprMatchPos(const reghnd, idx: Integer): Integer */

int __stdcall RegExprMatchPos(int reghnd,int idx)

{
  bool bVar1;
  int iVar2;
  
  if ((reghnd != 0) &&
     (bVar1 = _System_IsClass((undefined *)reghnd,(undefined *)&PTR_FUN_004aace4), bVar1)) {
    iVar2 = FUN_004abac0(reghnd,idx);
    return iVar2;
  }
  return 0;
}


