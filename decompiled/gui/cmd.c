// =============================================================== //
// Bucket: gui/cmd
// Functions: 10
// =============================================================== //
//
// Table of contents:
//   GetGUICmdButtonHandleByCmdIndex                              @ 006772c8  body=99, c=0/5
//   GetGUICmdButtonNameByCmdIndex                                @ 006773b0  body=98, c=0/4
//   GetGUICmdCount                                               @ 006772b0  body=23, c=0/2
//   GetGUICmdEnabledByCmdIndex                                   @ 00677460  body=73, c=0/3
//   GetGUICmdIndexByCmdName                                      @ 0067732c  body=32, c=0/2
//   GetGUICmdNameByCmdIndex                                      @ 0067734c  body=98, c=0/4
//   GetGUICmdStateNameByCmdIndex                                 @ 006774ac  body=98, c=0/4
//   GetGUICmdStateRunByCmdIndex                                  @ 00677510  body=73, c=0/3
//   GetGUICmdVisibleByCmdIndex                                   @ 00677414  body=73, c=0/3
//   SetGUICmdStateNameByCmdIndex                                 @ 0067755c  body=77, c=0/4
//
// =============================================================== //

// --- GetGUICmdButtonHandleByCmdIndex  @006772c8  body=99  c=0/5 ---
//   callees: FUN_00425ddc, FUN_00849334, FUN_00869c40, GetDMScriptRoot, GetGUIRoot


/* DWS-native: function GetGUICmdButtonHandleByCmdIndex(cmdindex: Integer): Integer */

int __stdcall GetGUICmdButtonHandleByCmdIndex(int cmdindex)

{
  undefined *puVar1;
  int iVar2;
  
  if (-1 < cmdindex) {
    puVar1 = GetDMScriptRoot();
    iVar2 = FUN_00425ddc(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x68) + 0xf4));
    if (cmdindex < iVar2) {
      puVar1 = GetDMScriptRoot();
      iVar2 = FUN_00849334(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x68) + 0xf4),cmdindex
                          );
      puVar1 = GetDMScriptRoot();
      puVar1 = GetGUIRoot(*(undefined **)(puVar1 + 0x4c));
      iVar2 = FUN_00869c40(*(undefined4 *)(puVar1 + 0x2b8),*(undefined4 *)(iVar2 + 0x14));
      return iVar2;
    }
  }
  return 0;
}


// --- GetGUICmdButtonNameByCmdIndex  @006773b0  body=98  c=0/4 ---
//   callees: FUN_00425ddc, FUN_00849334, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function GetGUICmdButtonNameByCmdIndex(cmdindex: Integer): String */

char * __stdcall GetGUICmdButtonNameByCmdIndex(int cmdindex)

{
  undefined *puVar1;
  int iVar2;
  int in_stack_00000008;
  
  if (-1 < in_stack_00000008) {
    puVar1 = GetDMScriptRoot();
    iVar2 = FUN_00425ddc(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x68) + 0xf4));
    if (in_stack_00000008 < iVar2) {
      puVar1 = GetDMScriptRoot();
      iVar2 = FUN_00849334(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x68) + 0xf4),
                           in_stack_00000008);
      _System_LStrAsg((char **)cmdindex,*(char **)(iVar2 + 0x14));
      return (char *)cmdindex;
    }
  }
  _System_LStrAsg((char **)cmdindex,*(char **)PTR_DAT_008fc930);
  return (char *)cmdindex;
}


// --- GetGUICmdCount  @006772b0  body=23  c=0/2 ---
//   callees: FUN_00425ddc, GetDMScriptRoot


/* DWS-native: function GetGUICmdCount(): Integer */

int __stdcall GetGUICmdCount(void)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_00425ddc(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x68) + 0xf4));
  return iVar2;
}


// --- GetGUICmdEnabledByCmdIndex  @00677460  body=73  c=0/3 ---
//   callees: FUN_00425ddc, FUN_00849334, GetDMScriptRoot


/* DWS-native: function GetGUICmdEnabledByCmdIndex(cmdindex: Integer): Boolean */

bool __stdcall GetGUICmdEnabledByCmdIndex(int cmdindex)

{
  undefined *puVar1;
  int iVar2;
  
  if (-1 < cmdindex) {
    puVar1 = GetDMScriptRoot();
    iVar2 = FUN_00425ddc(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x68) + 0xf4));
    if (cmdindex < iVar2) {
      puVar1 = GetDMScriptRoot();
      iVar2 = FUN_00849334(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x68) + 0xf4),cmdindex
                          );
      return (bool)*(undefined1 *)(iVar2 + 0x18);
    }
  }
  return false;
}


// --- GetGUICmdIndexByCmdName  @0067732c  body=32  c=0/2 ---
//   callees: FUN_008493c8, GetDMScriptRoot


/* DWS-native: function GetGUICmdIndexByCmdName(const cmdname: String): Integer */

int __stdcall GetGUICmdIndexByCmdName(char *cmdname)

{
  undefined *puVar1;
  int iVar2;
  
  puVar1 = GetDMScriptRoot();
  iVar2 = FUN_008493c8(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x68) + 0xf4),cmdname);
  return iVar2;
}


// --- GetGUICmdNameByCmdIndex  @0067734c  body=98  c=0/4 ---
//   callees: FUN_00425ddc, FUN_00849334, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function GetGUICmdNameByCmdIndex(cmdindex: Integer): String */

char * __stdcall GetGUICmdNameByCmdIndex(int cmdindex)

{
  undefined *puVar1;
  int iVar2;
  int in_stack_00000008;
  
  if (-1 < in_stack_00000008) {
    puVar1 = GetDMScriptRoot();
    iVar2 = FUN_00425ddc(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x68) + 0xf4));
    if (in_stack_00000008 < iVar2) {
      puVar1 = GetDMScriptRoot();
      iVar2 = FUN_00849334(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x68) + 0xf4),
                           in_stack_00000008);
      _System_LStrAsg((char **)cmdindex,*(char **)(iVar2 + 0xc));
      return (char *)cmdindex;
    }
  }
  _System_LStrAsg((char **)cmdindex,*(char **)PTR_DAT_008fc930);
  return (char *)cmdindex;
}


// --- GetGUICmdStateNameByCmdIndex  @006774ac  body=98  c=0/4 ---
//   callees: FUN_00425ddc, FUN_00849334, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: function GetGUICmdStateNameByCmdIndex(cmdindex: Integer): String */

char * __stdcall GetGUICmdStateNameByCmdIndex(int cmdindex)

{
  undefined *puVar1;
  int iVar2;
  int in_stack_00000008;
  
  if (-1 < in_stack_00000008) {
    puVar1 = GetDMScriptRoot();
    iVar2 = FUN_00425ddc(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x68) + 0xf4));
    if (in_stack_00000008 < iVar2) {
      puVar1 = GetDMScriptRoot();
      iVar2 = FUN_00849334(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x68) + 0xf4),
                           in_stack_00000008);
      _System_LStrAsg((char **)cmdindex,*(char **)(iVar2 + 0x48));
      return (char *)cmdindex;
    }
  }
  _System_LStrAsg((char **)cmdindex,*(char **)PTR_DAT_008fc930);
  return (char *)cmdindex;
}


// --- GetGUICmdStateRunByCmdIndex  @00677510  body=73  c=0/3 ---
//   callees: FUN_00425ddc, FUN_00849334, GetDMScriptRoot


/* DWS-native: function GetGUICmdStateRunByCmdIndex(cmdindex: Integer): Boolean */

bool __stdcall GetGUICmdStateRunByCmdIndex(int cmdindex)

{
  undefined *puVar1;
  int iVar2;
  
  if (-1 < cmdindex) {
    puVar1 = GetDMScriptRoot();
    iVar2 = FUN_00425ddc(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x68) + 0xf4));
    if (cmdindex < iVar2) {
      puVar1 = GetDMScriptRoot();
      iVar2 = FUN_00849334(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x68) + 0xf4),cmdindex
                          );
      return (bool)*(undefined1 *)(iVar2 + 0x4c);
    }
  }
  return false;
}


// --- GetGUICmdVisibleByCmdIndex  @00677414  body=73  c=0/3 ---
//   callees: FUN_00425ddc, FUN_00849334, GetDMScriptRoot


/* DWS-native: function GetGUICmdVisibleByCmdIndex(cmdindex: Integer): Boolean */

bool __stdcall GetGUICmdVisibleByCmdIndex(int cmdindex)

{
  undefined *puVar1;
  int iVar2;
  
  if (-1 < cmdindex) {
    puVar1 = GetDMScriptRoot();
    iVar2 = FUN_00425ddc(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x68) + 0xf4));
    if (cmdindex < iVar2) {
      puVar1 = GetDMScriptRoot();
      iVar2 = FUN_00849334(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x68) + 0xf4),cmdindex
                          );
      return (bool)*(undefined1 *)(iVar2 + 0x19);
    }
  }
  return false;
}


// --- SetGUICmdStateNameByCmdIndex  @0067755c  body=77  c=0/4 ---
//   callees: FUN_00425ddc, FUN_00849334, GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure SetGUICmdStateNameByCmdIndex(cmdindex: Integer; const value: String) */

void __stdcall SetGUICmdStateNameByCmdIndex(int cmdindex,char *value)

{
  undefined *puVar1;
  int iVar2;
  
  if (-1 < cmdindex) {
    puVar1 = GetDMScriptRoot();
    iVar2 = FUN_00425ddc(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x68) + 0xf4));
    if (cmdindex < iVar2) {
      puVar1 = GetDMScriptRoot();
      iVar2 = FUN_00849334(*(undefined4 *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x68) + 0xf4),cmdindex
                          );
      _System_LStrAsg((char **)(iVar2 + 0x48),value);
    }
  }
  return;
}


