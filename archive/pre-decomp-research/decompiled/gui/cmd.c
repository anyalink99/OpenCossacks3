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
//   callees: FUN_00849334, FUN_00869c40, GetDMScriptRoot, GetGUIRoot, _Collection_Count


/* DWS-native: function GetGUICmdButtonHandleByCmdIndex(cmdindex: Integer): Integer */

int __stdcall GetGUICmdButtonHandleByCmdIndex(int cmdindex)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  undefined *puVar3;
  
  if (-1 < cmdindex) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = _Collection_Count(*(TCollection_Internal **)
                               (*(int *)&pDVar1->submanager->field_0x68 + 0xf4));
    if (cmdindex < iVar2) {
      pDVar1 = GetDMScriptRoot();
      iVar2 = FUN_00849334(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x68 + 0xf4),cmdindex)
      ;
      pDVar1 = GetDMScriptRoot();
      puVar3 = GetGUIRoot((undefined *)pDVar1->submanager);
      iVar2 = FUN_00869c40(*(undefined4 *)(puVar3 + 0x2b8),*(undefined4 *)(iVar2 + 0x14));
      return iVar2;
    }
  }
  return 0;
}


// --- GetGUICmdButtonNameByCmdIndex  @006773b0  body=98  c=0/4 ---
//   callees: FUN_00849334, GetDMScriptRoot, _Collection_Count, _System_LStrAsg


/* DWS-native: function GetGUICmdButtonNameByCmdIndex(cmdindex: Integer): String */

char * __stdcall GetGUICmdButtonNameByCmdIndex(int cmdindex)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  int in_stack_00000008;
  
  if (-1 < in_stack_00000008) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = _Collection_Count(*(TCollection_Internal **)
                               (*(int *)&pDVar1->submanager->field_0x68 + 0xf4));
    if (in_stack_00000008 < iVar2) {
      pDVar1 = GetDMScriptRoot();
      iVar2 = FUN_00849334(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x68 + 0xf4),
                           in_stack_00000008);
      _System_LStrAsg((char **)cmdindex,*(char **)(iVar2 + 0x14));
      return (char *)cmdindex;
    }
  }
  _System_LStrAsg((char **)cmdindex,*(char **)PTR_DAT_008fc930);
  return (char *)cmdindex;
}


// --- GetGUICmdCount  @006772b0  body=23  c=0/2 ---
//   callees: GetDMScriptRoot, _Collection_Count


/* DWS-native: function GetGUICmdCount(): Integer */

int __stdcall GetGUICmdCount(void)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = _Collection_Count(*(TCollection_Internal **)
                             (*(int *)&pDVar1->submanager->field_0x68 + 0xf4));
  return iVar2;
}


// --- GetGUICmdEnabledByCmdIndex  @00677460  body=73  c=0/3 ---
//   callees: FUN_00849334, GetDMScriptRoot, _Collection_Count


/* DWS-native: function GetGUICmdEnabledByCmdIndex(cmdindex: Integer): Boolean */

bool __stdcall GetGUICmdEnabledByCmdIndex(int cmdindex)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  if (-1 < cmdindex) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = _Collection_Count(*(TCollection_Internal **)
                               (*(int *)&pDVar1->submanager->field_0x68 + 0xf4));
    if (cmdindex < iVar2) {
      pDVar1 = GetDMScriptRoot();
      iVar2 = FUN_00849334(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x68 + 0xf4),cmdindex)
      ;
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
  DMScriptRoot *pDVar1;
  int iVar2;
  
  pDVar1 = GetDMScriptRoot();
  iVar2 = FUN_008493c8(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x68 + 0xf4),cmdname);
  return iVar2;
}


// --- GetGUICmdNameByCmdIndex  @0067734c  body=98  c=0/4 ---
//   callees: FUN_00849334, GetDMScriptRoot, _Collection_Count, _System_LStrAsg


/* DWS-native: function GetGUICmdNameByCmdIndex(cmdindex: Integer): String */

char * __stdcall GetGUICmdNameByCmdIndex(int cmdindex)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  int in_stack_00000008;
  
  if (-1 < in_stack_00000008) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = _Collection_Count(*(TCollection_Internal **)
                               (*(int *)&pDVar1->submanager->field_0x68 + 0xf4));
    if (in_stack_00000008 < iVar2) {
      pDVar1 = GetDMScriptRoot();
      iVar2 = FUN_00849334(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x68 + 0xf4),
                           in_stack_00000008);
      _System_LStrAsg((char **)cmdindex,*(char **)(iVar2 + 0xc));
      return (char *)cmdindex;
    }
  }
  _System_LStrAsg((char **)cmdindex,*(char **)PTR_DAT_008fc930);
  return (char *)cmdindex;
}


// --- GetGUICmdStateNameByCmdIndex  @006774ac  body=98  c=0/4 ---
//   callees: FUN_00849334, GetDMScriptRoot, _Collection_Count, _System_LStrAsg


/* DWS-native: function GetGUICmdStateNameByCmdIndex(cmdindex: Integer): String */

char * __stdcall GetGUICmdStateNameByCmdIndex(int cmdindex)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  int in_stack_00000008;
  
  if (-1 < in_stack_00000008) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = _Collection_Count(*(TCollection_Internal **)
                               (*(int *)&pDVar1->submanager->field_0x68 + 0xf4));
    if (in_stack_00000008 < iVar2) {
      pDVar1 = GetDMScriptRoot();
      iVar2 = FUN_00849334(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x68 + 0xf4),
                           in_stack_00000008);
      _System_LStrAsg((char **)cmdindex,*(char **)(iVar2 + 0x48));
      return (char *)cmdindex;
    }
  }
  _System_LStrAsg((char **)cmdindex,*(char **)PTR_DAT_008fc930);
  return (char *)cmdindex;
}


// --- GetGUICmdStateRunByCmdIndex  @00677510  body=73  c=0/3 ---
//   callees: FUN_00849334, GetDMScriptRoot, _Collection_Count


/* DWS-native: function GetGUICmdStateRunByCmdIndex(cmdindex: Integer): Boolean */

bool __stdcall GetGUICmdStateRunByCmdIndex(int cmdindex)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  if (-1 < cmdindex) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = _Collection_Count(*(TCollection_Internal **)
                               (*(int *)&pDVar1->submanager->field_0x68 + 0xf4));
    if (cmdindex < iVar2) {
      pDVar1 = GetDMScriptRoot();
      iVar2 = FUN_00849334(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x68 + 0xf4),cmdindex)
      ;
      return (bool)*(undefined1 *)(iVar2 + 0x4c);
    }
  }
  return false;
}


// --- GetGUICmdVisibleByCmdIndex  @00677414  body=73  c=0/3 ---
//   callees: FUN_00849334, GetDMScriptRoot, _Collection_Count


/* DWS-native: function GetGUICmdVisibleByCmdIndex(cmdindex: Integer): Boolean */

bool __stdcall GetGUICmdVisibleByCmdIndex(int cmdindex)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  if (-1 < cmdindex) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = _Collection_Count(*(TCollection_Internal **)
                               (*(int *)&pDVar1->submanager->field_0x68 + 0xf4));
    if (cmdindex < iVar2) {
      pDVar1 = GetDMScriptRoot();
      iVar2 = FUN_00849334(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x68 + 0xf4),cmdindex)
      ;
      return (bool)*(undefined1 *)(iVar2 + 0x19);
    }
  }
  return false;
}


// --- SetGUICmdStateNameByCmdIndex  @0067755c  body=77  c=0/4 ---
//   callees: FUN_00849334, GetDMScriptRoot, _Collection_Count, _System_LStrAsg


/* DWS-native: procedure SetGUICmdStateNameByCmdIndex(cmdindex: Integer; const value: String) */

void __stdcall SetGUICmdStateNameByCmdIndex(int cmdindex,char *value)

{
  DMScriptRoot *pDVar1;
  int iVar2;
  
  if (-1 < cmdindex) {
    pDVar1 = GetDMScriptRoot();
    iVar2 = _Collection_Count(*(TCollection_Internal **)
                               (*(int *)&pDVar1->submanager->field_0x68 + 0xf4));
    if (cmdindex < iVar2) {
      pDVar1 = GetDMScriptRoot();
      iVar2 = FUN_00849334(*(undefined4 *)(*(int *)&pDVar1->submanager->field_0x68 + 0xf4),cmdindex)
      ;
      _System_LStrAsg((char **)(iVar2 + 0x48),value);
    }
  }
  return;
}


