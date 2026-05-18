// =============================================================== //
// Bucket: map/set
// Functions: 11
// =============================================================== //
//
// Table of contents:
//   MapSetCustomMaskItem                                         @ 0068a2ac  body=76, c=0/2
//   MapSetCustomMaskSize                                         @ 0068a288  body=33, c=0/2
//   MapSetInfoStructReset                                        @ 0068a53c  body=27, c=0/1
//   MapSetInfoStructStore                                        @ 0068a50c  body=27, c=0/1
//   MapSetInitState                                              @ 0068a394  body=29, c=0/2
//   MapSetLoadFullState                                          @ 0068a454  body=29, c=0/2
//   MapSetLoadState                                              @ 0068a414  body=29, c=0/2
//   MapSetSaveState                                              @ 0068a3d4  body=29, c=0/2
//   MapSetStackStore                                             @ 0068a4bc  body=24, c=0/1
//   MapSetStateMachineReset                                      @ 0068a4e4  body=24, c=0/1
//   MapSetStateMachineStore                                      @ 0068a494  body=24, c=0/1
//
// =============================================================== //

// --- MapSetCustomMaskItem  @0068a2ac  body=76  c=0/2 ---
//   callees: FUN_0050fba0, FUN_0084a150


/* DWS-native: procedure MapSetCustomMaskItem(x, y : Integer; val: Boolean) */

void __stdcall MapSetCustomMaskItem(int x,int y,bool val)

{
  char cVar1;
  
  cVar1 = FUN_0050fba0(x,0,*(int *)(DAT_00904900 + 8) + -1);
  if (cVar1 != '\0') {
    cVar1 = FUN_0050fba0(y,0,*(int *)(DAT_00904900 + 0xc) + -1);
    if (cVar1 != '\0') {
      FUN_0084a150(DAT_00904900,y,x,val);
    }
  }
  return;
}


// --- MapSetCustomMaskSize  @0068a288  body=33  c=0/2 ---
//   callees: FUN_0084a188, FUN_0084a1c8


/* DWS-native: procedure MapSetCustomMaskSize(w, h : Integer) */

void __stdcall MapSetCustomMaskSize(int w,int h)

{
  FUN_0084a1c8(DAT_00904900,h,w);
  FUN_0084a188(DAT_00904900);
  return;
}


// --- MapSetInfoStructReset  @0068a53c  body=27  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure MapSetInfoStructReset(const val : Boolean) */

void __stdcall MapSetInfoStructReset(bool val)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 0x8d) = val;
  return;
}


// --- MapSetInfoStructStore  @0068a50c  body=27  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure MapSetInfoStructStore(const val : Boolean) */

void __stdcall MapSetInfoStructStore(bool val)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 0x8c) = val;
  return;
}


// --- MapSetInitState  @0068a394  body=29  c=0/2 ---
//   callees: GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure MapSetInitState(const state: String) */

void __stdcall MapSetInitState(char *state)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  _System_LStrAsg((char **)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 0x44),state);
  return;
}


// --- MapSetLoadFullState  @0068a454  body=29  c=0/2 ---
//   callees: GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure MapSetLoadFullState(const state : String) */

void __stdcall MapSetLoadFullState(char *state)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  _System_LStrAsg((char **)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 0x50),state);
  return;
}


// --- MapSetLoadState  @0068a414  body=29  c=0/2 ---
//   callees: GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure MapSetLoadState(const state : String) */

void __stdcall MapSetLoadState(char *state)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  _System_LStrAsg((char **)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 0x4c),state);
  return;
}


// --- MapSetSaveState  @0068a3d4  body=29  c=0/2 ---
//   callees: GetDMScriptRoot, _System_LStrAsg


/* DWS-native: procedure MapSetSaveState(const state : String) */

void __stdcall MapSetSaveState(char *state)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  _System_LStrAsg((char **)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 0x48),state);
  return;
}


// --- MapSetStackStore  @0068a4bc  body=24  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure MapSetStackStore(const val : Boolean) */

void __stdcall MapSetStackStore(bool val)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 0x54) = val;
  return;
}


// --- MapSetStateMachineReset  @0068a4e4  body=24  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure MapSetStateMachineReset(const val : Boolean) */

void __stdcall MapSetStateMachineReset(bool val)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 0x55) = val;
  return;
}


// --- MapSetStateMachineStore  @0068a494  body=24  c=0/1 ---
//   callees: GetDMScriptRoot


/* DWS-native: procedure MapSetStateMachineStore(const val : Boolean) */

void __stdcall MapSetStateMachineStore(bool val)

{
  undefined *puVar1;
  
  puVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)(*(int *)(puVar1 + 0x4c) + 0x5c) + 0x56) = val;
  return;
}


