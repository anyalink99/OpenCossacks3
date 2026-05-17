// =============================================================== //
// Bucket: map/set
// Functions: 11
// =============================================================== //
//
// Table of contents:
//   MapSetCustomMaskItem                                         @ 0068a2ac  body=76, callers=0
//   MapSetCustomMaskSize                                         @ 0068a288  body=33, callers=0
//   MapSetInfoStructReset                                        @ 0068a53c  body=27, callers=0
//   MapSetInfoStructStore                                        @ 0068a50c  body=27, callers=0
//   MapSetInitState                                              @ 0068a394  body=29, callers=0
//   MapSetLoadFullState                                          @ 0068a454  body=29, callers=0
//   MapSetLoadState                                              @ 0068a414  body=29, callers=0
//   MapSetSaveState                                              @ 0068a3d4  body=29, callers=0
//   MapSetStackStore                                             @ 0068a4bc  body=24, callers=0
//   MapSetStateMachineReset                                      @ 0068a4e4  body=24, callers=0
//   MapSetStateMachineStore                                      @ 0068a494  body=24, callers=0
//
// =============================================================== //

// ====================================================================== //
// addr:      0068a2ac
// name:      MapSetCustomMaskItem
// signature: DWS-native: procedure MapSetCustomMaskItem(x, y : Integer; val: Boolean)
// body_size: 76
// callers (0): (none)
// callees (2): FUN_0050fba0, FUN_0084a150
// ====================================================================== //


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


// ====================================================================== //
// addr:      0068a288
// name:      MapSetCustomMaskSize
// signature: DWS-native: procedure MapSetCustomMaskSize(w, h : Integer)
// body_size: 33
// callers (0): (none)
// callees (2): FUN_0084a188, FUN_0084a1c8
// ====================================================================== //


/* DWS-native: procedure MapSetCustomMaskSize(w, h : Integer) */

void __stdcall MapSetCustomMaskSize(int w,int h)

{
  FUN_0084a1c8(DAT_00904900,h,w);
  FUN_0084a188(DAT_00904900);
  return;
}


// ====================================================================== //
// addr:      0068a53c
// name:      MapSetInfoStructReset
// signature: DWS-native: procedure MapSetInfoStructReset(const val : Boolean)
// body_size: 27
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MapSetInfoStructReset(const val : Boolean) */

void __stdcall MapSetInfoStructReset(bool val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x8d) = val;
  return;
}


// ====================================================================== //
// addr:      0068a50c
// name:      MapSetInfoStructStore
// signature: DWS-native: procedure MapSetInfoStructStore(const val : Boolean)
// body_size: 27
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MapSetInfoStructStore(const val : Boolean) */

void __stdcall MapSetInfoStructStore(bool val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x8c) = val;
  return;
}


// ====================================================================== //
// addr:      0068a394
// name:      MapSetInitState
// signature: DWS-native: procedure MapSetInitState(const state: String)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_00405454, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MapSetInitState(const state: String) */

void __stdcall MapSetInitState(char *state)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x44,state);
  return;
}


// ====================================================================== //
// addr:      0068a454
// name:      MapSetLoadFullState
// signature: DWS-native: procedure MapSetLoadFullState(const state : String)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_00405454, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MapSetLoadFullState(const state : String) */

void __stdcall MapSetLoadFullState(char *state)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x50,state);
  return;
}


// ====================================================================== //
// addr:      0068a414
// name:      MapSetLoadState
// signature: DWS-native: procedure MapSetLoadState(const state : String)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_00405454, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MapSetLoadState(const state : String) */

void __stdcall MapSetLoadState(char *state)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x4c,state);
  return;
}


// ====================================================================== //
// addr:      0068a3d4
// name:      MapSetSaveState
// signature: DWS-native: procedure MapSetSaveState(const state : String)
// body_size: 29
// callers (0): (none)
// callees (2): FUN_00405454, GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MapSetSaveState(const state : String) */

void __stdcall MapSetSaveState(char *state)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  FUN_00405454(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x48,state);
  return;
}


// ====================================================================== //
// addr:      0068a4bc
// name:      MapSetStackStore
// signature: DWS-native: procedure MapSetStackStore(const val : Boolean)
// body_size: 24
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MapSetStackStore(const val : Boolean) */

void __stdcall MapSetStackStore(bool val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x54) = val;
  return;
}


// ====================================================================== //
// addr:      0068a4e4
// name:      MapSetStateMachineReset
// signature: DWS-native: procedure MapSetStateMachineReset(const val : Boolean)
// body_size: 24
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MapSetStateMachineReset(const val : Boolean) */

void __stdcall MapSetStateMachineReset(bool val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x55) = val;
  return;
}


// ====================================================================== //
// addr:      0068a494
// name:      MapSetStateMachineStore
// signature: DWS-native: procedure MapSetStateMachineStore(const val : Boolean)
// body_size: 24
// callers (0): (none)
// callees (1): GetDMScriptRoot
// ====================================================================== //


/* DWS-native: procedure MapSetStateMachineStore(const val : Boolean) */

void __stdcall MapSetStateMachineStore(bool val)

{
  int iVar1;
  
  iVar1 = GetDMScriptRoot();
  *(bool *)(*(int *)(*(int *)(iVar1 + 0x4c) + 0x5c) + 0x56) = val;
  return;
}


