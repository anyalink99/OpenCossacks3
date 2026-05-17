// =============================================================== //
// Bucket: gui/cmd
// Functions: 10
// =============================================================== //
//
// Table of contents:
//   GetGUICmdButtonHandleByCmdIndex                              @ 006772c8  body=99, callers=0
//   GetGUICmdButtonNameByCmdIndex                                @ 006773b0  body=98, callers=0
//   GetGUICmdCount                                               @ 006772b0  body=23, callers=0
//   GetGUICmdEnabledByCmdIndex                                   @ 00677460  body=73, callers=0
//   GetGUICmdIndexByCmdName                                      @ 0067732c  body=32, callers=0
//   GetGUICmdNameByCmdIndex                                      @ 0067734c  body=98, callers=0
//   GetGUICmdStateNameByCmdIndex                                 @ 006774ac  body=98, callers=0
//   GetGUICmdStateRunByCmdIndex                                  @ 00677510  body=73, callers=0
//   GetGUICmdVisibleByCmdIndex                                   @ 00677414  body=73, callers=0
//   SetGUICmdStateNameByCmdIndex                                 @ 0067755c  body=77, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      006772c8
// name:      GetGUICmdButtonHandleByCmdIndex
// signature: DWS-native: function GetGUICmdButtonHandleByCmdIndex(cmdindex: Integer): Integer
// body_size: 99
// callers (0): (none)
// callees (5): FUN_00425ddc, FUN_00710248, FUN_00849334, FUN_00869c40, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUICmdButtonHandleByCmdIndex(cmdindex: Integer): Integer */

int __stdcall GetGUICmdButtonHandleByCmdIndex(int cmdindex)

{
  int iVar1;
  int iVar2;
  
  if (-1 < cmdindex) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_00425ddc(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0xf4));
    if (cmdindex < iVar1) {
      iVar1 = GetDMScriptRoot();
      iVar1 = FUN_00849334(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0xf4),cmdindex)
      ;
      iVar2 = GetDMScriptRoot();
      iVar2 = FUN_00710248(*(undefined4 *)(iVar2 + 0x4c));
      iVar1 = FUN_00869c40(*(undefined4 *)(iVar2 + 0x2b8),*(undefined4 *)(iVar1 + 0x14));
      return iVar1;
    }
  }
  return 0;
}


// ====================================================================== //
// addr:      006773b0
// name:      GetGUICmdButtonNameByCmdIndex
// signature: DWS-native: function GetGUICmdButtonNameByCmdIndex(cmdindex: Integer): String
// body_size: 98
// callers (0): (none)
// callees (4): FUN_00405454, FUN_00425ddc, FUN_00849334, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUICmdButtonNameByCmdIndex(cmdindex: Integer): String */

char * __stdcall GetGUICmdButtonNameByCmdIndex(int cmdindex)

{
  int iVar1;
  char *pcVar2;
  int in_stack_00000008;
  
  if (-1 < in_stack_00000008) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_00425ddc(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0xf4));
    if (in_stack_00000008 < iVar1) {
      iVar1 = GetDMScriptRoot();
      iVar1 = FUN_00849334(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0xf4),
                           in_stack_00000008);
      pcVar2 = (char *)FUN_00405454(cmdindex,*(undefined4 *)(iVar1 + 0x14));
      return pcVar2;
    }
  }
  pcVar2 = (char *)FUN_00405454(cmdindex,*(undefined4 *)PTR_DAT_008fc930);
  return pcVar2;
}


// ====================================================================== //
// addr:      006772b0
// name:      GetGUICmdCount
// signature: DWS-native: function GetGUICmdCount(): Integer
// body_size: 23
// callers (0): (none)
// callees (2): FUN_00425ddc, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUICmdCount(): Integer */

int __stdcall GetGUICmdCount(void)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_00425ddc(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0xf4));
  return iVar1;
}


// ====================================================================== //
// addr:      00677460
// name:      GetGUICmdEnabledByCmdIndex
// signature: DWS-native: function GetGUICmdEnabledByCmdIndex(cmdindex: Integer): Boolean
// body_size: 73
// callers (0): (none)
// callees (3): FUN_00425ddc, FUN_00849334, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUICmdEnabledByCmdIndex(cmdindex: Integer): Boolean */

bool __stdcall GetGUICmdEnabledByCmdIndex(int cmdindex)

{
  int iVar1;
  
  if (-1 < cmdindex) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_00425ddc(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0xf4));
    if (cmdindex < iVar1) {
      iVar1 = GetDMScriptRoot();
      iVar1 = FUN_00849334(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0xf4),cmdindex)
      ;
      return (bool)*(undefined1 *)(iVar1 + 0x18);
    }
  }
  return false;
}


// ====================================================================== //
// addr:      0067732c
// name:      GetGUICmdIndexByCmdName
// signature: DWS-native: function GetGUICmdIndexByCmdName(const cmdname: String): Integer
// body_size: 32
// callers (0): (none)
// callees (2): FUN_008493c8, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUICmdIndexByCmdName(const cmdname: String): Integer */

int __stdcall GetGUICmdIndexByCmdName(char *cmdname)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  iVar1 = FUN_008493c8(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0xf4),cmdname);
  return iVar1;
}


// ====================================================================== //
// addr:      0067734c
// name:      GetGUICmdNameByCmdIndex
// signature: DWS-native: function GetGUICmdNameByCmdIndex(cmdindex: Integer): String
// body_size: 98
// callers (0): (none)
// callees (4): FUN_00405454, FUN_00425ddc, FUN_00849334, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUICmdNameByCmdIndex(cmdindex: Integer): String */

char * __stdcall GetGUICmdNameByCmdIndex(int cmdindex)

{
  int iVar1;
  char *pcVar2;
  int in_stack_00000008;
  
  if (-1 < in_stack_00000008) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_00425ddc(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0xf4));
    if (in_stack_00000008 < iVar1) {
      iVar1 = GetDMScriptRoot();
      iVar1 = FUN_00849334(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0xf4),
                           in_stack_00000008);
      pcVar2 = (char *)FUN_00405454(cmdindex,*(undefined4 *)(iVar1 + 0xc));
      return pcVar2;
    }
  }
  pcVar2 = (char *)FUN_00405454(cmdindex,*(undefined4 *)PTR_DAT_008fc930);
  return pcVar2;
}


// ====================================================================== //
// addr:      006774ac
// name:      GetGUICmdStateNameByCmdIndex
// signature: DWS-native: function GetGUICmdStateNameByCmdIndex(cmdindex: Integer): String
// body_size: 98
// callers (0): (none)
// callees (4): FUN_00405454, FUN_00425ddc, FUN_00849334, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUICmdStateNameByCmdIndex(cmdindex: Integer): String */

char * __stdcall GetGUICmdStateNameByCmdIndex(int cmdindex)

{
  int iVar1;
  char *pcVar2;
  int in_stack_00000008;
  
  if (-1 < in_stack_00000008) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_00425ddc(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0xf4));
    if (in_stack_00000008 < iVar1) {
      iVar1 = GetDMScriptRoot();
      iVar1 = FUN_00849334(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0xf4),
                           in_stack_00000008);
      pcVar2 = (char *)FUN_00405454(cmdindex,*(undefined4 *)(iVar1 + 0x48));
      return pcVar2;
    }
  }
  pcVar2 = (char *)FUN_00405454(cmdindex,*(undefined4 *)PTR_DAT_008fc930);
  return pcVar2;
}


// ====================================================================== //
// addr:      00677510
// name:      GetGUICmdStateRunByCmdIndex
// signature: DWS-native: function GetGUICmdStateRunByCmdIndex(cmdindex: Integer): Boolean
// body_size: 73
// callers (0): (none)
// callees (3): FUN_00425ddc, FUN_00849334, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUICmdStateRunByCmdIndex(cmdindex: Integer): Boolean */

bool __stdcall GetGUICmdStateRunByCmdIndex(int cmdindex)

{
  int iVar1;
  
  if (-1 < cmdindex) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_00425ddc(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0xf4));
    if (cmdindex < iVar1) {
      iVar1 = GetDMScriptRoot();
      iVar1 = FUN_00849334(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0xf4),cmdindex)
      ;
      return (bool)*(undefined1 *)(iVar1 + 0x4c);
    }
  }
  return false;
}


// ====================================================================== //
// addr:      00677414
// name:      GetGUICmdVisibleByCmdIndex
// signature: DWS-native: function GetGUICmdVisibleByCmdIndex(cmdindex: Integer): Boolean
// body_size: 73
// callers (0): (none)
// callees (3): FUN_00425ddc, FUN_00849334, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: function GetGUICmdVisibleByCmdIndex(cmdindex: Integer): Boolean */

bool __stdcall GetGUICmdVisibleByCmdIndex(int cmdindex)

{
  int iVar1;
  
  if (-1 < cmdindex) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_00425ddc(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0xf4));
    if (cmdindex < iVar1) {
      iVar1 = GetDMScriptRoot();
      iVar1 = FUN_00849334(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0xf4),cmdindex)
      ;
      return (bool)*(undefined1 *)(iVar1 + 0x19);
    }
  }
  return false;
}


// ====================================================================== //
// addr:      0067755c
// name:      SetGUICmdStateNameByCmdIndex
// signature: DWS-native: procedure SetGUICmdStateNameByCmdIndex(cmdindex: Integer; const value: String)
// body_size: 77
// callers (0): (none)
// callees (4): FUN_00405454, FUN_00425ddc, FUN_00849334, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure SetGUICmdStateNameByCmdIndex(cmdindex: Integer; const value: String) */

void __stdcall SetGUICmdStateNameByCmdIndex(int cmdindex,char *value)

{
  int iVar1;
  
  if (-1 < cmdindex) {
    iVar1 = GetDMScriptRoot();
    iVar1 = FUN_00425ddc(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0xf4));
    if (cmdindex < iVar1) {
      iVar1 = GetDMScriptRoot();
      iVar1 = FUN_00849334(*(undefined4 *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x68) + 0xf4),cmdindex)
      ;
      FUN_00405454(iVar1 + 0x48,value);
    }
  }
  return;
}


