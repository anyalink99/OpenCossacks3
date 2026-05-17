// =============================================================== //
// Bucket: reg
// Functions: 10
// =============================================================== //
//
// Table of contents:
//   RegExprCreate                                                @ 0060fb84  body=35, callers=0
//   RegExprExec                                                  @ 0060fbfc  body=47, callers=0
//   RegExprExecNext                                              @ 0060fc6c  body=44, callers=0
//   RegExprExecPos                                               @ 0060fc2c  body=61, callers=0
//   RegExprExpression                                            @ 0060fbd0  body=43, callers=0
//   RegExprFree                                                  @ 0060fba8  body=40, callers=0
//   RegExprMatch                                                 @ 0060fd24  body=59, callers=0
//   RegExprMatchCount                                            @ 0060fc98  body=44, callers=0
//   RegExprMatchLen                                              @ 0060fcf4  body=47, callers=0
//   RegExprMatchPos                                              @ 0060fcc4  body=47, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      0060fb84
// name:      RegExprCreate
// signature: DWS-native: function RegExprCreate(const expression: String): Integer
// body_size: 35
// callers (0): (none)
// callees (2): FUN_004ab874, FUN_004ab9ec
// ====================================================================== //


/* DWS-native: function RegExprCreate(const expression: String): Integer */

int __stdcall RegExprCreate(char *expression)

{
  int iVar1;
  
  iVar1 = FUN_004ab874(&PTR_FUN_004aace4,1);
  FUN_004ab9ec(iVar1,expression);
  return iVar1;
}


// ====================================================================== //
// addr:      0060fbfc
// name:      RegExprExec
// signature: DWS-native: function RegExprExec(const reghnd: Integer; const input: String): Boolean
// body_size: 47
// callers (0): (none)
// callees (2): FUN_0040470c, FUN_004aebfc
// ====================================================================== //


/* DWS-native: function RegExprExec(const reghnd: Integer; const input: String): Boolean */

bool __stdcall RegExprExec(int reghnd,char *input)

{
  char cVar1;
  undefined1 uVar2;
  
  if ((reghnd != 0) && (cVar1 = FUN_0040470c(reghnd,&PTR_FUN_004aace4), cVar1 != '\0')) {
    uVar2 = FUN_004aebfc(reghnd,input);
    return (bool)uVar2;
  }
  return false;
}


// ====================================================================== //
// addr:      0060fc6c
// name:      RegExprExecNext
// signature: DWS-native: function RegExprExecNext(const reghnd: Integer): Boolean
// body_size: 44
// callers (0): (none)
// callees (2): FUN_0040470c, FUN_004aeda0
// ====================================================================== //


/* DWS-native: function RegExprExecNext(const reghnd: Integer): Boolean */

bool __stdcall RegExprExecNext(int reghnd)

{
  char cVar1;
  undefined1 uVar2;
  
  if ((reghnd != 0) && (cVar1 = FUN_0040470c(reghnd,&PTR_FUN_004aace4), cVar1 != '\0')) {
    uVar2 = FUN_004aeda0(reghnd);
    return (bool)uVar2;
  }
  return false;
}


// ====================================================================== //
// addr:      0060fc2c
// name:      RegExprExecPos
// signature: DWS-native: function RegExprExecPos(const reghnd: Integer; const input: String; offset: Integer): Boolean
// body_size: 61
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_004aede0, FUN_004aede8
// ====================================================================== //


/* DWS-native: function RegExprExecPos(const reghnd: Integer; const input: String; offset: Integer):
   Boolean */

bool __stdcall RegExprExecPos(int reghnd,char *input,int offset)

{
  char cVar1;
  undefined1 uVar2;
  
  if ((reghnd != 0) && (cVar1 = FUN_0040470c(reghnd,&PTR_FUN_004aace4), cVar1 != '\0')) {
    FUN_004aede8(reghnd,input);
    uVar2 = FUN_004aede0(reghnd,offset);
    return (bool)uVar2;
  }
  return false;
}


// ====================================================================== //
// addr:      0060fbd0
// name:      RegExprExpression
// signature: DWS-native: procedure RegExprExpression(const reghnd: Integer; const expression: String)
// body_size: 43
// callers (0): (none)
// callees (2): FUN_0040470c, FUN_004ab9ec
// ====================================================================== //


/* DWS-native: procedure RegExprExpression(const reghnd: Integer; const expression: String) */

void __stdcall RegExprExpression(int reghnd,char *expression)

{
  char cVar1;
  
  if (reghnd != 0) {
    cVar1 = FUN_0040470c(reghnd,&PTR_FUN_004aace4);
    if (cVar1 != '\0') {
      FUN_004ab9ec(reghnd,expression);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0060fba8
// name:      RegExprFree
// signature: DWS-native: procedure RegExprFree(const reghnd: Integer)
// body_size: 40
// callers (0): (none)
// callees (2): FUN_00404574, FUN_0040470c
// ====================================================================== //


/* DWS-native: procedure RegExprFree(const reghnd: Integer) */

void __stdcall RegExprFree(int reghnd)

{
  char cVar1;
  
  if (reghnd != 0) {
    cVar1 = FUN_0040470c(reghnd,&PTR_FUN_004aace4);
    if (cVar1 != '\0') {
      FUN_00404574(reghnd);
    }
  }
  return;
}


// ====================================================================== //
// addr:      0060fd24
// name:      RegExprMatch
// signature: DWS-native: function RegExprMatch(const reghnd, idx: Integer): String
// body_size: 59
// callers (0): (none)
// callees (3): FUN_0040470c, FUN_00405400, FUN_004abb24
// ====================================================================== //


/* DWS-native: function RegExprMatch(const reghnd, idx: Integer): String */

char * __stdcall RegExprMatch(int reghnd,int idx)

{
  char cVar1;
  char *pcVar2;
  undefined4 in_stack_0000000c;
  
  if ((idx != 0) && (cVar1 = FUN_0040470c(idx,&PTR_FUN_004aace4), cVar1 != '\0')) {
    pcVar2 = (char *)FUN_004abb24(idx,in_stack_0000000c,reghnd);
    return pcVar2;
  }
  pcVar2 = (char *)FUN_00405400(reghnd);
  return pcVar2;
}


// ====================================================================== //
// addr:      0060fc98
// name:      RegExprMatchCount
// signature: DWS-native: function RegExprMatchCount(const reghnd: Integer): Integer
// body_size: 44
// callers (0): (none)
// callees (2): FUN_0040470c, FUN_004aba94
// ====================================================================== //


/* DWS-native: function RegExprMatchCount(const reghnd: Integer): Integer */

int __stdcall RegExprMatchCount(int reghnd)

{
  char cVar1;
  int iVar2;
  
  if ((reghnd != 0) && (cVar1 = FUN_0040470c(reghnd,&PTR_FUN_004aace4), cVar1 != '\0')) {
    iVar2 = FUN_004aba94(reghnd);
    return iVar2;
  }
  return 0;
}


// ====================================================================== //
// addr:      0060fcf4
// name:      RegExprMatchLen
// signature: DWS-native: function RegExprMatchLen(const reghnd, idx: Integer): Integer
// body_size: 47
// callers (0): (none)
// callees (2): FUN_0040470c, FUN_004abaf4
// ====================================================================== //


/* DWS-native: function RegExprMatchLen(const reghnd, idx: Integer): Integer */

int __stdcall RegExprMatchLen(int reghnd,int idx)

{
  char cVar1;
  int iVar2;
  
  if ((reghnd != 0) && (cVar1 = FUN_0040470c(reghnd,&PTR_FUN_004aace4), cVar1 != '\0')) {
    iVar2 = FUN_004abaf4(reghnd,idx);
    return iVar2;
  }
  return 0;
}


// ====================================================================== //
// addr:      0060fcc4
// name:      RegExprMatchPos
// signature: DWS-native: function RegExprMatchPos(const reghnd, idx: Integer): Integer
// body_size: 47
// callers (0): (none)
// callees (2): FUN_0040470c, FUN_004abac0
// ====================================================================== //


/* DWS-native: function RegExprMatchPos(const reghnd, idx: Integer): Integer */

int __stdcall RegExprMatchPos(int reghnd,int idx)

{
  char cVar1;
  int iVar2;
  
  if ((reghnd != 0) && (cVar1 = FUN_0040470c(reghnd,&PTR_FUN_004aace4), cVar1 != '\0')) {
    iVar2 = FUN_004abac0(reghnd,idx);
    return iVar2;
  }
  return 0;
}


